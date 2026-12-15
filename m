Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363432;
	b=G/erBzFvSg3lNsIT3p8Ls/kdcmB9xpQ3hNI+JJJEiGrIxsYJ7e8YXCo/rxrfrxi1Xktu
	 jiNV/NmANhuQYQ4hhmWrkfwawoIlHV52oqMwlC/cXuDzZMks24zsj4xyRe1dgnW1VS/xQ
	 LwDbs69wkAYPgyFRgHMyzxisrVtMfW/DSry6gx3Bcw/QAFmiJVMPUQifwtNWTxLkGG5ou
	 fhkaiFwYaJ7YC7RuDjPt3Qhv+hOIxZ8rzlCFhTcXGbWDAff4NDZV6vJ5f4pzIU+CLXgN1
	 fp2IcJc2IOqfZLpvdSzcPh1tk8HebWHW/1/8QoOcTFz+TCyR8CxFJouyA0qxLGf6W7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363432;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r3G9x9QCvAP4sv9WUsTFR0pY5yMOfgUHNL5j6ReGKAA=;
	b=Zl94Gh8cHffz7WuJkHsVOZlQgaSOTl0GGV3L5WsNKooVQUrDwZNy/hXq+vy9RzuibcRo
	 PXSy+iZZRlwkvSeIopvcHoJXUL3iB8RZo5JclzQ1zFGIxH+UdU4HIp28kEMW0F5gzC1Ku
	 Rf7isPOtjOfsxptgIVfxBa132NMaT9wh3innFtorADdBdiNw35iEyrYgU7cspaRSCPl/B
	 dDL2XqOqa+iAlTm2QZ15oe4H/Y47gCLTCxa9qJuA7kmIToe5KiEVQUHvcrKyWvW7YRa1v
	 gkv3z/xixYYyKJIfsPsTAVpbF2nCp+IBpa3eSbY4PpO2NO8ICerRUBVbrBtD2ae5a2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zbt0xWs2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1792E606A31D;
	Tue, 15 Dec 2026 19:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zbt0xWs2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3EC1F00936;
	Tue, 15 Dec 2026 19:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363431;
	bh=r3G9x9QCvAP4sv9WUsTFR0pY5yMOfgUHNL5j6ReGKAA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zbt0xWs2yectMpDw6mn0BRU0q+bslGqGLVz+1bjTm3PcLRWdG3o2rWCvt5yQJF8KE
	 gfQjiWRGbq7Na7+Wp05quhf9k0wdNNGE/4Hk0vYMgEuYaeahgrcRkxy0o0uaaeuwtI
	 YWwdw6dQ1IkE3ME0ZomBLiI9EyPcBx+DAsvEXNFsAy8SLbyFRMkMWl+k8VbnVvsu90
	 5nAAdzgr+r37g6cG6DDnAm6roBSuS3Sfh2J2N5yPvYne8jm5tUkeWJObRiZBq7Bpid
	 ybD9G3ahtsvcIAtJnIffL3pXU6s9BmEDPFcEd/au09Ze9JkiToUFVq0RHc0VpUR+et
	 9UDLZLnGcvdrw==
Date: Tue, 15 Dec 2026 19:37:08 +0000
From: Conor Dooley <conor@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: shravan kumar <shravan.chippa@microchip.com>,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 2/2] dts: riscv: microchip: add initial DT for Motor
 Control Kit
Message-ID: <20261215-charting-pedicure-161617a3bd90@spud>
References: <20261215103242.1039298-1-shravan.chippa@microchip.com>
 <20261215103242.1039298-3-shravan.chippa@microchip.com>
 <sashiko-outbox-270401@kernel.org>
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
	protocol="application/pgp-signature"; boundary="iKPsVSdnvP7WES0K"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-270401@kernel.org>

--iKPsVSdnvP7WES0K
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 10:41:45AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] riscv: dts: microchip: deprecated LED label causes color to
>   be ignored
> - [Low] riscv: dts: microchip: deprecated #address-cells/#size-cells on
>   flash@0
> - [Low] riscv: dts: microchip: redundant status okay and mpfs.dtsi
>   properties
> - [Low] riscv: dts: microchip: mpfs-motor-control-kit.dtb unsorted in
>   Makefile
> - [Low] riscv: dts: microchip: DTS override/property ordering and EOF
>   blank lines

Additionally,
Applying: dt-bindings: riscv: microchip: document Motor Control Kit
Applying: dts: riscv: microchip: add initial DT for Motor Control Kit
/stuff/linux/.git/rebase-apply/patch:89: new blank line at EOF.
+
/stuff/linux/.git/rebase-apply/patch:219: new blank line at EOF.
+
warning: 2 lines add whitespace errors.

Thanks,
Conor.

--iKPsVSdnvP7WES0K
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGW5AAKCRB4tDGHoIJi
0rtyAQCyyGBnwhdcMg3G7GgpHDqOZGToGO9KkThQQpjr475r8QD8CgrNzV4tPqUs
RKH1no43vTz3rsiZMdP/3+Gm3k6Iewg=
=6bdN
-----END PGP SIGNATURE-----

--iKPsVSdnvP7WES0K--
