Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737749;
	b=KDEQQat2chYOIWW02sJX4W3S0gQ5HHBXBUSmzg7a/oy7zQuH7b0whzcJ5Aks/M3c5Iz0
	 LcHCE8iv4adAW3xttiIXjcNtPgETi5995R5MiavLwixZjBwdjJXWDletfHjTSZ+AL+T6g
	 qFIYK6t6Arc+4HsbmXNQJfgtoLKq3MHHn5gZAWNTAdynYGVExL+y5EpIXfYg4KmLMcCeE
	 dr0gVpoXhC40UbG5snUu+w+QItDe2vVacaRK8dwxqsg0wOylG+R36azierm3BIQ2gfbyH
	 C2e9z1vRyTWN8QzD0iGcSu6mo13AMj4xkeVFXYUF6I3k6UhrqtedC2QWarHzK6MQikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737749;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Ah9wcd7Yh7qkgmR2HUxPQPLMYnC6ueWMiGSMWIB1bWM=;
	b=Fyj12Lo7UNUD/eiHwmLfFNkWFBRdrrq9Kks1gFhtEMb9hfwzPSaWT/kjDTDyoQVNau1x
	 0Ed1rfetXcIzE0I4U0SVeI4gTWjnpDJdJA5anOK6K24UE1Zh88ejUUtWDWgkHdzes1gI9
	 BGt/+RqgO+F6mURI1w71+OjHgavM+8fd+1fFsQnevGuRLFh+uncDuTNGjE5jYI7s4eaEz
	 Te82cdYi62IfY+jo9qyMVpqUiTK3IqfGFof+pV7PT2Tx/z2nsWAgGpsoZ7e7reMjELhsK
	 9ucRd4HB3CUQq0SxLcWbATPoObgZzksslskBo/BTn5zRrZ+mKUz3tvAv8Xw0WHNGn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L58+3im0;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42755606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 13:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42755606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L58+3im0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 870474E41909
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 13:49:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 480E060259;
	Tue,  8 Dec 2026 13:49:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C779F11EA13A7;
	Tue, 08 Dec 2026 14:49:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796737744; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Ah9wcd7Yh7qkgmR2HUxPQPLMYnC6ueWMiGSMWIB1bWM=;
	b=L58+3im0/LnSN5s2K578hpbGDJLurGc2uMRs+xjThR8CYe1g76UnpMuzf5VD2gyQubLLX9
	rwzn2ncCsBXAD0kRNyu39zZyOW4J7M7isR72M5FAjM61OM57Y1uuMRFhddnsI/qHph6TyH
	Z9z8dW4zRppxaM9AkbWc2aq7EqXunr5+1Bc2Ni45kmeJN7ggajw1yrPeOSQLs3djRU9Vbe
	gh0V6HplvIq4P3VHLQenKS5qkDml/GLkUWeeLPz68c0Rnbt6QHJWt1M4NbQoMRb7YzuxPC
	iLKIMt5LmlNivyhW4QHno4kAwxYZ5bfnQ4xTg7TKfiF3iVrVxjK37iGJRZDspA==
Message-ID: <959c3476-a924-4d74-beae-caf7e3028e7f@bootlin.com>
Date: Tue, 8 Dec 2026 14:49:02 +0100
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
Subject: Re: [PATCH iwl-next] igb: report the EEE LPI counters in the ethtool
 statistics
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261206115832.85773-1-maxime.chevallier@bootlin.com>
 <sashiko-outbox-253959@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <sashiko-outbox-253959@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/7/26 12:58, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] igb: igb_update_stats() reads MAC EEE LPI counters on
>   unsupported e1000_i354
> - [Medium] igb: E1000_TLPIC and E1000_RLPIC not cleared in
>   igb_clear_hw_cntrs_82575()
> --
> 
> commit 13890fc938cd854d7091481d8845c86ea588e985
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> igb: report the EEE LPI counters in the ethtool statistics
> 
> This commit adds register definitions for the EEE Tx and Rx LPI counters
> (E1000_TLPIC and E1000_RLPIC), reads them in igb_update_stats() on i350
> and newer MACs, and exposes them via ethtool statistics.
> 
>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>> index 554652ea33bd7..e153b65e94c64 100644
>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>> @@ -6943,6 +6943,11 @@ void igb_update_stats(struct igb_adapter *adapter)
>>  		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
>>  		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
>>  	}
>> +
>> +	if (hw->mac.type >= e1000_i350) {
> 
> [Severity: Medium]
> Should this condition exclude e1000_i354?
> 
> In enum e1000_mac_type, e1000_i354 comes right after e1000_i350, so
> hw->mac.type >= e1000_i350 matches it as well.  Unlike i350, i210, and
> i211, i354 does not implement the MAC EEE register block and instead
> handles EEE in the external PHY (as in igb_get_eee() and igb_reset()).

I'm curious to know how sashiko knows these registers aren't implemented
on i354. I couldn't find a datasheet for it, so either it's been trained
on private material, or it's a hallucination.

Maybe Intel folks can shed some light here, are these registers there
on i354 ?

> 
> Reading E1000_TLPIC and E1000_RLPIC on e1000_i354 accesses unimplemented
> MMIO offsets on every stats update and can report invalid counts.
> Matching only e1000_i350, e1000_i210, and e1000_i211 on copper media
> would align this with the rest of the driver's MAC EEE paths.
> 
>> +		adapter->stats.tlpic += rd32(E1000_TLPIC);
>> +		adapter->stats.rlpic += rd32(E1000_RLPIC);
>> +	}
> 
> [Severity: Medium]
> Do E1000_TLPIC and E1000_RLPIC also need to be cleared in
> igb_clear_hw_cntrs_82575()?
> 
> igb_init_hw_82575() calls igb_clear_hw_cntrs_82575() after link setup to
> flush clear-on-read statistics registers.  Without clearing them there,
> stale LPI counts from before probe or across a reset remain latched in
> hardware and pollute adapter->stats on the first igb_update_stats() call.

Good point, I'll add the clearing

pw-bot: cr

Maxime
