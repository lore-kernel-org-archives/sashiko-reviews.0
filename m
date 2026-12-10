Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796929327;
	b=wySskUTkOYL6oCBqLUiHmyq2G0U2foGF1W3Vb383ez5YHcA8qO5Z4lvGck0EtuBl4LOc
	 M8J18LNSrwsa3udmeMleASpuyby0efx5m2XFjSvnpDVe5T2+Xr0FIJII8s1wAkUfzwM9C
	 3xc86PpEY+xhDhwsT/BxI0mDEg4CqslQDB2MA0GWWCRXalvxzwyHMXr9nhIjpKvkyuLPX
	 fM1rfC213rTNkLyFvMQqngHHEJg4M+8D5qL7EDtrNx2KFGp6lbY/rx8mwhH6D13cRbtST
	 r/yBDqWdjyHY4UahSf0+0OkpMCDto+5cl0Mm/VNAI9nYdM87RnUL8dbD+atnciPVueQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929327;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=+vMs5lDDVqz6GTNHC09rBS78Vlws0zYe7VsrjQD7e58=;
	b=WzQD+rJPwPm0g8mvlI5LPMpsDQlrLjGPxrp4YYt2EtKza4lug8tXFl0Tvk6sFdF4tJCU
	 nYiaGFr69rfPAXBlSMFia0c2/Ey+KDXc5KK9427uhnS5T79+dh/ISg/OsCgBxtjtwioFz
	 MHHChFH7/K1OgDt4LA6VnyfFt0eohndA0RexmKQTH1iOBNivBsjBewgkphYAejiJga61u
	 k4suz+uvM2H55YvB9hnvs47h3QHQvmxcDTnjEhHhJ4Lu4d02GNJtxvHl5N3b+vgqwRIxg
	 Er2fmYb9E6kvnhnrZWgmG2sT4MXbNeDtx2arSxafMFvqavEAn5qsX23xdszA14h4z5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b="Bv/V01G0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DCD606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Bv/V01G0
ARC-Seal: i=1; a=rsa-sha256; t=1796929323; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=EOoFuweE+r7RY3M3loz/QoFJ1S8+hP4EgABV61TMiAE9hyw2T24iFjhP6yoWeX9ZJJTlNa+MzuD2D3V4gfQ6jURMjVCLE7os68bu8Js1NvQAy7xszv7vXODiKU2Rx05o4aYh9OpsazZhJDe6uu+wwZWP+th588Jxp6lmp8xX12k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796929323; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+vMs5lDDVqz6GTNHC09rBS78Vlws0zYe7VsrjQD7e58=; 
	b=BBMhymQ5xWlrWP/rGG+ttmhSH0KE9NpTBOckLhhZglHGstQGSG8X+dzYdmqT3UnsMga/MWNMZLISO9I4iwaV/TSjGqi44gv7q533sN94YG+qsFSm0Z/gJkQEDrejy7O+YW2L4DbOZDw319uwMNUS1TxDqcKB+NPo9JuznsUMaRQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Bv/V01G0vBxrBGc+GSY5JqMLqlW2xrlX2GktCjUTfs3c7lk0iBxSOf7kzr8Buerl+D3mNZFGLaxEcAPWCW7ET/BWcqYSQUcKAKHLhgIlzaVvVu+v3qXQP777jYzdayVHbkOfCEtn+O886wLm804X5CF2rni1IrRGVU1COpjZEKgFwB6tHs8MLA9mqPBel+kZQ+fK2wLyniaT6tyIU5CJ+lkXyDtVtI3mX7PF7Eyh5wYG0bkA2USQgcJRzRuF7ZrDPKrXSb1pKIW2IwXxvqGTdvXx54299Qy1D5KI/EAvO7srIeRllXD/eFBBB39jQ3Ze9WbMV5hUKllsqukio+GoPA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=+vMs5lDDVqz6GTNHC09rBS78Vlws0zYe7VsrjQD7e58=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796929321536401.25268334060195;
	Thu, 10 Dec 2026 11:02:01 -0800 (PST)
Message-ID: <a0eedb70dd6a93755cc978d3b03cc1cf66522790.camel@rong.moe>
Subject: Re: [PATCH v8 05/15] HID: haptic, multitouch: Check haptic
 prerequisite properly
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-261872@kernel.org>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
	 <20261211-hid-haptic-kmod-v8-5-5cdd4ade6c42@rong.moe>
	 <sashiko-outbox-261872@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 02:56:18 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi All,

On Thu, 2026-12-10 at 18:45 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] HID: haptic: hid_haptic_destroy() leaves devm pointer in
>   ff->private
> --
>=20
> commit dd70901dc57a78d9a3e90ab28808dd7630238218
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic, multitouch: Check haptic prerequisite properly
>=20
> This commit validates HID_DG_TIPPRESSURE annotations across usages, cache=
s
> the matching HID_DG_TOUCHPAD input device, and drops the MT_CLS_WIN_8* ch=
eck
> when initializing haptic support in mt_input_configured().
>=20
> > diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.=
c
> > index f63d6f6550bd8..eaa0b36a9dcee 100644
> > --- a/drivers/hid/hid-multitouch.c
> > +++ b/drivers/hid/hid-multitouch.c
>=20
> [ ... ]
>=20
> > @@ -1954,14 +1954,8 @@ static int mt_input_configured(struct hid_device=
 *hdev, struct hid_input *hi)
> >  =09struct hid_report *report;
> >  =09int ret;
> > =20
> > -=09if (td->is_haptic_touchpad && (td->mtclass.name =3D=3D MT_CLS_WIN_8=
 ||
> > -=09    td->mtclass.name =3D=3D MT_CLS_WIN_8_FORCE_MULTI_INPUT ||
> > -=09    td->mtclass.name =3D=3D MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE)) {
> > -=09=09if (hid_haptic_input_configured(hdev, td->haptic, hi) =3D=3D 0)
> > -=09=09=09td->is_haptic_touchpad =3D false;
> > -=09} else {
> > -=09=09td->is_haptic_touchpad =3D false;
> > -=09}
> > +=09if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->hap=
tic, hi->input))
> > +=09=09td->is_haptic_touchpad =3D !hid_haptic_input_configured(hdev, td=
->haptic, hi);
>=20
> [Severity: High]
> Can removing the MT_CLS_WIN_8* check here expose additional multitouch
> devices to an invalid free and double free of td->haptic on teardown?
>=20
> mt_probe() allocates td->haptic with devm_kzalloc_obj(), which returns an
> interior pointer inside struct devres, and hid_haptic_init() saves it in
> ff->private.  On device removal, input_ff_destroy() calls
> hid_haptic_destroy() and then kfree(ff->private) since it is not cleared.
>=20
> Passing that interior devres pointer to kfree() corrupts the slab heap, a=
nd
> devres_release_group() in hid_device_remove() then frees the same devres
> allocation a second time.
>=20
> Commit "HID: haptic: Convert to a loadable plugin module" fixes this late=
r
> in the series, but it is not tagged for stable and leaves this Cc: stable
> patch with a regression for newly enabled classes.  Setting ff->private t=
o
> NULL in hid_haptic_destroy() in or before this patch would avoid this.

I will fix it in the next revision.

Thanks,
Rong
