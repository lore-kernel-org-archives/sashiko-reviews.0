Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464418;
	b=IeLuXqZUEVf0wap4MciT66oAJQNMWyPla+jUth+mo/Lduq7r1x0Ns3LePHXMH5SI4hzp
	 w4KPqKPALZD0rz/VUs/VA7NjhT+6W/YnehfeqYotLOVU8UxDyJV8VLfuja+Xr3tDQlO9I
	 CASKerC3h45Q4WTG/7/YwSFS2fhsqCohrL81gH9sXJ6AdFq1DjF03SLslVuw3kTRHoHZD
	 hquzvcHCVvo6UB9PUtIrZ/ofpXBcDj0O1jwEve/AC70fTrfJgknMtCyrjDcvZAqGkHNkz
	 F/+J9OhSvNbUnGv+nx9EcuZDvJTyWWn74pva4gOQlDiQs0HayaRGCjlNqp/myI1z8GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464418;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sx9PYnJ0milV6LmTSS5IV+m8WrkBszQ7VwlOgHiM4+0=;
	b=mqGFMxq1489u6Mcbk8p3dyYOkaTNSN0t89/ziNzTkI38PJKMImE6xRuMTZgOJ4X81Kn4
	 ChcacmiwspiPb3Vbl4MHtoJFwVpD0qKOOKUQDki3CgjyNDeVvJSRQ2lgQVKenYN2klXjt
	 zvaHhgfPWvvsxu6+fUlPAS/WrNmeyGOxHLoON2WCYcNG5H7dhUVrsI4dJjQnS9JCnCMSy
	 JmVbobjAfP3ICM1Bh+YDKxpUR0xZBtGvcfnQATjwB620gO/gNl4Kdcxz1FL07i+Um449o
	 RBkuEE4mXnLOG6GP118sBS/swv10Mk77KYzD4dWfhlxRZLj8akMiQ3hfVJWcPOaNSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=6It0kqHz;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7168D606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 13:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7168D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=6It0kqHz
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xiAka-00000005RC9-1GXM
	for sashiko-reviews@lists.linux.dev;
	Mon, 28 Dec 2026 14:26:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=Sx9PYnJ0milV6LmTSS5IV+m8WrkBszQ7VwlOgHiM4+0=; t=1798464416; x=1799674016; 
	b=6It0kqHzAkP0vJrKNWf47mCDJZ6Pr+KnKspP2RJsoROPbLwegja+VpBnXorw/d3+rkL0ufxnsFh
	KoI6VmO3s3DYSkiHJyZprcUyBJgWKLW2wkbjCGqhu0VKxvE0RhZsdKxJHYDmov3lplkXf53BVOcxO
	0fcmeSxidijL/SInLVZjU4dRn1tmp6qwpeyaW7cV3MiLfAyTXhAVYq5qnw5Hupt/ljblM1Xg0+1Qi
	HPo7I8nl/AhKU/bP8yi2EC1WYGNak5/yitkm+GQXjSbyvNcTtmbdHf+O1Fu6F9P7W1brnXQyU/LGj
	4iAT0PuG2smmGapzOdP4kvkqG9hon7xuP0Mw==;
Date: Mon, 28 Dec 2026 14:25:37 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Luca
 Ceresoli <luca.ceresoli@bootlin.com>, Tomi Valkeinen
 <tomi.valkeinen@ideasonboard.com>
Subject: Re: [PATCH v2 06/11] drm/bridge: tc358762: make LPTXTIMECNT
 configurable
Message-ID: <20261228142537.6b61c285@kemnade.info>
In-Reply-To: <sashiko-outbox-290312@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-6-d33db8c0c0b5@kemnade.info>
	<sashiko-outbox-290312@kernel.org>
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

On Mon, 28 Dec 2026 11:34:35 +0000
sashiko-bot@kernel.org wrote:

> commit 64795a96cc692cf0782815102b36dbf0418a7971
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> drm/bridge: tc358762: make LPTXTIMECNT configurable
> 
> This commit replaces the hardcoded LPX_PERIOD constant with a per-device
> lpx_period field read from the optional "toshiba,lptxtimecnt" device
> property, defaulting to 3.
> 
> > diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
> > index c5ddfce549bfb..929d330a86188 100644
> > --- a/drivers/gpu/drm/bridge/tc358762.c
> > +++ b/drivers/gpu/drm/bridge/tc358762.c  
> 
> [ ... ]
> 
> > @@ -225,7 +225,7 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
> >  	tc358762_write(ctx, PPI_D1S_CLRSIPOCOUNT, 5);
> >  	tc358762_write(ctx, PPI_D0S_ATMR, 0);
> >  	tc358762_write(ctx, PPI_D1S_ATMR, 0);
> > -	tc358762_write(ctx, PPI_LPTXTIMECNT, LPX_PERIOD);
> > +	tc358762_write(ctx, PPI_LPTXTIMECNT, ctx->lpx_period);  
> 
> [ ... ]
> 
> > @@ -340,6 +340,9 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
> >  	if (IS_ERR(ctx->reset_gpio))
> >  		return PTR_ERR(ctx->reset_gpio);
> >  
> > +	ctx->lpx_period = 3;
> > +	device_property_read_u32(dev, "toshiba,lptxtimecnt", &ctx->lpx_period);
> > +
> >  	return 0;
> >  }  
> 
> [Severity: Medium]
> Should PPI_LPTXTIMECNT be computed from the DSI timing instead of adding a
> raw register value property "toshiba,lptxtimecnt" to the DT ABI?
> 
> The commit message states that the real meaning of this value is not known
> from public sources, but sibling Toshiba TC3587xx drivers compute
> LPTXTIMECNT as the MIPI D-PHY T_LPX counter in HS byte-clock cycles minus
> 1 so that (LPTXTIMECNT + 1) * T_hsbyteclk >= 50 ns (see
> tc358768_bridge_atomic_pre_enable() in drivers/gpu/drm/bridge/tc358768.c
> and tc358746_apply_dphy_config() in drivers/media/i2c/tc358746.c).
> 
> On the Epson Moverio BT-200 at 36.8 MHz pixel clock, the hardcoded count
> of 3 falls below the 50 ns T_LPX minimum, which explains why register
> readback fails.  Hardcoding a static register count in DT locks in a
> permanent ABI that breaks whenever the mode, lane count, or HS byte clock
> changes; tc358762_pre_enable() already has mode->clock and the DSI lane
> and format configuration to derive this value dynamically.

That sounds odd, the review talks about HS mode clock, but at least for the
id register read we are in low power clock mode if I understand correctly.
So I doubt this reasoning. Tomi: can you confirm this?

Regards,
Andreas
