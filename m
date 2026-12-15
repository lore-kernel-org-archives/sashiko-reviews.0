Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322459;
	b=cC0VZdptBqpFW8cyO9BjWwuSKCTu/aFf9VTuo6t76pO0Vjp5YjKhG3Ifch2pTy10U4CH
	 F+j5LWsNq6sAnEc8U8GlSmhTvtMmZlDiV9q81qCihBcyPV9HTO7X6XKd3Ma1B2gSPShOK
	 yeFK632PE0l9YvExFFY9TKUDAK1Qifo8f9CumytdAPpUFwyYZacRDFEtjfCmS1TB0FBKS
	 8Li5LF6b8zZGbRz8p4LG6YPwPBUT6dComRdx381kuJ+Q/zwz6Q9G8Y6d7oA34JwtkPOyC
	 m3mODG4GVXXRKCvwOGCCwFW6+bBK/u11csMR94PvlnFEGT2RdWUSvxgMcgnt1zpOzsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BFt1Tlq3amOT+gfLUxSuphnCOEdRxEMjWezXDBy4dyg=;
	b=UoFHjW6o6AMYA3M10Xm42DYgeAbkbWfB4zI1JUl0s8mRpUj5KomUGuIRqROYhQXHbG/4
	 PMeT1tXcp6uSmRnZi4k5KTVXEAy/WjmbZBA9qA/KRI7PT/RIb6MJh5yFhB207+ro73QfH
	 epIa9NVt4zu6bFcti8Owm8/i8H4J8e/7ytPTVy77I4KyRi1cop76l4whaALhBELlGGebf
	 TRy5RIp5kJ1Cqe2YqXMUn2klO2sNttb3pxUNvqmee/9N5uHw10WqcFc3vBtqoh3irgRYe
	 aXmzu6TKfhneuZP/5q27BJfCb+LfNEXDXyi+FrkxsLFCRDJso+iDWsFx9DCCMX1ha1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aIEZvBLc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91354606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91354606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aIEZvBLc
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso35375e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 00:14:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322457; cv=none;
        d=google.com; s=arc-20260327;
        b=sVxttMz6i+WvZCUpZgzka/xEwA0MLVyt1DCqp8fj+1bSaKZGMNRq37dvSsEaqUKRUQ
         NGnsOJstv4Xfk8p3wf2Hj03lOVpj98ne4Hy2POXHLf5nf55wstxoGS6EkXL62XQtVRo3
         Hr3DwPdITOdIs3KoXOfx/c9Yhm+8HhM8P9SgXuMBE10lDPuMTYPnFDUXdiR+2DBzM6Pk
         wHGYONrUCsFILKk13/yo7aGjggs42xmHWxtY3HhE1sBHdUEa9LOUkOHGLkPxkp7T/vwx
         bqa2PJoWbuB4Nmx0kVnh8Xiy68s57bkfeFc0DEmJytHgmfkIYYRR7dZETpBWPudEbzL8
         GDPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BFt1Tlq3amOT+gfLUxSuphnCOEdRxEMjWezXDBy4dyg=;
        fh=fkqWaVmoqWWS6TKQ1ZDQwqMAcuRqmpkpmIVpGLcFNc8=;
        b=cFKyanuso516FRW0Mgt+EdNNwGXkE/Kt+Y/Ampk6vLcDG4CeBi3qAFaslVY1+PjrvP
         Mdf86A60n8A1F8bwTxAyLHJpAUOUQv4lFdREb8HWOSinbO3PJmR2W9nTaUA8bhMAXgAQ
         kDtHvnzjpXPipVs25hdWY/eNuhHgEhSC0+GJLF+6hFTakfJG2dZJfCHgDCIycUDtHscL
         JsKcAkhBwN+5oyMmGU6LPRMMdeC9YwJ20Ib/t6On2DqQkLwQ6leTTzAUzNEpNptukj/d
         aRZzoAvkwJcQYQ8SBogp/Ps8DBW+JnWlLcsO4X8sG4L0I/qiirO7SnbLiGYIRkQjVIhM
         9jcg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797322457; x=1797927257; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BFt1Tlq3amOT+gfLUxSuphnCOEdRxEMjWezXDBy4dyg=;
        b=aIEZvBLc0FWWfyQIBzmGxuVc4scRy01YPbzZqpebeCHW7ucxKLPQ21E+6hAPsYsSQq
         SzP5a84B04Elt7NOtfn/BtEBw89DjVcII7mJj/9Uo4Hb+41GVlAPXXLmwOlQe1z9KShF
         ap+oS4fVmpt0tX/e1v30DcrnNIHPpJM/zURP8goWcb7k5nwU8AT+9gMiq54segLybgfS
         zC2GWHRvwhvFbcwCH569yPbZumWHGmTtYiCEYh0yM/FEV3Myq6Ss402orV/K+LsTUCrt
         AZMlpKR3muOGdbTqD0WXyRxeG+Wz5zcjgVrvy16IgYe50EVKSOQDvPNvo1UQCj89Zw+V
         tGVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322457; x=1797927257;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BFt1Tlq3amOT+gfLUxSuphnCOEdRxEMjWezXDBy4dyg=;
        b=h9AbvgpJ7k9uBJQ/RMTdWKEJOagPeZAXMxRc2WaAxly+OkbpY3pGm0Imnff9cAmUtE
         IBcT7iwS3hxSP2a4XCvxgYZaBLFPQr+G10V5+sOoK0EF7Yi/JxQQJ/nFevP+FI50zqi1
         IqizE9cwP9/nOxpklqP9Gg9Uq9VRMfH762NpG3qlRzseGGXb3eFS3FE0I5fUVgP2xCQn
         dv7rzGnsVNW2LIP36CrnhXGHexqVi05n+SgEH9jMeO9g0Wzff3ci7Miqfsyiio+0APow
         mIs1yboV8DYtOkNwJbrJBQm+eMDwetSkHSPtkiBwcbuDmBflvDbY3zo0yyOE00E8k5CM
         RVmA==
X-Gm-Message-State: APuU4Z97kqykd10n7nG30y2UnwLsmEXqJSKvXTB3K3b+vgpbAAAKFLjV
	+lyqwYV+xkc9yYArDp5Ho+9XoOlgoAzQlTYobJK0CAfFk8lMZUQeNj1u4g3OkePheRegHsY9SAX
	db0W+fmqLZzFTg8Rtco2zRKYTGV60zKVa0d3UX6knvPZlazAUylAypt/o7NM=
X-Gm-Gg: AZFdTZdL7pG54kE0mkzQf9MCuIeQkKv/s1JyX9Ko8zALhrqkYRh9jD7GUUEzFMoptnw
	atl4inRr7saFSGdKDeKQmOvCdAB1fApg+rqcV4NVK/dBfhCfHyIDg2rCjP8/7WrGNmG7fYp6tKm
	VHK3pC3cKBMxJDVFYz/HhJt629TGN5JDAduvlYdVnffd+dJWDJSmA1eF6t2YKnOI1OjaE/RFH1b
	/RLhfRwgEaoPE3H9o2z9oSUISQhFpjuTawfg6tUDnY+I4YQoZFimR0ZwpvSItfq39wn6qjFragi
	219dY8lRAQEWXr6So3aJNA3vIUUEWmy/O6AR3KWybNVCsmEsJnaK+2plZqdmneAHL+OUuJyOigR
	s8E+11aeeLWOJH10+lMbvwUfYehBH3MtcnKKHWwIdFXqPJsBgi9rNhOvJ2b/eTqT6kXAGnOFkvG
	gq+e4DJQg6J9osRnHWBgLsIwIjRMpldmwFcco=
X-Received: by 2002:a7b:cb43:0:b0:4bc:2104:45a0 with SMTP id
 5b1f17b1804b1-4bd8aefc82emr209445e9.23.1797322456300; Tue, 15 Dec 2026
 00:14:16 -0800 (PST)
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
 <20261212010810.3436586-8-namangulati@google.com> <sashiko-outbox-266168@kernel.org>
In-Reply-To: <sashiko-outbox-266168@kernel.org>
From: Naman Gulati <namangulati@google.com>
Date: Tue, 15 Dec 2026 00:14:03 -0800
X-Gm-Features: Aa3M54rHcriTiCPKP0rigJVQE9GcNFpbmtp64Pn6a38vyV9KtIs0d6pFIb_qBMM
Message-ID: <CAMP57yUAVWU5qdffMTsya8PvBVjpSvRESPoYcTcw3KKft3aXTA@mail.gmail.com>
Subject: Re: [RFC net-next 7/8] net: netdev_dma: follow the page pool to
 another NUMA node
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
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: netdev_dma: old-node chunks remain on orphaned list
>   after node change
> --
>
> commit c5448850b960f74fb1eeb265fd2ac96aad6e06d8
> Author: Naman Gulati <namangulati@google.com>
>
> net: netdev_dma: follow the page pool to another NUMA node
>
> This commit records the NUMA node on each netdev_dma chunk and on
> netdev_dma_priv, and removes old-node chunks from the partial list when t=
he
> pool moves to a new node so they are unmapped and freed once unused.
>
> > diff --git a/net/core/netdev_dma.c b/net/core/netdev_dma.c
> > index 3d3cea1e8f0dc..544b6e775ce84 100644
> > --- a/net/core/netdev_dma.c
> > +++ b/net/core/netdev_dma.c
>
> [ ... ]
>
> > @@ -278,7 +290,7 @@ static noinline void netdev_dma_reclaim_orphans(str=
uct netdev_dma_priv *priv)
> >               if (!first)
> >                       first =3D chunk;
> >               list_move_tail(&chunk->orphan_list, &priv->orphaned);
> > -             if (!chunk->mapped)
> > +             if (!netdev_dma_chunk_usable(priv, chunk))
> >                       continue;
> >               for_each_set_bit(idx, chunk->orphan,
> >                                netdev_dma_chunk_pages(chunk)) {
>
> [Severity: Medium]
> Can unusable old-node chunks on priv->orphaned starve orphan reclamation =
on
> the new node?
>
> netdev_dma_change_node() takes old-node chunks off priv->partial but leav=
es
> them on priv->orphaned, and netdev_dma_release_netmem() keeps appending t=
hem
> without checking netdev_dma_chunk_usable().  Each skipped chunk in
> netdev_dma_reclaim_orphans() still counts against NETDEV_DMA_RECLAIM_MAX =
(8).
>
> With 8 or more old-node chunks ahead of new-node chunks, a reclaim pass
> scans no usable chunk and leaves priv->partial empty.  Because
> page_pool_refill_alloc_cache() waives only one mismatched-node page per
> refill, this forces repeated 2 MiB chunk allocations and DMA mappings.
>
> Detaching old-node chunks from priv->orphaned in netdev_dma_change_node()
> and gating priv->orphaned insertion in netdev_dma_release_netmem() on
> netdev_dma_chunk_usable() would keep priv->orphaned limited to usable chu=
nks.

This is valid, will make this change in a subsequent revision.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010810.34=
36586-1-namangulati@google.com?part=3D7
