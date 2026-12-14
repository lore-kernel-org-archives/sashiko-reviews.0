Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268752;
	b=UY4vVfrQmmJka37SIub4s/rMlPnlLnyJ6q73rVhy7ltFCugpsfX/B6tKoFCb6CGLD/q/
	 PUBek7kUKsbOvYWT4Bg4AwBlU/QDTKPpWL16i34yO+aFGGJ2HDjGY4kx+se0OUFc3sQ5m
	 ZboluxUsyvznbL+HXrcQPt7PL1Fv5C/8Cp4PVeyWRtd8Bwc46lPB/sGaqxIO+dMWdNP/V
	 FQ++AuuhjGe3eG3D+5Y7Y8iadVOoGBRFszXODyxcVIA599+IxAs4qRXrlKLqana/JofMc
	 F9IVTWbmDnTJkc1wu9Xgf4Sm6FIekJf7jGmKK+IpbWQ/FBhWsfbbKT3DlXOQ52AhC3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268752;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=Rjk7wo87y6S0076R3Pv0yIvl2bCpr69jKRaRWFDQRTY=;
	b=Fb2oVTpOGVaZ3xWfmRvlM2CoRlwNs1mwQv79BlYx8Jz+bXIqlQMYuOYsfXH7AeBTymJ0
	 CL+in066Z7H50nClin9gmuIaTWsxZmhNqkx0jwQ0ziLY1Ta2CT1nl94VcT+uTFPKT2SSh
	 5oYzdr0bnUhv8Dl+Pv222AvAUkq1azQh//HQTYzHbtBmGDUjs7wQKmMT1UKym9qYJRIM0
	 qStOckQjV3SgfgXJAg8LOIcyzQRGzEXvuKPDZILf8MMP/2ZK6JMrcqkZ1mSaoP4jCKEY7
	 Oh0o1z4+PZTBItUc9uz1TO8xSyAnZ0mTOxWt7+x3UffEjPaVeCrUef27cpvWhc9LfqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HhwfkNI6;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D7F60A2606
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 17:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D7F60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HhwfkNI6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7AFEF1A19D9
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 17:19:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3F36060223;
	Mon, 14 Dec 2026 17:19:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 441DF103C1BE6;
	Mon, 14 Dec 2026 18:19:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797268747; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Rjk7wo87y6S0076R3Pv0yIvl2bCpr69jKRaRWFDQRTY=;
	b=HhwfkNI63KqVDjs4HPHeDenYmWt+xvE+v8qhuW9uciuyven+FfPpXLbW38RW+3lHSBdyUx
	HsSyEQzFWaC5usLgN1PXMgTppmmQHSImf/V25OMFPtM8Qb62YiZzDJSV6Zh/dlN9UgI7aB
	VOamtRJgKF1HmozIyG8IKLg4yMDP7FOxFf0L/0GMVv0KsPhI2/XIQA5QzXm7wb/aGQ7J1y
	7BppY1aYCDZA3z/KlGNCNcXVFURYzWydTIFIILhcjXxqZpIVUgbJ4qLm6vy2pKc3KYDyt+
	peiGgR9FCxFxdcvY27kWsFx+Am06pZEqAUS9GQSWDGMuc+NexGjccu9toErBqg==
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <7ebfbc59-2ecb-4b38-9a57-3c78af5811d5@bootlin.com>
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
 <sashiko-outbox-256926@kernel.org>
 <7ebfbc59-2ecb-4b38-9a57-3c78af5811d5@bootlin.com>
Date: Mon, 14 Dec 2026 18:19:04 +0100
Message-Id: <179726874485.265576.1906484425266749163.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Köry,

On 2026-12-09 10:29:38+01:00, Kory Maincent wrote:
> On 12/8/26 16:40, sashiko-bot@kernel.org wrote:
>
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] drm/panel: ilitek-ili9881c: remote data-lanes overrides
> >    2-lane panels to 4
> > - [Medium] drm/panel: ilitek-ili9881c: 3-lane DT falls back to 4 lanes
> >    in probe
> > --
> >
> > commit bbe12662b2a8e83d6d9ed6ebb47fce8eec47887c
> > Author: Kory Maincent <kory.maincent@bootlin.com>
> >
> > drm/panel: ilitek-ili9881c: Add support for two-lane configuration
> >
> > This commit adds two-lane DSI support to the ILI9881C panel driver by
> > programming page 1 register 0xB7 when configured for two lanes, and reads
> > the lane count from the remote endpoint's data-lanes property with the
> > panel descriptor as a fallback.
> >
> >
> > [ ... ]
> >
> >
> > [Severity: Medium]
> > Should an explicit 3-lane remote endpoint fall back to ctx->desc->lanes?
> >
> > drm_of_get_data_lanes_count_remote() only returns 3 when the remote
> > endpoint specifies three data-lanes.  On a 4-lane panel descriptor, falling
> > back sets dsi->lanes to 4 on a 3-lane host, either failing attach with
> > -EINVAL or driving an unwired lane instead of rejecting it or using 2 lanes.
> >
> > Also, since port and data-lanes are optional in the binding, valid device
> > trees that omit them will log "No or wrong devicetree lanes number" on
> > every boot.
>
> Yes but either we report nothing if there is something wrong, or we
> report it every times it's not described. There is no way to differ
> between no data-lanes property or a wrong one.

We shouldn't all of a sudden start logging something when the property is
missing, which was silent so far. And there are ways to differentiate
missing-property from invalid-value, just not from the
drm_of_get_data_lanes_count_remote() API. Unless another API does that,
you'd have to check for property existence and correctness separately.

Also a probe should be silent in the "probe OK" cases, so dev_info() should
be used rarely.

I think the right thing to do here is:

  if (property not present)
      use ctx->desc->lanes
  else if (property value absent or illegal)
      log an error, use ctx->desc->lanes (*)
  else if (property value > ctx->desc->lanes)
      log an error, use ctx->desc->lanes (*)
  else
      use property value

(*) in principle here we should dev_err() and return an error; but if there
    are dts files around with such values, that would create a probe
    regression; I think it would be OK if all in-tree dts are legal, though

Unrelated to your patch, but out of a quick look I think the
drm_of_get_data_lanes_count_remote() kdoc is wrong. It says [0]:

  | * Return:
  | * * min..max - positive integer count of "data-lanes" elements
  | * * -EINVAL - the "data-lanes" property is unsupported
  | * * -ENODEV - the "data-lanes" property is missing

But it actually returns -EINVAL if the property is missing, via
drm_of_get_data_lanes_count -> of_property_count_u32_elems [1].

Can you double check whether I'm correct, and if I am send a patch fixing
the kdoc?

[0] https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/gpu/drm/drm_of.c#L548-L551
[1] https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/of.h#L1240-L1241

>
> >> +	} else {
> >
> > [Severity: Medium]
> > Can this overwrite dsi->lanes to 4 on panels that only support 2 lanes?
>
> Yes, but I think the devicetree should prevail on the driver config.
> As data-lanes parameter devicetree was not parsed until now I don't
> think will be a lots of it in the devicetree.

If the dts declares more lanes than the driver claims as supported, it
looks like either a bug in the dts or in the driver. So, as said above,
either erroring out or at least logging an error would be the right thing
to do.

Luca

