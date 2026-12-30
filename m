Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653866;
	b=FoBVRIquIjlf+nY7k0ikfG+NKI/Imx7iOPFEqiE/Vo5jkmQ08lWkEsZ2NQdrEnF8iqLN
	 YZueCJEl+rDDxPm8AJj1JayQNOV/3xZ/Bj4wYDM5RlJer82VesQtNQ9XkM+HB8WH/PVkV
	 DTGow88H6iJ1FfqbrcwIFYY5kacaEeHipDqeaU7bY7Vv0LG/6c4Ld7T67F19V2xP8E136
	 ql2gYJVrlJ+wjWpfl9aSxU2laQ0+W3HYGjWqt99CiFToIPU9ClX6AzIVTLfcq/pxadOah
	 yqU48Ois4RWp/qT78FMvr8u0QEdLL3VTVocnXZeekZ5dKgaWJ6OaGZ7YELBvyQBJL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653866;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7qXypMa1xfCZ12Nn8hw53H3r4Q5+GFhzi4oJFhdqZtk=;
	b=oFr+jvAnwieTdZ6EsK77qyNZElG17MgBBBn4hch58D6AYp3RaTcLSZgQIBkhzp/+5X4T
	 X0KmDkCnoOzQaWqkjUs/oY7z3hYhjXr/WEYxl9l/pI4JqaT8g8jhT7f4ZKgGRgzuI5gP3
	 Dk4GQdK8zWBkLmhw0V7SeF29GCc0IBPn7zVcrtNzF1mQql0YyPoCLY4fRxRMqJ7KRtWGp
	 CXB6+WVQbOKdNDVjQlTDxqSa05+qSKOgzC8SeMtv0BIjGufO/lFRv5inH11MU5KqgiWEJ
	 k/WEfK6U3SQ9bjaJ4CPfDeof7+WSMsiyrpuxgaSgwkpEAalpu4nfywlkhcrzGy5zL6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gusYHx00;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4F1606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 18:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gusYHx00
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFFCF1F000CE;
	Wed, 30 Dec 2026 18:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653866;
	bh=7qXypMa1xfCZ12Nn8hw53H3r4Q5+GFhzi4oJFhdqZtk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gusYHx00yp+/Hd+jVqQA1jfkvxH3qm/C2W6GzCjhRrjLL9VdIKX+Pjiw6rdxTaLde
	 JSnZQU2Z+B/GFHl2wW/fmCoa3ZsmHdz3uLuxFHI0UMwYGv3dzg5eBEiT97Rt5bwqin
	 jAkmx986qc2ufzkSbqNdCK4p1NnKuMBHS4c2SJnn6ryRN8liANsyvWdFcZ2CIlLUTG
	 4bq92qGlLdhv/jt6EWyR21hBi/+8E/kgJWQnUzWe/R9YJdzPbhETFeuvDy9f905Yvr
	 WxHnAGaYK6LT5EUwaAyYYRfmN+7pVU0D8DstzkVbeLtUPg/UNFRIp8y+2QkTciJI6v
	 uOK3k+blMsNVw==
Date: Wed, 30 Dec 2026 10:04:24 -0800
From: Harry Yoo <harry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Kalesh Singh <kaleshsingh@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, android-mm@google.com, 
	android-kernel-team@google.com, Willy Huang <willyhuang@google.com>, 
	Martin Liu <liumartin@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, 
	Quentin Perret <qperret@google.com>, Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale
 free pointer
Message-ID: <azU6TZnUVsfCzXgR@kernel.org>
References: <20261222083919.1847464-1-kaleshsingh@google.com>
 <sashiko-outbox-285815@kernel.org>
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
In-Reply-To: <sashiko-outbox-285815@kernel.org>

On Wed, Dec 23, 2026 at 08:39:39AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/slub: unconditional __get_kernel_nofault() panics UML on
>   IRQ reentrancy
> --
> 
> commit bdc246960c2f0461c5ce0f31b157adf2b061703b
> Author: Kalesh Singh <kaleshsingh@google.com>
> 
> mm/slub: tolerate faults when reading a stale free pointer
> 
> This commit changes get_freepointer_safe() to always read the SLUB freelist
> pointer with __get_kernel_nofault() under pagefault_disable() instead of
> only when debug_pagealloc is enabled.  On a fault it returns NULL so the
> lockless fastpath cmpxchg fails cleanly.
> 
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 6cf4be5f9a69f..1d90f7e4c7437 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -616,15 +616,29 @@ __no_kmsan_checks
> >  static inline void *get_freepointer_safe(struct kmem_cache *s, void *object)
> >  {
> >  	unsigned long freepointer_addr;
> > -	freeptr_t p;
> > -
> > -	if (!debug_pagealloc_enabled_static())
> > -		return get_freepointer(s, object);
> > +	freeptr_t fp;
> >  
> >  	object = kasan_reset_tag(object);
> >  	freepointer_addr = (unsigned long)object + s->offset;
> > -	copy_from_kernel_nofault(&p, (freeptr_t *)freepointer_addr, sizeof(p));
> > -	return freelist_ptr_decode(s, p, freepointer_addr);
> > +
> > +	/*
> > +	 * The lockless fastpath calls this before its tid cmpxchg confirms
> > +	 * that the object is still at the head of the per-cpu freelist. If
> > +	 * the task was preempted after loading the object, the object may
> > +	 * have been allocated since, its slab freed and the page removed from
> > +	 * the linear map, e.g. by debug_pagealloc or memfd_secret(). The read
> > +	 * below then faults. That can only happen once the object has left
> > +	 * the freelist, so the cmpxchg will fail and the value returned here
> > +	 * is not used.
> > +	 */
> > +	pagefault_disable();
> > +	__get_kernel_nofault(&fp.v, (unsigned long *)freepointer_addr,
> > +			     unsigned long, fault);
> > +	pagefault_enable();
> 
> [Severity: Medium]
> Can unconditional __get_kernel_nofault() here panic User Mode Linux when an
> IRQ nests inside another nofault access?
> 
> On arch/um, __get_kernel_nofault() does not use an exception table.  It
> stores the recovery label in current->thread.segv_continue without saving
> any previous target and resets it to NULL on exit.  Because
> pagefault_disable() does not mask interrupts, an IRQ or softirq SLUB
> fastpath allocation can overwrite and clear the outer target:
> 
> copy_from_kernel_nofault()
>   pagefault_disable()
>   __get_kernel_nofault()
>     current->thread.segv_continue = label
>     <irq>
>       ... -> __slab_alloc_node()
>         get_freepointer_safe()
>           __get_kernel_nofault()
>             current->thread.segv_continue = inner_label
>             current->thread.segv_continue = NULL
>     *(type *)src  <-- faults, segv() panics
> 
> Previously debug_pagealloc_enabled_static() was always false on arch/um, so
> get_freepointer_safe() returned early via get_freepointer().  Now, if the
> outer access faults after the interrupt returns, segv() in
> arch/um/kernel/trap.c sees current->pagefault_disabled set with a NULL
> current->thread.segv_continue and panics with "Segfault without recovery
> target".
> 
> Either arch/um's __get_kernel_nofault() and __put_kernel_nofault() need to
> save and restore current->thread.segv_continue,

This looks like a separate problem to be addressed in UML.

Although this appears to be beyond the scope of the fix, we should not
introduce a new bug by fixing one. Kalsh, Could you please make sure we
avoid that?

> or get_freepointer_safe() should skip __get_kernel_nofault()

> on architectures where linear-map slab pages cannot be unmapped.

I don't think we have a good way to tell this in -stable kernels.

> [Severity: Medium]
> Does calling __get_kernel_nofault() here add two redundant SET_PSTATE_TCO
> writes to every lockless SLUB allocation on arm64 with
> CONFIG_KASAN_HW_TAGS?
> 
> get_freepointer_safe() already strips the pointer tag with
> kasan_reset_tag(object), leaving freepointer_addr with the 0xF match-all
> tag.  With TCR_TCMA1 enabled under CONFIG_KASAN_HW_TAGS, hardware never
> raises MTE tag faults on a match-all kernel address.
> 
> Arm64's __get_kernel_nofault() still wraps its load in
> __mte_enable_tco_async() and __mte_disable_tco_async(), which emit
> SET_PSTATE_TCO(1) and SET_PSTATE_TCO(0) in MTE async or asymmetric mode.
> Those two system-register writes run on every kmalloc() and
> kmem_cache_alloc() fastpath on arm64 MTE async/asymm kernels, adding
> avoidable overhead beyond the 4.5% cost measured without MTE.

Hmm. This could be relevant to newer Android phones with MTE.
But I don't have a good idea to avoid this without intrusive changes. 

-- 
Cheers,
Harry / Hyeonggon
