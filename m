Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830289;
	b=cxOL4o0trKWe4ZHi2K1kZAEQhAnt+4hAgAl+anCs80B8pPyimv4urlV+xzp/sHBCR7RY
	 CnehrBnQOk4AA42HpvK8DKVDH+RaTuU4UcfOgfjgcrNBzltwwVo4R/q32BY2+dbCgAJf3
	 adBWJEdv4/8k6uOkDzTPf0nWVQML3OPR8H8VAUXP0aTAcIu5gcxbXJV6e8o99rRA4OXq/
	 9xAwu3ORRN3s4caNEKGU6eGV3hxGnn/lknMm1/L+WEMxLUGUitJW0dsHX1nQ2G6hpAMqO
	 Wby6FXIiDRL1rtOXDzk6RPn4Q4eWw0RRAKk3Xlr/1J5MPAhSppmceMbCrkE/8yAVXpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830289;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=UwGsRh9mQPfp4cbwxJjvFqyTBVHw/4QpUIKFsCuZnbQ=;
	b=4yVX10NfYItxaa4xm4zDl6+9elmLs5Q77dwM7x/1f7mWt1uRSQCD2tSfT7By819DNwQm
	 bsgwXoIlVsY7at9SkxJBX7QVdSX2NV6Avy8N8GBM69QySe0lSMZK9DWylH5vcYoaK4ZZ0
	 I3zQagnHp0acyCqvf+EggqgoGaZWvVMdmdE37touWoIVN8Z9rchr85lNp6b16sxhuGyUn
	 A51gGqyP3UTFum5YXe1t24iGzADvfk9YPrfEE0C4OnRPbGTwj+RofLV0zz1f8rA5ftcDV
	 YlDtvLMoJ+dqXWe2qviAFb/0heor/+0sI0KUKLV55oyTJd5qlHAiu8z6sCwlmFICuTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qx6EXVEA;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4531606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 15:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4531606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qx6EXVEA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4974E4E4192F;
	Wed,  9 Dec 2026 15:31:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1E43F601DE;
	Wed,  9 Dec 2026 15:31:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0C1D811ED1BB7;
	Wed, 09 Dec 2026 16:31:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796830286; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=UwGsRh9mQPfp4cbwxJjvFqyTBVHw/4QpUIKFsCuZnbQ=;
	b=Qx6EXVEASW2cwv6XE2tL1aONY7HxMtuVp0g1+IHSBs4fw9IHwjRJEqgDHptwumSfikkAS9
	gkPHCX9dYD7yaUMK2ZSFpgLf+JfxldoDHfzlTVpMh3odlQt7EXJD98/otZwNuN6m9lj/uT
	B8kOWBM/8sCaGYx4rIjGy1SyG8KE2r2ksLKGAnOxtGm8rtqePxg/YlulMsNkI1MtCgUGEI
	qHeIryQsr8P+hv6ChwdfYNEZgdAmv3jpNS9gb+OdLL2VdReCLqY5KgG/M/0k1xaTUAHu+p
	+yRK2gtuWdlDLp6D/25muGw8Cy1ebotZWdQT2ka9zZp7zmsRXXBURXsumTIzrw==
Message-ID: <45728145-bf35-4d60-ad09-9ea27cc98d8c@bootlin.com>
Date: Wed, 9 Dec 2026 16:31:24 +0100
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
Subject: Re: [PATCH iwl-next 2/2] igb: report the requested pause settings
 when pause autoneg is on
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
 <20261208151945.33686-3-maxime.chevallier@bootlin.com>
 <sashiko-outbox-259029@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <sashiko-outbox-259029@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/9/26 16:20, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] igb: inverted pause advertisement mapping in commit message
>   example
> --
> 
> commit b1fe9a398134646743a45e12a417aa1ab3285658
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> igb: report the requested pause settings when pause autoneg is on
> 
> This commit updates igb_get_pauseparam() to report hw->fc.requested_mode
> instead of hw->fc.current_mode when flow control autonegotiation is
> enabled.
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
> Are the Pause and Pause + Asym advertisements swapped in this example?
> 
> In igb_get_link_ksettings() and igb_phy_setup_autoneg() (following IEEE
> 802.3), e1000_fc_full (RX on, TX on) advertises Pause only, while
> e1000_fc_rx_pause (RX on, TX off) advertises Pause + Asym.  Changing from
> RX on TX on to RX on TX off therefore updates the advertisement from
> Pause to Pause + Asym, not the other way around.

-ETOOMUCHPAUSE, swapped indeed. bah.

given the confusion around pause already, it's worth a respin :)

Maxime

> 

