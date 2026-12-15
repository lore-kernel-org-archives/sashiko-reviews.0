Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338194;
	b=uOwZNYt4CrmhnBfjzgtEuLLy1VHfv8NuQz+skHHUoCjIRVhpRsfdaLXr9Dz1lRmnmWue
	 qXzXLUTKfJK48HofXDAVGJtDFe0yuz0hxVIHDB/YjGgoiSRWinRnMtsbwsEYWzbQ+mABx
	 4TvbqLrvBpm3i4krPsNc3PBuREQq1Pu/ZbcwMXkuQJ6tnnUv+qITzsNAfOUMNTr0DoDaq
	 9M4QWCLK/95T8cFHIeplomtnQZfGVk46ktSAsf9Mphfl+abL5/RfQdYgqwj6KwtOAFokl
	 irrX2YxZTXlb6XWs0iiUw/v4fRgLXwCYEZWEFe1fxCWNEW54ZiBbzwIRrnQtBd7/vKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338194;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IHxcGzsVyDKTPiNOluQlDsLtpvYdo3vhiaR4Cy/0qk4=;
	b=5Q80Gi8MwpsPLlaD4FU5uXlez1M/nDzSIlkuhQnoWGQiGadG59HZlcqejY+SDxJJi6Ot
	 srrQNTls4KQzzXyKUipBLGxHXvfLN14Dcrx7w40iptvFe6UpKXa8TWCOmjW8IAQTX/8S1
	 DTdjhowfjAcGsbjX5OgMX1XdTNAJbpHxDe47LsqsBZE1g1e5ZPFeoe/gyNKOIfMVBrNFN
	 OSQNsviN1vN/rAVJgccVaP57Ze/Ik/+yTlY/DuvX69zOJs0FX6tZ1RAeV2d0EI90XE6Zk
	 zwIfToRlzzl0xqfv3G6Y1pGmOdUDcqrNb9Sl2i2XEQkzX8sH2NJx9gSWldO2cS1/MaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lxg1xvlx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCDD606A324
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 12:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lxg1xvlx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87EA1F01570
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 12:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338193;
	bh=IHxcGzsVyDKTPiNOluQlDsLtpvYdo3vhiaR4Cy/0qk4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Lxg1xvlxPTzu4Fj7jiKO2pZQ8BIi5c9abWdw/6OixCzGGXQucbtmnozKOmZYxnZHv
	 o9iWGapcTwxBAfopsthqKUxpLLxLtOInAiGu64f9dfdrmpQIz+10dKywO8n/hEJSYy
	 i29CXWH7M/ydWCwCbHjM9hHBOOj5qONhaW1rYSaQ7vESEhY6dKf25JDtF1TvAERzwD
	 uIXnKG6mZ8Ecr+EnO8x5vbmklde8yMI/ndv4Uw2330zdr7J4bxrwpapOuCjJoI8d2u
	 uTTyZe29UuCc1mQsYptgDqxeuiotuFqXVr+7TowEX/OL/s188FpNzSeXBs6ULP8B4M
	 u8HJoHvLwRBUQ==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c9138f7edso75008085a.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 04:36:33 -0800 (PST)
X-Gm-Message-State: AB4q+uHY+om5hN0sgFlDoPnWAR/TrhJbn84n47afSMjTvHxFOkq0+lM3
	IkLm+pKui5JBggoKA77IE99C0nc+LvaYrl/rdhV+oisv2N5GMusMuAgrfCYQg8JLdJVm8yREU6S
	wP7VwalMelukElGWH51YAQ2/53Gxld3o=
X-Received: by 2002:a05:620a:7081:b0:94c:985f:d64b with SMTP id
 af79cd13be357-94c985fe92cmr955151085a.62.1797338192827; Tue, 15 Dec 2026
 04:36:32 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <sashiko-outbox-267925@kernel.org> <20261214073223.78788-1-baohua@kernel.org>
 <sashiko-outbox-270131@kernel.org>
In-Reply-To: <sashiko-outbox-270131@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 20:36:21 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zsa-scPKCOSabgA6AXwu2nJHChdnozN+R+GOEbMp70gw@mail.gmail.com>
X-Gm-Features: Aa3M54rPidj2Tkwek66cjxUWBNR7gso_co1r48FUf_r24ossE_EJZEKZf89vmJg
Message-ID: <CAGsJ_4zsa-scPKCOSabgA6AXwu2nJHChdnozN+R+GOEbMp70gw@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: reparent without aging the parent memcg
To: sashiko-reviews@lists.linux.dev
Cc: akpm@linux-foundation.org, axelrasmussen@google.com, 
	baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, david@kernel.org, 
	hannes@cmpxchg.org, harry@kernel.org, kasong@tencent.com, 
	kunwu.chan@gmail.com, liam@infradead.org, linux-mm@kvack.org, 
	mason@kernel.org, mhocko@suse.com, mkoutny@suse.com, muchun.song@linux.dev, 
	qi.zheng@linux.dev, ridong.chen@linux.dev, roman.gushchin@linux.dev, 
	rppt@kernel.org, shakeel.butt@linux.dev, tj@kernel.org, vbabka@kernel.org, 
	weixugc@google.com, yuanchu@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:32=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: drained aging in try_to_shrink_lruvec() leaves reparented
>   folios stranded
> - [Low] mm: commit message misstates swappiness and AGING_PRIORITY
>   threshold
> --
>
> commit 3e66c99ac6700117537ca2cea37a9cab5e0090d7
> Author: Barry Song (Xiaomi) <baohua@kernel.org>
>
> mm/mglru: reparent without aging the parent memcg
>
> This change allows drained aging in try_to_shrink_lruvec() at extreme
> swappiness values once sc->priority reaches AGING_PRIORITY or lower.
>
> > - At swappiness=3D0, a parent memcg with no file folios may receive fil=
e
> >   folios through reparenting.
> > - At swappiness=3D200, GFP_NOIO reclaim may still have a scan budget fo=
r
> >   file folios, but drained aging remains disabled.
> >
> > Allow drained aging at extreme swappiness once reclaim priority drops
> > below AGING_PRIORITY.
>
> [Severity: Low]
> Should this say swappiness=3D1 rather than swappiness=3D0, and "reaches
> AGING_PRIORITY or below" rather than "drops below AGING_PRIORITY"?

Oops, fat finger. Yep, it should be swappiness=3D1. But since this
is an incremental fix, I guess its commit message won't end up
in the final changelog, so it should be fine?

>
> At swappiness=3D0, evictable_min_seq() equals min_seq[LRU_GEN_FILE], so
> should_run_aging() already runs whenever fewer than MAX_NR_GENS file
> generations exist.  The case that misses aging is swappiness=3D1, where
> min_seq[LRU_GEN_ANON] holds evictable_min_seq() back.
>
> The diff also checks sc->priority <=3D AGING_PRIORITY rather than strictl=
y
> below AGING_PRIORITY, which matters because set_initial_priority() can
> start reclaim directly at AGING_PRIORITY (DEF_PRIORITY / 2).
>
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index e504acfed3f68..5d8f661fae31d 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -5560,12 +5560,12 @@ static bool try_to_shrink_lruvec(struct lruvec =
*lruvec, struct scan_control *sc)
> >       bool need_rotate =3D false, should_age =3D false, retried =3D fal=
se;
> >       int swappiness =3D get_swappiness(lruvec, sc);
> >       struct mem_cgroup *memcg =3D lruvec_memcg(lruvec);
> > -     /*
> > -      * Avoid aging the lagging, unpreferred type at extreme swappines=
s;
> > -      * rely on imbalanced aging once priority reaches AGING_PRIORITY
> > -      */
> > +     bool extreme_swappiness =3D swappiness <=3D MIN_SWAPPINESS + 1 ||
> > +                               swappiness >=3D MAX_SWAPPINESS;
> > +
> > +     /* Defer drained aging at extreme swappiness until pressure incre=
ases */
> >       bool allow_drained_age =3D sc->priority < DEF_PRIORITY &&
> > -             swappiness > MIN_SWAPPINESS + 1 && swappiness < MAX_SWAPP=
INESS;
> > +             (!extreme_swappiness || sc->priority <=3D AGING_PRIORITY)=
;
>
> [Severity: Medium]
> Can clean reparented folios beyond max_seq still stay stranded even with
> allow_drained_age enabled?
>
> Drained aging only runs when evict_folio_lists() sets *drained =3D true,
> which requires evict_folios() to return scanned =3D=3D 0.
>
> Consider swappiness=3D200 under GFP_NOIO reclaim with swap available:
> get_swappiness() returns MAX_SWAPPINESS while can_reclaim_anon_pages() is
> false.  Suppose anon is balanced, clean reparented file folios sit beyond
> max_seq, and one dirty file folio sits in [min_seq[LRU_GEN_FILE], max_seq=
].
>
> Each evict_folios() pass isolates that dirty folio and returns
> scanned >=3D 1.  shrink_folio_list() skips writeback, and
> move_folios_to_lru() -> lru_gen_add_folio() clamps its putback generation
> to lrugen->max_seq, so *drained is never set down to sc->priority =3D=3D =
0.
>
> Meanwhile, lru_gen_imbalanced() maps MAX_SWAPPINESS to MAX_SWAPPINESS + 1
> and ignores LRU_GEN_FILE, returning false because anon is balanced.  The
> same stranding occurs at swappiness=3D1 for reparented anon folios when a=
n
> unreclaimable anon folio sits in [min_seq[LRU_GEN_ANON], max_seq].
>
> Reclaim then repeatedly rescans the unreclaimable folio without aging in
> the clean reparented folios, risking premature OOM or allocation failure
> despite available clean cache.

It seems you're describing a rather extreme case where:

* swappiness is set to 200;
* direct reclaim targets only the parent memcg;
* all file folios within the only remained generation range of the
  parent memcg are dirty;
* the anon generations in the parent memcg are balanced;
* direct reclaim is performed under GFP_NOIO;
* no prior reclaim outside the GFP_NOIO context has triggered aging;
* anon still has MAX_NR_GENS generations, preventing the
  following condition from triggering aging, while file has
  only one generation left, containing exclusively dirty folios:

    if (evictable_min_seq(min_seq, swappiness) + MIN_NR_GENS =3D=3D max_seq=
)
        return true;

* no other memcgs in the system have reclaimable memory, and
  since all folios in the only remaining file generation of
  the parent memcg are dirty, reclaim makes no progress,
  eventually resulting in a "premature" OOM.

I really don't think it's worth adding another branch to
handle such an extreme corner case for this moment. In practice, we
use these extreme swappiness values for proactive reclaim,
and we don't use GFP_NOIO for proactive reclaim.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214073223.78=
788-1-baohua@kernel.org?part=3D1
