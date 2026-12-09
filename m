Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843393;
	b=5nHX+K83qIZyhE51VV7JJ0kZWW/Y4vEXlG0fM7xGdYTKVwVXmWAbI0fhPzQC6GrygWPz
	 4isV0Nxi/xiCtpSLtCB3xhE2gjXaAka2IOfSFJScKjF7FWjLJ3p/FAIzm4i5e/0kUewQP
	 Q2O58y3+jc8ogft3dbtLE5PYrLvZ8YxJ15En3UfsAQDTdSMQ0X0g41cJEUMHiKs3CJMG2
	 hER2e99hdGH/mlscLf3GNgFTAvOyIgJD8wbSZk14AzCSqh7qrAxosKprnsruAySEjLAw3
	 7Hrh/oSrx6qaK6wHEWph7geozCsaeIz0diCPHZ/NI1Vv4ZsFQEs4VQ1faXJSkIcGEXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843393;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Kv5vuCrYEbyWh2+mRC5u4X51NnXZV3PZZ/8qIxKmAik=;
	b=qUKWscB/4WKi9JXM6vI9/3iXi10L1A+ip+X7N25ipO+tN6Q/cBml/d+Jp6Rbn03r73Fn
	 w1gmyI32zaPmnjmYyPh4FTKvugmHyKvkmvpjPcmqMrpmuN3x3qJqGeezc9eDORcLu2hUe
	 L+1mtz6wvj6kgVqxDe53/gWi0U0Wr0m5vMEL+QaeD2wlWNqERUTjjNfpyHq72Gmel0PNe
	 KyJ836/JFViUSCqIeQTGKl7em57YeaLyutZjRYpMRhkdcNEnRvtNahDKDu/F2CvKxN468
	 d6XZ60gYljZV/viGdogp8m7DFRQRuGEm+TciN8tfIT8tH0r3p5Py5S/a1j7wgwp1ULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4c5ZQrk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E19606A336;
	Wed,  9 Dec 2026 19:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4c5ZQrk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2CB1F0092B;
	Wed,  9 Dec 2026 19:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843393;
	bh=Kv5vuCrYEbyWh2+mRC5u4X51NnXZV3PZZ/8qIxKmAik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R4c5ZQrk4CYp10WVVFDGpjwtHwT04vJ85RvEckb0jP2I7Jiac58o2QRnsAFL6YsPA
	 FTWEg3M2HKAZ2YrhgKxoNNBvDHGtsLhVPCRDh5o6j30Ll6KlhhafS0bdexjC1i/YIv
	 lIPa6sfwwi0h0dQ8SW4pA/4hvHlnk+VCEQGcY+TlJl6b8l9HLEljnclOMUjAerdC6V
	 kDLjHhVAAsrD/QPzXGp29EvAzQq4/egIz4HEUAoVSiGbiN2WHCm0ussDzv/o+FCVuX
	 iKnLyM2+Qds1rQtXjPHs9lepLtygVZK7qixqndomAonfbyhW2VZUxUdBGy67ubS1FF
	 MAPE48locC5qA==
Date: Wed, 9 Dec 2026 13:09:47 -0600
From: Rob Herring <robh@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Disable switch nodes by
 default
Message-ID: <20261209190947.GB3758839-robh@kernel.org>
References: <20261208234541.2804592-1-robh@kernel.org>
 <sashiko-outbox-257691@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-257691@kernel.org>

On Tue, Dec 08, 2026 at 11:51:06PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: microchip: missing Fixes trailer for commit
>   d0f482bb06f9
> --
> 
> commit 6d8fa969c6dd6f74255bb09b893d0d89cfbd6584
> Author: Rob Herring (Arm) <robh@kernel.org>
> 
> > arm64: dts: microchip: sparx5: Disable switch nodes by default
> >
> > The SoC switch node is incomplete as it is missing an "ethernet-ports" child
> > node which is required. The node is added by the board level .dtsi files.
> > Fix the issue by disabling the node by default as disabled nodes don't have
> > to be complete.
> >
> > Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> 
> [Severity: Low]
> This fixes the incomplete SoC switch node introduced enabled by default
> (which lacks ethernet-ports on boards like sparx5_pcb125.dts).  Should
> this include:
> 
>   Fixes: d0f482bb06f9 ("arm64: dts: sparx5: Add the Sparx5 switch node")

Not really needed. Nothing was broken and this only fixes warnings.

Rob
