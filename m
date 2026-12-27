Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370425;
	b=ESWLFCGA6Di8s5OkTYC9KVoSFq//4aWrX6oXyUvYx7xl+9Z7D8mmqg08Hq0EpXTMvjH3
	 ksyWS1qKYtKWJGzUYGd+nP5tFP6gK5fC80goKayirhhb3qz7gb5/OTmth6jzuiuwxmzfa
	 anCfylGB4cHhePanvXdzmCTslxV/GiodauSTChruN1wu5lWY75tjBRiiwNbP86M65WNHV
	 TaRBbxiLoQq9tn251cz05qZyAUZNVE1p/c+OoqY28JpQdYqcYYSK59gzzVBKPaL1od2DR
	 vOymtbAFkoeXoM1Kfw8HpDFxERSwbGswhgJ2i9Y3AtT0k75en5RshAiBxhsmJguhYjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
	b=Fx7K3mIGBtxRrMod7NQmarF22Q6v9oQRYMZVJk+i0nlI2gDelK3MjmAVEbit8NseuT0n
	 Kn46qyhGJjhqzKRuQBma4nIrzDBIN9Bp4O356Mwlws8p5NaRz+nVSf+AW+E8E5AeCjRN/
	 uVVvtitUSUwld4TnQFOUdjchL78kaQdObo8n6PMP4ND/RH66w09uSqAeqiKOj6NSaxgzb
	 Fh7eprjCAyHZfQ+HEo9r6mysEsFPPPZyjP1lHZ+5h4LuFFkkSWq0JjuUrPLiQE4Hcn7GF
	 j02CEPgKvt53tn5Oer1OTA/LNzU7CKVm6a9IlJ3BRKF2a+xsU8lJuiI09cohHF6C4Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9bc8cv9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD97C606A320
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 11:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD97C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9bc8cv9
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5d07c20a7so1691847e87.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 03:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370423; cv=none;
        d=google.com; s=arc-20260327;
        b=bqqabFXF2MYgK/TNxkDG7OuyI4FbE058JoP/pLyUD9L0PuhenY3JJ5Y3xzfVaM9Z/G
         e7ZLsjaHA62O9ljGsRtWgz8nxQkniS7kwBZXxz/FTMAQEot4VGGoVAS1lzA4kenSL8YW
         sJJPT5lChzKCz0dt1Y6dziaDhUtT2heKMG7nKFLyZm9dsGIWdGlgj/Hd5bFzEOyF64YB
         K03eyxVwstZo+kUJ6Y4nIghAjscVxYby25gVEUnzcW+EoQj1T8f7qEv7kp7Azsuf60pc
         jU4SiVMRxllN0cz9pu+8G/jh0Me+AJWDfmthHFWm4o3QSq8LxFHPXQxbn3jP+jPE2CwJ
         3dOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
        fh=BlPML3uaBKdsqQxAmXnrqLTSAIzQXe5WryXnoYQRL40=;
        b=N9/bdz5EyyF++3t9Z0zEUmhgiWZtjAB6BHB7hqFnpGMjUc4AEdjJm56dJIJ6pF0AXg
         Wfr4Hdu2SmqgrG5VcF1deAShiWXHwfAo9prYwKDHXIoG9GathRLlpN06jtarHdzXY3Rv
         vHzldW5qtOXM+ai7dxD+VVkLNmDsc2N0io9dUg5td0aOxReP4wwSyfh5xteHTt0tP5Gg
         t/V28daBLs2kY2dWm3BsVS7KJbDHfcXGtf0iHup56Q9zrS4uZZuoGVlHRusgzmecB0HM
         CGw+NPX02bcqGnoIW/wbYnHXVuePZWeE9LwZhbY4ar8ftGjwjlE1mbymGfWdKYiqc3Fe
         jTHw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370423; x=1798975223; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
        b=K9bc8cv9e9kr6IJ4rsEiY5t+LKwmnSiYAr+pDJv91oAQiw5iRYFCROh9Pl95J0lV8n
         sooxFmsao1pksfRDH6PFENn3IfcxpWO6NgTBMcipOP2rwb5JrVdfHs0reHRfHDUQCQfT
         OTMV+3ul2IQ1bflY6636FYXX6g2sbB5hg1zzhWuPNoL50iDe2lsL8q8WwEtiucrFtqLu
         xeiLYm8La2Z0q/RUE3j6BEVq5Q8VorpcaUSXLSV9l2uZ+53PnoIj8Yd3Gz/fSDMicPem
         MaAkLPUZ0IljrxKIABRgAjWDZXUknBK+tDNA6tfxsupglEqCMVR9ZDLWCc5Fgd4M8kSE
         7mXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370423; x=1798975223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
        b=MiH7WOBprt2S9sAnu29zwqVbKGlF8NPWjqYNZa3Rjth4sLdN8NywJaK7HGa0d0xDBb
         5xvMZ6y52mEcLbkG8zLklAWnBSpwqw66URMCSs3LfH4md43JTz8iupwdsvvacPqJ3KkT
         6GSvtV++TCSSRAIC7HVXhcb2G5Z3NtBUoFGRGOgNptn9eVcbWKI8DyCQ6QoWTeyu4iPj
         TnsVDs7Aj/vg6y4vry2VSDLL0dG5uIt+LU1UnGBra2cwCXXCU+pqWNqSq4V68yD/UkoP
         CQhD5I3vIh1A6LEaKEmDTBYEJLrcvH83fqIHRJxjyu2YujQGl41vddh1pnIda1X/99YS
         smvw==
X-Gm-Message-State: AB4q+uF+pjAIUSOSTa1a7za/JuqkVED+UYN1+mgYxF2H2Ifv11r9LJx9
	2WobwTbpI5y1mtkUgJYwIVkPIM+8XUNwfzf2jU7oxSjH6nB72dmR0X+xHTrIaLUkUz7Q70isqvM
	Sq9O31HLNHNtRX4MtwWAZieDusOGiWt70Jg==
X-Gm-Gg: AZFdTZcGpoWqJsZ3s8kMgotQNVL10u3IPsGZ/CX9ip+oT/urASRkRsOfzx/pRq44LtV
	Gmgsakfdjp7U3OJfsI6wf5ULFiyMXosalo27j79txckLTzVNlF6coulOaHaVC1+0x4JBj3Bf4Lg
	7iRksTAimf3Os0pshpyIiuwUWDQRjYktcnJ8NJR+r4UeRZD9VIO+nje3J4XcmUD+GppikisHkEW
	qU0aQnP2bHy34/TwMeWZm+0ZN1efHH1wDh5YMn1/8oHNVLoZEDJ69/ClGZ2d+f6OAfJKCDUeH/9
	tABDi+1vB8b8PB8HD4XBveGqgpwP+h3tNYcbaoUiM/tXBdQYbp8QCUWGjpuxNhM3/WH3Wh6e3ju
	bPpWeM7qIEBSe01FNg6mNMw9T4hCuQTXSUS5RjGTzLqUXyreTJtNCuQ7HLfCYlFS+GJ74IfbnnI
	GZ/9E=
X-Received: by 2002:a05:6512:3d0a:b0:5c1:5cee:632d with SMTP id
 2adb3069b0e04-5c5a3d09ef7mr3413686e87.32.1798370422590; Sun, 27 Dec 2026
 03:20:22 -0800 (PST)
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
 <20261221064238.7333-11-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283882@kernel.org>
In-Reply-To: <sashiko-outbox-283882@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:20:10 -0800
X-Gm-Features: Aa3M54pnsLteyxdmkJANo7fvCiP2zJ6O8SiYrOoK7TEFXe6QDteAr0NEUEJJyPk
Message-ID: <CACpmpoe+sM5a_UjFtkBFp0oi99is7BY8SsXGZ=BuCbSn562qag@mail.gmail.com>
Subject: Re: [PATCH v8 10/10] mm: zswap: Batched zswap_compress() for storing
 large folios in batches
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
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] mm: zswap: missing SG_END and stale sg->length on partial
>   compress batches
> - [Medium] mm: zswap: zswap_acomp_req_init() sets unit_size on async
>   decompress req
> - [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
>   zswap_store_pages()
> - [Medium] mm: zswap: unconditional 4x buffer alloc and deferred
>   zs_store() for batch 1
> - [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
>   zswap_compress()
> --
>
> commit b6e414165320a6731088dc0d923d0100c67adb10
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched zswap_compress() for storing large folios in batches
>
> This commit replaces per-page compression in zswap_store_pages() with a
> batched zswap_compress() that allocates ZSWAP_MAX_BATCH_SIZE per-CPU
> destination buffers and scatterlists, compresses pages in chunks of the
> compressor's batch size, and stores the compressed results in zsmalloc
> via zswap_update_entries().
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index e84ef2739502a..f67a371c051e4 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -149,10 +151,22 @@ struct zswap_acomp_req {
> >       struct mutex mutex;
> >  };
> >
> > -/* The compression mutex also protects the output buffer. */
> > +/*
> > + * The compression mutex also protects the output buffer(s).
> > + *
> > + * @compr_batch_size: The max batch size of the compression algorithm,
> > + *                    bounded by ZSWAP_MAX_BATCH_SIZE.
> > + *
> > + * @sgl: Array of ZSWAP_MAX_BATCH_SIZE scatterlists for batch compress=
ion.
> > + *       As part of the zswap_pool's per-CPU "struct crypto_acomp_ctx"=
, each
> > + *       scatterlist in @sgl is statically mapped to the dst @buffers =
at pool
> > + *       creation time for fast per-CPU processing of batch compressed=
 data.
> > + */
> >  struct zswap_comp_ctx {
> >       struct zswap_acomp_req areq;
> > -     u8 *buffer;
> > +     u8 compr_batch_size;
> > +     struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE];
> > +     u8 *buffers[ZSWAP_MAX_BATCH_SIZE];
> >  };
>
> [Severity: Medium]
> As reported by Yosry Ahmed on v6 [1], is the Nacked-by from a zswap
> maintainer on this batched zswap_compress() architecture still unresolved=
?
>
> v8 keeps the same two-phase batched design, per-CPU scatterlists, and
> unconditional ZSWAP_MAX_BATCH_SIZE buffer allocations even though no
> in-tree compressor advertises batch_size > 1, while still acknowledging a
> slight order-0 folio zswap_store() latency impact.
>
> [ ... ]
>
> > @@ -898,10 +921,47 @@ static int zswap_cpu_comp_prepare(unsigned int cp=
u, struct hlist_node *node)
> >               goto fail;
> >       }
> >
> > +     /*
> > +      * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH=
_SIZE,
> > +      * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> > +      */
> > +     batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> > +                      crypto_acomp_batch_size(acomp_ctx->acomp));
> > +
> > +     /*
> > +      * Only support power-of-2 compression batch sizes. Fall back to =
the
> > +      * nearest smaller power-of-2 if the crypto algorithm's batch siz=
e does
> > +      * not meet this criterion.
> > +      */
> > +     batch_size =3D batch_size ? rounddown_pow_of_two(batch_size) : 1;
> > +     acomp_ctx->comp.compr_batch_size =3D batch_size;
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
> Should zswap_cpu_comp_prepare() allocate compr_batch_size buffers instead
> of ZSWAP_MAX_BATCH_SIZE?
>
> For all current in-tree compressors, crypto_acomp_batch_size() returns 1,
> so this quadruples permanent non-reclaimable per-CPU buffer memory per
> pool (+12 KiB per online CPU with 4 KiB pages, +192 KiB with 64 KiB
> pages) since CPUHP_MM_ZSWP_POOL_PREPARE registers no teardown callback.
>
> Deferring zswap_update_entries() until all pages in the store batch are
> compressed also wastes compression of later pages if zs_store() fails on
> an earlier page under memory pressure, and evicts earlier buffers from
> L1d before they are copied to zsmalloc.  Storing each compr_batch_size
> chunk inside the compression loop would need only compr_batch_size
> buffers per CPU while preserving batching when compr_batch_size > 1.
>

I suppose we trade off the working set cache locality benefit in the
most common case, for "the wasted compression" penalty in the
infrequent zs_store() failure case.

> > +     /* Set up scatterlist END markers for batch compression. */
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; i +=3D batch_size)
> > +             sg_init_table(acomp_ctx->comp.sgl + i, batch_size);
> > +
> > +     /*
> > +      * Statically map the per-CPU destination buffers to the per-CPU
> > +      * SG lists; crucial for performance.
> > +      */
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
> > +             sg_set_buf(&acomp_ctx->comp.sgl[i], acomp_ctx->comp.buffe=
rs[i], PAGE_SIZE);
> > +
> >       /* Skip the per-CPU request when decompression can use the stack.=
 */
> >       if (acomp_is_async(acomp_ctx->acomp)) {
> >               ret =3D zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ct=
x->acomp);
>
> [Severity: Medium]
> Should acomp_ctx->decomp leave req->unit_size at 0 instead of PAGE_SIZE?
>
> zswap_acomp_req_init() unconditionally calls acomp_request_set_unit_size(=
)
> with PAGE_SIZE, whereas sync on-stack decompression leaves unit_size at
> 0.

I have modified this to set the async decomp req's unit_size to 0.

>
> __zswap_decompress() passes a 1-to-2-entry zsmalloc input scatterlist for
> a single compressed page to crypto_acomp_decompress().  An async
> CRYPTO_ALG_REQ_SEG driver that treats non-zero unit_size as independent
> per-SG segments can fail decompression on two-segment objects.
>
> Setting unit_size only on acomp_ctx->comp.areq.req avoids this until
> batch decompression is implemented.
>
> [ ... ]
>
> > +             dst_sg =3D &zc->comp_ctx->sgl[batch_start];
> > +
> > +             /*
> > +              * The per-CPU @zc->comp_ctx->sgl scatterlists are static=
ally
> > +              * mapped to the per-CPU dst @buffers at pool creation ti=
me.
> > +              * There are ZSWAP_MAX_BATCH_SIZE per-CPU SG lists and ds=
t
> > +              * buffers allocated for all compressors.
> > +              */
> > +             acomp_request_set_dst_sg(zc->comp_ctx->areq.req, dst_sg, =
slen);
>
> [Severity: High]
> Can a partial compress batch expose trailing scatterlist entries with
> stale negative-errno lengths to a batching compressor?
>
> zswap_cpu_comp_prepare() places SG_END markers only at compr_batch_size
> boundaries.  When nr_batch_pages < compr_batch_size (such as any order-0
> folio with compr_batch_size >=3D 2), dst_sg[nr_batch_pages - 1] is not
> marked SG_END.
>
> If an earlier batch on the same CPU fails via compress_error, negative
> errnos such as (unsigned int)-ENOSPC (0xffffffe4) remain in
> comp_ctx->sgl[].length.  On the next partial batch,
> crypto_acomp_init_dst_lengths() only resets the entries covered by
> req->slen:
>
> crypto/acompress.c:crypto_acomp_init_dst_lengths() {
>         struct scatterlist *sg =3D req->dst;
>         unsigned int rem =3D req->slen;
>
>         while (sg && rem) {
>                 sg->length =3D req->unit_size;
>                 rem -=3D min(rem, req->unit_size);
>                 sg =3D sg_next(sg);
>         }
> ...
> }
>
> The trailing entries remain chained onto req->dst with ~4 GiB lengths
> backed only by PAGE_SIZE kmalloc buffers.  A batching DMA driver that
> walks sg_nents(req->dst) will attempt out-of-bounds DMA mappings, causing
> IOMMU faults or memory corruption, and sg_last(req->dst, nr_batch_pages)
> will hit BUG_ON(!sg_is_last(ret)).
>
> Marking SG_END on dst_sg[nr_batch_pages - 1] for partial batches and
> unmarking it after completion, or resetting stale lengths on error exit,
> would keep req->dst terminated at nr_batch_pages.

Thanks for catching this. I have fixed this in v9.

>
> [ ... ]
>
> > @@ -1730,11 +1931,19 @@ static bool zswap_store_pages(struct zswap_stor=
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
> Does holding comp_ctx->areq.mutex across the entire 4-page batch hurt
> reclaim tail latency under CPU oversubscription?
>
> For all current in-tree compressors (compr_batch_size =3D=3D 1), this sin=
gle
> mutex hold now spans up to four sequential crypto_acomp_compress() calls
> and four zs_store() calls in zswap_update_entries(), quadrupling the lock
> hold time compared to locking per page.
>
> Because zswap stores serialize on comp.areq.mutex, as noted in commit
> eb2cb0491cb0 ("mm: zswap: use separate compression and decompression
> requests"), higher-priority direct reclaim or MADV_PAGEOUT can wait up
> to four times longer behind a running or preempted store.
>
> If the task sleeps on mutex_lock() or crypto_wait_req() and migrates, it
> also stays pinned to the remote CPU's comp_ctx for the rest of the batch.

This is a good point, however, please note that per-page
zswap_compress() latency is lower with batching (due to elimination of
SG tables setup overhead, working set/cache locality benefits of
breaking down batch compression vs. batch zs_stores). As a result of
the cost amortization, the per-page batch compress latency gain
mitigates holding the lock across a batch of 4, thus propagating the
latency savings to zswap_store() from not having to acquire/release
the mutex 3 times, as compared to the baseline.


>
> [1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco=
5VqD=3DYSTDw@mail.gmail.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D10
