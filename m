Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831009;
	b=fUwQVAiurbkY6MXQ1IRXBR08KxHHcVl6CoPHQp1wfIxw7fe4sgL46gNomYzHoJpWhxEI
	 NTc6qNbUaKvgMz5ft5eKNFdAUU7P/IgRm1hLQ2da8CASWP7M5YE7RHjnp+661VuuUMjTq
	 cIU2ii//L++iNLtTxNScl80XHRHm0wZULwcKwHsoXeZHpmPEA83mZb5WOiD4pYt/SbhOu
	 aOVmcaSm4pdn88GQMuTY+qonujOhYIQV/FPZ1RzNrYhHaD9BQ6pOS6UHodHOw4jfG6ogS
	 SbkhsjXpHnoy3CTrNROaK4S3qpSNaS3S19Q4JpwhqyP/woUV7hpxAZmLsJt3VQWHZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831009;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=zOfvxKG4mWLAp0duCPe9KAhfs/vydAKxkwbhjzYrp8s=;
	b=Q2+NEmkSZV1b8P8C3N3JG5uUVwtG8mbsoPjTY/Ilmn2D6fssI+/grAGErcHH1+IeNpNL
	 MrE7ip9/sZWFoMXnzdtIjW4BADNhs5lHm48A6FtQmE6Cm0340UGD0IxTD3bg2yCrWW8fE
	 4fWKtpzZcrRVkSUI1/jpkAzSNGi2XXVUxQBHMmGcldNDRQQMwg6GSHlBN1RyALDOzTnHD
	 1XkwGXZAcxZ3oYExUa00IEGTmyb1yHEjrrZuSg4lBtHwUdZytc2LvSbFm3BZ+Zq8mBxbe
	 7bMkcHTG0zq5yAQpnYJA3yN+HzBA15v/99OvQ/td0i1XBUpGLaz0kOJgAW4l7n73GAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XMA6tiHh;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2631606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 15:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2631606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XMA6tiHh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 12403C08CA3
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 15:43:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E7C4F601DE;
	Wed,  9 Dec 2026 15:43:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0672411ED1C2C;
	Wed, 09 Dec 2026 16:43:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796831001; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=zOfvxKG4mWLAp0duCPe9KAhfs/vydAKxkwbhjzYrp8s=;
	b=XMA6tiHhXDd8+HiSPr+HbSA+IWwEcgCuW+Ax4qyKlvER5ezpw7gKBM7PL5LOade2TqJUmB
	jSH+2NgYlxdk7hGmR4TwoPdxL3vPC7jWPUV6m60QLNdVd+myC2jzC1bg0kYgSDoHa3r6CP
	Xgah1tRCzSdIATjTpV/EOOgFDcQkbRj7louEGjQXEk+EtE7dukN96CzSjarpU7LHGUfMcx
	ZkaPT+zfEzV3jtrLOiUm/PnYkuSofW4btUV1T3/azN/y8oIslV0vLpuzPs9ffq+HlYv/4Y
	Ktuqm85pk/sJXRhzZvMAkRReIlfZcPlOu28au/AWbh8jJs+FC3bBBi9BcueN3g==
Message-ID: <8c4c2d98-be7e-439a-bb55-fa51550edf36@bootlin.com>
Date: Wed, 9 Dec 2026 16:43:20 +0100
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
Subject: Re: [PATCH iwl-next 2/4] ixgbe: advertise symmetric pause only for
 full flow control
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
 <20261208154019.39592-3-maxime.chevallier@bootlin.com>
 <sashiko-outbox-259078@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-259078@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/9/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ixgbe: X550EM setup_fc() callbacks still advertise Asym_Pause
>   for full FC
> - [Low] ixgbe: stale fallthrough comment in ixgbe_setup_fc_generic()
> --
> 
> commit fd0106ac299e96ff49c50a5285ced2e20c43df17
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> ixgbe: advertise symmetric pause only for full flow control
> 
> This commit separates ixgbe_fc_full from ixgbe_fc_rx_pause in
> ixgbe_setup_fc_generic() so full flow control advertises symmetric pause
> only, clearing the asymmetric pause bit.
> 
>> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
>> index 3ea6765f9c5d8..001578327f9dd 100644
>> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
>> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
>> @@ -207,8 +207,6 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
>>  		 * through to the fc_full statement.  Later, we will
>>  		 * disable the adapter's ability to send PAUSE frames.
>>  		 */
>> -	case ixgbe_fc_full:
>> -		/* Flow control (both Rx and Tx) is enabled by SW override. */
> 
> [Severity: Low]
> This comment still says it falls through to the fc_full statement, which is
> no longer true now that ixgbe_fc_rx_pause has its own break.

Missed the above comment, good point.

> 
>>  		reg |= IXGBE_PCS1GANA_SYM_PAUSE | IXGBE_PCS1GANA_ASM_PAUSE;
>>  		if (hw->phy.media_type == ixgbe_media_type_backplane)
>>  			reg_bp |= IXGBE_AUTOC_SYM_PAUSE |
>> @@ -216,6 +214,18 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
>>  		else if (hw->phy.media_type == ixgbe_media_type_copper)
>>  			reg_cu |= IXGBE_TAF_SYM_PAUSE | IXGBE_TAF_ASM_PAUSE;
>>  		break;
>> +	case ixgbe_fc_full:
>> +		/* Flow control (both Rx and Tx) is enabled by SW override. */
>> +		reg |= IXGBE_PCS1GANA_SYM_PAUSE;
>> +		reg &= ~IXGBE_PCS1GANA_ASM_PAUSE;
>> +		if (hw->phy.media_type == ixgbe_media_type_backplane) {
>> +			reg_bp |= IXGBE_AUTOC_SYM_PAUSE;
>> +			reg_bp &= ~IXGBE_AUTOC_ASM_PAUSE;
>> +		} else if (hw->phy.media_type == ixgbe_media_type_copper) {
>> +			reg_cu |= IXGBE_TAF_SYM_PAUSE;
>> +			reg_cu &= ~IXGBE_TAF_ASM_PAUSE;
>> +		}
>> +		break;
> 
> [Severity: Medium]
> Should ixgbe_setup_fc_backplane_x550em_a() and ixgbe_setup_fc_x550em() in
> drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c also be updated for
> ixgbe_fc_full?
> 
> Both callbacks still fall through from ixgbe_fc_rx_pause into ixgbe_fc_full
> and advertise both symmetric and asymmetric pause in IXGBE_KRM_AN_CNTL_1.
> On X550EM_a and X550EM_x backplane/KR adapters, full flow control remains
> indistinguishable from rx-only pause on the wire and disagrees with what
> ixgbe_get_link_ksettings() reports to ethtool.

Probably but I have no way of testing this :(

better leave it out I guess ?

Maxime

> 

