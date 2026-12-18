Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632076;
	b=aJRkeA28tJb5Dt9A6VlxxQ2JyMhPyrB+V5cMtFUCtPJTWLIkFYVXHGYYGvVlh8uDb320
	 g6CsFM4OMCa8wjJ5BLdZoeIcg0kF9clK4b9IbY75l5D/WtN7H1RHOZwyJ7FD+UHmbho57
	 2F08YI9ZvPTFE+0oucTvUF3tVdo4hsKITeNR01+TU2UTh6Kws0spXaDPzSQxbnEiKH8ZO
	 Kt7kn08sulCrqrvvheg/xRSgT/DISx7A0s5kb3eROnx7/fgHoReN6htMduSd2Gh0wmnsJ
	 pdZUnTOzQgRE4d6kUJLRwkZtj9HKquJlFDhVh2CUOLTObQpLgOkuWPtgC9aLwCula7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RZljaUvF9BafROLunoK/0IcpTiwIEeRQUBI43o78vck=;
	b=iIOejqkAkpgkD2CHEh4BlsTa4PMXK+r6ppZ+15x60oAxUfr6m9wJh7TugZCiojCD9q8q
	 66I2DMMpKN1CQRiWxA1GbLlt/ITwlsp1kdKEgcSb4pnJ9HVTOlHi1N3ILSUygmy+Ndz0q
	 U5TjBzZUh9dssurhda6EFn0u4qIZr6t1+psgEJFja7mm8XgfaQkZgraA8uSw3vxvLbKsD
	 62y+k0zKxl9o446OuNu7UWIIcv6a0XSs18NDRFErdOQs8fbbddPrKws4D+0I/Ef5NOeBf
	 JytMMXRJLhpY0Fg8PnDnePIA8jP3fiQqjuIgNiO5fnLSPkMoDfsCkXcPsjP7s4IMPsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="CtqG3nX/";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B980606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B980606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=CtqG3nX/
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71e022635e7so1336882eaf.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797632075; x=1798236875; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RZljaUvF9BafROLunoK/0IcpTiwIEeRQUBI43o78vck=;
        b=CtqG3nX/ak/abLgoXABFuXTEpIwFL4Ff+xsJSO0jSMltXhT2Z16sa1yZu3KCAxJ5Or
         mN/qw76jvEh5wtqDTn3MRf1IUAzmDYZxY/ryxZLhB6lYDYSkGBgsaKom8ElA/VBNtreS
         BeHOybE68cOygLqvXFrMrBHwq8KNFRnAWXCBIW5uKitgBdkRB7Oy4/Rt5fi98wMJTMGS
         emBMVHbBAt/vJKM+Xmw4P7RKVOegdpSssKlKum6lv5UMMDRvGUVcNBWDUcT718Rr8ztx
         VnzNJL3oL6M/W8mO1I4ee2NcMHNlCluf/4zhe54DGFxn7Oiu2nydkoEDRMlK76im50EA
         HQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632075; x=1798236875;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZljaUvF9BafROLunoK/0IcpTiwIEeRQUBI43o78vck=;
        b=ZgrDR2pGc162H4E+1CGCjdTuvV8lXc2I8GbUo/qVyzit3DoZe04e9hItSpUUELrk6a
         peEL+ajViHHhYTp6EFWk9p9f4PW17+5tELnHEUHaBm8329T2GmdvRwbO+Y7iNICsnLlT
         WHSh1UlVnOv8NByGZzg0omeqDqkGXPn0fxyUPeAR3YUc0qVAQemIBte2KhKJl/3D0aUq
         2Gmu9JUZjim9CIWNKwO5DRyGGoapLk3z82oXa9q1ItfYDqWrfcxRVtKlktOO9jq3geqs
         r7we3bTmRXUZH8RpOLYUe6M78d6ZI3cHIGI3PNm67/2h4EHLcvrUKKZ6LhhjzzpuyoVk
         uMAQ==
X-Gm-Message-State: AB4q+uE2Puq/bne6aaYZvUJ5TzYSDdqifMcymxWr2d23LMpJpqekucNE
	groaXtE+B/X4sAOLMXK7wT9zmYApiERjqDJRjTcVT3LD4ujDgmk8RmIp8xIEKAHdFi/Wp9M0STF
	rwUGutqI=
X-Gm-Gg: AZFdTZepDHHZqO0MWcIyRQZGurqlSb47E95Fs8WRTtvZmw9wdXoa/dNcfpQtPsmwfZu
	Et4N3PIm5THKgzrWZc0HToVPRq1Xam+89j0yfImXHP2MN0q3/4eFq02fcGPU4crKwL5ZIq2RFrz
	Vykq7rnYpNJFo3kkXQA02gzfK1ceYAXCilLu+EkYfc7DC8o/a9dgBOEVqO4Lb2DIfoQ6JygKfzc
	++py3bnoX74AquOHCWygI97sxH6EZ+1wRWtl4TIeOlfax9GmKqnjSjkprR4YS57eI81+LYKkpYd
	qFpdRRPNhDXqZIb6FLfsoiC61lBKvcmv7PFObeN4auz92EynkWm0YqamzgFghhd/6Cnz7tbovW7
	SlnH5pt2uYjELSMPJUkUPEw+M0SaqcWDBv5YapdpUmXerZu/4C39vsZgEEICAoyfFh5UrCgCDCv
	CWq569IhyxD0MrEiqQ/Bg8+S7FKnyTSfETnuv7j8FQ8EF9K3OwoKHsQBO3cX9bHZyr0Ja3L929h
	Pl7uwCpZe5vTU6fz37nRDzs8FTWZ0KZ5Z2qQWX4X54WBvHNrhl68hZBAmYcufzEbjZYkKrzfMv+
	Q+OTwE7z/42RI73/rn6vS1IEqMki+RmAagUIoKKYm9dizsxbUmzVBg==
X-Received: by 2002:a05:6820:f145:b0:71c:86cd:d813 with SMTP id 006d021491bc7-725cd03d3a0mr4162107eaf.13.1797632075305;
        Fri, 18 Dec 2026 14:14:35 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-7214e2407d5sm8424874eaf.13.2026.12.18.14.14.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 14:14:34 -0800 (PST)
Message-ID: <ab35eff2-cdb7-4dee-ad2b-953fb52735a3@riscstar.com>
Date: Fri, 18 Dec 2026 16:14:34 -0600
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
Subject: Re: [PATCH net-next 5/5] net: stmmac: support the TC9564 SoC
From: Alex Elder <elder@riscstar.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-6-elder@riscstar.com>
 <sashiko-outbox-178430@kernel.org>
 <f64d23ae-22b9-4e5b-adab-ccdaef7946e9@riscstar.com>
Content-Language: en-US
In-Reply-To: <f64d23ae-22b9-4e5b-adab-ccdaef7946e9@riscstar.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 8:53 PM, Alex Elder wrote:
>> [Severity: Medium]
>> Does calling tc9564_mac_disable() unconditionally in 
>> tc9564_dwmac_suspend()
>> break Wake-on-LAN?
> 
> This is a good point.  I haven't personally tested WoL, so I don't
> know the answer, but I also don't know what specifically must be
> kept enabled for it to work.
> 
>> In tc9564_probe_config_dt(), plat->pmt is set to true. When Wake-on- 
>> LAN is
>> enabled via ethtool and the system suspends, stmmac_suspend() programs 
>> the
>> XGMAC receiver and PMT wakeup registers via stmmac_pmt() and keeps the 
>> link
>> active via phylink_suspend(priv->phylink, true), before calling
>> priv->plat->suspend().
>>
>> Because tc9564_dwmac_suspend() unconditionally calls 
>> tc9564_mac_disable(),
>> all three resets (RESET_ID_MAC, RESET_ID_XPCS, RESET_ID_PMA) are asserted
>> and all clocks are disabled without checking device_may_wakeup(dev), 
>> which
>> clears the programmed PMT state and shuts down the receive path.
> 
> I will investigate this further, and will find out what is required
> for Wake on LAN to work.  For version 2 of this series, I will either
> *not* set the "pmt" flag (for now), or will ensure that Wake-on-LAN
> is working correctly (which might imply adjusting what happens to
> clocks and resets on suspend).

I spent some time looking into this today.  Briefly, I have
not been successful waking up the system using a Magic Packet,
and I still have no answer to whether asserting these resets
or disabling these clocks has anything to do with it.

On this platform, the Ethernet PHY can provide Wake-on-LAN
support, and that is where we intend to implement this.

For that reason, we will *not* set "pmt" platform data flag,
and will set the STMMAC_FLAG_USE_PHY_WOL bit in the platform
data flags field.

We intend to support wake-on-LAN on this platform (soon), but
for right now we will defer adding that support.

					-Alex
