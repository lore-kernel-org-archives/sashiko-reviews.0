Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919536;
	b=yKUGAHMYy7Q4NaA5S8CYTcVs1CWbZmaoCyHuN7eW5teuOmuDa6YLFNSTlFqaGRLv9pct
	 jSNUsaNoBJEtLQ9Guj9Xjuprl8xo7VrIYEkqJKNyM1iGwfS31vAsUh3o+PxXluv7ZT4K+
	 LER9CFjEGr3z2ZbY628jmwN5lgR7jfNGgOlmGVNLjyp2AnpdesyCQ/sSDJpC26ZyWu/1R
	 09r14BmAvZeZpPsjmRnGEVQALOzAnaRfbx9qUyN5DfTLnGdgHVVuio8sGbWXUDG4PkNac
	 vMfaliOvQOkCFlASYEkN2P7K3PtUOEjzTX23V/3BLAjX9j2sj72kR5Fwip/TjJd3ltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919536;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=Moexxxpi4BDAZroXmIQ/7yh7bRZsQX3+h5Hlfss3R4k=;
	b=2mBaqzPx82RHXX+1CnLqJwC5k+tLtbNqX/xcMDnhvaw4eSzGtfclBoyQbCEqjG9muLBg
	 bvOFGhtuRCC2QsCtwUh0OC4N5otv2xRpY+gKj+/r64hRUY51HgtvlMlDrlZHIeHQZG7ai
	 CvQay7gvasQyJ56Z0Ey3glFOOxIyQ6L2nt6mWpxwQAKJECrpUdZ4gNHyXWlBsZW1NCszK
	 iYZxCPdrWPQ38XjyUlh8POq5PEYzilhqwx2xK5doBVEOx48uV7YBKSQwGLbD/64gjQLtD
	 KxUFR0Rs11IyPkLDBfRoLNioItlSlhp1rJ+MZFyulWFKoqgBYBJDlNjXoCSC/+P+5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ijX5Sj00;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4A9606A338
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 16:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4A9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ijX5Sj00
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CC1C01A1A25;
	Thu, 10 Dec 2026 16:18:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9FF0E60861;
	Thu, 10 Dec 2026 16:18:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D5BC511ED1246;
	Thu, 10 Dec 2026 17:18:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796919528; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Moexxxpi4BDAZroXmIQ/7yh7bRZsQX3+h5Hlfss3R4k=;
	b=ijX5Sj005gKeD4pRrepBuevp3zlkjfiA+lbF+yGHlw+cyMOrDlueGUc/KZ56hGlhJJ/bwO
	6FPs+0APXMgB+4gPub2PYYsyVpyN0WvnSVxJad7YnNgthXgJ05fxXJDU8ZnvzRihHiQekS
	aGXI7st16sklG38v9SQQS9I2lixxLFS7juRky/Buw9CTmukjCkQIuxdVO4Ed5ehZnkTIVf
	2iu8gEavWhFcVvj43AO4HjtV3JYtw/Tw+yNprOK4nvYs4AkLZPjavdO6BOzkwwiHptsLBh
	fHC+mONSliOcIf9zs1RK2IhLyn5o6XsmyMTirzDvs6HUEhFag+Qo2mkQL1Sa3Q==
Message-ID: <3884399f7311a308f861f66a920bc0e44b52b640.camel@bootlin.com>
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: sashiko-reviews@lists.linux.dev, Pratyush Yadav <pratyush@kernel.org>, 
 Michael Walle <mwalle@kernel.org>, Takahiro Kuwano
 <takahiro.kuwano@infineon.com>, Miquel Raynal	 <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Nuno =?ISO-8859-1?Q?S=E1?= <nuno.sa@analog.com>, 
	linux-mtd@lists.infradead.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, 	gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, 	thomas.richard@bootlin.com, Cheng Ming Lin
 <linchengming884@gmail.com>
Date: Thu, 10 Dec 2026 17:18:40 +0100
In-Reply-To: <sashiko-outbox-260820@kernel.org>
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
	 <sashiko-outbox-260820@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Sashiko,

[...]

> [Severity: Medium]
> Does checking sfdp_header->minor < SFDP_JESD216C_MINOR silently drop octa=
l
> page program support on JESD216C and JESD216D flashes?
>=20
> Under JESD216, the top-level SFDP header minor revision stayed at 0x06
> through JESD216C and JESD216D because the top-level header format did not
> change.=C2=A0 Only the BFPT parameter header minor revision was bumped to=
 0x07
> (with its length extended from 16 to 20 DWORDs).
>=20
> Spec-compliant JESD216C/D octal flashes such as the ISSI IS25WX01G report
> sfdp_header->minor =3D=3D 0x06, so 6 < 7 evaluates true and skips the 1-1=
-8 and
> 1-8-8 page program bits, regressing commit 68d7115d77a8 ("mtd: spi-nor: s=
fdp:
> get the 1-1-8 and 1-8-8 page programs from 4BAIT").
>=20
> Gating on the selected bfpt_header from spi_nor_parse_sfdp() instead (via
> bfpt_header->minor < SFDP_JESD216C_MINOR or bfpt_header->length <=3D
> BFPT_DWORD_MAX_JESD216B, as spi_nor_parse_bfpt() does) would handle
> JESD216C/D devices.

This is BS.

The minor revision in the SFDP table maps 1:1 to a JESD216 standard. A mino=
r
value of 0x6 means JESD216B.

So if a chip reports a minor of 0x6, it is not spec-compliant with JESD216C=
,
because the JESD216C standard mandates a minor value of 0x7.

Therefore a "spec-compliant JESD216C/D with sfdp_header->minor =3D=3D 0x06"=
 is not a
thing.

I believe your circuits are overheating, because the ISSI IS25WX01G is a
JESD216E chip with a minor value of 0x09.

Besides, asking me to handle it through the BFPT table is just dissing your=
 own
review on the v1.

Cheers,
-Paul
