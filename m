Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850323;
	b=lZD5R/lHCnL6scLJcxcVrUe4Uhqsqz4IuubN6qF5xAs4QYah/rcSE6fkSx/sWZ8w9QX1
	 HLitaqy/nt3SJ5iKleW0qQ4pOi/+hjGilTCWCeLnXRs3G8bJCdds4vrcWu2UpNLlDW0HL
	 8M3Hpcdegb2fp8qp73bMX+t7zd+NO5Kf5F/F6xIUZ/+bb0+lDH+nq9nOLsFDkf1P9oyqM
	 2wj25iKBClDWIcbmwC/I2/CbTKAPtPI8+86cHTcd46RYhC858xx1Td/1/7fzY0eF4NgfB
	 eRmjMyzPFXdL09Pj0ZbcfEQXKatpoS0/RtKxHqEdyjeaU2mE9uR8up5NrgK6MB69SUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850323;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+tv0SLeslTUIPFqsfpJwMpe/ki89JGzSAg4WnWKbuRM=;
	b=ZQyBLkn3n3BQyGjzV9eR3Z6DewsBKUhdo8AWksbHhXnfDdBIOMqFJwdQZuiFH0aOyfo6
	 ooYiknkSGoGcgra+NMAs9CCc3wTLLFenn2V3V/yfk4GcnqjdWkRtzlLN5B21B3HbWqnVE
	 ywR5HAkwEdiZJ8HXL++27pZtgk9SXs99+VUFKwSS3uv4OnaE54LyhtzkoDKDRhy8+Fswk
	 E4ihwnYUcelgzOf673YMhbma54UxzNTiYPgdwO8pFcdbw1LdblfC0/D1AflDU8ucPzJMI
	 T8/H+MEXXdY/XCIctpVh3crFaL4/a2e8Tew78u/tQ1QPz/gsTg+3GE7XrdnbaAmh2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hgl1cdtu;
	arc=none smtp.remote-ip=91.218.175.108
Received: from mta0.migadu.com (out-108.mta0.migadu.com [91.218.175.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EA8606A330
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 21:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EA8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hgl1cdtu
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=FLgk3sTp5eu3UBFXPJqzvx8KjCxt4QYUb5T9KELYu/Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796850319; v=1; x=1797455119;
 b=hgl1cdtu3wkb8Tt5Jj4IjnBWCRc2sG/aiMDthVbFW2DVYT3/VQnNxJ2alxAy4UVXtqThazba
 MCO6N+zKaV4Z0dF4HCGrVQOWXa6tx1gq8iiH9Ykj31Wgdt9QqepSVU8hbsiUauYWO2SgdDahtUe
 4+P5N+Qvvn0B9SrYNMOFEop8=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0a455a39489ad112;
	Wed, 09 Dec 2026 21:05:19 +0000
X-Mizu-Trace-ID: 0a455a39489ad112
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 13:05:14 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Chris Down <chris@chrisdown.name>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-mm@kvack.org, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg
 stock
Message-ID: <axnB4hWDxDTRhhU2@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
 <sashiko-outbox-257840@kernel.org>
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
In-Reply-To: <sashiko-outbox-257840@kernel.org>

On Wed, Dec 09, 2026 at 02:14:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: __refill_obj_stock() slot eviction bypasses memcg_stock
>   to page counters
> - [Low] mm: unsynchronized percpu_ref_is_dying() calls on objcg->refcnt
> --
> 
> commit f1eb0a2abc1a252719109066e2c7ff8a59482fc7
> Author: Chris Down <chris@chrisdown.name>
> 
> memcg: cache whole pages in the per-CPU objcg stock
> 
> This commit adds a per-slot nr_pages[] array to struct obj_stock_pcp so
> the per-CPU objcg stock can retain up to 32 whole pages per slot instead
> of uncharging them immediately on free, and checks percpu_ref_is_dying()
> so offlined objcgs do not retain cached whole pages.
> 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index b2bbc1c0fef8c..770153e99a480 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> 
> [ ... ]
> 
> > @@ -3525,20 +3539,18 @@ static void drain_obj_stock_slot(struct obj_stock_pcp *stock, int i)
> >  	if (!old)
> >  		return;
> >  
> > -	if (stock->nr_bytes[i]) {
> > -		unsigned int nr_pages = stock->nr_bytes[i] >> PAGE_SHIFT;
> > -		unsigned int nr_bytes = stock->nr_bytes[i] & (PAGE_SIZE - 1);
> > -
> > -		if (nr_pages) {
> > -			struct mem_cgroup *memcg;
> > +	if (stock->nr_pages[i]) {
> > +		struct mem_cgroup *memcg;
> >  
> > -			memcg = get_mem_cgroup_from_objcg(old);
> > +		memcg = get_mem_cgroup_from_objcg(old);
> >  
> > -			memcg_uncharge_kmem(memcg, nr_pages);
> > +		memcg_uncharge_kmem(memcg, stock->nr_pages[i]);
> >  
> > -			css_put(&memcg->css);
> > -		}
> > +		css_put(&memcg->css);
> > +		WRITE_ONCE(stock->nr_pages[i], 0);
> > +	}
> 
> [Severity: Medium]
> When __refill_obj_stock() evicts a slot via drain_obj_stock_slot(),
> should those cached whole pages be demoted to memcg_stock via
> obj_cgroup_uncharge_pages() instead of uncharged directly through
> memcg_uncharge_kmem()?
> 
> Previously, freeing paths pushed whole pages into per-CPU memcg_stock
> via obj_cgroup_uncharge_pages() -> refill_stock(), so evicted obj_stock
> slots rarely held whole pages.  Now slots retain up to 32 whole pages,
> so evictions routinely hit memcg_uncharge_kmem() under obj_stock.lock.

Draining should be rare, so I don't see this much an issue.

> 
> When a CPU touches more than NR_OBJ_STOCK (5) active objcgs (for example
> 6-7 cgroups, or 1-2 cgroups spanning several NUMA nodes), each eviction
> causes cross-CPU atomic RMW contention on ancestor page counters and
> leaves memcg_stock empty so later allocations also miss consume_stock().
> 
> Full-drain callers of drain_obj_stock() still need memcg_uncharge_kmem()
> because drain_all_stock() drains memcg_stock first, whereas hot-path
> eviction in __refill_obj_stock() can call obj_cgroup_uncharge_pages()
> under obj_stock.lock just as it already does when trimming above 32.
> 
> [ ... ]
> 
> > @@ -3582,6 +3594,15 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
> >  		objcg = READ_ONCE(stock->cached[i]);
> >  		if (!objcg)
> >  			continue;
> > +		/*
> > +		 * Offlining reparents objcgs before draining, so the memcg
> > +		 * check below cannot find pages cached for a dying one.
> > +		 */
> > +		if (READ_ONCE(stock->nr_pages[i]) &&
> > +		    percpu_ref_is_dying(&objcg->refcnt)) {
> > +			flush = true;
> > +			break;
> > +		}
> 
> [Severity: Low]
> Can percpu_ref_is_dying() here and in __refill_obj_stock() race with
> percpu_ref teardown and trigger KCSAN data-race reports?
> 
> percpu_ref_is_dying() does an unmarked read of ref->percpu_count_ptr and
> requires caller synchronization between init and exit.  Because
> obj_stock_flush_required() holds only rcu_read_lock() with no objcg
> reference, the owning CPU can run percpu_ref_exit() concurrently:
> 
> CPU0                              CPU1
> obj_stock_flush_required()
>   rcu_read_lock()
>   objcg = READ_ONCE(cached[i])
>                                   drain_obj_stock_slot()
>                                     obj_cgroup_put(old)
>                                       obj_cgroup_release()
>                                         percpu_ref_exit(ref)
>                                         kfree_rcu(objcg, rcu)
>   percpu_ref_is_dying(&objcg->refcnt)  <-- post-exit / data race
> 
> Both sites also call percpu_ref_is_dying() concurrently with
> percpu_ref_kill() in memcg_reparent_objcgs() and __percpu_ref_exit() in
> percpu_ref_call_confirm_rcu(), whose plain write of
> __PERCPU_REF_ATOMIC_DEAD triggers KCSAN even with CONFIG_KCSAN_PERMISSIVE=y.
> 
> Tracking the dying state via a READ_ONCE()/WRITE_ONCE() flag on struct
> obj_cgroup, or deferring percpu_ref_exit() to an RCU callback with
> marked accesses, would avoid both the KCSAN reports and the post-exit
> call.

If AI can reproduce this using KCSAN then sure, we can add
READ_ONCE()/WRITE_ONCE() but I don't see this as a blocking point.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1796765403.git.chris@chrisdown.name?part=3
> 
