Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520457;
	b=M7PjKpzM32pCYY/IEhdXSN2QuV8A+9tYEdQr1QonSV1DpCPlu/miaSB7YyxiyvdvLYVc
	 apN7YXePoLHQRj3EGUpYFW81luGlkJ/w00uhadVvDLsmmHxtpmNrgiw/bByRDwfTU+Xy3
	 /S70OXEAfJVTeGhdAUz1Pfjae41DZ2FsJ5OLBLFvGtbZP26Zz72MzUh0zKWPg1o8TKkt6
	 Null9bEYIZV8dTWBFPNyFnqA/ILV1Tf/+BbR/iuC8kJwAx1u+wzhWNpuSky6ag1kD42ZI
	 FpJ33QlSFpG67/5XkFTEs4l+oDLHS5hjm+DorCivneI57n35oajG6UPAuKvUhD+Nwxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520457;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=2a4NqL0tox6XRSX7/EFxUu4qid0zj4TzzPmzp/e4w8Y=;
	b=cdNlSiyiITZbTvTeEx+S91VVj/jxN6WmxHjIXaaZo9j3Wu/nQKqUi2pBpFHILILja52Q
	 Wd/comtFW14ePu1QBpMqBBh5++59fZMlPHT7fmn/1F53xDAa2Bxdk9cCwXhL+VHPIxfIz
	 AQg4kOSJPzuQMTS1mh8/emO2U0Zje3QsnwedyjgQtJfs6nqb1rhFlhT7zAm8lb6n1ITHy
	 ghFmg9WvDUapxewcy6/70wawu+Uwc1phC9XwArTR2E884DhMQ75SlZvFTTDpinxPMmgMR
	 0K1/K4MZ6o20oyWyZ4THSMlBKerwD1Qc4NAiQmA8j69zP0n9yd1GrlgAGcd9xbtdfbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VnZXjRK5;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3C8606A32E
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 15:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3C8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VnZXjRK5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8B9E61A1AF7;
	Thu, 17 Dec 2026 15:14:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5E670604ED;
	Thu, 17 Dec 2026 15:14:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 945B1103C1F34;
	Thu, 17 Dec 2026 16:14:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520449; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2a4NqL0tox6XRSX7/EFxUu4qid0zj4TzzPmzp/e4w8Y=;
	b=VnZXjRK5xT/s76enV67ukx+G9MX3XuP3dfT/WX7MTDJBgjAKys41tMHEf58/E388uGbSg4
	qCFr9HrnQ3TWSAgLAbRIt+3BFV5QjYrwHJGEwO5MlRShYr/VWs6TmxYODcn8fvuXr5Ss/+
	oja7vecxfOQA9hYWb7vcd2R+dk5x5ExxK3C7ab+oWcBUm+CcQ0lpEhdzRkZIRMlsuCn/iR
	wXee7JMNph0kuL6ZQnYDuAaUmrmosdZegXsCq+FrqbInBTAtbx2DqEN45BdlFZk1z9IOID
	TEc+AZFWu4ijBfaGjSNOBdBtikUerACZyikkg6R+XE1YOBtwE2ntxH+tq139Og==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 16/21] phy: cadence-torrent: allow config on an
 already-configured DP link
Date: Thu, 17 Dec 2026 16:14:06 +0100
Message-ID: <kArCUN7XTVqGfo0caBNO4w@bootlin.com>
In-Reply-To: <sashiko-outbox-261830@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-16-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261830@kernel.org>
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

On Thursday, December 10, 2026 at 7:21=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] phy: cadence-torrent: unpowered DPTX PHY_RESET read during
>   probe
> - [Medium] phy: cadence-torrent: tp_dp_find_used_lanes() can store
>   invalid num_lanes
> --
>=20
> commit bb1430d76586f3c3bcfa50cb993fa295bcbd3d24
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: allow config on an already-configured DP link
>=20
> This commit allows DisplayPort phy_configure() calls when the PHY was
> already configured by the bootloader, and recovers the active DP lane
> count from PHY_RESET during probe.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 40ebddcce821a..f9ca0d1f6699d 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> > @@ -1338,6 +1338,27 @@ static int tp_dp_verify_config(const struct tp_l=
ink *link,
> >  	return 0;
> >  }
> > =20
> > +static void tp_dp_find_used_lanes(const struct tp_data *tp_data, struc=
t tp_link *link)
> > +{
> > +	u32 mlane =3D link->mlane;
> > +	u32 used_lanes_mask;
> > +	u32 all_lane_mask;
> > +	u32 value;
> > +
> > +	all_lane_mask =3D ((1U << link->max_lanes) - 1) << mlane;
> > +	value =3D tp_reg_dptx_read(tp_data, PHY_RESET);
> > +
> > +	/* only keep the lanes not in reset */
> > +	used_lanes_mask =3D value & all_lane_mask;
> > +
> > +	/* only keep the lanes with Tx differential output not into electrica=
l idle */
> > +	used_lanes_mask &=3D (~(value >> PMA_TX_ELEC_IDLE_SHIFT)) & all_lane_=
mask;
> > +
> > +	/* update the number of used lanes */
> > +	used_lanes_mask >>=3D mlane;
> > +	link->num_lanes =3D __ffs(~used_lanes_mask);
> > +}
>=20
> [Severity: Medium]
> Can tp_dp_find_used_lanes() store an invalid lane count in link->num_lane=
s?
>=20
> tp_is_already_configured() checks the controller-wide PHY_PMA_CMN_CTRL1[0]
> bit, so a multilink SERDES where the bootloader only brought up a non-DP
> link leaves all DP lanes in reset or electrical idle.  __ffs(~0U) then
> overwrites link->num_lanes with 0 (or 3 for partial masks).
>=20
> If the system suspends and resumes before phy_configure() sets lanes,
> tp_dp_phy_init() calls tp_dp_set_lanes(tp_data, link, 0), leaving all DP
> lanes in electrical idle, and tp_dp_run() enables 0 lanes while returning=
 0.

If the bootloader has not configured the DisplayPort link in a multilink
SERDES case, the detected num_lanes will indeed be 0, and the DisplayPort
will remain non-operational after suspend/resume until someone sets the
lane count via phy_configure().
This is expected: if neither the bootloader nor any consumer configured
the link, it cannot work, which is normal.

> In that same multilink case, tp_phy_init() also skips tp_dp_phy_init() wh=
en
> already_configured is true, so PHY_AUX_CTRL and PHY_RESET bit 8 (0x0100) =
are
> never programmed before tp_phy_configure() runs.

There is currently no use case for that. Still, it could become an issue in
the multilink SERDES case where the bootloader configured the other link but
not the DisplayPort one. This series is not going to add support for this
use case to keep it as simple as possible.

> > @@ -2803,6 +2831,9 @@ static int cdns_torrent_phy_probe(struct platform=
_device *pdev)
> >  		ret =3D tp_configure_links(tp_data);
> >  		if (ret)
> >  			goto cleanup;
> > +	} else {
> > +		dev_dbg(dev, "already configured\n");
> > +		tp_init_already_configured_links_opts(tp_data);
> >  	}
>=20
> [Severity: High]
> Is it safe to read PHY_RESET from tp_data->base during
> cdns_torrent_phy_probe()?
>=20
> On TI K3 J721E (arch/arm64/boot/dts/ti/k3-j721e-main.dtsi), dptx_phy at
> 0x0a030a00 sits inside the mhdp/DSS_EDP0 block under exclusive power doma=
in
> k3_pds 151 and clock k3_clks 151 36, separate from serdes_wiz4 (k3_pds 29=
7).
>=20
> cdns_mhdp_probe() calls devm_of_phy_get_by_index() before
> pm_runtime_enable() and pm_runtime_resume_and_get(), so Torrent PHY probe
> must finish while MHDP is still powered off.
>=20
> When tp_is_already_configured() is true because the bootloader initialize=
d a
> sibling non-DP link without powering on MHDP,
> tp_init_already_configured_links_opts() -> tp_dp_find_used_lanes() reads
> PHY_RESET unpowered and unclocked, risking an external abort or bus hang.
>=20
> Deferring the PHY_RESET read to a phy_ops callback, after cdns-mhdp8546 h=
as
> powered on MHDP, would avoid touching the register window during probe.

Indeed this might be an issue. In v4 tp_dp_find_used_lanes() will be called
from tp_phy_init().


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



