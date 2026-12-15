Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329239;
	b=41tWbpYG8BcQQvH5z2mMl4I4y05CPUUhCQpIpI2slogNrMWSUB3LctNbOhXufdlNB2BW
	 TH/WEhWH9d84WQHr7vsPd+OJUDWZk70t0Eof2qaoTrwWWVSh9ntrOR00yzrTZFWqR/waw
	 cfJRJNLaPlibFlICiwRyqSJDSD/2+BhH9myXbEGHkxFyHgSCeO3OxNY4Dc3Y7XPx6nvm+
	 N37JM3by67a0dm3CJa1aei7I+lgLHYna33sZ6bhQrxK+USVFPnR1a4hC1CnVzDExKlOYm
	 iZRcfAUXGM7ix0TMrRP8i9l2TAdKosYtTWHbd9L84sThsN5NUJM3uZbgb6pEmh4wyvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329239;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=04Zy1Y/NH3l+A8vfrnIbqwP8CVRDmfX6A3pVNEea7ow=;
	b=OpZzUMvOqxVB3N7YE7MRCNcYMAlDCEIPnoNzBfa8brcNEbtdSs8vKskhbpw0wmaMmFQa
	 SPGzvd8BMs+s9ecp0c//3o/Vjx5k8YaPv4Lc9DFEcu8V/qmbX5zwPAG3XDlfA1AvSbF7D
	 mh2NvKfvdVGa1X5Nh/qWTbe47LjhGxOyeujGnBu8EGl+wa5iHIixIvvS/3fOUA5FjvS+S
	 l1M6MsQmjV+wtVqMSM1wVoblpVsuzEcMsFJXN1oksfBlzjFHybE6yAOFCf4QdB20HOaHd
	 zmwY3L8WOLM9nDm+2De6Cgm/qp5qYT5sGsOuZq3jeHR5i1uXXmPnNk85VqYRlN2DMiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rf1ZfEuA;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B38606A326
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B38606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rf1ZfEuA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 43F5D4E419C6
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:07:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 012A360080;
	Tue, 15 Dec 2026 10:07:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ABCCF103C1972;
	Tue, 15 Dec 2026 11:07:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797329236; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=04Zy1Y/NH3l+A8vfrnIbqwP8CVRDmfX6A3pVNEea7ow=;
	b=Rf1ZfEuAKNmp6mHz7Y9FYwVvNGEo7O7e3d5Sb3krIiYlEx2CVIK/s3Rs36P6iCHANA2DxG
	E5mEOgLRAQIeU6ClghHD82GSxM4X/WiXmidyWh4oUB52oTXxWR3mv8/NFlWWenaHkp0nmc
	HpMIBKBWyP9l6onifs6nEMd0hwxjuTsqU7jIePYJG+1POSFJ+ZcHGO1ZLg4TqQDfM6aGTk
	aN9Oo3hC2QgVWngFvUc6AtTdpiGKsNppNBWYv1zvHjpvXp3jD9skYlHymMvHbJ7GTSmFOP
	bEXFsE9Si1D1ZJ4TO151J9wi0mKg1BPLdjIy3i6EzktccFy8tU0VdNAC0wrT9w==
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 11:07:13 +0100
Message-Id: <DNL81FBPTCQD.2DRDD8Y20OX20@bootlin.com>
Cc: <sashiko-reviews@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>
To: "Kory Maincent" <kory.maincent@bootlin.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
X-Mailer: aerc 0.22.0
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
 <sashiko-outbox-256926@kernel.org>
 <7ebfbc59-2ecb-4b38-9a57-3c78af5811d5@bootlin.com>
 <179726874485.265576.1906484425266749163.b4-reply@b4>
 <78e5978f-5200-4eb4-b611-71a03bba13d3@bootlin.com>
In-Reply-To: <78e5978f-5200-4eb4-b611-71a03bba13d3@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 15, 2026 at 10:43 AM CET, Kory Maincent wrote:
>
>
> On 12/14/26 18:19, Luca Ceresoli wrote:
>> Hi K=C3=B6ry,
>>
>> On 2026-12-09 10:29:38+01:00, Kory Maincent wrote:
>>> On 12/8/26 16:40, sashiko-bot@kernel.org wrote:
>>>
>>>> Thank you for your contribution! Sashiko AI review found 2 potential
>>>> issues to consider:
>>>> - [Medium] drm/panel: ilitek-ili9881c: remote data-lanes overrides
>>>>     2-lane panels to 4
>>>> - [Medium] drm/panel: ilitek-ili9881c: 3-lane DT falls back to 4 lanes
>>>>     in probe
>>>> --
>>>>
>>>> commit bbe12662b2a8e83d6d9ed6ebb47fce8eec47887c
>>>> Author: Kory Maincent <kory.maincent@bootlin.com>
>>>>
>>>> drm/panel: ilitek-ili9881c: Add support for two-lane configuration
>>>>
>>>> This commit adds two-lane DSI support to the ILI9881C panel driver by
>>>> programming page 1 register 0xB7 when configured for two lanes, and re=
ads
>>>> the lane count from the remote endpoint's data-lanes property with the
>>>> panel descriptor as a fallback.
>>>>
>>>>
>>>> [ ... ]
>>>>
>>>>
>>>> [Severity: Medium]
>>>> Should an explicit 3-lane remote endpoint fall back to ctx->desc->lane=
s?
>>>>
>>>> drm_of_get_data_lanes_count_remote() only returns 3 when the remote
>>>> endpoint specifies three data-lanes.  On a 4-lane panel descriptor, fa=
lling
>>>> back sets dsi->lanes to 4 on a 3-lane host, either failing attach with
>>>> -EINVAL or driving an unwired lane instead of rejecting it or using 2 =
lanes.
>>>>
>>>> Also, since port and data-lanes are optional in the binding, valid dev=
ice
>>>> trees that omit them will log "No or wrong devicetree lanes number" on
>>>> every boot.
>>>
>>> Yes but either we report nothing if there is something wrong, or we
>>> report it every times it's not described. There is no way to differ
>>> between no data-lanes property or a wrong one.
>>
>> We shouldn't all of a sudden start logging something when the property i=
s
>> missing, which was silent so far. And there are ways to differentiate
>> missing-property from invalid-value, just not from the
>> drm_of_get_data_lanes_count_remote() API. Unless another API does that,
>> you'd have to check for property existence and correctness separately.
>>
>> Also a probe should be silent in the "probe OK" cases, so dev_info() sho=
uld
>> be used rarely.
>>
>> I think the right thing to do here is:
>>
>>    if (property not present)
>>        use ctx->desc->lanes
>>    else if (property value absent or illegal)
>>        log an error, use ctx->desc->lanes (*)
>>    else if (property value > ctx->desc->lanes)
>>        log an error, use ctx->desc->lanes (*)
>>    else
>>        use property value
>>
>> (*) in principle here we should dev_err() and return an error; but if th=
ere
>>      are dts files around with such values, that would create a probe
>>      regression; I think it would be OK if all in-tree dts are legal, th=
ough
> Ok, but for that I will have to duplicate the code of the
> drm_of_get_data_lanes_count_remote() function which looks not good:
>
> endpoint =3D of_graph_get_endpoint_by_regs(port, port_reg, reg);
> remote =3D of_graph_get_remote_endpoint(endpoint);
> of_node_put(endpoint);
> ret =3D of_property_present(remote, "data-lanes")
> of_node_put(remote);
>
> Maybe we could rather modify the drm_of_get_data_lanes_count() to check
> if the property is present and return -ENODEV if that's not the case.

Sure (or maybe -ENOENT?), but first you'd have to check all callers,
recursively, to ensure such API change does not break something.

Otherwise duplicating the code, or adding a new API with better error
reporting, would be necessary.

>
>> Unrelated to your patch, but out of a quick look I think the
>> drm_of_get_data_lanes_count_remote() kdoc is wrong. It says [0]:
>>
>>    | * Return:
>>    | * * min..max - positive integer count of "data-lanes" elements
>>    | * * -EINVAL - the "data-lanes" property is unsupported
>>    | * * -ENODEV - the "data-lanes" property is missing
>>
>> But it actually returns -EINVAL if the property is missing, via
>> drm_of_get_data_lanes_count -> of_property_count_u32_elems [1].
>>
>> Can you double check whether I'm correct, and if I am send a patch fixin=
g
>> the kdoc?
>
> I already have sent a fix for that:
> https://lore.kernel.org/lkml/20261208150657.357452-1-kory.maincent@bootli=
n.com/

Ah, good, thanks! I just reviewed it.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
