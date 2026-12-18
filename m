Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577799;
	b=RopLqj4xkJ7OR3RCrkNFNtoY/c42luo7a9wn2Xm7H+3ORBDqxFpjbjpyTfE+EQVdRwTy
	 GUWAoY0Gd3W8OfHrEIOECUtmrFXL1VWeKdFa3ahPXDcTwCsTm5ZbyAtMiQKEEBbEqFM7N
	 fwP4XqpyhWa5IprRqUgKQoO1Qs/kFJ6wecPo+E7g863MOFKsg8rtt7XH7MsPpx6CFo5lZ
	 yRh9/eyRJq13K/SgJFah+kGuspoZ9i2/JPxjLf5hqfQUdn4XP8dgLyNyKuPpBkSCyPUtG
	 Ihq9QZ1bAIWTp0hOI4nwqgAvZQZMaMKg7a3duSQFiupN3a2ptDAB3x2Kn3iorwR96Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YBiIovPTYRaet4c8ThS7Ou7KjOeY0o9cRXlZBmyMGJY=;
	b=jE2gOKr0yDP309CIxxiN3NANO0JQWmToo5EfDlpsAWPJv6O9tTHcMY2GqZ/Bn2hhCN1b
	 25OLK7+TJneZykwedD33iYE3wLFZYJ/Qt8YkBlmvC+mE56Rr26rdKgUc2kZlhhVx6UgVL
	 INBis7YHwsRHwPhAlj8GmM/UxHf8mltyTM6V6KLbMY9T5YT3C12FS03TJmEv5gn+btkXr
	 uH2g82UBJsw+W76w1URGwcsI43GfnLnEyLr1nSdrK8v3AdXyOheJidWPKeFdQtZXPT1aW
	 Z+EJTQBfSGr7J5Ud9FsqNybTnbJB7o3nKYdoSvn1mDUuhnC/qF2j3CL9kPk7Cl2mP8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iHSb7o0S;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DE9606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 07:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DE9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iHSb7o0S
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so12634625e9.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 23:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797577798; x=1798182598; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YBiIovPTYRaet4c8ThS7Ou7KjOeY0o9cRXlZBmyMGJY=;
        b=iHSb7o0S66JaRVfgI6vZllMCphohr4Q1TB1huMYV3mnVg16X/jGD/WUPwlmvyzpk57
         eV39WDjHED5DVZkmPVVmmQro6XL3BzwVhIV8SGWqjjp0b7EA0aYRAE+ujqxRpjBPggk2
         KMTpKvVyP8DzxF3bRo0fi/hfFwokSuU/uCNxY/cjxG2puRSNDn9JOqBMqGp9ZGuY1GLc
         HB4DCkndqT5CihEe2teFCT+g3AohZh9mLM/t8GdOq2TbSV/7n4sybr4U9QWCm9xKARuW
         REImSm5Tqg1oFWrxcDVCY93GUZuEEKiHPNwM58YKTotkCoJrYtef9a/zBlmp3a0xtuKy
         fe4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577798; x=1798182598;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBiIovPTYRaet4c8ThS7Ou7KjOeY0o9cRXlZBmyMGJY=;
        b=P7LmklVyF4nhmby2ybrgqXlnPq4gn+7DWNP0hAHwnunMHg2BjjRHknIMAYEuVDZKnG
         jNfSjQJVgio2GvZE0BLXgpDNCOYuC8XwfCJ/Vq4+muStGy8PMV5Enr8UX6lO7N5k0oMc
         TpkUoz3V5lvH7KQMUXJxaxfn/V+OMns6VavhV8ZM2pDMC2R+cY4ed8zqSb7SCzpROjb8
         HY60FA2v0za8NV8pMM/rcHmtAR2tffYhI0jY3QfaEv3vr56xmEulPfxtOeBY/Iyskp1E
         IsvzQhBANaFnjcunL569VlxWLXXib2tUh0KpbWmsjPnkV0v0o/BuRufM2jiS/5esq7ao
         ZPrw==
X-Gm-Message-State: AB4q+uEQClVhfBNiW/CnHlbsPBbRVmNGpHTwamgI4UzhzR0xAnCJstUR
	/nKfztRqMn12wv83zcI+WY1lLV3d+3SdQmQswISHAD7RAtqHe9vNEUywgNgg+Mfh13ATON8eXXj
	LAbc45/Gnhw==
X-Gm-Gg: AZFdTZd6jCVzUo2ujkC/4bZmc8VelCcEH/V8IcQabTKPb+BIK8Xk56GQRmp5t4DSmfA
	5eHdJdjeiqb47aHRdqonscAZc5V13puPfe/lCPIBBQvMJW5KhcJqwJ3UpMldbJH9FwldTVAJ1Mf
	5XXcjOtIuUZ3WsZhI/xAi/0XJNOR9EAJzB6Vr+RPjjf6HAUgbd7ybk+iBED6+s1N5QB2K11RqZ1
	H13fNaqECtdh7uNJcuC1/ElyZUPSE0p++R5bG1oFwkPSAIlVufNR6aHRPUvF59hTMWWywbjvbhS
	xWbfd+r/7BqTDr3HqLt+dW4cBwK1fwto0sUL69KW6fohsS92O9FdPsClvIcJUxhdHtkEWWMa+et
	gOhYNq3S+64C7j9Pr0ORQfD21HAmWxRgTybZ4zqp1ED9PMN4R75x4z4SQh/s+felCdBmsE0c/Q6
	vUY4bUs61Wb1Uqdtls6mAMvSSaVVlivs+HIhOBonh7iuFUERutclFxhZAC4QD1lFFUkAg9K1S1E
	0phLJQzCjExL/2OAA+uWCRmE36Se11jUGuCRIY74TgGMUunTUwJGNbsyRepYm+f98nh+a3vEdcc
	E+OOHBCJ5Zx1f0X4oZ/xRc3H8OaXYkRoBaTRjId1uz4vBqgaWXNvfOg=
X-Received: by 2002:a05:600c:8b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bd9e0dc0cdmr70750765e9.32.1797577798033;
        Thu, 17 Dec 2026 23:09:58 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ae2b32sm28950535e9.4.2026.12.17.23.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:09:57 -0800 (PST)
Message-ID: <4cd0a00d88b4de55304c3471abd9e1c8c25d8f09.camel@linaro.org>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Date: Fri, 18 Dec 2026 07:10:39 +0000
In-Reply-To: <sashiko-outbox-276349@kernel.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	 <sashiko-outbox-276349@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

On Thu, 2026-12-17 at 22:48 +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 18-patch series:
>=20
> - Patches 1-6, 10, 13, and 15-18: no issues found.
> - Patch 7 ("iio: adc: s2mpg10-meter: add external shunt channels"): 1
> =C2=A0 potential issue (1 Medium)
> - Patch 8 ("iio: adc: s2mpg10-meter: apply DSM offset trim worka..."): 1
> =C2=A0 potential issue (1 Medium)
> - Patch 9 ("iio: adc: s2mpg10-meter: add sampling frequency control"): 1
> =C2=A0 potential issue (1 Low)
> - Patch 11 ("iio: adc: s2mpg10-meter: add accumulated energy chan..."):
> =C2=A0 1 potential issue (1 High)
> - Patch 12 ("iio: adc: s2mpg10-meter: add suspend and resume support"):
> =C2=A0 2 potential issues (2 High)
> - Patch 14 ("iio: adc: s2mpg10-meter: add S2MPG11 support"): 2 potential
> =C2=A0 issues (2 High)
>=20
> Detailed reviews have been sent as separate replies to patches 7-9, 11,
> 12, and 14.

These break down into three categories, and two are covered by the=20
separate sec-acpm MFD prerequisite series referenced as [2] in the
cover letter:
  https://lore.kernel.org/r/20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linar=
o.org

1. cache poisoning, CTRL2 is non-volatiloe (patches 8, 11, 12 a&b,
   14 a&b):
  * patch 8 (medium): failed DSM trim write poisons REGCACHE_FLAT
    =E2=86=92 fixed by REGCACHE_FLAT_S.
  * patches 11, 12, 14 (high): non-volatile METER_CTRL2 breaks
    s2mpg10_meter_latch() =E2=86=92 fixed by marking METER_CTRL2 volatile.
  * patches 12, 14 (high): regcache_drop_region() returns -EINVAL
    on REGCACHE_FLAT =E2=86=92 fixed by REGCACHE_FLAT_S.

2. updates bypass ACPM masked RMW when non-volatile (patches 7, 12, 14):
  * METER_CTRL2 is volatile already with the fixes above

  * METER_CTRL1 (0x00) is still cached: any future Linux NTC driver will
    share the same meter regmap (so Linux-side NTC_SAMP_RATE updates are
    preserved), and only ACPM firmware changing NTC_SAMP_RATE behind
    Linux's back after probe would be clobbered. I have no reason to
    believe that that's the case at this stage. If the firmware turns out
    to modify NTC_SAMP_RATE at runtime, METER_CTRL1 can be marked volatile
    in the future in sec-acpm as well

3. torn snapshot of st->int_rate and st->ext_rate (patch 9)
  * valid concern, but
  * the torn snapshot only occurs on concurrent writes to both rate domains
    during a read, if preempted across two separate concurrent sysfs writes

Cheers,
Andr=C3=A9

