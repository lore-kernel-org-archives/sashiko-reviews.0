Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883695;
	b=osa64VlCLdWLu/d/ZHXAd+9JHghKrxv8jDE6kq7RKZRzbcU4HTsmM+QabJyzAex+3N2c
	 9KHpgrdd/iC1e3iGfOUcNdE+F985a40YyEq7qHuBAUPpEyxc7oheFB9tYwtUEuLM+0CB6
	 yWm1vw72O6o1r0+h85ThWPJ+s13qVynKYUSv5TlorWCX0Lgb11OunO9kQal1oIM3drRYT
	 cgtfpDEY2odbrVbqL7Q1yfR94ys05cZL3x4v/gdRN6ZkawER2qCJ4Nw7/SiK2qxG2tVIF
	 E8QucPYHE1M2zW3aOsyF0qg5X9ueYNgZU5CqHTrB0Ebgud4tz2REZ3bkVRrEg/EiKdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883695;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w3HG289xo38trzZ+3jGpIfVck/iR9cwT99zSCC9RMJA=;
	b=I+4v4gtvscHe6SyTCrDxNKtqnnXAVqgiDWOc2awobYP41C5hxYiQeSiS7k0tmLkFLVLO
	 MRPMXAkEUs57z6BpIzqo7/CclQw73NtJECnrpicq1oyeyE6EeA5HDf8i+3fGyEqPocMNP
	 glxdPDNtpEg2nV45Z/6jBQz5MQyCruiWUWxJ44B2OpOpDa3p+DFv1QwtDAX0BmiAZcWBh
	 AeNnkxUx6cjGUTwbSJxuLhe/5jaKd3falp3nEoQtQKkP7nBwJFHDssCl5dyKevPyBXLQn
	 gTIRObzYBmucxF9C+5AXO9FlPigrSrz/5XZy44Djhv5VXrMEbaeKhS8fmfVMIJbZ9SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=in+JHMYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEED606A31A;
	Mon, 21 Dec 2026 20:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=in+JHMYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A783E1F000D9;
	Mon, 21 Dec 2026 20:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883694;
	bh=w3HG289xo38trzZ+3jGpIfVck/iR9cwT99zSCC9RMJA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=in+JHMYyfQyl7SBuKcqR8ppTeBRfsGiyl2tKS3kYoy4nIp+QD82JJrRtiVHZhp9+r
	 Op3vesqlck4KTqgBzL0O48fC+WHS4Dd7dtUUBm5tqrWcpeivMTfrMmld7B5rep9LCx
	 DYrlDzerIP8a3mNVf8LQwW9D0dG2vMZ1FaMlaLMObA2tx6ieYvEcGjMRlSIpbpceYO
	 XOVwzUduGoWcOzKTL5l0DWhtQaU3+XvDiZb2a5OiLj2TOryRacaDMlcMMNFk0zXL14
	 EbWR3+/dE4Cxd74SK1c8lfVQ+r+w+ucfG6loT1B/Y908YSNuTSCX57GXqwPsldt1Hb
	 MyEVWxDk58n0A==
Date: Mon, 21 Dec 2026 20:08:11 +0000
From: Conor Dooley <conor@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Shravan Chippa <shravan.chippa@microchip.com>,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 2/2] dts: riscv: microchip: add initial DT for Motor
 Control Kit
Message-ID: <20261221-huntsman-dropkick-64f003b2070f@spud>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
 <20261221060409.1448973-3-shravan.chippa@microchip.com>
 <sashiko-outbox-281010@kernel.org>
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
	protocol="application/pgp-signature"; boundary="0YRI9XUQf7izPNnC"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-281010@kernel.org>

--0YRI9XUQf7izPNnC
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 06:12:58AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] riscv: dts: microchip: syscontroller references flash under
>   disabled QSPI
> - [Low] riscv: dts: microchip: redundant status okay and root
>   address/size cells
> - [Low] riscv: dts: microchip: out-of-order phandle override and node
>   properties
> --
>=20
> commit 4f34eeaa780cbc981e57ea62dc98b77ceb08a03d
> Author: Shravan Chippa <shravan.chippa@microchip.com>
>=20
> dts: riscv: microchip: add initial DT for Motor Control Kit
>=20
> This commit adds initial Devicetree sources for the Microchip PolarFire
> SoC Motor Control Kit (mpfs-motor-control-kit.dts) and its MPFS095 SoM
> (mpfs095-som.dtsi), and wires the new DTB into the microchip Makefile.
>=20
> > diff --git a/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts b=
/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
> > new file mode 100644
> > index 0000000000000..239cf7b1d36e8
> > --- /dev/null
> > +++ b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
> > @@ -0,0 +1,65 @@
>=20
> [ ... ]
>=20
> > +/ {
> > +	#address-cells =3D <2>;
> > +	#size-cells =3D <2>;
>=20
> [Severity: Low]
> Are #address-cells and #size-cells redundant here since mpfs.dtsi already
> sets both to <2> on the root node?  The new eeprom@51 node in
> mpfs095-som.dtsi also sets status =3D "okay", which can be omitted because
> status defaults to "okay" per dts-coding-style.rst.
>=20
> [ ... ]
>=20
> > diff --git a/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi b/arch/risc=
v/boot/dts/microchip/mpfs095-som.dtsi
> > new file mode 100644
> > index 0000000000000..25066561b5402
> > --- /dev/null
> > +++ b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
> > @@ -0,0 +1,112 @@
>=20
> [ ... ]
>=20
> > +&usb {
> > +	status =3D "okay";
> > +	dr_mode =3D "otg";
> > +};
> > +
> > +&rtc {
> > +	status =3D "okay";
> > +};
>=20
> [Severity: Low]
> Should &usb be moved after &rtc, &syscontroller, and &syscontroller_qspi?
> Its current placement matches neither alphabetical order nor mpfs.dtsi
> order, where rtc precedes usb.
>=20
> In addition, status =3D "okay" precedes dr_mode here and clock-frequency =
in
> &i2c0 instead of appearing last before child nodes, and sys_ctrl_flash
> below places reg =3D <0> after the spi-* properties instead of right after
> compatible, contrary to dts-coding-style.rst.
>=20
> > +&syscontroller {
> > +	microchip,bitstream-flash =3D <&sys_ctrl_flash>;
> > +};
> > +
> > +&syscontroller_qspi {
> > +	status =3D "disabled";
> > +
> > +	sys_ctrl_flash: flash@0 { // W25Q64JWSSIQ
> > +		compatible =3D "jedec,spi-nor";
> > +		spi-max-frequency =3D <20000000>;
> > +		spi-rx-bus-width =3D <1>;
> > +		reg =3D <0>;
> > +	};
> > +};
>=20
> [Severity: High]
> Does pointing microchip,bitstream-flash at sys_ctrl_flash while
> &syscontroller_qspi is disabled break mpfs-sys-controller probing on this
> board?

Why is it disabled anyway?
Only engineering sample kits are like this, because the read or write (I
forget which) path from the MSS is non-functional due to an erratum.

I would have expected motor control kits to be using production silicon?

>=20
> syscontroller is enabled by default in mpfs.dtsi and
> mpfs-motor-control-kit.dts leaves &syscontroller_qspi disabled, so no MTD
> device is ever registered for sys_ctrl_flash.
>=20
> During boot, mpfs_sys_controller_probe() calls of_get_mtd_device_by_node()
> on that phandle, which always returns -EPROBE_DEFER with no registered MTD
> device.  This permanently defers probe before mailbox setup and prevents
> mpfs-rng, mpfs-generic-service, and mpfs-auto-update from registering.
>=20
> Either &syscontroller_qspi needs status =3D "okay" if the flash is
> accessible (as in mpfs-icicle-kit-prod.dts), or microchip,bitstream-flash
> should be omitted while &syscontroller_qspi stays disabled.
>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261221060409.14489=
73-1-shravan.chippa@microchip.com?part=3D2

--0YRI9XUQf7izPNnC
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymHKwAKCRB4tDGHoIJi
0i/qAP9DA0Zg93WLT8/dHKAj26ZDfuJVBjajp7FFTAEDUi/FbgEAoPDrzQv+cie0
4TGktoze/rWmcv6jGIENE+XCC9cpEgo=
=zO12
-----END PGP SIGNATURE-----

--0YRI9XUQf7izPNnC--
