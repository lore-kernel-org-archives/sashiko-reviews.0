Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327805;
	b=uZBKSINpvh/BihF8KrAA0N+Ga5mUcCpuphqRxP09bAp4vaIT80DvJ3umumEdJblUlzLO
	 XB5vXWwELvgwkPhaEk5nRcUJA6KqjGYi6Y6B30zmEpQ7D1qm1gKlc1DqJ5nexyEu4h2fM
	 hQ0bCH3Pp6HvzQeqP47jhqTIFb8JY7IJHXl1yvPHiqnhEu1Kah0Rn3T4WId7W/YWWZ/wP
	 aLtQCmsd97PH+zeJ5OixZ7Rtmh16s51/koixMXxge6MyFbUCg32aafEQ50PvBlEXdURlk
	 UaYGhSHwlHFss92yDwlubHrm7fhlNVXSZKOjdeUhlhF+8+Y5jjOUM5USNcJW6gTa1BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327805;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=6BOPBh7ZrdBFjsqLz+kKWflZW3cItTucePviyyxxq8s=;
	b=n45S1uzIAJcMaowGHDt6a0VDRz250X36s3sZ+SzknSvdrwz68t/lozEg2m3D7DxexAw1
	 dulM+fHXBE3bm7/O2IMOulZy/n/aJnH0kN9jJ/RRzkrpMYMMCktA0EHntsdUzwfPKiEAO
	 lGG1BQYwKrXHdjtdwoIz8P7ZCvCWBBTmb59awTmwzc0WJJIslmUP8AqfnNOssG7kgDhhW
	 hH547vW1oADarPKl2rJBfRP47DInhIPNmE5rLdsUT95HJwWrrplMIc28cckYVk7KQumQw
	 Da7zZcaUSvnzZRr+m3gAsdGe+GpQH9CyczZR29e7wfCf/PVW7L/tjRi0w8Qim5ueykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dSAhRFqd;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AA0606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dSAhRFqd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3C1234E419C8;
	Tue, 15 Dec 2026 09:43:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 120F760080;
	Tue, 15 Dec 2026 09:43:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07508103C1438;
	Tue, 15 Dec 2026 10:43:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797327802; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=6BOPBh7ZrdBFjsqLz+kKWflZW3cItTucePviyyxxq8s=;
	b=dSAhRFqdvtSKhDnKxAOyYbvnMTIchZ92Q23IWNPTDrhxt0a0FL1+zoih+dSbWr8Fjhbrnv
	k2g1M11g3SpD+ulZuxoP9kAfCOMUjyZG/qzoILbVVAKPdsXRreehYh5558j52qObwQLan6
	3tNssg4rZsH16zULSRsmEbIWWJQCFjHmXcBStMBMUpFEB3bUzwKoYc+wtu20pu95648+z/
	8YzD+9dLtaIxzIW9kt8t+LkxlzP8jCYnK0pL/Mfgl7aESTjzApNmtndkpnQ+7z81MBRKSP
	5x6tPrcEksKUiG0L3mK+Y3ch+lXB8f6YNzh6LdxQzKvJ++mZt02RWM7KFsI6mA==
Message-ID: <78e5978f-5200-4eb4-b611-71a03bba13d3@bootlin.com>
Date: Tue, 15 Dec 2026 10:43:18 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
 <sashiko-outbox-256926@kernel.org>
 <7ebfbc59-2ecb-4b38-9a57-3c78af5811d5@bootlin.com>
 <179726874485.265576.1906484425266749163.b4-reply@b4>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179726874485.265576.1906484425266749163.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/14/26 18:19, Luca Ceresoli wrote:
> Hi Köry,
> 
> On 2026-12-09 10:29:38+01:00, Kory Maincent wrote:
>> On 12/8/26 16:40, sashiko-bot@kernel.org wrote:
>>
>>> Thank you for your contribution! Sashiko AI review found 2 potential
>>> issues to consider:
>>> - [Medium] drm/panel: ilitek-ili9881c: remote data-lanes overrides
>>>     2-lane panels to 4
>>> - [Medium] drm/panel: ilitek-ili9881c: 3-lane DT falls back to 4 lanes
>>>     in probe
>>> --
>>>
>>> commit bbe12662b2a8e83d6d9ed6ebb47fce8eec47887c
>>> Author: Kory Maincent <kory.maincent@bootlin.com>
>>>
>>> drm/panel: ilitek-ili9881c: Add support for two-lane configuration
>>>
>>> This commit adds two-lane DSI support to the ILI9881C panel driver by
>>> programming page 1 register 0xB7 when configured for two lanes, and reads
>>> the lane count from the remote endpoint's data-lanes property with the
>>> panel descriptor as a fallback.
>>>
>>>
>>> [ ... ]
>>>
>>>
>>> [Severity: Medium]
>>> Should an explicit 3-lane remote endpoint fall back to ctx->desc->lanes?
>>>
>>> drm_of_get_data_lanes_count_remote() only returns 3 when the remote
>>> endpoint specifies three data-lanes.  On a 4-lane panel descriptor, falling
>>> back sets dsi->lanes to 4 on a 3-lane host, either failing attach with
>>> -EINVAL or driving an unwired lane instead of rejecting it or using 2 lanes.
>>>
>>> Also, since port and data-lanes are optional in the binding, valid device
>>> trees that omit them will log "No or wrong devicetree lanes number" on
>>> every boot.
>>
>> Yes but either we report nothing if there is something wrong, or we
>> report it every times it's not described. There is no way to differ
>> between no data-lanes property or a wrong one.
> 
> We shouldn't all of a sudden start logging something when the property is
> missing, which was silent so far. And there are ways to differentiate
> missing-property from invalid-value, just not from the
> drm_of_get_data_lanes_count_remote() API. Unless another API does that,
> you'd have to check for property existence and correctness separately.
> 
> Also a probe should be silent in the "probe OK" cases, so dev_info() should
> be used rarely.
> 
> I think the right thing to do here is:
> 
>    if (property not present)
>        use ctx->desc->lanes
>    else if (property value absent or illegal)
>        log an error, use ctx->desc->lanes (*)
>    else if (property value > ctx->desc->lanes)
>        log an error, use ctx->desc->lanes (*)
>    else
>        use property value
> 
> (*) in principle here we should dev_err() and return an error; but if there
>      are dts files around with such values, that would create a probe
>      regression; I think it would be OK if all in-tree dts are legal, though
Ok, but for that I will have to duplicate the code of the 
drm_of_get_data_lanes_count_remote() function which looks not good:

endpoint = of_graph_get_endpoint_by_regs(port, port_reg, reg);
remote = of_graph_get_remote_endpoint(endpoint);
of_node_put(endpoint);
ret = of_property_present(remote, "data-lanes")
of_node_put(remote);

Maybe we could rather modify the drm_of_get_data_lanes_count() to check 
if the property is present and return -ENODEV if that's not the case.

> Unrelated to your patch, but out of a quick look I think the
> drm_of_get_data_lanes_count_remote() kdoc is wrong. It says [0]:
> 
>    | * Return:
>    | * * min..max - positive integer count of "data-lanes" elements
>    | * * -EINVAL - the "data-lanes" property is unsupported
>    | * * -ENODEV - the "data-lanes" property is missing
> 
> But it actually returns -EINVAL if the property is missing, via
> drm_of_get_data_lanes_count -> of_property_count_u32_elems [1].
> 
> Can you double check whether I'm correct, and if I am send a patch fixing
> the kdoc?

I already have sent a fix for that:
https://lore.kernel.org/lkml/20261208150657.357452-1-kory.maincent@bootlin.com/

Regards,
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

