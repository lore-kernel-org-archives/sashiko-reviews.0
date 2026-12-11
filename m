Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967097;
	b=XqTYvpjz4VpPCldKPpYOzBx86W8qf7f3nGon+LlyE3sF4ZBipRvTyHX3EmAoBBIR17OD
	 zDJFEmd5vA1QglU1vclAEiffTBKzd79fjCddvYGrsHbNrYYc9Rm6yrvYrUJLptvGt29fw
	 xURedxySAyBVVia8bVQe89TgzafCwX+P+n6We8V7iuONyn1jyo2FJwJDFsh6LZ+STqmzF
	 MPxArocLVcINV0eNLG1tyV0C8pS1HvP7U9yzgQJnsC/0mdboxw1OqfLAzn9Akt8w2Hmy7
	 Ph9+CFt7IHlix9b/VsnAyxWVLg++/2T4UMYMfdsd6JKgnaJJrWBlfXgRB/WoB129Wkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967097;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type;
	bh=+XJKBHhffkAfMqZpOB3s/wokSkTG7UhoQwEpLZ3wEhI=;
	b=EDHardLE73TITOqWW9TA5KrQ4KHJaxIzOOPkgOeDPj0TomgCNcofYcmAUOGrkTmPmGRN
	 Q/HRZZ5A+VMFpRL1YQ/K4oYiy2QVpUTaXrzxX8GBd3t3jxMxqL9ZoKCYpulGSKFThlW4i
	 1lCxhWxG+0DpYQ7zk7lOoZ/VuZwd8XnvN+hjRGjXyZsjArUMxpY/gYhbhiyO8gaPtha77
	 J23vtw3iomHMJJmAQCTShYeK9kWiX+c+9n1vi32GIlc7CxyYMYsYnQ/T7AB101lUfB+R5
	 /HReTBYa4TCS4OoEI2gjj4Ph1k8xAGhiZ0h5u6FOkNbc/GSRzuETB4xOx2aZjGLLoxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ah1aA6Jl;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B52A606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B52A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ah1aA6Jl
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796967094; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=+XJKBHhffkAfMqZpOB3s/wokSkTG7UhoQwEpLZ3wEhI=;
	b=Ah1aA6JlRlul0R8w0/5h3hp+RmtrWtQiloCgqVxlKeFH3xwAWCoCdqJn10Hp0B00YULEhX46RxvGdugQ6IT9F02VE5BhA6ZS6cyPMmYIL0aIQM45oXYxGjo3fXzAiIBOTD8RXd+Jg2+yIEigZuiEXWtBduZ7pGhM7z9fQO8TTxU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGyW83._1796967092;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGyW83._1796967092 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 13:31:33 +0800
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
In-Reply-To: <20261210133942.3155944-14-joshua.hahnjy@gmail.com> (Joshua
	Hahn's message of "Thu, 10 Dec 2026 06:32:48 -0800")
References: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
	<sashiko-outbox-256026@kernel.org>
	<20261208111848.3155944-3-joshua.hahnjy@gmail.com>
	<87se067kl4.fsf@DESKTOP-5N7EMDA>
	<20261210133942.3155944-14-joshua.hahnjy@gmail.com>
Date: Fri, 11 Dec 2026 13:31:32 +0800
Message-ID: <87bj6s5qob.fsf@DESKTOP-5N7EMDA>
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

> On Wed, Dec 09, 2026 at 07:35:35PM +0800, Huang, Ying wrote:
>> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
>> 
>> > On Tue, Dec 08, 2026 at 08:54:48AM +0000, sashiko-bot@kernel.org wrote:
>> >> > v2 --> v1:
>> >> > ==========
>> >> > - Use a new iterator to check the limit against WMARK_PROMO + step,
>> >> >   rather than using pgdat_free_space_enough directly. Thank you
>> >> >   Ying for the suggestion!
>> >> > - Factored out the check into "prefer_swap_to_demotion()" to make it
>> >> >   easier to read.
>> >> 
>> >> [Severity: Low]
>> >> This isn't a bug, but the patch revision changelog ("v2 --> v1:") is in
>> >> the commit message body rather than below the "---" separator, so git am
>> >> will keep it (and the reference to the non-existent
>> >> pgdat_free_space_enough) in the permanent commit history.
>> >
>> > :p That's a mistake on my part. Forgot this wasn't a cover letter.
>> >
>> >> > +				    struct mem_cgroup *memcg)
>> >> > +{
>> >> > +	struct zone *zone;
>> >> > +	int z;
>> >> > +
>> >> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
>> >> > +		return false;
>> >> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
>> >> > +		return false;
>> >> > +
>> >> > +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
>> >> > +		unsigned long promo = promo_wmark_pages(zone);
>> >> > +		unsigned long mark = promo + (promo - high_wmark_pages(zone));
>> >> > +
>> >> > +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
>> >> > +			return true;
>> >> > +	}
>> >> 
>> >> [Severity: Low]
>> >> Can the lockless watermark subtraction underflow here?
>> >> 
>> >> promo_wmark_pages() and high_wmark_pages() read zone->_watermark[] and
>> >> zone->watermark_boost without zone->lock or READ_ONCE(), while
>> >> __setup_per_zone_wmarks() updates WMARK_HIGH before WMARK_PROMO:
>> >> 
>> >> CPU0                                CPU1
>> >> prefer_swap_to_demotion()           __setup_per_zone_wmarks()
>> >>   promo = promo_wmark_pages(zone)
>> >>                                       zone->_watermark[WMARK_HIGH] = ...
>> >>                                       zone->_watermark[WMARK_PROMO] = ...
>> >>   high = high_wmark_pages(zone)
>> >>   mark = promo + (promo - high)       <-- unsigned underflow
>> >>   zone_watermark_ok(..., mark, ...)   <-- negative min, returns true
>> >> 
>> >> If watermarks are raised (e.g. via vm.watermark_scale_factor) so the new
>> >> WMARK_HIGH exceeds twice the old WMARK_PROMO, mark wraps past LONG_MAX.
>> >> __zone_watermark_ok() assigns mark to a signed long min, so the check
>> >> passes even with zero free pages and forces swap on an exhausted zone.
>> >> 
>> >> Separately, if balance_pgdat() decrements zone->watermark_boost between
>> >> the two helper calls, the boost is double-counted in mark.  Reading
>> >> _watermark[WMARK_PROMO], _watermark[WMARK_HIGH], and watermark_boost once
>> >> with READ_ONCE() and clamping the step at zero avoids both races.
>> >
>> > Ah yeah, I guess that can happen. Shouldn't be too hard to fix:
>> > unsigned long promo = promo_wmark_pages(zone);
>> > unsigned long high = high_wmark_pages(zone);
>> > unsigned long mark = promo + (promo > high ? promo - high : 0);
>> >
>> >> > @@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
>> >> >  	if (nodes_empty(allowed_mask))
>> >> >  		return false;
>> >> >  
>> >> > +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
>> >> > +		return false;
>> >> 
>> >> [Severity: Medium]
>> >> Can disabling demotion here reintroduce cross-tier LRU aging inversion
>> >> when the memcg already holds colder pages on lower-tier nodes?
>> >> 
>> >> prefer_swap_to_demotion() checks only the top-tier node's free watermarks
>> >> and the memcg's swap availability, without checking whether the memcg has
>> >> reclaimable pages on lower-tier nodes in allowed_mask.
>> >
>> > Yeah, this is on purpose. I mean, say there are reclaimable pages on
>> > the lower tier. This still doesn't change the fact that pages that
>> > should just get swapped out are spending extra time in the lower tier
>> > before getting swapped out. Also, for the case that I'm describing in
>> > this patch, the pages in the lower tier are only there because we are
>> > trying to manage a cross-node LRU when the entirety of the in-use memory
>> > fits in toptier.
>> >
>> >> When proactive reclaim or earlier kswapd pressure has already demoted
>> >> cold pages and top-tier DRAM later rises above WMARK_PROMO plus one step,
>> >> try_to_free_mem_cgroup_pages() still scans the local top-tier node first
>> >> and directly swaps out or evicts warmer top-tier folios.
>> >
>> > Yes, I think scanning toptier first is indeed a gap for this scenario.
>> > I do think that work to improve that (i.e. reverse that) is a good
>> > orthogonal effort.
>> 
>> Yes.  I think reversing node scanning order in shrink_zones() can help
>> when memory usage > DRAM and < DRAM + CXL, or right at the margin.  I
>> thought about it while reviewing your V1.  It surprised me that Sashiko
>> suggested that too!
>
> Hi Ying!
>
> Yeah, Gregory and Johannes were discussing this and I think we all
> looked into it independently as well.
>
> From what I found, one thing that I found was that memcg reclaim does
> its best to pressure each node equally when the memcg needs to free up
> space. This makes sense if each node should be treated equally, but once
> we introduce tiers, I think maybe we need to revisit this.
>
> The reason this matters for reversing the node scanning order in
> shrink_zones() is because I think that alone doesn't really do much.
> As I understand it, what we want is:
> 1. Try to reclaim all the requested nodes from the lowest tier
> 2. Reclaim remaining pages from the next highest tier
> 3. Until we reach the toptier, and then we try again from the lowest
>    tier again
>
> But instead what happens is when we get a request to free nr_pages,
> we try to free the same number of pages from each node since we
> ping-pong back and forth between the nodes up to 12 times.
>
> 1. Reclaim N pages from node 0, and N pages from node 1
> 2. Increase the value of N
> 3. Go back to 1, up to 12 times.
>
> If we simply just change the node scanning order, we would just switch
> the order in step 1:
> 1. Reclaim N pages from node 1, and then N pages from node 0
>
> But it doesn't fundamentally change the fact that we're still trying to
> free the same number of pages from both nodes.

IIUC, **reclaim** N pages from node 1, and then **demote** N pages from
node 0.

We need to consider direct reclaim too, IIUC, which needs free space in
node 0.

> I think what we need is kind of a rehaul of the semantics for memcg
> reclaim, that we should apply equal pressure to every node within a
> tier, but we should be iterating across tiers first.
>
> With that said I think that work could be orthogonal, it doesn't address
> the problem that we're seeing here in this patch, which is that we're
> wasting cycles demoting when all the memory fits within DRAM.
>
> After writing all of this I'm realizing that I'm speaking only for the
> classic LRU case. I'm not entirely sure about MGyiLRU, I think the
> behavior is actually quite different there...

---
Best Regards,
Huang, Ying
