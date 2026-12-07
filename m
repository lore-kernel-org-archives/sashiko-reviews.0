Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677886;
	b=AmyaKhFXV0zJIZufiqVNhaYml1+9odOUOotuL7Fm5E9/UMm758+vGrQJsRZYZP84NMft
	 fhH1kCj75BRk9HShL+OlOsJdQSvldRM1yZRjICQ4sQDJNFqCrJ0qwdcJMaqPddLASEwKu
	 aZWXK84XaKSdfkVN7kuBGOGRgeNz+/PTEo6G9M7lHgHNQEVzCw8TqTPmkplkmIQv2Ley5
	 86txEdbsopDE4ZMu9ug1VlmVpUARLIWW/qlvokSrz7Bs56/bUCUuxhYf6CyarSlOBm6g/
	 0BkcAYYhSVCOtBlHEJY5afSXI56h3zOvm8gXHmMrrKhgUlub9B7P/TTaczelJ9lHgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677886;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fkMYii+GHrdudcGP95R2HN5noVQ2vFmgP8FxFYQaYdY=;
	b=SL4jsxZoA1tsyu6d5EJP/DGOxiyaQnuHmOK6vu1PivEuh6GZ+Hgyj1kEBlYQ5o9CqjDM
	 nErageaxyF/yofCbiquz5902IOsK/036UEpVH29LpuCy5PF6xeTkUN9D35jyO//aBs+G1
	 7IdTFIMw4omK3yWAnaVUWQeS43OA6DKkryx59P0r76G+3VzLA5OkM4DeOOcZdbkEYO6th
	 KBJdBSNmdgEDy+XMzpja7xhkgCjM4kRVOzS8WVZNBXssX42qdyNsv1eq/pcvV9aF2esaU
	 0tNXUMVaEMwic0+K+48d5x2KTTAu2CdGCmpJnfu5ZYc034VG1Y0cWid9rnqVy67vVVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9uo5yWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F78A606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 21:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9uo5yWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E721F00936;
	Mon,  7 Dec 2026 21:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677886;
	bh=fkMYii+GHrdudcGP95R2HN5noVQ2vFmgP8FxFYQaYdY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z9uo5yWZ9TC5QzTGpvkrzeKX5CMxbvPaGrFqd8zvjdfbhSmp2LK3UO8bNdpxxZsw4
	 XLdyNb4rgZosLpyjOLW55gSRDAtstp1wHiyFXLOko5SaAHcjNEnXj519x+t/mDmvFu
	 oD/MtU1ZL7DjYFtppvHyCcF8HXucfRekGtW+l8AYXLh6apMdpepsCO1UtPu9ZAzMPu
	 lk9DXwwCFytzuD5z7VkoPGHEgDL+LqY2coMtI7BbnYq7QYNMQ1/cLRByF89FUxsVat
	 SPSD0koBGIcu6AUL8O2UZ6GjWBtQ6BQcXTivuUu/bReSRwgkbBVBI9jxGXIC2NBmyF
	 EGWs0QoiX+7HQ==
Date: Mon, 7 Dec 2026 21:11:24 +0000
From: Harry Yoo <harry@kernel.org>
To: Kairui Song <ryncsn@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axcgSmxKgeameAKn@thinkstation>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <sashiko-outbox-253315@kernel.org>
 <axa7lGfnhydarCcg@thinkstation>
 <axbohjAHXabKe0Hi@KASONG-MC4>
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
In-Reply-To: <axbohjAHXabKe0Hi@KASONG-MC4>

On Tue, Dec 08, 2026 at 02:02:54AM +0800, Kairui Song wrote:
> On Mon, Dec 07, 2026 at 02:39:45PM +0800, Harry Yoo wrote:
> > > [Severity: Medium]
> > > Can for_each_managed_zone_pgdat() skip an offlined zone that still has
> > > non-zero deltas in child_lrugen->nr_pages[]?
> > > 
> > > offline_pages() drops zone->managed_pages to zero via
> > > adjust_managed_page_count() without serializing against cgroup_mutex or
> > > lru_lock, so managed_zone(zone) can become false before reparenting runs:
> > > 
> > > CPU0                                  CPU1
> > > walk_update_folio(F in zone Z)
> > >   folio gen: old_gen -> new_gen
> > > child C marked CSS_DYING
> > > reset_batch_size()
> > >   applies -nr/+nr to parent P
> > > MGLRU disabled -> drain_evictable()
> > >   lru_gen_del_folio(F)
> > >     child[new_gen][Z] -= nr
> > >                                       offline_pages(zone Z)
> > >                                         adjust_managed_page_count()
> > >                                           zone->managed_pages = 0
> > > mem_cgroup_css_offline(C)
> > >   lru_gen_reparent_size(C, P, nid)
> > >     for_each_managed_zone_pgdat()
> > >       skips zone Z                    <-- stale +nr/-nr left on C and P
> > > mem_cgroup_css_free(C)
> > >   lru_gen_exit_memcg()                <-- VM_WARN_ON_ONCE()
> > > 
> > > lru_gen_reparent_memcg() shares the same for_each_managed_zone_pgdat()
> > > filter when MGLRU stays enabled and offline_pages() migrates F out of Z.
> > > Because lru_gen_exit_memcg() checks nr_pages[] across all MAX_NR_ZONES,
> > > skipping Z leaves parent P's stats permanently skewed and still fires the
> > > VM_WARN_ON_ONCE() on child teardown.
> > > 
> > > Iterating 0 .. MAX_NR_ZONES - 1 unconditionally (as reset_batch_size() and
> > > lru_gen_exit_memcg() do), paired with an if (!nr_pages) continue guard in
> > > __lru_gen_reparent_size(), would handle offlined zones without touching
> > > unpopulated ones.
> > 
> > Uh, this is far more unlikely to hit in the real world IMHO :P
> > But fair enough. Will adjust in v2.
> > 
> > Planning to post v2 ASAP (realistically on Tue. or Wed. this week)

Just sent v2.
Hopefully Sashiko will be happy with it ;-)

> Nice. This will be a conflict with the FG series though, only due to
> code shuffle, and to resolve it just need to change the WRITE_ONCE
> into atomic.  Should be easy to solve. I can send an updated version
> of FG by then to cover a few trivial other nits too (I think we are
> completely fine without them though).

Sorry to force you to rebase in a late stage :/
But yeah resolving it should be straightforward.

Thanks!

-- 
Cheers,
Harry / Hyeonggon
