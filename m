Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806094;
	b=UnbWrljj7+HLPBNfzFyg+5Ww0NVLwktgYW4X9jHjcVa+6ntIRqzLfAcLpPHitSqB73ce
	 IyNWwRf1MzYeu1B8uVMVyOGOYXsH9HAq8xBonlHVSu2NF73cRxw8gpQx3CTblOCmHihk6
	 W2EthHaYeghmfad65Gq2veLLU//uNzQLAkuAatTSCeQd/yR6w9AkoAhZNgRLDEKxP/Vbk
	 y505+M25fXUhcaNasvN1lycpASUv8rWcM+FcpPN6NMvQhPi2bjhwKYVNIGfPTtjMw9d0j
	 3fdFibU8AOsXwDZ+9gT8pnA8+X7dAvDQ+FGjWI+zllMdziEO9oSGwAXoL3cg7KAUrvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806094;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=GvUtbYYK4jilwRC2ssPm94Qv37eZzqGJu+2UWnsEU1w=;
	b=IVy0bwfaRrbnx15nmAeGdL9i9NIBKXRlnAG3I8HgGfcAd5HSfulkKz6cO22vLOjSAUUT
	 CCfl1Joz6WNbrY9s1LMxfH2fnzJhtrV4O0mWAa1f3sIOhfmjI6U5DVksFSNiY1y84BkTV
	 GoNGF8/T2u4QALqBAe2C7cdsF+5UDAzWO7icLCXAM7Wuxgk5FuHEm5KTS1e39stSXsHdP
	 6y2jx7009sssboQ1cc3WojOdtPiz8S1KBE6UmRFFEh7mLNikIUzdMa/hcKerDUTho24xD
	 zYBIwQ3AX2sT6jO2cJp8j3Jk5dwKJCVQ05gXdL2KStWJBrxi9GxQTooTHgzdbpoy+jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=I36LMVq7;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50528606A684;
	Wed,  9 Dec 2026 08:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50528606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=I36LMVq7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=GvUtbYYK4jilwRC2ssPm94Qv37eZzqGJu+2UWnsEU1w=; b=I36LMVq7ja4NY/aDb2ETltBzV8
	ffqk6qqWp0Rim8Ib8LHFoU0m0GQyni1SK+PRSqoWlvJjaV/8gRmhUmHoemxJaHPpcc1q44tkI2QmO
	Zk7paNjYFFQYABYFJnRzVIqCpZcXdjkQ+EYfqLnEtbQkaQEHeMRlasWkGze8JofbLas0peyjjCN2U
	ezMImrEWZewscixnsEczr2YxRCEbgHA8cx9V/mHWOBMILpHIYoGusL7t4Qqw/Xkf83NMYQR0ZVGrQ
	Sd3tk/rxJRQtuQSrMiO9cvvEkdIrdEv0yl4CKIhVUHYjiqkqJdC5h32VQrVrk+x0lgewcQfMWLoVB
	KjvVmiVw==;
Received: from sslproxy05.your-server.de ([78.46.172.2])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xbDLK-000Au8-0X;
	Wed, 09 Dec 2026 09:48:06 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy05.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xbDLJ-000M6P-2p;
	Wed, 09 Dec 2026 09:48:05 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject:
 Re: [PATCH 4/4] ARM: dts: omap: am335x-mba335x: Add LVDS display overlay
Date: Wed, 09 Dec 2026 09:48:03 +0100
Message-ID: <15599757.O9o76ZdvQC@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <sashiko-outbox-256025@kernel.org>
References:
 <20261208084351.1402365-1-alexander.stein@ew.tq-group.com>
 <20261208084351.1402365-5-alexander.stein@ew.tq-group.com>
 <sashiko-outbox-256025@kernel.org>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28206/Wed Dec  9 07:24:59 2026)

Am Dienstag, 8. Dezember 2026, 09:54:48 Mitteleurop=C3=A4ische Normalzeit s=
chrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ARM: dts: omap: undocumented and unused ti,pr-count-*
>   properties on emif
> - [Low] ARM: dts: omap: mismatched vcc5v5 label on 5.0V regulator-vcc5v0
>   node
> --
>=20
> commit 3d1d8be40b8b570d5d3c43cf93db7b29ec497d37
> Author: Alexander Stein <alexander.stein@ew.tq-group.com>
>=20
> ARM: dts: omap: am335x-mba335x: Add LVDS display overlay
>=20
> This commit adds a Devicetree overlay for the Tianma TM070JVHG33 LVDS
> display on the MBa335x carrier board, along with a 5.0V fixed regulator in
> the base board DTS and the corresponding Makefile target.
>=20
> > diff --git a/arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.=
dtso b/arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dtso
> > new file mode 100644
> > index 0000000000000..0ec4e303ec80c
> > --- /dev/null
> > +++ b/arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dtso
>=20
> [ ... ]
>=20
> > +/*
> > + * See also:
> > + * https://git.u-boot-project.org//u-boot/u-boot/-/commit/8c17cbdf8a80=
23abdd0009af4dc9dbc0541b4a0f
> > + */
> > +&emif {
> > +	ti,pr-count-cos1 =3D <0x3d>;
> > +	ti,pr-count-cos2 =3D <0x3d>;
> > +	ti,pr-count-old =3D <0x3d>;
> > +};
>=20
> [Severity: Medium]
> Are ti,pr-count-cos1, ti,pr-count-cos2, and ti,pr-count-old defined in any
> Devicetree binding?
>=20
> They are absent from
> Documentation/devicetree/bindings/memory-controllers/ti/emif.txt, and
> drivers/memory/ti-emif-pm.c never reads them.  Linux silently ignores the=
m,
> and they will fail schema validation once the binding is converted to YAM=
L.

Oh, these are leftovers from older kernels. Will remove them.

> [ ... ]
>=20
> > diff --git a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts b/arch/arm/bo=
ot/dts/ti/omap/am335x-mba335x.dts
> > index c2bf44e4c4a79..768ae9214d491 100644
> > --- a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
> > +++ b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
> > @@ -79,6 +79,14 @@ vcc3v3: regulator-vcc3v3 {
> >  		regulator-always-on;
> >  	};
> > =20
> > +	vcc5v5: regulator-vcc5v0 {
> > +		compatible =3D "regulator-fixed";
> > +		regulator-name =3D "VCC5V0";
> > +		regulator-min-microvolt =3D <5000000>;
> > +		regulator-max-microvolt =3D <5000000>;
> > +		regulator-always-on;
> > +	};
> > +
> >  	sound {
> >  		compatible =3D "simple-audio-card";
> >  		simple-audio-card,name =3D "tqm-tlv320aic32";
>=20
> [Severity: Low]
> Should this label be vcc5v0 to match regulator-vcc5v0, VCC5V0, and the
> 5.0V constraints (along with the power-supply reference in the overlay)?
>=20
> Because am335x-mba335x.dtb is now compiled with -@ for overlays, vcc5v5 is
> exported in /__symbols__ and becomes part of the overlay symbol ABI, where
> renaming it later would break external overlays.

That typo is correct. Will fix in v2.

Regards
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


