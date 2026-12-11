Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010947;
	b=Yi3A5DMiNLvr15Yf2cnEVEPGsSUlWAMmnPk4pPYWh2oX9QQ8PO7zZif1gLw1ekJNn3MS
	 Eb5YI1tun5JR1AB2SF29BKo10Bs9jOQhzZnrjvOe1AMftUB8S1jbp5hRJM4+lKASo/DpY
	 UWlck0CDBpujJt6hvIG1eApFyswv9HhwMfapjep/VTpZhVaH7cj3x4JgEbutSJP7Nn66d
	 M/N+VvDiurwwgwZA1Ws34z2aYVnEvnvDJuHgoEdCTBo/UOInNEslOxM/U3kD4OHHiqOPc
	 UgoZt20YTfr4xm9WZ/f2mggkq5kqUgeDAElK3u36YSWMCZEDvzgJxkyJKD3OmEY3rMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010947;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A1AvzgvoPIL31cHNtwlTQ6GvdITIi4nYGcMtwp9BOKQ=;
	b=j48aXIIDs2L55gQg9lXG5MD+znFXVW7xbBwgPKW/hm/5OL7U6v3sOObAbe62s6dc58Co
	 FHGiO56xrB9CN2vJ2oeJ1ud14uKswJk1gDxzGNI/nqGziNd5GTezmQ3+4zRPCoc1/R4x9
	 kcXUhu6YlRHKenoWkZRhO+LhJ13fcWvhTKTVVuJnv7WpEe3QiExmQ1BQZli+z3OCuNN+o
	 HsVWwIagOedKdfP/jYEFcHDR0Qg0yAEV+q9zYsDbu+m1WPNE9tQofScLlIXRmI+qVQsFw
	 EFDvWw6rNcaaPo8DROJxhl5v5kr6bl//ZS1J8QJEN3nr5zkj5iclMGcFOJpAyYqzvIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DS17dogS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFD2606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 17:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DS17dogS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36451F01563;
	Fri, 11 Dec 2026 17:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010947;
	bh=A1AvzgvoPIL31cHNtwlTQ6GvdITIi4nYGcMtwp9BOKQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DS17dogSd34XXXcuff/Gt+tui1ubOMj7qBBNSb3v+yYyJeQ1hgrNCuy+RpaRZ8ZoT
	 ApJSMOiduibK4ygGgSE5Bm8QSOP5t0PArrzcYVhTbIF+vainmAvfyo+6p77FuB0ZAi
	 Xb7KBoYuOF3NBcofacpw+SLosJeh4t9zxFrA4542kTEDX0pblY6NWEC7UXV5vVTGeW
	 wAU6DIsUwStQfYWp5Wj1YvBZs7aC7uG7jrHlokW39O9dHGqsdaRZW2LIxqtzO7ynee
	 ev6fKWfh76Qo/+YfNCS315T4JPbLuX/pbX/hetQofVVRye0BISPYqA5ZVKV7D+rUOr
	 Q0v2aHGNpEsiA==
Date: Fri, 11 Dec 2026 17:42:25 +0000
From: Harry Yoo <harry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kernel-team@meta.com, Sang-Heon Jeon <ekffu200098@gmail.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Michal Hocko <mhocko@suse.com>, Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
Message-ID: <axwywTIDfWqBZ7cy@thinkstation>
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
 <sashiko-outbox-264122@kernel.org>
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
In-Reply-To: <sashiko-outbox-264122@kernel.org>

On Fri, Dec 11, 2026 at 05:28:14PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: kvrealloc_node_align_noprof() drops kasan_check_byte() on
>   fallback path
> --
> 
> commit 2a320e25555f1a5a94d9c8f6e4c6ad16b610d9a8
> Author: Sang-Heon Jeon <ekffu200098@gmail.com>
> 
> mm/slub: copy only the requested size in kvrealloc()
> 
> This commit changes kvrealloc_node_align_noprof() to determine the old
> allocation size with page_size() or get_orig_size() instead of ksize()
> when falling back to __kvmalloc_node_noprof(), so only the originally
> requested bytes are copied.
> 
> > diff --git a/mm/slub.c b/mm/slub.c
> > index d4a5985e8356d..e27a3f00a2951 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
> >  		if (!n)
> >  			return NULL;
> >  
> > -		if (p) {
> > +		if (!ZERO_OR_NULL_PTR(p)) {
> > +			struct page *page = virt_to_page(p);
> > +			struct slab *slab = virt_to_slab(p);
> > +			size_t old_size;
> > +
> > +			if (!slab)
> > +				old_size = page_size(page);
> > +			else
> > +				old_size = get_orig_size(slab->slab_cache, (void *)p);
> > +
> >  			/* We already know that `p` is not a vmalloc address. */
> >  			kasan_disable_current();
> > -			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> > +			memcpy(n, kasan_reset_tag(p), min(size, old_size));
> >  			kasan_enable_current();
> >  
> >  			kfree(p);
> 
> [Severity: Low]
> Does replacing ksize(p) here drop the kasan_check_byte(p) guard on the
> fallback path?

Yes.

> When CONFIG_KASAN is enabled and a freed or invalid pointer p is passed to
> kvrealloc(), __do_krealloc() fails kasan_check_byte(p) and returns NULL.

Yes, krealloc does this and kvrealloc doesn't.

> kvrealloc_node_align_noprof() treats that NULL as an allocation failure
> and falls through to __kvmalloc_node_noprof().

Good point.

> Previously, ksize(p) checked kasan_check_byte(p) before reading page or
> slab metadata and returned 0, so memcpy() copied nothing.  Without it,
> this path reads stale metadata and, under kasan_disable_current() and
> kasan_reset_tag(p), copies freed or reallocated memory into n.

I don't think it's particularly useful to address in this patch as it
requires KASAN and e.g. double free to reach this. And not copying
anything in kvrealloc is not going to be fine anyway.

So I think it's fine.

> Checking kasan_check_byte(p) and returning NULL before falling back to
> __kvmalloc_node_noprof() when !ZERO_OR_NULL_PTR(p) and size is non-zero
> would keep KASAN use-after-free containment aligned with krealloc().

I believe Sang-Heon is looking into follow-up on this.

-- 
Cheers,
Harry / Hyeonggon
