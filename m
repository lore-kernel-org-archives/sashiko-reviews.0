Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833927;
	b=YhTKCvvfWRXbm6U1gwWZ7uopBKa8bcJGKAiwLocS4u+hLIKn3bNNb32i+30rml7COf4w
	 5x3oMXgjXET5FB5iH13KYa5mo5ouVyze/iC26zJwks6EgOiNawWULrrJ7JXpGRr1/RwB5
	 GjWUSIDrMrKg+T0SN4hceRkoVDMgE6IcyU3uZKyI50OfKok+qcWhanturDy8Nhkj1DIEK
	 NQsadycqdcwqbSYcRtPUkMwzDqlb+1vpG7RFMrmxKwcndBj9g2CFJ4bWezhVccUe6aNnl
	 xX7Gs1hyB0Kcz8rCZ6OUkitrDjcKjSFp5ULUvZYFTWuTSAeHONGy8d5QNUbCwdDjGTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833927;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F4v7L7tm4syVpeXVpExDXujU5IeQt9mRROizP+VFfwo=;
	b=2+fe46PXdJO6WJA2nbUcyuLP+AhAdDGHNc1Xq2V0ujDJISkk4vmLxr1GirCI6XnNie3C
	 xpaTxDmmwapdBwefUzpgEl1bXhlqOtavrRvo0mX395Tc+ryW6/xOUktEdO52Bc0UGmR3v
	 hDL4tppd5zOgRKz6maaCfd7elTadHxaYxxUFuObMgMtbVr4AHdsvJQBJD+H+Jm/MUhXcZ
	 7zObRFKtBotOBTzGnM93b2eKYjhl2LH3o0GI2thC7IJVQwqB0J0sWnblUpJfNt0hW08yv
	 Z/avnLvJPYCnvucmI/MciDIav2CsFweDJ1zR3yzH2W/Gw5iXL6Y6hu7aAKMeb424YdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8pAxH7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293EF606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 16:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8pAxH7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534021F00936;
	Wed,  9 Dec 2026 16:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833926;
	bh=F4v7L7tm4syVpeXVpExDXujU5IeQt9mRROizP+VFfwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T8pAxH7wYIbKB/xCsJHK3XMtMbLTnoEAFmrCOdpw0+Aq8wHUyvz5JW1Rh3CV8lsba
	 8fTEV6gM2ndxGAqbCzQoC/IlOS3P9GGrCvba7QK+OhLS5TSxJcYl+X/Ya1qQ9hre8u
	 oSVKePWoajNoHQxgWHSEI+L5yfmnj6zFywJClM1QwBheEVGKQbhySpZkbR16qLdKkJ
	 8+uQPIZL63/DWNFmhqoQezKlW7tC/D6WCNrGd5ehcKK7ME7CGDNbmdfb2xSUv94t2I
	 sT2QThnxy1/EfL97qHGN89X+/8hXD08kt6mmXaqoqQMhxeFG9xX8hhas6OI1UJZjZm
	 Lno2emhGwS51w==
Date: Wed, 9 Dec 2026 16:32:04 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, 
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>, 
	Qi Wu <shijing.wuqi@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Mel Gorman <mgorman@techsingularity.net>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH 4/4] mm: page_alloc: convert a whole block taken by
 compaction_capture()
Message-ID: <axmBnaCTfy-CISWs@thinkstation>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-5-kas@kernel.org>
 <sashiko-outbox-256263@kernel.org>
 <82af9195-8c6b-4839-acfc-956a3d784fd5@kernel.org>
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
In-Reply-To: <82af9195-8c6b-4839-acfc-956a3d784fd5@kernel.org>

On Tue, Dec 08, 2026 at 12:39:55PM +0100, Vlastimil Babka (SUSE) wrote:
> On 12/8/26 12:21, sashiko-bot@kernel.org wrote:
> >> +	/*
> >> +	 * The freelists convert a whole block they hand to another
> >> +	 * migratetype, see try_to_claim_block(). Do the same, so that
> >> +	 * pages freed from it later go to the right freelist.
> >> +	 */
> >> +	if (order >= pageblock_order && migratetype != capc->migratetype)
> >> +		change_pageblock_range(page, order, capc->migratetype);
> > 
> > [Severity: Medium]
> > Should change_pageblock_range() be called before
> > trace_mm_page_alloc_extfrag()?
> > 
> > The mm_page_alloc_extfrag tracepoint derives change_ownership by reading
> > get_pageblock_migratetype(page) at trace time:
> > 
> > include/trace/events/kmem.h:mm_page_alloc_extfrag {
> > 	...
> > 		__entry->change_ownership	= (alloc_migratetype ==
> > 					get_pageblock_migratetype(page));
> > 	...
> > }
> > 
> > Because change_pageblock_range() runs after the tracepoint,
> > mm_page_alloc_extfrag always records change_ownership=0 for converted
> > whole-block captures, unlike __rmqueue_claim().
> > 
> > Calling change_pageblock_range() before trace_mm_page_alloc_extfrag()
> > inside a single migratetype != capc->migratetype block fixes the
> > tracepoint output.
> > 
> 
> Addressed locally, the resulting patch:

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
