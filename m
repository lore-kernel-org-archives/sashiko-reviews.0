Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463149;
	b=yt+pWNSJrPe77s0ddraWV/+pxhpXKuxksaExbpBfUiJERkzQpasl64+2PzSAGFNEuX5F
	 45otoPMUi9j5gktWgIv9dYcoDITbZb4QaoxCCgOYMRXOcP8WUl6TqxxFM1JOi2uL1oKrg
	 xpACOsagShywji5GEuwOnlvKwPVIv8EQ6gQC7uH9QeF32PcYQtRwXbz0k8p+hWSDaP9RR
	 DEl0fA1kbWUchsYq622HuypAn1hEo0RumX7DDcfo1dJqTS/m+hv4MIuuD+eP/vxM7+xZj
	 vRHrNu/qpHkYSNz2fJDw9E50hr6HCSUQyeeZ36V0/pcSGdgrdfB94xjS2y/mXPtu79A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463149;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QwewsdetElTJaozHWinOtAxl4A3fHwacLSSt8rgwVmo=;
	b=wnWjsM3mTpBv0GnSxdSrgd/nNGidSKFn+Kgauhj7zriL6YtwJSmp/p6wwofLH70+Qvlr
	 41qkW08pnQ24U7LCu4tvc7XrC/GvLsta76Kc1JkrX50SeONMitTt3AgbuXDFZym4CzTN2
	 kd6TmNYOWt1/A79V4APHO6ufCa/mgDjHnk3vfz8jKhBsGo1hLBEbfbjGqFyjpYV1FKmPS
	 2+quh601f8LcgQP+xSLouJSlLEHFnvEC3ZzYLqkJTXKKapFwLtEi3KTw6gPh2hnemrH+1
	 PZ+AUV7bM1taRLJo+wchNvhLpxwg+O7mHHF17cSH+MuvjgOqEbslIbUiuTJ2JFmdhDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=hQ+NP7VV;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55324606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 13:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55324606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=hQ+NP7VV
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xiAQ6-00000005R9K-1O2Q
	for sashiko-reviews@lists.linux.dev;
	Mon, 28 Dec 2026 14:05:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=QwewsdetElTJaozHWinOtAxl4A3fHwacLSSt8rgwVmo=; t=1798463146; x=1799672746; 
	b=hQ+NP7VVbyEGjQ/CJUjAnoAJL4Ed3PQ8z2sif3aDk2763WHiJH8EUKz1VihBEnl+eMoLusxZEoH
	O0kO01MXvv9a/sO6gyls2XUK0SJ4iM4m08SCdG0fXt0xbwj1qmpYPM15RzbibWQez/rF4xUdgtJp+
	jzOY7/fuyk7VBnIHSIrbTnPIMGqEQ+N2rDM0zD7Iv8jrZmhGH9geBVhi+InYfsPp0yLIOUhrJAfMX
	EbHTcL9y5Q0MvIfJkt3Mi4yYuzLwijLrNvvp4PdIRpxE7/ICIVP6SP0iEHEqKFgYJiIp8rjqrHkom
	XLgcZQxQIRfgF7z1SxmWuSO5pGxQCwY8GDtw==;
Date: Mon, 28 Dec 2026 14:05:38 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Kevin
 Hilman <khilman@baylibre.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Subject: Re: [PATCH v2 09/11] ARM: OMAP2+: enable shared gpios
Message-ID: <20261228140538.5ef6d93d@kemnade.info>
In-Reply-To: <sashiko-outbox-290328@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
	<sashiko-outbox-290328@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 11:43:17 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] ARM: OMAP2+: HAVE_SHARED_GPIOS breaks Exynos regulator fwnode
>   GPIO lookups
> - [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS triggers can_sleep WARN_ON in
>   tlv320aic3x
> - [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS defers shared-GPIO consumers
>   without proxy
> --
> 
> commit 62b3746a5f8fad842636c0a7bbc81b9f2a70b24a
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> ARM: OMAP2+: enable shared gpios
> 
> This commit selects HAVE_SHARED_GPIOS for ARCH_OMAP4 so that OMAP4
> platforms can use the shared GPIO infrastructure for a shared reset pin.
> 
> > diff --git a/arch/arm/mach-omap2/Kconfig b/arch/arm/mach-omap2/Kconfig
> > index 79f8afe3a6bfa..c137e5e8f9caf 100644
> > --- a/arch/arm/mach-omap2/Kconfig
> > +++ b/arch/arm/mach-omap2/Kconfig
> > @@ -35,6 +35,7 @@ config ARCH_OMAP4
> >  	select ARM_GIC
> >  	select HAVE_ARM_SCU if SMP
> >  	select HAVE_ARM_TWD if SMP
> > +	select HAVE_SHARED_GPIOS
> >  	select OMAP_INTERCONNECT
> >  	select OMAP_INTERCONNECT_BARRIER
> >  	select PL310_ERRATA_588369 if CACHE_L2X0  
> 
> [Severity: High]
> Can selecting HAVE_SHARED_GPIOS break Exynos regulator GPIO lookups in
> multi_v7_defconfig builds?
> 
That is more itchier than I thought. Probably better to stick
CONFIG_RESET_GPIO to not create such mess. That perfectly works
for me, but does not honor the gpiolib-quirks for broken devicetrees out
there. Probably that needs to be fixed. My idea would be to solve that
issue separately and accept one non-working display for now. That is
still better that no working displays.

Regards,
Andreas
