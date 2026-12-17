Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545438;
	b=Fqk8zbt3G5WtP0OBEubq1LRKTiIevzqVCKaqjhWIkYZjpKMoIh7aGM2lpn8kso0ffTyj
	 C303sQDaoyais9Fo50Vllko/lMxFb3Qwa/jvXgW3B3N65q2nywshI1Apu726gVtiOz00X
	 rAydbCNQBFJca+3FeVxaUfvvmZIoJkG5a7N+KuJa/dI5OI6cE/Y/Y79muxRlwRhSwQvJ+
	 m0Q4d0l2ukRpZx5NxjYJ6rmyxPxb0AJXmBQL/RYo6X/nhLbILHF36y8PAUpfTSIqMzj+l
	 adcvwUkramnciHss6FFrwhm8tOOvFycMwRTnvPkYQ9uW+HBqwv2pvZWcOuxVXc7W2SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=b9iy9F5I5jNytHSEMhXqegmG7JkEssIHBd3d2loXnbY=;
	b=BlKHA4PV/3fk1x7DKX8jMscQTHLxK8SDvyWjCeQJ/EI9liC57VIGCvzNNRvJerBZYAXw
	 ZfIXZVLgzeK6T1Uey3dZJzhSCuQfwYb7X8SNvXo2PM2371S6eUZVl7/Hh2Osp51j/oCXA
	 gSsisrb/AeKiWcgn2vYVEF9sbFoe+4wSEII37t+PbtMgEh1CRsnxVam7C2B9m7Xb44xN6
	 gN4S83tWNe0DAec8Zlsp6kHw4k4fLWqWz4iMKn/vi1kfAmq/5qeGPzvKaw5qR54LrFYQ1
	 QDWdI8Zv8RGEj7eM2CrqcZDv4zTlgm/dQRodq/Izeens8njv0jsXHPhqr7ljNUC4i5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="5TlD28/d";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91CB606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 22:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91CB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=5TlD28/d
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71e022635e7so712007eaf.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545437; x=1798150237; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9iy9F5I5jNytHSEMhXqegmG7JkEssIHBd3d2loXnbY=;
        b=5TlD28/dTIbHa9rYqWFDCKJY6BXfqezhxUCYoua2L3LjgOX4Yqj3HTOpTP1qlrlLfX
         OZfDj7U4kZt0jEeH4DqQSSmgpeOkLV1a04H/S5EuNgGugZszYU62aRKOUvCzPAuqlWKQ
         P4cXLOpm/AeDaChRPW1JWWcQY4/GcWAS0JaWkz32/cw4XLumZ2SPaalmPyQcpPkPs4Oa
         0F73XCSPSVvnNMWmk9cPWG8fvuaspCbimwbURAN9W5lawvbq97L38r1LJytbB83tGwxb
         PMNE8EnnHvEE382eiq4MuybeU8QZfGxXulSKIW6FQ0qUxzPNRRbPvKMHsYtpd1e6odmo
         O5NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545437; x=1798150237;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9iy9F5I5jNytHSEMhXqegmG7JkEssIHBd3d2loXnbY=;
        b=JDF9DmUsULl3sT51vqkomN7khQw30wmFerZMYVZ18SXYgVWWwMTH5+vQPo+KidL1Rb
         WWSndKszvuTHH7IUEvElKKCe7WOULUWkqH2hVu0UWWaIgrtlSq3dfRcvle2wly5ZK/7N
         sFdpkzoVtf6YTF9qOFSzK2ed70kFyUhGgyaQOXD1wCC9D70lakU1E8X+G05iw+sUDMFz
         z15owQtglxCgeJrIpRdU6VCkY7wOkqBSprlFgAhqsG0pw06hy4wfJHGS/+wJncHeUzww
         WpGQTXnRD/Itn73iTB0pgEIqwrOMt/NMc3qSJi7LP1V2BdzMVZJf0zMTnVohPjbFxSs0
         XeTw==
X-Gm-Message-State: AB4q+uE5DYcMb52I9cIJBWh2sQEHrc/41DS3n6ovYwjRmzGUP3rwuEqy
	AbvH/o6cYAD1chjRMqHxo//1m9esJHtms/SbFtR8RIleIOMi2h1dQVW7pdMr/y/5mB5xBKBbm3U
	P5tUPfmY=
X-Gm-Gg: AZFdTZc5+R4l7wRz5sEt0qBVWykx6ZitjmPtdkf6zRFAghbo8bPztMaSh87/xJix5HZ
	58TOHatGIKEITaKuK3zjqY7axfM18hXNBSaSYlximL9GDqxCH3ol5Xa9GYG09f9opFlBXOSPTr+
	mMFIJj1dg28yIkJ0K2Jkih1PLlduoisVdFhqQbQuKwEDO6S0RMXyibDqDbSOL69Bd47LiUqcrnC
	TGQZuxCGIczFVeqY/WPsg6SLG+1Scff70/sOJ3AIr+Pd5pwpmJtWwWGcCed9bMOohuz8YRy3jeP
	+MsGXtitHu5peUIPtS8s7ODKy6pTUnfaG1L+fSqsgK9MgUcpAE5M3iB1ZAYVEEFcnu+4R2tToEb
	jdsJsUpjYduU724tAvBklfY6uXc9Rc/yZ7v8XBVdlxn6ryDL58CQz+Sfc/mSuamJPpyV7sJHazI
	CdAxxVR4W0ZEEuW2XKj7drlvkWvxX6U1LjFX9pjLmqSSR5O+zWGK9yAlo17UPI/t604Z1Rl/pcv
	js+7tl1+g4oifbVJlHwuqBUxZh+vYQoyQHXDqqrRXHjwbtJHHYhLEcVYwXFy1FfFNM89rLgrk7G
	tzmKna14r7sxj5TPHdgN45recTmcpj3jXpoh8AJZBEmq8ytgBZ6qT8Q=
X-Received: by 2002:a05:6820:c90:b0:70a:598b:12a9 with SMTP id 006d021491bc7-725d9741aa3mr2378372eaf.53.1797545436599;
        Thu, 17 Dec 2026 14:10:36 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614672dsm9468947a34.4.2026.12.17.14.10.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:36 -0800 (PST)
Message-ID: <fa99796f-f48d-4bae-b2cd-98ac536ce31d@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:35 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 1/5] dt-bindings: net: add support for Toshiba
 TC9564
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <sashiko-outbox-178426@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-178426@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 10/19/26 10:01 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential issue(s) to consider:
> - [Medium] dt-bindings: net: snps,dwmac: invalid items list under reset-names
> - [Medium] dt-bindings: net: snps,dwmac: missing toshiba,tc9564-xgmac in snps,tso rule
> - [Low] MAINTAINERS: wrong filename for toshiba,tc9564-xgmac.yaml binding
> --

Finally getting back to updating this series...

> commit a79ac6443d5804b83846d7672a48631fcd49b078
> Author: Alex Elder <elder@riscstar.com>
> 
> dt-bindings: net: add support for Toshiba TC9564
> 
> This commit adds the devicetree binding for the Toshiba TC9564 XGMAC
> Ethernet controller and updates snps,dwmac.yaml to allow up to three
> resets.
> 
>> diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
>> index 2218a492817fd..ace827ee4eb6c 100644
>> --- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
>> +++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
>> @@ -120,6 +120,7 @@ properties:
>>           - starfive,jh7110-dwmac
>>           - tesla,fsd-ethqos
>>           - thead,th1520-gmac
>> +        - toshiba,tc9564-xgmac
>>           - ultrarisc,dp1000-gmac
> 
> [Severity: Medium]
> Should toshiba,tc9564-xgmac also be added to the compatible list under
> allOf in snps,dwmac.yaml that guards snps,tso?

Yes, this is why I was seeing errors when trying to include "snps,tso",
and adding "toshiba,tc9564-xgmac" to that list in "snps,dwmac.yaml"
makes that problem go away.

> 
> In Documentation/devicetree/bindings/net/snps,dwmac.yaml:
> 
> allOf:
>    - $ref: ethernet-controller.yaml#
>    - $ref: snps,dwmac-common.yaml#
>    - if:
>        properties:
>          compatible:
>            not:
>              contains:
>                enum:
>                  ...
>                  - snps,dwxgmac
>                  - snps,dwxgmac-2.10
>                  - st,spear600-gmac
> 
>      then:
>        properties:
>          snps,tso: false
> 
> Because toshiba,tc9564-xgmac.yaml references snps,dwmac.yaml# and
> defines compatible solely as const: toshiba,tc9564-xgmac, omitting
> toshiba,tc9564-xgmac from that list causes snps,tso: false to be applied
> and rejects snps,tso in the new binding and its example during
> dt_binding_check.

I will implement this fix in version 2 of the series.

>>     reg:
>> @@ -174,17 +175,24 @@ properties:
>>   
>>     resets:
>>       minItems: 1
>> -    items:
>> -      - description: GMAC stmmaceth reset
>> -      - description: AHB or OCP reset
>> +    maxItems: 3
>>   
>>     reset-names:
>> -    oneOf:
>> -      - items:
>> -          - enum: [stmmaceth, ahb]
>> -      - items:
>> -          - const: stmmaceth
>> -          - enum: [ahb, stmmaceth-ocp]
>> +    maxItems: 3
>> +    items:
>> +      - oneOf:
>> +          - description: GMAC stmmaceth reset
>> +            const: stmmaceth
>> +          - description: AHB reset
>> +            const: ahb
>> +          - description: MAC reset
>> +            const: mac-reset
>> +          - description: PMA (Physical Medium Attachment) reset
>> +            const: pma-reset
>> +          - description: XPCS reset
>> +            const: xpcs-reset
>> +          - description: OCP reset (deprecated)
>> +            const: stmmaceth-ocp
>>   
>>     power-domains:
>>       maxItems: 1
> 
> [Severity: Medium]
> Does writing - oneOf: as a list item under reset-names:items cause
> dt_binding_check to fail?

Why yes it does!  I neglected to actually include "snps,dwmac.yaml"
in my DT_SCHEMA_FILES variable when testing...  I will do so for
version 2 of this series.


> In interrupt-names earlier in snps,dwmac.yaml, items is a mapping:
> 
>    interrupt-names:
>      minItems: 1
>      maxItems: 19
>      items:
>        oneOf:
>          ...
> 
> With the leading hyphen in - oneOf: and without minItems: 1, items is
> treated as a 1-element list rather than a schema applied to each entry
> up to maxItems: 3. This conflicts with maxItems: 3 in the meta-schema
> and rejects multi-entry reset-names such as the three resets in
> toshiba,tc9564-xgmac.yaml.

On this particular report, I will correct this by adding
"minItems: 1", dropping the "- " before the "oneOf:", and
reducing the indent level of everything under the "oneOf".

>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 149bc44003bda..55ead3d1007a8 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -28305,6 +28305,13 @@ S:	Maintained
>>   F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
>>   F:	drivers/misc/tc9564-pci.c
>>   
>> +TOSHIBA TC9564 DWMAC ETHERNET DRIVER
>> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +M:	Alex Elder <elder@kernel.org>
>> +M:	Daniel Thompson <danielt@kernel.org>
>> +S:	Maintained
>> +F:	Documentation/devicetree/bindings/net/toshiba,tc9564-dwmac.yaml
>> +
>>   TOSHIBA WMI HOTKEYS DRIVER
>>   M:	Azael Avalos <coproscefalo@gmail.com>
>>   L:	platform-driver-x86@vger.kernel.org
> 
> [Severity: Low]
> Should this file entry reference toshiba,tc9564-xgmac.yaml instead of
> toshiba,tc9564-dwmac.yaml to match the file created by this patch?

Yes, this is a mistake and I will fix it in version 2.

					-Alex

> 
> お伝え
> 

