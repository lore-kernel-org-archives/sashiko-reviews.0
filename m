Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628073;
	b=OPN4U3d1dqVFMrpgLzHj96g+B3Tqr4gNeN6XsCc/A1UzlBE314+F2+liUZAr2o0NuZhc
	 GRTeY2KDgWOFdBmxoS57bKaupO1kIHXcFV+X/euDUZiOd4OOm/RjqrsBEoCKMa55lGb2Z
	 FuH+AmJtmQ3TRYMnuJq32ZMAio73vd9pIln71NnVhirCYg9jIG5HJB2aOG6S1NpVaoLch
	 Pb6mYKt1rkekh8Lp4p7PeE6IzwS4neoHImUFN2CIb1wT19cqgI3K4poUvYxADRWGYwpAl
	 zbsa+tfOuSjnyfiZJaDtdjeB99ilqpxFGdcc1+Fm8UR0ko2/GQkvT9MDwT5sBPSTX0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628073;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RcHai+PAZc7OojGFX/oEs8fSmq8IkHPZdQPpd3WYou0=;
	b=zhzvFnwGtY+z+01mdSQqs8tzlBhGR4xfoovQai7nA/S4IBAA2dEumKTDXtNst+s84bbZ
	 juWzCD3dZIbTm6kcQmRlHuH7XZwzTjKQKl+QIvh6fvfuK54JQR9acT18LBG0GNKSoPwKc
	 B/K8c7wUystVwf/r3CbJlI/PMLRMECK3H7CxMt9ZPAP7wMKKdGXauVPUM4+Nhl5Z0vNQG
	 iPhbAiJTkmTl0pyGQHF19vkXqp9bdm7dROdNonHf0Er3wHDBRGMn35s3dFD8psFvZjyoN
	 +qV8gGmkkx0fUjjlY46CLByzFN5ApauUeRGcpWvdAIqVSNmb5t7oFcSWZJ7z/kuLMiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=+VAzRgdM;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F005D606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 10:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F005D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=+VAzRgdM
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xirK5-00000005Vxi-1Ilr
	for sashiko-reviews@lists.linux.dev;
	Wed, 30 Dec 2026 11:54:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=RcHai+PAZc7OojGFX/oEs8fSmq8IkHPZdQPpd3WYou0=; t=1798628065; x=1799837665; 
	b=+VAzRgdMtDMnUgDf2EqebhNbbFmhIgD2pE0lbiemwQy2NwywD7FrFpvHVQSMIhv94Y8BFTWpsdN
	GoRltaTDkmaxmntxC0QM7aIsm+QPqRc1rti+n1EdAUtEY/sUPZxWbcOvA4ItV3et1/ZiKQeHDAcfW
	JFSVBugNaAnydbKgCQ2jaI3nFkgMivK9eo10cLbuT9S9IHYUJ1OaY+xrbMCOncYBmdQ51ioERVLux
	Fj+UU704+FISnaBWUKj1qDsqbnSh/lM6fyYzI/TyEy4kUNC+sZ4uHo+R43XOvGi2Ea/SMjPZLzoWw
	sB66n9xJiIr+yJGA43uDosp8AdEc4/dCydIQ==;
Date: Wed, 30 Dec 2026 11:53:36 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org, Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss
 <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>,
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 hns@goldelico.com
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 05/11] drm/bridge: tc358762: add SPI master support
 to control panels
Message-ID: <20261230115336.3c673cca@kemnade.info>
In-Reply-To: <sashiko-outbox-290315@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-5-d33db8c0c0b5@kemnade.info>
	<sashiko-outbox-290315@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 11:37:03 +0000
sashiko-bot@kernel.org wrote:

> > +	put_unaligned_le16(WCMDQUE, data);
> > +	memcpy(data + 2, t->tx_buf, t->len);
> > +
> > +	return mipi_dsi_generic_write(dsi, data, t->len + 2);
> > +}  
> 
> [Severity: High]
> Can this return value cause every SPI transfer to time out?
> 
> mipi_dsi_generic_write() returns the positive number of bytes transmitted on
> success (for example, dw_mipi_dsi_host_transfer() returns packet.size).
> spi_transfer_one_message() treats any positive return from transfer_one() as
> an in-flight asynchronous transfer and waits in spi_transfer_wait() for
> spi_finalize_current_transfer(), which tc358762_spi_transfer_one() never
> calls.

That is not true, Some drivers return 0 on success (e.g. omapdrm), some return
the number of bytess. So it works for me...
Yes, according to the API comment, it should return number of bytes.
What is unclear is the expectation of the consumer side, especially consumers
moved from drivers/gpu/drm/omapdrm/displays. backlight_ops.update_status
in panel-dsi-cm gets some return value from some dsi write passed, so
probably it expects zero on success. So just fixing omapdrm will probably give
some fallout.

For this patch series, I will change return handling to error is ret < 0.


> [Severity: Medium]
> Should ctx->pre_enabled be set to true when regulator_enable() or
> tc358762_clear_error() fails?
> 
> tc358762_spi_transfer_one() relies solely on ctx->pre_enabled to decide
> whether the bridge is ready for WCMDQUE writes.  If regulator_enable() or
> any register write fails during tc358762_pre_enable(), setting
> ctx->pre_enabled unconditionally allows SPI transfers to be sent to an
> unpowered bridge or an unconfigured SPI master.  Tracking SPI readiness
> separately from regulator balance avoids this.
> 
Well, I do not think that any write should be attempted on an unpowered
chip, so bailing out there early should be the way to do.

Regards,
Andreas
