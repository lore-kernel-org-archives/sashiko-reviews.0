Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990979;
	b=P552Ukfx+lXBu6glTvImnd5jkO2JIlM7runqniMgRN4dNXMdRHPAoF0v6gOYwTuEezoo
	 VwyKyrMcKsy9ck1shk7dSa9DYVt1YNaXWS5ofsMid0ITDXKVZyEIDDh3VdhH7UTGWEmCg
	 glBdI8Wk6JTVc6GuMZk/0g8e4khwS8L6VjGJQqGcZDr/1M2qeFR04Cu9tdvff2F0LGZOB
	 PCG0/JYKqypRJGNL4zrRr8d9HNkFJIb2xLTMoKD5VaXp0xcaVrfkhPmCI//2AeUpR+IXe
	 owdtgT8Dc0CyXXMugFeQe2UTC6ggyDRci4fHQViQaKghz5tIVY6sLKhNbXXlCFdSvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990979;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=VHmfWSGBZk+E9k3t12E3oWasWky1xCNxFVgJ3iEAU+o=;
	b=NslV4me1OOp6/oSFLS59SMNmp/z3V9ZX6gmJnOC+rIRrafBa33jKyGo2ig8d26tyDguy
	 kzf9ca3SxFBpORoMuLlTFZGXVTbH7QmvW4pGDac7XXZfudlznW6iCddGW6RfKEzy0h16I
	 hUnNYcMJQoX+mu2zjFVTYMCSkiEe6a6/M89DQdZw7j2YPMLj74vQ4gnhsaG0EWDSbZk/o
	 M1M7SlhyIbQiOlaB27wkCfiYC/TMltKUj6NMUZiWW3Hj/k1QnqExn1APB7nWuKW/dc9Hy
	 QaPnaswu4WOs9Aep/PG4LUuEgdHaItwT15/m2lK7FHQ5Kd4eXwKPlvbXJ8ZPkEwp5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="qe/5bfXj";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8912D606A329
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8912D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qe/5bfXj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A12AF1476;
	Fri, 11 Dec 2026 04:09:33 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 593C53F632;
	Fri, 11 Dec 2026 04:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796990976; bh=YjXjPgQP/SyIWZWJ9i0Lih8G6Jfv5qtr+qFhtLUda1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=qe/5bfXjkCKPtG1RP2h7crk+xuH51a7vtYA90Qu8Y6IiikeMhbjOn4TkEnHiLNMkK
	 WmDqtd7qFR84Q827MlrydNf8otXYMjN7/uzP00JqEgJsBgvYYW8yQMxVF7pb52mZgy
	 KLRN1ErQ9xww1ZiJXPmQBhF7FuPUxKeIqyDWNyc8=
Date: Fri, 11 Dec 2026 12:09:30 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>
Subject: Re: [PATCH v2 1/4] mm: gup: handle fault retries in __mm_populate()
Message-ID: <axvn-svUe8oGyRIU@e129823.arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
 <sashiko-outbox-262960@kernel.org>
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
In-Reply-To: <sashiko-outbox-262960@kernel.org>

On Fri, Dec 11, 2026 at 09:09:40AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: __mm_populate() drains LRU batches on every 1-page retry
> --
> 
> commit 7264aed69ec7da95b9655a8c5db717236d555331
> Author: Yeoreum Yun <yeoreum.yun@arm.com>
> 
> mm: gup: handle fault retries in __mm_populate()
> 
> This commit tracks when __get_user_pages() drops mmap_lock in
> __mm_populate() and retries a single page with FOLL_TRIED via a new
> __populate_vma_page_range() helper.
> 
> > diff --git a/mm/gup.c b/mm/gup.c
> > index 00e61a5aebcf7..077d2b7e71fc6 100644
> > --- a/mm/gup.c
> > +++ b/mm/gup.c
> 
> [ ... ]
> 
> > @@ -2050,16 +2063,31 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> >  		 * range with the first VMA. Also, skip undesirable VMA types.
> >  		 */
> >  		nend = min(end, vma->vm_end);
> > -		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT))
> > +		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT)) {
> > +			retry = false;
> >  			continue;
> > -		if (nstart < vma->vm_start)
> > +		}
> > +		if (nstart < vma->vm_start) {
> >  			nstart = vma->vm_start;
> > +			retry = false;
> > +		}
> >  		/*
> > -		 * Now fault in a range of pages. populate_vma_page_range()
> > +		 * Now fault in a range of pages. __populate_vma_page_range()
> >  		 * double checks the vma flags, so that it won't mlock pages
> >  		 * if the vma was already munlocked.
> > +		 *
> > +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> > +		 * the faulting page with FOLL_TRIED, so the fault handler
> > +		 * reports errors instead of making us retry forever.
> > +		 *
> > +		 * The VMA may have changed while mmap_lock was dropped.
> > +		 * This is acceptable since this function looks it up again
> > +		 * and populates the mappings currently covering the
> > +		 * requested range, rather than preserving the original VMA.
> >  		 */
> > -		ret = populate_vma_page_range(vma, nstart, nend, &locked);
> > +		populate_end = (retry) ? nstart + PAGE_SIZE : nend;
> > +		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, retry);
> > +		retry = !locked;
> 
> [Severity: Medium]
> Does clamping populate_end to a single page on retry cause
> __populate_vma_page_range() to drain per-CPU LRU and mlock folio batches
> after every single retried page?
> 
> When mlock() on swapped-out memory hits VM_FAULT_RETRY, the 1-page retry
> queues a single folio into mlock_fbatch, and __populate_vma_page_range()
> immediately flushes it via lru_add_drain().  That acquires lruvec->lru_lock
> with interrupts disabled for one folio instead of coalescing across the VMA.
> 
> The following loop iteration also re-enters __get_user_pages() for the rest
> of the same VMA while still holding mmap_read_lock(), repeating
> gup_vma_lookup() and check_vma_flags().
> 
> Hoisting lru_add_drain() out of __populate_vma_page_range() into
> populate_vma_page_range() and once at the end of __mm_populate(), similar
> to faultin_page_range(), would preserve batching across retries.

This seems fair enough and I think we don't need to call lru_add_drain()
per each VMA too.

I'll move lru_add_darin() out of __populate_vma_page_range() with
another patch.

Thanks!

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com?part=1

-- 
Sincerely,
Yeoreum Yun
