Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921365;
	b=dZSCI0DwRU82J6G6109qy0HfZMd35DgMuZT7GnWV6hm0kqBx0uFI2GZKxd0gnShORLjs
	 KzP4/ckW2qExB9EdUaAz3U2OXiKr3nxjqc1SsONdLIEn/ZwJOJxPwNOD+xDhfo7FkuH1p
	 uQMzDd0ULLFND8/FJw9V1Usuv+7hxlmCSB1z2KViqDLqwgUeeEYWbsSSeWP/1FIHjwrYO
	 0OYNdQeV2h717m6sc/B0Mjn5BLG0uqusysWccDaWhQzqmuUyNKAX9Eu6VrTqz4aIjhJHq
	 CYzFa8KjiqDZL2RGKmSHO7+EHV1DmCHYWHUF4gAh66Dy9nezkw0Z6YqNstoMnBMLH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921365;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=l0ij4RIXpVvqF14Ia9LAPwe/CzeqXZK/G21oT0ZibyU=;
	b=rPnWrUli1zVDtgvAHCixgy5EqQQ3X3zpZ0Y9mTbHchLtrn4qqlEnYf1H9w4iUiIUKvKo
	 npPG9AfYcjyefZ51JhUiJTSL18wr60vl3OurjyYtXO07GDUVCVrlhNThciAdD0Ptf7zeP
	 CIiEKiENnw8DVb5HuyySihWMaFC8eZ7Hz6zh7MY/JP8z0GeHbjA6a7xMZfiQNBmAdHaVh
	 yfY9jezdHZWtlwVIxvvsG8zg2ZhhryIWyBVE2/YpLqPvp9KEpmSPZXzbHzOtC86P62PhT
	 fifv24XgiLPADo2Xi54nEdRRwDWq5MpoM7kIUHeyw17fsceinXLS3VFxMqU4yleBF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YkwpFwo8;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B9B606A325
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 16:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B9B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YkwpFwo8
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2B8A0C026F0
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 16:49:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7E72A60861;
	Thu, 10 Dec 2026 16:49:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B795611ED12B8;
	Thu, 10 Dec 2026 17:49:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921358; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=l0ij4RIXpVvqF14Ia9LAPwe/CzeqXZK/G21oT0ZibyU=;
	b=YkwpFwo82Od33a/TtavYqH53oHHxad0kgIO5OsbQuw+jHxWze+XvRXuRSdkEd2sMxcozq6
	CkQaRuvHQ6WgciSRfXGgcMAf9P4BTe5wvEgNBx1XD1Vc4qV/K6K5qShZqC606b+fUFOG6J
	fFGupW6AOxcpzB5S792c44rzHhNVsS88JeDLvmmwAn5z5XF8qJg2K+L1Qk/Mkz9EerFup8
	nK1BwtvIsjLbjmN1FKm0j8WEgAb5k7aV6LK+/N+Gr6WyxAdO+vCvjLpbLwyV63XZAyR66I
	CLV6nbAZPSU3Qc3/RRjgCvkvGxLEVzvQarCri1Kz7M1N6mpdnxeTDI6ftV/wuA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 09/21] phy: cadence-torrent: use link lane count and mlane for
 DP config
Date: Thu, 10 Dec 2026 17:49:14 +0100
Message-ID: <dkdgHliiQ6uHCFdD_hp-4w@bootlin.com>
In-Reply-To: <sashiko-outbox-261626@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-9-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261626@kernel.org>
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

On Thursday, December 10, 2026 at 5:40=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: cadence-torrent: unlocked num_lanes read in
>   cdns_torrent_phy_probe()
> --
>=20
> commit 65157df11dfad0b222469fa6a4bd77da08644b89
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: use link lane count and mlane for DP config
>=20
> This commit splits the Torrent link lane count into max_lanes and a
> runtime-updated num_lanes, validates DP lane configuration against
> max_lanes, and shifts outgoing per-lane DP register accesses by
> link->mlane.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 383d834e70ea0..50f5b8442f5f3 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -1315,58 +1318,53 @@ static void cdns_torrent_dp_set_a0_pll(struct t=
p_data *tp_data,
> >  }
> > =20
> >  /* Configure lane count as required. */
> > -static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *li=
nk,
> > -			   struct phy_configure_opts_dp *dp)
> > +static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *li=
nk, u32 num_lanes)
>=20
> [ ... ]
>=20
> > +	/* update the number of used lanes */
> > +	link->num_lanes =3D num_lanes;
>=20
> [Severity: Low]
> Can updating link->num_lanes here race with the dev_dbg() loop at the end
> of cdns_torrent_phy_probe()?
>=20
> Because cdns_torrent_phy_probe() prints tp_data->links[i].num_lanes after
> devm_of_phy_provider_register() has already published the PHY provider,
> the unlocked read can overlap with a consumer calling phy_configure():
>=20
> drivers/phy/cadence/phy-cadence-torrent.c:cdns_torrent_phy_probe() {
> 	...
> 	phy_provider =3D devm_of_phy_provider_register(dev, of_phy_simple_xlate);
> 	...
> 	for (i =3D 0; i < tp_data->nb_links; i++)
> 		dev_dbg(dev, "%s (%d lanes)",
> 			cdns_torrent_get_phy_type(tp_data->links[i].phy_type),
> 			tp_data->links[i].num_lanes);
> }
>=20
> CPU0                                 CPU1
> cdns_torrent_phy_probe()
>   devm_of_phy_provider_register()
>                                      cdns_mhdp_probe()
>                                        ...
>                                          cdns_mhdp_link_training_init()
>                                            phy_configure()
>                                              mutex_lock(&phy->mutex)
>                                              tp_dp_set_lanes()
>                                                link->num_lanes =3D num_la=
nes
>   dev_dbg(..., links[i].num_lanes)
>     <-- data race
>=20
> With fw_devlink=3Doff or fw_devlink=3Dpermissive, a DP consumer such as
> cdns-mhdp8546 can probe and trigger link training before probe returns.
> This causes a KCSAN data race when dynamic debug is enabled and can log
> the reconfigured lane count instead of the probe-time count.
>=20
> Printing tp_data->links[i].max_lanes or moving the dev_dbg() loop before
> devm_of_phy_provider_register() would avoid the race.

This is very theoretical, and it is only a debug message. However, since
the fix is very simple and does not impact anything, I will call
devm_of_phy_provider_register after the dev_dbg() loop.


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



