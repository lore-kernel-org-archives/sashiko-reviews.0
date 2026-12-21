Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875641;
	b=mSFe5aZK8Bf4tVADql4p8MvTplThn61gkjJw5xX7H4DWfxhwK2/MX8JgOqDOUG31AdhC
	 6baFWxJ9Hv/1VRoMNUOmXzbgIJmpwgLxNlk7unbpb0gmdqhGNSMmLh8P/eDLeWwmjpwPq
	 3yL5Yhi3nQzOPb4kiNkPo+IdUuZ9195PnaCOXRRWZHqaae5lhVZ9OkksLal5AmgJeZvGL
	 3nQ/CFHk84DiUtK4cCegl5Vq5K9c/NqJGkzVuMJHX9wL8A1hS/g7JSjAPKnQ0C66jJ7/a
	 X8nG1kgPHzXO22mHw/fD8H+KOcVbhllkSXuMyxk/uEPsZoUQqJT+wB/fYZrIJyPFBBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875641;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=HT7MHSSSMkRg1WT+oqI3yGkI0j8wQhc0Ip+OcSjYbzg=;
	b=Fn48GpROmYTkEuqB09vivYB1t34vulayiDogS7aLnnV33pvjaz55vEmNbD/W/wIqlCNr
	 bzn/tdUPg8pFiDDzs8HngbF2vtTLI0Wp8psawOK9BEgraTgu0awgCajRY1h9euylY0Eto
	 d1MNb+HrgBn3ufJTlEMqHND/nqpv1ARQgpVoXZdpYFT5giYeyZp5gw0wZA34ln59Qmwlo
	 bCnJwLH4YeNqGz6Yae8vQJ8vPeCtj1BD4pzov23t1L6n0i/FAVn06kLhu+HnmiX6D5DZS
	 OlA6zegj3yeskIVejh/03vo3gokM8C1xD3Z+iNGBcKjqPgYfA05Zf21zOCiUiV7+Zcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="jBrP/7e2";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAB0606A696
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 17:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FAB0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jBrP/7e2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 977321A1B86;
	Mon, 21 Dec 2026 17:53:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6448C60360;
	Mon, 21 Dec 2026 17:53:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 81197103C1A6A;
	Mon, 21 Dec 2026 18:53:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797875634; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HT7MHSSSMkRg1WT+oqI3yGkI0j8wQhc0Ip+OcSjYbzg=;
	b=jBrP/7e2OzybRYhwiuH1C+kcBecGJm75jTWSihYrrBvVcFconKF8dXRIDIpN6WMJnrDRiW
	xsWVFqYb+II3muA69n3hukPHTYIjXTOXEK3ZPpRQdDtwre4JxCj2f8a98mhJvq/rj1lzTJ
	zShD2Y/J8AHuMWrrjFU68mPLaBt53+77Dbdu+ZYg31iFL5COBENxXTb6asxFpmjsjU1ylc
	peI2vR1DMjAy5co+hmpxHUQCPseErkjazaVIfVZ3OedblnVA1HUDAY2zOcx61VUVj9xVFI
	F89tht3HBJK4VmPMnSXi8CMtyEmwX2hI2cyF1XDHIh0WFXNwsQ1+G8LBoWx1TA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 21/21] phy: cadence-torrent: allow forcing a PHY
 re-configuration
Date: Mon, 21 Dec 2026 18:53:51 +0100
Message-ID: <sCwBGuwJRw2lwIhtKVr5hw@bootlin.com>
In-Reply-To: <sashiko-outbox-261937@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261937@kernel.org>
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

On Thursday, December 10, 2026 at 8:38=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: cadence-torrent: force_reconfigure omits APB/CDB and WIZ
>   reset
> --
>=20
> commit 15b9641c81fa8a1dcb9bcfa997ed410743ec4439
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: allow forcing a PHY re-configuration
>=20
> This commit adds a force_reconfigure module parameter to
> phy-cadence-torrent so cdns_torrent_phy_probe() ignores the
> already-configured state and runs the configuration path even when the
> bootloader has already configured the PHY.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index fb5bacdda3afa..984d89b34df57 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -5132,7 +5137,12 @@ static int cdns_torrent_phy_probe(struct platfor=
m_device *pdev)
> >  	if (ret)
> >  		goto cleanup;
> > =20
> > -	tp_data->already_configured =3D tp_is_already_configured(tp_data);
> > +	/* When forced, ignore a configuration left by the bootloader and alw=
ays
> > +	 * re-configure the PHY from scratch.
> > +	 */
> > +	if (!tp_force_reconfigure)
> > +		tp_data->already_configured =3D tp_is_already_configured(tp_data);
> > +
> >  	if (!tp_data->already_configured) {
> >  		bool ref_clk_changed =3D false;
> > =20
>=20
> [Severity: Medium]
> Does forcing already_configured to false actually reset the CDB registers
> back to hardware defaults?
>=20
> When tp_force_reconfigure is set, cdns_torrent_phy_probe() asserts lnk_rst
> and phy_rst before tp_configure_links(), without pulsing apb_rst.  Those
> resets do not clear the CDB register bank (tp_phy_off() asserts both and
> tp_phy_on() deasserts them without reprogramming CDB registers).

Indeed, the APB reset will be pulsed in v4 to clear the CDB register bank.
=20
> tp_configure_links() relies on power-on defaults and skips registers not
> used by the target setup, such as unmatched lane registers in
> tp_find_cfg_write_lanes_reg() and unused PLLs.  If the bootloader program=
med
> a different protocol or PLL mapping, stale values remain in those registe=
rs.

That is correct. If the APB reset is not provided in the device tree and the
bootloader programmed a different protocol, this approach will not work. It
only works when the bootloader has programmed the same registers, or a subs=
et
of them.
=20
> On TI K3 platforms, drivers/phy/ti/phy-j721e-wiz.c:wiz_probe() also checks
> P_ENABLE and P_ENABLE_FORCE independently and skips wiz_init() (including
> the por_en reset and lane mode setup), so force_reconfigure leaves the
> parent WIZ wrapper unreset as well.

This should not be an issue. Again, this option is mainly intended for
debugging purposes, and in that context the WIZ wrapper is expected to rema=
in
in its bootloader-configured state.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



