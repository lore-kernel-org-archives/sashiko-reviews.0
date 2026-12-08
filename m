Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709757;
	b=s7qogPW3Ursd8G3qQYhtcKBqYL1EMt0C15VguKT9spbZBA/yPQ3MFkoVHvfoBN3wGDtW
	 H7lW1v4DOTrB57tkK9AqQVs9Rpn363xLpF60w3KL4doKdY1lGfzSSpS55Wtvxl0GqOp+k
	 V3qprsqBfX+WglHVa2yIVRYiTd7dGLhZXU2q89iPYEaewd6SOmwOW7ItFAMH1Q8+hYGuV
	 p1j+aBiKrSWUEBn8d/G+RnzT41IZEVgPfTxgBnv1pNxRnREDb3u20/daOW0onhV8bxrTV
	 VUBeZoCuryWp/kLraezgAaiOT0gk3jaSowu3fi+0En4E68Blq9P95+CUjeBQl5QmZiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
	b=e81BLwiyqKtPeCgLkFfvgLQpFUkDG+0dKDlPzgtUn/V/tVpRRsW3GdIzINzf7Z2TZWxt
	 UYPM5GSm9wr6LFB2rZ+hloh6K+vtnnYV91toyjhe14wsqZ63YgxhjPR1pvtnWmKQTC3mI
	 y1Plm1IS4hCWrWl0i97BipsQ8ma9LhED+B2VOfKDQMpKSw1SRnrzlEOeSQEpxUECaf/9i
	 73CTAgpeJSx5F07DxrVnUqb7A2bsq4zfS7rJZmengAq77FhVOLsKuLlMohTvNDpbly7ta
	 UV0qs4IM1Wi9E45M4t+aVft34CcmcYo6RCOtpjY50E4yKA0HJo5a7qJLYgGN4MDBlrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U71z0You;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD98B606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 06:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD98B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U71z0You
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso1239255e87.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 22:02:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796709755; cv=none;
        d=google.com; s=arc-20260327;
        b=gFyJX9+rh51Cp/v697bAB9kQPbjDHi0bX0ror+bv/CxJWC1DMgEbeDHHLLZvwbMyxG
         R3e/Rr+maE0NlnhEu7SHzAj2h1wo/VNxWjNJkNCDYkjwg0mtoyuhizffgZVc+YAq7nsP
         9QRYIJsNC0nzoIq0x446evDOAXo1QDh2fEHmK6qieBX/WYogLj/N/FloigbdwGOn4cV6
         ilVALeZQF8S167XRBO4QpsAAMGu3WaWo1zOY94/zjlWbvOv1V1tsbxfpIPmV4puS+SwH
         A/SS1tfU6MwwJQ1sA67mI7SK7K+Kj0m59TZjWQVvO+DrUd/sKxgr1Z+uoZhqv8bB67ie
         Uh9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
        fh=/pNdPGSL7ubAyatZ82+wlnjupiDTvrpwsizegktnd3M=;
        b=SfzU73NPngxDY1WlvPi3kYqoQU0/GLUAHqN9KY0ms9V1tH51eNVflFVxGgAFqQeq7E
         bnCvTdVvPx8H9O3XCEsPm4D6PTdF3QAmFzWZGLiDE0Kg6V1ACPYp7h4Z5FUHQPp2PD3q
         dtQjvZMVN/4dsY49CzuSrKq3o13KLvf8Ob31biPz1/FuevEicKP02hsme/1hTuylji5A
         Kde2vMVXMkDRu2qyCVJ6UGM22PswXr11aw8XMLtUqvJtqozM42Fv7AVFeZizKdi6CUNY
         i27i2NaNL2XR1K6dmJNJLnXL31E8zyr/PbhWrwngqHQPRFPNfzT1O8O19dBWCVD+s9A4
         Otaw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709755; x=1797314555; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
        b=U71z0YougWSsLOguIMxqbzYvTXDXxxzjtLjCKknOpnYXsyVjvkfvR6Vs+gexEeJSCP
         jOKAhvZZm9HHQuQDiwufY7Y4KkH7H/QHbchUms4t765z5S5lqnkK51N3IAsrA2vqfL9Y
         XflX2S5sllnXyuKePVhCpWAGkCh1ZRh1LX0awg94uHTNjVYjAI+C9MwTJMy8a8Z1NadK
         8Q32DjOpVdj/1FUe/xa4Ii2CnfPq2q5P5UY/r8KLdoUywpNJwpFFGDv2gkuerjTKp24E
         jbWm9agaXIXpFdww7BPYwcycLexlUkLGHbLv/EDF8tJfzu+6e4xroTyyD2RL/d0O2Zlt
         ePKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709755; x=1797314555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
        b=CQYBrD+3SdCuiHr9FDZrRVXcnd2ccCXTByHak4pX0/lJwF8MLE4S//OLOO/NAn/XT4
         oOfqrDk9Fl+GPdlZKId1PCB0UElIW6WKs+ICvej1XyMfZuzulrEsaTTWY/iqEGuzYYnZ
         S6bTIV+saadb9ION/Jeg1tM/RshdE/a5cxOsXIYzSWGeN3AYI8wYqv8W+Z78eZXaKZOF
         9o4Rmh0hcRE2Ul3ZqKUhenby0ur1dfbO5lZ+36YVxZLlYu+hcECa8GQS2ze3RZbmclQd
         Sq6IYQ5SEn9NLYwGi/X6zqlSc57t0hN1Y1NmMROIltuj9u6vViA0qp7F8+IGP0Xu1M+r
         k3Fg==
X-Gm-Message-State: AB4q+uFwLfZdvolXDW50PCsqpDbfQsRf0MNaS+Yith3ZVMHCjDv/l5QO
	pAYxTDx2piHbBvZQ2LtaVgALEwXCDeiMOKzvnqlqrLbhLpHWK3C4tudxm6tHL3goDkQ2rSIaNUD
	g8lIgllKtVIGqx7D8m0D3Tq97hOxGLsdXH7kU
X-Gm-Gg: AZFdTZff25/IpACvWgq114pmSWLPVMtOrkUz2pNQex0iyZLen4Qrw0an0sHMsBwwCS3
	6Segh/xtAn8Dn2QWjfFSpvDbx+fWpzIXkEBrSBug5fb7/Mi55jOXTuPZVviy5uLHjd0YtA9jBLr
	moe4sDJy2zgiFbFx2lj4ckA9ZuU3+CrEFD9nZjaQCj9OaSgf1ZZb0u/mHumiZPalxtNpF4DVb7A
	0To02oTYBEyfTIOxAD3NpZYSBwVTUkmL/MW7UaAb8DpkZY4Kg2hCAzSJyDJ4rAPjtpIR49JnHq+
	MXWA/tTC/YnFRXp9RuamC+/nZdGCuuH/CUWEfxuisImVZqZo1BpAuvNpU6LPsNFshByDC5J7kZu
	yBhqb+u4a5AJxIt/tkGErNHwruPPxYpUIgqkUMEPa42vaopMZv43/6JZ/KQ==
X-Received: by 2002:a05:6512:2241:b0:5c1:57dd:513e with SMTP id
 2adb3069b0e04-5c3861b513emr3478719e87.42.1796709754637; Mon, 07 Dec 2026
 22:02:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-10-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244917@kernel.org>
In-Reply-To: <sashiko-outbox-244917@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:02:22 -0800
X-Gm-Features: Aa3M54o92ao5N-_bgYZCcd6ZDZytCI0Ya75S8Q-mzhamiBeLNcDAyZX-0OVocxA
Message-ID: <CACpmpoeaVadKG4KvoUHdjGp8PpkFmhZDSwm_inGgXRuAORyrAA@mail.gmail.com>
Subject: Re: [PATCH v5 9/9] mm: zswap: Batched zswap_compress() for storing
 large folios in batches.
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] mm: zswap: invalid and unreset dst scatterlist lengths in
>   zswap_compress()
> - [High] mm: zswap: unterminated dst scatterlist slice passed in
>   zswap_compress()
> - [Medium] mm: zswap: unhandled request-level error from
>   crypto_acomp_compress()
> - [Medium] mm: zswap: signed int dlen promoted to unsigned long in
>   zswap_compress()
> --
>
> commit a77c5e5885be01b07e755de49f91856a93af9170
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched zswap_compress() for storing large folios in batches.
>
> This commit replaces single-page compression in zswap_store_pages() with =
a
> batched zswap_compress() using per-CPU destination scatterlists and adds
> zswap_update_entries() to store the compressed batch in zsmalloc.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 8a80b6e8e2359..f391edb380160 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> [ ... ]
> > @@ -947,6 +969,26 @@ static int zswap_cpu_comp_prepare(unsigned int cpu=
, struct hlist_node *node)
> >               }
> >       }
> >
> > +     acomp_ctx->comp.sg_table =3D kmalloc(sizeof(*acomp_ctx->comp.sg_t=
able),
> > +                                        GFP_KERNEL);
> > +     if (!acomp_ctx->comp.sg_table) {
> > +             ret =3D -ENOMEM;
> > +             goto req_fail;
> > +     }
> > +
> > +     if (sg_alloc_table(acomp_ctx->comp.sg_table, ZSWAP_MAX_BATCH_SIZE=
,
> > +                        GFP_KERNEL)) {
> > +             ret =3D -ENOMEM;
> > +             goto req_fail;
> > +     }
> > +
> > +     /*
> > +      * Statically map the per-CPU destination buffers to the per-CPU
> > +      * SG lists; crucial for performance.
> > +      */
> > +     for_each_sg(acomp_ctx->comp.sg_table->sgl, sg, ZSWAP_MAX_BATCH_SI=
ZE, i)
> > +             sg_set_buf(sg, acomp_ctx->comp.buffers[i], PAGE_SIZE);
> [ ... ]
> > +static bool zswap_compress(struct zswap_store_context *zc)
> > +{
> > +     u8 nr_batch_pages, batch_start, comp_batch_iter;
> > +     struct scatterlist *sg, *dst_sg;
> > +     unsigned int slen;
> > +     int err;
> >
> >       /*
> > -      * it maybe looks a little bit silly that we send an asynchronous=
 request,
> > -      * then wait for its completion synchronously. This makes the pro=
cess look
> > -      * synchronous in fact.
> > -      * Theoretically, acomp supports users send multiple acomp reques=
ts in one
> > -      * acomp instance, then get those requests done simultaneously. b=
ut in this
> > -      * case, zswap actually does store and load page by page, there i=
s no
> > -      * existing method to send the second page before the first page =
is done
> > -      * in one thread doing zswap.
> > -      * but in different threads running on different cpu, we have dif=
ferent
> > -      * acomp instance, and compression and decompression use separate
> > -      * requests, so multiple threads can do (de)compression in parall=
el.
> > +      * @nr_batch_pages is constrained by the per-CPU comp_ctx's compr=
essor
> > +      * batch size and the @zc->nr_pages in this store batch. @slen in=
dicates
> > +      * the total source length bytes for @nr_batch_pages.
> >        */
> > -     comp_ret =3D crypto_wait_req(crypto_acomp_compress(comp_ctx->areq=
.req),
> > -                                &comp_ctx->areq.wait);
> > -     dlen =3D comp_ctx->areq.req->dlen;
> > -     if (!comp_ret) {
> > -             if (dlen =3D=3D PAGE_SIZE)
> > -                     comp_ret =3D -ENOSPC;
> > -             else if (WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE))
> > -                     comp_ret =3D -EINVAL;
> > -     }
> > +     nr_batch_pages =3D min(zc->comp_ctx->compr_batch_size, zc->nr_pag=
es);
> >
> >       /*
> > -      * If a page cannot be compressed into a size smaller than PAGE_S=
IZE,
> > -      * save the content as is without a compression, to keep the LRU =
order
> > -      * of writebacks.  If writeback is disabled, reject the page sinc=
e it
> > -      * only adds metadata overhead.  swap_writeout() will put the pag=
e back
> > -      * to the active LRU list in the case.
> > +      * Compress the @nr_pages in @folio starting at index @folio_star=
t
> > +      * in batches of @nr_batch_pages.
> >        */
> > -     if (comp_ret) {
> > -             if (!wb_enabled)
> > -                     goto unlock;
> > -             comp_ret =3D 0;
> > -             dlen =3D PAGE_SIZE;
> > -             dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
> > -             mapped =3D true;
> > +     for (batch_start =3D 0; batch_start < zc->nr_pages;
> > +          batch_start +=3D nr_batch_pages) {
> > +             /*
> > +              * Clamp the last iteration's batch size if the compresso=
r's
> > +              * batch_size does not evenly divide @zc->nr_pages.
> > +              */
> > +             nr_batch_pages =3D min(nr_batch_pages, zc->nr_pages - bat=
ch_start);
> > +             slen =3D nr_batch_pages * PAGE_SIZE;
> > +
> > +             /*
> > +              * Send @nr_batch_pages to crypto_acomp for compression:
> > +              *
> > +              * These pages are in @zc->folio's range of indices in th=
e
> > +              * interval:
> > +              *     [@zc->folio_start + @batch_start,
> > +              *      @zc->folio_start + @batch_start + @nr_batch_pages=
).
> > +              *
> > +              * The source folio pages in the batch are directly submi=
tted to
> > +              * crypto_acomp via acomp_request_set_src_folio().
> > +              */
> > +             acomp_request_set_src_folio(zc->comp_ctx->areq.req, zc->f=
olio,
> > +                             (zc->folio_start + batch_start) * PAGE_SI=
ZE,
> > +                             slen);
> > +
> > +             dst_sg =3D zc->comp_ctx->sg_table->sgl + batch_start;
> > +             dst_sg->length =3D slen;
>
> [Severity: High]
> When nr_batch_pages > 1, doesn't setting dst_sg->length =3D slen assign
> nr_batch_pages * PAGE_SIZE to dst_sg[0].length while leaving
> dst_sg[1 .. nr_batch_pages - 1].length unreset?
>
> Each entry in acomp_ctx->comp.sg_table->sgl is backed by a single
> PAGE_SIZE slab buffer in acomp_ctx->comp.buffers[i], and its sg->length
> is overwritten in place by each compression call.  On a multi-page batch,
> dst_sg[0].length advertises up to ZSWAP_MAX_BATCH_SIZE * PAGE_SIZE bytes
> for a PAGE_SIZE buffer, while dst_sg[1 .. nr_batch_pages - 1].length
> retain stale compressed lengths or negative error codes from previous
> calls on that CPU.  In addition, if compression fails while
> zc->wb_enabled is true without updating every dst_sg[i].length, any entry
> holding a stale positive length (< PAGE_SIZE) bypasses the PAGE_SIZE
> fallback and causes zswap_update_entries() to store stale compressed data
> from an earlier folio.
>
> Should each entry in dst_sg[0 .. nr_batch_pages - 1] have its sg->length
> reset to PAGE_SIZE before calling acomp_request_set_dst_sg()?

Addressed this in v6.

>
> > +
> > +             /*
> > +              * The per-CPU @zc->comp_ctx->sg_table scatterlists are s=
tatically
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
> Does passing dst_sg from the 4-entry sg_table without terminating
> dst_sg[nr_batch_pages - 1] with SG_END break hardware acomp drivers when
> batch_start + nr_batch_pages < ZSWAP_MAX_BATCH_SIZE?
>
> Because sg_alloc_table() only sets SG_END on sgl[ZSWAP_MAX_BATCH_SIZE - 1=
],
> sg_nents(req->dst) is ZSWAP_MAX_BATCH_SIZE - batch_start (4, 3, or 2)
> instead of nr_batch_pages whenever the batch does not reach the end of
> sgl.  In iaa_comp_acompress(), sg_nents(req->dst) > 1 forces a fallback t=
o
> software deflate_generic_compress() for all order-0 folios and the first
> three pages of every 4-page batch:
>
> drivers/crypto/intel/iaa/iaa_crypto_main.c:iaa_comp_acompress() {
>         /* Fall back to software if src or dst has multiple sg entries */
>         if (sg_nents(req->src) > 1 || sg_nents(req->dst) > 1)
>                 return deflate_generic_compress(req);
> }
>
> In QAT (__qat_bl_sgl_to_bufl()) and HiSilicon ZIP
> (hisi_acc_sg_buf_map_to_hw_sgl()), the driver walks and DMA-maps all
> sg_nents(req->dst) entries up to SG_END using each entry's sg->length.
> If an earlier call failed at batch_start >=3D 1 and left sgl[batch_start]=
.length
> set to a negative error code such as (unsigned int)-ENOSPC (~4 GiB), the
> next call starting at batch_start =3D=3D 0 only resets sgl[0].length and
> leaves the trailing entries chained to req->dst, causing those drivers to
> attempt a ~4 GiB DMA mapping on a PAGE_SIZE buffer.

Addressed this in v6.

>
> > +
> > +             err =3D crypto_wait_req(crypto_acomp_compress(zc->comp_ct=
x->areq.req),
> > +                                   &zc->comp_ctx->areq.wait);
> > +
> > +             /*
> > +              * If a page cannot be compressed into a size smaller tha=
n
> > +              * PAGE_SIZE, save the content as is without a compressio=
n, to
> > +              * keep the LRU order of writebacks.  If writeback is dis=
abled,
> > +              * reject the page since it only adds metadata overhead.
> > +              * swap_writeout() will put the page back to the active L=
RU list
> > +              * in the case.
> > +              */
> > +             if (err && !zc->wb_enabled)
> > +                     goto compress_error;
> > +
> > +             /*
> > +              * For each output SG list in @acomp_ctx->req->sg_table->=
sgl,
> > +              * the @sg->length should be set to either the page's com=
pressed
> > +              * length (success), or it's negative value compression e=
rror.
> > +              */
> > +             for_each_sg(dst_sg, sg, nr_batch_pages, comp_batch_iter) =
{
> > +                     int dlen =3D (int)sg->length;
> > +
> > +                     if ((dlen <=3D 0) || (dlen >=3D PAGE_SIZE)) {
> > +                             if (!zc->wb_enabled) {
> > +                                     if (dlen =3D=3D PAGE_SIZE)
> > +                                             sg->length =3D -ENOSPC;
> > +                                     else if (WARN_ON_ONCE(!dlen || dl=
en > PAGE_SIZE))
> > +                                             sg->length =3D -EINVAL;
> > +                                     goto compress_error;
> > +                             }
> > +
> > +                             sg->length =3D PAGE_SIZE;
> > +                     }
> > +             }
>
> [Severity: Medium]
> In WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE), doesn't comparing signed int
> dlen against unsigned long PAGE_SIZE promote negative error values to
> unsigned long?
>
> When dlen < 0 (such as -ENOSPC from a failed page in the batch) and
> !zc->wb_enabled, dlen > PAGE_SIZE evaluates to true after integer
> promotion, firing a spurious WARN_ON_ONCE() and overwriting sg->length
> with -EINVAL so that compress_error counts the failure as
> zswap_reject_compress_fail instead of zswap_reject_compress_poor.  Placin=
g
> the WARN_ON_ONCE() inside if (!zc->wb_enabled) also skips the warning
> when zc->wb_enabled is true and a compressor returns dlen =3D=3D 0 or
> dlen > PAGE_SIZE.

Both issues have been resolved in v6.

>
> > +     }
> >
> > -     gfp =3D GFP_NOWAIT | __GFP_NORETRY | __GFP_HIGHMEM | __GFP_MOVABL=
E;
> > -     alloc_ret =3D zs_store(pool->zs_pool, &entry->handle, dst, dlen, =
gfp,
> > -                          folio_nid(folio));
> > -     if (alloc_ret)
> > -             goto unlock;
> > +     return zswap_update_entries(zc);
> >
> > -     entry->length =3D dlen;
> > +compress_error:
> > +     for_each_sg(dst_sg, sg, nr_batch_pages, comp_batch_iter) {
> > +             if ((int)sg->length < 0) {
> > +                     if ((int)sg->length =3D=3D -ENOSPC)
> > +                             zswap_reject_compress_poor++;
> > +                     else
> > +                             zswap_reject_compress_fail++;
> > +             }
> > +     }
> >
> > -unlock:
> > -     if (mapped)
> > -             kunmap_local(dst);
> > -     if (comp_ret =3D=3D -ENOSPC || alloc_ret =3D=3D -ENOSPC)
> > -             zswap_reject_compress_poor++;
> > -     else if (comp_ret)
> > -             zswap_reject_compress_fail++;
> > -     else if (alloc_ret)
> > -             zswap_reject_alloc_fail++;
> > -
> > -     mutex_unlock(&comp_ctx->areq.mutex);
> > -     return comp_ret =3D=3D 0 && alloc_ret =3D=3D 0;
> > +     return false;
> >  }
>
> [Severity: Medium]
> What happens when crypto_acomp_compress() returns a request-level error
> without writing negative error codes into dst_sg[i].length?
>
> crypto_acomp_compress() can return early request-level errors (such as
> -EINVAL, -EAGAIN, or -ENOSYS when req->slen > req->unit_size without
> CRYPTO_ALG_REQ_SEG) or fail inside a segmented driver's tfm->compress(req=
)
> without setting negative error values in each dst_sg[i].length.  When
> !zc->wb_enabled, jumping to compress_error only checks if
> (int)sg->length < 0, so the rejection counters are not incremented if
> sg->length is still positive.  When zc->wb_enabled is true, err is ignore=
d
> and the post-compression loop inspects each sg->length, treating any entr=
y
> whose sg->length happens to be in (0, PAGE_SIZE) as a valid compressed
> page instead of falling back to uncompressed PAGE_SIZE storage for the
> failed request.

This issue has been addressed in v6. Thanks again for the helpful code
review comments!


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.80=
90-1-kanchanapsridhar2026@gmail.com?part=3D9
