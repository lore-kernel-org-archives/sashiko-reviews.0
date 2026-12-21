Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835280;
	b=sz1pBfZi8jh27BUbcOAWKaU7KvkCGXMr75H2loC/Kj04AcPc+F2xR9gaOvTO+AJdhGsI
	 yfD/3oUEmemfl9VqRW8QvmF2iZ5I8ltwlDO4N3H3I8M5zvZ72Fc327NRNMD3HlVttoS7P
	 M178NuALdule1GlLwW4qNeS79YWu7JSlSWZptFltZby6ke/kWhOIL9EJqQDSBeVjgnwQ1
	 Q5YHVxwKbrxQaOBhqWkL7Opml9IHEySJfWX6zJzPEOvJ3EdeVuYvICDvMRNij4v8tNiNy
	 BqAIFbQSoBl/H6DCJooiu2Hnv9Vh5f573zwg2NeUDc0WkE/sUG8n+fnJU6iGSTg4QNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
	b=tiIVMv9JkOauQ8MsMcuIAzoeudhGa/1cUTr3EiZWxnwrvmkkOrR5op2Y0nzuM3jlGESi
	 z6EfPxHNjPG+LzQGnyyJvhMGrrGMQm7wG2L+Nso0wySleIs9Vat6w/h10mELQb+Mlwaj/
	 HUyTWV6t9QbS0iQ05ndbPPobc25lb6lv9mQLaLiM32RhrCWFtBMxQYleLUL1SRbHlD3N4
	 ZDxHmI4Rm91958v2aNmrz1u9SLf6Nj35Gm2mrAcCheIIfHTpDziwtJ1pxvajBQ+4xSHXR
	 O9FT+FrcMMV187f0Q7jQ7YlIxQhWtAZiudM8gRehqf9m+XrzX/LZmWVTobrrH0b/erw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzNGBUR0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546CE606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzNGBUR0
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so2880796e87.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 22:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797835278; cv=none;
        d=google.com; s=arc-20260327;
        b=GYlgP0ki3P1DzqvUubzhbU00R4qfPAaTXzXEzhmXHzd8fAVNchAUtlAAlNRcCaWPM+
         5iWTYHjuo+0PxDNFjOOEc0CI7zQJG5iWBSdDew+d1ROS8HRvfO6xAxGqq0PBeE9b5x3w
         MlyZBFDvsu9JozmSsCWJhp0jxyHMQL8/kgPRce+Y+tCD4MQLzQOiPMi3fgwQAgCZXbl3
         tQSFsatnuQYzmfjnqseZaYeX7tuyfNNC6wcZJnHng04sMZ2M/6PHd3MMu2ddzgXwepqu
         tCt8RlXUH+q94HGa4oDHVG2lG7E/eIBxoh9RnZFeBrEpB5BTKp8nzJLvrOzwOXgqcJ40
         IGbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
        fh=/pNdPGSL7ubAyatZ82+wlnjupiDTvrpwsizegktnd3M=;
        b=aD41t7WuqhIJOt6dBQbK6MrnxnnuQk1fE8e38eVhQhyFGKspt0rsjLYGYD6bDCdShb
         2sOuz0B9R/Dtge48G/Y6NTVLBMj7ztGshiv2Q7Apx+oELbYNZ0IxkdVWU+tW4rQwOvSd
         xwbF3KYs4iF61m6uTfmeQDRQ+nqPzkS+T5Tv5c3/WFiWVMl05UnM8q3B+/kFYI1obF49
         VQJq15FHz/Xb+Bn6qynya6HUdbUMdo3R6hzCpMUpRxoKhNVm3GmNL/VdTinHLUUkFt0n
         SVUta8hEA9bO/RlldjvqRTqYOaHuGyVsFxiEGw4JNtJ1fYpqUx+YH2gh2LiGK0qYeyYI
         KZcA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835278; x=1798440078; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
        b=GzNGBUR0i1r6UU3I/Dt3FEKiw1wM6shK8oAZRKRdI1X0lxitv7tiT4zDaSW3OyyWAp
         d2bpVFNrrk5pwznjvU/kv6+0q/j4l8mzLP00tBPC235ZS4PeSs3DCpeydytNt/dJCz+C
         5K8O/9cUFLENW0FnmtxG627U2g4oXB7YaztWgxanbgtZAzGZaP/qO0Y4YllQDNOLQ2mu
         QoVuZoJS1M62x4b+pIXHIWVuokeg7j+f5mauSYBtSqvDtQb7+Sn0DGA0WtjBJponJFUa
         +kcVhXEZwY39XVKA/uQ7mI3ohNcP0WQ21kWVjqGgmjRMO3S56wGGuu1DIKUVicPmJYLw
         PWvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835278; x=1798440078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
        b=HlpDbTe29taqwrn0kkFlBuGzDsTwfFuKm/rzBEqUtXb6pQ6HgzAZNwiS8yV6sbxq6s
         VT2VzmuKR3MhoXYe3jfyPrXTCrVZhTCWBhGqNLYP7/YRB77Uf+a7ffWxbFcHezCtdadi
         kZDlH3VCdebk+GgGm5zs6m1JfcnYHWTHj42S6CuSNsH0YYYYZKtNYK4fXgDIHVbr+iza
         BBhilZtbPpT4jWOQNPvJkWoTPxh6r5sgzIDldkKWpiyhWqvPk4axXctTzbZo27oXgKTH
         L/jOAnt/8HO2P+o01tisjS3cXTNaGCnj1F0Rw6vqZnz+dIc7qN4AAKsVOKTv98Rl62Ye
         Z3IQ==
X-Gm-Message-State: AB4q+uH3jSwb64piiW7rBIerrb+KgWevLPU4AU3RKtQhO0Zyl6J3IKE6
	IAWs/0fAO1YH78CkZKMGf/BG8MdeWhSNOtbUuBy26GGNhlF0kLYPF17WvKPlcj2LcoAXrKYLODL
	WgJ2HPS+JZNGEvyNv5QGjc7dnDzh0B3zmFw==
X-Gm-Gg: AZFdTZec+8+7CQRnNiQFM55Lmw7545ShFkpAupuPQDfVHJGyDpY7YY6l7dUXmWCNuxZ
	R8WZx0Y6zb7XEmCfM/6/11Y5rfEsFDbUllT/hsJKu3mwyRTlT4vyTn8Q79eZUe985xb7Srti/Pc
	6c8+Lw0j2ycUNm00qZe/WfGLJDfMYWEEd88BJP/u5jRbpiY8xKVehFtSgPvNTEAqb2sPHSJ8AVv
	Fuo0vOgSYXdYJqao4oPXxHfDOWbCDAmPth9Fo7POsmQJxmADbBzOTPCoWZ405i3IBsFTY6YsiDc
	ohQ9HbOv9UPvo6XT4+mqtLFTTKjFrL1UgVEKn1Lv6t4k1w5iyasXiv1hlWJol7ZTe4KGKzRnCsb
	CZ8Ge+blRMmF82xadmLn+g6dL7Z5VvMUyW25tx96OZACBNUbwxpQJI8yXDQ==
X-Received: by 2002:a05:6512:3c8c:b0:5c0:c5e:3d7 with SMTP id
 2adb3069b0e04-5c580a62711mr1504943e87.52.1797835278347; Sun, 20 Dec 2026
 22:41:18 -0800 (PST)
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
 <20261215084216.426-11-kanchanapsridhar2026@gmail.com> <sashiko-outbox-272555@kernel.org>
In-Reply-To: <sashiko-outbox-272555@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 20 Dec 2026 22:41:05 -0800
X-Gm-Features: Aa3M54pSc-E4D52CjlCs5WUQFZqOrYRgVehHAcz8lf1rlsOOkFx8ws7zTER6nSg
Message-ID: <CACpmpoe63+pA4cO+55SJ4YP3qtNanuK6Y4XKssieZRAchJbAoQ@mail.gmail.com>
Subject: Re: [PATCH v7 10/10] mm: zswap: Batched zswap_compress() for storing
 large folios in batches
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
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] mm: zswap: unconditional 4x per-CPU buffer alloc in
>   zswap_cpu_comp_prepare()
> - [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
>   zswap_store_pages()
> - [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
>   zswap_compress()
> - [Low] mm: zswap: commit message contradicts struct zswap_comp_ctx and
>   prior commits
> --
>
> commit 00e8ad75811c7554f6a00feab8113f3824291c73
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched zswap_compress() for storing large folios in batches
>
> This commit replaces per-page compression in zswap_store_pages() with a
> two-phase batched zswap_compress() that compresses pages into per-CPU
> scatterlists and destination buffers before storing them into zsmalloc vi=
a
> zswap_update_entries().
>
> > As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> > per-CPU compression buffers are available for sequential and batching
> > compression algorithms.
>
> [ ... ]
>
> > When the first phase finishes, the compressed buffers and compressed
> > lengths for the batch are available in the acomp_ctx->comp.sg_table->sg=
l
> > scatterlists.
> >
> > In the second phase of zswap_compress(), a new zswap_update_entries()
> > iterates through the (up to) ZSWAP_MAX_BATCH_SIZE SG lists in
> > acomp_ctx->comp.sg_table->sgl, allocates zsmalloc memory and copies all
> > compressed buffers to the compressed pool.
>
> [Severity: Low]
> Do these commit message descriptions match the code and earlier patches i=
n
> the series?
>
> struct zswap_comp_ctx has no sg_table field; it embeds
> sgl[ZSWAP_MAX_BATCH_SIZE] and buffers[ZSWAP_MAX_BATCH_SIZE] directly, and
> zswap_update_entries() indexes comp_ctx->sgl and comp_ctx->buffers.
>
> Also, no earlier patch in this series allocated multiple per-CPU buffers;
> this commit replaces u8 *buffer with u8 *buffers[ZSWAP_MAX_BATCH_SIZE], a=
nd
> commit "crypto: acomp - Add API to get a compression algorithm's batch-si=
ze"
> states that zswap uses the minimum of zswap limits and the compressor's m=
ax
> batch_size to allocate batching resources.

Thanks for the catch! I have updated the commit log to be accurate.

>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index b456ff12cecf4..c0073a3569c0f 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -898,10 +918,37 @@ static int zswap_cpu_comp_prepare(unsigned int cp=
u, struct hlist_node *node)
> >               goto fail;
> >       }
> >
> > +     /*
> > +      * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH=
_SIZE,
> > +      * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> > +      */
> > +     acomp_ctx->comp.compr_batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> > +                                            crypto_acomp_batch_size(ac=
omp_ctx->acomp));
> > +
> >       ret =3D zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->ac=
omp);
> >       if (ret)
> >               goto req_fail;
> >
> > +     /*
> > +      * Allocate ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
> > +      */
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
> > +             acomp_ctx->comp.buffers[i] =3D kmalloc_node(PAGE_SIZE, GF=
P_KERNEL, nid);
> > +             if (!acomp_ctx->comp.buffers[i]) {
> > +                     ret =3D -ENOMEM;
> > +                     goto fail;
> > +             }
> > +     }
>
> [Severity: Medium]
> Should zswap_cpu_comp_prepare() allocate destination buffers according to
> compr_batch_size rather than unconditionally allocating ZSWAP_MAX_BATCH_S=
IZE
> buffers for every compressor?
>
> No in-tree crypto compressor currently sets alg->batch_size > 1, so
> crypto_acomp_batch_size() returns 1 for all in-tree configurations.
> Allocating four PAGE_SIZE buffers per online CPU per pool quadruples
> permanent per-CPU buffer memory (+12 KiB/CPU on 4K pages, +192 KiB/CPU on
> 64K pages, kept for the lifetime of the pool) and expands
> struct crypto_acomp_ctx per possible CPU.

The idea behind processing ZSWAP_MAX_BATCH_SIZE pages in large folios
as a batch is to save latency, as the data shows.

>
> For order-0 folios, the two-phase loop and per-call
> sg_mark_end()/sg_unmark_end() also add overhead without batching benefit,
> regressing 4K zswap_store() latency across all percentiles in the benchma=
rk
> above (29.203 to 29.345 us average).

Although there is a slight impact on zswap_store() latency of order-0
folio with batch compression, the overall zswap_store() latency for
both, PMD and order-0 folios improves wrt mm-unstable. The minor
order-0 folio latency impact of zswap_compress() can be more than
recovered when this batch compression framework is used for reclaiming
a batch of folios from shrink_folio_list().

>
> [ ... ]
>
> > @@ -918,88 +965,228 @@ static int zswap_cpu_comp_prepare(unsigned int c=
pu, struct hlist_node *node)
>
> [ ... ]
>
> > +static bool zswap_compress(struct zswap_store_context *zc)
> > +{
> > +     u8 nr_batch_pages, batch_start, comp_batch_iter;
> > +     struct scatterlist *sg, *dst_sg;
> > +     bool dlen_err, last_sg;
> > +     unsigned int slen;
> > +     int err, dlen;
>
> [Severity: Medium]
> As reported by Yosry Ahmed on v6 [1], there is an unresolved Nacked-by fr=
om
> a zswap maintainer on this batched zswap_compress() architecture.
>
> This version keeps the same two-phase batched compression path and
> unconditional per-CPU buffer allocation even though no in-tree compressor
> sets alg->batch_size > 1, while the ZSTD sys time and throughput deltas
> remain within the reported CoV alongside a 4K folio latency regression.  =
Has
> this objection been resolved before proceeding?

I don't believe the ZSTD Sys time and Throughput improvements are
noise/variance. Please note that these improvements are seen
consistently across 10 runs of usemem30 reading the Silesia
compression dataset under 100% memory over-commit, hence represent a
lower-bound on improvements that can be expected with real-world
workloads.

>
> [ ... ]
>
> > @@ -1728,11 +1915,19 @@ static bool zswap_store_pages(struct zswap_stor=
e_context *zc,
> >
> >       zswap_init_entries(zc, pool, objcg);
> >
> > -     for (i =3D 0; i < zc->nr_pages; ++i) {
> > -             if (!zswap_compress(zc->folio, zc->folio_start + i,
> > -                                 zc->entries[i], pool))
> > -                     goto store_pages_failed;
> > -     }
> > +     /*
> > +      * Locking the comp_ctx mutex once per store batch results in bet=
ter
> > +      * performance as compared to locking per compress batch.
> > +      */
> > +     zc->comp_ctx =3D &raw_cpu_ptr(pool->acomp_ctx)->comp;
> > +     mutex_lock(&zc->comp_ctx->areq.mutex);
> > +
> > +     ret =3D zswap_compress(zc);
> > +
> > +     mutex_unlock(&zc->comp_ctx->areq.mutex);
>
> [Severity: Medium]
> Does holding comp_ctx->areq.mutex across the entire store batch regress
> contention and reclaim tail latency for large folios?

I have not seen any regression with usemem30 reading the Silesia
compression dataset, only an improvement.

>
> Previously, each page re-sampled raw_cpu_ptr(pool->acomp_ctx) and held th=
e
> mutex for a single compression and zs_store().  Now, for sequential
> compressors (compr_batch_size =3D=3D 1), one mutex hold spans up to four
> crypto_acomp_compress() calls plus four zs_store() calls in
> zswap_update_entries().

Please also note that zswap_compress() latency improves due to the
compact crypto API for batching, which minimizes per-page SG list
setup. This makes the mutex lock optimization viable, as demonstrated
by the usemem30 Silesia experiments run at scale under stringent
memory over-commit constraints.

>
> As noted in commit eb2cb0491cb0 ("mm: zswap: use separate compression and
> decompression requests"), stores serialize on this mutex, so high-priorit=
y
> reclaiming tasks (direct reclaim or MADV_PAGEOUT) can stall up to 4x long=
er
> behind a running or preempted store, and a task that sleeps and migrates
> stays pinned to the remote CPU's comp_ctx for the rest of the batch.
>
> [1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco=
5VqD=3DYSTDw@mail.gmail.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.42=
6-1-kanchanapsridhar2026@gmail.com?part=3D10
