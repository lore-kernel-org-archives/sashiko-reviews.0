Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709751;
	b=SOZvkRN+eIVLUDXCppjv9y4qAblcKDbWQzfFLyAfYEiYQynGgalW3H9CFTj5puhlSFtt
	 4UuE2ebjPv+MXy2372TVgn4Qs97Rrp0pyroA9i+Y07TeAp+thHyVk1lKo+Ck2sT1kXeon
	 1ZCGhHHRm/Du2myqxfdRcIA1TmdfTiw1ueH41MjKSGt0V0CywbMAzefmnB1IYLZC2LrKQ
	 13wgt3MM70A2IXFESre7AB0n7NRh7ub1WzBW8iaZofIZr+vTxoWMNfg92eijzltyjRvmv
	 xEpB22r+YWnrvQXnGp759qLgm/OEht/OcpQfzcmAK7F2Hij1wzeQiLPQiicYxAQCKWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
	b=V35eGXhH3u867TfjKgycAbBIBkZOGg/s3Z5Q03oSjMyR8Nhydxc38bpMunjc24UAzNql
	 Ekx7jc1T2NPVIyFmGAj6aUla6HraDYYF50nAoTuk0DTzzTbLNSHdSfTALSZuFuRQVTxH5
	 hPon/+s7UtoDMdrfm/o3C1RI2pbuPa9WwjzoLKJOnGorKbvbr+ZOqAeHbC9BZu1ZQc2JA
	 H3tChVVHqdcH5/O0ylF1rsqllgFFP6aKQIvhcQ0pblVaJqB1GapA4up47i7G7QudA8HU+
	 95E7HwG0HBvKhApEeDX66XoO62E4QepH5JmhAJpqmLFnCqvqSwduA9dJnXtGwQ4zauw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XH1Pxl38;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81482606A333
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 06:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81482606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XH1Pxl38
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b022db5538so4815511fa.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 22:02:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796709750; cv=none;
        d=google.com; s=arc-20260327;
        b=o75bJUa8eH78Kjv5TMH2cdWccCwgY51WzGpXU+BIx+1E+CCmXlYjgsPJUxv0aq0o0D
         u+GYfztUXTW2ziQgA58W3BAOymqsjjZceN84KlTjICDl0dXB/Cp+5VcmG4mpM+Elce3K
         LZL5CItvWKe1UkzUBTMzoDloQ5aGBtw49cuEndRqtUS+huiygIA4B7muRB9rhmgHoZCj
         T91RDLdFLYVx0nDOOpMGBXRST88FhBLUlITsJS0SHlM1bMn4FjoCpzPlr/eunFDpHQvf
         FUIsLoUCLiI22hZs396si9/VcYv64ArIuyjTXgsikK+RC36SdgWl26B1/vnfUiRtlJjd
         W1sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
        fh=/pNdPGSL7ubAyatZ82+wlnjupiDTvrpwsizegktnd3M=;
        b=ecyRppGu57TQY567NY/z3rH1Fr9Fyqlt3v5BB8+MVHuuRhRcqHLf+ihgJLFRlf0Nco
         rjLK/4/hZF0YNW30syiYxG+sVF0C4zgnjs5dDNtwHldRzvuLPq+u9o71s+XMjDTE2M+4
         keN9qmqtAAwYj20pK9TzVxEg37zUHbPypxDTHuSktpDQch/h56DXp+mtkCYReFuE8tuB
         RtU0/MjWYsWQDIiNTq7IBmEZxI28ynYuDAusG5U6pDq+WyZ4O3qKzMymBgxTd39gOcXM
         ojFGq48ohYTiJU9hwIAyvFWcXRWOamhQjlQgxN/DmbWUNKHBAkji+kNa0NOUA8n1fPCr
         DScg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709750; x=1797314550; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
        b=XH1Pxl38SpUKHyZeuFryozIbO5u8SzK0pPcRcntKFDr5OysUV81PZ33iRSs4HrxRAF
         NL5YJKGJjljJ3jI1vxTdFrE7VaOrYh93BTTFNgC2rKQG/s7NeK47Qo8CFrBF9YyakZSd
         pCFZ9hxqIN9DAuEYNJbi6bXcwnwsaQXDGyuydruRV1KFWdJcH8D8orKhEv6mqljsK5F3
         tO4cBMbeY52kSGCC0UDowYU3QQ+TkeukSPfv64V82YgscnmFhC+/Yo9p/b/BesUsPw9V
         ryy5qV8iCjujZ1PbSRngAZlRrQR8QvIcUPiWjQtUBp+bW8zRc7krMqY7NU+CuiGJ5D3C
         MGmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709750; x=1797314550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
        b=Sj05xtLYXGH23Bl5GSH7vYt86UVBCjRU/WldneCizh8mqptoai47H4Hb7wXWdo95yr
         UNpUWcOHavG650TmEox6nPTtSI0YSV2APKAftkimALLl4rubQQqX6m72mRVImF9I3lmG
         sWlO6trPDm+RW7oimGFPaxj7lOAyfRMijdgjysPKxyp8sbTC0Wmrv/tZWZFF0Jq0pnqd
         EWG6KPnYX/3JoazdjS4TnESKSwcrJ0bqkq1SCnVWabJ3Hr0xU0zUv/y8m504pgMc2GBL
         5/Tj9fxiR2DnS4CIqX44x9jkeXaod+AhRNaRnlz3nr4pUGOYwH55jOe56Bv6BdUDzmdn
         ooCg==
X-Gm-Message-State: AB4q+uEmTi00SaEe17fdYCq8FZIy8bGtY7m/WFTlXyeKZATFqvecmhzj
	8Qy4OEFMmTRQpxXpxG2IVjmsD6GE3Y9FfeBWkQzmJea4vtvn+OG0NpG6eqBCgYyjqQMDJfQMI5T
	FCbgyoIb9/d1iE9thi5xjGSXI+uDZ/JRrXmYY
X-Gm-Gg: AZFdTZduzMjy7tnqyGJr/dChsDufcdcTqNg1fOVFqZCQuUBkJ4911bLw9Np3lpEl5TA
	yTn24iU+eP/n7SABYtNcby+hGFCAX5PPbQSYTpAns4ca5DyKob/r9sc7ub5y9pWN0pgOTRJgDcA
	9A4vpXor+JK2dW8oqKbpqdB5EcoCKfWIaWp/0lh4eBcjgwTMSzcIS0y0I/41RnD6Eus87mslrMc
	Zh/EM5V8fCjQLkPip+yC7pgkWR/qPFzcxd85biAGvLyvjufrkfpoFMRS83IV7ZFmmnllC/6+Bvl
	h/NAraCDNcycWNjUGLMnIUb1zcxwLd65sZYqrNq5kZDQWCltM3/36xQ5cY5koLgIM44xI1HcXFH
	WpUJvmaiplHKk9DYGCibC5vu17dyUzKd18HCg
X-Received: by 2002:a05:6512:33d3:b0:5c3:9d88:4741 with SMTP id
 2adb3069b0e04-5c39d88481cmr1475294e87.54.1796709749518; Mon, 07 Dec 2026
 22:02:29 -0800 (PST)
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
 <20261201053711.8090-8-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244915@kernel.org>
In-Reply-To: <sashiko-outbox-244915@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:02:16 -0800
X-Gm-Features: Aa3M54prt--IRI1tJFbsOPW3Iy5kJOmQERWoG3fr98BxEoC7QvlZS2ISnLdNX_g
Message-ID: <CACpmpocUQNdPt4UpFBVLEG0PEAOxQ-stUpg34qRfnvZBXKTz6g@mail.gmail.com>
Subject: Re: [PATCH v5 7/9] mm: zswap: Store large folios in batches.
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
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: zswap: signedness mismatch in min() in zswap_store() on
>   32-bit
> --
>
> commit 33d59deafe5bd8836dd31d0cfe74c0ce9f35c05c
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Store large folios in batches.
>
> This commit replaces single-page stores in zswap with batched stores of u=
p
> to ZSWAP_MAX_BATCH_SIZE pages, allocating per-CPU destination buffers and
> slab entries in batches.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index c0c00696599b1..acfb29f3404b8 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -85,6 +85,9 @@ static bool zswap_pool_reached_full;
> >
> >  #define ZSWAP_PARAM_UNSET ""
> >
> > +/* Limit the batch size to limit per-CPU memory usage for dst buffers.=
 */
> > +#define ZSWAP_MAX_BATCH_SIZE 4U
> > +
> >  static int zswap_setup(void);
>
> [ ... ]
>
> > @@ -1620,10 +1728,14 @@ bool zswap_store(struct folio *folio)
> >       swp_entry_t swp =3D folio->swap;
> >       struct obj_cgroup *objcg =3D NULL;
> >       struct mem_cgroup *memcg =3D NULL;
> > -     struct zswap_pool *pool;
> > +     int nid =3D folio_nid(folio);
> >       bool ret =3D false;
> > -     bool wb_enabled;
> > -     long index;
> > +     struct zswap_pool *pool;
> > +     long start, end;
> > +     struct zswap_store_context zc =3D {
> > +             .folio =3D folio,
> > +             .nid =3D nid,
> > +     };
>
> [ ... ]
>
> > @@ -1658,11 +1770,22 @@ bool zswap_store(struct folio *folio)
> >       }
> >
> >       rcu_read_lock();
> > -     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     zc.wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(=
folio));
> >       rcu_read_unlock();
> >
> > -     for (index =3D 0; index < nr_pages; ++index) {
> > -             if (!zswap_store_page(folio, index, objcg, pool, wb_enabl=
ed))
> > +     /*
> > +      * For batching and non-batching compressors, store the folio in
> > +      * batches of ZSWAP_MAX_BATCH_SIZE, where the pages in the batch
> > +      * are compressed in batches of the compressor's batch_size. This=
 gives
> > +      * better performance than invoking zswap_store_pages() per-page,
> > +      * due to cache locality of working set structures.
> > +      */
> > +     for (start =3D 0; start < nr_pages; start +=3D ZSWAP_MAX_BATCH_SI=
ZE) {
> > +             end =3D min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
>
> [Severity: Low]
> Can min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages) fail to build on 32-bit
> architectures?
>
> Because ZSWAP_MAX_BATCH_SIZE is unsigned int (4U) while start and nr_page=
s
> are signed long, start + ZSWAP_MAX_BATCH_SIZE promotes to unsigned long o=
n
> 32-bit builds, mixing unsigned long and signed long in min() and triggeri=
ng
> its signedness BUILD_BUG_ON_MSG when the compiler does not fold nr_pages =
>=3D 0.
> Dropping the U suffix on ZSWAP_MAX_BATCH_SIZE (or using unsigned types fo=
r
> start, end, and nr_pages) avoids the mismatch.

Addressed in v6 by using unsigned types for start, end and nr_pages. Thanks=
!


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.80=
90-1-kanchanapsridhar2026@gmail.com?part=3D7
