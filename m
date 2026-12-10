Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921788;
	b=PUtOHjXlZBYgYqw0gIoaEAIanuPKW106l+fSDF0I60GdYXJ78k8EiheAKeqgu05SNEdj
	 yMUGkNuE3XAX8JrGS06Xjv0hVUyEAUiwe6SyUQ+H6KXudRSsUDzYHjfLwbb0v6VEzE31p
	 UBWUFqWQvRuu5+oChCcETuDgy1F4V2dW5+GDSMqMADsSI2mpL37hmHdKNhZNccgvGXEMC
	 vKr5UvVssLcdq8RcIBWaDo3Zfia8hywEGVLlwldrNXe/9szjl+AF2AFLjAO2b1VFwuNtd
	 by7z5xh/cSdajba6pgFHe29C2DuRXCSKxueglqltLKmfcp/NTIyd0mmUarCZk4Ex2Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=d4Mt/sB7uaxDrId6zl85UI9AIRBNAWRHAZX1aTroVg8=;
	b=CMRcBqi6U9bQK1O8wybUO/bv/m/zna9e516OfgPgPH4UkKWDF9LBPoDHYqBDczqiU9hU
	 i307iGLUPichOC1orH70HmQDXe+T3lEtbujxfR+Cfio3BsRiFfvXaJJuTvp5ZAtwnzN9h
	 kyA9dgEEfL9y/ym/14BUtmk6fO63FrSH8mJAeA/q5ULYylKeVCSr2RghKVmDXqs5yRWpR
	 E4OIvshFx4aYUdJIpv1xvIVdVBYoLZNfQTWhUZK/Q3Nnxu9u3bt5z1nuf7dkfzaedeIVi
	 zfH0SOtG0oXlGQ0D8L1dOi744SAbYW7czsqnaBN9hMpfEVMO3rNWxAwx3YIOHTJ0iSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoIMaDlX;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9CD606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 16:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoIMaDlX
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so387765e9.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 08:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921786; x=1797526586; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4Mt/sB7uaxDrId6zl85UI9AIRBNAWRHAZX1aTroVg8=;
        b=SoIMaDlXY6V/bJx6oMvispXU9kbE4MNsMDc6jCwPL7Rw0rPm5XoCyoL+A9iVx/6cn+
         tOKSwgzZ+UwUJJ1pS8ScDem+hYpkgXhMy6iHynwjMTpq8QeUZpr9ZgjRpo0jCw2MKJBA
         OleCNzmmGWu3YNNaD7D7P8mxcvlpLrQKDo1AlToJpeK7ue+WVD+wehEAeCCqIw31swuy
         JJSjM2L/3/DRca8kn/cCiK3gEVFqpMXhM2RiHS3AUcRs2POnSNiwc6ZjMvrAhRGFtywc
         IBVPMObCdbXTPSVXUOKI76puZmBczggnhBPJ0xffO+TqOkt2K1sCXiC7A6oXsJJXC301
         LBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921786; x=1797526586;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d4Mt/sB7uaxDrId6zl85UI9AIRBNAWRHAZX1aTroVg8=;
        b=xcHlPKooMuZIje8PjuD9aZ5yoGEnD56co6HHl+CDrej7vlYI54muX9os8IlczsHmxk
         KLn0T1KZMm0mDNapIS2IRf57gvQ3Ix2EI5q0qquIMtjYVrA4X/8Fn5sU2CnVisu4LywX
         O7AXawycKr9appcmqN1Kvz78uxRUkWFwijgMcR+mCvlFUqVTz7miRLuTmoIIgL737DVV
         xEjH3LCfld0iP27ESF4NapnV2VWbDJ9EmEquvCiku6y+uOew0ZWAl2kvAW/8+W99BANd
         Q6HNrSoVY25NfXqkk4UBsSrKlYz8nKm/MMHZibFen7ELH3nRw4mWNCo0zChKTVMX2UNw
         LwOw==
X-Gm-Message-State: APuU4Z9GqFvuNmEI0tWQ1PNt+2qgNxg3JueGeVI9BSytfQEa5P5EFMUb
	PszH7NEg6LIq7PEo4t0YGoWrgXqoewdsA23bz+D44LC/TglPEqe62TJd7sPGi66j
X-Gm-Gg: AZFdTZf7L4qcLufkWJgVs3sPXr4E0K23UGxCvOKj/RNVsg5zLlz8WMqMOOcR2YZCTHN
	0QTiJD5A9q5LZ854n4gfgDKUsiauBnq2N38cr1mtQ6tXxRoJH5Xhn8IdLFXrrD2p/AthwymNE2D
	CLm+JplvlaM6GBfUvtW3IqBHscj+9+EXy3v8yymmEJnAjRZvjgbQIzU8CPiau72MexhM/LlAMfQ
	JaJbBZtI4WJ56x/OwFzcRQ8+0Du1cAnu1W6VkqFBScRGp2xusDQTBqc6JYYAdOc4H/PtjvvwQMf
	Q8cKVmymyXl43OnkSeTaEQa8Vm38tVFij2aZOTT8ZeurmMSLrmLejcqFUHriOpUs8dEoMf9J602
	QG1ALZZbIbDvlXddVegQfcLMK5taQRYyZ23nDoTktDGRaOBWYyfJsQw/V9J/ca6V+LhJIq1U1/P
	eOAP5qN1nKuuRJapU8TE8K5sxP3uuxRK6lWk/LZB1xdFX8bGeqBNguuHCl3Zbbq9TlqxL8CeItN
	znUyMc8v1oDVgM+1/NzFI4ATKjHeBYFw275hQ5bflTs+31sMyG6I7PXUOFdPLjTVnMBQVFSqqET
	t+KdMjnUtzArTFPZWeDAXKqvXwF1+JYt2iDTrQ7rrXX1Ngsg+Felsw32zbUMadHCSjvzaIMgUlD
	SWEqSPUEVf/A4Wjephia4hQL1eIGa
X-Received: by 2002:a05:600c:4f54:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc0ed40223mr127991495e9.33.1796921786341;
        Thu, 10 Dec 2026 08:56:26 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm14692121f8f.39.2026.12.10.08.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:56:25 -0800 (PST)
Date: Thu, 10 Dec 2026 17:56:25 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
Message-ID: <3sdt7uhemzo2oiva3piagqfvkzz5axbc4h57gsreoqpvjdonsi@ihkograacajs>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261587@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-261587@kernel.org>

On Thu, Dec 10, 2026 at 04:20:31PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] of: property: fw_devlink does not traverse gpio-map nexus
>   nodes
> - [Low] dt-bindings: connector: toradex,camera-connector uses base.yaml
>   meta-schema
> --
> 
> commit f71219e77617983b4e772f46312d56eb51c457d2
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> dt-bindings: connector: Add Toradex camera connector
> 
> This commit adds a Devicetree binding schema for the Toradex 24-pin camera
> connector, modeling its sideband reset, power-down, identification, and
> power-control signals as a GPIO nexus.
> 
> Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
> 
> > diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > new file mode 100644
> > index 0000000000000..27fee3defde7e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > @@ -0,0 +1,81 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
> > +$schema: http://devicetree.org/meta-schemas/base.yaml#
> 
> [Severity: Low]
> Should $schema reference meta-schemas/core.yaml# instead of base.yaml#?
> 
> Using base.yaml# causes dt-doc-validate during make dt_binding_check to skip
> the core DT binding meta-schema checks (such as cell, GPIO, phandle, and
> keyword validation).  base.yaml# is reserved for generic common
> consumer/provider schemas, whereas concrete bindings use core.yaml#.
> 

with core.yaml, dt-doc-validate fails with "'gpio-controller' is a
dependency of '#gpio-cells'". A pure GPIO nexus has #gpio-cells but no
gpio-controller, so it can only use base.yaml.

Since the binding has been discussed before and was Acked by Conor, I
think we're ok here.

> [ ... ]
> 
> > +properties:
> > +  compatible:
> > +    const: toradex,camera-connector
> > +
> > +  "#gpio-cells":
> > +    const: 2
> > +
> > +  gpio-map:
> > +    minItems: 1
> > +    maxItems: 4
> 
> [Severity: Medium]
> Will consumers referencing this driverless gpio-map nexus node stall or
> defer indefinitely under fw_devlink?
> 
> While of_get_named_gpiod_flags() resolves gpio-map via
> of_parse_phandle_with_args_map(), fw_devlink's GPIO parsers in
> drivers/of/property.c (parse_suffix_prop_cells() and parse_gpio_compat())
> call of_parse_phandle_with_args() instead.
> 
> Because a root-level toradex,camera-connector node has a compatible
> property and is not in of_skipped_node_table, of_platform_default_populate()
> instantiates an unbound platform_device for it, and consumers referencing
> it via *-gpios or gpios get a managed device link to that driverless device.
> 
> This stalls consumer probes at boot until the deferred probe timeout expires
> (10 seconds on modular builds), causes runtime overlays applied after
> fw_devlink_drivers_done() to defer permanently, and leaves consumers without
> fw_devlink links to the underlying GPIO controller.
> 
> Updating parse_gpio, parse_gpios, and parse_gpio_compat in
> drivers/of/property.c to use of_parse_phandle_with_args_map() would resolve
> the nexus to the real GPIO controller supplier.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=1

All the fw_devlink comments are accurate but stale, since a series
fixing these problems was applied yesterday by Rob in his tree:
https://lore.kernel.org/all/20261209173417.GA3758839-robh@kernel.org/

Kind regards,
Ernest

