Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352999;
	b=NicafcoNeEDljSGcnJJoaj9+dZQi6IXO7TspoiJpwEFeF1czoDhFM4NOTGyoChvqgype
	 PRTN4NdsTOuCqwkcxv77HYaCt1+TO9D7MUwlYj9BsnK/GtAsG/8r4Jeog3SLugDtfupLL
	 Gr/GUkYfVdTWoeRYzNIaZbVWLpp1hMZml6yk1Tn6cpk2hHBYmQo8HWsCjCGKZ4UjbyZZQ
	 iMFkm8EvoE1s5GgWmSjtw5hCgF9Dr5g1n130cOEHEr47FgDqMx/XPcpncyPi50WPkssj9
	 XCV1Vb9bZ8yDLs7EvMW7gfmNBKGJsnubT+aj8f7Y7gUc9UwYVNcUsGjIFXZJ2nxOxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352999;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1IUNxR1mxt4GD7pPE/rGN4XZhkJkzNLYE1oCGQCsPOU=;
	b=G0MUP7Fl4/orkR0CMkcV4C3GdYoKq7rE3C9cSUSPGd/mGABHY/w5SrBYihhXzO7WYzHA
	 Dr2C5jhqfY7qcOsuwI1XTT8i9+YBQu3uTBLi3fHDVRzkdKNwej5Ui5NF2vq1JPXy0tqgf
	 Iqfz7nkWLfIEk1Cqi7kaZuIr70BnedjgsV3d6d+V5HS1VX9LlCp1U8vsac9Rbi+YlNaGJ
	 jyTyLn//PI5bEiqT+rVlfiGpTxAWnHcEmVXtzjTIkVrRm/hW7K6EbAZKWPNyhFvKoD83s
	 3nSaH+B9Djj+MmMSMOREYCXiCMtsm9hxDtPIusCuCAg33zy46GETLucqarabGGtB8rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N8BpM2KH;
	arc=none smtp.remote-ip=91.218.175.112
Received: from mta0.migadu.com (out-112.mta0.migadu.com [91.218.175.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E51606A322
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E51606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N8BpM2KH
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=zyXMMvpNw8N9jcfXUyKhRluTY61tkDWmWX+qsg/7IwU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797352996; v=1; x=1797957796;
 b=N8BpM2KHGTFAzIa8Xj24uLWVHKoGrLlHacEKJiOZm2BqAs6iR1QyRsVjHrC0n05W0tfffKm4
 EVtSw9Jd3CGslm8+a1de0Q0LzTvBu4ugl/kT9U6NG7CDxilMb9jgSW80T35ov4Gp2r+XmaTgESh
 kPEIzfOgHzVTNwU31uD4LHjM=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id fc7784fe9687c164;
	Tue, 15 Dec 2026 16:43:16 +0000
X-Mizu-Trace-ID: fc7784fe9687c164
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 08:43:13 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <ayFtdREbk3S8tmlJ@linux.dev>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-270785@kernel.org>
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
In-Reply-To: <sashiko-outbox-270785@kernel.org>

On Tue, Dec 15, 2026 at 02:17:39PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: swap_cluster_populate() drops kswapd wakeups under
>   PF_MEMALLOC
> - [Low] mm: swap: missing Fixes trailer for swap_cluster_populate() bug
>   fix
> --
> 
> commit 0b9629062542401e122a1ce0703d3cc1eddb60e1
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> > mm, swap: don't retry swap table allocation from reclaim context
> >
> > When swap_cluster_populate() can't allocate a swap table atomically, it
> > drops the cluster locks and retries with GFP_KERNEL. Every caller of
> > shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> > apart from waking kswapd, the retry can't do better than the atomic
> > attempt:
> > - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
> >   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> > - __alloc_pages_slowpath() gives up before direct reclaim and compaction
> >   when PF_MEMALLOC is set, to avoid reclaim recursion.
> >
> > In theory, another task (e.g. kswapd) can free pages in the meantime,
> > which would let the second attempt succeed. But in a VM with
> > vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> > succeeded.
> >
> > Skip the retry under PF_MEMALLOC and put the cluster back on the free
> > list, as the existing failure path does. Callers outside of reclaim are
> > left unchanged and keep the fallback.
> >
> > Previously, the futile second attempt was made without __GFP_NOWARN,
> > and at Meta this led to O(100k) warnings per day across the fleet.
> >
> > Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> [Severity: Low]
> This fixes spurious page allocation failure warnings introduced when
> dynamic swap table allocation was added.  Should this include:
> 
>   Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
> 
> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index bad1e45878cc6..759bb5746aa11 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> 
> [ ... ]
> 
> > @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
> >  					      __GFP_NOWARN, true))
> >  		return ci;
> >  
> > +	/*
> > +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> > +	 * watermark as the atomic attempt, so it is unlikely to do better.
> > +	 */
> > +	if (current->flags & PF_MEMALLOC) {
> > +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> > +		spin_unlock(&ci->lock);
> > +		return NULL;
> > +	}
> 
> [Severity: Medium]
> Does skipping the GFP_KERNEL retry under PF_MEMALLOC drop kswapd wakeups
> during reclaim?
> 
> The atomic swap_cluster_alloc_table() call omits __GFP_KSWAPD_RECLAIM, so
> previously the GFP_KERNEL fallback was what called wake_all_kswapds() in
> __alloc_pages_slowpath() before bailing out on PF_MEMALLOC.
> 
> Reclaim paths such as try_to_free_mem_cgroup_pages() enter
> shrink_folio_list() with PF_MEMALLOC set without waking kswapd themselves.
> Under vm.defrag_mode=1, when free movable base pages stay above WMARK_HIGH
> but whole free pageblocks are exhausted, kswapd and kcompactd stay asleep.
> 
> Repeated swap_cluster_populate() failures in folio_alloc_swap() then force
> THP splits (-E2BIG) or fail order-0 swapout (-ENOMEM), which can cause
> premature cgroup OOM kills despite free swap space.
> 
> Passing __GFP_KSWAPD_RECLAIM (for example GFP_ATOMIC | __GFP_NOMEMALLOC |
> __GFP_NOWARN) in the atomic attempt would preserve kswapd wakeups under
> the held cluster locks.

I think this is valid i.e. skipping wakeup of kswapd, particularly on
vm.defrag_mode=1 hosts. Also its suggestion to change the first allocation to
use GFP_ATOMIC seems like the right thing to do. Though page and slab allocator
has moved away from "lack of kswapd-wakup gfp flag means no spinning" model but
I don't see any reason for the first allocation to skip kswapd wakeup.

