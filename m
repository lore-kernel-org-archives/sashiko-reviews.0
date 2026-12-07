Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654388;
	b=GdXdv8sRTCtvB2ypJEJX2IyPmUwBQ880smOf9EKK7XcbJnQPM+/9n7GTJybVnQM7yTGo
	 TGeDJnhHX9A2xw9IP0CcHJc+DWqZ+/CowGcjKI8jv4UrBsR2YySD2fYDfK67w0xMDXrd2
	 pc4MxvCJrazFQvLZbt78Dlxitu9hwaJyJju5GnAeyrmOyOWCeR+kDOLYBGPMronZv0CDV
	 iNVaQvESOe2Ng3Y5m6CqzzasILkcDtrzWLvykopkipGSyLSvRKbdce7wkaBxopVVbLQ4C
	 n8VEHqKLlYh6n5Be+nwzwGGkyI+1HPuP4Mq2HPaFkJG/c89pxW29foLMWqWH34aGXDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654388;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2kEewkLQ8eLmj07Lx6rRB+94AeV7gEhZBJoMs5O5YdI=;
	b=eyDKFdLVNjpCt7m1Jbo4CYzmMVanko3/WShXulm01QxyKPh3ehAg9y66r/Vh6uIxNj+q
	 P5QLea0JpO0xiX4RwAFAaqfVJ269q9bNFojQmjOm+CKsztunx1GdeFw1wunB0qMMfClKo
	 GzG0OKlNNugfDozz8Ccl6ScbSxy7wfQzVIWr8XZ7yCMq2uXiIJ9bkgqay8lcbE736+dBO
	 Lg5J7CrufMOOMu2rDTmUMcHPzCaT+ipmlvqWVPJJcnBWGBIYjETUMdromf0WcrdRNv/zq
	 zlr2zXQzhfi6KRYITPmTyO7sZ4RTTE/14WkxYWuvbyplSXqWdwCxX9knEF1a2G9+pTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S74wRkrr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10100606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 14:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S74wRkrr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D151F00A11;
	Mon,  7 Dec 2026 14:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654387;
	bh=2kEewkLQ8eLmj07Lx6rRB+94AeV7gEhZBJoMs5O5YdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S74wRkrru+Ty3lnII2KxMbva/D6VGvWQhp5sdLRw3XiTHqhNoagIIWrcwXqNkg4UL
	 ai2nE0RfwVkJ+1ev/fmy1OXQHS/Q3ZrqFgJNPFN7pWqhgEmCu40EiyoFTBOETBPuMz
	 3ZlhsOC5P1oIpYuhNeMzcaM5KqjchMTNjw6f1kqhSrop1doe7U1cAjr4dxKpPcX+Q8
	 8KLZjdUr4OZgxJa3ZYX/G6RTWIJNxoJGIK81+3hfvwt3qcDRJ/JpVlQRXr5UCEL17q
	 vcicFGhP6UyNe5Fh0h/RGYFtj/2quVnVi/IhZElj6HXw5+CaFQ22XRG4yA+n/RJ84y
	 1fPBXVVBhac3w==
Date: Mon, 7 Dec 2026 14:39:45 +0000
From: Harry Yoo <harry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axa7lGfnhydarCcg@thinkstation>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <sashiko-outbox-253315@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-253315@kernel.org>

On Mon, Dec 07, 2026 at 04:58:32AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: lru_gen_reparent_size() skips offlined zones with stale
>   nr_pages

^ This one is already discussed with Qi

> - [Medium] mm: missing zero check in __lru_gen_reparent_size() causes
>   redundant work
> --
> > @@ -4800,9 +4825,12 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
> >  	child_lruvec = get_lruvec(memcg, nid);
> >  	parent_lruvec = get_lruvec(parent, nid);
> >  
> > -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> > -		for (type = 0; type < ANON_AND_FILE; type++)
> > -			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> > +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {
> > +		for (type = 0; type < ANON_AND_FILE; type++) {
> > +			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
> > +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
> > +		}
> > +	}
> 
> [Severity: Medium]
> Can for_each_managed_zone_pgdat() skip an offlined zone that still has
> non-zero deltas in child_lrugen->nr_pages[]?
> 
> offline_pages() drops zone->managed_pages to zero via
> adjust_managed_page_count() without serializing against cgroup_mutex or
> lru_lock, so managed_zone(zone) can become false before reparenting runs:
> 
> CPU0                                  CPU1
> walk_update_folio(F in zone Z)
>   folio gen: old_gen -> new_gen
> child C marked CSS_DYING
> reset_batch_size()
>   applies -nr/+nr to parent P
> MGLRU disabled -> drain_evictable()
>   lru_gen_del_folio(F)
>     child[new_gen][Z] -= nr
>                                       offline_pages(zone Z)
>                                         adjust_managed_page_count()
>                                           zone->managed_pages = 0
> mem_cgroup_css_offline(C)
>   lru_gen_reparent_size(C, P, nid)
>     for_each_managed_zone_pgdat()
>       skips zone Z                    <-- stale +nr/-nr left on C and P
> mem_cgroup_css_free(C)
>   lru_gen_exit_memcg()                <-- VM_WARN_ON_ONCE()
> 
> lru_gen_reparent_memcg() shares the same for_each_managed_zone_pgdat()
> filter when MGLRU stays enabled and offline_pages() migrates F out of Z.
> Because lru_gen_exit_memcg() checks nr_pages[] across all MAX_NR_ZONES,
> skipping Z leaves parent P's stats permanently skewed and still fires the
> VM_WARN_ON_ONCE() on child teardown.
> 
> Iterating 0 .. MAX_NR_ZONES - 1 unconditionally (as reset_batch_size() and
> lru_gen_exit_memcg() do), paired with an if (!nr_pages) continue guard in
> __lru_gen_reparent_size(), would handle offlined zones without touching
> unpopulated ones.

Uh, this is far more unlikely to hit in the real world IMHO :P
But fair enough. Will adjust in v2.

Planning to post v2 ASAP (realistically on Tue. or Wed. this week)

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org?part=1

-- 
Cheers,
Harry / Hyeonggon
