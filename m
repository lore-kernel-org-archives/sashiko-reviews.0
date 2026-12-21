Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835268;
	b=gxbaYIyFZWQM7e5a/0OqoeSbuF04z73ZF88qh0/oVdIqurwI3sIFOf+lqB+eR1blzaRt
	 MAe9qHYSmng0xivSTY2B/vX5lynB2JhfyLDiXMpq4iwP+t9d0GNJbDrARa/79bNpGutFl
	 BjTciTXrZ3ODgsMm+rzWUccBOeZDJ2Z6XVb2YyKDHTrqLFp2sdNFatyDzXzQdUQJmXNb6
	 b5PNiS1X+mS+L6D0RLbTNVUvtkUvKokfg60TiINawjERmPVh09z9I1YnmksxFeFp9gt6m
	 +rAyZX1856TnV2Xu3IiuKW7IcodQZLiMv6ttAuwOvA9JYNqzJGNz2fpwkAwDZTXXP3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
	b=RoUT8x7vRV/yFpxuHMAlusdq1wWNNmZOXc78JChgD6I10K0/FAuAehC2bS6EzfoBqeJE
	 m/d+B7IDXOjPYHJhBYrpXOTzXww0IQjlqURBcIB/5eSSS9nFJHh6rQ70Ndj0PLThf6lwt
	 wvujfhatXDLdPdXgNja9d2pSljVp9ADjigk4c5P9uAR+D+wMnT7SfQggQBOf/5s3GaL0x
	 to2hzPiDVbMYNPPc/n2fJB0MyEDKDz6eJSfpycvTpr9D6IaFNlQzHj9ZncN0RaV9XVt/c
	 MG7AuQQv8Z9Q/FBxfKSH3zyMzMGcSwTkw7bbWh4Oj3qLEUGXBLyVNlff2lrvUIB3qzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9jCm1oi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F2F606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F2F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9jCm1oi
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so2758825e87.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 22:41:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797835266; cv=none;
        d=google.com; s=arc-20260327;
        b=IRH4LmQa03xGhPgyjVlusWsdB9pOVQYQCQXrkeV44T/1+jwhcnz6wLm0pfyHZhfLiV
         L0WHQ/JrbDc499demBGaGcwD0XRy7Xcg/2tRXNOAMdTGEyEyoQEo04GHLtt6rxD2tsio
         O6rVzvOfU9bcAnZ5cL8Jop6YLzCUe/sqHB0uG92NhpznzV/aR5BOw8M0oNqFKWt4oFzl
         s6zIgG0rBZlCAeLkb+mBOfRAhQ7BZAlpvHAQL3139Jyvxgw7RPdobHVSrPxNQ8n/Fxfa
         L3ayG4Bv2rcs2MuYT13b3PkycMBmuEZ8OnX0N1Bo6WuMD76hDMkyjEfjKOxbgmQyncDj
         ynKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
        fh=/pNdPGSL7ubAyatZ82+wlnjupiDTvrpwsizegktnd3M=;
        b=gCfvrdEVNA5AOUeI4x3/APni/kJqsNGgz59UXRO9SyrUnfslc7lo2FrF6jCcLGFnxq
         vi51/0niv/Rp/CnFObTAJGnELDbpE9DhQ2MmF3iNLlDvI/liUUAQKtmRzS1fncDCj7H/
         /xr5vma1a/cgLwXC18J8UoTzwpEuF+32GJPUOrGFwd72awF2/6Xj2nl80wNFV8OP5QGj
         PDGqO7f2srwo8SajDgRDGRTfnuu0QNGoIqKmBNhJurxYRsRNuCReRSdPyGLLvmsmiyEU
         Yh9A2GVsrNkcFHI7u/9poOdJKt+iXx7BUXBMDeTrsw7skK6Vyx5pRbO6jGH/s4PNjGop
         iPXQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835266; x=1798440066; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
        b=r9jCm1oi6Ih6zqNELRQNBMP9bxoDjfQu3vWDaTqWzXXrpgLA+A53Qk3rHYmkYTiPat
         KZdtQxvTqwrhjfE51UuUqhgDHPiEK+UBfXq2AH8BWaXz+Fqdmu3ByuCXASupUIXZ+9qG
         gd0uKo8uGKdO7BJiwZdzdUUF6EO1P+cVFxdSe/0Lr+kpnUYGer7Z0xLFh2L533etpQ2f
         3879tTbJuqvip9ieQxfvJp6hUw/MTwJm2JejGTk2odHrIV0e131mWHLC6q6Apeq3ghtd
         8C5mT5A1yepGg6N4BF4jUmZXO6+JLTERz6Fi/qLZ0/eXjyaTh9N2FydNThgBpi0LnIdS
         BOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835266; x=1798440066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
        b=Bw5qeRKvJNEYi4LgvVe/N0qVcpQXrL6Yp/6/MMsdVUlhC2mFYrO0Opa1s1r5BdUVbT
         1gGOHPo9dw7qYtW40HfeJ4vw7dSIvuFNADpd2x27F+T3mUDJbwGIxuuwd6Hke3jqwvjC
         J/1hTZI1vF3JRdQ/i1/CPf9ZYElrIghSrHhU9TRSAbj2h+Lgy6B0nlleP5YitMYI5Q68
         T6JywPBK4vkNHPRESOmijCVYLha3BeGEUAkFHnJrWSap6dwjxNWj9fGbO5Ud8j0BxHQN
         htHx2asLNqVZamd/6YJOLJxEc8W63tCKW8/y7BuEqm8DUwI2fLJghwAUEksMZSvIT8M/
         mulQ==
X-Gm-Message-State: AB4q+uESMa5fYA3iFpLeXVfWKfUTep75ZRaT0vO2HlJJkYNBEmss4sWq
	9/SKvmod+pxuuO+aPyQc/BJfpV2W3xZDe2Fs0xeCumzD72iNNk+4Di6Lu3I7l6PTcpYA4C1P68n
	gITLIuMSeSAZvEVj4//jFlfsogdreoYaBPQ==
X-Gm-Gg: AZFdTZddjB6zDOhm4SkV0fMEa9HBeM7M+tS9CWQqcqRHN0/e8fQFaS+ziYYCMutd2jQ
	UE10YGUsvfQbK1OkWeI3u+prdCt3RwtqezECQvqq5XAcYwJEBsVpKDEHZY0wSHRs2ybeOgTWWtv
	QYpdxeQQE6iIKY78O0I/Zjq23vyXGg8+jAN1+7EDynUPQnLUSi6oLERnU8VOyEkKdjI0E22EZxy
	P8pJ2+eR4HxGneT9njbVHQLTg9EJjzr3H5GNm7xKLmRaZX8QBR4gekBS+TbFBUMx6msQvZ8VHYF
	lK+2TlXA2a8cr61vdqYHJHD+Boiyvpm/s9/GshrGENA7M4jyBHLAKKJ9jo4E6gGS54GDu0u7kzS
	ZE5qClHjiLzIwgBZymjG+ErZi3SCOHNW8St7kUEDePXhVQiWzAGsstyqCcA==
X-Received: by 2002:a05:6512:31d0:b0:5c5:1094:9149 with SMTP id
 2adb3069b0e04-5c5808bafc2mr1120864e87.9.1797835265511; Sun, 20 Dec 2026
 22:41:05 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-5-kanchanapsridhar2026@gmail.com> <sashiko-outbox-272549@kernel.org>
In-Reply-To: <sashiko-outbox-272549@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 20 Dec 2026 22:40:51 -0800
X-Gm-Features: Aa3M54pVyEtJkImVa2yk7QnRnS-YGTvPdIo0IPRpnEarcziuLR_tO8rM11JiJ0o
Message-ID: <CACpmpodEwcUKcnHTxhgCd1KTec9MY1-GisuogQUGNtPKL3Q__A@mail.gmail.com>
Subject: Re: [PATCH v7 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:43=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mm: zswap: partial-batch xa_store() failure skips refcounting
>   and accounting
> - [Medium] mm: zswap: batched obj_cgroup_charge() defeats obj_stock on
>   64KiB pages
> - [Low] mm: zswap: split objcg and pool ref batching into separate
>   patches
> --
>
> commit 98d5a2edab47c9a9c3aa9b95f5814a7284a24132
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched objcg charging/referencing and pool referencing
>
> This commit adds obj_cgroup_charge_zswap_many() and moves zswap pool
> referencing, objcg referencing/charging, and zswap page counter updates
> in zswap_store_pages() out of the per-page loop to run once per batch.
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index f077e59a339fb..cfc888ba912fb 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -6348,14 +6348,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *ob=
jcg)
> >  }
> >
> >  /**
> > - * obj_cgroup_charge_zswap - charge compression backend memory
> > + * obj_cgroup_charge_zswap_many - bulk charge compression backend memo=
ry
> > + *                                from compressing a batch of pages.
> >   * @objcg: the object cgroup
> > - * @size: size of compressed object
> > + * @size: total compressed length of a batch of compressed objects
> > + * @nr_pages: # of pages that were compressed to store in zswap
> > + * @nr_incomp_pages: # of incompressible pages to store in zswap
> >   *
> >   * This forces the charge after obj_cgroup_may_zswap() allowed
> >   * compression and storage in zswap for this cgroup to go ahead.
> >   */
> > -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> > +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t siz=
e,
> > +                               u8 nr_pages, u8 nr_incomp_pages)
> >  {
> >       struct mem_cgroup *memcg;
>
> [Severity: Medium]
> Does passing the full batched byte size to obj_cgroup_charge() defeat the
> per-CPU obj_stock fast path on 64KiB base-page kernels?
>
> When PAGE_SHIFT =3D=3D 16, struct obj_stock_pcp's nr_bytes[] is uint16_t =
(max
> 65535), so any 4-page batch averaging at least 16KiB per compressed page
> has size >=3D 65536 and always misses in __consume_obj_stock().
>
> Each miss then calls obj_cgroup_charge_pages() followed by
> refill_obj_stock(), where stock_nr_bytes > U16_MAX overrides
> allow_uncharge =3D=3D false and immediately triggers
> obj_cgroup_uncharge_pages(objcg, 1), causing charge/uncharge thrashing on
> consecutive batches.
>
> Charging whole pages via obj_cgroup_charge_pages() and passing only
> size & (PAGE_SIZE - 1) to obj_cgroup_charge() would preserve the obj_stoc=
k
> fast path across all page sizes.

Thanks Sashiko, for the suggestion, which I have incorporated in v8.

>
> [ ... ]
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 8343d0505b47c..66c6a1ae42bda 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -1668,6 +1657,25 @@ static bool zswap_store_pages(struct zswap_store=
_context *zc,
> >               zswap_lru_add(entry);
> >       }
> >
> > +     /*
> > +      * Each batch entry is successfully compressed and stored in the =
tree,
> > +      * and further failures will be cleaned up in zswap_store().
> > +      * Next, we do bulk accounting for the batch: grab refs to the po=
ol and
> > +      * objcg, charge zswap memory, increment zswap_stored_pages and
> > +      * zswap_stored_incompressible_pages. The opposite actions will b=
e
> > +      * performed by zswap_entry_free() when the entry is removed from=
 the
> > +      * tree.
> > +      */
> > +     zswap_pool_get_many(pool, zc->nr_pages);
> > +     if (objcg) {
> > +             obj_cgroup_get_many(objcg, zc->nr_pages);
> > +             obj_cgroup_charge_zswap_many(objcg, total_batch_comp_leng=
th,
> > +                                          zc->nr_pages, nr_incomp);
> > +     }
> > +     atomic_long_add(zc->nr_pages, &zswap_stored_pages);
> > +     if (unlikely(nr_incomp))
> > +             atomic_long_add(nr_incomp, &zswap_stored_incompressible_p=
ages);
> > +
> >       return true;
> >
> >  store_pages_failed:
>
> [Severity: High]
> Can a mid-batch xa_store() failure underflow pool and objcg refcounts and
> zswap accounting?
>
> When xa_store() returns -ENOMEM at batch index i > 0, zswap_store_pages()
> sets store_fail_idx =3D i and jumps to store_pages_failed, skipping this
> post-loop block while leaving entries [0, i) published in the xarray and
> LRU without pool refs, objcg refs, memcg charges, or counter increments.
>
> zswap_store() then drops its own pool and objcg references and calls
> zswap_invalidate() -> zswap_entry_free() on those i entries.  That can
> drop pool->ref or objcg->refcnt to zero early (leading to premature
> teardown and use-after-free) and permanently underflows the refcounts,
> memcg zswap stats, and zswap_stored_pages counters.
>
> Later commit "mm: zswap: Batched entry initialization and xarray stores" =
in
> this series unwinds those entries locally, but this commit breaks
> bisectability on its own.  Unwinding entries [0, store_fail_idx) in
> store_pages_failed or accounting for them before returning false would ke=
ep
> this patch self-contained.

Good catch. Resolved.

>
> [Severity: Low]
> As reported by Yosry Ahmed on v5 [1], should objcg charging/referencing
> (obj_cgroup_get_many() and obj_cgroup_charge_zswap_many()) and pool
> reference batching (zswap_pool_get_many()) be split into separate patches
> with separate incremental benchmark numbers?  Bundling them together with
> the atomic counter batching prevents independent review and separate
> performance attribution for each change.

My understanding is that all of these were to be in a single patch:
batching objcg
charging/referencing, and pool references.

>
> [1] https://lore.kernel.org/r/axcHGVsHU-iawF6f@google.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.42=
6-1-kanchanapsridhar2026@gmail.com?part=3D4
