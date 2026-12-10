Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892630;
	b=Ev8F0sLT5o+I9v9nBsRRqPs25Y5AerK3RT7cMPhKaHKvg1sFBvfj8q29p1UISRSIlE4W
	 ytp91mACP/I4sGdRQ0faFiSmfcSumMn89ADoHkCFmWBpvnPKQYpdMcU5YYQOmqRX1H76f
	 hsonu3qloIyXVJi6fZtgxGjJ5BENxOgyaGZbQZkAiGxEGipg3D0rvCQHs3ciQensDFMc9
	 NwL9eXKNAYsQlIuFXqW3W6YpRgVK3YXZJ/ws2m478ahVbHLL9hxRXDA/8sSA1m4ghip6u
	 XeLk+F+eBmmKVy8Qbc18Fo+T4AmT00ECDTiGJKVKzuM9Z/JvpnNRj0724AoRxWRdNXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892630;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=E/Ilo7na869+cXw0OjePSoWBd0KjOfcIywahgAQJ5AY=;
	b=tCka9mIiPsSNeJFUp1LL28whpWq4PaY3X5zyU5BZyoT1jHul2MuKd5SNDoO/NsnIQRq3
	 Ix0QSeIxgHX+KxB8Hys3U4tmj6x6C9twFs9x9QXgKvXIzE0Ed7SW3lHgwd2Qp3rfCKStP
	 5aTi+F31P73mZklolEKfx5lfb6heOPv8SPSo+5CHTj2AF5WiYTuCFBQlZ1MeAtXcjGdm2
	 +SNdoRlu2x6cHRRg08+yMb7+wHsJbHtHUFWkvpwecduFUMmaxBYjl9ppwdRn7AfdhwtRM
	 5D7NCz0wAm/sWZECD2F1GDgDeQWC8gOdSPIAJKVw5ARhWieXwcNXxnfTR5oJqo9rlsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=FT0aHhPZ;
	arc=none smtp.remote-ip=160.236.52.146
Received: from mail-m16023652146.xmail.ntesmail.com (mail-m16023652146.xmail.ntesmail.com [160.236.52.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528A2606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 08:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=FT0aHhPZ
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706f6b397;
	Thu, 10 Dec 2026 16:50:17 +0800 (GMT+08:00)
Message-ID: <e96d4cff-b09f-4003-9d98-015ee3181034@rock-chips.com>
Date: Thu, 10 Dec 2026 16:50:16 +0800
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
Cc: shawn.lin@rock-chips.com, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH 2/3] phy: rockchip: snps-pcie3: support per-port internal
 refclk
To: sashiko-reviews@lists.linux.dev
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
 <20261210075821.3039234-3-shawn.lin@rock-chips.com>
 <sashiko-outbox-260533@kernel.org>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <sashiko-outbox-260533@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25f256b6603a4kunm3478eedb15d83b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGkJPGVYeGhgaSUkZTh
	lNHxlWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=FT0aHhPZAR1RPbpcpkU8zxP6SDxKfuzirIgbc/klAdOw8qetZaq+B2v49YTy1p1eEPMLSoEY80zEQfecKwEIB3xz7TG8nx9LT328V/EM8tUBJQAMeZX2nWbcCRr5M56nx+kgMOptX9OfrKZH+8HynLmFFwHElM+X2p6wmwLp+mE=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=E/Ilo7na869+cXw0OjePSoWBd0KjOfcIywahgAQJ5AY=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/10 星期四 16:30, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] phy: rockchip: probe rejects valid mixed per-lane
>    rx-common-refclk-mode
> - [Medium] phy: rockchip: rockchip_p3phy_rk3588_init() never restores
>    ref_use_pad
> --
> 
> commit dce75aaf7a0b9cedf75a9c2cc2bd5c0093a2f873
> Author: Shawn Lin <shawn.lin@rock-chips.com>
> 
> phy: rockchip: snps-pcie3: support per-port internal refclk
> 
> This commit adds per-port device tree properties on RK3588 to select the
> internal ref_alt_clk instead of the external pad reference clock by
> clearing ref_use_pad in PCIE30PHY_GRF_PHY{0,1}_CON6.  It also requires
> both lanes of each port to agree on rockchip,rx-common-refclk-mode.
> 
>> diff --git a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
>> index 6bbf4fdb034f3..ed1595ac2eb9a 100644
>> --- a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
>> +++ b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
> 
> [ ... ]
> 
>> @@ -207,6 +212,14 @@ static int rockchip_p3phy_rk3588_init(struct rockchip_p3phy_priv *priv)
>>   	u8 mode = RK3588_LANE_AGGREGATION; /* default */
>>   	int ret;
>>   
>> +	if (priv->port0_use_internal_refclk)
>> +		regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_CON6,
>> +			     RK3588_PHY_CON6_REF_USE_PAD_DIS);
>> +
>> +	if (priv->port1_use_internal_refclk)
>> +		regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY1_CON6,
>> +			     RK3588_PHY_CON6_REF_USE_PAD_DIS);
>> +
>>   	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_LN0_CON1,
>>   		     priv->rx_cmn_refclk_mode[0] ? RK3588_RX_CMN_REFCLK_MODE_EN :
>>   		     RK3588_RX_CMN_REFCLK_MODE_DIS);
> 
> [Severity: Medium]
> Should rockchip_p3phy_rk3588_init() also explicitly set ref_use_pad to 1
> when internal refclk is not requested?
> 

Not need for that. ref_use_pad is always default to 1.

> priv->phy_grf is not cleared when priv->p30phy is asserted, so if the
> bootloader or a prior kexec kernel cleared ref_use_pad, the PHY stays on
> ref_alt_clk and fails to lock or runs on the wrong clock source.  Writing
> both enable and disable values unconditionally avoids stale GRF state.
> 
> [ ... ]
> 
>> @@ -401,6 +414,30 @@ static int rockchip_p3phy_probe(struct platform_device *pdev)
>>   		return ret;
>>   	}
>>   
>> +	/*
>> +	 * A port has a single reference-clock source selection, so the two
>> +	 * lanes of a port must agree on the RX common-refclk mode.  Reject a
>> +	 * mixed configuration instead of guessing which lane wins.
>> +	 */
>> +	if (priv->rx_cmn_refclk_mode[0] != priv->rx_cmn_refclk_mode[1] ||
>> +	    priv->rx_cmn_refclk_mode[2] != priv->rx_cmn_refclk_mode[3]) {
>> +		dev_err(dev, "rockchip,rx-common-refclk-mode must match for the two lanes of a port\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	/*
>> +	 * An internal reference clock only makes sense together with a
>> +	 * separate-reference-clock (SRNS) architecture, i.e. when both lanes
>> +	 * of the port are out of RX common-refclk mode.
>> +	 */
>> +	if (!priv->rx_cmn_refclk_mode[0] && !priv->rx_cmn_refclk_mode[1] &&
>> +	    of_property_read_bool(np, "rockchip,port0-use-internal-refclk"))
>> +		priv->port0_use_internal_refclk = true;
>> +
>> +	if (!priv->rx_cmn_refclk_mode[2] && !priv->rx_cmn_refclk_mode[3] &&
>> +	    of_property_read_bool(np, "rockchip,port1-use-internal-refclk"))
>> +		priv->port1_use_internal_refclk = true;
> 
> [Severity: Medium]
> Can this check break existing DTBs with mixed per-lane
> rockchip,rx-common-refclk-mode settings?
> 

None DTS mixed per-lane settings. Only rock5b uses it now.

> The binding defines rockchip,rx-common-refclk-mode per lane with
> minItems: 1, and RK3588 programs each lane independently.  On a
> bifurcated port using external ref_pad_clk, one lane can use common
> refclk while the other does not, so returning -EINVAL breaks the PHY.
> 
> Because of_property_read_variable_u32_array() accepts 1 to 4 entries and
> leaves omitted entries at 0, valid 1- or 3-element arrays also fail
> probe.  The check also runs on RK3568 and when internal refclk is not
> requested, and this probe rejection is not in the commit message.
> 
> Since the internal refclk checks below already require both lanes of a
> port to be 0, does the pairwise equality check need to reject probe?
> 

