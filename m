Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462508;
	b=iiCDJ5R0GnbHtb3Wod97H6YD8A+6mEXWOaA0RIlYb3i6WvwC/iZdJvE9S3yB9XvBqHy7
	 PHKx83qSMqcnJs0eLdFEAFjtjMuVvr2kVmqzbOUkZwmPL4HK+oczKU7jb64w6KYCr7HlX
	 rGRhKlj0WBpFgPgaFeopyRWCMGC0nJ0i3S+N0MoafJ/0/5n75jJ8h+gUfkeLjEq/ELMIs
	 9jmj3B11UbYVAQ+ECpQpV5+nnA1lnPB4lTc3o8plh9MumCOQ5qfuS3oI5GOxhsgWNgGBO
	 7C930I8OsTO9oc9HjOWp/jqzT8vZ63oBycWdFMrme7dty0dJofu4L4dKsa8zPhQsmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462508;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ph0hD1rwzNfzVy/6zZvLoha58LMNOMqTvPQ6n53fB24=;
	b=TvavS9FiT5CEv8OgzwHXb6qSSgu0kB1jgJPg2rpH0IJE8Fodf5uvkzTWFGghBeilo+In
	 4X96NitAt7ff7LOo3SkQNUfzCVrEAa6DBBA9aUAu/ZD7h3IeE8KWJpK5IsCycoJo3fXqU
	 dLQF1/lkKG2IcVO4CPmIgdHJQ943mAmt5Db1gvdVFDyg1OnaJsMtBFmQTyY0afrA1eh1e
	 YmK3FqvxJxs7XQvMO8fyNMXhjVW6tKh4SM3RCOI1JQzb2/rgh0ysU4+OXi/K17KEwx2kO
	 v6oY2s2pPQNkSJmzRUHZ9hkSzzM6AHJaWwSna6o3y2nfHkcyUYHR9x0yMh0LwKjeG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="Td9I/lYJ";
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3DE606A682
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 12:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3DE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Td9I/lYJ
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xiAFf-00000005R8k-0GvG
	for sashiko-reviews@lists.linux.dev;
	Mon, 28 Dec 2026 13:54:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=Ph0hD1rwzNfzVy/6zZvLoha58LMNOMqTvPQ6n53fB24=; t=1798462499; x=1799672099; 
	b=Td9I/lYJGiHlxyzPPJftB1Cuq2ZrywJh/EFnHxbcdMKBSK+6pdHJ3iXwABn0dME6XkadhFTbpKr
	A2h/dsTkpUv1g9ai7y4NNKWy4lDtpVrfspbPN16zJ6QaIH/z3IcJHDDz41udyypp7fzQfzUaCtmaS
	uuf88TmfX3F11nMkym3gPlGtwAAS5f0xb/zXQR9Nk9HRme8EhRhSii4k01vpDGu4FRQMVyytqN+Km
	DLNLd5PfL/b2D9g7/hqPhJRMFbx0ONqnhtB+lnkTlz31xYf5Fu2zDV6F7Kj9AIWX4aNsX8qw7Vz0j
	TtntC1mMvF5tsp4Ve6vCcDAsiim1SyRk36uQ==;
Date: Mon, 28 Dec 2026 13:54:37 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 11/11] ARM: dts: ti/omap: omap4-embt2ws: Add displays
Message-ID: <20261228135437.4c17b08f@kemnade.info>
In-Reply-To: <sashiko-outbox-290331@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-11-d33db8c0c0b5@kemnade.info>
	<sashiko-outbox-290331@kernel.org>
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

On Mon, 28 Dec 2026 11:45:32 +0000
sashiko-bot@kernel.org wrote:

[...]
> [Severity: High]
> Is GPIO_ACTIVE_LOW inverted for reset-gpios on both &dsi1/bridge@0 and
> &dsi2/bridge@0?
> 
> gpio1 pin 15 was previously hogged output-high to keep the bridges out of
> reset.  In drivers/gpu/drm/bridge/tc358762.c, tc358762_parse_dt() requests
> reset-gpios with GPIOD_OUT_LOW, tc358762_pre_enable() drives logical 1
> while the bridge is active, and tc358762_post_disable() drives logical 0.
> 
> With GPIO_ACTIVE_LOW, tc358762_pre_enable() drives gpio1 pin 15 physically
> low, holding both TC358762 bridges in hardware reset whenever either
> display is enabled.  The other in-tree toshiba,tc358762 user specifies
> GPIO_ACTIVE_HIGH.
> 
There is a fix in drm-misc-fixes but not in drm-misc-next. So this issue will
go away by itself in the next version.

> > +		clocks = <&tc358762_refclk>;
> > +		dsi-lanes = <2>;  
> 
> [Severity: Medium]
> Can the 2-lane PLL error path in tc358762_pre_enable() leak ctx->regulator
> and leave ctx->reset_gpio asserted?
> 
> Setting dsi-lanes = <2> exercises the 2-lane path added in commit
> "drm/bridge: tc358762: Basic support for 2 lanes".  tc358762_pre_enable()
> enables ctx->regulator and drives ctx->reset_gpio high before the
> dsi->lanes == 2 block, whose early error returns skip setting
> ctx->pre_enabled = true.
> 
> When the pipeline is later disabled, tc358762_post_disable() returns early
> on !ctx->pre_enabled without disabling the regulator or deasserting the
> shared reset GPIO.
> 
I had the impression that these problems already exist. But maybe I
misread tc358762_post_disable()

[...]
> > +
> > +			display@0 {
> > +				compatible = "epson,panel-bt200";
> > +				reg = <0>;  
> 
> [Severity: High]
> Does placing display@0 under bridge@0/spi while bridge@0 port@1 depends on
> it break modular panel autoloading?
>
> tc358762_probe() registers the SPI controller with
> devm_spi_register_controller() (creating child display@0) and immediately
> calls tc358762_parse_dt() -> devm_drm_of_get_bridge().  If
> panel-epson-bt200.ko is not yet loaded, devm_drm_of_get_bridge() returns
> -EPROBE_DEFER.
> 
> That triggers devres cleanup -> spi_unregister_controller(), which
> immediately unregisters and deletes display@0 before udev can read its
> modalias to autoload panel-epson-bt200.ko, leaving both displays unprobed.
> 
hmm, shouldn't udev get an event about the new device, autoload the module.
Ok, then, something must trigger the deferred probe again. Maybe do
the two displays help each other here? That seems to be itchy.
Never seen this issue in practice.

Regards,
Andreas
