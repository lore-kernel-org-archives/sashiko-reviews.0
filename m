Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729862;
	b=3aDst0wqrlPvgMHJLsL/uM36b5ted257HD6OKq4MLSQyW9Pt1eD5ZQUF7KF10ktGmyQL
	 vwSrEMjHRPOk/PQSA/LxBnQdm5ZzYKayfIzc3Lo9h2A/S9oN8S9MzEb07Mvudd2xPxSAJ
	 GGv2TjYsHQX0udouNmmOsk2oxFOfgYzahl7zc+w7aITQIso24RzzphzGQFevyNI+5nqh4
	 K1+gDF7GPG+wjOBy4xLfjbUrk12+81X2MlQtiCkWEcduuSu7QlifIBak7XmDtz4PyfH73
	 vDfILRVhKiaNP5Alpz3RfXsvGSTr0LCTOoxKA62Aufbn8in9gNHHqjgmN3KIzooG7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729862;
	h=DMARC-Filter:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=gfwDKMBBftkYskLA5g7LlG2WZ9GXtzwIkbdB0B9gPdc=;
	b=eStV0dwDFwiUnkn2RCmQY5KvLiuvqXWhq6QXpqh6JK63Wlxzx1jTL5cTFBDaMYmUjD7J
	 TFhaRLVzd2DdPNiTPH4f2i10Dmls7qm6g23MXrXkRaBf7O+3/aBqdgqlehikmyCbgyvHc
	 TDA/rgUKGj5QgteIkAYmnu6eR3Vdp0DDAo2I8IG1H9MxfmMvt0Alx6mkB/mjbzZyUt6ue
	 nwEPG92ks3emKsMOTtgCIlYPhhJICsz5OyJ2Ml77b3tEDCP+qkfak0hmKGRgitG4Be69S
	 aFIBupwDB+F/FuulwSXuzwYCgZuB9XDFS9tF+HsjzsnT28Kmn4u0LglZKBKPrJV4Odw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7494606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 11:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7494606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Message-ID: <8c674ab2a100d25c063f4238bd8b46fe17cd51f9.camel@crapouillou.net>
Subject: Re: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register
 offset in jz4725b_correct()
From: Paul Cercueil <paul@crapouillou.net>
To: Miquel Raynal <miquel.raynal@bootlin.com>, sashiko-bot@kernel.org
Cc: Lee Jones <lee@kernel.org>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Richard Weinberger
	 <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
	linux-mtd@lists.infradead.org, sashiko-reviews@lists.linux.dev
Date: Tue, 08 Dec 2026 12:37:35 +0100
In-Reply-To: <874ico83w4.fsf@bootlin.com>
References: <20261207133948.3527519-1-lee@kernel.org>
		<20261207133948.3527519-2-lee@kernel.org>
		<sashiko-outbox-254194@kernel.org> <874ico83w4.fsf@bootlin.com>
Autocrypt: addr=paul@crapouillou.net; prefer-encrypt=mutual;
 keydata=mQENBF0KhcEBCADkfmrzdTOp/gFOMQX0QwKE2WgeCJiHPWkpEuPH81/HB2dpjPZNW03ZM
 LQfECbbaEkdbN4YnPfXgcc1uBe5mwOAPV1MBlaZcEt4M67iYQwSNrP7maPS3IaQJ18ES8JJ5Uf5Uz
 FZaUawgH+oipYGW+v31cX6L3k+dGsPRM0Pyo0sQt52fsopNPZ9iag0iY7dGNuKenaEqkYNjwEgTtN
 z8dt6s3hMpHIKZFL3OhAGi88wF/21isv0zkF4J0wlf9gYUTEEY3Eulx80PTVqGIcHZzfavlWIdzhe
 +rxHTDGVwseR2Y1WjgFGQ2F+vXetAB8NEeygXee+i9nY5qt9c07m8mzjABEBAAG0JFBhdWwgQ2VyY
 3VlaWwgPHBhdWxAY3JhcG91aWxsb3UubmV0PokBTgQTAQoAOBYhBNdHYd8OeCBwpMuVxnPua9InSr
 1BBQJdCoXBAhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEHPua9InSr1BgvIH/0kLyrI3V0f
 33a6D3BJwc1grbygPVYGuC5l5eMnAI+rDmLR19E2yvibRpgUc87NmPEQPpbbtAZt8On/2WZoE5OIP
 dlId/AHNpdgAtGXo0ZX4LGeVPjxjdkbrKVHxbcdcnY+zzaFglpbVSvp76pxqgVg8PgxkAAeeJV+ET
 4t0823Gz2HzCL/6JZhvKAEtHVulOWoBh368SYdolp1TSfORWmHzvQiCCCA+j0cMkYVGzIQzEQhX7U
 rf9N/nhU5/SGLFEi9DcBfXoGzhyQyLXflhJtKm3XGB1K/pPulbKaPcKAl6rIDWPuFpHkSbmZ9r4KF
 lBwgAhlGy6nqP7O3u7q23hRU=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Miqu=C3=A8l,

Le mardi 08 d=C3=A9cembre 2026 =C3=A0 11:26 +0100, Miquel Raynal a =C3=A9cr=
it=C2=A0:
> On 07/12/2026 at 14:03:27 GMT, sashiko-bot@kernel.org=C2=A0wrote:
>=20
> > Thank you for your contribution! Sashiko AI review found no new
> > issues
> > in this patch, but noticed 1 related pre-existing issue it does not
> > introduce:
> > - [High] mtd: rawnand: ingenic: jz4725b_correct() returns 0 instead
> > of
> > =C2=A0 bitflip count [1]
> > --
> >=20
> > commit f5628cea26480111932697459a0b65a98456ec9a
> > Author: Lee Jones <lee@kernel.org>
> >=20
> > mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in
> > jz4725b_correct()
> >=20
> > This commit fixes the BCH_BHERRn register offset calculation in
> > jz4725b_correct() so that even iterations advance by 4 bytes per
> > register
> > pair instead of 8.
> >=20
> > > diff --git a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> > > b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> > > index f2e048efe91c8..7e0e4c9c43b04 100644
> > > --- a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> > > +++ b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> > > @@ -255,7 +255,7 @@ static int jz4725b_correct(struct ingenic_ecc
> > > *bch,
> > > =C2=A0=09=09if (i & 1) {
> > > =C2=A0=09=09=09bit =3D (reg & BCH_BHERR_INDEX1_MASK) >>
> > > BCH_BHERR_INDEX1_SHIFT;
> > > =C2=A0=09=09} else {
> > > -=09=09=09reg =3D readl(bch->base + BCH_BHERR0 + (i
> > > * 4));
> > > +=09=09=09reg =3D readl(bch->base + BCH_BHERR0 + (i
> > > / 2) * 4);
> > > =C2=A0=09=09=09bit =3D (reg & BCH_BHERR_INDEX0_MASK) >>
> > > BCH_BHERR_INDEX0_SHIFT;
> > > =C2=A0=09=09}
> >=20
> > [Severity: High]
> > This problem wasn't introduced by this patch, but does
> > jz4725b_correct()
> > [1] return 0 instead of the number of corrected bitflips?
> >=20
> > After the correction loop, jz4725b_correct() returns ret, which
> > stays 0
> > from jz4725b_bch_wait_complete() instead of being set to errors.
>=20
> Does this mean patch 2 should be fine tuned? I'm not sure.

I think it's just a case of Sashiko complaining about something in
patch 1 that's then adressed in patch 2.

Cheers,
-Paul
