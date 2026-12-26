Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284448;
	b=0qFFFIc0IqsLajfjcRHY3fem6nCUL1Y+L4OXdUyNr1RQSSTER+ddfvMtDaIdDxpYoG7k
	 ciI4zP+3uU925g0gXAXSuj1IYJgvHYksEHTgqVgt2zqch6nvN5GLAC52rD82eT10ciWka
	 2SbOVVyr7N4rzaLrDsKIcmBa5f5uIPgWdhDhMsk/CK1d+G/chDS07lWU1++socjCk++40
	 bgtCEEIgV12mSVBbaUr2QOsYWMIqHvQocV8KrwGHZJBZZ8dOQWfVvuFh37LjTeN9S72uv
	 qmvE5jTrRKTVg0QdkuwvQLQ3YdcjwkEnrUsC20Lop+FAPBVES9LTijhdCVXHGL6X89g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=OPwn2Y9aByef5PFUp2gkp1+MtUrnq3jnz82isudeXSo=;
	b=tnVPJVEZo4cM8EV7xZuzj7IX9iPrsu1h/oKz6qn+WpYFBSUe3q9WbRj6WNHqqRApP/V7
	 RFNRRnov0T5d6OLw7wkmU222nsohWsb7bZyxwAQm/yCkjDsYi2KgA4yLYjeGjoOOVnX4h
	 X5CjniO3+SoT8F7QvPZadTqce/05HdKISQTF26mqZhGb2B1XKKKE8x0UYzKaTtfJT42H1
	 vXu+ScrS1mfgvx8GWYRSrM17DkgvxRjzlkbqetgcGUSqzO1WgeGY5FOJdyc0pa0T5W8Op
	 gZXnJGc3H6VuurIuzYVHamDzpKRxn/BwawZwPy1X0JHNq5eQbMw+BAO657SFeueNvSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SjqALFHe;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83FD606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 11:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SjqALFHe
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1810817a91.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 03:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284447; x=1798889247; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OPwn2Y9aByef5PFUp2gkp1+MtUrnq3jnz82isudeXSo=;
        b=SjqALFHeGL/W0GNgAf3qNm2viM81H74bxi2WhwX6jYDP8jf956dRDeWYLfVPsZolUt
         jYmhCxS2RcrxF4FUiq18TIbL75izx/mgHdBBShHsB4SXMtg89LKC0QG57HZ7GOqcY3o8
         qEJWb7hNf6meIdnm2ioMdCV+VQEVjUtQuQX5Jkvk+iBkhWyKcQCSQftf6vhR0HXmCNKK
         A5gmip3BuyLasna3eLM96fGD56bGZ6EiX2Fs1U7AcR2ubfAD3El/NgXTjaugPnAqGOUx
         yfliiAPUbIPPR1Wpb7pZqMg727Foo6SNzw/6/y+1z8T/TfH2bMsz3h+lRHENzPeqL7mh
         K/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284447; x=1798889247;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OPwn2Y9aByef5PFUp2gkp1+MtUrnq3jnz82isudeXSo=;
        b=Rl3zQzS0ZHmb6oK1XvU/PbgmdpkQLPdTwg2ut42hItYd9jHheI7qfHV4bGSA2HGUIZ
         uql/zytCYzIJBabVQ5xMFUk23evWoCUeWpyvtyF8U39mtE+2gqUtlR/EmAR7WlItQIHN
         bjh/7loNeUByzjSDNtKYDyzpwbJCLXIY38UN+ylqM5oOCGqg4hgNE52dp+p7ZJuw5tDj
         UJ0EoTKpf9h4/OvBN05V1fOiedydoMulnz8DwSd9WBWAFh1hGo40xgBVg8u1+yFphmym
         19jQ8Y+zQf39eTLOravsqEC7uUPHb+bItySGT3iw8EK0WDGC6ayagE4tr7qOIok3eG7Y
         0Bnw==
X-Gm-Message-State: AB4q+uFHHkcWdKVUUUVpdqZ0HZ7kj2l6REvm10Iv5kgGepYSmS1Qe3GZ
	DkFbidEfiZnFO7iGBUiuf1FgBB28hYZku9gHNe2cXvG/3MdvDsUtebaH
X-Gm-Gg: AZFdTZfrVJTgDhKGbG4GojFwTZt8jyZUYFYYaGpIRLiHagZYyccQ7VhAkswJWcC1Ijd
	42LCVrbq4bq9xm/2Dy4XxrTlteoa7BwrZIkX5kkdp8WA8t1ajRNV1LUveUlmddzdpUTp2GpNIR+
	Es//0x7n9GjvCSYRr+7oYhXUiKqS7HKoYpjPuzIL3T4PjU5UmkDyD9BGoqSw2qQUqN1f3YgIiOv
	cSPGZxujm3L5AdkRyDnS8Ar0X1/uKNWPHYkXyuWRfz7iCDFQO+QXfAZZPvHoYZ3zxFeIYJUAA/f
	cLU2isKWrok0d+kOJxbHYh0nUPp+xfYUHbnVTP4vg95qZ/cG7VehoKrrG+6zfNK0S5cK2lYApxx
	7Tiv07F3B3Bbjmg4VEFLk4TwEHTtc/UCirSJrO9ttmMK5s43mJByXfC6+N6MP4TyVX1I12XF8l7
	2BErvaUsfzmxGTJsdjsPTiNXdEor7E8sZAd44Ed0CevJdw3gyDS6rUM1JJBptpWHjahBbk3H+jk
	kgQ6cR07oMrAQjLTtlMrqyVnp/lrpe+fk47ELH6DGbPKFsZKPq6vhQwk2fFiLv124uFKKTqno+u
	X48F0Qu1Tzx6gkMXkysnK3qsas6EALhrtVYmzlfzD5fJhqC/fFhjH8vA73Gxb0+mdg==
X-Received: by 2002:a17:90b:2f45:b0:3b0:e2a9:3466 with SMTP id 98e67ed59e1d1-3bbbb486bd3mr11117723a91.16.1798284446971;
        Sat, 26 Dec 2026 03:27:26 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe7c50692sm18042457a91.7.2026.12.26.03.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:27:26 -0800 (PST)
Date: Sat, 26 Dec 2026 19:27:18 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, akpm@linux-foundation.org, 
	kasong@tencent.com, hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	yuzhao@google.com, heftig@archlinux.org, steven@liquorix.net, suleiman@google.com, 
	oleksandr@natalenko.name, linux-mm@kvack.org, Vernon Yang <yanglincheng@kylinos.cn>
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in
 lru_gen_look_around
Message-ID: <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
References: <20261224063133.2723749-1-vernon2gm@gmail.com>
 <sashiko-outbox-287951@kernel.org>
 <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>

On Fri, Dec 25, 2026 at 07:00:30PM +0800, Barry Song wrote:
> On Fri, Dec 25, 2026 at 2:32 PM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mm/mglru: update_mm_bloom_filter() feeds folio memcg density
> >   to mm memcg
> > --
> >
> > commit 0d7c66530014084b85b66c64bddf78fa0f9735a8
> > Author: Vernon Yang <yanglincheng@kylinos.cn>
> >
> > mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
> >
> > This commit adds update_mm_bloom_filter() so lru_gen_look_around() records
> > pvmw->pmd in the Bloom filter of vma->vm_mm's owning memcg instead of the
> > triggering folio's memcg.
> >
> > > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > > index ca2b39ccb1f35..d8e2930420fce 100644
> > > --- a/mm/vmscan.c
> > > +++ b/mm/vmscan.c
> >
> > [ ... ]
> >
> > > @@ -4693,9 +4725,8 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
> > >       lazy_mmu_mode_disable();
> > >
> > >       /* feedback from rmap walkers to page table walkers */
> > > -     if (mm_state && suitable_to_scan(i, young))
> > > -             update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
> > > -                                 pvmw->pmd);
> > > +     if (suitable_to_scan(i, young))
> > > +             update_mm_bloom_filter(vma->vm_mm, pgdat, pvmw->pmd);
> >
> > [Severity: Medium]
> > Can this pollute vma->vm_mm's Bloom filter with PMDs that its page table
> > walker cannot promote?
> >
> > In lru_gen_look_around(), get_pfn_folio() filters adjacent PTEs against
> > the folio's memcg, so suitable_to_scan(i, young) only reflects that
> > memcg's density.  On a cross-memcg VMA such as a shared file mapping,
> > update_mm_bloom_filter() still inserts pvmw->pmd into mm->owner's filter.
> >
> > When mm->owner's memcg later runs walk_pmd_range(), test_bloom_filter()
> > hits on that PMD and enters walk_pte_range().  There, get_pfn_folio()
> > filters against mm->owner's memcg and discards every folio that triggered
> > suitable_to_scan(), wasting PTE scans and page table lock contention.
> >
> > Until walk_pte_range() and lru_gen_look_around() support cross-memcg
> > aging, skipping the Bloom filter update when mm->owner's memcg differs
> > from the folio's memcg would avoid polluting either filter.
>
> This seems like a valid concern to me. I think we could either add a

Yes, this is a valid concern to me too.

> check to ensure that the folio's memcg matches the VMA's mm memcg:
>
>      if (mm_state && folio_memcg == vma_memcg && suitable_to_scan(i, young))
>             update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
>
> or incorporate this patch into the cross-memcg aging series, where
> both the page table walker and lru_gen_look_around() will be able to
> handle folios belonging to other memcgs.
>

Yes, I suggest integrating the this patch into the cross-memcg aging
series.

If we also want to fix the pre-existing pollution the folio's memcg (on
a cross-memcg VMA such as a shared file mapping) in v6.1~v7.5, we can
simply send the following fix, so that it will also be easy to backport
this fix patch to v6.1~v7.5, and then just remove it in the cross-memcg
aging series. Do we want this?

diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..6a89fa7975ea 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4693,9 +4693,11 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 	lazy_mmu_mode_disable();

 	/* feedback from rmap walkers to page table walkers */
-	if (mm_state && suitable_to_scan(i, young))
+	if (mm_state && mm_match_cgroup(vma->vm_mm, memcg) &&
+	    suitable_to_scan(i, young)) {
 		update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
 				    pvmw->pmd);
+	}

 	mem_cgroup_put(memcg);

--
Cheers,
Vernon
