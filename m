Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831168;
	b=FgB0f7hcwLR+Thwgmqo2joYUsJk1CcolYaEq5QiINrek68mDqsLPgsGMkLKJ1E7DwI61
	 Cw/Tkd/Ig56LpqlmGg9C0QS3TmFIzCc7ygYQU67vm7u6wQT2z87Qa02yeZGc9ChaDgGXn
	 MHl6sWoLS8msp9AcJGV0cqr12n2frT9HPLR7P4d8OizCz8yD6CGGNtUQHlKn/DBUO2yUN
	 7LzyOuqQOBrjdl0eo3DRpnwTu05//NjDo5z1DjxhQBXn9mv6ZaUpGuZcTsXGXSWdolTSu
	 LzgM4vu9IJAmU8Ma6aLYfTw08mb29AWWrSbv7QhZ7LCCNHx06GMYkhs+6tylyncvxig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831168;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=4g+7Z1PR6ucb0eiER1FTqI3xi5PjJfZhoug7RMm5+aM=;
	b=3CLTKauPs4Te0fkif7co7nBd5EyiLayXq5MzFCJI8eoiFlurkEcaHvm3BYckuWJt3Y3a
	 Vjd0P9WXJHSvV9+SH1tqkpJL5nQ23LjRF9pJSr+ysGzpys1jlH3eJki5RNGh3kIZ06xi+
	 Q/Ko/JiXuCyHywQ71ZQqmUm6vctFX9IoBOD1+uqvzUDJRKBTBxLRBg//cYFWeRfgzXNJG
	 GfAgyxFj7j/kmrt3QAnDMXRxzIPLF9r2OWMn287LnDPkElwpbreurdwdtVGeGk3hqzImq
	 6jPsiPA10kmr9V5zSfk74sdS2fKHLAb6kQIuDhxTptVamgVuFAQ43vOuJAr/+06A99g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JmUmj+ci;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8251F606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 15:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8251F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JmUmj+ci
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E6F80C08CA3
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 15:46:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C5A73601DE;
	Wed,  9 Dec 2026 15:46:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1443311ED1BE8;
	Wed, 09 Dec 2026 16:46:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796831161; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=4g+7Z1PR6ucb0eiER1FTqI3xi5PjJfZhoug7RMm5+aM=;
	b=JmUmj+ciahE9gXwIucuXbTylbykbT/4az86rSzZG3Gsr402FkAlFkABxrUuohhc6qZquFy
	rfrIpkXh/XzPmpUzgQtR6yrDiyXRHFatIIKkLXEjjZ0BMEYYb0qiy7Qr/pF8pZrBM3wyrl
	pfQ8HfIjCEiqRTjrkVmj9qgpSzWK5PdlepdnD4x7VO5ECuRv67hxc/EElqJW2cyzudOquK
	Gca9Cv90CeY9OEQzR+BFgvumGgLjbJ513gF/eIqRW9SXUF2ZCp0g6Ne/TFcTJ00dCVEaSO
	LVulxJSh5K1Wdcd4PhXBMtRmmbwDOZuP/hcxD5wEDmBaGnJA4jbi9+yTbmnIOw==
Message-ID: <9add4c0c-b6c3-496a-a8eb-67d310b2a401@bootlin.com>
Date: Wed, 9 Dec 2026 16:46:00 +0100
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
Subject: Re: [PATCH iwl-next 4/4] ixgbe: report the requested pause settings
 when pause autoneg is on
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
 <20261208154019.39592-5-maxime.chevallier@bootlin.com>
 <sashiko-outbox-259080@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-259080@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/9/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ixgbe: ixgbe_get_pauseparam() reports stale current_mode when
>   autoneg is off
> - [Low] ixgbe: commit message example inverts Pause and Asym_Pause
>   advertisements
> --
> 
> commit 00006abd7bea039822e1134a85073b966c075f1a
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> ixgbe: report the requested pause settings when pause autoneg is on
> 
> This commit updates ixgbe_get_pauseparam() to report hw->fc.requested_mode
> instead of hw->fc.current_mode when flow control autonegotiation is
> supported and enabled.
> 
>>  - locally, user asks pause RX on TX on, autoneg on
>>  - We advertise Pause + Asym
>>  - The peer advertises Asym
>>  - We resolve to "rx on tx off"
>>
>>  - User changes pause settings to RX on TX off
>>  -> this is what the HW already uses, we skip the reconfiguration, where
>>     we should actually have reconfigured as we need to update our
>>     advertisement to "Pause" only.
> 
> [Severity: Low]
> Are the Pause and Asym_Pause advertisements inverted in this example?

I made the same mistake on the igb patch, I'll update.

> 
> In ixgbe_setup_fc_generic() and ixgbe_get_link_ksettings(), ixgbe_fc_full
> (rx on, tx on) advertises Pause only, whereas ixgbe_fc_rx_pause (rx on,
> tx off) advertises Pause + Asym_Pause.  In ixgbe_negotiate_fc(), local
> Pause only against peer Asym_Pause resolves to ixgbe_fc_none.
> 
>> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
>> index 7d16b5be2f8ad..850a632dc2091 100644
>> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
>> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
>> @@ -556,18 +556,22 @@ static void ixgbe_get_pauseparam(struct net_device *netdev,
>>  {
>>  	struct ixgbe_adapter *adapter = ixgbe_from_netdev(netdev);
>>  	struct ixgbe_hw *hw = &adapter->hw;
>> +	enum ixgbe_fc_mode mode;
>>  
>>  	if (ixgbe_device_supports_autoneg_fc(hw) &&
>> -	    !hw->fc.disable_fc_autoneg)
>> +	    !hw->fc.disable_fc_autoneg) {
>>  		pause->autoneg = 1;
>> -	else
>> +		mode = hw->fc.requested_mode;
>> +	} else {
>>  		pause->autoneg = 0;
>> +		mode = hw->fc.current_mode;
>> +	}
> 
> [Severity: Medium]
> Can reading hw->fc.current_mode in the else branch still report stale pause
> settings and cause ethnl_set_pause() to skip reconfiguration?
> 
> ixgbe_set_pauseparam() only updates fc.disable_fc_autoneg and
> fc.requested_mode, leaving fc.current_mode unchanged.  Neither
> ixgbe_reinit_locked() nor ixgbe_reset() updates hw->fc.current_mode; it is
> only synced later by ixgbe_watchdog_update_link() once the link is up.
> 
> Disabling pause autoneg when requested_mode differs from the negotiated
> current_mode immediately reports the stale current_mode in ethtool -a and
> in the synchronous netlink notification.  A subsequent ethtool -A request
> matching that stale state is then skipped by ethnl_set_pause().
> 
> Reporting hw->fc.requested_mode whenever set_pauseparam is supported, or
> updating fc.current_mode synchronously when autoneg is disabled, would
> avoid this mismatch.

I need to tests this out on HW, as I'll respin let me see if I can make
sense out of this report.

Maxime

> 

