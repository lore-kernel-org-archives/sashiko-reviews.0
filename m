Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016487;
	b=5ZU/a03ibmEzSTnddqhE1vu63vuTBUYMVFQJumlInETb3BhpVaeGWC+Y+Yx8og1Bwwit
	 GE5PLpA41HT9pD8NKQP33CccW5308mJlE1SnZKcFXT8FCVhBUe6PDLq/jXdyJiWXydESY
	 37U1YCZIRAvr9MRvYmtWAth5HBDPvzqSSTlp81jeO7JNstuqkSJhg9KvYO1bmfKhO4Xv4
	 LYxFfsgD0xCdeBvTab34SrDYdocYmAElU/LyJhNajQqiX5gr2tNVh34RF76wcYbCdoSsZ
	 ZIBWC8uiy3hPShhpo2KYMxDiiVdqyob5O5SJC0H72HP6vPAb3stQPyMhWZyhrpdeKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016487;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=hdrj8TI/n6e+xKlotBkzmicjstgXTdaNalFd5H3o4R8=;
	b=dhyxQOoZrd5htxR6J3JCoYEdob/Ygr8jd4Ok4UVPn2K5vY2Efmz33qETzhI3om0DM8AU
	 rP6CCrwpIPbFGvov3YeQ27We9E/fNmz9uBWraTvz+k+J47I4YK4n3bfQ/9zBcTWKeXaaE
	 kZZRn05q2i2QCq8SLUYa4IcUwZ5pAFdcgiu9At3gOIVVIOrBmn7ZAb2kCaoqRVrHKkyBc
	 /B/zpqy00ABjDO3JcAoCWiauwiC+1gcRKQXiHoFrJR/FIuRk5dBWhWleaxPI9ogGlWTJL
	 Ot3xvR7vhQsmhlz2wvTsNpcJljWQ3dm8ZyS7J4aoBqpRIeSemeNX+fV5RCDIAogsV/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wAMu085F;
	arc=none smtp.remote-ip=91.218.175.197
Received: from mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556A2606A33A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 19:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556A2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wAMu085F
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=WFgWIg2XhId49X+cXOOgUHcJS0BjFTkd0IUmSkHd/AM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797016483; v=1; x=1797621283;
 b=wAMu085FKKWlZv9lUEMzBStuDdh20OrFawXEfSB66Wn2OWBESgEHhRao0gjzZVKZv4ssrQmR
 wK8PmQ8Gx4SHoNVOh8tM+j9Cs0NGCEvzt03ryNEmdqvBqnOs9WMogUs5hhDmPh2p3V9JJU8Ma3D
 mo1q0lEZ5SEaNh1SpEmQG5DM=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 516a1f3ef9252357;
	Fri, 11 Dec 2026 19:14:42 +0000
X-Mizu-Trace-ID: 516a1f3ef9252357
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 11:14:37 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Konstantin Khorenko <khorenko@virtuozzo.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Dave Chinner <david@fromorbit.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, linux-mm@kvack.org, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v3 1/4] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
Message-ID: <axxB5I0k3I5cuibu@linux.dev>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-1-3681ba9901b2@virtuozzo.com>
 <sashiko-outbox-264268@kernel.org>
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
In-Reply-To: <sashiko-outbox-264268@kernel.org>

On Fri, Dec 11, 2026 at 06:19:28PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: shrinker_units before objcg spills memcg_pn_read_mostly on
>   PREEMPT_RT
> --
> 
> commit aaa1bfb2ce070ffc610a85315402da799d0535d2
> Author: Konstantin Khorenko <khorenko@virtuozzo.com>
> 
> mm/shrinker: keep the per-memcg shrinker units in an xarray
> 
> This commit replaces the per-memcg, per-node shrinker_info pointer array
> with an embedded struct xarray in struct mem_cgroup_per_node, while still
> allocating shrinker units up front.
> 
> > diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> > index c0833d853da1d..1835c5ef63f31 100644
> > --- a/include/linux/memcontrol.h
> > +++ b/include/linux/memcontrol.h
> 
> [ ... ]
> 
> > @@ -83,14 +84,14 @@ struct mem_cgroup_reclaim_iter {
> >   * per-node information in memory controller.
> >   */
> >  struct mem_cgroup_per_node {
> > -	/* Set when the memcg is created, then only read. */
> > +	/* Set when the memcg is created, then mostly read. */
> >  	__cacheline_group_begin_aligned(memcg_pn_read_mostly);
> >  	struct mem_cgroup	*memcg;		/* Back pointer, we cannot */
> >  						/* use container_of	   */
> >  
> >  	struct lruvec_stats_percpu __percpu	*lruvec_stats_percpu;
> >  	struct lruvec_stats			*lruvec_stats;
> > -	struct shrinker_info __rcu	*shrinker_info;
> > +	struct xarray			shrinker_units;
> >  	struct obj_cgroup __rcu		*objcg;
> >  
> >  	__cacheline_group_end_aligned(memcg_pn_read_mostly);
> 
> [Severity: Low]
> Does placing shrinker_units before objcg spill memcg_pn_read_mostly onto
> a second cacheline on 64-bit CONFIG_PREEMPT_RT?

struct xarray contains a spinlock (mutex on RT) which is not read_mostly
anymore. This xarray is mostly accessed during reclaim, right? We should put in
some other cache block. Most probably not in memcg_pn_cold as many intel CPUs
prefetch that one with the read mostly cache block.

> 
> Under CONFIG_PREEMPT_RT, spinlock_t embeds the 32-byte struct rt_mutex_base,
> growing struct xarray to 48 bytes.  After the three 8-byte pointers,
> shrinker_units starts at offset 24 and pushes objcg to offset 72, doubling
> memcg_pn_read_mostly from 64 to 128 bytes per memcg per node.
> 
> Every folio charge reads pn->objcg via charge_memcg() ->
> __get_obj_cgroup_from_memcg() alongside __mod_memcg_lruvec_state() reading
> pn->lruvec_stats_percpu, so this adds an extra cacheline touch on the hot
> charge path.
> 
> Placing objcg before shrinker_units keeps all four hot pointers on the first
> cacheline, or moving shrinker_units into memcg_pn_cold keeps
> memcg_pn_read_mostly to a single 64-byte cacheline on CONFIG_PREEMPT_RT.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com?part=1
> 
