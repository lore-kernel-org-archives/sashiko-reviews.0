Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439592;
	b=DE7kmotnVNe+yHcYI0anUblXi97k1E8NF93pa8BX2oxG3mZEfIhLUTXpOJJNGDsdkbO6
	 ZRr6XVlZELMWzhGKpJAUuQVvY5nJ3ikYCsGawUDwB0DJFiqok7JbXWcQJK/A38b2rt9Ur
	 r25MXJThqQPwmTYpuMpqi4Ksk21bVojfsRWy5U10CVRaDGa5QAvAVBwqyDXivikofBnrQ
	 G6F4AkbnX5oOM70EstENlC40pCI032N6QEvGcFqUINy0UhQnNV6iR9TQAw85PVGLNnU1Y
	 2diJThexlg62D5imDMgVdATwumCaGSz5DgeYEAxhhb+vkz10qvOQctCrzHJ5faECs8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439592;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=Bx0flRJjXCjMwEjQnjL+5FlH075RFVxG41vgTugbpKQ=;
	b=aLCcl5QlUR5IrhO/KXeZYUkv4TYrARVOELxbDveyOUmymo3V+JBEYilxYg9X80lQFZhN
	 5rO0BtJpMNIOcVSWPZkcpSWCy1Rj2w2adaadvFHy2HucQXJjcYXI30HeryTvHQWFyfTqJ
	 CWk+iL8AWIntpJ/2XjvbcXHNGjsdZUZr7tAlgvqUxeA+P1QbF+vJ7tbuHyIhc9a6KGAPW
	 +NnOIXToCt0mW9IlJwrIZfAAxMc7Pgw4sq8yTL8bQPDEeCiQI17OQzfNsT/r6+uK7eWVV
	 2sMDNN3+GFK7ZiFMlB0VDZ0PKeKNdY0ohXEEA/VFijmwUcVV+hKxplGSajDFI0VaWyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0+Pwxw9I;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8A3606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 16:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D8A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0+Pwxw9I
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 73B5D1A1AE3;
	Wed, 16 Dec 2026 16:46:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3AF0E60887;
	Wed, 16 Dec 2026 16:46:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CBB7E103C1F71;
	Wed, 16 Dec 2026 17:46:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797439579; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Bx0flRJjXCjMwEjQnjL+5FlH075RFVxG41vgTugbpKQ=;
	b=0+Pwxw9I2gRfyuZghEl8Re9EcaN3K5hbgFdU73ZFdXKJCkUrEO3NkGr80rldb+L4dPni8R
	zlQYkBno0w6QIT437Mq3hHSzUS6a/DC1sJspLgQFYlPzBproZYXSJRhB9SIOkTky+KbC1V
	W+xsthehBKxvoZqS7Im/RDDX64hZXUcN3ZVcmxiRogMheIYTpsLodadi4mp7Xi9wiGOd3J
	5BZ2asA/ix/Kx2wxSxTxMct+jv4WwTgdyOQR0w2tpw9/bMcJXbfB+2DinWQU9GQ0NJVXH5
	9+lksERHDg6/nwjjN0wKtrcgLit//dpfi/osqDDehe94NPb0KM0CozpN5+juXw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 10/21] phy: cadence-torrent: use devm_of_clk_add_hw_provider()
Date: Wed, 16 Dec 2026 17:46:17 +0100
Message-ID: <g4xnC3EGS_qeyCBoNpnRnA@bootlin.com>
In-Reply-To: <sashiko-outbox-261686@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-10-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261686@kernel.org>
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

On Thursday, December 10, 2026 at 5:56=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: cadence-torrent: devm_of_clk_add_hw_provider() shadows
>   parent clk node
> --
>=20
> commit c8429e3c8510f91d98d5648d78b7f838bd789fe9
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: use devm_of_clk_add_hw_provider()
>=20
> This commit replaces of_clk_add_hw_provider() with
> devm_of_clk_add_hw_provider() in tp_clk_register() and removes the manual
> cdns_torrent_clk_cleanup() helper.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 50f5b8442f5f3..a9cc6fef87c7d 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -2422,9 +2414,9 @@ static int tp_clk_register(struct tp_data *tp_dat=
a)
> >  		return ret;
> >  	}
> > =20
> > -	ret =3D of_clk_add_hw_provider(node, of_clk_hw_onecell_get, data);
> > +	ret =3D devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
> >  	if (ret) {
> > -		dev_err(dev, "Failed to add clock provider: %s\n", node->name);
> > +		dev_err(dev, "Failed to add clock provider\n");
> >  		return ret;
> >  	}
>=20
> [Severity: High]
> Can devm_of_clk_add_hw_provider() register on the parent device's DT node
> and shadow its clock provider?

Yes this is an issue.

> Unlike of_clk_add_hw_provider(dev->of_node, ...),
> devm_of_clk_add_hw_provider() calls get_clk_provider_node(dev), which fal=
ls
> back to dev->parent->of_node whenever dev->of_node omits #clock-cells and
> the parent defines it.
>=20
> On TI J721E (arch/arm64/boot/dts/ti/k3-j721e-main.dtsi), serdes4 omits the
> optional #clock-cells property under parent serdes_wiz4, which sets
> #clock-cells =3D <1> and registers its own clock provider in wiz_probe().
> Torrent's provider is then prepended to of_clk_providers for serdes_wiz4.
>=20
> When tp_of_get_clk() runs next, refclk (<&serdes_wiz4 TI_WIZ_PLL0_REFCLK>)
> resolves to Torrent's own 0 Hz CDNS_TORRENT_REFCLK_DRIVER instead of the
> WIZ clock, causing cdns_torrent_clk() to fail probe with -EINVAL.
>=20
> On teardown, devm_of_clk_release_provider() also calls
> of_clk_del_provider() on serdes_wiz4, clearing fwnode_dev_initialized on
> the still-active parent node.
>=20
> Guarding devm_of_clk_add_hw_provider() with
> of_property_present(dev->of_node, "#clock-cells"), or pairing
> of_clk_add_hw_provider() with devm_add_action_or_reset(), would preserve
> the original behavior.

In v4, I am going to guard the call to devm_of_clk_add_hw_provider() with
a call to of_property_present(dev->of_node, "#clock-cells")


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



