Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622309;
	b=Q6+yzzwjKNWYUP/yJ9+A9rYfp2FI4FkAHUiKtFmufdVC0jfWhzTb9pR/gju5Oye25rXG
	 Y0HGJPYFIb7/bGbnZ+muhZvtcPZfGm2PFiKkbbivZCjPzY9jRce3C7d4mWZvP1NWBWA8y
	 6QSOiHdEGL0HJuRye+gFEg62X5jZblf+Xy76oDJXgmefq3WAUMViou6Mh++ptoE2hx2v+
	 KfiHhUmkrdpWu5qThyVrfPq8NSes8QuJzDDtzjPu25jUwcGecqjjt0R6auIOHh3fx58LZ
	 D5NF4hzsH5ifwWk96Y5R5XcHtqbF5Kes+kQHH2vG/jcAIdBrbEN5qF5SEe6RVhiVZiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622309;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=fJIGxkV4mUyTF0EZYF9lDZnpH17Ex432cw9L1RC/4hk=;
	b=WyYoW0dcoOr3JFfA8w2lGssG0KLBEQT690TE76OcmzCAtwIb2T+K+Xfxq3TKqpcN5OJU
	 xkYR+ua7KIJeUDaABh5jcts/1Jw1QGZ4cW+sL+D6C8KosxoXHB7z8koxECN1PZUbWjRXa
	 TgA3eOGNFj4y4zECP4l3MlqQskfDNqGRqBIDLlSnMNyp2QDUsBa9tgKwKIHHToefzuw+t
	 XtZAIfKOMvN3MsHl+wYGrd/v4VZymIsS3mowRJ9YAOgiahG8nquC6f0Svy0rgb9jl5wEJ
	 0vl3totE/ZSacQbPBq9ivFfQuglTnqFPjScqf4Uz6F3NQPj3oLBgdqP8n/8jXC7bTIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VEI1shtg;
	arc=none smtp.remote-ip=210.79.60.174
Received: from mail-m60174.netease.com (mail-m60174.netease.com [210.79.60.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43574606A683
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 09:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43574606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VEI1shtg
Received: from [172.16.12.74] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72bab2adb;
	Wed, 30 Dec 2026 17:18:17 +0800 (GMT+08:00)
Message-ID: <793b211f-3870-4dd6-8778-3b8bf1f8aa6d@rock-chips.com>
Date: Wed, 30 Dec 2026 17:18:17 +0800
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
Subject: Re: [PATCH v1 1/2] dt-bindings: phy: rockchip: usbdp: Add
 rockchip,dp-lane-polarity-inverse
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org,
 neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
 <20261230090012.347079-2-damon.ding@rock-chips.com>
 <sashiko-outbox-292548@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <sashiko-outbox-292548@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2c63e3ead03a8kunma4f9515881580
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGRoaT1ZKQx1NTUhJGU
	0eSkpWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=VEI1shtgivQh3uTP1P8s099wbCGp86IiAkRE1CKAKQKDX+sPkV8HA+nqYSpTqArHPzNPmZYMYHvcg2s56HKl5qtyJNpFSkBU2YCuIemcyEPQHykBgDYGHGjjRUG5PzFnyY59N48mPR2lx/J7dzpmWo4JPB88GDBTr/OMg8oH6l0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=fJIGxkV4mUyTF0EZYF9lDZnpH17Ex432cw9L1RC/4hk=;
	h=date:mime-version:subject:message-id:from;

On 12/30/2026 5:07 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: phy: rockchip: duplicates generic tx-polarity
>    binding
> --
> 
> commit aa35b18de7aaa319e75ac64b55df7a466500a905
> Author: Damon Ding <damon.ding@rock-chips.com>
> 
> dt-bindings: phy: rockchip: usbdp: Add rockchip,dp-lane-polarity-inverse
> 
> This commit adds the rockchip,dp-lane-polarity-inverse boolean property
> to the Rockchip USBDP PHY binding to invert DisplayPort TX lane
> polarity.
> 
>> diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> index 89efaf005a7b0..25123b9ecb16f 100644
>> --- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> +++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> @@ -67,6 +67,11 @@ properties:
>>         phy lane1, DP lane2 on Type-C phy lane2, DP lane3 on Type-C phy lane3. If
>>         DP lanes are mapped by DisplayPort Alt mode, this property is not needed.
>>
>> +  rockchip,dp-lane-polarity-inverse:
>> +    type: boolean
>> +    description:
>> +      Invert the polarity of the DisplayPort TX lanes.
>> +
>>     rockchip,u2phy-grf:
>>       $ref: /schemas/types.yaml#/definitions/phandle
>>       description:
> 
> [Severity: Medium]
> Can this use the generic tx-polarity and tx-polarity-names properties
> from Documentation/devicetree/bindings/phy/phy-common-props.yaml instead
> of adding a Rockchip-specific boolean?
> 
> Commit fceb17ac05e7 ("dt-bindings: phy-common-props: RX and TX lane
> polarity inversion") added tx-polarity and tx-polarity-names (including
> "dp") with phy_get_tx_polarity() in drivers/phy/phy-common-props.c.
> Adding a vendor property duplicates it and creates a permanent DT ABI.
> 
> Referencing /schemas/phy/phy-common-props.yaml# here (with
> unevaluatedProperties: false) would let boards use tx-polarity =
> <PHY_POL_INVERT> and tx-polarity-names = "dp" instead.
> 

Oh, right, I wasn't aware of those generic properties. Will fix in v2.

Best regards,
Damon

