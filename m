Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816147;
	b=aUyBtndl3t1/hHdITF9/BNj4x+aCy6MlCu4cZf273Klkpc7DXDNQKiusKYkKUSfnz/V2
	 hutgjz41X6r8btAL3e6/x/w3FfIjfvfztzjOo/Gy3x3ZObfuKQeX8DpRfOe8IMG+UjHwH
	 rOc2pjY0pyA1HL9zS5MEBrJJntEHrrFhk+3wxLE56NOkY0rB2D3okixpl04zmLbQY5rbn
	 AUbFdCiQJzRnKl8h/JECyyN7XDrjlQ/tREpF/3DMrR0M0JQXrf0FuLhzvOhzGFEdcF/nk
	 vEiYAZO0srvIxGEAdzIVaa3durIrQrNQNECr+S1NkKaf1DwAfbcOHU6SVjx8x3YW4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816147;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type;
	bh=aF69w6kqk4RozJRAi/HE/WcDtmPrq2N18w3PdxWI8ek=;
	b=bRGbe4RfZzzVYGy++zRG3CGp3Mk3bOsD1OngyKDty7Mmejy04/FyMn/cOTVBxK5dikna
	 fbNe+Qd66z9ku4ZlTvdE2u0fYG/2D45ZBWI2TTEHl0l9Wzl91gckrCDXz6sSlbpRG2oIe
	 xelV8afKUI5AWFYHl7bS8EWGUTeRydz6JdkRm4AC88twIg6CG8tsjXVv+yAov4eQYUQSC
	 G+Jb3oom6U27qh6MNhVK+xa5MZNa84kXfJnR3RbPbgZEPsVvM9aBAuIBeNLUwDNLSYHxG
	 xZLesXxWBlkS10OkQ08Gy4pnAixMB4qwvAvI+NOu4MmNjkogvM+gAPbGXo0LB+wHQTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RjMhfG7G;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402FF606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RjMhfG7G
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796816138; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=aF69w6kqk4RozJRAi/HE/WcDtmPrq2N18w3PdxWI8ek=;
	b=RjMhfG7G0reEs/BQpDnf3lWIC1/w5QDBzjLnFXnwo1nTzIbZASAE46Uwy4mANHQ0v6oAh7+rko2H8aCucLx1XTFpB1vzjP15XRRXFeivkOdI5ln4ss0A6j7s7Hy2WJs8SPHlr0OiOGC0mbExnj+jqCl9qUvhjuU5XhEN56C0efk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGtavAE_1796816135;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGtavAE_1796816135 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 19:35:36 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: sashiko-reviews@lists.linux.dev,  Johannes Weiner <hannes@cmpxchg.org>,
  Dave Hansen <dave.hansen@linux.intel.com>,  Andrew Morton
 <akpm@linux-foundation.org>,  Michal Hocko <mhocko@kernel.org>,  Shakeel
 Butt <shakeel.butt@linux.dev>,  Qi Zheng <qi.zheng@linux.dev>,  David
 Hildenbrand <david@kernel.org>,  Gregory Price <gourry@gourry.net>,  Zi
 Yan <ziy@nvidia.com>,  Rakie Kim <rakie.kim@sk.com>,  Kairui Song
 <kasong@tencent.com>,  Barry Song <baohua@kernel.org>,  Axel Rasmussen
 <axelrasmussen@google.com>,  Yuanchu Xie <yuanchu@google.com>,  Wei Xu
 <weixugc@google.com>,  Baoquan He <baoquan.he@linux.dev>,  Baolin Wang
 <baolin.wang@linux.alibaba.com>,  linux-mm@kvack.org,
  kernel-team@meta.com
Subject: Re: [PATCH v2] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
In-Reply-To: <20261208111848.3155944-3-joshua.hahnjy@gmail.com> (Joshua Hahn's
	message of "Tue, 8 Dec 2026 03:47:34 -0800")
References: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
	<sashiko-outbox-256026@kernel.org>
	<20261208111848.3155944-3-joshua.hahnjy@gmail.com>
Date: Wed, 09 Dec 2026 19:35:35 +0800
Message-ID: <87se067kl4.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

> On Tue, Dec 08, 2026 at 08:54:48AM +0000, sashiko-bot@kernel.org wrote:
>> > v2 --> v1:
>> > ==========
>> > - Use a new iterator to check the limit against WMARK_PROMO + step,
>> >   rather than using pgdat_free_space_enough directly. Thank you
>> >   Ying for the suggestion!
>> > - Factored out the check into "prefer_swap_to_demotion()" to make it
>> >   easier to read.
>> 
>> [Severity: Low]
>> This isn't a bug, but the patch revision changelog ("v2 --> v1:") is in
>> the commit message body rather than below the "---" separator, so git am
>> will keep it (and the reference to the non-existent
>> pgdat_free_space_enough) in the permanent commit history.
>
> :p That's a mistake on my part. Forgot this wasn't a cover letter.
>
>> > +				    struct mem_cgroup *memcg)
>> > +{
>> > +	struct zone *zone;
>> > +	int z;
>> > +
>> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
>> > +		return false;
>> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
>> > +		return false;
>> > +
>> > +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
>> > +		unsigned long promo = promo_wmark_pages(zone);
>> > +		unsigned long mark = promo + (promo - high_wmark_pages(zone));
>> > +
>> > +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
>> > +			return true;
>> > +	}
>> 
>> [Severity: Low]
>> Can the lockless watermark subtraction underflow here?
>> 
>> promo_wmark_pages() and high_wmark_pages() read zone->_watermark[] and
>> zone->watermark_boost without zone->lock or READ_ONCE(), while
>> __setup_per_zone_wmarks() updates WMARK_HIGH before WMARK_PROMO:
>> 
>> CPU0                                CPU1
>> prefer_swap_to_demotion()           __setup_per_zone_wmarks()
>>   promo = promo_wmark_pages(zone)
>>                                       zone->_watermark[WMARK_HIGH] = ...
>>                                       zone->_watermark[WMARK_PROMO] = ...
>>   high = high_wmark_pages(zone)
>>   mark = promo + (promo - high)       <-- unsigned underflow
>>   zone_watermark_ok(..., mark, ...)   <-- negative min, returns true
>> 
>> If watermarks are raised (e.g. via vm.watermark_scale_factor) so the new
>> WMARK_HIGH exceeds twice the old WMARK_PROMO, mark wraps past LONG_MAX.
>> __zone_watermark_ok() assigns mark to a signed long min, so the check
>> passes even with zero free pages and forces swap on an exhausted zone.
>> 
>> Separately, if balance_pgdat() decrements zone->watermark_boost between
>> the two helper calls, the boost is double-counted in mark.  Reading
>> _watermark[WMARK_PROMO], _watermark[WMARK_HIGH], and watermark_boost once
>> with READ_ONCE() and clamping the step at zero avoids both races.
>
> Ah yeah, I guess that can happen. Shouldn't be too hard to fix:
> unsigned long promo = promo_wmark_pages(zone);
> unsigned long high = high_wmark_pages(zone);
> unsigned long mark = promo + (promo > high ? promo - high : 0);
>
>> > @@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
>> >  	if (nodes_empty(allowed_mask))
>> >  		return false;
>> >  
>> > +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
>> > +		return false;
>> 
>> [Severity: Medium]
>> Can disabling demotion here reintroduce cross-tier LRU aging inversion
>> when the memcg already holds colder pages on lower-tier nodes?
>> 
>> prefer_swap_to_demotion() checks only the top-tier node's free watermarks
>> and the memcg's swap availability, without checking whether the memcg has
>> reclaimable pages on lower-tier nodes in allowed_mask.
>
> Yeah, this is on purpose. I mean, say there are reclaimable pages on
> the lower tier. This still doesn't change the fact that pages that
> should just get swapped out are spending extra time in the lower tier
> before getting swapped out. Also, for the case that I'm describing in
> this patch, the pages in the lower tier are only there because we are
> trying to manage a cross-node LRU when the entirety of the in-use memory
> fits in toptier.
>
>> When proactive reclaim or earlier kswapd pressure has already demoted
>> cold pages and top-tier DRAM later rises above WMARK_PROMO plus one step,
>> try_to_free_mem_cgroup_pages() still scans the local top-tier node first
>> and directly swaps out or evicts warmer top-tier folios.
>
> Yes, I think scanning toptier first is indeed a gap for this scenario.
> I do think that work to improve that (i.e. reverse that) is a good
> orthogonal effort.

Yes.  I think reversing node scanning order in shrink_zones() can help
when memory usage > DRAM and < DRAM + CXL, or right at the margin.  I
thought about it while reviewing your V1.  It surprised me that Sashiko
suggested that too!

> As for what matters here, I agree that swapping out from toptier before
> lower tier is generally not good, but I think the tradeoff we're making
> here is OK. When there's no memory pressure on the node and the workload
> fits, there's no need to push memory out and we would prefer to swap out
> from toptier. 
>
> I think it's also important to think about why there would be pages in
> the lower tier in this case. They are there either because of:
> 1. proactive reclaim pushing them out
> 2. previous pressure that left pages there, and they haven't been
>    promoted yet
>
> In either case, if the workload does fit in toptier, the hot ones
> should get promoted over time. The cold ones still get reclaimed when
> the lower tier is scanned, and limit reclaim stops adding new ones, so
> the inversion is limited to a leftover set that shrinks over time.
> Without this patch, demotion keeps going for as long as the memcg sits
> at its limit, and churns against promotion with tiering mode on.
>
>> Once top-tier reclaim reaches sc->nr_reclaimed >= sc->nr_to_reclaim,
>> shrink_node_memcgs() (and try_to_shrink_lruvec() under MGLRU) exits the
>> lower-tier walk early, leaving colder pages on the lower tier while
>> warmer pages are swapped out or evicted.
>
> For classic LRU, shrink_lruvec() counts reclaimed pages per lruvec, so
> the lower tier still ends up getting its share. But yeah, for MGLRU
> it does seem like the lower-tier scan is stopped after one batch. I'll
> add a sentence to the changelog in v3 (this time placed correctly :p)
> so this is more explicit.

---
Best Regards,
Huang, Ying
