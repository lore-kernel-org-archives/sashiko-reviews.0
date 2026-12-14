Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239166;
	b=anO1KnYPWkmhaglHjO7LPHpinqTzhSmX7b7S8eX6EexRjI0argVRfIlWfj9V1/h35201
	 AcREHwlagLbDq353nmmqOId5uyyc01Dwz32I+OhvQkXXI4rRQD4LRphqeSn+M65JbAEAu
	 94hkvp8AGMayuoiRbJJvNi0yF+JF6alR/FUzkkqdnDGDkTm5SS4zHXFFwZMPV3S9sp242
	 djNc+eggW0Xv6VT0A3zm3sAaPWsmbpswR0sQWl8TfjUCd1qmXXTUpxYIh5mLyhb6GWj8G
	 aSQ/TIjNyuK85jA1h6QKENmX7xuLl5L77JA+cX4pM2CLa2FnIEEdLYy5IMBb39GaQBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3kuRewjSYYwqur7wEQiOjlhZn44LUm+zMz3WOmkrcPI=;
	b=AQkuJS9/sZGOdq/7mJJuWja8zsKborXcSMSO75rdczWbvcqiZuMbtxvXuIqlBSjIAhso
	 lPAo/6FqI7WeCcJJXOBv7upU04ewvOLbDzU4mnqlvrmztSp70nh58zGosewN33EzmyNVV
	 9Vea+bf8TjvTgzZ9Ogyqna6wi/Lvvvy24l4vulkDr7CIBerUkaPjRC6z1J4U0FEZoFVxy
	 UNLXWfxvJz287WZQKmx1ZMBncmN2psbJqq97BidKaeOM0H4MhFM228Pan4/NbMFJfy32u
	 Y1rB0N5vYLkIFuRpoQ7CKDadKJdyDGyi/Ly2dIy7IDxf1u3/Glg/XVvNoIAId/JNjjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IN+Q4uIu;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7CA606A329
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 09:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7CA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IN+Q4uIu
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so2217999a12.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 01:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239164; x=1797843964; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3kuRewjSYYwqur7wEQiOjlhZn44LUm+zMz3WOmkrcPI=;
        b=IN+Q4uIuZjssrcM9e04/5WZcb2GFR7UXHP6ugcWuJ34GaB6iSTbr9AimGO8st0+YRn
         9v0QZJdafE9pETpTCCZ47PdGEm1dXm2Oxz/gAA1l54cmbyl+b0d216Ta+qDmkLaik+RX
         RyyojFQv61597js83j+LFu26qrOcI/j0ZPAM2KDJY2vCQVn3z+OOWwNtkE1cF0E+UT2c
         t0gIuSyw/Jl6+eFDmT08wDinxnOSC/hW5Zk8nOYYkq0xB4R5+nh12JEfb/4dIYHKDf/o
         Tmmwt4+Zs9IhdUQaUMJ4Bxmr46H94/vF/4YTvRleqTncu1aBnD3mrTSv265sAiIbKraC
         ImBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239164; x=1797843964;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kuRewjSYYwqur7wEQiOjlhZn44LUm+zMz3WOmkrcPI=;
        b=tmScCJlOL4K4mKBTrrIHWw2n29kpuWUxnLCA2Jk/DbpgZ87IWNNqtKfIJhe9Q7S33H
         eEBN4pefw3L80D04Vp9yYv38n1A3aALGIpRE0qJKfM6Iu1lfQZLIBMOMpHamCJXkB2Oc
         P3WAJzQhd2Pl3LR3STg/uHhhBSOQBnjHIUgkODwkHtzOtn0fxCgYxJpEYcih0SVCETWg
         mNJO9DvcuEynFo/fSAET2Z73EQheuED9QuuYhZn1uMWdf9MMsROmlE4/SGr9kezxrKKS
         CINwio3fh99LA5PTZQzqY5KP2GEBZg8a1788n3SmqKM77GYeEmjJLPQGjTaQs++3r3MT
         ci2g==
X-Gm-Message-State: AB4q+uEzDT7jSXU7QtXMS7K/1ZgpAAIEyToI0uvUZfZFWB3WveQoUn6k
	1nNm88upX/UHvUGJoG4rhtxeYZZpRObVLUApos/KsYiMxAx/7pTmPkgqOpK3EBYe
X-Gm-Gg: AZFdTZfoV2fkARTDZNooGzWVs4An1rSQ8HshgFDLREGG3OeNyrCApsn9j0v5i258jwc
	0hVFKWlTiqHk3D9qhD95L0ie504gU7JBJOS4tSySYT7MWDiesyyfGMZ3OigspVREeMyqZRXKX0N
	2uN/kTSGoleSPVYBJZHN6/877lfk0qTy8JyClDh0R8Jx2rms/nByUusW4IUC5ArYrwz8VD7nUbs
	gHRd2lBaIgl6QFAXbO81NxnnIkn7WwmeHrJhXHFSXzwcB+E5uAqoSrCQbUJylnXXwhtYfA3y4C4
	EO9MieyiWwa1R1vHu90oT5+FTZkoIxKMz/i4XunX3ERkgjLk7h6hqRofMkCfHpqpGexbKgDeW4h
	hwRM1jWbWB+i6fHOBUH+MiaWtYM+aKCtzEXye9d1zMYMJmvpBXyVp494aMqfB1hDxuuel+jolfQ
	k/xzasKUUDGj6LHz8ifbBrMIaQoMRv8m8hKOjT1RR33oG3zoMO4x639fX+V2sBGmLpqv/PNhee2
	C2yg5qiQ+aKPK05505QVYS0dENO2JQJ3lOLwhk7IGLuNUG1onumWIhmdpJjtFpcEVbAcA==
X-Received: by 2002:a05:6402:2753:b0:6b7:8ace:4be0 with SMTP id 4fb4d7f45d1cf-6c36bea92f2mr2952728a12.15.1797239163670;
        Mon, 14 Dec 2026 01:06:03 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acba171sm1924237a12.1.2026.12.14.01.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:06:03 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Mon, 14 Dec 2026 10:06:01 +0100
To: sashiko-reviews@lists.linux.dev
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax-xeXV4iji5BvIJ@milan>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <sashiko-outbox-267152@kernel.org>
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
In-Reply-To: <sashiko-outbox-267152@kernel.org>

On Sun, Dec 13, 2026 at 06:55:24PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: unconditional vunmap_range() on __GFP_NOFAIL retry causes
>   TLB IPI storms
> --
> 
> commit b9d1603083b337bbcc7556648ddc86e8b6a6847c
> Author: Uladzislau Rezki (Sony) <urezki@gmail.com>
> 
> mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
> 
> This commit adds a vunmap_range() call in __vmalloc_area_node() before
> retrying __vmap_pages_range() on __GFP_NOFAIL allocations so partially
> installed PTEs are cleared before the next attempt.
> 
> > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > index ad519419664b4..03ebac479ce77 100644
> > --- a/mm/vmalloc.c
> > +++ b/mm/vmalloc.c
> > @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
> >  	do {
> >  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
> >  				page_shift, nested_gfp);
> > -		if (nofail && (ret < 0))
> > +		if (nofail && (ret < 0)) {
> > +			/* Remove PTEs before next repeat. */
> > +			vunmap_range(addr, addr + size);
> >  			schedule_timeout_uninterruptible(1);
> > +		}
> >  	} while (nofail && (ret < 0));
> 
> [Severity: Medium]
> Can this unconditional vunmap_range() on every 1-jiffy retry cause TLB
> shootdown IPI storms under memory pressure?
> 
> For GFP_NOFS | __GFP_NOFAIL or GFP_NOIO | __GFP_NOFAIL callers, page-table
> allocations in __vmap_pages_range() can repeatedly return -ENOMEM while
> reclaim is in progress, even before any PTE is installed.  vunmap_range()
> still walks the full range and calls flush_tlb_kernel_range().
> 
> On x86 without INVLPGB, flush_tlb_kernel_range() sends a synchronous IPI to
> all CPUs (escalating to kernel_tlb_flush_all() above 132 KiB) up to HZ times
> per second per retrying task.  When mapping fails partway through a large
> allocation, clearing all installed PTEs also forces every retry to redo them.
> 
> Tracking mapping progress to resume from the failed address, or skipping
> vunmap_range() when nothing was mapped and unmapping only the mapped prefix,
> would avoid these TLB shootdowns and repeated rework.
> 
This is the plan. As of now it has to be fixed first.

--
Uladzislau Rezki
