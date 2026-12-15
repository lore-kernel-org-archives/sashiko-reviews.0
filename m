Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322297;
	b=W0O7HzqzLb2VMr7GxR2pFBw7hQtChE05lOYlpYJxt3236EXPKW2bfhcbDMiN9QIv6j+S
	 5YAQx+ZpVFVKjjzIPWJipylxglEKkpSQxyOX6qgY3uQbaxot2d2hXvMq9djg7kiupBD3a
	 QCCgrcYo0l3N1/mI5TvRcjBtUirbVTsz483+sLqQZOLevW8ZXxkkkZ0giOzUQ46N9GSNH
	 GJrVPYA3XMQfnF91b9jj7YmZBRdB+qODNBJOMwQS6ASbx6EfIyRwLVOFKh1SSs3KY+gbG
	 t8s8bkYXoky7hf+dtR93cTT+gOJNvWDriMFEr7OLGm31CL1ck2F/FzCw0a0XjMeMWFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=oVYeg2FSOivEKaU0amXO375RpNZZDtWvMUB4T7GvUzI=;
	b=bIlJtab+wkT4UfQadi2wcAFT3GrGca0/V6n6u0nHBE4Gw/Y3OOkFtaeL2u4IzeyMTJZR
	 +3ZT8cy14YcTQI1fbrUkzfGy0CfYrwA/zOJEzs8ftiLW6hTfi+rc5/BpJIxlA5No4ZcB0
	 rPrTbwl4qBZ2KUPZsCkiUoMX1tJkqsNFdVvZJNxX7x5vyYhQWAsaDSZwDayTFrQ+hf4kp
	 9Aaadvnsm+RaxORBEkldSXFVWcKOaXpCi/Qy63vVFm0byZKT6v5EAx7IKCU1jOQ9fJxGa
	 TmMVt61kdr/4mfgdOGLCTMMRKQDyPmMFL2l4GK9y3puU3oGXGWFBL/jQHmUtnoPvpBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FGpURNyf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00CE606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FGpURNyf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd82ab7a80so32775e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 00:11:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322295; cv=none;
        d=google.com; s=arc-20260327;
        b=OhRNdGtja7lPfvP6mdTzcG6V6q/0z0u75HEqkot38tKkPizH1kNywBWJzi4IOP5PC/
         eVkB7eEGkntesGzKM3pZpiJgtXu4wZzZVIbDTZMMncLRQkcCrHgicIw8tRrToPyjqZE6
         2plIb/HVW5niNb2czBi4KUm/pX/owpfr3plhibcrzHC/EasMwdYuPo5TxWxB4JGSWjqE
         bXtYW/1ucnvy/agZ/JjbKuk9eePNsx7kWvHJbVmyzSQyJ/Yi8/MMdsT4DXzTF4kHI+rm
         1aMSG/gmfYn4T3l44TnYj1OTw//gM437cdjB5M7822guFhjLFAvKvcAdnhzYWoYyGJ0y
         EWUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oVYeg2FSOivEKaU0amXO375RpNZZDtWvMUB4T7GvUzI=;
        fh=fkqWaVmoqWWS6TKQ1ZDQwqMAcuRqmpkpmIVpGLcFNc8=;
        b=Pqq0wzWs18L24iedm8o45GbKQqIqnmQ56es8a3PA7SUKZkV/yQGZyDqCzCiKqy4ewe
         goWsXi/w6IiCp1DMm11xnZ9kDnPRWEKoBNY8Nxjm2S1RNGWA4/HKBEaQocctId0XbAgJ
         +6QttqduKeBjV4E5rBUyc3llqg2Zv+OyicCsc30ntb4ODe4oIJ50H8bhJbcbRB3tkvS2
         ekvztjZ8ToveZ0OvqVq6mlkensd+IwYQHsaqwPBqNxhRwEPExHcruImoFKXoevEbAdTN
         V+sX6lqsj6nNjj5bO1eQotTp7MxLzHrmuCSwSHX5hPdERxCK2Kj7iRW5OeGgpbmdPe9B
         Thkg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797322295; x=1797927095; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oVYeg2FSOivEKaU0amXO375RpNZZDtWvMUB4T7GvUzI=;
        b=FGpURNyftvRWbmqnKso2qotIs/qy1iD/+Ys8CVwLsFYTcuw61VjYU1f6bALnM4z786
         6w/YrX/sINVhOLS7mkYhCjDHqKTgbnMXmkIkpW4+PUCQ9srlQLsIxbWK9SiXXyjgrwKQ
         /T1qTrw5FNyEPY/UACnjeUoAD9J/bN0QH4bnqoi5ncf/HMsJ0zr9Rj55JjIEHb7U2Zzt
         oO3hQESZNAJSVu1BmmdNQbKFyVFsKepU5Qco6t8vU7mDO72hYc76e5hdLdK/OnDwe1gm
         EIaLeKE0riJXwdnEpzXaBA/SwRUJE8f+X8VXU5RbA4Y4Hr0sYQKKlQAlJ3v62G1SFWMA
         LSsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322295; x=1797927095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVYeg2FSOivEKaU0amXO375RpNZZDtWvMUB4T7GvUzI=;
        b=IdSKCcIdh5eq2hdFYCTOjPAcvf264yQmpNriVKTMDQTbqT9Jt6+dMuFC+AI0EPp9dH
         AzZSh5k8wPMra3otx5vjb0cW5g4RsC7v3SgYUd8QxFP94nss1VABP9qI1AKS0Xt1Z8ig
         Juhvmj3lOdnH3Tp0DHVD9ejQdxy0j6PrOMqOQHMZsAaGmuVTN7RSoyV2jqa9ry0GKFMQ
         8YMW6ssz2vrtCR9iOd0kM23feqIs4vlFPetq7aELu+g5OvxuVfwT8wYXLKqv61W6obt1
         DZXbRudKy276Y/m49RIizRgLpJBGzkOJgrOg+/E/Dsf/OpLNEf7jvl3YDOMeWjZpRCti
         syzg==
X-Gm-Message-State: APuU4Z95YI6ELWuh0F0ddH7v35s2/piSS5793nBN0VKlN/gJ/vz+dOhN
	lbEWS5TlPYWN8tbnl6CyK85qzHZ9wFYWcy0WpeuG2LEkuMVJwJ63Xe+yn4dhvHBdRdPhz0wAzrB
	S98UJKfHuzumOzYrHhn+Y/fHV2AHsJC9NyOCxbiMArdfv6qS5BiuT+BIcAio=
X-Gm-Gg: AZFdTZdaLOSSLTLeUDSH2aInpl6viK+BPvQFgubM7N0GTlfXBP8a4JhJpbm+8jETpjx
	QWxr8P7aS1XtJekFERruyFMGMDdBjT/hPI2CSsKAg2iikH+Bim2TPnVPEthF6nEjyMr9btw1Dik
	8yXGIzx6k2lFg3n2YYOhZxy0N3njAeqXWoRoDXrXkLvwDo4X4ogjdWxl3+gmKK8qSrgEG22ym/3
	ihLwQXInPyZmfomFwqSVw9ckn1mlyRYuFC9t07YruXSdq5O99qvKKatLOvK7DOjH4I40/GREViM
	/U0wNkEh+uEi8h8ATSSGg6tLOzLx26jKDmE+HjEOl7MH4pe9vRNqKNxIFwqeecZ1hNh7A7MNag8
	tCddDhCuiiUPSaCvxdjKpg87AV17s7UVIJbSdOd+RpCnA1lSl7UPlARHenKTT5ULsYq/BWh7oe+
	9IXJCpiSEQfCA8/hA=
X-Received: by 2002:a05:600c:37cb:b0:4a1:e384:5e12 with SMTP id
 5b1f17b1804b1-4bd8aed26c7mr350325e9.7.1797322294092; Tue, 15 Dec 2026
 00:11:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-6-namangulati@google.com> <sashiko-outbox-266166@kernel.org>
In-Reply-To: <sashiko-outbox-266166@kernel.org>
From: Naman Gulati <namangulati@google.com>
Date: Tue, 15 Dec 2026 00:11:21 -0800
X-Gm-Features: Aa3M54rv5WZQc3u0bhsRStAuh2UA9zE6Nd2gBcJY6MlB1FLd7ggFYArWC0-Dp5E
Message-ID: <CAMP57yUKzFCg_1hM8RUuQuQzoJxiM=esmFOEagbCFxhaxqkbRA@mail.gmail.com>
Subject: Re: [RFC net-next 5/8] net: netdev_dma: Add the netdev_dma page-pool
 hugepage memory provider
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mina Almasry <almasrymina@google.com>, Willem de Bruijn <willemb@google.com>, 
	Luigi Rizzo <lrizzo@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 5:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] net: netdev_dma: orphaned chunks stay pinned and bypass reclaim
>   cap
> - [Medium] net: netdev_dma: dma_unmap_page_attrs() called under
>   priv->lock
> - [Medium] net: netdev_dma_get_pages() lacks order-9 backoff and shares
>   priv cacheline
> - [Low] net: idle chunk on priv->partial not retired in
>   netdev_dma_release_netmem()
> --
>
> commit 51528f095e25f151ee20d54ee30402bf8f8699a0
> Author: Naman Gulati <namangulati@google.com>
>
> net: netdev_dma: Add the netdev_dma page-pool hugepage memory provider
>
> This commit adds the netdev_dma page_pool memory provider, which allocate=
s
> and DMA-maps 2 MiB blocks and splits them into pages of the pool's order,
> controlled by the net.core.netdev_dma_provider sysctl.
>
> > diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
> > new file mode 100644
> > index 0000000000000..28ea6b8b3a9d8
> > --- /dev/null
> > +++ b/net/core/netdev_dma.c
> > @@ -0,0 +1,506 @@
>
> [ ... ]
>
> > +static void netdev_dma_retire_chunk(struct page_pool *pool,
> > +                                 struct netdev_dma_chunk *chunk,
> > +                                 struct list_head *dead)
> > +{
> > +     struct netdev_dma_priv *priv =3D pool->mp_priv;
> > +
> > +     lockdep_assert_held(&priv->lock);
> > +     list_move(&chunk->list, dead);
> > +     netdev_dma_unmap_chunk(pool, chunk);
> > +     xa_erase(&priv->chunks, netdev_dma_chunk_key(chunk->base));
> > +}
>
> [Severity: Medium]
> Can calling dma_unmap_page_attrs() on a 2 MiB chunk under priv->lock stal=
l
> NAPI refills and concurrent releases behind IOMMU unmap contention?
>
> In drivers/iommu/iova.c, IOVA_RANGE_CACHE_MAX_SIZE is 6 (128 KiB on 4-KiB
> granules), so a 2 MiB unmap bypasses the per-CPU IOVA rcache and falls
> through to free_iova(), acquiring the domain-wide iovad->iova_rbtree_lock=
;
> in strict IOMMU mode it also runs synchronous hardware IOTLB invalidation=
.
>
> Because netdev_dma_release_netmem() calls netdev_dma_retire_chunk() under
> spin_lock_bh(&priv->lock) (and netdev_dma_add_chunk() also unmaps under
> priv->lock on failure), NAPI netdev_dma_get_pages() and remote releases
> block with BHs disabled across the unmap.  Could unmapping retired chunks
> be deferred to netdev_dma_free_chunk() outside priv->lock, synchronizing
> with netdev_dma_scrub() via RCU or an in-flight unmap counter?

Yes this is doable; I will address it in a subsequent revision.

>
> [ ... ]
>
> > +static void netdev_dma_put_free_page(struct netdev_dma_priv *priv,
> > +                                  struct netdev_dma_chunk *chunk,
> > +                                  unsigned int idx)
> > +{
> > +     lockdep_assert_held(&priv->lock);
> > +     __set_bit(idx, chunk->free);
> > +     chunk->nr_free++;
> > +     if (!chunk->mapped)
> > +             return;
> > +     if (list_empty(&chunk->list))
> > +             list_add(&chunk->list, &priv->partial);
> > +}
>
> [Severity: High]
> Does unconditionally inserting a chunk at the head of priv->partial via
> list_add() prevent chunks with orphans from draining and retiring?
>
> Because netdev_dma_pop_free_pages() always allocates from the head of
> priv->partial, a heavily orphaned chunk placed ahead of healthy chunks is
> preferentially re-issued instead of reaching netdev_dma_chunk_unused().
> That keeps its pages pinned and keeps the 2 MiB block DMA-mapped over
> externally referenced pages (for example from splice() or
> TCP_ZEROCOPY_RECEIVE).

This is not a bug IMO. Several orphaned pages belonging to the same
chunk will mean fewer stranded chunks overall because of pending
orphaned pages.

>
> In addition, netdev_dma_release_netmem() orphans pages with external
> references without reclaiming them, and even with follow-up commit "net:
> netdev_dma: reclaim orphaned pages", capping each reclaim pass at
> NETDEV_DMA_RECLAIM_MAX (8) chunks lets 8 still-pinned or wrong-node chunk=
s
> at the head of priv->orphaned hide reclaimable chunks behind them.  Each
> time those 8 chunks rotate to the head while priv->partial is empty,
> netdev_dma_get_pages() allocates another 2 MiB chunk, allowing unbounded
> kernel memory retention far past the peak active usage documented in
> Documentation/admin-guide/sysctl/net.rst.

Leaving wrong-node chunks on priv->orphaned after a node change is a
real bug (also flagged on patch 7); I'll detach them in
netdev_dma_change_node() and only insert usable chunks. Also perhaps
switching to a limit on number of orphans checked instead of chunks
would avoid the mentioned scenario while keeping the work bounded.


>
> [ ... ]
>
> > +static unsigned int netdev_dma_get_pages(struct page_pool *pool, int n=
id,
> > +                                      gfp_t gfp, struct page **pages,
> > +                                      unsigned int nr)
> > +{
> > +     struct netdev_dma_priv *priv =3D pool->mp_priv;
> > +     unsigned int n;
> > +
> > +     spin_lock_bh(&priv->lock);
> > +     n =3D netdev_dma_pop_free_pages(priv, pages, nr);
> > +     spin_unlock_bh(&priv->lock);
> > +     if (likely(n))
> > +             return n;
> > +
> > +     return netdev_dma_add_chunk(pool, nid, gfp, pages, nr);
> > +}
>
> [Severity: Medium]
> When a NUMA node is fragmented and 2 MiB allocations fail, can retrying
> netdev_dma_add_chunk() on every refill without backoff degrade the
> fallback path and the buddy allocator?

Yes some backoff might provide relief; I omitted it for simplicity in this =
RFC.

>
> For pools with pool->p.order > 0, __page_pool_alloc_netmems_slow() return=
s
> only one page and leaves pool->alloc.count at zero, so every slow-path
> page allocation re-enters netdev_dma_get_pages(), takes priv->lock, and
> runs up to three zonelist scans in mm/page_alloc.c.  Each failing order-9
> check in get_page_from_freelist() also sets ZONE_BELOW_HIGH on zone->flag=
s
> (adjacent to zone->lock), shrinking pcp->high to high_min across all CPUs
> on that zone even when order-0 memory is plentiful.
>
> Also, struct netdev_dma_priv packs priv->lock and priv->chunks into one
> 64-byte cacheline, so remote CPUs doing the lockless xa_load() for
> fallback pages in netdev_dma_release_netmem() bounce that cacheline
> against NAPI's spin_lock_bh(&priv->lock) in netdev_dma_get_pages().
>
> [ ... ]
>
> > +     if (netdev_dma_chunk_unused(chunk) &&
> > +         (priv->dead || chunk->nr_orphans ||
> > +          !list_is_singular(&priv->partial)))
> > +             netdev_dma_retire_chunk(pool, chunk, &dead);
> > +     spin_unlock_bh(&priv->lock);
>
> [Severity: Low]
> Can a previously retained unused chunk stay pinned on priv->partial once
> another chunk returns to the list?
>
> If chunk C2 becomes unused while C1 is full (not on priv->partial),
> list_is_singular(&priv->partial) keeps C2 as the sole spare.  When a page
> from C1 is later returned, netdev_dma_put_free_page() inserts C1 at the
> head of priv->partial, and netdev_dma_release_netmem() only tests
> netdev_dma_chunk_unused() on C1.  Since netdev_dma_pop_free_pages() takes
> from the head, C2 can sit unused and DMA-mapped at the tail indefinitely
> while steady-state traffic runs out of C1.

Yes possible, minor issue that can leave 1 chunk allocated for longer
than we'd want.


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010810.34=
36586-1-namangulati@google.com?part=3D5
