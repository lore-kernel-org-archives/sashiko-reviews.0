Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840723;
	b=Ejf3spskt26qI89qpk369yCrmlYy9o+Joj1kBSG5/Tk6Wiq0XALm+REPy7wkPrrVZYIg
	 z6+8fJIdPHY8cwkh4QmlqvKZs1VCGRhjzXQRmid4lG0gDWioCX3FiVDBRiokluNEZj6Qm
	 pFP1p0BL/po0jdDeYtuEP7c4rZgUwr/R2f0leUx+KZMlZBEpsWuEFlr7RmGIeSLwbBuxn
	 DKQWufLGFhaKzLM6qtGmplSxvGatYYDVu7ms63Eg3jpAO4+eaJLnlpKcE4ME8roF3cv3B
	 3m6tGAon/OxRmxYjFoBx4LkXiXil+v8rr3qzib4DLPqQcT3bgag1akHlEEfemNE0Pfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840723;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cy4TBFJuZByH5LBxCaaF61GGdnYjguvoZm4AIQCm+IU=;
	b=WulNwJ7qraU14ri7ACVQ0o3KvHN4hNoJ0uoxxwWBUknOiI2IcpWYzcw7psUL2mAnR7/s
	 dnf1oVp70AneLmkdIqjsxw2GyhZg4NLCs9+jg1+CDId4ZVADEv/urhubSoEmAjFvZtENY
	 dIlVfme+/S5AnsRwWWVFS0Qwno4npd5oVdiFdOvolKMsZLv2cw8Sx2bWxOYOmauE433kg
	 bIDVpd14BQk6iLQuKhGxeJE99phvjWmNs+ssu3ckJZtUa+PyBngZLsIf1DKpsaxP/6HeB
	 oC+uPZRJb8Ply81O9K0/7nL3oyjTex/Z2ZvOVT6a23zT0z/pM/0wqLZdXKsKAp5PT1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4C1kYcG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE444606A31A;
	Wed,  9 Dec 2026 18:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4C1kYcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40A3B1F0092B;
	Wed,  9 Dec 2026 18:25:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840723;
	bh=cy4TBFJuZByH5LBxCaaF61GGdnYjguvoZm4AIQCm+IU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c4C1kYcGI0iwaEZS2O8suS0SqG0FcJecfrySTWBvt8dvMDGre8dtW6kitS7tu1poR
	 ctpY05XmWt9dnvF/HoWnJX7XSbusUsevMzwj+dSkdnHY8AMVnBwJXOXy0pbTQH0OXe
	 SL433d5CFtblvefq5NZNLBenIc+z9PybkBiiH3QafXJiHkkipjUx8fc30ImiRTe6tN
	 Rtwx4IdilBeNQTEVsMx2kzvBfx2TICgnQQulXcV04AQpbr6BFPW5WvvzKkgBdncv4H
	 CsZuYnIpWmdPro3bVE6YI3dY1jDr236bq6Q+oco3GhYwI5YIhR/XxMGGmLUoFqzhaw
	 8wNtaTNCSz2Lg==
Date: Wed, 9 Dec 2026 18:25:20 +0000
From: Conor Dooley <conor@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v6 1/5] dt-bindings: timer: Add SpacemiT K1 timer
Message-ID: <20261209-footless-shampoo-b6f04a263783@spud>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
 <20261209-spacemit-soc-timer-v6-1-88c540359468@linux.spacemit.com>
 <sashiko-outbox-258107@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="yHPC6Afs0OS7fDOF"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-258107@kernel.org>

--yHPC6Afs0OS7fDOF
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 06:21:23AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: timer: spacemit,counter encodes policy and omits
>   two interrupts
> - [Low] dt-bindings: timer: spacemit,counter ordered before standard
>   properties
> --
>=20
> commit c47eb93b38ed38e28cd07b98dfd99512680d204e
> Author: Troy Mitchell <troy.mitchell@linux.spacemit.com>
>=20
> dt-bindings: timer: Add SpacemiT K1 timer
>=20
> This commit adds the Devicetree binding schema for the SpacemiT K1 and K3
> timer block, describing its register range, clocks, counter selection
> property, interrupt, and reset.
>=20
> > diff --git a/Documentation/devicetree/bindings/timer/spacemit,k1-timer.=
yaml b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
> > new file mode 100644
> > index 0000000000000..9ff4768e93bd8
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
> > @@ -0,0 +1,78 @@
>=20
> [ ... ]
>=20
> > +  spacemit,counter:
> > +    $ref: /schemas/types.yaml#/definitions/uint32
> > +    enum: [0, 1, 2]
> > +    description:
> > +      Counter used by this node. The block contains three identical co=
unters;
> > +      each counter has its own interrupt output, and the three match
> > +      comparators of a counter share that output.
> > +
> > +  interrupts:
> > +    maxItems: 1
> > +    description: Interrupt output of the counter selected by spacemit,=
counter.
>=20
> [Severity: Medium]
> As reported by Krzysztof Kozlowski on v5 [1], does spacemit,counter encode
> driver selection policy rather than describing the hardware?
>=20
> All three counters share one register range, clocks, and a single block-l=
evel
> reset (RESET_TIMERS1), so separate DT nodes cannot own the other counters.
> Capping interrupts at maxItems: 1 omits two hardware interrupts from the =
DT
> ABI, preventing an OS from using multiple counters without breaking DTBs.
>=20
> Unless hardware physically wires only one interrupt line, spacemit,counter
> should be dropped and all three counter interrupts listed in interrupts,
> leaving counter selection to the driver.

I was gonna say something along these lines too, but the description
makes it sound like other nodes would use other counters - implying
multiple dt nodes for the same peripheral which would be incorrect.

>=20
> > +
> > +  resets:
> > +    maxItems: 1
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - clock-names
> > +  - spacemit,counter
> > +  - interrupts
> > +  - resets
>=20
> [ ... ]
>=20
> > +        clock-names =3D "func", "bus";
> > +        spacemit,counter =3D <0>;
> > +        interrupts =3D <23>;
> > +        resets =3D <&syscon_apbc RESET_TIMERS1>;
>=20
> [Severity: Low]
> If a vendor-specific property is kept, should spacemit,counter be moved
> after interrupts and resets in properties, required, and the example node?
>=20
> DT schema conventions (dts-coding-style.rst and writing-schema.rst) place
> standard properties without vendor prefixes before vendor-specific ones.
>=20
> [1] https://lore.kernel.org/r/20261207-excellent-lovely-rook-dad16c@quoll
>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261209-spacemit-so=
c-timer-v6-0-88c540359468@linux.spacemit.com?part=3D1

--yHPC6Afs0OS7fDOF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmdEAAKCRB4tDGHoIJi
0u/+AQCfwHt8EFb6Z596bhiY27h+uTBXTfX/TrKCmuqkG5OFJgEA6UKP1bqueSn/
RrUopIDyE3/Spkx7vM+IoVTUNFtgWgE=
=FBQF
-----END PGP SIGNATURE-----

--yHPC6Afs0OS7fDOF--
