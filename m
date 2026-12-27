Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370416;
	b=w3QHleWXQWqsDLhMeS/wbUFB9FPT/NCqeP/5OCjsNW2I60faBIw+fuHY+fhYNzeZo7YL
	 kT1IMkYhutBJOoJUZviq9AHJyU+jaTLl8IabXoDntozB1sES5afJwhon/4NYwWfLiLWlC
	 uZe+F4WEnqVI+CHfhkbVjlSPkHmdS4VsbZaw9vCYFl8ApJBI/sR8JHxA6czkGqhp7fI1Q
	 o/mG6tng4fsWaOPeIudiFw+0On5HEAG3BGytzMqPqkgoLyNLo03mlfc7Ki/fKlOdLTsC5
	 8ovHTeBAO/E+eGV3Yq4mF3+w9hxtWUjjztfExqkWwUHwYCXMucqUbCcWSMOzLcaxu4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
	b=rYefA9UjqQlPVOJQYzEaJWjFz/BjU+zlgMCyhlbdfc3eMyVz6tGautxEOn28FKa7EWSv
	 54yP4Nl1PXjSt3O+taBPygmIGAfxYq5NA1DWGBDfy++s5OOj5YhOPC6sQah9x2J2hgBW/
	 cno00GO6smvXwnem2qYYwJyC1MGKZyjEL1PxXsbDZlwoo9EkNuQ2ITA+rY4JcSYC7nMy3
	 jMsqr73+CGhsnePRMKvDCdOFfWnr3N0K7hzz+H1F96iS4ob4lyANdGa0DHC0n5F0LyFWi
	 sSP56VyRsC2sir+Mj8anrd99z61QRTob5bcXEiycGUo1E4xQrlhdp0Xc83gEAcdqyfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I+Lwfytp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79F3606A323
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 11:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79F3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I+Lwfytp
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c3d6b90f8eso20030921fa.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 03:20:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370414; cv=none;
        d=google.com; s=arc-20260327;
        b=i8HAeGu5J6m2+ZSI7e85wxaAhjdHVqs6XN1QtjGbTAhd7pgr/t3zo6UPsloz7qWobO
         fCtXuJdv3Ud4vG+mccDmV2g4BJOJEFz1ud5Uw3XJe1wDXBjV7ckZ+lYyVuu6iqzmdo9t
         KwojkeMdxETTHwvyQaqgsUHJYuaUxKEHdjIwuTLU8EGSueEsHBoX9gdQqvQotb4LPCF8
         WihB5k+L9V7P7ANUgWuUpi9OcMofBYYGP6CWngep8gNUFO3DYFMAO2h7YL//X5Aw2LTW
         Ft++xI+SE32/zZYGqfAJY+02xiXhUz7NRkEPeVIxae+X/ZprEP5tXRUSYY1+Whgetrc7
         UXPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
        fh=BlPML3uaBKdsqQxAmXnrqLTSAIzQXe5WryXnoYQRL40=;
        b=myjGeKMy6raMU2praVuzP1OP7l0iVXxFv3t6KLFafiTMclNzlxQzmSQnhdukxSV0le
         MnomPTVCjPqtMZbmRvGknr/FPVEyFv/30S33Rccpw2J46l0T6XolAfSEVAKaBqcI9QqI
         IV+N7Zvd9Ru0mkSIrxi7PYWR0zGDktafhN1LVPGLV/VxYkj8A6Wki1uAwzTwBidHo08/
         2cPZPr++DCnKKVGEhpM97jq+A389eR9md+vYLEHU6vQ0xmaOLByroedFrbK6KvOehYeU
         VNBoAEbHCt4sAOKUXdW/TiyVI+A2yokUrIQSDvzctD8g/BBeOz9MsSr3yeL5Byx+sr0T
         qtOQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370414; x=1798975214; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
        b=I+Lwfytp65Nx2d9HPenhn/V7+b6BGuSdsubxLge2Zy3QSC0F9qvpaMKLhzs9Tdj1Y9
         IEIYvTYlsHlo3mclsPdNzyfTulkdDQ8yfZgPKDWM4WhmZeY1nG/gfyYly4sBepp3bW/s
         iRbVaEW8FBa0paxo/KwsBO9qJ6etowraGgmgp0NwHBRFo0uUn4LUaO6KCAUe9VNHkse8
         J4qdQ726JQVrrNiLKr/rGz7Ormpb8iWQuoi50gXdaCM3Ej2X/oaGekpH1zHJ3B2bUv0h
         db7jca35Wp0MUrd8dVvVjGM1apq7RoMcKc1fpjC56E9lP8fhiMqPGkTrKlKhgYO8p1Ay
         F2rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370414; x=1798975214;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
        b=b0hHJAh/2GRicw23fXuDHEhrXQwM4xmrSQsxbfVNoYDvCZsHNLXlyfqZ/FK7FuWFJ6
         PBXdhWpvs+6BHMwfnJMgraTTqRhxOHImC+LMicKCRt8Cd5LK6UsqRni/ALVt1mXEFiZK
         8/+tXYxUBNKt9zEgDvcsuZ55nZ34rA4t/k4gMXKrmpAk3rB2uqojJnhDJDtjY/OMJ3HG
         xvLND/ukrRJBz/cO2ZfzeccZs5JPpXNu6lIetsHKe5y1/ZwGmGWnFAEfepmR+oww+OTv
         oyuQj1FKoZf1ph8DOiOpXh8b2FHMsseWudwJrHfqvzvapmvNw8hi3co5aZiTcXzVoCHG
         JOEQ==
X-Gm-Message-State: AB4q+uHFrAQv/yAthUFpv1UmoCzKAZvCBgZy6l79l4ixVE/FVUPY1C3D
	H35B/UFrb9sc6qX3cIgU68fOfsQ/6HjtAWw3aH7Q+shLPMwoXn1dmHO6oSLEmcM6QkohIr/WEYi
	dWPwPCZbGIbff9C2l524YiF+FUFGQJ1cOyw==
X-Gm-Gg: AZFdTZeQ+wOvnzWLrR7Xk2K3YAAmwHooFLtl5ehZQCtuYrpZlCQ2Fh5vMDeZi//DwL0
	kEIfDX1DbPW3kBsPvt3K0iRsUNKH72vm+dGZxBntlSv2vJjCSdyqae7NMD6TSsZlk++UrcMeZ3/
	5Ly9vJtz3fjhVdr30dk4nF0kEC/7C5Gi7OYNjSXdWG3qGGAigHmS9aH7yiT8OxsKL9oalgu5R5X
	6f0lvcbgkFLI5wtjqf+EEG4PwjaPBHVgUJnKS/Kvj/yPz/mwRhCDEIEbkz60RKnwMAbnJnrazcl
	MQ/g+0zas+YgaW5Mo0Cjwm6HRJi2DZKu3eJHt0IoVgrP2FC1z2Rh7WvZr2yArVwsNvgpBN3joE+
	GArmXzVYb7kNyQ1TENrRfRUlnIvfbpp76qv08WviwtBFmWmsA1bF/nV3PKeVDgAvHXJjjiOa2eL
	lCNwM=
X-Received: by 2002:a05:6512:10ca:b0:5c5:8575:6e45 with SMTP id
 2adb3069b0e04-5c5a3cfed20mr3618378e87.33.1798370413831; Sun, 27 Dec 2026
 03:20:13 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-5-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283876@kernel.org>
In-Reply-To: <sashiko-outbox-283876@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:20:01 -0800
X-Gm-Features: Aa3M54pE67CKlbsOLuxFp4ZU1r-lb2rliokqJHU7szUrdH7SVgxn_Z_foH7eNSg
Message-ID: <CACpmpoeq=sSPxGYeig11cxRkYwXKh2ZAdmdw8F4LLgBcvQk4wQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: memcg: obj_cgroup_charge_zswap_many() splits batch into
>   two page charges
> --
>
> commit 3fc2617b940ffc283bc5ad70bf59401fb6ec9be0
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched objcg charging/referencing and pool referencing
>
> This commit batches pool referencing, objcg referencing, zswap atomic
> counters, and objcg zswap charging in zswap_store_pages() by introducing
> obj_cgroup_charge_zswap_many().
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index f077e59a339fb..13bbbaf5b75f9 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
>
> [ ... ]
>
> > @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup =
*objcg, size_t size)
> >
> >       VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
> >
> > -     /* PF_MEMALLOC context, charging must succeed */
> > -     if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> > +     /*
> > +      * PF_MEMALLOC context, charging must succeed. Charge whole pages
> > +      * directly and pass only the sub-page remainder to obj_cgroup_ch=
arge()
> > +      * to preserve the per-CPU obj_stock byte cache (which is u16-bou=
nded
> > +      * on 64KiB base-page kernels).
> > +      */
> > +     nr_whole_pages =3D size >> PAGE_SHIFT;
> > +     rem =3D size & (PAGE_SIZE - 1);
> > +     if (nr_whole_pages &&
> > +         obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> > +             VM_WARN_ON_ONCE(1);
> > +     if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
> >               VM_WARN_ON_ONCE(1);
>
> [Severity: Medium]
> Does splitting the batch into separate obj_cgroup_charge_pages() and
> obj_cgroup_charge() calls defeat the charging batching here?
>
> When nr_whole_pages >=3D 1 and rem > 0, obj_cgroup_charge() misses
> consume_obj_stock() with probability rem / PAGE_SIZE and issues a second
> obj_cgroup_charge_pages() call.  Under PF_MEMALLOC reclaim,
> try_charge_memcg() skips restocking memcg_stock.
>
> For 4-page batches in the 2:1 to 4:1 compression range
> (nr_whole_pages =3D=3D 1), that averages 1 + rem / PAGE_SIZE hierarchical
> page_counter_charge() calls per batch, matching the unbatched baseline
> and leaving atomic contention on memcg->memory.usage unchanged.
>
> In addition, on 4KiB base-page kernels, incompressible order-0 pages
> (size =3D=3D PAGE_SIZE, rem =3D=3D 0) now bypass consume_obj_stock() comp=
letely
> instead of consuming cached bytes on-CPU when obj_stock holds at least
> PAGE_SIZE bytes.
>
> Checking consume_obj_stock(objcg, rem) first and, on a miss, charging
> nr_whole_pages + 1 pages in one obj_cgroup_charge_pages() call followed b=
y
> refill_obj_stock(objcg, PAGE_SIZE - rem, false) would cap each batch to a=
t
> most one page charge while keeping obj_stock within u16 on 64KiB kernels.
>

Good catch - thank you for the detailed analysis!

You're right on both counts: splitting the batch into separate
obj_cgroup_charge_pages() and obj_cgroup_charge() calls could still
trigger two hierarchical page_counter_charge() calls when rem misses
obj_stock, and it caused order-0 incompressible pages (size =3D=3D PAGE_SIZ=
E)
to bypass consume_obj_stock() on 4KiB kernels.

In the next version, I'll drop the split in obj_cgroup_charge_zswap_many()
and call obj_cgroup_charge(objcg, GFP_KERNEL, size) directly, while
guarding the consume_obj_stock() fast path inside obj_cgroup_charge()
against the stock->nr_bytes[] bound (OBJ_STOCK_MAX_BYTES: U16_MAX for
PAGE_SHIFT <=3D 16, UINT_MAX otherwise), which is more along the lines
of what Yosry suggested (I think):

  - On 4KiB kernels, batches up to U16_MAX (including order-0
    incompressible pages and typical multi-page batches) hit
    consume_obj_stock() first, and on a miss __obj_cgroup_charge()
    issues a single PAGE_ALIGN(size) page charge and refills the
    sub-page remainder into obj_stock.
  - When size > OBJ_STOCK_MAX_BYTES (e.g. multi-page batches on 64KiB
    kernels), obj_cgroup_charge() skips the guaranteed-miss stock
    lookup, issues a single obj_cgroup_charge_pages() call via
    __obj_cgroup_charge(), and refills remainder <=3D PAGE_SIZE - 1
    (within u16) into obj_stock.

This caps every batch to at most one obj_cgroup_charge_pages() call
while keeping obj_cgroup_charge() simple for generic callers (avoiding a
rem-consumption rollback path on -ENOMEM) and keeping the handling
centralized in obj_cgroup_charge() as also suggested.


> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D4
