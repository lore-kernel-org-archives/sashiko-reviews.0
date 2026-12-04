Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407542;
	b=TlPZsjX5EGTlUIKf9qnQzwVaiFuyU+PUHwGAe2OhnIKmPaC83EWLY6WoL89w8QeBtBuS
	 wlrczjxHFfYYHswbXs0l+5C1jCeoG+agYNKUtZ9cGpLg0j4JyT7Hb16K5ik4SQz56Yz1Y
	 M5jPm2GkdUCft8mb4sLupyvNCTyIehkUbHQO/PXNdHAVzGVQ0qqor9Xm3asHxPp/xhufK
	 RU/dkr0vOOoHW3SuLaRXHQKVpBLXggGba+R/IJh9qkQKi4rdkH77xp3/gtZkJDav4EqEv
	 fr2f/y9NGfkPcmYsue/GRShFDQVZA9PuH4rPh769tp/zQwlSM+/nqRWiNZZ52Dtz11g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407542;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=5140Ew8jUrncCWfAjP3mvPoO+8Uy+f959UX8Y4z9Sfk=;
	b=uIjj7BcETjJslVFI4sNo/Id9uy1NvSYI+rdCgwlQTwyKa4JwQ/8LDBfrrwRWjZYaeja8
	 fRWU06ODW1BcZAe9E/5wEYvzN1koAZbBW6gX8bRDZkaUR8wdw2bDfYisLnVJJxqSsWPmP
	 gPQZeXsxs0+NZNCsR4AW7CIZBtAKX6qkCaCfouklg3h2ucFAXI6KmC1NeYZXS1OGxUc5Z
	 A3vw9RclFVTPraD9hPrMOU6uHDs1DFFyxmlL4s2s+PIyghDsyk/nFslPo8sqbCEgtfLOK
	 wmcnt+ZqucDdL9wH3xofbDVsfLW8Mz3OjbdoP3D9b9NC/0nnPJAO2HC2LLT4mqrKe0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1gJueQhP;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514D0606A681
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 18:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 514D0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1gJueQhP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9C4574E41890;
	Fri,  4 Dec 2026 18:05:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6239F603C4;
	Fri,  4 Dec 2026 18:05:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6516511EA1830;
	Fri, 04 Dec 2026 19:05:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796407535; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=5140Ew8jUrncCWfAjP3mvPoO+8Uy+f959UX8Y4z9Sfk=;
	b=1gJueQhP+V1gIlOcBkGGH+I+uNjuFcTuOKRffNdcAN0Eek3nspkGkTbAGMpjVayejTJm0J
	2s2mLbF3QyMerpSaa+YEhAggKVrZCGw+MKU0RCrMjfbNKnM0XCtTRs3rjyGOMwqY1XaedM
	PclTpkHxyl2fDhrnZ2TmWCETmWkN8f6DgY9qR1XrnhHZ0W+KCoE91I9Yb+VwTSiJ9elJrQ
	BbUu7N34NwmA/QXU1a9f1dhIvmt9FcnH7Ux8K5HYsUyidotvnEv+a8KMOnEG1umHZwnV2c
	ApsOrWP+oXbGSG5qv923h+hhISHtUozvXac/a83T6hIOQtba9t7JhXqEuX4oJw==
Message-ID: <b65860c0-321a-4834-a0a4-9054f061120c@bootlin.com>
Date: Fri, 4 Dec 2026 19:05:33 +0100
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
Subject: Re: [PATCH v3 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
 <20261204-feature_sfto340xc-v3-2-2417aeda6126@bootlin.com>
 <sashiko-outbox-250316@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-250316@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/4/26 18:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/panel: ilitek-ili9881c: ili9881c_dsi_probe() attaches with
>    0 lanes
> - [Low] drm/panel: ilitek-ili9881c: missing newlines in
>    ili9881c_dsi_probe() logs
> --
> 
> commit e899140e568f50f7b97bce08c9f86acfc451c3c2
> Author: Kory Maincent <kory.maincent@bootlin.com>
> 
> drm/panel: ilitek-ili9881c: Add support for two-lane configuration
> 
> This commit adds support for two-lane configuration in the ILI9881c panel
> driver and reads the lane count from the remote DSI endpoint when the panel
> descriptor omits it.
> 
>> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> index 0854c4cf7ebd7..a858830c9f520 100644
>> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> 
> [ ... ]
> 
>> @@ -3012,13 +3024,22 @@ static int ili9881c_dsi_probe(struct mipi_dsi_device *dsi)
>>   	if (ret)
>>   		return ret;
>>   
>> -	ret = devm_drm_panel_add(&dsi->dev, &ctx->panel);
>> -	if (ret)
>> -		return ret;
>> -
>>   	dsi->mode_flags = ctx->desc->mode_flags;
>>   	dsi->format = MIPI_DSI_FMT_RGB888;
>>   	dsi->lanes = ctx->desc->lanes;
>> +	if (!dsi->lanes) {
>> +		ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
>> +		if (ret < 0)
>> +			dev_info(&dsi->dev, "No lanes number described");
>> +		else if (ret != 2 && ret != 4)
>> +			dev_warn(&dsi->dev, "Wrong lanes number");
> 
> [Severity: Low]
> Both dev_info() and dev_warn() strings are missing a trailing '\n', unlike
> the other log messages in this driver.

Oops indeed.

>> +		else
>> +			dsi->lanes = ret;
>> +	}
>> +
>> +	ret = devm_drm_panel_add(&dsi->dev, &ctx->panel);
>> +	if (ret)
>> +		return ret;
>>   
>>   	return devm_mipi_dsi_attach(&dsi->dev, dsi);
>>   }
> 
> [Severity: High]
> Can this call devm_mipi_dsi_attach() with dsi->lanes set to 0?
>
> When ctx->desc->lanes is 0 and the remote endpoint omits data-lanes or
> specifies an unsupported count such as 3, ili9881c_dsi_probe() logs a
> message and falls through without setting dsi->lanes or returning an error.
> 
> DSI host drivers assume device->lanes >= 1: vc4_dsi_host_attach() divides
> by dsi->lanes directly, causing a divide-by-zero oops during attach, and
> dw_mipi_dsi_get_minimum_lbcc() indexes minimum_lbccs[dsi->lanes - 1],
> causing an out-of-bounds read.
> 
> Also, drm_of_get_data_lanes_count_remote() returns -EINVAL for out-of-range
> counts as well as missing properties, so the ret < 0 branch misreports
> invalid lane counts as missing.  Returning an error on both failure
> branches, as jadard_dsi_probe() does, avoids attaching with zero lanes.

I can't do that, because this will broke panel like the kd050hdfia020 
which have no lanes number described in the descriptor and maybe no 
data-lanes devicetree parameter.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

