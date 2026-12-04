Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406777;
	b=KTjJaAIJHQ8h26B7jMTak6YsQBa/80DPJ/NTKTXu6IslM99+L6RSVtM2/YEAahVuybwS
	 FmU3CBow6kH7E9cpBHN2unptX/WfXDgQUcr4prY4E78lBxY16xk81jmUdUCUYfYB6ZVzF
	 3IFFlqCOaWxi7ZfGnkYpMpDxtemSfMTpSLAq5y0aUyo11SZTT9KdDOqy3x3fDEyjXXFjK
	 63xk6BDszDyO8Mq6tPKagctznr8tQhgsZBTDSbioLoslhYG89OkAtiVY8jBH1IGMgQIUN
	 0A5hOBl+slH09fwj0F1qgoHGbHr8zVuObIUg+ZL2DUFMEmF1qVO3A//o7eiM7VCRLaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406777;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ryz+XI2GQV6thPEYM/1dw1gzEzVxqel1+g4yUFQg8+4=;
	b=E/rnBEuWAyuThS7SpvmdXF2MAQkfmIFyfTvztNb9gnLpj/TFQvXb/ycMYIPTGZVg+vJx
	 vp6dT0V5voHoKZ0hlQ5wpiocc1EKt1CoZtvrhfBcHoAd2bVy3pBHSoxX8iT9ZGHskJL5i
	 geN6eHTsunuf6GWVdANzroh+OW0uwi5hmBFETPpU61oLuzqOx+Rj8Tq5bGOXKfg12RxhO
	 1IZ0V2ChjmcfewRwC0Ak9NW9B4pljSXiSOcmLp2YGOnz6JoF/6N4rV/Zh3EtLTR4Gd+v5
	 /KLIREd81VdM/youqwhVgOVkHZC72qq+wR+TvqPiOW+XZjz4AQnr/vrPdVbwwc5rmfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qSFohbW7;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB50606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 17:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB50606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qSFohbW7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DC3014E417DF;
	Fri,  4 Dec 2026 17:52:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9EC54603C4;
	Fri,  4 Dec 2026 17:52:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 324E311EA1834;
	Fri, 04 Dec 2026 18:52:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796406772; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ryz+XI2GQV6thPEYM/1dw1gzEzVxqel1+g4yUFQg8+4=;
	b=qSFohbW7G1P+5LtKAQcnNO5wlxWJEmpfS1IEpuD35D2tPMj/3oSsqYZoaH+pW634sXBAYN
	v5xEjQhy2dS4RFF4APfcuJn4BJGOTjr5z8WpSsclJ7lJAP78TLJhkb97xsJOftSH2lJO7j
	Vg5Mj8+w/SJPm2tzO62a1iQIKrFdU/KgAjI8etjFJ5sZo7z7BIQk3pLi/Qs/eGjh+4Bc2d
	P6RIlLStILPTxG0eKHNBhSZi3Upb2rAZNikVW0Cj+siVvye6zptgvvJqB4cOGvvKIo3iUr
	2PD4gowoSffdaXKi9+6on/aZwkLOve9Wex7doXKDy7d5owD8ZL1o8Fkatbkguw==
Message-ID: <118893ac-bce7-4dd1-976c-f65c0e1d8048@bootlin.com>
Date: Fri, 4 Dec 2026 18:52:35 +0100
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
Subject: Re: [PATCH v3 3/3] drm/panel: ilitek-ili9881c: Add Saef SFTO340XC LCD
 panel
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
 <20261204-feature_sfto340xc-v3-3-2417aeda6126@bootlin.com>
 <sashiko-outbox-250310@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-250310@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/4/26 18:25, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/panel: ilitek-ili9881c: sfto340xc_desc allows zero-lane DSI
>    attach
> - [Low] drm/panel: ilitek-ili9881c: ambiguous msleep_delay name and
>    sparse commit log
> --
> 
> commit 4b933e45a7a7d06f22ea905fd9c78d336f5a6ba9
> Author: Kory Maincent <kory.maincent@bootlin.com>
> 
> drm/panel: ilitek-ili9881c: Add Saef SFTO340XC LCD panel
> 
> This commit adds support for the Saef Technology Limited SFTO340XC LCD
> panel to the Ilitek ILI9881C driver, including a new optional post-display-on
> delay field in struct ili9881c_desc.
> 
>> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> index a858830c9f520..b090cb2a49725 100644
>> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> @@ -45,6 +45,7 @@ struct ili9881c_desc {
>>   	const unsigned long mode_flags;
>>   	u8 default_address_mode;
>>   	unsigned int lanes;
>> +	const unsigned int msleep_delay;
>>   };
> 
> [Severity: Low]
> This isn't a bug, but msleep_delay names the helper rather than the
> transition or unit, while ili9881c_prepare() already has several other
> delays; something like post_display_on_delay_ms would be clearer.

Ok I will change its name.

> The commit message also omits this new delay field and does not explain why
> the SFTO340XC panel needs a 100 ms delay after MIPI_DCS_SET_DISPLAY_ON.
> 
> [ ... ]
> 
>> @@ -3060,6 +3282,15 @@ static const struct ili9881c_desc k101_im2byl02_desc = {
>>   	.lanes = 4,
>>   };
>>   
>> +static const struct ili9881c_desc sfto340xc_desc = {
>> +	.init = sfto340xc_init,
>> +	.init_length = ARRAY_SIZE(sfto340xc_init),
>> +	.mode = &sfto340xc_default_mode,
>> +	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
>> +		      MIPI_DSI_MODE_LPM | MIPI_DSI_CLOCK_NON_CONTINUOUS,
>> +	.msleep_delay = 100,
>> +};
> 
> [Severity: High]
> Can leaving .lanes unset in sfto340xc_desc cause a zero-lane DSI attach?

No this would cause to have the default 4 lanes DSI.

> When a DT node follows the ilitek,ili9881c.yaml binding and omits port or
> remote data-lanes, drm_of_get_data_lanes_count_remote() returns an error,
> but ili9881c_dsi_probe() only logs a message and still attaches the device
> with dsi->lanes == 0:
> 
> drivers/gpu/drm/panel/panel-ilitek-ili9881c.c:ili9881c_dsi_probe() {
> 	...
> 	dsi->lanes = ctx->desc->lanes;
> 	if (!dsi->lanes) {
> 		ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
> 		if (ret < 0)
> 			dev_info(&dsi->dev, "No lanes number described");
> 		else if (ret != 2 && ret != 4)
> 			dev_warn(&dsi->dev, "Wrong lanes number");
> 		else
> 			dsi->lanes = ret;
> 	}
> 	...
> 	return devm_mipi_dsi_attach(&dsi->dev, dsi);
> }
> 
> mipi_dsi_attach() does not reject zero lanes, so DSI hosts such as
> vc4_dsi_host_attach() immediately divide by zero (24 / dsi->lanes) during
> attach.
> 
> Should sfto340xc_desc set .lanes explicitly, or should ili9881c_dsi_probe()
> return an error (or fall back to a valid default) when a 2- or 4-lane count
> cannot be obtained?

A possibility would be to do the contrary, if no lanes described use the 
number of lanes described in the driver descriptor.
But well what I did is the same behavior as the jadard driver:
https://elixir.bootlin.com/linux/v7.3.4/source/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c#L3200

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

