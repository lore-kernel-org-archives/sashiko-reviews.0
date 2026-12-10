Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913171;
	b=euYM1/yL5I/ajAuu5I8Jeoe3UzoYC/cMtxPNH0G8RUvV9bVPtS78qlA0DyuFdAWq3iAa
	 8Hh1WCCNh93WD6ej1lkQbSUgKY73xxkya6q2YNlajBFQrXfwkf8lrV/YNJpByNcbKycgp
	 gFnLtS8j7cmO+c86+yXb7Pv/RJGh+pIZewl0HLJpbqw1/JLpB7ozSqME5TJ/Sju394fYf
	 eYcNTSiZkPyj5YqYltFFyoe0lZt7oLt7qQQhnQJPZF7FtQvzf135yiAb56vTJkkh9H3ft
	 tU5OURNrgp4zgZXkOic9I/THlGqpGIpz4obSRalY/9iH+ItWJmGiNxhPuj/rvE+A+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jBu++QvhYU0mbMX9CVXlV+20lK4Lf+l9aG30tEmKFbA=;
	b=cxd3uaabn88kxoGwO2ACkWSRIxLS1YrZptonFIpkRbH/KjacU4QE+yZuX995o2/+wnec
	 mMUhw0MpOpgpO+JzipD3caZavUJqAP35xQUZ37PDU1y1u77vR9+7DdNfx0Ep068QsG0ia
	 2/2NDu5TGroO9WNAi74nHNg6OYokhPLXTB80hCf6CLcyGnwbwKWU8ByNNniHQqsxrfk0a
	 atAyhlBUi7qCQ6S5N9RrT11wdqUDYZ/CslWkIPTxisHou/67iOaov2ALelT/iCai17NFo
	 GgpmFngjxoODtS1BX8HyW42S23PlMow4lh/X00v7KM5nIQKBr05FpgsiC8hUqZQdxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWZrpdHI;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D190B606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 14:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D190B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWZrpdHI
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862b98b2e47so886412a34.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 06:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913170; x=1797517970; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jBu++QvhYU0mbMX9CVXlV+20lK4Lf+l9aG30tEmKFbA=;
        b=cWZrpdHISc2u8uoQX545q1cyy466QApRG6H4xLu/LlicvzzTlmo3B9BAqp9Kepc/mB
         IE/k+PCRKN7ZYBBDVEK6/6GBkWgXiBCgbdo684VN0/Hodwzd6W+vGtDjnG1Al+qEGxG2
         8pjDa3eNmWhyL09XSntJ4x5FZRGfhaKmXm9dTayU8NcS2fkfOM6GBYZfYKbCXCuULw2y
         brLERVHsei/H96SgLDtCHj83kJhU/r0YTx+FgB6m3+xdKl/XEOfP1LKSNugA2OH32s75
         1MJzXUmJga10iXjdzPLnypAWgdlCXws2Xssxzbw/DZdz/LvvmYb8oE06qeTLBkNYfDuS
         MKsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913170; x=1797517970;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jBu++QvhYU0mbMX9CVXlV+20lK4Lf+l9aG30tEmKFbA=;
        b=IHrlnEMIgQwXT4zQw1fCQPy7r5ZxJXLhYrtnjJtOBtmqQmVKMR9JaJv5Ir5Ru6tm+j
         d1BJtZd2o+gVhKKlkKDK93fxIXQruCpokAXZSXKr46wrxlQ5s3vpAEmnWn1bFwq1pKkE
         24MwTyLo3qESO+erPCzr/zYtIktxjiSZFuiInU5jRlaoDUoTyzqY/r13KQ52OU1FUTxu
         W+IUgd1PVCnhijyrLdF4TPDVXJExwhSqMuQre+/Q284+RMBFe7bEwNfKYsoSpJKtNDl6
         LXGIJS3AWH4hMvAjjynY8xeVwh+Vu3zaZM7O5vgMK8wdftxuQVug98klqh1WHPBO2vIk
         lyzw==
X-Gm-Message-State: APuU4Z/q8As9wHVc7uKRG5TeQ+gP/ieiNXehEfCk7SkxCiXQUcjwZmpe
	1XKY8Aym96FXpyk+a95+z9r/7Mi68c/DTA/d9rsGH6ESItPKS0KVuZib
X-Gm-Gg: AZFdTZfcGQF4HnHcsQdyGbNp4/GPlPNWh3NUm6hmkFtiut1kt538K/VjGbiipDH15NK
	9j57x7alTktEoUarfpP40EFVW8MI1Zb+gCVrD7jY5Bb3NltHMTABU0xmJY/xtj7D4HK38o6Kw3q
	ceBLTmXXqttv9PfSNda8ZOiqRVYUmrHlGb0AQCqXrMHdmezFSRvnLTN+6ffFgtjw4OaRE3gwD0B
	jR+FyAP/nKyWv8XMWvgCJB6/MBKe/uunVQEXKx6pwTD9qF+zcTqmBa5wm6qNuzMbPxOZwP8F9/5
	0qFG/ZU0dc0xGPmeIF6J8SZJwFc1A2sh7AV1zPMBGu2X9rpYL5hLoCUMayHNpnPNK22FtkVTx8U
	He9q+gKqOcMofBTpEdqqkBfws7SopbDy66Q+ApCjlvoF63oqbdKIZm81FVhg2Mon3tKyJRC9JWn
	yek2KxN5y0xuzsh1YTaQNlprcUDEaePZi/9HcdbJA0i62X2m7SO15dIboh5TSllHHo81lmHmzEI
	TNEQGVMsVqGfKECwj32iSrPUUXCWtqR1O6vfXTLI2d/dmrniYJbKASqBgCboKTxE5Ul/jyNiUJN
	2AvmO9g+F36OnRfvejFRiM/Ow3V5hga3LeGD1TSGkdGkro32FIowDzeIktf5
X-Received: by 2002:a05:6830:4388:b0:81e:b1d2:95f with SMTP id 46e09a7af769-8643c44f163mr4217504a34.28.1796913169482;
        Thu, 10 Dec 2026 06:32:49 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d969a02sm5611665a34.16.2026.12.10.06.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:32:49 -0800 (PST)
Date: Thu, 10 Dec 2026 06:32:48 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
Cc: sashiko-reviews@lists.linux.dev, Johannes Weiner <hannes@cmpxchg.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v2] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261210133942.3155944-14-joshua.hahnjy@gmail.com>
References: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256026@kernel.org>
 <20261208111848.3155944-3-joshua.hahnjy@gmail.com>
 <87se067kl4.fsf@DESKTOP-5N7EMDA>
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
In-Reply-To: <87se067kl4.fsf@DESKTOP-5N7EMDA>

On Wed, Dec 09, 2026 at 07:35:35PM +0800, Huang, Ying wrote:
> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> 
> > On Tue, Dec 08, 2026 at 08:54:48AM +0000, sashiko-bot@kernel.org wrote:
> >> > v2 --> v1:
> >> > ==========
> >> > - Use a new iterator to check the limit against WMARK_PROMO + step,
> >> >   rather than using pgdat_free_space_enough directly. Thank you
> >> >   Ying for the suggestion!
> >> > - Factored out the check into "prefer_swap_to_demotion()" to make it
> >> >   easier to read.
> >> 
> >> [Severity: Low]
> >> This isn't a bug, but the patch revision changelog ("v2 --> v1:") is in
> >> the commit message body rather than below the "---" separator, so git am
> >> will keep it (and the reference to the non-existent
> >> pgdat_free_space_enough) in the permanent commit history.
> >
> > :p That's a mistake on my part. Forgot this wasn't a cover letter.
> >
> >> > +				    struct mem_cgroup *memcg)
> >> > +{
> >> > +	struct zone *zone;
> >> > +	int z;
> >> > +
> >> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> >> > +		return false;
> >> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
> >> > +		return false;
> >> > +
> >> > +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
> >> > +		unsigned long promo = promo_wmark_pages(zone);
> >> > +		unsigned long mark = promo + (promo - high_wmark_pages(zone));
> >> > +
> >> > +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
> >> > +			return true;
> >> > +	}
> >> 
> >> [Severity: Low]
> >> Can the lockless watermark subtraction underflow here?
> >> 
> >> promo_wmark_pages() and high_wmark_pages() read zone->_watermark[] and
> >> zone->watermark_boost without zone->lock or READ_ONCE(), while
> >> __setup_per_zone_wmarks() updates WMARK_HIGH before WMARK_PROMO:
> >> 
> >> CPU0                                CPU1
> >> prefer_swap_to_demotion()           __setup_per_zone_wmarks()
> >>   promo = promo_wmark_pages(zone)
> >>                                       zone->_watermark[WMARK_HIGH] = ...
> >>                                       zone->_watermark[WMARK_PROMO] = ...
> >>   high = high_wmark_pages(zone)
> >>   mark = promo + (promo - high)       <-- unsigned underflow
> >>   zone_watermark_ok(..., mark, ...)   <-- negative min, returns true
> >> 
> >> If watermarks are raised (e.g. via vm.watermark_scale_factor) so the new
> >> WMARK_HIGH exceeds twice the old WMARK_PROMO, mark wraps past LONG_MAX.
> >> __zone_watermark_ok() assigns mark to a signed long min, so the check
> >> passes even with zero free pages and forces swap on an exhausted zone.
> >> 
> >> Separately, if balance_pgdat() decrements zone->watermark_boost between
> >> the two helper calls, the boost is double-counted in mark.  Reading
> >> _watermark[WMARK_PROMO], _watermark[WMARK_HIGH], and watermark_boost once
> >> with READ_ONCE() and clamping the step at zero avoids both races.
> >
> > Ah yeah, I guess that can happen. Shouldn't be too hard to fix:
> > unsigned long promo = promo_wmark_pages(zone);
> > unsigned long high = high_wmark_pages(zone);
> > unsigned long mark = promo + (promo > high ? promo - high : 0);
> >
> >> > @@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
> >> >  	if (nodes_empty(allowed_mask))
> >> >  		return false;
> >> >  
> >> > +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
> >> > +		return false;
> >> 
> >> [Severity: Medium]
> >> Can disabling demotion here reintroduce cross-tier LRU aging inversion
> >> when the memcg already holds colder pages on lower-tier nodes?
> >> 
> >> prefer_swap_to_demotion() checks only the top-tier node's free watermarks
> >> and the memcg's swap availability, without checking whether the memcg has
> >> reclaimable pages on lower-tier nodes in allowed_mask.
> >
> > Yeah, this is on purpose. I mean, say there are reclaimable pages on
> > the lower tier. This still doesn't change the fact that pages that
> > should just get swapped out are spending extra time in the lower tier
> > before getting swapped out. Also, for the case that I'm describing in
> > this patch, the pages in the lower tier are only there because we are
> > trying to manage a cross-node LRU when the entirety of the in-use memory
> > fits in toptier.
> >
> >> When proactive reclaim or earlier kswapd pressure has already demoted
> >> cold pages and top-tier DRAM later rises above WMARK_PROMO plus one step,
> >> try_to_free_mem_cgroup_pages() still scans the local top-tier node first
> >> and directly swaps out or evicts warmer top-tier folios.
> >
> > Yes, I think scanning toptier first is indeed a gap for this scenario.
> > I do think that work to improve that (i.e. reverse that) is a good
> > orthogonal effort.
> 
> Yes.  I think reversing node scanning order in shrink_zones() can help
> when memory usage > DRAM and < DRAM + CXL, or right at the margin.  I
> thought about it while reviewing your V1.  It surprised me that Sashiko
> suggested that too!

Hi Ying!

Yeah, Gregory and Johannes were discussing this and I think we all
looked into it independently as well.

From what I found, one thing that I found was that memcg reclaim does
its best to pressure each node equally when the memcg needs to free up
space. This makes sense if each node should be treated equally, but once
we introduce tiers, I think maybe we need to revisit this.

The reason this matters for reversing the node scanning order in
shrink_zones() is because I think that alone doesn't really do much.
As I understand it, what we want is:
1. Try to reclaim all the requested nodes from the lowest tier
2. Reclaim remaining pages from the next highest tier
3. Until we reach the toptier, and then we try again from the lowest
   tier again

But instead what happens is when we get a request to free nr_pages,
we try to free the same number of pages from each node since we
ping-pong back and forth between the nodes up to 12 times.

1. Reclaim N pages from node 0, and N pages from node 1
2. Increase the value of N
3. Go back to 1, up to 12 times.

If we simply just change the node scanning order, we would just switch
the order in step 1:
1. Reclaim N pages from node 1, and then N pages from node 0

But it doesn't fundamentally change the fact that we're still trying to
free the same number of pages from both nodes.

I think what we need is kind of a rehaul of the semantics for memcg
reclaim, that we should apply equal pressure to every node within a
tier, but we should be iterating across tiers first.

With that said I think that work could be orthogonal, it doesn't address
the problem that we're seeing here in this patch, which is that we're
wasting cycles demoting when all the memory fits within DRAM.

After writing all of this I'm realizing that I'm speaking only for the
classic LRU case. I'm not entirely sure about MGLRU, I think the
behavior is actually quite different there...

Let me know what you think! Thanks,
Joshua
