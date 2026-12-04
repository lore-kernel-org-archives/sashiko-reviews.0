Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370121;
	b=WEUQ7SQCMQSXKjP/GUai/wXi/PM8lb98itMgQE9AEeMGn1Rdxd5Lx6kfw2s0w36JL/zO
	 mjKsCom/rQXfVmukeLAtZUdz6EU7UhPoPNnosA8HuT7HXUBRytQ4vzVmNnruqlU/Fe7Eh
	 Cm24zC6bnshfEt03zCiiRtXHFspu/AWO5FSrzkSZvCwVITnHZSAaz3I9rHP3+yHbh9Sgj
	 uHRW0WHu1GWsuL+6JSdtvTB7xPwKrqsvErvRRQGVLe8COrc8+lPv4O5cIq+pBDCuZCZAm
	 doZgaKlzhf6Js7MwWzbX48+olisLOMEzFqCMRGcX/Zb5brKlqyR9k+hb3riGUrBa56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370121;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=j/iYfaBrM9m8YbxpcEnLuQoDc72rXtq2PxwwOIQ7mO8=;
	b=GQHcnXBTcPSlazCgbXsY3LaN90IeZq5+ogx5VMzLOUaKRbZ74yaDXmJ8it10YAalssQQ
	 F4ZZxQ2FE6DVBkj3kdHYGIUv3CkcFmSh9RO3XEGP9dogeRXPPq5apetbRg9IxbrPvMBpP
	 +SUBRH06lJ5so8HiQKJIaB/YM4SjjLtFxipdZtHz9zWP/KC85CK7yLU3p7ZHX5OadrQSc
	 uoc2o4eUeSf7l9+9q8jLphDW11MRbJ1QFpPOwVp4MYnxbaICRgTZAW+ABKyVnZvBWRuTw
	 0hJfkeNsfmIPUgNB5rSOOXWTBxnghZPCBtY0dYGA0qGGBqAPtUgwi3YKrvZlflGkiDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.146
Received: from out28-146.mail.aliyun.com (out28-146.mail.aliyun.com [115.124.28.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8A3606A681
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 07:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8A3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08234923|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00666303-0.00011061-0.993226;FP=7953842781505062288|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kGQo08i_1796370109;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kGQo08i_1796370109 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 15:41:50 +0800
Message-ID: <28713275-39ef-44cb-a2c3-3e7aca421106@motor-comm.com>
Date: Fri, 4 Dec 2026 15:41:48 +0800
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
Subject: Re: [PATCH net-next v18 4/6] dt-bindings: net: dsa: add Motorcomm
 YT9224
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
 <20261202084022.3716891-5-kyle.switch@motor-comm.com>
 <sashiko-outbox-247372@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-247372@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/3/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] dt-bindings: net: dsa: motorcomm,yt9224.yaml duplicates
>    motorcomm,yt921x.yaml
> - [Low] dt-bindings: net: dsa: missing reset-gpios and unused includes
>    in yt9224
> --
>
> commit 827082185ba0054b4f8cd0011f638e983d5ab730
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> dt-bindings: net: dsa: add Motorcomm YT9224
>
> This commit adds a new Device Tree binding schema for the Motorcomm YT9224
> Ethernet switch and adds the schema file to MAINTAINERS.

Considering that these are different series, and currently only 9224

has been added, with 9228 to be added later, a new file will be used.

>> diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
>> new file mode 100644
>> index 0000000000000..01b61b47d3726
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
>> @@ -0,0 +1,142 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/net/dsa/motorcomm,yt9224.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Motorcomm YT9224 Ethernet switch
>> +
>> +maintainers:
>> +  - Kyle Switch <kyle.switch@motor-comm.com>
>> +
>> +description: |
>> +  The Motorcomm YT9224 is a member of the YT922x Ethernet switch family,
>> +  with 4 internal GbE PHYs (Port 4-7) and 2 SerDes ports (Port 0 and 8).
>> +
>> +  Any port can be used as the CPU port.
>> +
>> +properties:
>> +  compatible:
>> +    const: motorcomm,yt9224
>> +
>> +  reg:
>> +    enum: [0x0, 0x1d]
> [Severity: Low]
> Can motorcomm,yt9224 be added to an enum under compatible in
> motorcomm,yt921x.yaml instead of duplicating the binding?
>
> Neither schema enforces port or PHY numbering rules beyond referencing
> dsa.yaml#/$defs/ethernet-ports and /schemas/net/mdio.yaml#, and
> motorcomm,yt921x.yaml already documents several switch variants with
> different port layouts that are handled by the same driver.
>
>> +  mdio:
>> +    $ref: /schemas/net/mdio.yaml#
>> +    unevaluatedProperties: false
>> +    description:
>> +      Internal MDIO bus for the internal GbE PHYs. PHY 4-7 are used for
>> +      Port 4-7 respectively.
>> +
>> +  mdio-external:
>> +    $ref: /schemas/net/mdio.yaml#
>> +    unevaluatedProperties: false
>> +    description:
>> +      External MDIO bus to access external components. External PHYs for
>> +      the SerDes ports (Port 0 and 8) are expected to be connected to the
>> +      external MDIO bus, but that is not a hard limitation from the chip.
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +
>> +allOf:
>> +  - $ref: dsa.yaml#/$defs/ethernet-ports
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/gpio/gpio.h>
>> +    #include <dt-bindings/leds/common.h>
> [Severity: Low]
> If this remains a separate schema, should properties include reset-gpios
> (as in motorcomm,yt921x.yaml)?  Because unevaluatedProperties is false,
> omitting reset-gpios causes dtbs_check to reject switch nodes that specify
> a hardware reset line for the MDIO bus core.
>
> Also, dt-bindings/gpio/gpio.h and dt-bindings/leds/common.h are unused in
> the example below.
will be removed. thank you.
>
