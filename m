Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798613397;
	b=t0cLLCf7JYWv9y7zsypG+wU50zXuno2u0u+TaCHMtmfZRk3stJlcdhDmHH+pSEsYTsey
	 XfEkQgdo6xqXa6OjiyTh3Q/pVGsY7USzJCq1N610QQMOezTcgj7SXUSS1878gq/j7JIYZ
	 13tv7NZBteBf4hjtHgiKesh6mF/zJ0/Gppb+V/JqIwYz9yux/SgyguDs0b7jAFwgFww9S
	 67tUKHJBDvA/YnZTFyRaqCXJSqvTzj38jmqo5uCuCNK+jPAhaqe+Q+zirOqvT6jbAK7h+
	 zfOHO8YP0mH9uMaHrbWLciFShVlvtzssYD56s6K26SfCAl+nLMLgaOHaAYtLUY84+yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HhNv5ZlAIsZGHKFOz7vRA4B3iW6tiFsBMESc5Tt/t8Y=;
	b=JUptBfBhPcYl8/D7kWNstKBEsVGwk+fcsXrIcLxjjyC3Rmed6PpqLgP+ehKdl5yJSbrN
	 rODIrAKu8TUOT3ZPB1f7YQO36waYs4WPRZDwb0OVExuEvw7Md262d9Q8kORSTgMZ5ZOqT
	 ii5VObGsUGoDtTGane+ZvilclwqLNG616kfTTNyXecpQHrHYWWm+ZVyRLCaRLhasxYYKs
	 ynq/U3qAii8HTXg2TuHvFOMSEw/+CESVl/DMjSZH1h1cVpsEV0J4PTxO6OUMxrSVrJZ9G
	 zqKEiuEcUGP6JGPkbMVefCy0CVR2BYlf3tXuOQ0juGZXjiD+LiZleN9Vwd+7jP6YJpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dz.ax;
	spf=pass smtp.mailfrom=dz.ax;
	dkim=pass header.d=dz.ax header.i=@dz.ax header.a=rsa-sha256 header.s=google header.b=pGDr8A7x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B795606A68D
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 06:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B795606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dz.ax
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dz.ax
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dz.ax header.i=@dz.ax header.a=rsa-sha256 header.s=google header.b=pGDr8A7x
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso4409077a91.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 22:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798613395; cv=none;
        d=google.com; s=arc-20260327;
        b=iIjQH1Ogzex3Z6dGMZGR3PT6yyexeu7ulS2ZFiUyy6qaDIVjNcVlATjf4at/7l+S+V
         HpbU3GCDGtqZxAxyL+oR3D0B6rX+xbzJuTH6ObNYplVgPC4oULybExy/KzPNHbX9AIp/
         9ygscom4UusGQiRO3YSSb/mckco8/OaW4Bf167mza2KaGvjyReDkHuov5NOsH1g1i1eX
         LyjQZFeneBVh9SZwV9bsSS9dEZzfGnulA4leztT6j69caFESIJWEfhxr+5WbzakCb4HD
         t/VsLXtMMlwWd1ee/Oui0SThjnRDmxdm1lijEl7TjIpouk3Tt0wOt7/ZDhYzbjp1qBYX
         R8lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HhNv5ZlAIsZGHKFOz7vRA4B3iW6tiFsBMESc5Tt/t8Y=;
        fh=s4TwEGnvh+wSGxVMvlD1k3G65sdBGZ2UVE/81x0IH+g=;
        b=ow1Jb8jhXVDtmjvNehBF2AwjNN6B94u92hqFB8dLYx9ZjMu9ajkHVhLHP4Qwa/7hIP
         /9RkDsXB401ZoFIrSIZTU5BkpJVpo27Q6ZXaFxWNFwYz0T9cyXOjjvE0XA5cn81iRzsA
         pQqIbI1IeVB2grmLmCKIX5X5Wk8e7n1rS6Rng9TRvklpmyqmKeaF8KbcoRwc2SCOFlWG
         L/Q/WoRwNNIlBY/JLLxrbZEML2nqgWn6QLmt28uJdBSKDt/14oeC5ooY12NRY9pgbWw6
         GCWGs3rZYm2uMEXniQ+90nzElpANMhXIuiaCjf4SD6FL2wSp6pYMl6fbR5SfGMnfZowY
         Ukdg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dz.ax; s=google; t=1798613395; x=1799218195; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HhNv5ZlAIsZGHKFOz7vRA4B3iW6tiFsBMESc5Tt/t8Y=;
        b=pGDr8A7xSF/VovN+gru+wNn8k4HbYHdfPBrkKEMO/XFNh+EpCT2qlFEWz1A+aMDB8A
         fkwbnG0OiAShjxURpsylWidvhvZeKt/JMkDTQaA2d6lR5XtAHdsY8OME3ePb8tsAoLj5
         QVrYxpUZ0gj5CylragIV4ICQSFoNf3paQIl2rKd88k7lrjiWEh5409v6l2Bk5XBSeA97
         uVx1VHW34Nk7d3KbKKiCFvnS6wwi3Mw9J0VYh/2rwoVwpxPvYW53r9B/APYGqctiCjRY
         jGPWHYTzlA5ZMPbQSxuv7vQS8T7dp4eA5ubA8LjhmcXVzz6X/USOSsmi/uUO2LvnmiV1
         mO7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613395; x=1799218195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HhNv5ZlAIsZGHKFOz7vRA4B3iW6tiFsBMESc5Tt/t8Y=;
        b=OZMu1B5wqhmnY1cTnRCtDc7Om4AjA9/V+C6rFvSHyd7TmYnionWnXiLXIcpEap9nrl
         OrXApxbU33R+OEgy8HwYEG6PqzjwlapCEaG3I2qQLija5p7lLgVwWZxnE4gSp6CuvoOx
         3Kky7sQixbUMq+SxcAQMDcLIafQT/PakaPYFAtXf+EbZCVMLRUpJp6uusqp1xekRMrNu
         Ouk7ihNm8FSVqS94Bn+EakzTC3ne8xG20T8KN535DN6asoKFiXtOzfdgOkqmBPRJ92Zl
         NvLYhFpty8ontSTSbhTv51NnX9A5FwDCfx2XA5ZJTRNMglUmcDtko3i5OfAAoCom+8QP
         kOnQ==
X-Gm-Message-State: AB4q+uGRXEbIRbpz/0OOHXRi/oqOXvzksVjnD++hQQqGLbw/5JSfuctz
	zz8W1lSUBdpxb9q/rpB/vmJna/9dFL7N9ojIja8s8VbREeAzbOr4Tcw7N5vn7NQtTqnK/78G4nf
	ifH7vbNrT6GDEvqgYe2CuvtzGfdb8tgAl/02kAir3pWKhsKzLpU3ixQ/Ew50=
X-Gm-Gg: AZFdTZfVfTWs1ogHKnj53Q9YFeGymMmbwDU7DnVXMyGPGN9ntf4O6t2zcUWdGlMcAha
	7KRAeff/N3l0jRyOfmU/QIegYm0a7+JChW3Nkv9DRZCOr1y7dFJajefhh/ucADDHdPF7MWXLUqZ
	E48SY7SpJ6qNe/VQ4foQAZ5W210XkSfLzrQUUnAKn6HOgMSbHCQpbnFodycZMN3MLk3FtsZxz4z
	g4N58y9dCPmwQudAjdQ91N2+0kBdS+dO4MIMZQF7Eyk5YJLCxv4SI3G+vT8gJ2+ToFfxN8uXTc/
	pc/DUwE+tIoNdKIp+9M+g01WerGN1Fd7rTi9oxZQqUxXf1mDQUNeWSuJfuCEGP37cLZCDBxAvPv
	oMArKgUaS3qHcxFYgQxlLaCpxQgbwksARB4LtWBFO9p94iH6Sk9kTBg9z6Ek3OW61bsPSWbQ5O8
	BCH8Pnecvu7BzRw2FHj7UbCAFGZIKRFqwur8gHJPfkJxwC
X-Received: by 2002:a17:90b:4f44:b0:3b9:4b07:8b2c with SMTP id
 98e67ed59e1d1-3bbbb48d982mr19024036a91.17.1798613394570; Tue, 29 Dec 2026
 22:49:54 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
 <20261228-mremap-softdirty-v1-1-3c73d5dfbedc@dz.ax> <sashiko-outbox-292318@kernel.org>
In-Reply-To: <sashiko-outbox-292318@kernel.org>
From: David Zhuang <i@dz.ax>
Date: Tue, 29 Dec 2026 23:49:43 -0700
X-Gm-Features: Aa3M54od9jeZXjIZ-YBjkj1g5-K6Rg3IkUwc5itFkUcRVr7yHsugU96AH6W8JIw
Message-ID: <CAKK0itdmaHA-rzuHXwr1C2HGM2k38yt_cvTKexCnuuVm-wzdiQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/mremap: mark the VMA soft-dirty when moving whole
 page tables
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Good catch, thanks.

Calling vma_set_page_prot(new_vma) right after setting VMA_SOFTDIRTY_BIT
is safe here (mmap write lock and the VMA write lock are both held) and
keeps vm_page_prot in sync for writable shared mappings without
page_mkwrite/writeback such as MAP_SHARED shmem.

I'll fold this in, along with a skip reason string for pmd_psize() =3D=3D 0
in patch 2, and wait a few days for any other review feedback before
sending v2.

Thanks,
David


On Tue, Dec 29, 2026 at 10:41=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: missing vma_set_page_prot() in copy_vma_and_data()
> --
>
> commit da170c99d58978ca2028bef9d068eaeadb6510f0
> Author: David Zhuang <i@dz.ax>
>
> mm/mremap: mark the VMA soft-dirty when moving whole page tables
>
> This patch tracks when move_normal_pmd() or move_normal_pud() relinks a w=
hole
> page table during mremap() and sets VMA_SOFTDIRTY_BIT on the destination =
VMA
> in copy_vma_and_data() once the move succeeds.
>
> > diff --git a/mm/mremap.c b/mm/mremap.c
> > index a06cbf63c1bad..5ab2e48bfe4c1 100644
> > --- a/mm/mremap.c
> > +++ b/mm/mremap.c
>
> [ ... ]
>
> > @@ -1305,6 +1307,15 @@ static int copy_vma_and_data(struct vma_remap_st=
ruct *vrm,
> >               vrm->old_len =3D vrm->new_len;
> >               vrm->addr =3D vrm->new_addr;
> >       } else {
> > +             /*
> > +              * Moving a whole page table leaves its leaf entries unto=
uched.
> > +              * Mark the destination VMA soft-dirty only after success=
 so
> > +              * rollback leaves any merged neighbour clean.  The flag =
covers
> > +              * the entire VMA and survives subsequent merges.  See
> > +              * commit 6707915e030a ("mm: propagate VM_SOFTDIRTY on me=
rge").
> > +              */
> > +             if (pmc.moved_pgtable && pgtable_supports_soft_dirty())
> > +                     vma_set_flags(new_vma, VMA_SOFTDIRTY_BIT);
>
> [Severity: Medium]
> Should this also call vma_set_page_prot(new_vma) after setting
> VMA_SOFTDIRTY_BIT?
>
> On a shared writable mapping without writeback or page_mkwrite (such as
> MAP_SHARED shmem), clear_refs_write() clears VMA_SOFTDIRTY_BIT and calls
> vma_set_page_prot(), downgrading vm_page_prot to read-only because
> vma_wants_writenotify() returns true while VMA_SOFTDIRTY_BIT is clear.
>
> After a PMD- or PUD-aligned mremap(), new_vma inherits that read-only
> vm_page_prot.  Setting VMA_SOFTDIRTY_BIT without vma_set_page_prot() leav=
es
> vm_page_prot out of sync with new_vma->flags, unlike __mmap_complete() an=
d
> clear_refs_write().
>
> As a result, subsequent read faults install read-only PTEs and trigger
> unnecessary write-protect faults, and do_numa_page() downgrades writable =
PTEs
> to read-only because vma_wants_manual_pte_write_upgrade() now returns fal=
se.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mremap-s=
oftdirty-v1-0-3c73d5dfbedc@dz.ax?part=3D1
