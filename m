Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842640;
	b=KN0rh0F13+5Q1pCGBivbLtkfaONPcLqxDd6vuP6k6rH5iuk+E+MCxrHNCosbpu73hb7i
	 LymFtLJ5UUYwnRWpVFpp/66HSmwsM3/IoEoH1qclvunwrkm4dYu3H6NYdeu6qAHcp4VhW
	 YSPc6iss+SQZpqcIIdNRW+yQghcthtg0l2jYT4+OigoOvMj4MN86wPfTAcW1rbud/aPBP
	 2IdDvM0MzO3t4Xk6acWtMayGU0pPcf6rmrizyEj9jQgNjID2+CxSvXUkq4q4UnK4exJaA
	 e4/ioreA4h310XiMgXkJrSw/QyHTXVnCsZinKk3e+gZ2SZLmw0+48Enlm5DCl3+76Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842640;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=f4HOlXX3PUbZ/yXHNabBapaoTnAzKtwtqrtHgdgW0sQ=;
	b=NvUkP0au7aPs7WhC31R92i8Wnb18EiyfQ0a2ZVxrUD1YAncg7LBMvE1ga08hc1HJQQ4J
	 fQlC/aEPLE/5U5zcYZfl9OQE0jCRCzty5ugzvd1OCt6RVCOsOP06rb/bQMzXRzqzJThbC
	 uutBwhfq2fP3mcN2JL+wq1ArZMC2QeWmrhavxSjbYdzoaHfKucktPu0TUl56R33Aw/OZ5
	 8ud/on7hRWZUjvHYBRTBPiwci91Y7SfxAkqinwBYFX5e/XwbcZBAoxxJUMYf1BgLDdP2Q
	 KnBTiTaWyNcvHjkvyC6g3Ipp25nT/qv/ywrDVdB26PGRhXUIeLL/Unm8L2IuIXSZHEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAYswej8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE8D606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 18:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAYswej8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E6A1F0092B;
	Wed,  9 Dec 2026 18:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842639;
	bh=f4HOlXX3PUbZ/yXHNabBapaoTnAzKtwtqrtHgdgW0sQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TAYswej8pSU7ZsUGVZln4ZPcpIKMnda0ji58FvrqDYdW6zc0MfN6YRgBPJ/0xrNIu
	 XxYmY3eCZtzO5Nqlm5/6fRb3DSqbYCvTV69vXaKefM1y4ad3Jh7ZJHsYXiuYY5bC0L
	 SgiHbpkN8CT991n9zYSp4/froOWU04MUpXDocm8JTUHLrPs+rzLxitSwB2jXYhKJPe
	 h5kC8pz7oey3a+CNjlVdQgGY6c6/dlfdBUKGiSO4AKSIz7pWSvR4yCtGm/RPknII6P
	 nOwnBTu5vioSljOKMecQ3WnvowGBOJbH8O8h+LpgjLl/ZcRunKAdQeyyxCUZYkYydl
	 VQkO1K7Wk+8Ew==
Message-ID: <df97adb3-f6a8-4420-b78c-20e13aee8aaf@kernel.org>
Date: Wed, 9 Dec 2026 19:57:14 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm, page_alloc: honour defrag_mode in the bulk
 allocation
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev, Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
 <sashiko-outbox-259336@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <sashiko-outbox-259336@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 19:12, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: alloc_pages_bulk_noprof() skips ZONE_DMA32 under
>   ALLOC_NOFRAGMENT
> --
> 
> commit bcb9e5780c28040c22e28d1a031b5556d5af6d0a
> Author: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> 
> mm, page_alloc: honour defrag_mode in the bulk allocation
> 
> This commit adds a call to alloc_flags_nofragment() in
> alloc_pages_bulk_noprof() so that bulk allocations set ALLOC_NOFRAGMENT
> and ALLOC_KSWAPD the same way single-page allocations do.
> 
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index aa905f8e48894..79c236636ca74 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -5227,12 +5227,14 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
>>  		goto failed;
>>  #endif
>>  
>> -	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
>>  	gfp &= gfp_allowed_mask;
>>  	gfp = current_gfp_context(gfp);
>>  	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
>>  		goto out;
>>  
>> +	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
>> +	alloc_flags |= alloc_flags_nofragment(zonelist_zone(ac.preferred_zoneref), gfp);
>> +
>>  	/* Find an allowed local zone that meets the low watermark. */
>>  	z = ac.preferred_zoneref;
>>  	for_next_zone_zonelist_nodemask(zone, z, ac.highest_zoneidx, ac.nodemask) {
> 
> [Severity: Medium]
> Can setting ALLOC_NOFRAGMENT here cause alloc_pages_bulk_noprof() to
> repeatedly fall back to single-page allocations even when ZONE_DMA32 has
> plenty of free pages?

FWIW I don't think we care. Bulk alloc is designed to be fast if there's
enough memory, and otherwise there's probably reclaim going on anyway so
peak performance is off the table.

> On CONFIG_ZONE_DMA32 systems with defrag_mode=0, alloc_flags_nofragment()
> sets ALLOC_NOFRAGMENT when ZONE_NORMAL is preferred and ZONE_DMA32 is
> populated.  The zone loop breaks on ZONE_NORMAL because
> zone_watermark_fast() checks aggregate order-0 free pages.
> 
> If ZONE_NORMAL has no free pages for ac.migratetype and no free pageblock
> to claim, __rmqueue_pcplist() fails with !nr_account and jumps to failed:
> instead of trying ZONE_DMA32.  The fallback __alloc_pages_noprof() fails
> rmqueue_pcplist() and rmqueue_buddy() on ZONE_NORMAL before using ZONE_DMA32.
> 
> Because ZONE_NORMAL stays untouched, each subsequent bulk call repeats this
> 1-page return and three failed ZONE_NORMAL->lock acquisitions until
> ZONE_DMA32 is drained.  Hot callers like __page_pool_alloc_netmems_slow()
> then degrade to one 4KB page per call with lock contention on every packet.
> 
> Continuing the local zone loop to ZONE_DMA32 when __rmqueue_pcplist() fails
> with !nr_account would preserve ZONE_NORMAL fragmentation protection while
> still allowing bulk allocation from ZONE_DMA32.
> 

