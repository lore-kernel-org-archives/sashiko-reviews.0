Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374392;
	b=p1AJ60M4MqLqslL4hZriSUB5ymcvdRyO49OPB0sj9Dv9DYVIf7F/lQjzsceMjT4MPujK
	 /YFLrwzWwcOYp26euyCB2Z3ll8afFegZKRC4gnlYJVhl5MgSDpcGHAiQTdL+j9vVEXWe4
	 LMxL/dQ14lz/q9XH10oBhRtIX68NJHql8hMCAspF9YyRMokOhrf00EaghffTd8vON8Ljh
	 nxwuJEHHI3zeZ87uB8BhZZjkfGJv3TIUUFLdwjmkUEIbpqcKCF3kF55NKfdeDnLK39Xr9
	 amfPJ72wglGxs40U0GdxWe93cnlq08m+zoJhnljD7FAIFuaq3jZPj+rb8E6FBl9XCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=uZnJNcnp6PfAAphIN3IHNLjzeYNXXmhySP0bmD7+ueE=;
	b=yfXCxLmvxOV0pEuohFxm7okZdGXkfpkKKiQh1vKkcQys5y/mcOSvTbJesIzvSqR/lSQn
	 STvELtsJpuT3hlCL7bFpJl1dmbmGjxlfWAQPbK4XManz6wHv1TnUAs1ekitaZFoxDYyyy
	 6W9ylTz6jqyMpD4b/LgMtlQZ6yk0Jk1uTHFSWOCZdUGzbsiBNLwGlVakWcmc+5TA4T2NX
	 etMhxEbgemUSmR1jUfO7/L1JUgVd75aWvIbtuE2PpcoBPyiIIS28ty4jblnXdcPDWfXAt
	 n7k34ATEyT5uF9MyBEfYI+lvQkE1mk/A+JcXjmbEzo16KZcax5BGxHWijsrKd0jJZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoC4U51J;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98DD606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98DD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoC4U51J
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e3b22e971so822232f8f.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374390; x=1797979190; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uZnJNcnp6PfAAphIN3IHNLjzeYNXXmhySP0bmD7+ueE=;
        b=yoC4U51J1r0fKusfkkd2EL9G8MlPvMkHgKeoT5rqeTLUYrjl8MdjwGyuA2oUiLhNnu
         oxItwsDUjOndM3S2MnZ9TRdGvNgNW2b8KDl++lwNMpz8kZ63r6Yf/N45G/qnIWrR6jIi
         Jl1ahK9Ymq5sQf5PSJyLzT7ktup/yGJk6Yp6YN+yZIibo6FRBcEhadruO7uxT3DcUTDz
         ms4KSVhxs34L3A7Tmz67w658zV9dDmdZnTN4NOO2xAeksOl6hPcqzNJZPxdv1CtrjxvK
         P8VZzNV1ABtWZD49Z7sfEgpqF83JJe2C0jk7p/gq6XmE1QZPiu6lB28PTacMuw6ZOefj
         dZzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374390; x=1797979190;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZnJNcnp6PfAAphIN3IHNLjzeYNXXmhySP0bmD7+ueE=;
        b=B97rlRyn9r8rSEcJddB1Qp3DvjUsX1vu4VrxETPySq1aKxeZ2DPVWWq9/wbySoe8j9
         LRzxNAq8VhB0poK/dGDxmAUBjiDm9POLtZQ/KdA0+KbO+pdJuPNDjwclIoxg1m8hz7GO
         xqi7ezOcP+p6GgTDdom3fX4ohcakc0j2PybAvW2zEsAc2HAHnn8puRpBrfqBrWHeqRCz
         d88z+kICGS1R87yowCAWBfBwiDvvPZB2gsufJG2UtAWxQBjfxD+8shc0MRvs5uI3FV8z
         gVdJBN/2nuJWsozB/tBCttnTUuABbKBWQI8hFz3aeKqHKYC6wS99jQ+GATHOiX+1h7JS
         IyWg==
X-Gm-Message-State: AB4q+uGcWRY8+FPZfiJa3F/1AgZ0N39lMFAIqEY8MYFe0ECFA/YFG/3C
	/xYchKI3pdtUd1wBTdTajK1DTCrH+SzFgi4HxYGUUJO1Zx54kjCGDJo/0dLNotj3
X-Gm-Gg: AZFdTZdnERDR4gFs7effOQ9OGmf+t+17tL5XR0RilwT478Gg1B4godWdhXIHWzLsT5k
	pX485MwTNGTAyPW9mDwn2VosY04yQu3uQ4sJdeHLcInClH64PGsvSP/J5A/c9lymj5TVZQUXATW
	rQZ+3a+Exa8rFFfL8nhmPHYLRQ/m+8yv/jcMGXwokL0X9uLurly3DUeN8bM840h/YpvZbjUcxjr
	dpFJatwpX0lCtYw/0upXSxfpuwKasNEhd0317+lULl0B8G6S5/jUmDijkfCK+D+7pcVmTzd70AX
	RYD/F2FlffaY0T9b2pyrWcJiOkO8fYKcuMTi6a0aDtw/fKDgtxzFeJfAKTK49LA+C0GYPjWLxiO
	MVaQ2yUTwuDMFdz8uXuYxLuRGKNSqhyIWmhAaBSXHea/dCFpsi4fksInrVOGsJJ4STJbNqMo32G
	dF+jVELMhfwCTdLZDU/pIpwmaGD2guEw5YkM8EW4OT+3rfBi0U9zfdjZscJ1lBcVqystUgmmHN1
	uRs1JyCEaNa7pxbFISnu98rBGVBNDpGqqbpwizZrhC4v66G0fEv+0dDBx4cXj026PyGwSVYDwac
	uoiPFWZ0zAvZHElTs9ArMDpgUWCH41iJ/PFG6GIL7krd5zog+P5C4qTD9V3TgMf4TVhOtOl6Sw=
	=
X-Received: by 2002:a05:6000:22c6:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4ea5d93c12emr1186162f8f.38.1797374390144;
        Tue, 15 Dec 2026 14:39:50 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b993514sm1470211f8f.15.2026.12.15.14.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:49 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 07/25] bcma: Translate core addresses through the bus ranges
Date: Tue, 15 Dec 2026 23:39:46 +0100
Message-ID: <20261215223946.181857-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266742@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-8-wafgo01@gmail.com> <sashiko-outbox-266742@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, all fixed in v2:

- A slave port outside the window is dropped (address set to 0), the
  core itself stays.
- bcma_of_irq_parse() gives the bus address to of_irq_parse_raw(), like
  ranges. Before it only worked because of the 0x00ffffff mask.
- bcma_host_soc_parse_ranges() also checks cpu_addr > U32_MAX.
- An erombase of 0 is rejected before the translation.
- The window check includes the 4 KiB core size, and a range smaller
  than 4 KiB is rejected.

Wadim
