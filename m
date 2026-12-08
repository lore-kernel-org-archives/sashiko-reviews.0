Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730457;
	b=3sJQHK9BQq+UXdolVV5/qYrib0kwf7VcubWMfTJXyqOeCLzjMf08MJlhywhxtQccn8d4
	 etdZB+emRxhbw/WP5W+8obGHkonrmAf78Pd7i4yNTAfSA15wtLwec7w9Fv4GNdRYrbfE0
	 Tu2E7f3YwhmAg/yq//jywPCtLhVDVrkEkE1WwO3VDeqlSZworg05wkq7nJnYv7ifVAXNn
	 KvLvOfP1/aDFI9jDgNWIvvw3W3QdOyibOxAMIS1CpzgRahbnY/nEoFikyYI/Gqxa9PhYn
	 Hc6d0A3yhyCOQhRqQz4WN+YC48pJV0Ayns+TIeJE51ZbBh0ECuLDJRW1tYC4dzzLhww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aACPP5zGIiuFpwM7vUnY1PoezaDMTg4KRYbHPS5qHuA=;
	b=L/rxXTfQV+KFEuBDLSyyg2gFfi8jsecc/O5C+G1vBvTqKhE1rnyaol81+BhCOMhGcUst
	 hogKsflHJjUHjOlDaY3T4WMtPGe9Geb8S0QLvfxogjJ6U8ZiqqNSy/wEP54KCROTLTcQg
	 MaAy03/Uxvq0RstAMbkT9fExbnKgg3EYUYHZ9nAatpuXbHvpvYvcjD2nTIo3ocuWe8p+t
	 J60R4AQNhMKk1jXAIdfSorCWW02uMsI/p5xPfwX9zvnYHbm9MX2qwXBNgIU9uYNYWwUGn
	 ijaMJrqxjEMhlKQjnjpITO9+fMAqjofTWNlmNqOJhNwlb3ky0OXvziNBY3X7BC0Dv0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXAfI69z;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018B7606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 11:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 018B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXAfI69z
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57e49de1d8bso2236002b6e.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 03:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730456; x=1797335256; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aACPP5zGIiuFpwM7vUnY1PoezaDMTg4KRYbHPS5qHuA=;
        b=CXAfI69zVF0YR0gPPrlpXZMxpqnnSJ0gsu6Tx8HNLRnnyz802FL/jgefp3egabyHjh
         ddh/ehbBeW5w+8RbX4L83QmmUO5p3Oi6J0f9hI5NNt2ut0shncb6xB+rOwjw1KgvF8s6
         KKDFWHr02oi2tfLA6t7t0LNWrzo53noWraSmyvgtXnblw++pEfira13PKcJcmAZeS2Or
         V+bukeaefYE0ReqIRYbklX1kkhDNdofPGyQ7ft8bxucOO6HmGo0p+tBQZ75suo+bEzRo
         SCRXS646qNyI3p6NvXZ7AntmBMmn+ZB/61wIOl4d0zWfxRHVxpKCT9dEb7TQ4mms/lxP
         PUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730456; x=1797335256;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aACPP5zGIiuFpwM7vUnY1PoezaDMTg4KRYbHPS5qHuA=;
        b=CZQl1cXFvFmnKcGK4bqclhnnRzydaFs9IoREkqhpnmndz6mhPdj26qEiBByYYH0Xmn
         rHfpqamNj54f8Yj0EFS4OnfiLubS7BLBcDEYbGr9RKmlw8Kqm5EwMiPY8qe1/hVnmnyL
         ReXKiEfNxVQlwpKB/2V8A6zKVkFWJ87vqrz4F5ke17yaGgiYqDP43Q+b3sWsYef5DYxo
         M3fBxB42zV75JlhLQb/XA76reKAd3ZSM/wCER/qcP0sji7rk5hOUlqoVWBvm3uM/c3xb
         P5eO5/gbGmEucHasQxPajOhtyU6KGFddo+4K/rt1hBYp3mv9F/KDCOdj5UezGnAT3zcJ
         p2cQ==
X-Gm-Message-State: AB4q+uGyAagVTVr/JOZEKq4GhOAqirR7cnq0oSpT2/PTDgNGtWbSsdRD
	mc6B7bdoK7XWFYxVHKNQCfQTednsyS38B+6zrMvkqlfgz4/JG8dDb6ru2GbXFxh3
X-Gm-Gg: AZFdTZc8wysVLc9/hVzcXkr2Eq5ZCFqxFAoCEoRs8dK9Ukun5qCnI1YNMXb929/O/bn
	pRtoaxsADNUxQYUfSjySKlC9rSPtdf6pjgb5kf95PrNAMm8aE9+QWrS9+tPxaNlfYl7SBgkI1rl
	geZwT3tZxZ+jXjcF1O537ESFnfMD2bxAwPv7MXJUDwoA/PbKdl08BtrRBUS1aMh6qlca3OkgOKV
	TczSOl8ll+9XboD3JcicQmjx045kl3EMGYtJTDWyXfdUKvegqHCwWES0nw2qNlSYynTWh/fkb7D
	ILoirkB2AM0Fx9D3Xi8x2pfoRbZc2Uf5U0PDvDEa+FQSHIwRXn4E2Og5x9VXdcf+NQ9TTWMtHxo
	JSMfS8P4XT7dJsemnfmQ5VfIh60cMB7HMvwvE7OkkAOlST+PR1UA4LCNlj94qi7U/ZdbhrnDEeJ
	Jwn4ahgco8C2WS4X1zrBqqhUkiEeqhfbbpeTDzEudUSB0DDPREpNZGGor/aQXgcvtkmhFO0HLal
	+9oKdaG9dxOYjrytpLVd53AycQmZQ9RYIzf8ppEQEjxkW/n+YDaJffRBILuwjF0FvSq9shfBkRj
	eyrEr+MnrLQbApiUwG0JyoWC99L2aH0YdFuKM7ztHJfay45h6KL+UtxYNQ==
X-Received: by 2002:a05:6808:5389:b0:576:b73b:f273 with SMTP id 5614622812f47-57f205a7fe0mr12693833b6e.21.1796730455724;
        Tue, 08 Dec 2026 03:47:35 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:3::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750ed2sm10012040b6e.15.2026.12.08.03.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:47:35 -0800 (PST)
Date: Tue, 8 Dec 2026 03:47:34 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v2] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261208111848.3155944-3-joshua.hahnjy@gmail.com>
References: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256026@kernel.org>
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
In-Reply-To: <sashiko-outbox-256026@kernel.org>

On Tue, Dec 08, 2026 at 08:54:48AM +0000, sashiko-bot@kernel.org wrote:
> > v2 --> v1:
> > ==========
> > - Use a new iterator to check the limit against WMARK_PROMO + step,
> >   rather than using pgdat_free_space_enough directly. Thank you
> >   Ying for the suggestion!
> > - Factored out the check into "prefer_swap_to_demotion()" to make it
> >   easier to read.
> 
> [Severity: Low]
> This isn't a bug, but the patch revision changelog ("v2 --> v1:") is in
> the commit message body rather than below the "---" separator, so git am
> will keep it (and the reference to the non-existent
> pgdat_free_space_enough) in the permanent commit history.

:p That's a mistake on my part. Forgot this wasn't a cover letter.

> > +				    struct mem_cgroup *memcg)
> > +{
> > +	struct zone *zone;
> > +	int z;
> > +
> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> > +		return false;
> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
> > +		return false;
> > +
> > +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
> > +		unsigned long promo = promo_wmark_pages(zone);
> > +		unsigned long mark = promo + (promo - high_wmark_pages(zone));
> > +
> > +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
> > +			return true;
> > +	}
> 
> [Severity: Low]
> Can the lockless watermark subtraction underflow here?
> 
> promo_wmark_pages() and high_wmark_pages() read zone->_watermark[] and
> zone->watermark_boost without zone->lock or READ_ONCE(), while
> __setup_per_zone_wmarks() updates WMARK_HIGH before WMARK_PROMO:
> 
> CPU0                                CPU1
> prefer_swap_to_demotion()           __setup_per_zone_wmarks()
>   promo = promo_wmark_pages(zone)
>                                       zone->_watermark[WMARK_HIGH] = ...
>                                       zone->_watermark[WMARK_PROMO] = ...
>   high = high_wmark_pages(zone)
>   mark = promo + (promo - high)       <-- unsigned underflow
>   zone_watermark_ok(..., mark, ...)   <-- negative min, returns true
> 
> If watermarks are raised (e.g. via vm.watermark_scale_factor) so the new
> WMARK_HIGH exceeds twice the old WMARK_PROMO, mark wraps past LONG_MAX.
> __zone_watermark_ok() assigns mark to a signed long min, so the check
> passes even with zero free pages and forces swap on an exhausted zone.
> 
> Separately, if balance_pgdat() decrements zone->watermark_boost between
> the two helper calls, the boost is double-counted in mark.  Reading
> _watermark[WMARK_PROMO], _watermark[WMARK_HIGH], and watermark_boost once
> with READ_ONCE() and clamping the step at zero avoids both races.

Ah yeah, I guess that can happen. Shouldn't be too hard to fix:
unsigned long promo = promo_wmark_pages(zone);
unsigned long high = high_wmark_pages(zone);
unsigned long mark = promo + (promo > high ? promo - high : 0);

> > @@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
> >  	if (nodes_empty(allowed_mask))
> >  		return false;
> >  
> > +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
> > +		return false;
> 
> [Severity: Medium]
> Can disabling demotion here reintroduce cross-tier LRU aging inversion
> when the memcg already holds colder pages on lower-tier nodes?
> 
> prefer_swap_to_demotion() checks only the top-tier node's free watermarks
> and the memcg's swap availability, without checking whether the memcg has
> reclaimable pages on lower-tier nodes in allowed_mask.

Yeah, this is on purpose. I mean, say there are reclaimable pages on
the lower tier. This still doesn't change the fact that pages that
should just get swapped out are spending extra time in the lower tier
before getting swapped out. Also, for the case that I'm describing in
this patch, the pages in the lower tier are only there because we are
trying to manage a cross-node LRU when the entirety of the in-use memory
fits in toptier.

> When proactive reclaim or earlier kswapd pressure has already demoted
> cold pages and top-tier DRAM later rises above WMARK_PROMO plus one step,
> try_to_free_mem_cgroup_pages() still scans the local top-tier node first
> and directly swaps out or evicts warmer top-tier folios.

Yes, I think scanning toptier first is indeed a gap for this scenario.
I do think that work to improve that (i.e. reverse that) is a good
orthogonal effort.

As for what matters here, I agree that swapping out from toptier before
lower tier is generally not good, but I think the tradeoff we're making
here is OK. When there's no memory pressure on the node and the workload
fits, there's no need to push memory out and we would prefer to swap out
from toptier. 

I think it's also important to think about why there would be pages in
the lower tier in this case. They are there either because of:
1. proactive reclaim pushing them out
2. previous pressure that left pages there, and they haven't been
   promoted yet

In either case, if the workload does fit in toptier, the hot ones
should get promoted over time. The cold ones still get reclaimed when
the lower tier is scanned, and limit reclaim stops adding new ones, so
the inversion is limited to a leftover set that shrinks over time.
Without this patch, demotion keeps going for as long as the memcg sits
at its limit, and churns against promotion with tiering mode on.

> Once top-tier reclaim reaches sc->nr_reclaimed >= sc->nr_to_reclaim,
> shrink_node_memcgs() (and try_to_shrink_lruvec() under MGLRU) exits the
> lower-tier walk early, leaving colder pages on the lower tier while
> warmer pages are swapped out or evicted.

For classic LRU, shrink_lruvec() counts reclaimed pages per lruvec, so
the lower tier still ends up getting its share. But yeah, for MGLRU
it does seem like the lower-tier scan is stopped after one batch. I'll
add a sentence to the changelog in v3 (this time placed correctly :p)
so this is more explicit.

Thanks Sashiko!
