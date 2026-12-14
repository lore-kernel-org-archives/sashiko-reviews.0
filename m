Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289101;
	b=N+wiZkipZTamp0v8GQ6qkQYxPC88Vd/2GbBp98mQSUvUXYCwQxV5QJLCqufA47OIds8Q
	 ImjKdNJRhUvMorhcKXunpCF/XavMpUVT3t6GztbNZxNsije3hPD1Cdkw82URpinUrgb68
	 Ks0bcozUfqpetBZ5Sy0jOq6v37nigOXJmvd3S8ucHW6qdbaSDc5hBF8z5NeAVb/DkneRV
	 wOnCj3nl3KEhksMOBXfgBm1I2Edg6LP1IUbjwzEFwhef4HZY8plkgL5VBELhfl6h4t/WX
	 lxgRcqP+6XCifw2ZcsH7iuSnoWUPd4l1Vh9reh5MyhLLn+fWx7/FzXWl3C4oSdWrLDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289101;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9N2LQDAGHryv86tTbIZa8fuyRHnwZv4BaX6jVv+UxQg=;
	b=wuReQtuDHWKF7OY7+btA0C896rQ/uQNQzCCB7vgkUpTSikFRoR9k0McCo8HImx3T8Yac
	 eNdsQYwCBHFK72KKYWZowZRE3v3zidTZbIq84LqdA3NJofciLEZPCL1qqnWfOWfj572Wi
	 Eyruq4alnIlA1NxqYVAiiWUPIv6KZ7Y1MXndfNiBcpQfTcxYLgkPBu+3fEVho3RqSEz1p
	 xkFZUfVVFvXtFOgsQXN089BQnm7H9/Dy5kuZR2aLIjGrJQF2gjrIP14tzaYRg5eBhma0f
	 Of5pz33m2qon5OBwtxbR7w85r15LZiScaTe9bfz/nCA/DDAadAHfmOv/Ma21qOZFfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PIYnmdUH;
	arc=none smtp.remote-ip=91.218.175.60
Received: from mta0.migadu.com (out-60.mta0.migadu.com [91.218.175.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70178606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 22:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70178606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PIYnmdUH
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=J7NbHbIpbn7k7lpMZUhGvEefWdVlYql6QS7fVHB0y3Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797289098; v=1; x=1797893898;
 b=PIYnmdUHl4sMWbMtzs9c5KRcaWrXSzQ8OgNcuNOxCf7CwccAH8+keryZ7kRWgmcM99TNLj6P
 RvlsLzrM4JL0+UDYVegh8yTOuyh6eS2C9SN3jrv9EVl/XDqhdRTQ6gEVe+Yoeu5whXnvuaxih5D
 jBhihKc96M9QiZlaE/+3grwQ=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0f75c8c925c9ce32;
	Mon, 14 Dec 2026 22:58:18 +0000
X-Mizu-Trace-ID: 0f75c8c925c9ce32
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 14:58:16 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, "Harry Yoo (Meta)" <harry@kernel.org>, linux-mm@kvack.org, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Hui Zhu <hui.zhu@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
Message-ID: <ayBznxHMi6BUPFsh@linux.dev>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
 <sashiko-outbox-269358@kernel.org>
 <ayBZyjb15ml0JZ2j@chrisdown.name>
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
In-Reply-To: <ayBZyjb15ml0JZ2j@chrisdown.name>

On Mon, Dec 14, 2026 at 09:04:10PM +0000, Chris Down wrote:
> Sashiko's reports are all fine and don't require action, this is still fine
> to merge.
> 
> sashiko-bot@kernel.org writes:
> >Should css->flags be marked with READ_ONCE() and WRITE_ONCE() in cgroup
> >core instead of wrapping memcg_is_dying() in bare data_race()?
> >
> >Bare data_race() only suppresses KCSAN without preventing compiler
> >optimizations, which is intended for diagnostics or heuristics.  Callers
> >like get_non_dying_memcg_start() and __lruvec_get_live() rely on
> >memcg_is_dying() under RCU for stat redirection and live lruvec lookup.
> 
> CSS_DYING is set at least a grace period before the memcg is reparented.
> There's also no repeated load for READ_ONCE() to protect. So this is fine.
> 
> >The underlying race comes from plain read-modify-write updates to
> >css->flags in offline_css() and kill_css_sync() racing with plain reads
> >in css_is_dying().  Wrapping only memcg_is_dying() leaves direct lockless
> >callers like __memcg_list_lru_alloc() and css_update_populated() unfixed.
> 
> Those don't go through memcg_is_dying(), so they're separate from this.
> css_update_populated() is smp_mb()ed. The list_lru one can be marked
> separately in the same way but it doesn't block this series.
> 
> >Using READ_ONCE(css->flags) in css_is_dying() (and sibling predicates)
> >paired with WRITE_ONCE() on css->flags mutations in kernel/cgroup/cgroup.c
> >would properly mark the concurrent accesses for all callers.
> 
> Every css->flags update is done under cgroup_mutex. Also see previous
> discussion of this here [0].
> 
> [0]: https://lore.kernel.org/r/bb111514d227930662791327906e8d6d@kernel.org

One thing I noticed is that if you include your reasoning in the commit message
or the comment then AI / sashiko usually don't complain about it. It definitely
cross checks the reasoning though.

So, here if why READ_ONCE/WRITE_ONCE are not needed is in the commit message or
comment then I think sashiko would not complain (unless it finds holes in the
reasoning).
