Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624401;
	b=KZJAeZf/ig1tWtnC8z8Rh+E8lA8SIJJ4YTQzcNUV4lxq/StR9vsQfGW/gOzt+xL+dpZ5
	 JT7izsWTHra2EVpKbPYB6nTLb6px++nY0/l6FHlQOPtAcwPg+UyDaBtglY7qy/e7v0xoV
	 tlHa8W5eQpkr5MqxL4E2zUuo9neYlILSOyXtH1ZaHOI2mmPBPpkH2bdFfU+9Ov5cTUVvk
	 cN1pxP7TpgNLZsZ8DHbm7PtvzMXkt/Fpi1OAZeQnRYd0ThS7DySRCXP2PoAwQgLsSP45u
	 tuNXGTaIBnLVHolc0GFQrlqa3DjCQrZelPM+XhAITEouClKynTmlR1gYxriiijtouTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624401;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=xnPNhMosUfd7zga6Ek7gzoEmqMJvdE/ISMwwrDmgNhs=;
	b=HNKByLs9TBc0WVAN2kStT27ZYT5tw/VhXCgq1LRHMHPYsCFyynTPTJ9+KxTUKn36fq+l
	 jhBkv6rfRdn+S5YGbfPR2WXya3wta3SL7O0xF88WQcxOKTaUQy1ZZsw1sS92mHbBX7jyx
	 ba/QkIOBrz9nZ3hXurL0JsQssGvzUtxX/iInfMXTapXn6hT/UIQRXtqfVo58nFcmDEPgI
	 oL6vNclzLgIP3b6ke2kJnDUaKlshKpL2yVWRJb/W2CoG+Qq/prOjw3huDZiMgl7vtSV86
	 eCzzLutC93q7Wi8nm3Vredbt/2dibYWDmcXiTequ0leCOL7s5vCXBEUa9EXI8GYMlTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.52
Received: from lgeamrelo12.lge.com (lgeamrelo12.lge.com [156.147.23.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FA5606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 06:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgeamrelo04.lge.com) (156.147.1.127)
	by 156.147.23.52 with ESMTP; 7 Dec 2026 15:19:56 +0900
X-Original-SENDERIP: 156.147.1.127
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.127 with ESMTP; 7 Dec 2026 15:19:56 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Mon, 7 Dec 2026 15:19:56 +0900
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
Subject: Re: [PATCH v12 3/3] mm: swap: add debugfs to set memcg max swap tier
Message-ID: <axZQDBbnxZ4orcnT@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-4-youngjun.park@lge.com>
 <sashiko-outbox-247385@kernel.org>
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
In-Reply-To: <sashiko-outbox-247385@kernel.org>

On Thu, Dec 03, 2026 at 08:48:45AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] mm: swap: tier limits break percpu_swap_cluster and exhaust
>   free clusters
> - [Medium] mm: swap: cgroup_get_e_css() resolves disabled memcg to
>   ancestor
> - [Medium] mm: swap: folio_alloc_swap() ignores memcg tier limit on
>   fallback paths
> - [Low] mm: swap: SWAP_TIER_MAX sentinel collides with valid priority
>   32767
> --

All are valid. somthing are redundant from 2/3 review.

> commit 2d5665a5aba7f63f5075e6bf592fe86a3b0bdc09
> Author: Youngjun Park <youngjun.park@lge.com>
> 
> mm: swap: add debugfs to set memcg max swap tier
> 
> This commit adds /sys/kernel/debug/swap/memcg_tiers to configure a per-memcg
> maximum swap tier (priority) and enforces the effective hierarchical limit in
> swap_memcg_max_tier().
> 
> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index d30ee41f82176..6acf177cb2dfc 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> [ ... ]
> > @@ -1439,14 +1441,219 @@ static inline short swap_tier(struct swap_info_struct *si)
> [ ... ]
> > +/* Highest swap tier the memcg of @folio may allocate from. */
> > +static short swap_memcg_max_tier(struct folio *folio)
> > +{
> > +	struct mem_cgroup *memcg;
> > +	struct memcg_swap_prio *r;
> > +	short max = SWAP_TIER_MAX;
> > +
> > +	if (mem_cgroup_disabled())
> > +		return max;
> > +
> > +	rcu_read_lock();
> > +	if (list_empty(&memcg_prio_list))
> > +		goto out;
> > +
> > +	for (memcg = folio_memcg(folio); memcg;
> > +	     memcg = parent_mem_cgroup(memcg)) {
> > +		r = memcg_prio_find(mem_cgroup_id(memcg));
> > +		if (!r)
> > +			continue;
> > +		max = min_t(short, max, r->max);
> > +	}
> > +out:
> > +	rcu_read_unlock();
> > +
> > +	return max;
> > +}
> 
> [Severity: High]
> When swap_memcg_max_tier() returns a limit below SWAP_TIER_MAX, how does
> swap allocation interact with percpu_swap_cluster on SWP_SOLIDSTATE
> devices?

Same as the 2/3 report. This is a regression of this series. In v13,
I will use the percpu swap cluster when its device is within the
memcg max tier.

> mm/swapfile.c:swap_alloc_fast() {
>     ...
> 	/* The per-CPU cluster is shared by all memcgs, so skip it if limited. */
> 	if (swap_memcg_max_tier(folio) != SWAP_TIER_MAX)
> 		return false;
>     ...
> }
> 
> Every swap allocation from a limited memcg skips swap_alloc_fast() even if
> percpu_swap_cluster.si[order] already satisfies the tier limit, falling back
> to swap_alloc_slow() -> cluster_alloc_swap_entry().  On SWP_SOLIDSTATE
> devices, cluster_alloc_swap_entry() isolates a fresh free cluster from
> si->free_clusters, allocates one folio, moves the cluster (with 511 free
> slots remaining) to si->frag_clusters[ci->order] in relocate_cluster(), and
> stores the next offset in percpu_swap_cluster.  Because the next allocation
> from the limited memcg skips swap_alloc_fast() again, it abandons that
> cluster and isolates another free cluster, draining all free clusters on the
> device at 1 folio per cluster (0.2% usage for order-0 pages) and causing
> large-folio swap allocations to fail with -E2BIG.
> 
> In addition, alloc_swap_scan_cluster() overwrites
> percpu_swap_cluster.si[order] with the lower-tier device, so subsequent
> allocations on the same CPU from unlimited memcgs pass the check in
> swap_alloc_fast() and allocate from the lower-tier device instead of the
> highest-priority tier.
> 
> > +
> > +static void memcg_prio_free(struct memcg_swap_prio *r)
> > +{
> > +	list_del_rcu(&r->node);
> > +	kfree_rcu(r, rcu);
> > +}
> > +
> > +static int memcg_prio_parse(const char *tok, short *val)
> > +{
> > +	if (!strcmp(tok, "max")) {
> > +		*val = SWAP_TIER_MAX;
> > +		return 0;
> > +	}
> > +
> > +	return kstrtos16(tok, 0, val);
> > +}
> [ ... ]
> > +/* Set (or remove, for SWAP_TIER_MAX) the max tier of memcg @id. */
> > +static int memcg_prio_set(u64 id, short max)
> > +{
> > +	struct memcg_swap_prio *r;
> > +	int ret = 0;
> > +
> > +	mutex_lock(&memcg_prio_lock);
> > +	r = memcg_prio_find(id);
> > +	if (max == SWAP_TIER_MAX) {
> > +		if (r)
> > +			memcg_prio_free(r);
> > +		else
> > +			ret = -ENOENT;
> 
> [Severity: Low]
> Does using SWAP_TIER_MAX (SHRT_MAX, 32767) as the removal sentinel in
> memcg_prio_set() collide with valid swap priority 32767?  Because swapon(2)
> accepts priorities up to SWAP_FLAG_PRIO_MASK (32767) and memcg_prio_parse()
> accepts "32767" via kstrtos16(), writing "<cgroup> 32767" removes the limit
> (or fails with -ENOENT) instead of setting the maximum tier to 32767.
> 
> [ ... ]

Priority 32767 is the highest possible value, so "up to 32767" is
equivalent to no limit, and the behavior is semantically the same.
I will drop the -ENOENT for removing a non-existent entry and document
that 32767 means unlimited.

> > +/*
> > + * "<cgroup path> <max_prio>" sets the limit, "<cgroup path> max" removes it.
> > + * An entry of a removed cgroup is shown as [removed:<id>] and can only be
> > + * dropped by "<id> max".
> > + */
> > +static ssize_t memcg_prio_write(struct file *file, const char __user *ubuf,
> > +				size_t count, loff_t *ppos)
> > +{
> [ ... ]
> > +	if (*target == '/') {
> > +		cgrp = cgroup_get_from_path(target);
> > +		if (IS_ERR(cgrp)) {
> > +			ret = PTR_ERR(cgrp);
> > +			goto out;
> > +		}
> > +		css = cgroup_get_e_css(cgrp, &memory_cgrp_subsys);
> > +		cgroup_put(cgrp);
> > +		if (!css)
> > +			goto out;
> > +		id = mem_cgroup_id(mem_cgroup_from_css(css));
> > +		css_put(css);
> 
> [Severity: Medium]
> What happens here when the memory controller is not enabled on the target
> cgroup?  cgroup_get_e_css() returns the effective CSS of the nearest
> ancestor with memory enabled (falling back to the root memcg), so id becomes
> the ancestor's cgroup ID and memcg_prio_set() silently modifies or removes
> the ancestor's tier limit.  Similarly, memcg_prio_show() uses
> mem_cgroup_get_from_id(r->id), which also calls cgroup_get_e_css() and will
> print the ancestor's path if memory is disabled on that cgroup.  Checking
> css->cgroup == cgrp (or mem_cgroup_id(memcg) == r->id) would avoid operating
> on an ancestor.
> 
> [ ... ]
Nice catch. I will reject the cgroup if css->cgroup != cgrp 
set an error code when css is NULL, and apply the same check in
memcg_prio_show().

> > @@ -1495,7 +1702,7 @@ static void swap_alloc_slow(struct folio *folio)
> >  	spin_lock(&swap_avail_lock);
> >  start_over:
> >  	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
> > -		/* Skip tiers above the memcg limit. */
> > +		/* Skip tiers (priorities) above the memcg limit. */
> >  		if (swap_tier(si) > max)
> >  			continue;
> 
> [Severity: Medium]
> When all swap devices at or below a memcg's max tier are full (or none exist)
> while a higher-tier device still has free space, does folio_alloc_swap()
> handle the failure paths in a tier-aware way?
> 
> mm/swapfile.c:folio_alloc_swap() {
>     ...
> 	if (!order && unlikely(!folio_test_swapcache(folio))) {
> 		if (swap_sync_discard())
> 			goto again;
> 	}
>     ...
> failed:
> 	if (get_nr_swap_pages() <= 0)
> 		return -ENOSPC;
> 	if (mem_cgroup_get_folio_swap_margin(folio) <= 0)
> 		return -ENOMEM;
> 
> 	return order ? -E2BIG : -ENOMEM;
> }
> 
> For large folios (order > 0), get_nr_swap_pages() is still positive because
> of the higher-tier device, so folio_alloc_swap() returns -E2BIG and causes
> shrink_folio_list() to split every large folio in the limited memcg even
> though order-0 swap allocation cannot use the higher tier either.  For
> order-0 folios, swap_sync_discard() discards pending clusters on any device
> in swap_active_head without checking the folio's tier limit, looping back to
> again until all pending discards on disallowed higher-tier devices are
> drained.

Same as the 2/3 report. In v13 I will fix.


> Sashiko AI review · https://sashiko.dev/#/patchset/20261202084826.2131931-1-youngjun.park@lge.com?part=3
