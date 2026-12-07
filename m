Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642099;
	b=ROb7fHIEmYfT/n0zrPR18f+ZAnaX4HYVQGJL0lNBb32yBMD0wgeIAVBDKS1IIxMGCfa1
	 xMvb8RVjf347lBYtn0swVo7NTU6ZFyaFAmIgP8k7ax8r5mYV5iU8LkILYpJPCczgsjVQz
	 8kNoDjbMOdyQCkGnBdaHCVYUmwigC0pBKMyaZAARETWZ8muwoz5qgB90W14+8fgWXOiGF
	 enkFnG7gUmueruge7JUR+qMedJYHqBVk7IF3NlfEoAng/3UJSY1qzi6qJ1N0nO5OQP0fS
	 uZADFSWjIzFkUEiGmTgznQk5/jnUZPWAPBvLrle58sS5YkB64NeEcCrEpxQug1GH1Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642099;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bMJhZO7ru4WszN060gCa+5DHAcXwwwRwhPkcGvVTgiY=;
	b=d5t8Y9vrtnFyLCHpfte6rT8em9qiqXeY0y9tqJji37RAZGtz7uRSzi+22/GysDRwYH2N
	 EHSKgr7C47mcSwykULvkcyNu8uvNqFPwPPBnruLQkQgZ9fLvipRCWHb6oK+ObcHuXJ6aD
	 qGQPTn6R9+lg+z9mfAtcRIv/Lv3BGEC7+0+mvVTxpLlUivsYP0nPDZU2/XZYuonZ1mHST
	 xSPM3GuEOqNMhyXANGTRflmH7UC+/+dRoqMdmxxwiIpJVX1FdzM9Fj77p67OvndvoXSqE
	 7VqgbVPsbKxFxgC1vL4uAfjZxTaSrSSsciFC1Q87DnQwVDBtHOOmwixIX9nS6KHaZiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=GC1J0oim;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367AA606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 11:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=GC1J0oim
Received: from [192.168.0.43] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 5F61E448;
	Mon,  7 Dec 2026 12:12:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796641932;
	bh=VK4ip+R8ltd4Yr11Gdl8AtCj4Mx18tJIJTZzGzKZysE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GC1J0oimA4e2CAsoeMp2SBPnJx5Utez/BAvkvaAcno7nBnzoNRNMoxye83fD5zxuB
	 jFvzMVkb5Ow/uWm1n7vXZl8A+hK0nuzYNjHvENxkph35pDfIbt3sItOTLVlwnqegmh
	 CwDR+pzGXXvMHBP15DrLKlKFLm+9sgqGJ5+n2n0U=
Message-ID: <dd534620-b68f-4d7f-8af1-2d01fb92de9d@ideasonboard.com>
Date: Mon, 7 Dec 2026 11:14:51 +0000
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
Subject: Re: [PATCH 2/2] mm: cma: Pass ACR_FLAGS_LAZY to
 alloc_contig_frozen_range()
To: sashiko-reviews@lists.linux.dev, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan
 <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, hughd@google.com, kieran.bingham@ideasonboard.com
References: <20261202-lazy-cma-allocation-v1-0-af432f823fbd@ideasonboard.com>
 <20261202-lazy-cma-allocation-v1-2-af432f823fbd@ideasonboard.com>
 <sashiko-outbox-248086@kernel.org>
Content-Language: en-US
From: Dan Scally <dan.scally@ideasonboard.com>
In-Reply-To: <sashiko-outbox-248086@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello all

On 03/12/2026 15:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: cma: migration thrashing in cma_range_alloc() on
>    ACR_FLAGS_LAZY pass
> --
> 
> commit bff27908fdd0da13045bbc4d2d80382f106a9a63
> Author: Daniel Scally <dan.scally@ideasonboard.com>
> 
> mm: cma: Pass ACR_FLAGS_LAZY to alloc_contig_frozen_range()
> 
> This commit reworks cma_range_alloc() to attempt contiguous allocation across
> the CMA range with ACR_FLAGS_LAZY first, falling back to a second pass
> without ACR_FLAGS_LAZY if the first pass returns -EBUSY.
> 
>> diff --git a/mm/cma.c b/mm/cma.c
>> index 0c97aadcfea40..22a9c203cafb9 100644
>> --- a/mm/cma.c
>> +++ b/mm/cma.c
>> @@ -706,9 +706,10 @@ static void cma_debug_show_areas(struct cma *cma)
>>   	spin_unlock_irq(&cma->lock);
>>   }
>>   
>> -static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>> -				unsigned long count, unsigned int align,
>> -				struct page **pagep, gfp_t gfp)
>> +static int __cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>> +			     unsigned long count, unsigned int align,
>> +			     struct page **pagep, gfp_t gfp,
>> +			     acr_flags_t alloc_flags)
>>   {
>>   	unsigned long bitmap_maxno, bitmap_no, bitmap_count;
>>   	unsigned long start, pfn, mask, offset;
>> @@ -766,7 +767,7 @@ static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>>   		spin_unlock_irq(&cma->lock);
>>   
>>   		mutex_lock(&cma->alloc_mutex);
>> -		ret = alloc_contig_frozen_range(pfn, pfn + count, ACR_FLAGS_CMA, gfp);
>> +		ret = alloc_contig_frozen_range(pfn, pfn + count, alloc_flags, gfp);
>>   		mutex_unlock(&cma->alloc_mutex);
>>   		if (!ret)
>>   			break;
>> @@ -786,6 +787,21 @@ static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>>   	return ret;
>>   }
>>   
>> +static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
>> +			   unsigned long count, unsigned int align,
>> +			   struct page **pagep, gfp_t gfp)
>> +{
>> +	int ret;
>> +
>> +	ret = __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
>> +				ACR_FLAGS_CMA | ACR_FLAGS_LAZY);
>> +	if (ret == -EBUSY)
>> +		ret = __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
>> +					ACR_FLAGS_CMA);
>> +
>> +	return ret;
>> +}
> 
> [Severity: High]
> Can the ACR_FLAGS_LAZY pass thrash page migrations across the entire CMA
> range instead of failing fast when movable pages sit in per-CPU LRU batches?
> 
> In __alloc_contig_migrate_range(), ACR_FLAGS_LAZY only skips
> lru_cache_disable() while still running the full pageblock isolation,
> reclaim, and 5-try synchronous migrate_pages() loop on every candidate window
> in cmr->bitmap:
> 
> mm/page_alloc.c:__alloc_contig_migrate_range() {
> 	...
> 	if (!(alloc_flags & ACR_FLAGS_LAZY))
> 		lru_cache_disable();
> 
> 	while (pfn < end || !list_empty(&cc->migratepages)) {
> 	...
> }
> 
> When a window contains a folio queued in a per-CPU LRU batch,
> alloc_contig_frozen_range() still migrates all other LRU folios out of the
> window (or retries migration 5 times if the batched folio is file-backed and
> already has PG_lru set) before failing with -EBUSY. Because
> lru_cache_disabled() is false during the lazy pass, migrate_folio_move() ->
> folio_add_lru() and folio_putback_lru() also place newly migrated and
> put-back folios into cpu_fbatches.lru_add without PG_lru set. If those
> destination folios land in higher unisolated MIGRATE_CMA pageblocks, later
> windows in the same lazy scan fail test_pages_isolated() on the folios it
> just migrated, and when bitmap_count > mask + 1, advancing start by mask + 1
> repeatedly re-isolates and migrates overlapping windows across the same
> un-drained folio while holding cma->alloc_mutex.

Hmm, ok, perhaps alternatively we might use the flag to attempt an allocation via 
alloc_contig_frozen_range_noprof() that skipped __alloc_contig_migrate_range() entirely...which I 
think would mean that allocations would become much more likely to fail but could still succeed 
through the "fast path" as long as none of the pages in the given PFN range needed migrating.

That does perhaps make the change less valuable as a whole though given Hugh's series should 
supersede it...does anyone have a view on whether it's worthwhile?

Dan

> 

