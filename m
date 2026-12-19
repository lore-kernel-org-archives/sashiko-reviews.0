Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677045;
	b=Xbw1b5Mm39AC8wcSLwyLtNVSqhBnBFT2WY9FQxDvFVSKNTpId04ZGUHi+qKn7cOhmIml
	 8/CHAtdGBdDvQyFfMkkUsAEEnL8fcMbUZ8Q/Z+RRBpvgFaAd6ifCBv+qes0sfqfH99BHG
	 vz0lbdqlCzuCdbf1MQh5RPTyZPCfMMjPB6Rwl8nLLfNS/BOCxwUsmVpn6InSBcqLXwyth
	 XoGEPWbPiY4dg0THgJq3e8ssyxkxAzZthdEfbb/h5nCloW8S3dwZLiKijZjrLb+AVSYsQ
	 4lq6qqt2u5Qh5JVrby4pCDqc8YGJW8mvmaerInjV6WWEOaXmlCc3J4COH3FYbSWJnFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
	b=mL6q09H+PyCNLDIFXcQX2Iei+qAOkMmwKymHpWSo4H1OM+w8csLhly+pioC2nX3xZBhb
	 wdnqZCje4goVIbLsYopz6OcUwKxXJp7NPPHc39caCFKKdT0jyIF7Vd+B/g2ozb1LHGT79
	 JHiT2so4MXAtv1/gRrCaDpug8wj3WyFiW4IaUkvy6TnOXsQqhbWhe+k1FEJy05JcOXvsD
	 eZPcdqGIBx7Pw5dN395Ar2UMZ1PGKMm0uDIVejUSRSEY4OREUDX0nzt+ty18IdFkIJySt
	 Q2jY4Ajc2L32OYU2lnedvPDR0a33MtoBCBrdaU8E/FMQHCxGOMUQEzJ8V1ehyciV5JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDDNkCcA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7740B606A332
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 10:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7740B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDDNkCcA
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so3214985a12.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 02:44:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677044; cv=none;
        d=google.com; s=arc-20260327;
        b=dQFySC58xwKqCXcIo0dGhJp+7gvYRxWsUjmfSCbpmxoEuc/1pwNM1h4lUf8TUggJsm
         +mhwVkpDAUhmURjzibcDjdGDeYhToFbZE2kB9A0H+UnVsB3zUs8RreFDJfyEb+R55nsL
         eDi9DqtE6XTQkdsS/ckoXv+blcNsv0YaKI+jpItyYhO9aJjLh9k2++Va+Jte8628bFjv
         xWV0AJF+B1VMMAZtCtJVVzcUQzX5xM2bwGRf01XWxyGmOmMPnw18YZnEgTy5MvikuTfk
         FAMJ0sA3kiZodBqUOKQAMtQGZdP/cL/mbNrX55cfxqntiRemOG38F13Ifo9cNYP4cFUf
         9qiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
        fh=PC73ScoTiSaT7os+LQvtGkl2tgKoj6RiJxiwJ3UXa30=;
        b=Nc/cF6TlIBbAfiq27g1/VZFsN7obvd+LGg1/lgAZfKQLcEPEgbWp3Bfea7ZNeDhLEQ
         IqU8RDuZmLV2BAF+hmabRn1HfLhDfRxVSGsFLdu4xsDvowYbzkyG3t97TIfCRIulWcBu
         rj8T3plr9NouzUG8KVhOBahpzgleGhn5hHFpkYoThzKbhn4liYGTAqlYWcK+Tma6PICE
         GJyT44S3fhXXYrz0ansiljVeTYIlbDhQ5yMgyW1cgzgU3Tj2M0Hab8rVJRuX+dHXdjP/
         C4YYvnlDHYBNMVDjKX/TzWx3CEbNOHF93M9q2KwHA0VbbOD/nNY/VsN+0pRCWmqZYnpz
         DVvA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677044; x=1798281844; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
        b=eDDNkCcABMq93TNuPkr8ixUyrSAjpcuJgHrrbYYUaoOltEJle9Eniui1f7JZ7UrUzY
         kyPLyGgLgX17MRy13hlx/QAC/EnNBoT11QZN6swKnf8EZlAmVowmivE48um2bd1Qbq2+
         x5VFBTuQtJgz6Td2mse1hmFlUnVerHTsoJLnwZfaKqNZaV8AoRY2I65Srz+QXtBcQrEM
         7/sGEwxE8/muy+mzsQCP23090f7FFq1fcoixtFf1Ae6v2i49fpYYky0a8J+ZkMQaIISp
         PmwgEMtdgVIFsmAxyugnHXY//I7ytr849r9tTdy0QUs8JOTSqHgLMdjCKpflUxDboQ5p
         UiCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677044; x=1798281844;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
        b=RlSMDtGKKgcklFjmJJLVKhGIHe8P3Z7vWpykLNzlzuQhJfWg8fChHjs32QoLRLJuza
         bHWKyLeYj7OCOBEM4rLfG65eairg1WtD6E2ILj+ouMah+5xR/ne4amXOWK+CDGzZhXKH
         9HmqAtI8d1d+48gHOIl+AjBjYxnb55rGm7YEdlLeiDJkjGjw0ggs67qF3mXMXk/4eNZl
         dmyv27dY3pupNKCdHvoNw9ENzXv0QRdvU5/3Q8yNkGtNXAzPuEHrNbon7NLkDceTxgVe
         zEEIqFIrebIaU9ts7r6EVkngIjpM5wpMQYDxzeBKTJBrrSqSo9roi+PBpoImK10Ug9uC
         Z1Sw==
X-Gm-Message-State: AB4q+uHJ0oT7uvGmdfpB5EdBIH3utqdwXDQxGbYY7Yjnv8fxZNFdJrZC
	GiNph4hbJHSUsc8e1PYzSIHZpy2dWHmRnB4UmTfeH/g5bsBCF89mv2JueIkqFH1ynkLDso8/VnX
	pmqlsx8R5M1B4LHSoO/87NgpWzo0+ehZiylZIQW0tB3Ny
X-Gm-Gg: AZFdTZecKoCFcQ6QnI36ZwE4f18Zon3s5HTYdQ8csxMjrLHguGVam77lFB9aMzoX9RH
	A6LvWdA2Xj9y/na0FZs53p6w6Qld7n5wTQ8L1tje0m3E4cEDsMqJd2zLByfUclz+2Tc3wtubp76
	J+RpuVzPNBB43jQs7y/qUbhGbfXpuQVfCn76Dxm3wPWuKtjZwJcyQRZSPVYTPtC/C6bim1+apqW
	X6r+hsIrndl14Gd15OadzTT0unIwLjsmzmKTsBGCvvmMlAmk4qryCgm6ch/KaTQ37VePexepzqT
	rwxZkHQ659p309SfM+QPP38jKXklfi/gCKj8hQPBTB9TibQrmpOIZ9tmBlbtsOOs+w25cHg9/75
	B9GrP0KFlLAEyeH74aHKc/JeQP1BBtI+JZLa7DYZMVIwihU7d5Xz3UDI09brnHucF6T7JZawbBm
	YclODVJRAWkQ8S3X+1jA==
X-Received: by 2002:a05:6402:1eca:b0:6b8:7dd3:b587 with SMTP id
 4fb4d7f45d1cf-6ce637db2ccmr514661a12.19.1797677043712; Sat, 19 Dec 2026
 02:44:03 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
 <20261219095622.112833-3-jerrysteve1101@gmail.com> <sashiko-outbox-279316@kernel.org>
In-Reply-To: <sashiko-outbox-279316@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Sat, 19 Dec 2026 18:43:52 +0800
X-Gm-Features: Aa3M54pDly31m1WnK6h2PbWyUx3LG57BIjJK1pgbBrHi7F9tztfEZCPGq3QwZbI
Message-ID: <CADOC9A9yyEuzhn8o3ekhVUa-zL8rMZqpnSyPjn9U0QWYkTLS3w@mail.gmail.com>
Subject: Re: [PATCH 2/2] dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> >  allOf:
> > +  - if:
> > +      not:
> > +        properties:
> > +          compatible:
> > +            contains:
> > +              enum:
> > +                - issi,is31fl3236a
> > +    then:
> > +      properties:
> > +        issi,22khz-pwm: false
>
> [Severity: Medium]
> Should issi,is31fl3206 also be allowed to use issi,22khz-pwm?
>
> In drivers/leds/leds-is31fl32xx.c, is31fl3206_cdef sets
> .output_frequency_setting_reg = 0x27, so is31fl32xx_parse_dt() supports
> issi,22khz-pwm on both issi,is31fl3206 and issi,is31fl3236a.  Excluding
> issi,is31fl3206 here will cause valid DT nodes to fail dtbs_check.
>

The IS31FL3206 does not support 22 kHz. As documented in the datasheet
[1], Its output frequency register (0x27) selects 0x00 = 24 kHz (default)
or 0x01 = 3.6 kHz, so issi,22khz-pwm is not applicable to this chip and is
intentionally allowed only for the IS31FL3236A.

The driver's is31fl3206_cdef currently sets
.output_frequency_setting_reg = 0x27, which makes it write 0x01
(3.6 kHz) when issi,22khz-pwm is present. That is a separate driver
bug.

[1] https://www.lumissil.com/assets/pdf/core/IS31FL3206_DS.pdf

> The commit message also states that issi,22khz-pwm is supported only by
> the IS31FL3236A and should be updated to match.
