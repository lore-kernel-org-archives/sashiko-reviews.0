Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716173;
	b=jIZW9cx04E2A0RuIvMZcooWXtU5EAVbMSNJ3joWazE43F3zeo3CfbOhzUm/JAlea+DF4
	 MmCYiAcb+aRIxBK2gUms8Esac2nmCi7W/09T0fUH3cwDzkuSycC0Xe1lhOIqxmhEaydC/
	 hkOam96DLlJ85cl3yC6QI15ktAO6dC8Ajf3Z/EErZ4wkoHl8INjpiLyTkmLycixWIL9xQ
	 ceF3MT7DIhBE3uODUN/ozcujFOW1BRBZTP0gQYMXuMV8yIixelKfnVB5Q5Ewugb9S7JMR
	 lrcIRiWovtPlZbHKJ8oagCzE9BLjRewSJsZvw1bKKAbLMA3WCA7Jgs0MrzT4W3m1iTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716173;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iopEt/vAGFnbHCCydt99lZFMYKZwlgLo8Idd1GZ8f7U=;
	b=U1vh/JaC/0BtcXWalhZyJKWdJQAWt2lP68EGtojJQpEHoMg3eZOD6z7Z2LD1ZsAC5olH
	 Aj4QJ6vG/PerL+vfctaT96VC0zOt7kvaTB8qeVr3jSpuwOyydUfBDMeSN53iTyNAu2GgQ
	 I+YmJlceY7OVNvSXFGtL+zA2WVV6MJ/9dHIWDBfU7qGi0TcfeFk67PLD7CAX5ZkM20seL
	 WoIe99qkD7m7IbOgZGZg7RgW2ZzuAI0akbFwwzCKM9mD5Q8QzHSZYRX1K+/nOpQatwbr6
	 8CBeN9sNySZoc3Hx6nyuS0PBPAOv+nGaO6Mm6GhrQelSTb3NQf10sRUvO87JbZxwTog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=KJkDSieB;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=KJkDSieB;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2980D606A685
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 07:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2980D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=KJkDSieB;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=KJkDSieB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796716161;
	bh=uRkoZDJBQtugtm1k2LMCezjCHxvCfbZ/BAwwdzVDido=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KJkDSieByqCNpsUGf0U0JWpl6g+o3Cm4MpMMLL1aDpRf2AN9giuf5K9zXPJyFgCGi
	 Wo3Y/y7bOZW3JmlOc9C8ZVSaFnlOwy2BaEFsfRu83UEViez0xpzxyGWK1LLG1u4EzY
	 159idFAEFzkSiBtVdPZppfvHylPTLCFAmbgy/pIK8RG6pDwdegVrm84unfw2dlgIBf
	 t5dGHdD2uJoa3on12lxmKuc2nc0aQXT7rwkcoftGr5S56+f74LwUyA/qE+LXvKN/Tp
	 PrEsuz14Qu22B72twPyRvE9BaNP+s0ra9zsjXCoJfSYtnzQ8hdYEILTZl2jFE7grfz
	 Ox99tKKHtg8+w==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 985B74A2E5; Tue,  8 Dec 2026 07:49:21 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796716161;
	bh=uRkoZDJBQtugtm1k2LMCezjCHxvCfbZ/BAwwdzVDido=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KJkDSieByqCNpsUGf0U0JWpl6g+o3Cm4MpMMLL1aDpRf2AN9giuf5K9zXPJyFgCGi
	 Wo3Y/y7bOZW3JmlOc9C8ZVSaFnlOwy2BaEFsfRu83UEViez0xpzxyGWK1LLG1u4EzY
	 159idFAEFzkSiBtVdPZppfvHylPTLCFAmbgy/pIK8RG6pDwdegVrm84unfw2dlgIBf
	 t5dGHdD2uJoa3on12lxmKuc2nc0aQXT7rwkcoftGr5S56+f74LwUyA/qE+LXvKN/Tp
	 PrEsuz14Qu22B72twPyRvE9BaNP+s0ra9zsjXCoJfSYtnzQ8hdYEILTZl2jFE7grfz
	 Ox99tKKHtg8+w==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 284484A2CA;
	Tue,  8 Dec 2026 07:49:21 +0000 (UTC)
Message-ID: <3b023d3f-fef7-404d-a5fd-05f6b2641392@birger-koblitz.de>
Date: Tue, 8 Dec 2026 08:49:11 +0100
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
Subject: Re: [PATCH net-next v5 1/2] net: usb: ax88179: Make receiving FCS on
 AX88179A configurable
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
References: <20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de>
 <20261206-fcs-v5-1-b84878a684f2@birger-koblitz.de>
 <sashiko-outbox-253986@kernel.org>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253986@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 1:08 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: usb: ax88179: unlocked rxctl RMW and races in
>    ax88179_set_multicast()
> --
> 
> commit 861d1e3a56c2d3ef79e644da498901acc075fce3
> Author: Birger Koblitz <mail@birger-koblitz.de>
> 
> net: usb: ax88179: Make receiving FCS on AX88179A configurable
> 
> This commit stops unconditionally setting AX_RX_CTL_DROPCRCERR on
> AX88179A/AX88772D chips so that FCS retention is controlled by
> NETIF_F_RXFCS and NETIF_F_RXALL, while switching ax88179_set_multicast()
> to a read-modify-write of data->rxctl on AX88179A and newer chips.
> 
>> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
>> index 821ee9cd8ded1..b57d5be56ecec 100644
>> --- a/drivers/net/usb/ax88179_lib.c
>> +++ b/drivers/net/usb/ax88179_lib.c
>> @@ -352,14 +352,23 @@ void ax88179_set_multicast(struct net_device *net)
>>   	struct usbnet *dev = netdev_priv(net);
>>   	u8 *m_filter = ((u8 *)dev->data);
>>   	struct ax88179_data *data;
>> -	u16 rxctl = 0;
>> +	u16 rxctl;
>>   
>>   	data = dev->driver_priv;
>>   
>> -	rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
>> +	if (data->chip_version >= AX_VERSION_AX88179A) {
>> +		rxctl = READ_ONCE(data->rxctl);
>> +		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
>> +			AX_RX_CTL_AMALL | AX_RX_CTL_AM);
>> +		if (data->chip_version == AX_VERSION_AX88279)
>> +			rxctl |= AX_RX_CTL_DROPCRCERR;
>> +	} else {
>> +		rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
>> +	}
>>   	if (data->ip_align)
>>   		rxctl |= AX_RX_CTL_IPE;
>> -
>> +	if (net->features & (NETIF_F_RXFCS | NETIF_F_RXALL))
>> +		rxctl |= AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */
>>   	if (net->flags & IFF_PROMISC) {
>>   		rxctl |= AX_RX_CTL_PRO;
>>   	} else if (net->flags & IFF_ALLMULTI ||
> 
> [Severity: Medium]
> Can this unlocked read-modify-write of data->rxctl race with feature
> updates, resume, and link-up?
> 
> ax88179_set_multicast() runs via ndo_set_rx_mode in atomic BH context
> holding only netif_addr_lock_bh(), without RTNL.  In
> __netdev_update_features(), ndo_set_features() runs before dev->features
> is updated:
> 
> CPU0 (ethtool -K, RTNL)           CPU1 (dev_mc_add, addr_lock_bh)
> __netdev_update_features()
>    ndo_set_features(dev, features)
>      write AX_RX_CTL_DROPCRCERR
>                                    ax88179_set_multicast()
>                                      reads stale net->features
>                                      recomputes AX_RX_CTL_DROPCRCERR
>                                      ax88179_write_cmd_async(AX_RX_CTL)
>                                        <-- overwrites new FCS setting
>    dev->features = features
> 
> With commit "net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL
> on AX88179A", this leaves hardware AX_RX_CTL_DROPCRCERR out of sync with
> net->features, so ax88179a_rx_fixup() strips 4 payload bytes or leaves 4
> trailing FCS bytes attached until the next RX mode or feature update.
> That follow-up commit does not resolve this race.
> 
> ax88179a_reset() (called from ax88179a_resume() while the interface is up)
> and ax88179a_mac_link_up() also update data->rxctl and AX_RX_CTL without
> taking netif_addr_lock_bh(), so a concurrent ax88179_set_multicast() can
> lose RMW updates or re-enable AX_RX_CTL_START while RX is stopped for
> reconfiguration.
> 
> Passing &data->rxctl to ax88179_write_cmd_async() also performs a plain
> *((u16 *)data) load that data-races with WRITE_ONCE(ax179_data->rxctl,
> rxctl) in ax88179a_reset().
> 
> Serializing both data->rxctl and hardware AX_RX_CTL writes (for example
> via a common lock in a deferred work item) and avoiding unlocked reads of
> net->features in ax88179_set_multicast() would prevent these races.
> 
Solved by not changing AX_RX_CTL_DROPCRCERR based on features in 
ax88179_set_multicast().

