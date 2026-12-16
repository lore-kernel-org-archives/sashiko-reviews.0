Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797397466;
	b=XvnGlyoKADtnhf81pem/P8vmooFwfksHLSEaZGtritSISP6fPvY/VkdqJUjlBPjwoEoB
	 VAan5uGyrdh3jbRacKIFI9FsHPxAOIz/VNm0tZXYbrwmtqbZNt7gOvIxqxEZQDnF34Psd
	 a1Vf5NY3P+ufwRC9T4rknOf/hsTCqJIIt+1AnE6Nl+TVvJNDKiyLKZ6yMEuzc4DnKOTcB
	 KuPUEip1NoxxBawzOz2CuNTwwH6YPlzqiw5XifzuTQybVF3y8araKnv96A1lmK3LkIHHj
	 pQXrk2/10HJGAOUG7JsLA1muLM2hzbjExuWouL7r4mczaxv82rWgDs0lC8xcKZ/LhLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PZFSAhGq3KI4UkZ+XiziruuAjLx+s6RogShc/t52/t8=;
	b=s89EmPeUQlVDkFdpQai27YjqeoI1hr3Cp5817dFSnsRC2HqINMlGF2DDkwcGsrnXdzD0
	 LmiJFmDM5S1D/f3+soixLpsSjssp9PiLmXv45L4cSRQF7tvqmXiqmaZVYV5ul05YMLTBL
	 K+gY2yhkt3Sf6jNmMuX8BR6suDYFM7SZVlCCNDyjTQK4O351EgiYMRmRPkWbo+w2XxEAY
	 LQpYm+6mmF8V8SFeOOC56EVaOMi+giU7ChLbj46EPoVQxXifnihhbSn63IqfdyeGatr7O
	 HEpvc4s+sEiEqmlViImZEhaWsUEvMOvQKS1KQbAWBsLgIhiMhvVxLtZ0yYRsmQZen5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7efiCJc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33ED606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 05:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7efiCJc
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f52b18e6d0so657215ad.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 21:04:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797397465; cv=none;
        d=google.com; s=arc-20260327;
        b=W1EAghef3PO15S/clBvYtMLVDNanKY6hz2yR3J8/PJJwpCgIymZLUWs4PW9C3K02CU
         cYMxzkPFac/tnR6N9jv1Z+ZzxZhfBVycpMo9kUZvtPBdfFURsmOp+rQPCZqY3T2MQYus
         l0EoTIgua4sG8rsupKdWaiLfoLc7rIZ/XXb3wKcLQqfb9pNaPJo8/w5lFLnJO3ybU84c
         D4TWPyr4XtcxOsmis0S1xvfA7x/gnnZZXZr1DKi9A/Gm5mGh0W7Tm9iY5FqwBDNl1ByS
         4GGoI2LfqOCX1reytuJswinnENW/8LNFEvvpbFbn+mqsat1SnJtWjEJXKwP2IA267u3u
         HElQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PZFSAhGq3KI4UkZ+XiziruuAjLx+s6RogShc/t52/t8=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=FdIXA3SqfwqXx9BPU8XuA+o6lddpeWGA4sY2/lLPuc2Fz1UVF4Oe6t31DUJ56/Awu2
         D3/twU8TaVVbxSriTMuAuKoSlftkHkNmimyix2pZCUzeciJB3/YOWwUkU0/U86qFqb1d
         5TV+dvsa4N7eoBptnSnB+Hexnw7nRakF/1H3K5w+ljzmafw/jjQr6QafN3/CnY8Y5CI1
         WPK3ND9IPp4rarkWLSvc8JD0nbBEsgfEfi83eMAy//fR6tuXpTGcCWwbb9eTJbLZKepQ
         d7gas7ts8aYAB+jg2T50xooJLoWZT05o3wpd+36kwvU10a33LW4Bz4FxqbxDC2CYGSV0
         6yFQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397465; x=1798002265; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PZFSAhGq3KI4UkZ+XiziruuAjLx+s6RogShc/t52/t8=;
        b=s7efiCJcyR3qxPQwrZvj09Xe3PSdO9WENbxuliWUdKTNIbKGcDg6YlsgpwbktvUMS/
         O+TKF5saiU7uEaCak/lDqoWwQ18nBMmMN/I+VGzAGMlsBdhJZhCfgBunYbVuAWZdVhWS
         7qrRBVUBGza7AedA9N8J3Gr9q5l73dcfvcVS38aNa51bftLJGOT9GK7uukN38q5ohdrY
         pWGaZaq6PtlyMAayKgVGjhViPQh2Po1oDNwfMMzAHihaBwUE12ywE+trgOy2IHxMudVL
         /xe9bXVn6Aclaq7d8WlLVzi3qU7B0MQ4PrTTTDgBg4Zyk7Fbv/IJ9PWvuozCkRTJWsE6
         eHvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397465; x=1798002265;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PZFSAhGq3KI4UkZ+XiziruuAjLx+s6RogShc/t52/t8=;
        b=VNYF62zg4+QXM0yMYR5rGb53QMzhycvQ4a1vdyBI7us3XoG76CMThFVGottq3ygvEd
         MXRpkq9dO0Bdbzl8rO3aRHSP/myKZ91ZBTrUikb9F8KnvNXvoVGDv9ZUeqlSvjrlXZ8S
         TWUwDJSEAmi69g7TgjHJbAjlqdB1mkX1n4Kfm2TMjrSldFy6+5j3gysudVK0JfV+9LPz
         z+HCjD913G1zHELzb8ar4bLzrTIVqf7Mg+/Q3YnETySe1H6U7s4TWgQz1Mi4Qc1n/+wP
         HLyP2W1DYSpY5+67H/oDdEkN2g59wNvyXRIFrfHuEc8ezcaNMy6apHJd7X9jwaT8Rkko
         Gs9g==
X-Gm-Message-State: AB4q+uFKJs75AO6p92jK5bVarhugMMaqmFKuxtARrsdxymkiO2Sp1Jk6
	9vu5RTK9lLF7CFBt2FSriETuuI/QlssORKgaJSmXvzJ+y7xluUXPoE7ijHDYYS7VnmN9X6XGofq
	jquNBp2NcOfv/5WM/VktJMcKEnHr+305wZw==
X-Gm-Gg: AZFdTZcs6go06yD+TtIhJ8V0P97i3DpBgsvwJSSkFq3LIJl9YZsgl738WVrdH+/Ey60
	GJBZJIQ+5BjbRxmoXtSY+k5GfD0cIjYOkiCQjMtZCpT1IY3CXq4ca4EIdTt34DHXz8jYFx3gDyh
	INBRB+7O92xdIyTvk9O8KKMgn/A9PCbT8HqRxJcGaRPz8bttzr3FmJgGeE1oXdROFnYwslJR1zf
	MQnxZmvEmlVfHpDFV9Y8nfkHwnMVRKGkmsODfDwCPgXgydpSDFEG2p1YJ/MyA2mxDaHKCar/zDg
	0kGYP4G3ziKH557N4EwQ977WM6HgyCnVTOolCZo8QtLPkeUVvobBOJYEhAo5T9aCZZJQ1J5I0q1
	Vp2AC+j0XjINSOoR6MRREv0+Jt6nmw5lQJAO7dh3ghZFv6w3WZ4ToIsJA9wHYFZSRsGC/Kj9gPa
	lQLCBBz6fvyna+VGrJ8597Hc1fUK3Ymnne5V8CBO6WPiA8i3a2ItgG2hUwQOnQKoIOtmrhUp1kc
	bvA67Gqsvt3dV5YwI0=
X-Received: by 2002:a17:902:f711:b0:2f0:e841:2e62 with SMTP id
 d9443c01a7336-2f5212ff779mr11889865ad.56.1797397464817; Tue, 15 Dec 2026
 21:04:24 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
 <20261215115945.207942-2-phucduc.bui@gmail.com> <sashiko-outbox-270562@kernel.org>
In-Reply-To: <sashiko-outbox-270562@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 16 Dec 2026 12:04:13 +0700
X-Gm-Features: Aa3M54q8zXPd5UDDHJDw_Ms3xZeI0g4yqeTckbERgnY9aVa_Ck7Bnv_xQONV2LI
Message-ID: <CAABR9nHzttXqmpZ==-Fe1DqehQs350ms1=fgYRmzgC1hjWkZNg@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM
 reference in IRQ handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can pm_runtime_force_suspend() still race with rockchip_sai_isr() during
> system suspend?
>

Thanks. The driver currently only supports RK3576, and on RK3576 this
patch isn't needed, so I'll drop it and send v3 without it.

1. The SAI interrupt is not actually shared on RK3576. Each SAI has
   its own level-triggered GIC interrupt (RK3576 TRM, Table 1-3: SAI1
   is INTID 220, SAI6 is INTID 225), and /proc/interrupts on my board
   (ArmSoM Sige5) shows the SAI driver as the only handler on these
   lines. The handler therefore can't be invoked by another device
   while the SAI is suspended, which was the premise of this patch.

2. The fsync lost/err windows only apply to SAI >= 2311 in slave mode.
   RK3576 is SAI 2307 (SAI_VERSION = 0x23073576) and has no fsync
   detection: its TRM has no such bits in SAI_INTCR/SAI_INTSR, and
   INTCR reads 0x00000002 (TXUIE only) on my board. I'd rather handle
   this once a SoC with a newer SAI version is supported and can be
   tested on real hardware.
