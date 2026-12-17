Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797520034;
	b=sWnKNgsIr7wtBABW2s3vXRWirlOZUug/r4unFXpmJbc6+p/ohIUYqBL3SilzsoENQy/Y
	 D80Vmw9NyVeXH6vQJLvjKj6XYgwL1bknL+KqpNppewFGh5O7QJ+b1oW+2MP8DRHe8zAe3
	 BznjPWqVMP8kMAblJNR2mSh04PxXGNGyjgcFsUgRAbrZTtrlSMeyatZlXEG1hrjAXENr4
	 2M/3PVQa5lCAHWVexNjfyDmJpJBcGonA72Gye6U8jIsW+4hznD46F7MIuhrymtr8R/c4y
	 T9cSdjKtUByS1vYavjfzinjEuLLtbkGDS53YgOCbcTjT3Pe+ZHcbQtJIom+UDDwMwMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Uve8weFy5v1cpexMsAsTLvqKiJTNRo+2rEe4Bg49uHM=;
	b=ewN8ftdPMnnsvNL7ExQnrMppD5Dw5g4wHbDH8LUE3oV0S+BL5xWVIUfCs6i8d4AK6Pbr
	 1KTsZMqSVWEdyVNx4QwCjN7pbX1BRH0ZwRjDTaZ13Qp/M84ljkmF5TRaHc5QuSe7oSA94
	 Yn8onpk2IpXucJ0T+blp2RAC8jAIYVEdaGnnzmEz5ilbeE3jXgw7381FKQAF+ktQMDMs0
	 m/DXlGtcIzqUEzwllwwzx5C5pkaalIC8QbHBHimXhLvRDVVgTcKsx4sFgCIzdr7/0821u
	 AUZM4NIn8m4JUKR/2xDYHDIDoKnCTL1972r4Vo5m5YLjOZLwkhLfOYW4r4Z978Y2S6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWMCqoH4;
	arc=fail smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D23606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 15:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D23606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWMCqoH4
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c560b2eaa55so131178866b.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:07:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797520032; cv=none;
        d=google.com; s=arc-20260327;
        b=MwixCBXGjlT4dc0H8/MgA+0GMyUFJtoeumROQRUvW8YuO4wRBkYN7QVPaOUkW2mKdG
         AVTVOvOmzoQ/qzVpjpKB6vBPex8I+8Km4H40bsy463Tr1VsD+hK45Y2vhutq6adW6IoG
         j4OWUbbJb8rGLgDSkszQ/UTJqkpcnznyZppu83YywxsDZM5cCLanXYxZ4sITubg8x53t
         CPO+P2+VeNMyChKFq9c5Jk8eDOrLHhN7BIY9ibd2wAdzvk7QGBkRGPaQ5jUk7jrmJJcF
         oU+IEWIbk74jc/wy1cmVIHJtGFuEQaFA01Qb8cf87t4fLm/ZDS/+99LwVuzFsImn3NRQ
         ov8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Uve8weFy5v1cpexMsAsTLvqKiJTNRo+2rEe4Bg49uHM=;
        fh=XEWco95XIadBf0EGuL8SOP3Z9W5WCsqKoveSD4qQrFw=;
        b=l4RMMJQfU1Y01ltEacp1ApGwp8g0YKOfnMf2fwFH0HXbCzyAykUXzRZ+uipSDdMTHU
         46Ub4zuhoMtTbtmSMK4RVl9X96ufgdJnsj7576XYKcksL0fCdqbydJ76mBC75n47VPGH
         Rd/EBys07z2zbhAYdDPW2tDexQiRzCI1sQ+eul23Dh/6nadc2wInuUNYa+ZI+G8yuoPk
         OR40s34TTWccxhxH/VG/r3skpiXfsdXwK49prM+evtxyQGAJhRcYGCYg2GOBFBQ7dtLI
         vxOAAmJ7TLvKZmIPdKTmyBZ7UErE8mJszeHdu5/InrgEAaPYwLoQyq8Bu9BUFoQSXYUV
         RDpg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520032; x=1798124832; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uve8weFy5v1cpexMsAsTLvqKiJTNRo+2rEe4Bg49uHM=;
        b=IWMCqoH4usTV+0Lt0lgW7dFS2luepNzt5/dMTpZY90B5rVEwLsCsqk10YOd84YkXwf
         3/JxykPQ27hHYUQO97+RduEjCj6CyUudppdDykBQ5bT1ReQM4PwEP42gyA+MXIat7/dX
         jdH5h/uMAwS2LG4kZVzvASXPEfO4b90756PYwq5fltboRvBWTawTKIhDo6aJEpi2kNXh
         4/nd82UIlRWneCXxtO9f2aFxaXtERHX4Pxy7sqAFX16EGs7ndEmwczff9pjnhpHsCrIc
         D3N2oyQPDhk4UJVUP+NL1Ir6Z7n1FnLXVc22SlUgkDROv0aF8RKcGcM8D6XW62ksaz4S
         zHNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520032; x=1798124832;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uve8weFy5v1cpexMsAsTLvqKiJTNRo+2rEe4Bg49uHM=;
        b=z8I/bZvRpZ9YJr3Ez4sazYs8y/pD0EaJ1/6Goc9wwgn1tyDfjtZq3nPI7EDjeo7Mjl
         1u6Z/tJepFAWAy5PLdrarHRPXJ4P/ZX/4ViBlBItaLKXbGPCa6RxsVOH2YXUlA/I0KFA
         Ge+S9X3UuczZaxk2Rprc/TzVfdcSNYHeHDwWifRsnsBGz/lK2W/vQaqm7nLIpLCBg1ya
         /kmS+TLbpJgXYr/Uop15xj+HUtzL75yG8xQPZnKGfbMfFRpktlZXwvnIGVaZprTipEsx
         k8e7MAdQNPFa/bL/4wz3jbGOPn3g+IYeQ/mEhTb7n4xVdMXQOZQCepr62H+wCzdprQQr
         6Q6Q==
X-Gm-Message-State: AB4q+uEeYh1YTNlI3ID/AjyhuNyrzCtv2qpQCSSabAJz+IEh6LdRaOiz
	BoCy7/JcVquC1fMwaeQ3/gEKGMIPxmfbRb1Aaa8Sx5pyzAMY/ow2ymcQ5jXY8L8y7kYca0XT6nr
	76GMf97vwXU9mOoUWwOwChP+EdrnjA98M4uEH6P+m/iIB
X-Gm-Gg: AZFdTZd38adJbJ7wpkXesAvOMl2iMwI4lo/95zwyVp3WVv91hFRNF4Mp/q9E+MkvnOQ
	0l1mABScXuFwFhfGfdzVc4KSJ437KzJBb992xxHa+yBtXOKp73+EwsawBrirOcm1nzY2au+syFv
	t/OUK4p2HmhXoY1PBM9aLXa9O4qwo0F0YQvcsY+7vFUPdpZ3K3ZDj+WUCV/DXiSCHAre3CycNV8
	HfOTxfQRMA7WGgIOH0nPN/XEKs0YYs858gELqdyNWBkAB2txPEu5emRqkGzEe9BWYbnzdM6gcxU
	3Nuzw6waSnAbROWq397jPNWC+KUiC+AhsilHk7a+ealt8sBAJfZYP1gA40Ajb+1mRHvcQqEkyL9
	sdvHd63Ys9nbfJ5UI/yybyFwfgB5M2QLg47hyXiCAv+qkBcW75kpYanLHwfl+gYM78xIcVEzrKb
	UWPvnJtu3/54uahc6pcbpB6+vPg/JNIPna6sjb3UmS
X-Received: by 2002:a17:907:da9:b0:c55:8fff:b92b with SMTP id
 a640c23a62f3a-c56a36eac08mr156262566b.37.1797520031972; Thu, 17 Dec 2026
 07:07:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <sashiko-outbox-270808@kernel.org>
In-Reply-To: <sashiko-outbox-270808@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 23:07:00 +0800
X-Gm-Features: Aa3M54pj5_ajj5RRh4VNKhb1y_KmAqDsT-cJgzApyrcYFxgRBBOHjx1dfW-XJCg
Message-ID: <CADOC9A-94K5wVyoo8OwY8YTg7H7p79d6+iW=hzX2ooFxi+KQFA@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> [Severity: Low]
> Should sc8886_vbus_get_voltage() clamp the DAC voltage to
> [SC8886_OTG_VOLT_MIN_UV, pdata->otg_low_max_uv] before adding
> SC8886_OTG_VOLT_OFFSET_UV?
>
> SC8886_OTG_VOLT_MASK spans 0 to 32.76 V, wider than the 3.00-19.52 V
> (SC8886) and 3.00-22.72 V (SC8886S) low-range limits.  If BQ25703_OTG_VOLT
> holds an out-of-range code from reset or firmware, this reports a value
> outside the regulator range and can trigger reprogramming during probe.
>

This matches what Weihong Guan observed on SC8886 hardware:
with OTG_VOLT = 0x0000 and the range bit clear, the getter reported
1.28 V. The datasheet says out-of-range DAC commands are ignored, so such
a code does not represent a valid output voltage.

Out-of-range values should return -ENOTRECOVERABLE instead, including the
0x00 reset value; regulator core then programs a valid voltage from the
DT constraints during probe.

Will fix in v4.

> [Severity: Low]
> Is this comment accurate about the intermediate voltage staying below the
> target?
>
> Setting SC8886_OTG_RANGE_LOW first drops the output to V_old - 1.28 V
> while BQ25703_OTG_VOLT still holds old_field.  Whenever V_old exceeds
> V_new + 1.28 V (e.g. 5.00 V to 3.00 V passes through 3.72 V), that
> intermediate voltage is above the target.
>
> The write order keeps the intermediate voltage below V_old to avoid
> overshooting rather than below the target; the commit message has the
> same wording.
>

Agreed, the comment was inaccurate. The write order still avoids the
+1.28 V step above the old or new voltage, but for the low range the
intermediate is V_old - 1.28 V, not necessarily below the target.
Will fix in v4.

Regards,
Jun
