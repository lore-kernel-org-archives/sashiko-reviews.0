Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075757;
	b=S8WJpivYt3w8FiI1CNYNq5+AeY+HfwoujKSQrsmooXZm1XU3qII/VlHtomg7/t5g1Q9Q
	 ZSmrq8FxPl1WYDBX9xKJe4pFA4aJ5Nf2XONhGmS2eFI433bZG4fxdMZWJHGGfLBmKlPgM
	 Z4OAGDF6w4yCq2+j0tFpisvoaOzx0HwuwdQ3KhJoysWTZVfXFHTg2/zSb8EU1UR6/5fMf
	 DAI9XM1IRhBAx9KmvHr9TykNt/RuEIfe2keTwpmo7rn7z6hdeCFJ/hjowXEYebanpp+re
	 QmQXDW9VtR1umq8zl677l3ArpS7c+rxedhuB3WDm7BclAHyKepceXvX37YSFWRYx9kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075757;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=E/uoxfqVJu+9zZZn5dtvbmv0vrsVyvRS+xI8keLDZ8s=;
	b=IKRY2DZvxQPGio6p4WR4UFPClSi3JgXpj0BA9U87nb/2+hePNIvHn6Ub+/XIzpFttK2C
	 VCA6JChiBIiHFIvZMATps7lKih5zRz/NiMtQNfLrlqmrrfD8YRfRK0lHoDPxJIBUuljZq
	 UyybUy4oQgtevwvgL8bLnUby++2dTR8L9X8/KV//AzKIHI4dm9bIz1wXeormHvWTvZhLz
	 6ehDWA8R8y1v6IzOvefNj+2TdVRuiEYq1cO5GXVe6sImez32vdmFHHohXdEbllrNGy+Ll
	 tKvJth5mDw9MOkQK9+F+7dL3TKfow+icmLPnzS6cnZF/a46C6y5F37qsFksNVAKq3hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=in88n8Yx;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C149606A327
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 11:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C149606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=in88n8Yx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CD5644E41987
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 11:42:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 905E960439;
	Sat, 12 Dec 2026 11:42:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5777B11ED0055;
	Sat, 12 Dec 2026 12:42:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797075753; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=E/uoxfqVJu+9zZZn5dtvbmv0vrsVyvRS+xI8keLDZ8s=;
	b=in88n8Yx1fgRH4dJIwm0bO2ovXoLvFcctKNzIm2GD3bNdMyzf0eK9iSP7VmH90lqXLU1fB
	KuJgtvjoaSTFu24xBVFHaf/Dw2DjQrPhAvmnwN36V+z8++SvJ6DmxIu4N/TWi0YGzj2YVV
	jrM/yQY/bfX9LxyXihIe2diFOTHRv00mY0hnrSO3InZgGP1Jj1z5lpa1RijoLtsSUyp3rC
	uKGQ1bv6pE3z090l4yX1sYuUAk/MWPQwFLtdHIuEp/c9c2omHVT9yTs46AeXd+e6Px0KrO
	cRtXeKOBul8uOJRXDYDUHV2bdGuI2ZT7lp+XjcJzAYNmB5f/CXt5QDdg46bJrw==
Message-ID: <b76cc85e-60aa-486b-85b4-0fbde6cff91a@bootlin.com>
Date: Sat, 12 Dec 2026 12:42:31 +0100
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
Subject: Re: [PATCH iwl-next v2 2/2] igb: report the requested pause settings
 when pause autoneg is on
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261211081844.185011-1-maxime.chevallier@bootlin.com>
 <20261211081844.185011-3-maxime.chevallier@bootlin.com>
 <sashiko-outbox-265205@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-265205@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/12/26 09:19, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] igb: igb_get_pauseparam() misreports unresolved
>   e1000_fc_default on SerDes
> --
> 
> commit 6ec1feefadc4c2e1afc86192ecfa60ddfc8adb43
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> igb: report the requested pause settings when pause autoneg is on
> 
> This commit changes igb_get_pauseparam() to report hw->fc.requested_mode
> instead of hw->fc.current_mode when flow control autonegotiation is enabled.
> 
>> diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
>> index b1d991f1d1020..8f8c5354919c4 100644
>> --- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
>> +++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
>> @@ -377,15 +377,21 @@ static void igb_get_pauseparam(struct net_device *netdev,
>>  {
>>  	struct igb_adapter *adapter = netdev_priv(netdev);
>>  	struct e1000_hw *hw = &adapter->hw;
>> +	enum e1000_fc_mode mode;
>>  
>>  	pause->autoneg =
>>  		(adapter->fc_autoneg ? AUTONEG_ENABLE : AUTONEG_DISABLE);
>>  
>> -	if (hw->fc.current_mode == e1000_fc_rx_pause)
>> +	if (adapter->fc_autoneg)
>> +		mode = hw->fc.requested_mode;
>> +	else
>> +		mode = hw->fc.current_mode;
>> +
>> +	if (mode == e1000_fc_rx_pause)
>>  		pause->rx_pause = 1;
>> -	else if (hw->fc.current_mode == e1000_fc_tx_pause)
>> +	else if (mode == e1000_fc_tx_pause)
>>  		pause->tx_pause = 1;
>> -	else if (hw->fc.current_mode == e1000_fc_full) {
>> +	else if (mode == e1000_fc_full) {
>>  		pause->rx_pause = 1;
>>  		pause->tx_pause = 1;
>>  	}
> 
> [Severity: Medium]
> Can this misreport pause settings when hw->fc.requested_mode is still
> e1000_fc_default?
> 
> igb_probe() sets hw->fc.requested_mode to e1000_fc_default, and an early
> return on igb_check_reset_block(hw) in igb_setup_link() leaves it there.
> On internal SerDes adapters, igb_config_fc_after_link_up() still updates
> hw->fc.current_mode from autonegotiation and applies it to the hardware.
> 
> Because none of the mode checks match e1000_fc_default, igb_get_pauseparam()
> then reports rx_pause = 0 and tx_pause = 0 while pause is active.  A later
> ethnl_set_pause() call to disable pause (rx off tx off with autoneg on) then
> sees no change and skips igb_set_pauseparam().
> 
> Falling back to hw->fc.current_mode when hw->fc.requested_mode is
> e1000_fc_default would avoid this regression.

The problem seems real, but I am not sure this is the correct solution though.

Sahiko says :

> igb_probe() sets hw->fc.requested_mode to e1000_fc_default, and an early
> return on igb_check_reset_block(hw) in igb_setup_link() leaves it there.
  
Isn't this the actual problem ? I'm not familiar enough with these Intel chips
and drivers, but couldn't we read the FC values from EEPROM even when the PHY
reset is blocked ?

It would be cleaner than doing a :

  if (adapter->fc_autoneg && hw->fc.requested_mode != e1000_fc_default)

I'll send a V3 with what I _think_ is better, let's see how this goes.

Maxime
