Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414380;
	b=z7MWvZRmq6E7s4PzWzMJXZXx2H4Hzvt014oYSbriupjqGIjHdjoFMCl9cM6TnIc2MgyI
	 qPMrgIMj31ojWLDcidtS7lXVb9qLi6U19CmWiD0+ak7g/8P+tfyrBtRd38cNF9CGwGA66
	 a2FGtVAa8FYen5jZoAgGnqnwHBboOc3+t+Z9Xcx9LfQNvljhDl8CYyAJZXQKB4K8XtmpD
	 H6vkfZ7r6qOza5DBwpEs+fuT3dWuOEgM0HL6WwkEfrLBuSLABwSqme1i89RhTtGNzPj7K
	 cPLmAWzRZzVpO6Sw1n7+odWcds0Duoymsi98rgCahxvCVKFy1GZXsp/64K2718h8WCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wUErhQhGGOzvcHQEcQBhVdIDjMTqzx5yZs3ypc8b7no=;
	b=fpeaUgvkUw7rDTaivp52u5vIcSOyLuhewWNurWkrxpCnB1469V77n7X5LHA7vhVA3iAK
	 lotF1N0ZZRjFitUzSpGtj//JAzkfz6vZtkOmqWmAdNqtAFBNKY747EKRBMyOkNHdjBwEn
	 PsA/qpp5vQTsSZ/fHAPOUQaR2O17M2XG16mhvGrGtkiuyv6+2qb7zGV3w9GM0LK5GMjwf
	 8vraLSjUaiPbwF3P8jjGnSZssYHt8FHu3A1cZumr0A1lIpKycoqheafzmzRNZH7hYnrys
	 BqfmWcukPbvbac0bw8EHLOqd1UB4419thqtOnlwA2LJL8l/aGY/WuLhi1jPSrt0mJdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOJAiqrO;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D691D606A684
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 19:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D691D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOJAiqrO
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04f61282dso8696185ad.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 11:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414379; x=1797019179; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wUErhQhGGOzvcHQEcQBhVdIDjMTqzx5yZs3ypc8b7no=;
        b=aOJAiqrOmJpCnFgBfogbyvE5DnPtRfOJqmf5Hqq7/2FlBr7HOy6QJPu1YNqaJvMKqf
         iNxXJE7IV7R5k0OCg/NJ40nmsNBUmNMewPH5enttNgG13FsGSwK7Mhiqa7kKHeVbmTR8
         92DG7BAFhupOZGo6+5vV2JQh6YbwiaCHZ6EXE3GbvlBhht3JnzbFBFThVVHS16OtgrxU
         rz2nwBVfl72gyzFRXGKNpxJcaf2U4msdY89B+/6xC6QUUd4rWKIwiJiyhSGglapWNG0F
         Xr4o+Si8ed6zLOOaceZ12Wlr8fRdkjvD/so4Q1V6jSB8IQi/6Hv7UArtRBhJl1HDTlAu
         cjtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414379; x=1797019179;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wUErhQhGGOzvcHQEcQBhVdIDjMTqzx5yZs3ypc8b7no=;
        b=x1y3C0i7RxWfg6X2IB0ZIYgZ5/iAPl13Y0INAv1gEgtlIxnk8vP81Mwef2HwUSb+BK
         I3My7RjefNr8dXARAb7EbSk5kSXWwXNzcShcU77cf25FMSeiNVhMsaGJzWSqlJeKDmNt
         s+DP8t7b4+h5rUb3ZKURSggf91kAqCuESaEN2aL7RXQTQJPIczF1OQNRsVZBsrLNufvx
         KOeAUnVxOTVlfaIhdNu+fkVBGKYep5grrgBZ7WdIuZ2zc11tlKdb6TsVuQNTRiehexO0
         YWmrfRY1DDSGCD+g0Ggi+Go4mIAX8f6oxCsGCTSPXh2QotyPUlOhuGpgPqG/Blwfb6FU
         JLGQ==
X-Gm-Message-State: AB4q+uEuAUCLJ1p5WZq4k/B7vsH7bpjo0ME/79MdP+LO1P+ED6rlzjFM
	ed9kAfW/mGRvjKVV+1oAqxUFCyCe6qdeDsptTPl1kJLTjlGtmhgueu7692anQ425mMM=
X-Gm-Gg: AZFdTZe/wF3RY7SbULbNOgSO9DGMfe/HB2gqjOJjUQegMvrMOpAB3o4A+PlTN754CwZ
	oexNwj5w3JOFmQMTgExagXtPSKdUUZxmZ8ZsJVlMGVe6sGxXdRToGD+PcEW+8LDwZTdU/iMiWK+
	ee4dxi+PuOjZETIbHWuLb01XyA/agKfZnPdxGHZw7YG9t8qdyO6+vYyxVHBBePC7zVnNZY3NgGR
	t7+asTzl1lBUjnlHk259E6Fa3tGzmUnxpZjyst/3CoRWaCE4lhVSfdOqLYSiIfx2x16ufbFeahy
	0ZGR/cRfgPoNWaWNnwWCCRcCVcu/cgZdcOWlKsGST23eppaiSS161PNhSTy7Dij8qNQ80cLXTcC
	PBJLoTaeic4pEurf10QXpnfGjhk6Ps0dFQDyw3ASMtOH1JIdWpJQq/BuUoQ8cx1K5BVvKX78f89
	1tdY2qN1jJvrQK+XGDNWukCGLPoIikiXzKn6bA25BcfQ5RpWOhj0cmv7+CYtmJuTXA2ObLdmvUA
	Ln1qYx2CaUUNYIC2gqJsor4KGsN+YeJQmueoP0m/nI1ceUvAEFPIUMbfe7BJXWbRYxvriy2EGma
	PCwSMhOJLp/buEi0n2I2ItIRYzKHqhHOTejXt+tVhHE8tWrqgLklbP8pIfGx/zb8+SLPxQ==
X-Received: by 2002:a17:903:37cf:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f1ba174bf7mr29494915ad.26.1796414379058;
        Fri, 04 Dec 2026 11:59:39 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f035sm18033425ad.45.2026.12.04.11.59.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:59:38 -0800 (PST)
Date: Sat, 5 Dec 2026 03:59:25 +0800
From: Kairui Song <ryncsn@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v8 16/19] mm/huge_memory: mark folio as accessed more
 accurately on split
Message-ID: <axL57yltmLTcHPY0@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-16-64f81c876c15@tencent.com>
 <sashiko-outbox-248708@kernel.org>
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
In-Reply-To: <sashiko-outbox-248708@kernel.org>

On Thu, Dec 03, 2026 at 09:41:30PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: __split_huge_pmd_locked() re-enables IRQs under
>   flush_dcache_mmap_lock()
> - [Medium] mm/huge_memory: calling folio_mark_accessed_vma() on non-LRU
>   DAX folios
> --
> 
> commit 10c876791c125736457511bf876f07949b94e3a5
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/huge_memory: mark folio as accessed more accurately on split
> 
> This commit replaces folio_set_referenced() with
> folio_mark_accessed_vma() when splitting young file-backed huge PUD and
> PMD mappings in __split_huge_pud_locked() and __split_huge_pmd_locked().
> 
> > diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> > index 415df65c14bdc..e9f9b924e08b1 100644
> > --- a/mm/huge_memory.c
> > +++ b/mm/huge_memory.c
> > @@ -3112,8 +3112,8 @@ static void __split_huge_pud_locked(struct vm_area_struct *vma, pud_t *pud,
> >  
> >  	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
> >  		folio_mark_dirty(folio);
> > -	if (!folio_test_referenced(folio) && pud_young(old_pud))
> > -		folio_set_referenced(folio);
> > +	if (pud_young(old_pud))
> > +		folio_mark_accessed_vma(folio, vma);
> >  	folio_remove_rmap_pud(folio, page, vma);
> >  	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
> >  		-HPAGE_PUD_NR);
> 
> [Severity: Medium]
> Should __split_huge_pud_locked() call folio_mark_accessed_vma() on
> non-LRU ZONE_DEVICE DAX folios?  __split_huge_pud_locked() only reaches
> this path when vma_is_dax(vma) is true, and __split_huge_pmd_locked()
> below also reaches it for dev_dax and fsdax PMD folios.
> 
> Because DAX folios are never on the LRU or in cpu_fbatches.lru_add,
> PG_lru and PG_active stay clear.  Under classic LRU, repeated young
> splits (such as madvise(MADV_DONTNEED) on a sub-PUD range followed by
> re-faulting) alternate between setting PG_referenced and activating.
> 
> On every second split, folio_mark_accessed() calls
> __lru_cache_activate_folio(), which takes local_lock(&cpu_fbatches.lock)
> under ptl to scan cpu_fbatches.lru_add, clears PG_referenced again, and
> calls workingset_activation().
> 
> When mem_cgroup_disabled() is true, workingset_activation() adds
> HPAGE_PUD_NR (or HPAGE_PMD_NR) to pgdat->__lruvec.nonresident_age,
> skewing refault-distance calculations for real page-cache and swap
> folios.  Skipping it for ZONE_DEVICE folios would avoid this.

This is a pre-existing problem too, zap pmd will call the same
thing. The consequence is again, barely observable performance
change, we should fix it seperately.

> > @@ -3235,8 +3235,8 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
> >  			folio = page_folio(page);
> >  			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
> >  				folio_mark_dirty(folio);
> > -			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
> > -				folio_set_referenced(folio);
> > +			if (pmd_young(old_pmd))
> > +				folio_mark_accessed_vma(folio, vma);
> >  			folio_remove_rmap_pmd(folio, page, vma);
> >  			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
> >  			folio_put(folio);
> 
> [Severity: Medium]
> Can folio_mark_accessed_vma() re-enable local IRQs while
> flush_dcache_mmap_lock() holds mapping->i_pages.xa_lock?
> 
> On 32-bit ARM with CONFIG_ARM_LPAE and CONFIG_TRANSPARENT_HUGEPAGE,
> flush_dcache_mmap_lock() is xa_lock_irq(&mapping->i_pages).  When
> munmap() splits a file-backed THP VMA at a non-PMD-aligned address,
> __split_vma() calls vma_prepare() and then vma_adjust_trans_huge().
> 
> On !CONFIG_SMP with classic LRU, if the folio is already PG_referenced,
> inactive, and on the LRU, folio_mark_accessed() calls UP
> folio_activate(), which unconditionally re-enables IRQs:
> 
> __split_vma()
>   vma_prepare()
>     xa_lock_irq(&mapping->i_pages)
>   vma_adjust_trans_huge()
>     ...
>       __split_huge_pmd_locked()
>         folio_mark_accessed_vma()

OK... this just indicates another pre-existing problem IIUC:

__split_vma() / commit_merge() / vma_shrink()
  vma_prepare()
    flush_dcache_mmap_lock() -> xa_lock_irq(&mapping->i_pages)
  vma_adjust_trans_huge()
    split_huge_leaf()
      __split_huge_pmd()
        mmu_notifier_invalidate_range_start()
          might_sleep()                        /* sleep in atomic */
        pmd_lock()                             /* vs ptl -> i_pages */
        __split_huge_pmd_locked()
          folio_mark_dirty()
            __folio_mark_dirty()
              xa_lock_irqsave(&mapping->i_pages) /* self-deadlock */

Here is already broken. While calling folio_mark_access is quite common
under PTL, we are actually not doing wrong thing here. We need to fix that
bug instead.
