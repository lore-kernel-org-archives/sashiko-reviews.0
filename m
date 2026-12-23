Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044686;
	b=Gshv0gD+3AQYEX1q0hql6IHwqhnoH0WoquYLNP5/lQa0a4ms6wJqBvgIJ3ssCCKLjoBn
	 m4Svtlxk3F91Cpkg7qStad1MSnHvqiG+HRWqhH0asVMH/eDZAaKCoiXnRyV8FiQ2RgMGm
	 ApD1yexx6dGc7YgFHgLRT724rO9DF4w1HQgoLEyEgHM3GJP8C7zHnqfBtQ5oW5IdonmGh
	 Ep3vMUL5X1z0O8Flc7DUBlkUXbm/gByTMCpyCaq3FvO4oAI9gufG0H9dR3uOk7U2sf/QC
	 1ALhvj60a73I39GBD2SeTJRI6hEmsjdZ4F45nhzL8J2ZTZM8WGTmRZvHh9rX5SjipNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044686;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TVkDpwDXSf7xc7edLZpuhMw29N00Dh0d12eA9vZWkdg=;
	b=mXgS4H3Rnbe3ux39Q2KYs4RSBdmhQWIgRbhXPP23TPalRCnU9s5mxwec4Mqi19h7NbbR
	 9poDo2++LZyctSFwEi/sOD0s3MX4Clyptnfty9mWLeGLX9x6AftBD8oeegkzu9W2pZk4Q
	 qPh36UggrzQutWCEnVGJ5PaDb2tTqfKOs5jdhGY6R9CLUMKd3zn6W2/BLOcu5Ut89SqWZ
	 dUensAcHN7x6bnvp25WehZnnW448Fi0e5ubJXc/Sy48xCGmYIk1kbeE/3f9kjcw2MPQvd
	 XKNZ0ZBePUVbqw6cOgcRiZNlzb2CXAHAmG0/kwgO1hFW7uNhynYECGX94n3LZ+3wXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tQaYdf9u;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60CAE606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 16:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tQaYdf9u
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AD267150C;
	Wed, 23 Dec 2026 08:51:21 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 23B8A3F628;
	Wed, 23 Dec 2026 08:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798044684; bh=QskxH/VTZBApu3NgCHXZ6UPJdLOVgdMpl1eMJ3AiLcg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tQaYdf9u4pBqDRyKUvAIqBWq2l1XI8ZwbFjFKtSq0eil8BueC4ttNUwB6Fit2Gzt6
	 KcG0DNjJRmQOGsTJDHmMK3osWDPF7JMK8X6FmsaczrCNjUg4zh6rJSXiCJa59aElvI
	 hiP41PlT49+TT5SOXIW43s/1dlgQfYdP4+0YiPxs=
Date: Wed, 23 Dec 2026 16:51:20 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH 5/5] mm: kmemleak: track partial frees until the scanning
 has stopped
Message-ID: <ayv8CIZteDIUUo9R@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
 <20261222161059.2390225-6-catalin.marinas@arm.com>
 <sashiko-outbox-286365@kernel.org>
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
In-Reply-To: <sashiko-outbox-286365@kernel.org>

On Wed, Dec 23, 2026 at 04:11:52PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: kmemleak: delete_object_part() allocates split objects when
>   disabled
> --
> 
> commit 57e5fd06d321efe190e1f60061aaafccad5bd3e1
> Author: Catalin Marinas <catalin.marinas@arm.com>
> 
> mm: kmemleak: track partial frees until the scanning has stopped
> 
> This commit switches kmemleak_free_part() and kmemleak_free_part_phys()
> to check kmemleak_free_enabled and updates delete_object_part() to
> remove the original object even if allocating metadata for the remaining
> parts fails.
> 
> > diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> > index d04372931f3a1..a85c8697de871 100644
> > --- a/mm/kmemleak.c
> > +++ b/mm/kmemleak.c
> > @@ -922,13 +922,12 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
> >  	kmemleak_addr_t start, end;
> >  	unsigned long flags;
> >  
> > +	/*
> > +	 * Kmemleak is disabled if these fail but the original object must still
> > +	 * be removed as a scan in progress may access the memory being freed.
> > +	 */
> >  	object_l = __alloc_object(GFP_KERNEL);
> > -	if (!object_l)
> > -		return;
> > -
> >  	object_r = __alloc_object(GFP_KERNEL);
> > -	if (!object_r)
> > -		goto out;
> >  
> >  	raw_spin_lock_irqsave(&kmemleak_lock, flags);
> >  	object = __find_and_remove_object(ptr, 1, objflags);
> > @@ -942,11 +941,11 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
> >  	ptr = object_tree_addr(ptr, objflags);
> >  	start = object_tree_addr(object->pointer, objflags);
> >  	end = start + object->size;
> > -	if ((ptr > start) &&
> > +	if (object_l && ptr > start &&
> >  	    !__link_object(object_l, object->pointer, ptr - start,
> >  			   object->min_count, objflags))
> >  		object_l = NULL;
> > -	if ((ptr + size < end) &&
> > +	if (object_r && ptr + size < end &&
> >  	    !__link_object(object_r, ptr + size, end - ptr - size,
> >  			   object->min_count, objflags))
> >  		object_r = NULL;
> 
> [Severity: Low]
> Should delete_object_part() skip allocating and linking split objects once
> kmemleak_enabled is cleared?

Yes, we could, but not worth it. This is a very unlikely case of
vrealloc() racing with kmemleak disabling. We also pass
gfp_nested_mask() which reduces the reclaim cost.

For the vrealloc() case we could just reuse the existing kmemleak_object
as we are removing the tail. But that's for a later optimisation.

-- 
Catalin
