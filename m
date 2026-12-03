Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796328737;
	b=mbgL7KiCGU23Z0tCETKUfkTBzO7ERHHEl6vF+Cci7bleDXccvtbF9lfJIeaHOKC6M0km
	 apEDnWXFowUCaGcJDgPuuhe5kQ94HyQzESuWMII9qm+mdBEmTwJHIgVtyreAVI3SxhbNB
	 xTqOwyyMlL3PnmXHEPO5Cgp+svFOZmdcfNf9r1XCOy/CMJh/uRKpqo3cttCzuCrW9IuLM
	 2loRvVTdnf+j7QxO3GDesqr9Fyc859nvzxT/Jfe1gzGRvwqubLb4IRWI45U86r8LSNJ+y
	 1htwOMZ3wY/wKHewHgymG65hrxgQpCAt1H95j5v533jzzF6by8kY9TmQpEC7FKyB/Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=agI+6gKmt6iF2b3HKG0Loc3eQ3s930MH5sTnfADahZs=;
	b=5JcIGrw5vhcLJ4lkpzXmlfl0HEf634XNU3c1aLIOEIwz6tKEOLpyFpWAOtkOE490Cmi0
	 UTajxGn7thy8isu8yzMPGwmLJQ8ACl72WVelC3l0my/Ogcb+7y+k2JgPeXQ+RcL2Tnn7D
	 5B1D3ownrbyvvrjOFy0HISONWoIjuopkNa14245zRepAcfeF8YpJBBc+7nnrP6m3yt2Mk
	 tZ3Ca49ZKjYgvawmMugTpr17QxhZK1IUWuCEYnf6m5DiEpCoJrtExMSNNASBSMgtH0kah
	 vcpqYsArwm/ENHxRM0eilVbEhULl+vGquQIoulq2QHCWgjcWWc88/rLxI5Sx86tRUNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mn01nrKH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A25606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 20:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A25606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mn01nrKH
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so202251a12.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 12:12:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328736; cv=none;
        d=google.com; s=arc-20260327;
        b=bB/Lek1K8bhZXYQNuFi1jlhjz5CvTyK3NwVOi+GifUlQHRos/SN9KRpJTFaYJR1ZSw
         xxWSUaPBq9fzFS/e27ZovYdHlKjx06MNVNoR0v9KJzTd/Aml80xUIRf/RzBV7nkMVMBO
         nUHP4sVBQgHRlH1DnC0vJEfiNwkk6cS3woOvaZ0XN77tW6YkxG4ucG5YS1ZfqkpjKbxi
         PFfu7nSDIqvioySnU2cV3IZs8SciXlRAkiYJJ3hxg5hDYZn2xctXhD0H0ycvFayd0/9h
         lqAMKOPJnj0bhX8TPDxWTqb9KIFFHB5fmoys9qLXhlYPad5Si9SjNwLAkNVvwAekH0q3
         zkNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=agI+6gKmt6iF2b3HKG0Loc3eQ3s930MH5sTnfADahZs=;
        fh=yG0GPR0QiT6n4FwClexevtHuIFSRQ+sxjflZXF2i7Wc=;
        b=EpQdfGM7Q1UUmErGRB84RimPn7HQsjF2RSXoGHAu8brP2oe4yjs5Z05LaGO51U+sqH
         hrW8oQdMKts4H+PoNblT6wgVN8fNVjDuucI32Fhdb/0kgClJlbEj6iTEAs/aJ1KwAarn
         MJ9IT0S3mD0rFQ/sIEUYNGvUxYz3Xhz+Qp0O74VatzerFWE/ppyZMTnuoaCKbv9xnoVZ
         HvMcE5YehTf4YStuZzvK4M7pyfwBfxlRa/MW4RnfbQnRvo8NqAN/LJ8rw0pN4wMK+EEh
         2lwwv4AcdTxVlqZzSMEJqnPYxp+PUyQ93y6DwMdVbvxJ0m5PKIVuwaWarx2mtih8n5hD
         i+TA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796328736; x=1796933536; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agI+6gKmt6iF2b3HKG0Loc3eQ3s930MH5sTnfADahZs=;
        b=Mn01nrKHeP36MRUISqNdD7f/jMnAgNxBXtS7m1apJgFNC9HIAvplehdZKnlFunQPVu
         nuy4d1yHGLADDQFhwXGTZBtiR5hAAvdIx6ARPOSa7DnG1FsO5QtH/EdidKw0YVFkOen/
         G5jCHs1LrZeO/aCIvvJV2PlmNE8oJqTxsT32Nw0eKusqVJ0LNrkWH0tWTHyLEOT/PhkC
         YsRSSbujNX7MSj4MrSnOMl0fFvnrNKRzoyPuhbMXgKuQbPrD4KemhBTFfxB47N+Hh5B/
         B0F+Uk2dX26U1iXI3qoOfnxhQPhr2vFUP5WnIstkAEshBOgv+0s7YDNEbHwWzFGm6Wxv
         3aSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328736; x=1796933536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agI+6gKmt6iF2b3HKG0Loc3eQ3s930MH5sTnfADahZs=;
        b=nFhJmZ1Vwiq8ED+YpYAqiY/ez4JF6VRRg0/KrMZ0VP+kTbH9f4NS+Q6LSGhqHf4Jg7
         L72OPTOiaYosYWuIJVN7NuwK1W9hyxnA1BmcWpg/qPWZqLaQwBYTrfZ2WYl/hZ7RxmOd
         EjwEtg+A3YRUf3ru3BAXsTJrWeQDgiZM0elSRaB2x/tJKa4TzorO6E2Ac4OvPV9FXKJt
         C9XHfJbaGNqPC4dLRZ2Rnzj+/UPOv+JIvwNs4KEKEqbxVXPefcJcN72soOPOTNX4Mc19
         nUUZDGVI5DePPfCZGuvaBSAAkWiLXY6GrulNDrEVBP+517RkLmFQ1YLDK/S5ZbiWiZkB
         ElsQ==
X-Gm-Message-State: APuU4Z+jsv7SeSB0SnNnRHBdJwrAe5J5oeYPpDCyy+P2gftN9E8uCO64
	Byhp6TH7DargUlUr4UP4szuPB3zbK61I1jVJyaom1WvjKe1TGPitWHdqIcm489RKrw1EQAoq2+8
	KJYiun/7k4YcVhxbF/bDJ1gaIsNHHLnHWXTMWH5UFkDoMCfOmoZm9327Hxac=
X-Gm-Gg: AZFdTZfQJMNqgwP99qSSeMUJjmMMxA3Oom6GFodBVEGEm5rgmXfVsmeR2b5FyQSbyuN
	Mrj9Z0jV5teI6v6eoXEnjAwQJzdVYo1cNIoSgsJNSCReHvuNLoreN1dDFLuxnTIXmaYVQDRy/Wr
	dapWbismbB3SzHAJ9fdfca2hEk6yXQcFMNi5l3OwjtJxc6JFTeL1ocJ8KTtDEcvMw/08gteAHv2
	f4yJaqsCFnTRC9kV3fTBE20EbyNdb1e9DOT09B1F6rDW417ORevSTF2/1YdpYWilFLjyWDxG5ZG
	iXgkVft15IyzWrNimZQKnCjCYQXDfSrXa8tSlXbpgn4pTxJIwTCawtaONRjwxUeblr4LOYmHMcE
	FUK3nR0tUPUXg92DLgmhm9X0ipQxBbXZQAPDDVZzXDMZaaiAB7yVSNgK5DCEGyfT2nQyBtR+fu/
	UMqaabsrCkzQeqIrRlCr10ZhTMpLRA/m0xAuZtdVHLuWvW0UGEhPofdC29YV9Bf26swp/bgX2Te
	XujUMs46PoB
X-Received: by 2002:a17:907:72c3:b0:c52:4ab5:f6b6 with SMTP id
 a640c23a62f3a-c524ab6091cmr265562766b.44.1796328735644; Thu, 03 Dec 2026
 12:12:15 -0800 (PST)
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
 <20261201150801.2239894-7-jthoughton@google.com> <sashiko-outbox-245274@kernel.org>
In-Reply-To: <sashiko-outbox-245274@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 15:11:38 -0500
X-Gm-Features: Aa3M54qiYALM3bzWKMxC_Z_HKeeSX8kz7UGr2zACi23XuuUuLrdCzKNKqfvS594
Message-ID: <CADrL8HWFdHGz-Ug_fnOaLoLkGip5fK96WL_B1BBU9ajPH85O3Q@mail.gmail.com>
Subject: Re: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not pre-HVOed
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
> - [Medium] mm: hugetlb_vmemmap_optimize_folios() locks rwsem when no
>   folio is optimized
> --
>
> commit 871677a9222b058989a147e4c2acde5f983b9645
> Author: James Houghton <jthoughton@google.com>
>
> hugetlb: Optimize bootmem folios that were not pre-HVOed
>
> This commit calls hugetlb_vmemmap_optimize_folios() in
> prep_and_add_bootmem_folios() so bootmem folios that were not pre-HVOed b=
y
> section-based vmemmap optimization get optimized, and adds an early retur=
n
> when no folio in the list needs optimization.
>
> > diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> > index 8ec80f4501234..df145776aa6b8 100644
> > --- a/mm/hugetlb_vmemmap.c
> > +++ b/mm/hugetlb_vmemmap.c
> > @@ -610,6 +610,7 @@ static int hugetlb_vmemmap_pteify_folio(const struc=
t hstate *h, struct folio *fo
> >  void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_hea=
d *folio_list)
> >  {
> >       struct folio *folio;
> > +     unsigned long nr_to_optimize =3D 0;
> >       LIST_HEAD(vmemmap_pages);
> >       unsigned long flags =3D VMEMMAP_DEFER_TLB_FLUSH;
> >
> > @@ -618,7 +619,14 @@ void hugetlb_vmemmap_optimize_folios(struct hstate=
 *h, struct list_head *folio_l
> >
> >       down_write(&vmemmap_remap_rwsem);
> >       list_for_each_entry(folio, folio_list, lru) {
> > -             int ret =3D hugetlb_vmemmap_pteify_folio(h, folio, flags)=
;
> > +             int ret;
> > +
> > +             if (!vmemmap_should_optimize_folio(h, folio))
> > +                     continue;
> > +
> > +             nr_to_optimize++;
> > +
> > +             ret =3D hugetlb_vmemmap_pteify_folio(h, folio, flags);
> >
> >               /*
> >                * Splitting the PMD requires allocating a page, thus let=
's fail
> > @@ -630,6 +638,11 @@ void hugetlb_vmemmap_optimize_folios(struct hstate=
 *h, struct list_head *folio_l
> >                       break;
> >       }
> >
> > +     if (!nr_to_optimize) {
> > +             up_write(&vmemmap_remap_rwsem);
> > +             return;
> > +     }
>
> [Severity: Medium]
> Does hugetlb_vmemmap_optimize_folios() still take vmemmap_remap_rwsem for
> write when no folio needs to be optimized?
>
> The commit message notes that this early return avoids taking
> vmemmap_remap_rwsem for write when all bootmem folios are already
> pre-HVOed or when HVO is disabled.  Because down_write() happens before
> the loop, the per-node padata threads in hugetlb_bootmem_struct_page_init=
()
> still serialize on vmemmap_remap_rwsem while walking folio_list.  Checkin=
g
> vmemmap_optimize_enabled and hugetlb_vmemmap_optimizable(h) upfront (or
> taking vmemmap_remap_rwsem lazily on the first optimizable folio) would
> avoid the lock acquisition.

Yeah, this is a mistake in the changelog. I'll return early from
hugetlb_vmemmap_optimize_folios() if !vmemmap_optimize_enabled or
!hugetlb_vmemmap_optimizable(h); that will make the changelog
accurate.

> Also, hugetlb_vmemmap_pteify_folio() checks vmemmap_should_optimize_folio=
()
> again after the loop has already checked it.

Dealing with this involves a decent amount of churn, so I'll leave it.

Thanks
