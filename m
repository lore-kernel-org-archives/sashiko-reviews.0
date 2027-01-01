Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801496;
	b=qKTh0jCZBFeWWmZptBqxC8FhuqZ9XYYwq8sdAGltvXnM/pkkuMXBTaoC9WxgswMnpAYn
	 yS7OQ+ytd5AssfPPVCk0djRR/RD32ygJ9v6S5kQ7rR4imIk2f8ml+EtPvcUrbwMGRkz5D
	 cFsngcUnr/P64fLGq3O5YEe/xVJlY/rrD3PcCpxxe6Ou/wp9Qni7viHJNVgPqQZdLyrE9
	 BKEFWEhoy6SWZDE/SqdnqfHp2tVCy47dJE2r9NeXuVoLe8TW2RtyTTMpqRMod1kxD3l3+
	 +5DSrzd43FKaHJQ9TARqbG+mLfHCb7t1K2tQ11iCHugMm60714A7e2QOEGANosu18rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801496;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UkSQ2IS7/bDrVENdvWTDyzW6iTetDeq6JCiyjIpEoBw=;
	b=yM2A+mrMFLOMPVG+4UyOU2fFkE3TesyJthKeFJF1jqPLvwdjlpNoq7pL/vHtiWs6FAT4
	 0aQFgisK+A5H5TkwvQwG5AqblLW4EOngQgB4fp6aY+DrTkyJhtXNSkXEHt66aXZXS1+gd
	 g7R8pT+yuAsvWHwqPrzZEZDEAY/F+lOytOx1FAc8vR6CYThVpCp3FuMkpHqkZKxt5yWcY
	 W3ermCE+OkPLwkbMtuT91/etBoC43DNiT5lvWFwWzSluEjFgD3UZA7WdhwhvT4EYHsf3N
	 hXchSFBeOzifdYeAVdfsZwB3mY7Y50HZwIlmiocdgtKNDuHGtum4VmorECL/I4FQVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSBh6YQy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BDF606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 11:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSBh6YQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42FD1F000CA
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 11:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798801496;
	bh=UkSQ2IS7/bDrVENdvWTDyzW6iTetDeq6JCiyjIpEoBw=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=VSBh6YQy7ObVkYBafWNBSQiuxgWcIVawSfacL7wy3Af8tV48cR4/wLJldBvTJczUS
	 NDHauTRDBjxjOWJKWhCE329duR2PGn74Nwx/2t/Ayxujd9SewDZlgYqqrDH+H10uIq
	 QWgFQP+Rg+8V/hM8nF7emUww/b7rps0IxW7uEgY2WAEXFaVwoebMrB/KSQP+BQbZwE
	 +/JUFQoOZb9IIJHZGwJRtj7THFjJPouYPqywfU2OE/AXsPdFQ4oEb3k8fLtL1pxjxq
	 ZtXb1cXNkgntZ+QTkoySyuOFDkGj29PsbEVMlBn6y32pbTFXxaCgLlhizwFZrGJxza
	 voniI1viZK9ZA==
Date: Fri, 1 Jan 2027 13:04:52 +0200
From: Mike Rapoport <rppt@kernel.org>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 29/39] mempool: don't export mempool_free_bulk() to
 modules
Message-ID: <azeIVAC-0H8kLrSg@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
 <20261230-mm-drop-unused-exports-v1-29-2b0dde337b57@kernel.org>
 <sashiko-outbox-294217@kernel.org>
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
In-Reply-To: <sashiko-outbox-294217@kernel.org>

On Thu, Dec 31, 2026 at 07:49:04PM +0000, sashiko-bot@kernel.org wrote:
> > diff --git a/mm/mempool.c b/mm/mempool.c
> > index 6c9f89c3f48ed..0709bb227a91f 100644
> > --- a/mm/mempool.c
> > +++ b/mm/mempool.c
> > @@ -702,7 +702,6 @@ unsigned int mempool_free_bulk(struct mempool *pool, void **elems,
> >  
> >  	return freed;
> >  }
> > -EXPORT_SYMBOL_GPL(mempool_free_bulk);
> 
> [Severity: Low]
> Should EXPORT_SYMBOL_GPL(mempool_alloc_bulk_noprof) be removed as well?

Yep.

-- 
Sincerely yours,
Mike.
