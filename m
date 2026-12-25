Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196443;
	b=LXf9bRQZ09Wj6wZPL01t2FXyN4eg1aIm8c4PbBTWXPVEkw/RgayVGWy4QPOA80Dw/qc3
	 bDzkElc7BTv2AqnzzYTv9uOz54ABSlJT/yRKzQV1qygbkWtB3XJuAFtrrvZEEA1Bs+h1D
	 Dl/wNFe3RTzvu2dnHPSeyPZPXbcZBnpzfBSZNHNZYTWVL024isQxw9z3wtRnoEYdewEbK
	 CpzYzhSEO1hNcN1yxEjwELmENb8uAjk23j5lLyPcRg4kEejaALbvSJQ7UT4O2OSEVr1Lg
	 08vx/aZNy0f7EQzwX7tnWqEy34Or6/nI1Mnyuw1FVDUFq01XvnOQflb+ubDQCFNfdRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196443;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=JQe7N6smEKwkbf3pqUXWe7U3krK8l2QsEbTc0ZZQKDE=;
	b=WOJ4NfwtqmqngbG9ig/emVZBsqn+ok8iLz2BDGjHQ/4Nrq81dDo/rpehSsIwFvxB4N2e
	 S9/EEmrW/cBdRbM5M3hSWIDwaCkcBt8fvzc/QFi00+DIppEtIi/jZt4WL6X6mKud42pkI
	 mWLmdIxATw8g+ue7OkHJvl1FTBU+VykYr4i7vEkiV30r2JwlS+M+LoOKIAIRwWnUJEcv1
	 x7UAYoEAzCet5FDMrA+ggnSo6OP2OVRh9Nr01/iyqqqN+cZI7AucjipNv2ZsYS/2P1jHF
	 FhC1bkvqDnO8JqYURnF4xZKWUrxfNTMOOf01NjyqtVZTJ+L78Abs8vsFXbT4TaDtwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc9nbJCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E14606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 11:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc9nbJCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58A041F000DE
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 11:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798196443;
	bh=JQe7N6smEKwkbf3pqUXWe7U3krK8l2QsEbTc0ZZQKDE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bc9nbJCZ7yZVvXuUvUw/oX55l3ICEHmc4C6cUUROqJNoiC3JkGnWHNpVX6DQ9iCnS
	 8T1e07tuEhSsTFBJzEHSM1raN9qHStkvrVxroqB/8s4NfsdAQrakkxi3260N+NVO7J
	 2VAcJiYbJ6PxdkhfPou+LFO43exeBg8WRRQfOyLsVRV6QueWls22ZPdJk6Cr4JH/0b
	 9yfb4c8ZlLT0y1D/jUMcdd73l21mSic35wcIeyW2ivGoL5QNX5PXorS6fDR/XxJJFm
	 VldYqfm4M5ILeT86L+aMNBiAWa4zrCOYENe7WAirJdd8bq1ffUoG/ygOZhBngpX/AR
	 cV286Pc2n3AZg==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94f7bb4890dso493684485a.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 03:00:43 -0800 (PST)
X-Gm-Message-State: AB4q+uGD6iBz+nhUFgeZqAxqvmPjQdnlgIyla+d0f85jUyKi4Kozao4C
	mOJz6Sew9F4YTI0+RfuL27AKRN+K7iSZnEHNnzV9WJVmKIQZNgysCYh4eLbp2wEzDDigOACUdtf
	gNiENQ0YarglopWNV9l2S8l922nFNF2U=
X-Received: by 2002:a05:620a:40c7:b0:94d:7587:2d63 with SMTP id
 af79cd13be357-9562ad920d0mr2089056985a.37.1798196442566; Fri, 25 Dec 2026
 03:00:42 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224063133.2723749-1-vernon2gm@gmail.com> <sashiko-outbox-287951@kernel.org>
In-Reply-To: <sashiko-outbox-287951@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Fri, 25 Dec 2026 19:00:30 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
X-Gm-Features: Aa3M54oayUbbOlLXsWHV6YXw7aHhNJ8WbUMcJnBkYdB2Kx-A6uSlD49vv5mCtmk
Message-ID: <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
To: sashiko-reviews@lists.linux.dev, Vernon Yang <vernon2gm@gmail.com>
Cc: akpm@linux-foundation.org, kasong@tencent.com, hannes@cmpxchg.org, 
	mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, baoquan.he@linux.dev, yuzhao@google.com, 
	heftig@archlinux.org, steven@liquorix.net, suleiman@google.com, 
	oleksandr@natalenko.name, linux-mm@kvack.org, 
	Vernon Yang <yanglincheng@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 2:32=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/mglru: update_mm_bloom_filter() feeds folio memcg density
>   to mm memcg
> --
>
> commit 0d7c66530014084b85b66c64bddf78fa0f9735a8
> Author: Vernon Yang <yanglincheng@kylinos.cn>
>
> mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
>
> This commit adds update_mm_bloom_filter() so lru_gen_look_around() record=
s
> pvmw->pmd in the Bloom filter of vma->vm_mm's owning memcg instead of the
> triggering folio's memcg.
>
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index ca2b39ccb1f35..d8e2930420fce 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
>
> [ ... ]
>
> > @@ -4693,9 +4725,8 @@ bool lru_gen_look_around(struct page_vma_mapped_w=
alk *pvmw, unsigned int nr)
> >       lazy_mmu_mode_disable();
> >
> >       /* feedback from rmap walkers to page table walkers */
> > -     if (mm_state && suitable_to_scan(i, young))
> > -             update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.ma=
x_seq),
> > -                                 pvmw->pmd);
> > +     if (suitable_to_scan(i, young))
> > +             update_mm_bloom_filter(vma->vm_mm, pgdat, pvmw->pmd);
>
> [Severity: Medium]
> Can this pollute vma->vm_mm's Bloom filter with PMDs that its page table
> walker cannot promote?
>
> In lru_gen_look_around(), get_pfn_folio() filters adjacent PTEs against
> the folio's memcg, so suitable_to_scan(i, young) only reflects that
> memcg's density.  On a cross-memcg VMA such as a shared file mapping,
> update_mm_bloom_filter() still inserts pvmw->pmd into mm->owner's filter.
>
> When mm->owner's memcg later runs walk_pmd_range(), test_bloom_filter()
> hits on that PMD and enters walk_pte_range().  There, get_pfn_folio()
> filters against mm->owner's memcg and discards every folio that triggered
> suitable_to_scan(), wasting PTE scans and page table lock contention.
>
> Until walk_pte_range() and lru_gen_look_around() support cross-memcg
> aging, skipping the Bloom filter update when mm->owner's memcg differs
> from the folio's memcg would avoid polluting either filter.

This seems like a valid concern to me. I think we could either add a
check to ensure that the folio's memcg matches the VMA's mm memcg:

     if (mm_state && folio_memcg =3D=3D vma_memcg && suitable_to_scan(i, yo=
ung))
            update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq)=
,

or incorporate this patch into the cross-memcg aging series, where
both the page table walker and lru_gen_look_around() will be able to
handle folios belonging to other memcgs.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224063133.27=
23749-1-vernon2gm@gmail.com?part=3D1

Thanks,
Barry
