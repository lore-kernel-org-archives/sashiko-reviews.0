Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322786;
	b=gSTizhQR8ZWo0C6+yCl13f26aVikyJqJd9zIEqweYmVcbg9kYpZ7ESZ9dQKBpR8hf64N
	 XPzs2Zejgp532bZn9F0WSd4lESdSdQO7oA2rQ6Gbbf9oyiOAz0CnUPEp23CoF+JZgFQSu
	 T7DpbVXZ7LhYol+5kCs3O7YmFg+Lh3FOlXK3UDFYYWgatePdSXvMPQqd+Tua4vC1xIu8W
	 AZDFdw6lgfug1uFF9pxrgkHNKlLQbfXZWgQbVPBTK6NXd6AUM18UQ2JhZWDSHMTFqBiKq
	 Ic/SLmh4k2iEaEJAEXte8Gyga9j1Lb8WTYYjhDhT7DzH8ms0yxnkSxHZmvaj+24XBOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=W6v48FtWUP1jKcoff5pLMLAkcfGIZ589WTW1tJ0NDVI=;
	b=02KkZq5b2l1/J2pYT/AQImOIXs84h956VeyKbADl88+aGgfTqL2tLvZStzmj9b4/2h5p
	 a+mbOxiPX5S8Y5nRUBd9yC69yO7eYm/yXQ7LKPcSr1RaiXtd3za6lxzDvPPvu3F/QrA8K
	 s1h6DHWvsh42GYSotYhrG6PVXKjNzAyFheDZPoUgCMk+DVJMZbeOuTgShyWHThUNebLFG
	 AIffNCRMM+IIy6BWPe7Bjf5+WKOFGHW2NFHyNhHK78/DKc3cBp3qtRhidaV2wngxSeQwA
	 Iz5avnWQMX/J8TRRX0i+z2RYPqqbD6R8N+teecbUAV+aTDHt8LMmUbjzusL4Zl2b+4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="dWA/hwyG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D038F606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D038F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dWA/hwyG
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd82ab7a80so33295e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 00:19:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322784; cv=none;
        d=google.com; s=arc-20260327;
        b=o4pquRjBKEMNA8PUg1VWmvH0Gt8aRopfXALJlTpM8fsPjTf2Ec7acjQf+GNAFK1f7S
         OfTQJWQTxHmpR/SIVDkCak47Rohh0A9jvdn10vcxvbP9eGeTln26LBvl/PKu6ybkgqDt
         StaIuAh8D9qSbEaebm+tPhIStynYm7LpUlehIlg2rrn7bpfvAsVDz37Gq+qSncUfAoer
         xLaCtVnjmNO1jdiudz2he1LBTFNHtE+Ie2kXZ/m8dpcndZ1bIMqWx3wOJQU6XO6LqiWr
         MnhOMdJmUsOkqnL5f7Tus8NNm3ZLmGvG+PVzOsG81cmNUuqDTGugA97FtmulohDnC0Xj
         cGqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W6v48FtWUP1jKcoff5pLMLAkcfGIZ589WTW1tJ0NDVI=;
        fh=fkqWaVmoqWWS6TKQ1ZDQwqMAcuRqmpkpmIVpGLcFNc8=;
        b=ERQrjfwdgkpRbCW3ZSeu6FzsypxMnq1YprzOW7YhHqAp1uXRR/s9GfnTi7qAakg18E
         vRHy/cEmFQqK7DGMRoV6UPhdDEhmdlQUfFwJOUgZ5F/IcpdMBzmB3HknqwC9dNbzAfos
         rAcLKDqprw4RKdk07tgtoCZxz1hTEj80iHeZeyO8dm57VGOClHPGaH/hJSMA8zVI+sZ5
         +rHHYX/kZ3oG5nSYIdu7dTNnLDwop1IgFRzT7U2j4l2NitBK/3vPCW4KzU/UHyqKs3QT
         CHkLC8r5DzCU15IuANRI6SIaw/5nu0VmDUryswiypmwL8CnKltORThtO2sZHL7q0wtHr
         ZDKw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797322784; x=1797927584; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6v48FtWUP1jKcoff5pLMLAkcfGIZ589WTW1tJ0NDVI=;
        b=dWA/hwyGkyJTs9cCEWbQpMVjLYMPidnkCvuwhF3Jit44Yj77akTagZbPZuP78Ji3oW
         47OnOP/zwg1Yl2Tvmow4UtmXt4WMSHqUiXe4PEoHYjNcL6a+kwmZqbDWhJM0+hOTxNlb
         AM1PsVrfeaojVGKSkFFzs4IWBS3HNoEFOA5yomIJbsXX/qo7TMlrBvjaQgSWXedCQgMU
         fIrF/Zr0WWjvLJ3EcsRdja23W0CFGP5UGrdOo9d7Ibn1RPr7ZjCp1olqaMn60p6Mvcn2
         3DPvY3BWowwzU9pWU2hcbJy0ef16rLF8g6o6k/Y+n18NX0Siu7/6MiQc8TDTI9IOZ9dQ
         Ke/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322784; x=1797927584;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6v48FtWUP1jKcoff5pLMLAkcfGIZ589WTW1tJ0NDVI=;
        b=sSaKJW4K1tmz2Lo0frlHnHBieMkBocBRkwb0f2GCUT1G7aNwM83j2RNJzqX47DPjud
         8tW57r8jXnBJXwTCzG6g6L5eyVEGya76S0lpSuVIhqkgO0lyzd3feazWA0uXuKoLcixT
         HyWU57TNqylY01ssauSgfIuTWToOn8GgBpocLYyYyNge7Wm4bm0raUlhKn7orG9bCVIH
         sZiKPBM/54gJW+ZDv2tRBpsHIKqxYkTUBwiurj6a5IdzKvl/ByeB7Mc+QgQeehYVeyti
         XzszgO3NIsk86g/+Yww+o58bHBfwuvBGMAgxRdkf6JEAYHIZgb26cAJFPy/Mderh4dUs
         /NFQ==
X-Gm-Message-State: APuU4Z9FWmCMFLFxwobBgop7jp7d4u+i3V5nKPEy6mSh0CpDhvzDed9H
	i3uh7cu/xSyMKIUWv1jcHeKRSDKNBxakrFlFLksJrGdZGvwzkHlqCsoqPi7CDv6uZ3ahiTWxE48
	TcB64mXSQ2/fXHj5Y2S3yYxVk4EoSBKGpj92mxHneTbuDQG7jN4ur8eVGN6g=
X-Gm-Gg: AZFdTZeiRX9hU8XIaetA7ehdRl7B+smAO0hAPk3VvEbkWiytg4HyM7f/qH32qqwvHzA
	ArMB4LrVeXPExhGMOWsZ+whInr718je4hpSDzAv+mZ0x3kqtsUtJo89k0A05tMkEnIJqW6z40L1
	lCA+z8+cKno5q8WrNNsSiaQbn0F0S5V1JmhbbXMbXoDjALKAiBeGIiEcu11vZ95uLtyTuOqe8LH
	rSC9OUJApQNipJ56aydd9vlLBnO+/sdD/1ENd2TQyhlFxuFgkoi2GAErEPB45PLfZcsH0ncXahy
	0/QUaqRZQaVAVYz7mVcsFiYy0AT79BK9M0UXZq+jHB1zlV/jDtSLIqsmkP29uwZIrBmUivxxUGO
	0A3+PkSIXQDaLEfjwoFN8Kdjk2X4jD7tkSonLxfOivMATQqcHKcytwLfRCTbGreQid/lBJGYeyE
	+BG81Kiwc0+Otv5g==
X-Received: by 2002:a7b:cb46:0:b0:4bd:8970:f12b with SMTP id
 5b1f17b1804b1-4bd8aef8d2fmr222035e9.26.1797322783736; Tue, 15 Dec 2026
 00:19:43 -0800 (PST)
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
 <20261212010810.3436586-7-namangulati@google.com> <sashiko-outbox-266167@kernel.org>
In-Reply-To: <sashiko-outbox-266167@kernel.org>
From: Naman Gulati <namangulati@google.com>
Date: Tue, 15 Dec 2026 00:19:31 -0800
X-Gm-Features: Aa3M54p4XdEBVJ64LnlbtUlAJppCZl7n7Q-Q0H2aGqvEg3RTYEqdxYOQwYCI2Fo
Message-ID: <CAMP57yXHuqD01iXwdqFDpSgYqqWwJVKwSiqJxBMqoXB=ccDAHA@mail.gmail.com>
Subject: Re: [RFC net-next 6/8] net: netdev_dma: reclaim orphaned pages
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
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: netdev_dma: netdev_dma_reclaim_orphans() collapses
>   refill batching
> - [Medium] net: netdev_dma_reclaim_orphans() lacks backoff during
>   fallback refills
> --
>
> commit 500952530a962efa6026e292aa6f51d58cf72594
> Author: Naman Gulati <namangulati@google.com>
>
> net: netdev_dma: reclaim orphaned pages
>
> This patch tracks orphaned pages per chunk and links chunks with orphans =
onto
> a list in netdev_dma_priv.  When priv->partial is empty,
> netdev_dma_pop_free_pages() scans up to eight orphaned chunks under priv-=
>lock
> to reclaim pages whose refcount has dropped back to one.
>
> > diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
> > index 28ea6b8b3a9d8..3d3cea1e8f0dc 100644
> > --- a/net/core/netdev_dma.c
> > +++ b/net/core/netdev_dma.c
>
> [ ... ]
>
> > @@ -242,7 +252,53 @@ static void netdev_dma_put_free_page(struct netdev=
_dma_priv *priv,
> >               list_add(&chunk->list, &priv->partial);
> >  }
> >
> > -/* Take up to @nr free pages, using up the first chunk on @partial fir=
st */
> > +/*
> > + * Reclaim orphans that only the provider still references. Scan a few=
 chunks
> > + * with orphans and stop at the first one that gives a page back.
> > + */
> > +static noinline void netdev_dma_reclaim_orphans(struct netdev_dma_priv=
 *priv)
> > +{
> > +     struct netdev_dma_chunk *chunk, *first =3D NULL;
> > +     bool reclaimed =3D false;
> > +     unsigned int i, idx;
> > +     struct page *page;
> > +
> > +     lockdep_assert_held(&priv->lock);
> > +     /*
> > +      * Go around the list: a chunk that was looked at moves to the ta=
il, so
> > +      * the next pass starts after it, and this pass ends when it is b=
ack at
> > +      * its first chunk.
> > +      */
> > +     for (i =3D 0; i < NETDEV_DMA_RECLAIM_MAX && !reclaimed; i++) {
> > +             chunk =3D list_first_entry_or_null(&priv->orphaned,
> > +                                              struct netdev_dma_chunk,
> > +                                              orphan_list);
> > +             if (!chunk || chunk =3D=3D first)
> > +                     break;
> > +             if (!first)
> > +                     first =3D chunk;
> > +             list_move_tail(&chunk->orphan_list, &priv->orphaned);
> > +             if (!chunk->mapped)
> > +                     continue;
> > +             for_each_set_bit(idx, chunk->orphan,
> > +                              netdev_dma_chunk_pages(chunk)) {
> > +                     page =3D netdev_dma_chunk_page(chunk, idx);
> > +                     if (page_ref_count(page) !=3D 1)
> > +                             continue;
> > +                     __clear_bit(idx, chunk->orphan);
> > +                     chunk->nr_orphans--;
> > +                     netdev_dma_put_free_page(priv, chunk, idx);
> > +                     reclaimed =3D true;
> > +             }
> > +             if (!chunk->nr_orphans)
> > +                     list_del_init(&chunk->orphan_list);
> > +     }
> > +}
>
> [Severity: Medium]
> Can stopping netdev_dma_reclaim_orphans() at the first chunk that yields =
a
> page collapse the PP_ALLOC_CACHE_REFILL batching down to a single page?
>
> When priv->partial is empty and the first scanned chunk on priv->orphaned=
 has
> only one reclaimable orphan, netdev_dma_pop_free_pages() pops that page a=
nd
> returns n =3D 1, leaving priv->partial empty again.
>
> netdev_dma_get_pages() returns on any non-zero n without calling
> netdev_dma_add_chunk(), and netdev_dma_alloc_netmems() consumes that page
> right away, leaving pool->alloc.count at 0.
>
> The next RX allocation then re-acquires priv->lock and rescans priv->orph=
aned,
> multiplying contention with remote CPUs in netdev_dma_release_netmem().
> Passing nr into netdev_dma_reclaim_orphans() and reclaiming across chunks=
 up
> to NETDEV_DMA_RECLAIM_MAX until nr pages are free would preserve batching=
.

This is a valid issue, can be fixed by scanning up to nr orphans. Will
do in a subsequent revision.

>
> [ ... ]
>
> > @@ -253,6 +309,8 @@ static unsigned int netdev_dma_pop_free_pages(struc=
t netdev_dma_priv *priv,
> >       dma_addr_t dma;
> >
> >       lockdep_assert_held(&priv->lock);
> > +     if (unlikely(list_empty(&priv->partial)))
> > +             netdev_dma_reclaim_orphans(priv);
> >       while (n < nr && !list_empty(&priv->partial)) {
>
> [Severity: Medium]
> Should netdev_dma_reclaim_orphans() back off after an unsuccessful scan w=
hen
> chunk allocation is falling back to the slow path?

As flagged in the other patch, a backoff could help in theory and was
left off for simplicty in this revision. I will apply this for a
following revision if I can reproduce these spikes.

>
> Under memory fragmentation, netdev_dma_create_chunk() fails immediately
> because its order-9 allocation omits reclaim and compaction, so
> netdev_dma_alloc_netmems() falls back to __page_pool_alloc_netmems_slow()
> while priv->partial remains empty.
>
> With no cooldown or backoff, every subsequent slow-path refill re-enters
> netdev_dma_reclaim_orphans() and scans up to NETDEV_DMA_RECLAIM_MAX chunk=
s
> under spin_lock_bh(&priv->lock).
>
> For high-order pools (pool->p.order > 0), __page_pool_alloc_netmems_slow(=
)
> returns one page via __page_pool_alloc_page_order() without refilling
> pool->alloc.cache, repeating the 8-chunk scan on every slow-path allocati=
on.
>
> That causes NAPI latency spikes and priv->lock contention with remote CPU=
s in
> netdev_dma_release_netmem().  Adding a backoff or cooldown after an empty
> reclaim pass would avoid rescanning on every fallback allocation.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010810.34=
36586-1-namangulati@google.com?part=3D6
