Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421158;
	b=iyhaxlNnU/cj3tZOKAopOckQkio1SnsrR/jQULwaIaFkUGLZFldPGDP1Z3obVpD+DAgN
	 EOsRwxrogg+HRtXauJC1OSBCi6SKIVBMo7UoZwcwcCyAmyBvI8G3msVCDov1l5kPxpTtB
	 mnEsXXOX7nSwRTeUOGPaBVVjj96GfdnYMbeVFoqa8t3l16GAmewJJ4bgyR/T0agaDzXNZ
	 PBgbppLjeHzkAXrBSjZBqj9UIrxsADZnZcimq9sDScoquWnHsfftazSynoPQVOSxggXCo
	 5yzRjIBKUZ+yCekDtzixv7c4daftoRiwyGp54tsuLAIBVen0tKsmmYRk/cjnr16Kt5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421158;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nEAAs9YLeu2fpMv4KDwg2bHKpkeKmucAjIeu7oP4z/w=;
	b=Z+gMEL1qpsRbpaaWP0rMn4liIPp/XQUSH2FYgjhMuJf0ZdKZnHWsBQkQzC3SCTfbr0Ej
	 OzfujP3SxXacLG2Q6qRZHIZHJyMTPjaFPPY1mhykv01wvwjsp/m23Xr3ApvYq+pxJvyq4
	 uRvhapGYyXk700NQY3jn3HDDiWsa1ZXdCpuP3YOjwzqvY/QLwlRmdPzp6fo9JRKwL0LH7
	 nYHnhggZrA9xfVwlhPlpjcR4mEakwbGaYm9apbqz6U4RJ/I2RD9dsWNvAHyRCH9FWZC1t
	 v1cCOo9Zy2tDRIvqzfWMpPflaAeqyrpmJYWY8RjdhGAo7kKkKmCodRmgMpKCZra3+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWaSstzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7B5606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 11:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWaSstzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EEE61F00936;
	Wed, 16 Dec 2026 11:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421158;
	bh=nEAAs9YLeu2fpMv4KDwg2bHKpkeKmucAjIeu7oP4z/w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SWaSstzjAao8X023afeJFQqW+4UmEni/hZ1F4W737LFyiNzYSjcKPIKTlx44cc8Db
	 Dd2vEI3BFcflX/yRf2GzT5Bntrr9jxU0TM/yQi2aw4Q3TLR0CtX2PZWxPUVTwQX2mY
	 DJJ3bUVyRGE9Y2A0X5zpHoRSNFsRcvLgVcklrTnnxZAJ6Y1bZQXRkaCU92EWrDr1lI
	 UVuM0Os5KyuF6FgXylpB8m7V/QGwMIbELTcobuSQDi2Rpg2ERd5wB06F33pnXqocWk
	 /NubYUjKdNvBO76XzPIOqaxW56JhQfxyUJEAdXqB35knBtCiQT4hSdU7GHHsn5DzFS
	 +0Y95jTewYrdA==
Date: Wed, 16 Dec 2026 11:39:12 +0000
From: Lee Jones <lee@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: sashiko-bot@kernel.org, Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>, linux-mtd@lists.infradead.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage
 buffer for larger chips
Message-ID: <20261216113912.GL87716@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
 <20261210120417.2190495-11-lee@kernel.org>
 <sashiko-outbox-261033@kernel.org>
 <87pkv2fqeg.fsf@bootlin.com>
 <20261216091508.GK87716@kernel.org>
 <875wwtft61.fsf@bootlin.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <875wwtft61.fsf@bootlin.com>

On Wed, 16 Dec 2026, Miquel Raynal wrote:

> 
> >> >  *** DEADLOCK ***
> >> >
> >> > CPU0: ma35_nand_hwecc_init() -> devm_krealloc(..., GFP_KERNEL)
> >> > CPU1: pageout() -> swap_writeout() -> ... -> mtd_queue_rq() ->
> >> >       mtdswap_write_block() -> mtd_write() -> nand_get_device()
> >> >
> >> > This triggers a lockdep circular dependency warning, and can deadlock if
> >> > reclaim writes to an already-registered sibling chip while another chip
> >> > is being probed under memory pressure.
> >> >
> >> > Using GFP_NOIO for devm_krealloc() avoids entering reclaim I/O under
> >> > nand->controller.lock.
> >> 
> >> This deadlock can only happen during probe, after first chip has
> >> registered and before second chip is registered (tight window) in cases
> >> where that second chip would be bigger, with an mtdswap configuration
> >> already set in this short time frame, under heavy memory pressure.
> >> 
> >> Said otherwise: not practically reachable.
> >> 
> >> One may want to clear that lockdep warning though, but I'll take the
> >> patch nevertheless.
> >
> > Thank you Miquèl.
> 
> I actually faced the same issue in my Cadence fixes series. The locking
> approach proposed by the LLMs (in my case as well) is the wrong one. The
> good way to handle this situation is to mimic what other drivers do,
> like the sunxi driver: register all the chips at once after they have
> all been scanned. This way we no longer have any race with chips
> starting to being used while controller-wide ressources (such as this
> buffer) are being modified. No need for the controller lock for that.
> 
> If you don't mind, I implemented this approach both for the Cadence and
> the Nuvoton drivers in my series, so I will drop patch 10/10 from this
> series and apply the other approach instead. I believe it's a better
> appproach which also prevents these (unreachable) lockdep warnings.

Sure.  No problem.

-- 
Lee Jones
