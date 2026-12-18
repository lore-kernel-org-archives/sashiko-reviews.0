Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603398;
	b=Al4eZY01SltPCBZb0HlvGvJn53IHIAvUIlB6O8d28BbELKVdnjI+rwLQpcm1PygSbD2Z
	 5/aFddSSXjnl3PdHhYr2XJG/tctdMwUOhmTEdNpefvrLlr/G8GVDs1tj6QQ8MmshHHBrI
	 GxL75/wDA9uoeStpXliVIVqPxMZNzxhX/rYYEA1fhTNyITTSlGtF+vX3FNYcj+4ofyRvU
	 Pdul3qcJ5Mg/A/sAx8SdMYxLUIGsH1GV8OWW2A4eoDUui7TqajFobq5/lueq3i7XzBnUG
	 bLTNfUMyAAsCmjnJMEPvEYqBkVKSyXAgk7jhhrnNEN6zZUEnfvCTLgbwmLgR3sH9b/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603398;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=Kxe36g3lHRUNmzmuF/XF1Wa/oNEspqx/9+5eJZm29AY=;
	b=u/6ozS+AJtxknYpjqXdFXccpZvf0ZZvxy6DEJrW1eqtMBOjlCvR62Xc6Y2GQo+heN5Kj
	 wIw+Zo4LMDQozvKGOCiMKGV5lO0VeIoSPEMl1vbTtB48ps0c4tV7jPFVJpG1/VeTZRvtn
	 mz/12TwkGCgFoiJOotZ70nRUvaJEf2MNFn0J1zg18ccM/OfpmgexH4+2v5MNAbI5HUKWa
	 FwpxmG5ZxhdQlFi0jon46M96rPMeGiy7CRVuKf832PSIbDJGPGXa8HNygXHB/UW4nvOeq
	 J3bpA/D1E5dPbyhsJpY/BjC8ymv2b6a9VB4p0c8QA43rCNRb48OfgA+gGKsSaDME32Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hpx6NBZC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EE2606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EE2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hpx6NBZC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6C432C072B9
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:16:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 69C346044E;
	Fri, 18 Dec 2026 14:16:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0C49B103C1ABE;
	Fri, 18 Dec 2026 15:16:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797603392; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Kxe36g3lHRUNmzmuF/XF1Wa/oNEspqx/9+5eJZm29AY=;
	b=Hpx6NBZCgrSRytEL3jxAZJfqydZwaHccrEhUCHNdD/u7b01k+R1qkSY6hnQChkaWyw9CDm
	4LpL6KgUQl6m3tNMQWOdic5s1kkGZnUh99e6z1XEJ/zm2wTz7KkKHBU607bNVwtoMJEro7
	HEjqv3V5rUg0egdmzxJbmltOvIK1j/0xGmn9XUAtiF/VpALr9F2sHT/OWrRq/sWX72oRlC
	ycW/KzooTsBPVA68QSDCe/aQSwU+88CC2QIhoD8SRHvE3aC8YH7Dx4ukoSn1pNQX50cm0c
	oFw04M8eUAd8hyb6UyObzplcGpZe/rGQ/ak9/WwsJ9AllW6QlpxLlYSDL1lVaQ==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 4/5] spi: atcspi200: add optional platform clock
Date: Fri, 18 Dec 2026 15:16:30 +0100
Message-ID: <PscUO2fST3CprZspgaVing@bootlin.com>
In-Reply-To: <sashiko-outbox-273168@kernel.org>
References:
 <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-mt2824-spi-v1-4-f588a5bd1082@bootlin.com>
 <sashiko-outbox-273168@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Wednesday, 16 December 2026 at 15:10:40 CET, sashiko-bot@kernel.org wrot=
e:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] spi: atcspi200: atcspi_enable_clk() inverts clk and pclk
>   enable/disable order
> --
>=20
> commit f88eebd2eb747fafff510dd06facae91c22bf649
> Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
>=20
> spi: atcspi200: add optional platform clock
>=20
> This commit adds an optional "pclk" platform clock to the ATCSPI200 SPI
> controller driver, enabling it during probe and managing it alongside the
> functional clock across suspend and resume.
>=20
> > diff --git a/drivers/spi/spi-atcspi200.c b/drivers/spi/spi-atcspi200.c
> > index 07ae67f2aa3f6..e2a6435b555e8 100644
> > --- a/drivers/spi/spi-atcspi200.c
> > +++ b/drivers/spi/spi-atcspi200.c
>=20
> [ ... ]
>=20
> > @@ -735,6 +737,11 @@ static int atcspi_enable_clk(struct atcspi_dev *sp=
i)
> >  		return dev_err_probe(spi->dev, -EINVAL,
> >  				     "Failed to get SPI clock rate\n");
> > =20
> > +	spi->pclk =3D devm_clk_get_optional_enabled(spi->dev, "pclk");
> > +	if (IS_ERR(spi->pclk))
> > +		return dev_err_probe(spi->dev, PTR_ERR(spi->pclk),
> > +				     "Failed to get SPI platform clock\n");
> > +
> >  	return 0;
> >  }
>=20
> [Severity: Low]
> Should spi->pclk be acquired and enabled before spi->clk here?
>=20
> atcspi_enable_clk() enables spi->clk first and spi->pclk second. Because
> devm releases resources in reverse registration order, probe failure or
> driver unbind will also disable spi->pclk before spi->clk, inverting the
> ordering used in atcspi_resume() and atcspi_suspend().
>=20
Yes, enabling the pclk before the clk is cleaner, I will change that.

Best regards,
=2D-=20
Beno=C3=AEt



