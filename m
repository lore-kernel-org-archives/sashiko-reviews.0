Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622196;
	b=Bn6+c/sm2Lv8z+0lFcSNwxFBVsfNFmBO10Vitpv49tYQhdMVP7jjayXj0QP3/+39WzQ2
	 q9qZtkHOEPFvrwSbVNZQEewcSu4tKVwAHO/GXFglKt0soMISqONQtMeNo2Cx+EEJnydm9
	 HWl70/grVTgPxON09Xm1VaklmVrDMEtgebDmkv3KtRrXZW7v9cKP9QN76FARpg0yTNOuW
	 J8rJzzbTfCjekX1Qj1XAtTpvBBbYNWSRBIbWKgGl06GtDQEcMOQQ+wGx6+o2r2rcfq2Y4
	 ZAN+B2lRN6zQ+7xo6zFhpyJ6SUJ7k7a3gN2mm+P5bee7WK/1dZQRY3NdSQqppB8w24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622196;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NyprY0yuCG/5++C97y8TzTw5Cl4jrSuiS90MaN2xJMY=;
	b=ZS7eF+6f+/B0AIzIWhtlC6DBgHtq+kAi9lK+SW7+wFj/6doactRabzVDkOMkoggXnoZ3
	 +TpQ228OKqSpI3FxW/Mm0LXfIYHlM6v9jx8KAULbukXD4wTWHbz5N7k8keNdNVkAdeTA6
	 C9n3N3atPOwtpKO/9PZ+k4v+e/iykjAAwAuMOjy2c5vSN8Np5Fy2qG+xYS/HPzZMuDKZz
	 Wm+pf7vK+lz+vGhTUEfa55XMhwuBnnPGWIbf9JH/C5qIYosRcZuaYN0NTmoRDrMcr3iyB
	 KfQoSJIxR7aFgzcM45KyFQpdA8j9HyjYP18xz/HZ9VJMOD55CgQzCUW6DkTZOIqWyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.52
Received: from lgeamrelo12.lge.com (lgeamrelo12.lge.com [156.147.23.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C50606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 05:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgemrelse7q.lge.com) (156.147.1.151)
	by 156.147.23.52 with ESMTP; 7 Dec 2026 14:43:07 +0900
X-Original-SENDERIP: 156.147.1.151
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.151 with ESMTP; 7 Dec 2026 14:43:07 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Mon, 7 Dec 2026 14:43:07 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>
Subject: Re: [PATCH v12 2/3] mm: swap: skip swap tiers above the memcg max
 tier
Message-ID: <axZHaxt6P6iM23vw@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-3-youngjun.park@lge.com>
 <sashiko-outbox-247384@kernel.org>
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
In-Reply-To: <sashiko-outbox-247384@kernel.org>

On Thu, Dec 03, 2026 at 08:48:44AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm: swap: broken percpu_swap_cluster handling in
>   swap_alloc_fast()
> - [Medium] mm: swap: unfiltered discard and -E2BIG return in
>   folio_alloc_swap()
> --

Thanks, Sashiko. Both findings are valid and will be fixed in v13.


....

> > +/*
> > + * Highest swap tier the memcg of @folio may allocate from. No limit
> > + * can be set yet.
> > + */
> > +static inline short swap_memcg_max_tier(struct folio *folio)
> > +{
> > +	return SWAP_TIER_MAX;
> > +}
> > +
> >  /*
> >   * Fast path try to get swap entries with specified order from current
> >   * CPU's swap entry pool (a cluster).
> > @@ -1456,7 +1465,12 @@ static bool swap_alloc_fast(struct folio *folio)
> >  	 */
> >  	si = this_cpu_read(percpu_swap_cluster.si[order]);
> >  	offset = this_cpu_read(percpu_swap_cluster.offset[order]);
> > -	if (!si || !offset || !get_swap_device_info(si))
> > +	if (!si || !offset)
> > +		return false;
> > +	/* The per-CPU cluster is shared by all memcgs, so skip it if limited. */
> > +	if (swap_memcg_max_tier(folio) != SWAP_TIER_MAX)
> > +		return false;
> > +	if (!get_swap_device_info(si))
> >  		return false;
> 
> [Severity: High]
> Does skipping swap_alloc_fast() whenever swap_memcg_max_tier(folio) !=
> SWAP_TIER_MAX cause every allocation on a SWP_SOLIDSTATE device to isolate
> a new cluster from si->free_clusters while still installing the lower-tier
> cluster into percpu_swap_cluster?
> 
> When swap_alloc_fast() returns false, swap_alloc_slow() calls
> cluster_alloc_swap_entry(si, folio).  On SWP_SOLIDSTATE devices,
> cluster_alloc_swap_entry() does not use si->global_cluster; it jumps to
> new_cluster: and pulls a fresh cluster from si->free_clusters via
> alloc_swap_scan_list() -> alloc_swap_scan_cluster():

This is a regression introduced by this patch. In v13, I will use the
percpu swap cluster when its device is within the memcg max tier
(swap_tier(si) <= max), and fall back to the slow path otherwise.


> mm/swapfile.c:alloc_swap_scan_cluster() {
> 	...
> out:
> 	relocate_cluster(si, ci);
> 	swap_cluster_unlock(ci);
> 	if (si->flags & SWP_SOLIDSTATE) {
> 		this_cpu_write(percpu_swap_cluster.offset[order], next);
> 		this_cpu_write(percpu_swap_cluster.si[order], si);
> 	} else {
> 		si->global_cluster->next[order] = next;
> 	}
> 	return found;
> }
> 
> After allocating a single folio, relocate_cluster() moves the cluster with
> its remaining free slots onto si->frag_clusters[order] and caches the rest
> of the cluster in percpu_swap_cluster.  Because a limited memcg never uses
> swap_alloc_fast(), its next allocation isolates yet another cluster from
> si->free_clusters instead of consuming the remaining 511 slots, draining
> si->free_clusters after 1/512th of the device is used and starving large
> folio allocations.  At the same time, an unlimited memcg running on the
> same CPU passes the check in swap_alloc_fast() and allocates from the
> lower-tier device left in percpu_swap_cluster.
> 
> >  
> >  	ci = swap_cluster_lock(si, offset);
> > @@ -1476,10 +1490,14 @@ static bool swap_alloc_fast(struct folio *folio)
> >  static void swap_alloc_slow(struct folio *folio)
> >  {
> >  	struct swap_info_struct *si, *next;
> > +	short max = swap_memcg_max_tier(folio);
> >  
> >  	spin_lock(&swap_avail_lock);
> >  start_over:
> >  	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
> > +		/* Skip tiers above the memcg limit. */
> > +		if (swap_tier(si) > max)
> > +			continue;
> >  		/* Rotate the device and switch to a new cluster */
> >  		plist_requeue(&si->avail_list, &swap_avail_head);
> >  		spin_unlock(&swap_avail_lock);
> 
> [Severity: Medium]
> When all swap devices with swap_tier(si) <= max are full while higher-tier
> devices still have free space or pending discards, how does
> folio_alloc_swap() handle the failed allocation?
> mm/swapfile.c:folio_alloc_swap() {
> 	...
> 	if (!order && unlikely(!folio_test_swapcache(folio))) {
> 		if (swap_sync_discard())
> 			goto again;
> 	}
> 	...
> failed:
> 	if (get_nr_swap_pages() <= 0)
> 		return -ENOSPC;
> 	if (mem_cgroup_get_folio_swap_margin(folio) <= 0)
> 		return -ENOMEM;
> 
> 	return order ? -E2BIG : -ENOMEM;
> }
> 
> For a large folio (order > 0), get_nr_swap_pages() is still positive
> because the higher-tier devices have free pages, so folio_alloc_swap()
> returns -E2BIG instead of -ENOMEM and causes shrink_folio_list() and
> shmem_writeout() to split the folio and retry order-0 allocations that
> also cannot use the higher tier.  For order-0 folios, swap_sync_discard()
> walks swap_active_head without checking swap_tier(si) <= max, so it
> synchronously discards clusters on disallowed higher-tier devices and
> loops back to again: even though swap_alloc_slow() will skip those
> devices.
> 

I missed this one. It is also a regression of this series. In v13,
swap_sync_discard() will honor the max tier, and folio_alloc_swap() will
avoid returning -E2BIG when no allowed tier is available
