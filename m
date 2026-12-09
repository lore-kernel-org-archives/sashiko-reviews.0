Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814487;
	b=J8k+M6ut+WJeOnqimr8SQ+vu9sYLQLlQWM4p7JZ55OId/Zl6wiXHTr59xWLLz+Tut7bz
	 pp1fZFv0CLju2uXQGHOVX0+PUAHF9ydKntWd+/BCw/Hw6wRBpwsxRku0yPPTZ9esO47x2
	 zV5T9/rE5tOtvj008zW0T+t8mvL86mcD+op42PNbDphhGItd3Cs7KcwBuWHSKANXFm0I/
	 vltLLiZ0VSgBect39k9/TUoKO6tMV1w258Vb2VQ/pWKiBV3pG1Qj4kWL6EFqPxHUKcYOj
	 jFCdfSZUsFGhsDY+AYzSL37CsVK7ob06Qu65hCW9RZxVqunOLe39E8S14UJNtDjOQhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=qw8WAMaq0hxDQJid8co5ahbRiO70dGz1jFNt4OEXL2M=;
	b=IQ42m+3OIp6ZodEnKrAJZ0KkTA7o9+E7SQKFCDMGgUk6jPKWlFqk47LfWKS3BZCRYGLH
	 IoQx/bmSaLqMm0KL+t8QiB19QVQiXP1pI09LkSexB9I9nWoa+qUvAHPj5dIpLla9qF93g
	 jkaz1q4He82X28b+zty594ifgsCrYAi4whsMhMlP9dIOFWLpQQkU0ISQFo+6GTH0G3RX9
	 HrzEduHRcv3/m5asuK9/LN2098740lRHTHuR/JGmNoHukURHgcF/O2ZcYDE4+asJP1qsy
	 tsnIXbbqIk4T83To6lipIn9BzY3WtQshvJA0lBI5SPUnn2WJyYgJiCkZLOXkY0hIaGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L3++e+/n";
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41905606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41905606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3++e+/n
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ad1db7e31so1321361eaf.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 03:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814486; x=1797419286; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qw8WAMaq0hxDQJid8co5ahbRiO70dGz1jFNt4OEXL2M=;
        b=L3++e+/nrp1Y7T4Wex2UF4tih03/LHzF9UmKxuM5JRw2wQjybVFxr4d4Li+cTP3DOb
         ks+/7HgyTXB7Tzqvf88Wsl1Ghvx7nfLm1VgnmkXYq9Dq9+HYaSO+o1p2LdLahXG0Xj/S
         ioZhR5PE/E+AvaSvXDVuyk5zgQshdns8EW/B1b2tfr8+FDAWBM4iwc+wGZXvz+727Cx4
         XCdc8nI5e0lN2ZFlJ8/A24QMxLMNRyEbXJI8OnMHUkfawyDXEGm58xkO09sIkrzSAYTe
         ZIY1F1n9vj1iI8CUCbtnJ8gyhzI0Zi3Dj8w7sVmRRhTOJhnRnIMxird7CShhh6omG4f0
         Ityw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814486; x=1797419286;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qw8WAMaq0hxDQJid8co5ahbRiO70dGz1jFNt4OEXL2M=;
        b=p0rFmDB1uQgZ5tdJqo0vtmTvdXD6yqJVLDCCaeqlTXg5RJedEE9r3zHj1gxl9oqt2k
         frOU3DBZ38u7p6KmF2j6gTlPR5sPkSjiMGeK4Ys0tjqmLPUts10qCDl7kNW0c4mtiTXt
         J5WjkLIy7kS/YhI6yajiqDGTxY9FG9yfVKVrCa8FfciTEls2koubXrjEmJ/W+dFdRQyF
         ITaR770rOFDRht5t6xPlmo4hWlZM3D/4vHM/J45Qq2Z5w70MehZDpl/ZmDoRC4vPHSjh
         +KGimJaf5Qfdkok9xCAJTED3HyC80xCc/wswlvApcl7RkiZsYRs0tO0mI2IuRsTYlidB
         HffA==
X-Gm-Message-State: APuU4Z8NO1UoBURfd2fZ4ylHUYzXzcjm4NI1mwtK1vahX5Srl3GQRrBY
	G7O1XT05rhghXgB4Htv9MTGtXxchFM8FYhrBqb4FIy8tjEy+6mEm6H8eeMAUjAYH
X-Gm-Gg: AZFdTZfr1g+0A4wfjwqRUdBOlIAepvbeIaTdPBfhMSLXD14vda1eOD7BigzmXU/gGhZ
	GtPEFsD2K9W1axO4cMhCnOwZPWArKgIBXc7EGk1l9yX10rYH2nufUsm8XfpsUfIzhxs1gQmeEeL
	piTZsGpsLKKK8IYKB+EGKSb1Po+ZlafV+7VmK7fnEXYxor/sGakkWkjshtk3DSKJS+22yjs0lq1
	O2a4D262Wflh1T8AnTl/8CimwRRZqWCpCMSjUdsnqzbfeJCqTP3M4PC5f/fShphMeN9bg+Q3Ok/
	9LKPJfHSgPWwVxCo4s+9QrN5zSoZ4wJZa148BMkRhEVaBx+Z48pdGvyBd/FksDGxL2QKx5Ylqe+
	nNK41WB3kztk0cIeQdP23xMaBAlcZbhKfLlFzga43ZIdAyi+9TymatoLLShdjWp+a5FjaROrzv7
	vN+jdUO0eP20Su5b9gjbZkOCv/PYAIwqyFQTUto5k/xOAMq5bVlvPSTiiO+XLGhmaSqoeWsp7I0
	gNhoPK4JnGC1TJUCDKkHfygwThl4m5QLdDBu5FzrdM7DTGsszCLxOVfAebYK9U69YxM1JLC0ZSx
	Kkyp/+ygIagPcFylRqdx2lymReMFUJ1nhEzPTKepDf6EW+BdYlVcE+98I54=
X-Received: by 2002:a05:6820:f034:b0:716:ab86:59f6 with SMTP id 006d021491bc7-71c2977ae64mr1331613eaf.8.1796814486096;
        Wed, 09 Dec 2026 03:08:06 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:43::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2acb87bfsm2196779eaf.9.2026.12.09.03.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:08:05 -0800 (PST)
Date: Wed, 9 Dec 2026 03:08:04 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 5/7] mm/memcontrol: move memory stock to page
 counters
Message-ID: <20261209110615.3155944-8-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256729@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-256729@kernel.org>

On Tue, Dec 08, 2026 at 02:20:06PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: cgroup v1 memory.max_usage_in_bytes can exceed memsw
>   watermark
> - [Medium] mm/memcg: memcg_charge_reclaim_options() ignores ancestor
>   memsw.max limits
> --
> 
> commit fbd33e92380b3bd9a744e50ac4e319e0d7dd158b
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/memcontrol: move memory stock to page counters
> 
> This commit moves the per-CPU memory charge stock from memcg into the
> page_counter layer and clamps cgroup v1 memory.usage_in_bytes to the
> smaller of the raw memory and memsw counters.  It also adds
> memcg_charge_reclaim_options() to avoid swapping when memory fails before
> memsw under equal limits.
> 
> > diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> > index a146e54c6f9f7..2f29315b69fc3 100644
> > --- a/mm/memcontrol-v1.c
> > +++ b/mm/memcontrol-v1.c
> > @@ -122,10 +122,18 @@ static unsigned long mem_cgroup_usage(struct mem_cgroup *memcg, bool swap)
> >  		if (swap)
> >  			val += total_swap_pages - get_nr_swap_pages();
> >  	} else {
> > -		if (!swap)
> > -			val = page_counter_read(&memcg->memory);
> > -		else
> > +		if (!swap) {
> > +			/*
> > +			 * Both counters remain upper bounds on charged memory,
> > +			 * but cached charges can make their raw values drift.
> > +			 * Use the smaller value to preserve the user-visible
> > +			 * memory <= memsw invariant.
> > +			 */
> > +			val = min(page_counter_read(&memcg->memory),
> > +				  page_counter_read(&memcg->memsw));
> > +		} else {
> >  			val = page_counter_read(&memcg->memsw);
> > +		}
> >  	}
> >  	return val;
> >  }
> 
> [Severity: Medium]
> Can memory.max_usage_in_bytes now exceed memory.memsw.max_usage_in_bytes?
> 
> mem_cgroup_usage() clamps memory.usage_in_bytes, but mem_cgroup_read_u64()
> reads raw counter->watermark directly for RES_MAX_USAGE.  On the first
> single-page charge in a cgroup v1 memcg, memcg->memory is batch-charged by
> 64 pages while memcg->memsw is charged 1 page, breaking memory <= memsw.

Makes sense, I missed that path. I'll add the min() fo the watermark
path as well. Thanks!

> Resetting peaks via mem_cgroup_reset() also sets memory.watermark to the
> raw counter value, leaving memory.max_usage_in_bytes higher than both
> memory.usage_in_bytes and memory.memsw.max_usage_in_bytes right after
> reset.
> 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index 692349f70bb66..3d35b80569397 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> 
> [ ... ]
> 
> > @@ -2819,13 +2622,33 @@ static void memcg_enforce_high(struct mem_cgroup *memcg, unsigned int nr_pages,
> >  		__mem_cgroup_handle_over_high(gfp_mask);
> >  }
> >  
> > +static unsigned int memcg_charge_reclaim_options(struct mem_cgroup *memcg,
> > +						 struct page_counter *counter)
> > +{
> > +	if (!do_memsw_account())
> > +		return MEMCG_RECLAIM_MAY_SWAP;
> > +
> > +	if (counter == &memcg->memsw)
> > +		return 0;
> > +
> > +	/*
> > +	 * With separate stocks, raw memory can exceed raw memsw, so memory can
> > +	 * fail first even when equal limits leave no room for swap. Don't swap
> > +	 * in that case, as if memsw had failed.
> > +	 */
> > +	if (READ_ONCE(memcg->memory.max) >= READ_ONCE(memcg->memsw.max))
> > +		return 0;
> > +
> > +	return MEMCG_RECLAIM_MAY_SWAP;
> > +}
> 
> [Severity: Medium]
> Should this also check ancestor memsw.max limits instead of only memcg?

Yeah OK, I'll make that change in v10 too. Sounds reasonable.

> Consider a cgroup v1 parent P with P->memory.max == P->memsw.max == L and
> a child C with C->memory.max == L and default C->memsw.max
> (PAGE_COUNTER_MAX).  Because memory_stock can cache pages not accounted in
> memsw, C->memory.usage can reach L while P->memsw.usage is still below L.
> 
> In try_charge_memcg(), charging C->memsw succeeds through P while charging
> C->memory fails at C, so this check enables swap.  Because reclaim runs
> before drain_all_stock(), vmscan swaps out C's anonymous pages and retries
> without draining stock until P->memsw.usage reaches L.
> 
> Walking up parent_mem_cgroup(iter) from memcg and checking
> READ_ONCE(memcg->memory.max) >= READ_ONCE(iter->memsw.max) would preserve
> the hierarchical equal-limit no-swap behavior.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207141943.3506310-1-joshua.hahnjy@gmail.com?part=5
> 
