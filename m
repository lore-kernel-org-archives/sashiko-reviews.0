Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797952710;
	b=bPcCBxRzRdV44Buh/FAeSxn/MDrknKhR6Mp4UUTAgJ1tavT26c/CBNTnNCqCbCqAk4ik
	 JiRGZZT3b4GIKTNKrd3Uysnm0H3D+eIGBkneJUniD7RvL/XlWANvgQIiY13FzFg2ohOoJ
	 Gf4GTyQI0Va/fakt4ypfAX0xl2v9Y9+mMwdwpu3yO+YO98Lq59p5qada3q0OzoXfp5oUd
	 Srp/U8OXWm38lBfyWXUhzjG4K0BH0kfGOOgI6G+UVfp7+1Hpo6P7iIXKwhRXt0hUlbO3o
	 fzgp5WLxgZbNsyLNApQStOHupwLOwC6wWAsvoSUWTV7uZE8ItncBAhTDaJL8pF6VuZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
	b=M8JIgilHZMmYcR46mueaoEGXrNr166xYYcsMrXP22ye+jr3yfJfmFALvpYXHJA3C7xMs
	 jNN7dcU9yloaYhzCXlYOibCVxJRaWUv72d18rjfl6H6CwNqx/wZBi97JoWwNduBHNtgkx
	 xTRxxFSTn8x3AwcGiYDghpavpehXNo+QIUTvbsoiz60zmOzCnutwon8QnLsQ1tqNHK7Uz
	 eGGhHzH93hPjLQZtwKhv1dxz86LdzCT4bTQ40Fa34rDQKNFU/ZO73Aus7my8IBUwISwfU
	 2W0M3iFA1drzdDoR/FJG8FTOwjMHwJHtQ8khfKVQypmSYOtXpoI5BwsGKVH0ivjjisA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qr+WuKlh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CD3606A33B
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 15:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1CD3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qr+WuKlh
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so145690466b.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 07:18:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797952708; cv=none;
        d=google.com; s=arc-20260327;
        b=AIsYdhGKMsrHcMiuyvB3A2zZGC+AmrmBNB9AmCagVgsnQgHe5/RXzhLvw9wnzTxoJG
         x0TGdNQ17Dkao/1lCNUtvhBe1XF4lU02Nks00H+Vb0bqCcNJ8zlJUHnNhakqLJ0t4x44
         hVD3YOt1ED6ZOQp6Lx0ZOOPcA2mQEY5yMRGqfKQUSrNwH777PeOJznSXVT+wGSDQjvuY
         3BcxR6ETJaboVcNB5BzS47+NEVQ+LXiUzb/nkMR1sua72i+Yb7MmyQt+22Px/E7k91P7
         LUCCBeotN8+vKjS4DwlpRhNH07MimXJ/wFmoOwRkIBMu5jEwRib9m4WftMovT6nAxEU2
         DrXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
        fh=PC73ScoTiSaT7os+LQvtGkl2tgKoj6RiJxiwJ3UXa30=;
        b=KX3USG8ZV3y+NWBckUSTX5e37Sf1gMzFfOhcQD/Hcp/HcIfoK//9KEOISN784GUMoY
         kpd0x1Zh3e3oyf47wo8Rn90rdeEf48QkVRH46P6gTRRwBQMFGrijMNnM5ajFJE2C5wRH
         E5RMh71y3sChXT4xMH8Y5x+GHe9OxVr1QPFp3b85ubnZ+SfcSwFWdVFD64cNhMeiVq+3
         iGPw9brBlhqHaVxqcFv3y6D6ND7XdbyZBIJZNb7LF+67kyFCYtjlx6RD3ATk3lmUrfpC
         IC1A2o8otVEbpAcc3cqJEMieIV326AU4qDg8N8XRCa3OtM3ia2Zcki2OmmV15MK/9+0H
         vn6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952708; x=1798557508; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
        b=Qr+WuKlh89M7Zr+QM8RuqGW9PVqGx1lHX8F0q659XXJQiuS5Gx5mqWe4Bw9urqbxfP
         0VXt/0KEtAcHCTffLUISmyup5q6EKrLEI5rcMXVTpM+eTDT5EA2ChDuv36YMXCe1+6BF
         fyEZr1EJijp7e6AHP8AsGfREhzZu3dks1/WMhKi1Ns0jlASl7utbu9hvr+CEoLul6G5h
         YJEw+O1xsShZCAi7JdGafnHmkM2kg2FU4Z22KTjuYWnAvYp3gtoLcdPmGmNuH4Rs2Fo/
         5Lwpg3u17P4kxe+Jhez8x+4O/cS7HYANS2URbeoT1WHwh+14fXeVEFkhlO2ojc+bqGiV
         6T9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952708; x=1798557508;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
        b=Kot+DTB/c9coQgnXmsxhcfH2CuzHSiRG6XjB3MNeUxPJeKvEH0SAWd54BJJGyibANN
         18m3qx93J5YUp3xMnhb7g1odv5BvdqycLLPec+F4yMTaDCJ/evJNVCAz4gMEJdqGVIwm
         F01A5WdqcGtGZCwU4WNBE2OLo/lc1qZ1kZytGsX37auaKf6pMXBr8sYUE4Uu2PjM5NOp
         kb0aVHxNVWY3fMQ8jzHaK1r4yMENFP4i6bsvi4jQMa/qTbFNX32vqvmC3CjbE+WI2V+S
         8lGbQh9/crQDz4+Q1idcNcA3PIcJsnWvH3JDbFxOVCHq6vKHpvWJeslCyESTHc6cp6xu
         1ddg==
X-Gm-Message-State: AB4q+uEOQCFxzbs6q5QT0NuEo1FAjospNHXalNFlFmbSnjMfcPNGI69f
	eXEhr7bbid8XMlPJt1pBw1Xg74igNpD5Lckt13SpPiS+ucg2Fg8lIX2KHA9fprdHS7jAmjJBooI
	04FOz3dVvwCHXoO+yZMuSPD7Rg1XyswwCYStzWGXpMFEH
X-Gm-Gg: AZFdTZdwpogyGVzzetvB1Ep9VPiWKW9r5ZTvHGEjAO1c9EfL8guVd4WHiFBs2o+YFeU
	0Ajh1fkhM7uKAlwMYS8goi4Cq2GfrWMeWW4KGIVgLnbx8mQQbRh0NCC5iN6VDVSUQgi0aiBX6uE
	sFoMyntdJNOLuQYLdemSO2FHLIytgG9jQC7vNQrYP98dRFJbBfLLt5w0m9s9DBymapVRKAepzcm
	u7STpL+br6tXTeLKIPCCMEhOhIW/AcGYwYpNmtZkj0pQX4BSN++sqe6uCeIkRg+BLbYX6iPZtaX
	ej006r0KO0BO+2Yw58Q8pZltctbnsyEYLhn9A+2hdgkqLInQzBHlY1YWbla1C7GXgfudNYVR/pb
	C5yY51wD9OtWmzwq/7jLmraz7jPmGcyqfJ+5xlfDKUF5qQSoda4HXPbmMfB8tk/okhtWKa2A8Qb
	flzO6lyp9hXoYU6rKG5g==
X-Received: by 2002:a17:906:c150:b0:c52:5d33:2dc2 with SMTP id
 a640c23a62f3a-c59ea5e33d9mr151512466b.5.1797952707579; Tue, 22 Dec 2026
 07:18:27 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
 <20261222132506.337248-2-jerrysteve1101@gmail.com> <sashiko-outbox-284400@kernel.org>
In-Reply-To: <sashiko-outbox-284400@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Tue, 22 Dec 2026 23:18:16 +0800
X-Gm-Features: Aa3M54pbKrbHr6diCRp5A8F6nhFa8W3cFTJftNtGrpKlE0YmHEe5-lSimg-qx8w
Message-ID: <CADOC9A_y54JCj7PyfHyxZ9Tzo8LwHoOBuN0JR51cbFB+D12WbA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: leds: issi,is31fl32xx: convert to DT schema
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> [Severity: Low]
> Should this schema declare the issi,22khz-pwm property for issi,is31fl3206?
>
> In drivers/leds/leds-is31fl32xx.c, is31fl3206_cdef sets
> output_frequency_setting_reg to 0x27 and is31fl32xx_parse_dt() reads
> issi,22khz-pwm when that register is defined.  With additionalProperties:
> false, dtbs_check rejects valid issi,is31fl3206 nodes using this property.
>
> Note that commit "dt-bindings: leds: issi,is31fl32xx: add support for
> is31fl3236a" later in this series adds issi,22khz-pwm but still forbids it
> for all compatibles other than issi,is31fl3236a.

This was already addressed in my v1 reply [1]: the IS31FL3206 does not
support `issi,22khz-pwm`.

[1] https://lore.kernel.org/linux-leds/20261219095622.112833-1-jerrysteve1101@gmail.com/T/#mfd1e525fb2d678e6b6663fcd605997f19bad210a

Regards,
Jun
