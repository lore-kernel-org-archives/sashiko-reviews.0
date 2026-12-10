Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932791;
	b=h2hvZqTUUmKChCw+lCNOAYBirrClsCd4+yjhTK0akIAFkD+Z+Y2JLQJOEAUGXPcC3t7W
	 uBGIJunOaTbI2f7OiEbJ+pHDD5MDGpOvtR+uuNBY/MIthMHRC4usMll7RqmCLKfbMiH7H
	 E0fjEUZogglMNDEok9WeyA0/iKY6crcGs1rrgrRKAgr0oEWROoF289arRXSvNRwZYj9Db
	 yY+uV+0VJ21g6OYQT9z5WWM+CaFP4+nbDYDFWxeI/8aL7+OLUnXkqMwDjgUZx2lDlfTJ1
	 UlxKulizHM1xaO3+DSVtJ+PivSqM1WePNRsgAXi8DQpCy4gmp7KH5PapOSbvKorna9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932791;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8FW3zMeXnsYZOZvW0sriwuEMQBXskXpwF/6uLDKj7pI=;
	b=aK61wMI8ZiIOBuozAsuskZ126BtNf6Jif4TYc6j1Ra5bVXjqiyXg5V+eX6B/sAeY4Ogw
	 rQ3Eu5vIgQeVAQ+SpXVjc1xL02XIjZRGhw/trvx6qNrEGtmbtju43JJVXOUjbBHZXRDXh
	 1tjTCLfv3vEk6/2gg5oYUkfpyF3wmhRFaIeyBC1CcFyYAKLo25UnuOmYhYsZdvfISwsWg
	 BBmO17b2upRwWHAwGJ6uxF4RLsEMY+aROYl/+7SU28jIqxpmLIvmUc/8UkViPNPbr1IsR
	 qg7yRODzzampjy3deGzS4l7kv8RHdvmn/5cvuv95RdYmjQ63ixHe3reZhr//8w69Drw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hk5cyj5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724F6606A68E
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hk5cyj5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABCB1F00A12
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932791;
	bh=8FW3zMeXnsYZOZvW0sriwuEMQBXskXpwF/6uLDKj7pI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hk5cyj5LMpqaU3ldLHfhMZDQFuHFQSydksp/muardf3jKMm9aZhkhWuUO4b57gR1Z
	 9wXtVKc0CtapfFJChKDdfVa7DbNUEw0CbvWFGy8JmYaqHg+Afj2TOAbGAjJdjTXKr4
	 xsm9xiO9FX4OcXAIvJE2lm8mZaqt9lg8Tu34uWqoodCFCs954z2ZyJ5bA+9Yezof55
	 WG1I2HpAFTybMcuGbtWB2sPIPMLKCrqTdmvabBFJ37QmpDsJM0NIXaUrX/ubUtzktg
	 vzv4wFaFhLNuGLBFPIHA0uUkqeVym1I6I3Qci+TE0OTkCqXpTd/Q8PN8ZVSzZ61M1G
	 IpasdTp4Gw5zw==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ae474103so33505166b.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 11:59:51 -0800 (PST)
X-Gm-Message-State: AB4q+uEAhud783ZPIgNX6PO7W6JOauVd7jePQ0xE2Z87TnknBLfu0MXI
	+utLfr4INSgF86jkgMWQ0du9DGJ2NYlJ2oM39qghoLWiLNZNCDcsA0QgBjfoUeyreQzUVW6/zZS
	V1RVNzc/XQBWFkgfpP7vWsk1d/wn5z7w=
X-Received: by 2002:a17:907:9490:b0:c49:c76f:dad4 with SMTP id
 a640c23a62f3a-c55d11a6cbdmr22187766b.31.1796932790013; Thu, 10 Dec 2026
 11:59:50 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <sashiko-outbox-261954@kernel.org>
In-Reply-To: <sashiko-outbox-261954@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 11:59:37 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOMRbeeAkjNZrg5P2fPTwSBvmRm9Am-rvWcijjY_wWasw@mail.gmail.com>
X-Gm-Features: Aa3M54ourn1A03N1amiL7haWQJuD7tr3mDdcq7OnYr3jJHvcG-GKMRVZNczGeJA
Message-ID: <CAO9r8zOMRbeeAkjNZrg5P2fPTwSBvmRm9Am-rvWcijjY_wWasw@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, 
	Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:47=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: zswap: shrink_memcg_cb() does not propagate -ENOMEM stop
>   to callers
> --
>
> commit 142d2aca96a5ae0208a82d278bf53fadeec49d8d
> Author: Yosry Ahmed <yosry@kernel.org>
>
> mm: zswap: avoid OOM kills during zswap writeback
>
> This commit adds __GFP_NORETRY | __GFP_NOWARN to swap cache folio
> allocations during zswap writeback and returns LRU_STOP from
> shrink_memcg_cb() on -ENOMEM to avoid OOM kills and hammering memory
> cgroups at their limits.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 7e580cd9c812d..cbaf928f869af 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> [ ... ]
> > @@ -1259,10 +1265,15 @@ static enum lru_status shrink_memcg_cb(struct l=
ist_head *item, struct list_lru_o
> >                * Encountering a page already in swap cache is a sign th=
at we are shrinking
> >                * into the warmer region. We should terminate shrinking =
(if we're in the dynamic
> >                * shrinker context).
> > +              *
> > +              * Also stop hammering if the allocation is failing (e.g.=
 hit
> > +              * memcg limit).
> >                */
> >               if (writeback_result =3D=3D -EEXIST && ctl->encountered_p=
age_in_swapcache) {
> >                       ret =3D LRU_STOP;
> >                       *ctl->encountered_page_in_swapcache =3D true;
> > +             } else if (writeback_result =3D=3D -ENOMEM) {
> > +                     ret =3D LRU_STOP;
> >               }
> >       } else {
> >               zswap_written_back_pages++;
>
> [Severity: Medium]
> Does returning LRU_STOP here stop shrink_memcg() and zswap_shrinker_scan(=
)
> from continuing to hammer an at-limit memcg?
>
> LRU_STOP only ends the current single-node list_lru walk, and unlike
> -EEXIST nothing is recorded in struct zswap_shrink_ctl.  In shrink_memcg(=
),
> the for_each_node_state(nid, N_NORMAL_MEMORY) loop keeps walking every
> remaining NUMA node of the same memcg before swap_write_submit() runs.
>
> Because memory.max is cgroup-wide, each subsequent node with unreferenced
> entries immediately hits the same -ENOMEM in try_charge_memcg(), repeatin=
g
> two direct-reclaim passes and a drain_all_stock() scan per node.
>
> In zswap_shrinker_scan(), if -ENOMEM occurs mid-batch after at least one
> entry succeeded, shrink_ret is returned instead of SHRINK_STOP, so
> do_shrink_slab() immediately invokes another batch on the same full memcg=
.
>
> Recording an enomem flag in struct zswap_shrink_ctl would let
> shrink_memcg() break out of its node loop and zswap_shrinker_scan() retur=
n
> SHRINK_STOP consistently with encountered_page_in_swapcache.

I think that's fine, this is not intended to be a hard stop. If it
causes problems in practice we can revisit, but I don't think the
complexity is warranted at this point.
