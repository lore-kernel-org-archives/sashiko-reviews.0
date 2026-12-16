Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418842;
	b=bcCMZMfHFCKtHtjJqI+9RZ3LCXGLnU4R90Wo6++7QZS92N8vbCNwdp1gj3M7MYjiXfq1
	 +GjYywBgInxOZsKppAVkRHNCwG/MWC1ZFFFIZ5vHQm7xpejQPFolbCTHEhumfIZJhoB8r
	 vwqRKd0qudFFWE3DaL8dpx0YZBZqoWZZvy3XyrqyBIiMxpD4hgyQC5/GNCoQVIEqr+05P
	 xgibEZK/LSA50jRqLHkQb6slVm0QPJOh5stOQBT03BLiMOaTCwbSWRGQnSCKwmuMzHdEe
	 B4AcrsN7XnnmIexr+zVOy3jImLcOECYHqHqLHTO8S6+LGfVXwavzWREL7398Tqd7Rqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lE50p4W41ucM5o47YeEWXQZ13cPxIvM3+rbzz/x6N1I=;
	b=upDUZXsb9jn5VAkSY+Yz0us3/rWIIgvtf2/dPy44Pft790SumdbA6gOT9scM4MV8KWns
	 aRr876qbV3PfsSYV0hkHWUkEgcXmlye364CQcqOMNKAwshizhF0H4C0qNdAq1ItcS8UQb
	 DyjttQfiC1kVT/bo38KCwndD/DB6bJ6bsDhEkz5e0DxBUr0WXobTEslQE5yT9H2KrvOga
	 yP87N91pJ8HWOaijx9RVosp4mL9pmOyjhsUxpZg4rZ3e6ytzJwr/u63Gr/J+SOjBhcr+C
	 Q9L36hhFDxNYYknzFK6k+cmvDcavAyXTKFJ61Da/gL+s/pMrX6VPPIJvgEMsoENk68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9GK8PIM;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4060A606A33A
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 11:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4060A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9GK8PIM
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-930c0f9c1b1so197008385a.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 03:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418841; x=1798023641; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lE50p4W41ucM5o47YeEWXQZ13cPxIvM3+rbzz/x6N1I=;
        b=i9GK8PIM/K5ENY0wPDm3+mk5blOf6PfaSTqZB0dXUyXcqXsIH+zAbzxOZH3vJ1A9rM
         QmH9Ee61LOWmVV5EO5GjyYiLs1C5Df7yh8w4dPilhiAscZiALiSMoJPpfycfai8WV6CU
         wt6Wb5I9w9Ci41kZXzZ53Ol+kHkqJGUvK70e4TBki8M1ySlRSP4uouGGfNDULxq7jl8R
         2i/EXgBgXdmWab8qmI/6/BeiOs0xQUqcapGXdLA6smRCDnfMSHvu86t8TRLGofVYhvvO
         Yqfe50gqugGx7UlHRmf8Szq6n2IZZlk1+08+f8qg2YxlcbXYB2BQMNXUc5QSic6fZbOp
         lE/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418841; x=1798023641;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lE50p4W41ucM5o47YeEWXQZ13cPxIvM3+rbzz/x6N1I=;
        b=gHQf1HpKrc6qB2Pt7s74iAHEhyOx1v+WgeGJskwGVC1xfLjWhzN29aQjzQ85XAlFjE
         tNu9VnIvHdYsFtR/VHOteuHJNksWyZwxX8PIIfc+FzWMbGZPSgl+Ppm/oTy6EIR0UdvK
         Haou+phJos3RM6WAoUNgNZpiWA7U4Fk+OHmWXwK4YkEQNt2aEUcyIppa7M3JyJQNWyi/
         iE4jEZQh4U6pHr80Pq3BGyrmjqfNiKGJQwi4no+b8RkfdwWyk9CdTVjyJfStjfFBUonq
         MuWZFcNpnM8yU9u8H9YmjRCG7UTH+QkeooVrbnyO3kNp8e7B1+haZNa8fjk3qa30LmN4
         XcwQ==
X-Gm-Message-State: AB4q+uGlTApyqQ6H2ZAd4LYC4IegPTI15OSzvmLBG+rtQ7VPMYN6x4bk
	EE76Kq5S0jOUKmZMcWXIUz1SrE4BtA97zJIbzmPRG7pq4gA7AbjtzEtR
X-Gm-Gg: AZFdTZenWOEs0RlIr+qqq8mUiQsu7b0wE0ZuIluv6U20k3oKjERlbnAbY5XWRmHTO6+
	Q/tmXkk++OZAzXotK20UdRTZxfu3LWgET/fL7jmp7Sm/D9zSuxjFg78mdOXt0vgSRe7umPtAU4u
	CUdc94Rca2xv8aQdS4XAReZ+wbRXFV4Ti8N/cWlW1HHmwbcrUfGLOobxIjN5+LsAXgqUSRZwzdN
	BJ3tiiG8vG5+8hJzBcZAh7aX6+c2nVvrCcc5Syu4o7oPzAEBq6QrcMAFCeCUpo65vt431MSvkJ+
	6d06qiLlVCIzzZh1GFuylowxpILGZuZw1cgPMf3qE0i/btcreZvHgtGM5JWJ1d3nPI9xID3ZP9K
	yTBBhlKkMx+0tr4fPHIDRd6ZpxyLGqnCksgOCpVAa96PJEJQzojUuJ7XbZclka7vKWslQxp9n+P
	Fr99Fy0aOkEsICu2WAfDKJ7jlXr1CSof0UytUT/Ucpu3rSdLyyyVqGNOY5fcNpXmQumZkSGhCGn
	OknwiV1SeZ4FFF/Ajy9TgqtQFcGC7k5V3NktXCp+vux+2EaNfoRjoHALC8gJJw0jrR0Myrtr73z
	/5rNdPWhmZdTHUPanceaAAfQ/L46eLggyoy5XmBJVHmSx7pWN9CPwXXMUJvS99VAp2ACUN+iGzP
	duBUWaw==
X-Received: by 2002:a05:620a:701c:b0:949:849d:e3c7 with SMTP id af79cd13be357-94d48d70c05mr375381685a.33.1797418839585;
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:c::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm153833285a.24.2026.12.16.03.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
Date: Wed, 16 Dec 2026 03:00:38 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <20261216105113.500509-5-joshua.hahnjy@gmail.com>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-270785@kernel.org>
 <ayFtdREbk3S8tmlJ@linux.dev>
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
In-Reply-To: <ayFtdREbk3S8tmlJ@linux.dev>

On Tue, Dec 15, 2026 at 08:43:13AM -0800, Shakeel Butt wrote:
> On Tue, Dec 15, 2026 at 02:17:39PM +0000, sashiko-bot@kernel.org wrote:

[... snip ...]

> > > @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
> > >  					      __GFP_NOWARN, true))
> > >  		return ci;
> > >  
> > > +	/*
> > > +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> > > +	 * watermark as the atomic attempt, so it is unlikely to do better.
> > > +	 */
> > > +	if (current->flags & PF_MEMALLOC) {
> > > +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> > > +		spin_unlock(&ci->lock);
> > > +		return NULL;
> > > +	}
> > 
> > [Severity: Medium]
> > Does skipping the GFP_KERNEL retry under PF_MEMALLOC drop kswapd wakeups
> > during reclaim?
> > 
> > The atomic swap_cluster_alloc_table() call omits __GFP_KSWAPD_RECLAIM, so
> > previously the GFP_KERNEL fallback was what called wake_all_kswapds() in
> > __alloc_pages_slowpath() before bailing out on PF_MEMALLOC.
> > 
> > Reclaim paths such as try_to_free_mem_cgroup_pages() enter
> > shrink_folio_list() with PF_MEMALLOC set without waking kswapd themselves.
> > Under vm.defrag_mode=1, when free movable base pages stay above WMARK_HIGH
> > but whole free pageblocks are exhausted, kswapd and kcompactd stay asleep.
> > 
> > Repeated swap_cluster_populate() failures in folio_alloc_swap() then force
> > THP splits (-E2BIG) or fail order-0 swapout (-ENOMEM), which can cause
> > premature cgroup OOM kills despite free swap space.
> > 
> > Passing __GFP_KSWAPD_RECLAIM (for example GFP_ATOMIC | __GFP_NOMEMALLOC |
> > __GFP_NOWARN) in the atomic attempt would preserve kswapd wakeups under
> > the held cluster locks.
> 
> I think this is valid i.e. skipping wakeup of kswapd, particularly on
> vm.defrag_mode=1 hosts. Also its suggestion to change the first allocation to
> use GFP_ATOMIC seems like the right thing to do. Though page and slab allocator
> has moved away from "lack of kswapd-wakup gfp flag means no spinning" model but
> I don't see any reason for the first allocation to skip kswapd wakeup.

Thanks again! Yeah, I think that makes sense. For v2 I'll make the
first allocation attempt use GFP_ATOMIC and then still skip the second
retry. I think both combined should make the allocation more reliable
and spend less time wasted on a useless attempt.

Thanks again!
Joshua
