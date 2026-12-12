Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108292;
	b=LLEUnwOGJ3k9n3RD+NL5u2WoYibMTyeLL+o/FAYm2OVCS9hG0WVeZ8JsTe9UQpO8n0ka
	 o4WTrMTgNyAHMbLYnWVi57iVKC7IqLz8qwjI70/dSY2VMrAvV8WPQtjqWfVJL0Dddt4mu
	 8osAv6Dc5iVMgsLgbl7Q7YVUy6CNXXIaVRiuIJE/lQc2oNHuozbT+iS0yVRzVaxGBh1sq
	 +elASi0mhxAMe/lvCeZhiqcmtkczD6S/K8nK+Y+b0i4o+mI4IfQh7Im16lcB24JRAcyoS
	 NVyE/rmXUK8nQspap/piMcloFmRER0UFIItuKycOah7/6e3wwphd2UXpgTUYEF/7w+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=loIhYGCI9uAqsenspv5yIQ+5g41LJzxPjj5aP546I1w=;
	b=PwDYjFo4wyjvvqw4ThFEDX7n5qxIZIQ95gOzkpiVkCbtDUH7D/LaMIxi4ueoXSA2eaop
	 x3OspO1tvOye50jBbOfC1Pu3DbS2tG+hDrQsI+Gx7q57ytkUA1I63ugpSn/OKAbx1bMBx
	 6OMOy0rZUyq7vPWFxEhKWiPKPTHZFiKk32OookrgELXfCJxNelLe04he8yJypHA47E98n
	 Ajnxnuz1MBCJEkVv82q2AdSWWjZwVWFeTdt8bPvW7Dco01RZArWZEmnEUGjmuolbvlp0h
	 tIKMaexxUznRo28TdwUe46ohUCM0cs3rb3HOePzvHvk8Hs/1YNCK1MV46Fse5b/92Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kNQ9/DrM";
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A414606A31D
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 20:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A414606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNQ9/DrM
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso1493435e87.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 12:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797108290; x=1797713090; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=loIhYGCI9uAqsenspv5yIQ+5g41LJzxPjj5aP546I1w=;
        b=kNQ9/DrM6ajPV1uLtQOyrttjdLpniIw+2qYZQmzwZ+uwfVcE3lgwuEla0O22vmaWOj
         8uuPV/Zm/y7N7OCtFRvPXTPEIn34yL8vDwxly5sJ2UBnkv9dOlcrOerevhxal1L+qfXk
         0MVZ/IKuWtFlRSt/MS223vK8915uVVN4s3AgcA6EgX8hmGshJme139hNt5vqpW1l86ST
         zKk7npTOdtbiSNZuuFkNNGDIV2G+5t7qUz4AZYXbKJQYJb3oRhtW6/6yuDEIUQrQpu2x
         KnQ6AFOebbCXInKww/Dcv7pwR1FjaupptpbQsRILCMeNNy1zHZ7VOQVxXaRYmTIyNFJN
         RLsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108290; x=1797713090;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=loIhYGCI9uAqsenspv5yIQ+5g41LJzxPjj5aP546I1w=;
        b=UwVRNS3aFl7B7Sq44zfWus5+GSy6VlHIqageJKM+ev8BZHPWn47Ce/6cZ2IqRxVTZc
         kkLtXumLhwInH5u7x95Eos+ZGt9RXuFXAdwpe49JbtxFclEwq1dHp72m8OVW9/E2goUF
         IryiQVVk3OLugqqJBAljUyzyPrpXjfpjDcQINfXihLZTOTGl9tR2JpC771yIentNBkld
         MQU5shAV3l82gpi73BVn5lYvMlgYjcb1cOqIx+F0ny/r11dTwAXwIMpP9CVG+ff9s/mn
         PXrLpxMMS7ISN0OvI0HHwFC1rVnGPiDHMAY2DCbwDyVghYwrn6LaeGgeqE0e9EdfPfJu
         IbMQ==
X-Gm-Message-State: AB4q+uHFEE64cJgUtnMXrEvu4JMa0TUQDC6L4uVzWL4eFX5t52ZBcGvg
	HsJPWqJYrpeOWh3gq0mLiqd1NaXHJ+/XJANx87FJCqNxJkRhvhfJp/4JqW9YjWtjcT0=
X-Gm-Gg: AZFdTZckVKeZTxg668u6EQB9Vvx6lgOIy6Qbf4A3VcCORLFGJxjc81605+ntlzKzfeh
	tdIAk9I7ke2VmAIKACSGlXojY7gwkzpobqnhgHL1yKJCNlHRXhj603rBQhzDbah4yfEpD7zgSGh
	uVeaCJC1UExBrl/JtZQ7R7bEr85lqZ0n77Bf1Xu3XBn0XWjMQfDokEZpZNEp0M4lUFNvGQRFo/L
	y6CupEq55V6hJN7mTVpCc4pp5oR0U02ALQODbHKNDIZyU25TMIwWxrYogKKMEyMOyeQ6WEtWQ16
	weHYLvSEXtUXpybOKXzWUesHT5afxZej9rRqYKhUpoEh/KHSmLE19U3hychRMsKWcHs5zCopHBP
	teEWzSBlahQx+dmK8mIGMRRQEgIf86WV0L3C5h2p1+69zmg2VQ2al1MwvGdiJVQfa1wmkRSXL2L
	Uoef2fA1d6hO6CJgMS+1VMps/1cvi+U3NdnNq6I7r/qeLfouO2df0KRAncp5Iq5fTCyTZD/nz1x
	ao+Bq1g4aryRaBPVEVOSGBd9zyMOFlUqrAyS84GmHdqcS7k6XIt5LzfYmXqe6EqzEMofrpfMmmE
	FKqYRV9efCCG8AGx2a11gbKnc8g3tndS6ov0FDdDrDpr8R0LnvGVrewlaQ9LXl17FGc5uTIoabH
	mxypmrw==
X-Received: by 2002:a05:6512:3e1c:b0:5c3:36ad:3736 with SMTP id 2adb3069b0e04-5c515f6d599mr496246e87.52.1797108290097;
        Sat, 12 Dec 2026 12:44:50 -0800 (PST)
Received: from [172.18.0.9] ([213.176.17.252])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89b67sm300809e87.21.2026.12.12.12.44.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:44:49 -0800 (PST)
From: Neko <nekodevelopper@gmail.com>
X-Google-Original-From: Neko <neko@altlinux.org>
Message-ID: <7587a32a-f0e7-491e-bc46-2ae462040fbd@altlinux.org>
Date: Sat, 12 Dec 2026 23:44:49 +0300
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
Subject: Re: [PATCH 1/2] dt-bindings: media: i2c: Add ON Semiconductor
 LC89821x VCM
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 media-ci@linuxtv.org
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-1-6cf5f1e1f5e0@altlinux.org>
 <sashiko-outbox-265980@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-265980@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/12/26 11:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] dt-bindings: media: commit Author and Signed-off-by email
>    addresses mismatch
> - [Low] dt-bindings: media: onnn,lc898217xc example uses 1.8 V rail for
>    vdd-supply
> --
>
> commit ef8bf580a8d47b2a91738c4ec99ec81a36a277db
> Author: Vasiliy Doylov <neko@altlinux.org>
>
>> dt-bindings: media: i2c: Add ON Semiconductor LC89821x VCM
>>
>> Add devicetree bindings for the ON Semiconductor LC898217XC and
>> LC898219XI closed-loop autofocus voice coil motor controllers.
>>
>> Signed-off-by: Vasiliy Doylov <nekocwd@mainlining.org>
>> Co-developed-by: Frieder Hannenheim <git@fhannenheim.net>
>> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
>> Signed-off-by: David Heidelberg <david@ixit.cz>
> [Severity: High]
> Should the Author address match the Signed-off-by address?
>
> The commit Author uses neko@altlinux.org while the Signed-off-by trailer,
> the binding copyright and maintainers entries, and MAINTAINERS all use
> nekocwd@mainlining.org, which triggers a checkpatch.pl mismatch warning.
Will change to neko@altlinux.org in next version
>
>> diff --git a/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml b/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml
>> new file mode 100644
>> index 0000000000000..2508f88313bc3
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml
>> @@ -0,0 +1,59 @@
> [ ... ]
>
>> +  vdd-supply:
>> +    description:
>> +      Regulator providing the VDD supply (2.6 V to 3.3 V) for the controller
>> +      and voice coil driver.
> [ ... ]
>
>> +        camera-lens@74 {
>> +            compatible = "onnn,lc898217xc";
>> +            reg = <0x74>;
>> +
>> +            vdd-supply = <&mt6358_vcamio_reg>;
>> +        };
> [Severity: Low]
> Does mt6358_vcamio_reg match the 2.6 V to 3.3 V requirement documented for
> vdd-supply above?
>
> In arch/arm64/boot/dts/mediatek/mt6358.dtsi and
> drivers/regulator/mt6358-regulator.c, mt6358_vcamio_reg (ldo_vcamio) is a
> fixed 1.8 V regulator, which contradicts the schema description and can
> mislead board devicetree authors.  Using a 2.8 V supply phandle such as
> mt6358_vcama2_reg or reg_vcm_2v8 would match the documented range.
Will change to reg_vcm_2v8 in next version
