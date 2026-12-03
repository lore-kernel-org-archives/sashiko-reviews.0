Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796328882;
	b=MZItJmex57EDPj7gr2SX10yfi4us70bYV9zVAlbt0dXFtATkl6NCcJMtmz6cfSZ0qj+d
	 Pe9odcsPrjcqobF7Yp83E6t7/ZPDkXvP0KSFGncpm/BdnNaFsmQNob9Nfju6M9ORWyaOS
	 m3dHofHnTEgVlIR507O+6NBceP0M+ysPP2BgctQyqV8lKGVV9aqpZFRprARY5//uJxGAG
	 ekdVreyVx/+5+FCSLW13avhbZGE8tiU3BMir6sxo5qGJlAyxRIFeEymAW0BLcTcMk3BPO
	 tyDdOUBizPNHh/pGmhsqBoR940vxSMhmuymIpCSxv8XDAI5rV0u/iWfzeWelRVskfGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rCBkAPJmlcJbqQZtOmM/TxZu8euoMBW2pvdsgZmZOLY=;
	b=OXOh1vcdZJwThYvbU2a7ap7oNKz0u9535HQnDiAjw5lXf/SjKcV40qqb4UW8KZthF935
	 V9zXMlJ9dTZUtFsQ7A8t6tcayT7md/WN1xpXIk1Ewq0WXkzmG79sA0qFPKOurLXIZxJYy
	 r+bDT23+KReYBfr/OuuBcR7+YM43TQY5fFYxnMemXrFpxHI+IXbMWWNa3c4h2ctxFD0c3
	 kHTpqhTNz5nM6Hk8jK9b5pNceNuVv6G8U4ooemSYhvwQfmQKQuP7u+4N5ACugN3Vz9S/p
	 vWmi4zkHvnZxDu2+QjrVKJJoPqYZA50Ug5nHDHH0VZ9wnSkw2gjec2NWYG3ylLek9Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bLxyX3zn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB47606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 20:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB47606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bLxyX3zn
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4322d310e7so54405466b.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 12:14:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328880; cv=none;
        d=google.com; s=arc-20260327;
        b=VlKkus6hry+AKsUeJTkSlo2M4U2TudRLabCpJkpESq1Tc3AgnMLa7V9pm6JI42ZieF
         9GDJAufd2YNBULwKEaNB8FP5j5lJwFQ+mwNjW2gRTCYB25zjctTGYEF8ILqNKfRovqk5
         F5FHBhrbbKkTUhpbZOHEuNc7xJOpW6XO+cr1UvIuedhG3Pd5GMCgsb697RdICuiD6/IY
         qYFh64vJQluXwyHcYZpwxCazEtqCk7f9kYjVS+Hpfk0LTSxOKVuEcE7LO9L+9Z0oKDvl
         d3QDtRUhYXfZI2HCBUliAqZalEyq4ydExy8XEFgriWmg4lME/BCe9C0DP3GfDj5gKiiP
         qHiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rCBkAPJmlcJbqQZtOmM/TxZu8euoMBW2pvdsgZmZOLY=;
        fh=yG0GPR0QiT6n4FwClexevtHuIFSRQ+sxjflZXF2i7Wc=;
        b=YVX0RDV76LeC+PhpkWxyNenTbfYUnilZDYDmXt+IsDxxLsL+mJ25cwa6IQYx/ie9j+
         OlSZWqX7B5RMAlCBqaqjE3hLrYfppchkdAn2hNjLkP7R1YpGEQzrRya0OS4hHi0R4fCl
         /khVjtIUsyBWhIAqGnW3TAg5G+NfjiLxJ/WEILeJz4X/KkaLb+REnOF74BeKgtGFMWjO
         YtSMvbJ27tkbyTHvT1OsZNBEBDDdbdzNNSmVxBVdq2b6GrxunZpX3qLu9frCu9XP0UGZ
         Z8OTjva/UK++hTMov5KvRDyJGi5f8XtoAnSuwUzFhjJ0XSRQFXtkrNeMc09517N8lTG0
         /hYQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796328880; x=1796933680; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCBkAPJmlcJbqQZtOmM/TxZu8euoMBW2pvdsgZmZOLY=;
        b=bLxyX3znE67oN+HabW/unAWp4YrOcW26lirqc4b+HgaTLzWNWrIE3l58/rR04HnP7Y
         acADiQZPekL1f2Ym6YuOjnayzfMX6YymuVAY0SNwEa/nWIVBg7Qh50DTiVIuVdElyGhJ
         3dctX5Jdfh6/8xj/btZD8Z332RafW5cGSzyGZndcHCG06Tv1poqy1Hrw+4DOm6h0xi8X
         VDTonOtnNZCOEb8JqqUaP57QHtKS789pmZqWnd6xaFjJGl/g/xO91VHAM3uZDJIRZlzD
         O3lXvqsEtEfAWLWB7whGGQ33MRwFwtgITsoXhvKBTjPSgFhdzTBjLrsqVyCYnO5xkYMj
         inxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328880; x=1796933680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCBkAPJmlcJbqQZtOmM/TxZu8euoMBW2pvdsgZmZOLY=;
        b=0RktZZ93Esri03q2RZKrdPaI31g2nodPNrFVV+OtEe7ly5gTxyGiFoTP4BJ3nzYD6z
         VHG4fB0wHNLIR24++JCDaskRtfQmgsAt+wEdIyQgVrbsoq8cw92pEhI3SPjxcOYTfXd4
         TIe6gp4EWV/WWf3WlbxZ2drNs0nEtA02MuJWiquD8+aIHbUm4Jpn/NQwiGD997FCpxJO
         8ILDDPzPWj69LuQztFEoDKpRpmZj/8HOALiCvSqD5AMEOmu353caQfn/RUEjazW5pSSD
         rpyd07j2b3dGuXK8e7GRTdOWfu8mGPh9+63kr2Oei4rFhFM4iT8XTtJXyq2XkNShDSbA
         01ZA==
X-Gm-Message-State: APuU4Z85ezKnTUDcy8AH26toLab/IIoWSGTbFopQUATaUgGHMqF6O20b
	2aFUE7L5wf6f4o2McoJnMCXIKHEhnHdYlvV9kmvT+hbv9fNSvoSNpHxGKQvcUsiK4z4DIcWfAtg
	dpWwbhiIYzQnhnYo30HG8qk9WtR/PGxj1FGaeIuQ+QCut/mzq8dp6S4PwFRqaDw==
X-Gm-Gg: AZFdTZe/g4vYm+HBcCN0GWuU+zfdw6nJkSAWG+OLcAOgwUFEh5aTayn1NrMfUls6uEn
	Wl8ZyvtT6+UvfJ+qN0Z0L4S/ES7GKRdqiq/xw+LRzCudyThawByhLG5ByqMCMCP0okgOYVklHHF
	r5+q5P3S7gzXFlCMnSx3YFDoblp1J48LvBHVoCUtiQMlwidyf8aqkpsLJk5xpB+wtnWKvOPrp6t
	nH4Ho75c/w6ib3vmrIqUWQApf1ehG93zvkGwawYsUDDmtz9kTbY6Kr+nbmDi8ca2hGblJC8Ewi3
	YDsEh45ERHsPPIfsJSrdwDSIA8jxV8yYvs8sMGVlm72fMI1LDFx0ftdNnRxBfgSbFvzwry8ghYr
	VZlrLRUnfHgIAcGrrUtr+YCRuXssyTyqFahRg7o0IuG6xCpLyQyfmTs2p5Xpaqw6GPXPn/qfABS
	hFtnPM2QK1FGGVbIZkr6yIwz+9724hq/ymdSf9ijJpGBTHQcTPBOziWFDB4jZxf8EKl8UMap0Y6
	mzV2N93T1iqhNFT5O2/rXzzMhLVY8ClFQ==
X-Received: by 2002:a17:906:1310:b0:c31:8984:7fad with SMTP id
 a640c23a62f3a-c513a999e32mr2897779766b.15.1796328880081; Thu, 03 Dec 2026
 12:14:40 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-15-jthoughton@google.com> <sashiko-outbox-245282@kernel.org>
In-Reply-To: <sashiko-outbox-245282@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 15:14:03 -0500
X-Gm-Features: Aa3M54pvUpI5wrOKKRuYBplUiy4-dxQK-mo5BlfVOOWuecThRQOzYY_mGMI7U20
Message-ID: <CADrL8HXXE7TA8TWc7-qyB4ukzoLi4mbe5VXgh5yydqd+_F26Zw@mail.gmail.com>
Subject: Re: [RFC PATCH v4 14/18] hugetlb_vmemmap: Use vmemmap_update_pmd for
 replacing in-use PMDs
To: sashiko-reviews@lists.linux.dev
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Nikos Nikoleris <nikos.nikoleris@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	Mark Rutland <mark.rutland@arm.com>, David Hildenbrand <david@kernel.org>, 
	Ryan Roberts <ryan.roberts@arm.com>, Nanyong Sun <sunnanyong@huawei.com>, 
	Yu Zhao <yuzhao@google.com>, Frank van der Linden <fvdl@google.com>, 
	David Rientjes <rientjes@google.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:20=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: pgalloc: unguarded vmemmap_update_pmd() breaks !CONFIG_MMU
>   builds
> --
>
> commit a3d7576c0c3addc7b2e755448281986800bebe5a
> Author: James Houghton <jthoughton@google.com>
>
> hugetlb_vmemmap: Use vmemmap_update_pmd for replacing in-use PMDs
>
> This commit introduces vmemmap_update_pmd() to replace in-use vmemmap lea=
f
> PMDs with page tables in vmemmap_split_pmd() without faulting, and moves
> split_page() after the PMD update.
>
> > diff --git a/include/linux/pgalloc.h b/include/linux/pgalloc.h
> > index 9174fa59bbc54..37f930bec1dcf 100644
> > --- a/include/linux/pgalloc.h
> > +++ b/include/linux/pgalloc.h
> > @@ -26,4 +26,27 @@
> >                       arch_sync_kernel_mappings(addr, addr);          \
> >       } while (0)
> >
> > +#ifndef vmemmap_update_pmd
> > +/*
> > + * vmemmap_update_pmd - Populate a PMD that is in use by the vmemmap.
> > + * @addr: Base address of the remapped PMD.
> > + * @pmdp: Page table pointer to be overwritten.
> > + * @pgtable: Pointer to the page table that the new PMD will point to.
> > + *
> > + * This function is only to be used to update PMDs that map the vmemma=
p to
> > + * point to a page of already-populated PTEs that map the same pages.
> > + *
> > + * Implementations of this function must ensure that, while the update=
 is taking
> > + * place, CPUs will not fault on the remapped virtual address range.
> > + * Architectures on which pmd_populate_kernel() does not guarantee thi=
s must
> > + * override this function.
> > + */
> > +static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
> > +                                  pte_t *pgtable)
> > +{
> > +     pmd_populate_kernel(&init_mm, pmdp, pgtable);
> > +     return 0;
> > +}
> > +#endif
> > +
> >  #endif /* _LINUX_PGALLOC_H */
>
> [Severity: High]
> Does defining vmemmap_update_pmd() without an #ifdef CONFIG_MMU guard bre=
ak
> CONFIG_MMU=3Dn builds?
>
> Files compiled unconditionally even when CONFIG_MMU is disabled, such as
> mm/filemap.c and kernel/fork.c, include <linux/pgalloc.h>, whereas
> architectures supporting nommu (including arm, riscv, m68k and xtensa) an=
d
> include/asm-generic/pgalloc.h only declare pmd_populate_kernel() under
> #ifdef CONFIG_MMU. Guarding vmemmap_update_pmd() with #ifdef CONFIG_MMU
> (matching vmemmap_update_pte() in include/linux/pgtable.h) would avoid an
> undeclared function error on nommu builds.

I will fix this as suggested, like:

 -#ifndef vmemmap_update_pmd
 +#if defined(CONFIG_MMU) && !defined(vmemmap_update_pmd)

Thanks.
