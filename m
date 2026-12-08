Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730001;
	b=FlZ84s3uu0CuOXSU/8TOVzL6IwSBVpBDvopWKyH2Nu9ZrOK39V7bdh6zP+IFGFzachvC
	 Ray+6j3e30Gx+1/Y9VmFkGW7toW8eJyfPjxZvom72ZpQGdTjBbforq5rLfIycwujbS4Ks
	 v7v8PaA5Np+IjNzNZQjAMw7z6v9f0Gc03YUXR80ANopL/eIYlbp4Qs3tGtxY1FPswq+XT
	 sfJvJjqftS2z0xii3UIczZMg1uQ76MS4OFnjWEUx3TGnV2SiFNXDOyKjwACg0FvJh/sSP
	 D86Yi3/CXOwSslc6qprhxBbg2Vw9cc+zKUIyos4SEtxOKUrfHD2Goy61CObkd5VjFEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730001;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nDbEgdo9dolVlp+7k+dWC8ijDgENMnZX4FmI8Mlq1BQ=;
	b=xVwH7myR7qyGlKdj8EdGVrpYnDI8aN7p9s1j/CMHWBIv/VD7KtqY8KQozz7oRkRqYCjv
	 j15nZV1S4DrH6s6FPS/7OwL737oBRR82++eFbBRWhHngWrznSiBLSG3vY3DBkoiozZxv1
	 aTtCTIMnSRe8IHS03QWtQLpoAAQ0mr5gDB8jvpwSSfCAr5t73PEH1aRrBeIktMIdqmmv2
	 d4iKStxcKNrkj42gCURhod1xBPbg5pDuiJ0uwK7jdpIMmuHuY+r4yjhyTqARamm0avl1x
	 CoGdgJ75D3dMz1cleUC8ajNH7y/ffVLc9aHkhOVNdnPqN6FxrCSfRTFwZOiZmvrI7zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwVVEQgk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216E9606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 11:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwVVEQgk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DF941F0092B;
	Tue,  8 Dec 2026 11:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730000;
	bh=nDbEgdo9dolVlp+7k+dWC8ijDgENMnZX4FmI8Mlq1BQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mwVVEQgkfevQutLZkq7H+MaRwthE1eC9j9J6GiHlQn0qJf19t2XcGYuKzoOjV6raS
	 mNpZnlHmK8+veUuBDZ5HFvNnZDqUU8rWpA2Sg/kBIImvNZWgDG+dzq5LTGnJ9TLD9/
	 Q8pzMiYARLhAWy2LZvH+gZJDNyzy2yUCAQXV0LesKygs1Ax0rpvGZ1vNPCq3QnE4Fd
	 KsNFyq9dgayi9X0YaCfAQGDS3fT6CSjJgMZ9/G9Oxw6H52bdQbt5+1oU5zO70meB7q
	 a0ukDdkDCbKnIq/jNZ/2R4nURp9T+KfP32PBUrS7KEcgng+vLQn8chdU43WdrA++bD
	 Eopfte5p8nc6Q==
Message-ID: <82af9195-8c6b-4839-acfc-956a3d784fd5@kernel.org>
Date: Tue, 8 Dec 2026 12:39:55 +0100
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
Subject: Re: [PATCH 4/4] mm: page_alloc: convert a whole block taken by
 compaction_capture()
To: sashiko-reviews@lists.linux.dev, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>, Dev Jain <dev.jain@arm.com>,
 Rik van Riel <riel@surriel.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>,
 Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, kernel-team@meta.com
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-5-kas@kernel.org> <sashiko-outbox-256263@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <sashiko-outbox-256263@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 12:21, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: compaction_capture() traces extfrag before converting
>   pageblock
> --
> 
> commit 1c3a639e35903a88d2d63420768ecb832d505598
> Author: Kiryl Shutsemau (Meta) <kas@kernel.org>
> 
> mm: page_alloc: convert a whole block taken by compaction_capture()
> 
> This commit updates compaction_capture() to convert the migratetype of a
> whole captured pageblock to capc->migratetype when it differs from the
> freed page's migratetype, matching what try_to_claim_block() does for
> freelist fallbacks.
> 
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index bcd984d4ef700..be4f1c07b5c22 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -774,6 +774,14 @@ compaction_capture(struct capture_control *capc, struct page *page,
>>  		trace_mm_page_alloc_extfrag(page, capc->order, order,
>>  					    capc->migratetype, migratetype);
>>  
>> +	/*
>> +	 * The freelists convert a whole block they hand to another
>> +	 * migratetype, see try_to_claim_block(). Do the same, so that
>> +	 * pages freed from it later go to the right freelist.
>> +	 */
>> +	if (order >= pageblock_order && migratetype != capc->migratetype)
>> +		change_pageblock_range(page, order, capc->migratetype);
> 
> [Severity: Medium]
> Should change_pageblock_range() be called before
> trace_mm_page_alloc_extfrag()?
> 
> The mm_page_alloc_extfrag tracepoint derives change_ownership by reading
> get_pageblock_migratetype(page) at trace time:
> 
> include/trace/events/kmem.h:mm_page_alloc_extfrag {
> 	...
> 		__entry->change_ownership	= (alloc_migratetype ==
> 					get_pageblock_migratetype(page));
> 	...
> }
> 
> Because change_pageblock_range() runs after the tracepoint,
> mm_page_alloc_extfrag always records change_ownership=0 for converted
> whole-block captures, unlike __rmqueue_claim().
> 
> Calling change_pageblock_range() before trace_mm_page_alloc_extfrag()
> inside a single migratetype != capc->migratetype block fixes the
> tracepoint output.
> 

Addressed locally, the resulting patch:

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index c3e949053114..cd2c80343778 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -770,9 +770,18 @@ compaction_capture(struct capture_control *capc, struct page *page,
            capc->migratetype != MIGRATE_MOVABLE)
                return false;
 
-       if (migratetype != capc->migratetype)
+       if (migratetype != capc->migratetype) {
+               /*
+                * The freelists convert a whole block they hand to another
+                * migratetype, see try_to_claim_block(). Do the same, so that
+                * pages freed from it later go to the right freelist.
+                */
+               if (order >= pageblock_order)
+                       change_pageblock_range(page, order, capc->migratetype);
+
                trace_mm_page_alloc_extfrag(page, capc->order, order,
                                            capc->migratetype, migratetype);
+       }
 
        capc->page = page;
        return true;

