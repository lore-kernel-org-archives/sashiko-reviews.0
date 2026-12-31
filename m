Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683899;
	b=vMl6zjnnqfBHCOOPsdVPBESEn9fA+CkOoQY1MTnvRsVg1f/8Tkom6VaYS2vo0p4ABu6H
	 /KG8wN8NSIQV8zO0qrO9gQN+9UmOGkubcy5P52ItsKqKKkQ1S2QhCkAqsN5ry/dFpoP/r
	 OM7QQSReUDNwrd3KQ8mpcUOM+rWuON6O0QPEV6wVw9LpfcBdpBx0UGFB4cTIscOcyNoUO
	 QMJ6jpUqR2QUh77TWwqvhKRktgeG7glMMNrktQM+QH1AOMMjgMjTekyPtAZGZZehhXb9Y
	 f5Y9c6nrgV9IBIvtAQqEUte9xd+XXiBPRQQveFS7iO8lCAgi9V+8JTNwtESP3U8WYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q7jt7AJJLn3YtDY8TCR2LjuFWp7knIu9EN2Kr8YEQR0=;
	b=SeJ8/szu14hi8/GLgTCHfb2TknY6qdaA3T/k2CabhB9RR5Vd53140l1uKudMqySmtdn1
	 6ZaNtPvbBqW/GpJtBvFyZGdVCIRuYvSuLSfQIr2Cn6xw5/6YrDSmqAYx5yBmYQmetjV9N
	 jRZtAb/7qOn/+E1jDd27RahQymI7PM24Io9d0trj523hmV4TeKjX4cGmvyhhaqJEoZoOq
	 cMOJh7qpKOIylMzq79IN6VKDkpeBAG5uVvqLfuLpLmp6/vPOkaioGmszZdHxPn5WX/69M
	 Whdbrgxvl4qann57vRiTBdM5lZ1Cai4dbf/VZCjzJXsBioJ+rrBlxQkHKMi4h25xp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oRvXxEO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37285606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 02:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oRvXxEO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06A91F000DA;
	Thu, 31 Dec 2026 02:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798683898;
	bh=Q7jt7AJJLn3YtDY8TCR2LjuFWp7knIu9EN2Kr8YEQR0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oRvXxEO3cNGOXKSM+5kUoowM7aZz2VmPZgV13SZZqYfvZJe9ZXIOlgBj5Y+8hOHrI
	 Z1XTxGD30g8Z6vp9gA0BffpCJG1PsJ/ssJneTz2pX4W3sObidHsPlXgfMe90p9u7Nl
	 WhTKVRs2JHNePCbYtx8RCh/wQXlWxy8RMEuxEl/Y=
Date: Wed, 30 Dec 2026 18:24:57 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, "Michal Hocko" <mhocko@suse.com>,
 linux-mm@kvack.org, "Robert Kolchmeyer" <rkolchmeyer@google.com>,
 "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>,
 "Roman Gushchin" <roman.gushchin@linux.dev>, "Michal Hocko"
 <mhocko@kernel.org>, "Roman Gushchin" <roman@kernel.org>
Subject: Re: [PATCH 1/4] memcg: make the per-CPU charge stock page size
 aware
Message-Id: <20261230182457.ecb09bb1ca31d65c6816ac8c@linux-foundation.org>
In-Reply-To: <sashiko-outbox-293478@kernel.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
	<e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
	<sashiko-outbox-293478@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 02:06:24 +0000 sashiko-bot@kernel.org wrote:

> > index d2f747b0c5614..19241dac727c3 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> 
> [ ... ]
> 
> > @@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct mem_cgroup *memcg, unsigned int nr_pages,
> >  static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
> >  			    unsigned int nr_pages)
> >  {
> > -	unsigned int batch = max(MEMCG_CHARGE_BATCH, nr_pages);
> > +	unsigned int batch = max(MEMCG_STOCK_HIGH, nr_pages);
> >  	int nr_retries = MAX_RECLAIM_RETRIES;
> >  	struct mem_cgroup *mem_over_limit;
> >  	struct page_counter *counter;
> 
> [Severity: Medium]
> Can reducing batch here cause moderate memory.high overages on >4 KiB page
> kernels to skip both reclaim retries and throttling?
> 
> try_charge_memcg() passes batch to memcg_enforce_high(), which adds it to
> current->memcg_nr_pages_over_high.  On return to userspace,
> __mem_cgroup_handle_over_high() resets that counter to zero and calls
> calculate_high_delay().
> 
> calculate_high_delay() scales penalty_jiffies by nr_pages /
> MEMCG_CHARGE_BATCH (4 / 64 on 64K-page kernels), and each refill is then
> checked against the unscaled penalty_jiffies <= HZ / 100 cutoff before the
> MAX_RECLAIM_RETRIES loop and schedule_timeout_killable().
> 
> For single-page faults on 64K-page kernels, charges cannot accumulate
> across userspace returns, widening the unthrottled, no-retry band from
> ~1.3-1.8% overage to ~5.2-7.1% (and up to ~10% on 256K-page kernels).

Yep, this is one of the minor issues which I chose to leave
unaddressed.

Testing on a 64K-page kernel with memory.high=512M found that the first
throttling sleep occurred at 5.37% above the limit, up from 1.56%. 
This agrees nicely with Sashiko's calculations.

Patch 4 addresses the excessive throttling at large overages but leaves
this issue unresolved.

> [Severity: Medium]
> Does calling memcg_enforce_high() with the smaller batch amplify
> memory.high reclaim work on >4 KiB page kernels?
> 
> On 64K-page kernels, try_charge_memcg() now calls memcg_enforce_high()
> every 4 pages instead of 64, but try_to_free_mem_cgroup_pages() clamps
> nr_to_reclaim to SWAP_CLUSTER_MAX (32 pages, 2 MiB) and
> do_try_to_free_pages() loops until that floor is met.
> 
> Under sustained allocation above memory.high, faulting 64 pages can enter
> direct reclaim up to 16 times instead of once, amplifying the reclaim
> target up to 8x (32 MiB instead of 4 MiB on 64K-page kernels, and 16x on
> 256K-page kernels) and multiplying LRU scans and PSI memstalls.
> 
> When memcg_enforce_high() takes the use_high_work path (such as softirq
> socket charges), it also queues high_work 16x more frequently while
> high_work_func() still reclaims a full MEMCG_CHARGE_BATCH (64 pages).

Damn, missed that.  I'd overlooked the SWAP_CLUSTER_MAX minimum reclaim
target.

Successful reclaim can bring usage below memory.high, suppressing
subsequent reclaim attempts, so an eightfold increase in aggregate
reclaim targets needn't translate into an eightfold increase in actual
reclaim.  Also, multiple schedule_work() calls can coalesce.

I think this is minor but there's potential for additional reclaim
overhead here.  Let me do some more testing.
