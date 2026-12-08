Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759797;
	b=Dw6hTEYVp+PqwtB/t5M6yboLicQW8EOXuJiKUW2YWRFUDfIhUBUl9rHZJXCZHjm4hAAv
	 4HV3Z22V3Lwe5jtavvRcjZv5P98rrVzp13L/8ZaK43z9wGK+xP0pChD7Ato/mr6TG0jV4
	 UkfbN20tDhbu+oBVl+AZcj6+Xd5K/kc8rCM8Rib+bICY8GFO42dYEMAickVdxAR5teBMb
	 j0iyK9F/ceMPvciS/tuJPUZ22FQJR56BkuA+bxa4UQYYf+ol29mHWZ9oJIsLE7OrdSrvr
	 xbjJf6nYJc17H24+uQfiniK+tzWbAmC9HN1snFS4YJBrnYaeTzDl9loJkBPp+L1VWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LtM7fCkylSDWk74nOaQGe8luMJsG8DBk4usyJi8doig=;
	b=Yawr8SvJ22wiJQ75jt4f4v9YAIxQC9MgiSex/AVupibt/SAy4poyvro+pUEDBHarTgkz
	 iBjTA5NpGbbFyb8I8Sel2aOIZxlTm0Tlt3OoU0V2WwrVMBAvj9JQ4dF4ts3tNzi4oxCam
	 QypjRJ6rs2qTw8HdcubAMNFHX7Dqnf5FfXvEa2brVkFPlyLpeWUHhgbkuCfTlNWDXIvuq
	 94FvbD2c6QqNAUhHnBcfl/yG2HLNpoZDYM3aaLgL60f0V42lFQkEB9LeMWANpKag/GLFS
	 7Ir8cpM1qsMpAJUp46wY/GPAava2jXKZJO+qZiXCVi92vr+pFEQAQ4woO7cyobYoOfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oi5iluGh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE52606A336;
	Tue,  8 Dec 2026 19:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oi5iluGh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BCCF1F00A06;
	Tue,  8 Dec 2026 19:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759796;
	bh=LtM7fCkylSDWk74nOaQGe8luMJsG8DBk4usyJi8doig=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Oi5iluGhBUefG0cKKkyraip2th381zaKqyv8Hpe/QfmxPJN7Ivif0K9FM+5rNc++a
	 bs7XTzJ/MEzhBu5Lm2uIQjnsr3Pw20Nc7/KEMOcHs7nGsSggxHMhb16LIPD5YH3SiL
	 HQ653XeoceBKqPw/UsUZzXbHltdGwCmrEGULpREJbLWja4UnLir6VebOFyqjTnx+6B
	 PrBoP+ok3DT/2gQs9KVvKc42AVIYERxC/qg7Uykjp2VvSTzNmsUCvaiJXWoUBM4NvV
	 sr9A0m9pB1TL9/2wK9ZlAH9GskQ44maBr555Dz+/UeuNht3rm+Rc1M5JHcblJTz0zl
	 dHVVBoPv9uY9A==
Date: Tue, 8 Dec 2026 19:56:33 +0000
From: Conor Dooley <conor@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Rodrigo Alencar <rodrigo.alencar@analog.com>,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <20261208-tanned-viewer-557421a27c7a@spud>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
 <sashiko-outbox-255634@kernel.org>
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
	protocol="application/pgp-signature"; boundary="nUB4hzsmidkP0Fiz"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-255634@kernel.org>

--nUB4hzsmidkP0Fiz
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 02:26:59AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: iio: adi,admv1355: missing spi-3wire property
>   breaks 3-wire DT validation
> --
>=20
> commit f349f0e10157896a178d3d37a0eabab0e1a8cf17
> Author: Rodrigo Alencar <rodrigo.alencar@analog.com>
>=20
> dt-bindings: iio: frequency: add adi,admv1355
>=20
> This commit adds the devicetree binding schema and MAINTAINERS entry for
> the Analog Devices ADMV1355 wideband microwave upconverter.
>=20
> > diff --git a/Documentation/devicetree/bindings/iio/frequency/adi,admv13=
55.yaml b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> > new file mode 100644
> > index 0000000000000..a37fd0d181dc7
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> > @@ -0,0 +1,160 @@
>=20
> [ ... ]
>=20
> > +properties:
> > +  compatible:
> > +    const: adi,admv1355
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  spi-max-frequency:
> > +    maximum: 50000000
> > +
> > +  spi-device-addr:
>=20
> [ ... ]
>=20
> > +allOf:
> > +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
>=20
> [ ... ]
>=20
> > +unevaluatedProperties: false
>=20
> [Severity: Medium]
> Should spi-3wire: true be listed under properties?
>=20
> The commit message states that the device supports 3-wire SPI, and the
> driver checks SPI_3WIRE.  Because spi-peripheral-props.yaml does not
> define spi-3wire, unevaluatedProperties: false rejects any devicetree
> node specifying spi-3wire during dtbs_check.

spi-3wire comes from the controller binding, so sashiko is correct here
if this device supports 3wire.

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261207-admv1355-dr=
iver-v1-0-4d025b50725c@analog.com?part=3D1

--nUB4hzsmidkP0Fiz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhg8QAKCRB4tDGHoIJi
0grbAP96ucNkCHwPibFCvVNjGaUIBO3zSzg8P8K1GmQXhBoR6gD/dX6udiBVOqRF
bCJgkXa5W4Ek8PCVMv4UR5uQzMBZhAY=
=PGXS
-----END PGP SIGNATURE-----

--nUB4hzsmidkP0Fiz--
