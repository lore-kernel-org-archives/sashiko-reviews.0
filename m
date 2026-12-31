Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798688174;
	b=vMirHxINwvy8bwcx0HEgq9wo6WrL90oo6p40KvuUgh7/2ksNAfux08uZhBeHjuPU0KBd
	 ZTszaXOILeZg18S0PAgVQgCPm9VIGw9mavz9+yG6bp6I+iib5SFhIsOq7ZR1sbDc5szNl
	 M3u7PPZCC3sag/MLQhnCmPR8OUDWN5/r8arkz367wO8086bf4Xxtw1GoM3++eBrZaowNh
	 xBpfeByjqEkAO1eW6lEmMSwE6t1gYPFMGPhLb8dINU++xjoqCsj6IMhNu+x9yvAmLTTdT
	 fGVsCheUdNQ0cdsYVNKineM8Zp/Em3e41ES12/tdi5JIbjJE/SZCZUQwGN7wq+rNwfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
	b=KYJfF7nORwnu3CyoF8BieT8cavLmISG0N/LJjmLZiq6X6/8xOfIP7wXTwKAdOevmT6+Z
	 H0gCAY3bB0TJvuLrruz5AyKZe1mh8jqGZBfgGDcaEshyQ5jC0xp7YwhVLwYczyUdpfp/7
	 WnUzIwerTQYH6XPT9YelWV4XgPhBe7q/NgZf7FplvOPmEMY5HYQ0aHcIPFus05VBQgqBc
	 8KTrw8ubk3Fko06ZWLe67vmy+0qZoHSOlrOarBM3HDmFW8M2B9V2r7Yv7ROx7DKvkx8bU
	 weNFgVMshD2pRfjoZ1QFbzmF/VbbtRpOtwQkKwrQzi055X70S3jjCUoFrXKki2xpkCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syk2+onL;
	arc=fail smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBAB606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 03:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBAB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syk2+onL
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3269432a12.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 19:36:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798688174; cv=none;
        d=google.com; s=arc-20260327;
        b=Z7Svjj/YtRWppXkk05svMUyu/OiTXawi8k32oFTNNBkxz+bsSXXb4VI0WnjHFtAyYM
         frZTDjPKy9Hq4xFR8Yq8lTMNpVTh+DCMShhaLa8GORDalCpffbDgMo3XEOzcGNb1aj4t
         utw68KwFx9TcxgUyUU6R++OpYKXyvBY++h5Q1N1xetem50qbQIyIzdGpYluqvRWgH5Kx
         3fAAIf+r73WTezEZDMWeFSKUcQVA8eZQwftQ/WRRCBB5EYtfs5g2sgi6yXNnsZtMWvb7
         1KSYX3dPGjc0D3Tk9bQarU6nUdmlegZytOdEdksnQjdLS6oTv80RF49Ma1qiXtxjfVhn
         /F2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
        fh=ImBAtSFJx4p7+1tGaFN+HDOFTxeG4nuwV38qmIH1trc=;
        b=Iq7peYgtmT5eGy8kMi03YHdrOJ8QOsS7jBQ5CIa1iSFcyYx/5YkHCSJlzh5c4uoLgh
         XpcdIaj3Jdcp6WxqWStDv0fgY3gaigJ72LmQoWmZSQ9BEYn78L8tEmKqiLpXNUD+3XZg
         HBI6NXZqB/YXRpuzaXw88QRMdwA25JWZX3mi+LXu3ck6lQOSOyoFwWofPHP2kSgdr7zd
         PoPSoAyo7VJ21k47ycGKxD+B5KI6dE4vAqpmLQQ1Qf+2Dup4DTWMa+506K3TCFz5305X
         rIzQFlk4RzRXce6HQgiOG7pxS9U7OtB9JtBuu0YNYjMA2OZAoHIhrX/YBFQFGhOZawvU
         JOqQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798688174; x=1799292974; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
        b=syk2+onLx0NzlyiPPKoeci788S39L86Vb5fuygfqQ/AaWWk+ze6E3n9io+yCLyuZKQ
         BKoS2AYZbpL7NE6VQECMHi2bek0L7ZupHxPBoEspYbqx5zCsJBnyWjwYRcg71gSY2vrk
         vVNtUBBVCi8hxdxL+sdjyfIOyOd447nBDaq0LPwy8X0iJxnmdS/CdSA/MhOBNoG0AF9G
         MWeku0YGrqWJyKpUmKB7mLgGKZRfTBChkp8e0hDtXU2mrB5kDOwfXJbP32Fq9gm/HdoB
         Sx2TCEB/V8ICuSLremEbHGsAqesaaFvmyQBwzxomyY7lzwdAQyd7CtlHjc5MKdhP4CnW
         wV8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688174; x=1799292974;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
        b=PESyg9HjQX3nV40QMkK9qzFzxDbcwS5BAXCPIfej/U9rWGT+9AOEQKqnAMikYaqf26
         RubGw+qQMFdga3tVhflZGmXOylfZh8APn9au+OPVAGVqVf5TCKx0vo1iR3oKc0ewZ5L0
         HrSY0qqyh43lrF/5GNSSQ8VzWQCK6NGJkx/PfDhCv/7dqfIb9UbCZJrtlslDRNyDCfhX
         Wuefw2XB1RHLmSzo5LBkXdIwFoCIx3YVH0RwVZa/og4MGWbeW8RLVA2foWwZweCGzT6t
         L5EdvJ8hl9Fqwf3syi5DCchKdb3tQ58UN1O1ZUNLVaLbfgbUuyu03asBtbTcOHrwYLMQ
         6K4A==
X-Gm-Message-State: AB4q+uHznFvZhUeWuh9prYvuTE7Kmz4RTdcPt3sv821lfM7CJYGCWY3B
	mH6WcB7OaMGXf6VUv1f0SQK7kxSl+LcEDXsk0fYuTwRNAswJkZ/W4ziErkOQrxWgtoQdfnm9no5
	/yc1/zqsMiEpB3DE7bjVAApUcUHJ/MGdaeKrw
X-Gm-Gg: AZFdTZcZTcj+pCvU6Jlvn/gXjghwBqStrbGRMFUKkMHynzMPFJF4V+zIbYbjpchUhwS
	6/wkUFMy/2QxS+DHVR9pKQaR1hRCmqpC48tImxmFTARCa0UPVerECSlyl7oPuqgj3DMwVbDdXlR
	w3FcvAt65HhIzL8or5RU6Tp0jMEDtXg7Uw4ZztMhGAZrNL+LCFB0CDwZGBIuG9effIjQdqM7SyA
	YMNpwxKleOQGMN8khPsMIYc5AeE8N7fS7pHOPpYbeMT09JnpKfD/Kv7jrUMM6iOm0NfbqQzlvUU
	IxNLXObSYBwKU0iXaTrouCByjvNsjRZ5Cifnhoesnm3igSne9dIhja8+Hxz7s5PbtspQgWHjn5i
	NqCucf6TiY09paVxIQlFKd+SnM0xKHV+TRUMcXn1np2NuVOR8R/KYiWzwD/ayp8rz7/WgtyH3qW
	kMlQIum/3wAciguqvQ2OvpS3nc62vfUu5dEXr12RdAIiSgmQL0IzIBmKRfl4ZoZB7y2+SCwA==
X-Received: by 2002:a05:6a20:10ca:b0:42b:b79a:3459 with SMTP id
 adf61e73a8af0-430de3f3676mr24425406637.61.1798688173524; Wed, 30 Dec 2026
 19:36:13 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
 <20261231031705.261930-2-phucduc.bui@gmail.com> <sashiko-outbox-293531@kernel.org>
In-Reply-To: <sashiko-outbox-293531@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 31 Dec 2026 10:36:01 +0700
X-Gm-Features: Aa3M54phvQjD2dSrRU0dpjWOA6r6B5brgedKpMjhfAR2QeCoSBXsWGZREC41zis
Message-ID: <CAABR9nG1p33ozR+zrZNLDrtZaa2oOi-Evm+sfShf0pVZQxj+cw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in
 consumer mode
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can es8328->provider still be false here when the link is actually in
> provider mode?
>
> During card init, snd_soc_card_init_pcm_runtime() calls
> snd_soc_link_init() before snd_soc_runtime_set_dai_fmt().  Generic card
> drivers invoke snd_soc_dai_set_sysclk() via simple_init_dai() in link
> init, so es8328_set_sysclk() sees es8328->provider as false.
>
> Because es8328_set_dai_fmt() does not re-validate the clock when enabling
> provider mode, an unsupported SYSCLK is silently accepted with NULL
> constraints.  Card init then succeeds and setup fails later in
> es8328_hw_params() with a misleading "No MCLK configured" error.
>

This Sashiko review is the same as the one from v1; I have already
addressed it in detail in the v1 thread:

https://lore.kernel.org/all/CAABR9nEgetFz3zSRcQriwisoR9TpG3O+7R=fX-N+d4tkFEL+Pg@mail.gmail.com/

I have kept the current approach because this change should not cause
regressions on existing boards that are already operating correctly with
their properly configured MCLK, as the existing SYSCLK validation in
provider mode remains unchanged. This change only extends support for
arbitrary SYSCLK frequencies in consumer mode.

If we want to improve early detection and reporting of invalid clock
configurations when bringing up new boards, that can be addressed in
separate commits.
