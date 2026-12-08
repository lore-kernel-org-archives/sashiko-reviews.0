Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710128;
	b=IrULOD2WDGh6YXoCN+i8o1xDakIiE4SP4RSmdDt5gWfZRbICc46/B668KJWPXhlt5nHL
	 SRKkVoNeq2fSDgjC6iZO5RwrOb0YTS8a4Lb7PTpRq85oHXk5u/nv581w8Ul8XWkXKShCS
	 T/+QzqRbsLpLOmxCe41RxxwbIE5HA2qCIDOUH08lnoZ+XSyIRq7tMreU/5GHSC1twekMY
	 TpimlvLSN6xBX7SSXaHI4EfNORvewiXNekxH9aFq/nstY5Cf1N73izh1ucNJpY3iHLCTl
	 HY3ISytKYEjahPIGEfIOBQY0//rS9Q3Dw3XDio1f44qNNf26m5OMD9XwkaHM4m2wiZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
	b=ZLdaGKNmvrI14p/3Zcp/BlGjqp2Te2SQ1Jry9MljJHI1OjPf5pXiZYRQ9bta6LqxQ5Zo
	 QEvssPf2dAzKVAIWBNMPBkWVyZeWGZUfKieyl5vaNH2R/c6MZv68dot7i81jZPFjsQScu
	 44jb4OqejsNwvuDmIYxmsxucVwy38/PK5w6/miR187jJ9yxjxDjVoV5QOmInBmGcva3nL
	 sTGrjh0SLPm/xQlsu16FQusQXIkjYctPYxn2WaZXF3ap5N34JHYwo761mSeIxvd9yUkmx
	 Gv+P4gRPU5UG2J9LqmNswbkO9o1X+JreSeTFvL2P81Wc+wQM0pD147tuAzUo2V61x2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUbTyg0g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521FD606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 06:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUbTyg0g
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso3276952e87.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 22:08:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710126; cv=none;
        d=google.com; s=arc-20260327;
        b=AxiayF07+k+NDm1VpN8zbUYTrAmX2AUr5RbCKsV8OBZUGMIzv1gH6LCMPJy6IYVuOm
         /0j4yOhvSP7eQrmcua3tGYxjUp9F6REMOVqvRdOdqeVXvbLI+PREi8EsmiwWxWM91rrF
         3f16Gcj7YLNPf4T/x2AzDqjVuwdLlpBXE4NFoshK/LN8zQdd6W6SOA9ArZOZgFzh7NHD
         GgNbVe3eMkwJodQsLF3dEJuUQH5e0u3uhUBChvyCZsAec6seabXAfBP7OF5r2SPDQXRZ
         BbSwXowUyAW+6joNqM6hVnCVqe+8k8F4ZqjsVCkfSqA7hy/ka/9NciW1hvLlFYOopMO8
         Zaew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
        fh=0DAlZHFkkTVFo9wHX0cUQt25ApAAZ4UOwT8kMI3+TBs=;
        b=sSDnKmE0NjIkLqTE2Xjs/jTOwu8FtN+wOIphHcQPWbqseJ9PGzmeKE6iM1qlRSwLZx
         pCSEdYWRo2Xxx08S1FnWk8SCS/SWfRS1RJQ0tpRxyHvHEvWuYjIlbM3O98VK/3I9Jx0G
         sccrfQtA/u+nr2wVV0mNj7SLVQjEGIZgfUrmxVt/I9sSUWiepyY4b6FODzv8PMfdKgkG
         nLnMVHEviV8P91tFFxZM19tT0EDJJOhJR1cXrKiqyzcP/g62xopYdhrYGgMQ3Z+AOgIT
         5kGFZae/RKMf+IFFR6PYA3nWGw7cMrCFqny138wC7PVrD+ldny59b3mzuLPr5whqOllg
         AXdg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710126; x=1797314926; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
        b=qUbTyg0g+Mzqhp6ZdZW6ZHUx3kYJOj9DAx3+9TKdpJ3wBgzprSwBQcKNVwTxHM41HJ
         FeZyuXo34iJQjlkOLRhPS9f8UXY8YWwrk2Q/AdWdj2GYeaDQK+TjGpr6pqBMpVWTWRI1
         1P58EGmiX7gdXO4F/ATVZEoLQjQI89/15nyzF8/6zGb+Qmqv09P8FdK/fc7qLWSf3h0M
         EwiQdvwR3h0UdHR6SkvliltPRfjXqyFRmqubdOqOjpC3Y/lZ4HmqvP/9Ui6GcNqUqOvz
         kiAIj9b0VrgRxigyq7HueBBVsOehkpAZmqmtCNcmfCip+PtZi2bwiofGZMSyFX+4zCix
         hKMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710126; x=1797314926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
        b=AmqKh/wMrjHJyFf3wd8dwPr8hP2m1UZ8LnNvINE0BGvSU9OXCvCvYVtolGuXTuBu1p
         eFrZ9iBcDy9WmeQhMUsvEkp2ahImfoxu1iN8DLMulr3ZSDg+NQg5waBYw3SyBH92YgjL
         sBHhbrNAdHL7yey5c2HPDa3ZLU8nivl09bZO5bLRYPojRvtjuUY/en2S/Oc8rF9UFAlM
         9QChjli/+OMHDEeuKrfVKNv4UKnx5GINQpJcBB1Z0YnzqDOtK0y0jZL7lDkek5BDVyDF
         OCYg+xZ4LUEM1EmYHtqYrx4Ud3/ivpFrWRGR6wvzCs2ESp4z345ZSH4u/7Ve3Q1BUoEy
         4rLw==
X-Gm-Message-State: AB4q+uHspZVs1G5/DbVNiVBHIDUPk/6xXSX0JJFSoU24Jzc583j3a7gX
	GZ9IODDGyFufZ70RG4GdsWX7e2PftO/aP15nk/Om/qEQAjGp4Y78XjxLlqgICnEbLMbziHy786i
	e8d8Jhe0jlvJR9jyFektmfMpDfbVmY/A=
X-Gm-Gg: AZFdTZeXbLChRovtjdAToogfldTv2qpNAdpGAFiQTkxIQvvTuGC2wjYOQouVfGZ8nmf
	C9x1DFiyK22EjoQqXkyZz7WkPWiN13gWAD1gc2IsC4/JGAsRNwLdXI7yc2kA8olUpCmzPlbplAe
	O/VDTfEkH9Yc9T95IZDzFDtTIVgl2UUFfAYJJGzBkQD0LhuQGLaOyrMLLkjpPAtJa25Ac7nj5o6
	d79C6wZw24GHEm7DX2eQyRZyA2z5Xb4EOS39er8O1chSuKKRxtCWe2h/ZlaD2DmswAkpBX+XbLE
	KRuj+mgDs61XSx0lcZCXxhwZKbeVF2Nxx1+FgcDKUwXwEXR0NiARADKKAAHbV7A1+U2Mssln8rb
	MvYvDXfZxp+OCEzX88cmc81nRAqVF42SNfgIPtEzu/qMQ3JVMbz81HwJn9w==
X-Received: by 2002:a05:6512:1592:b0:5c3:ab61:26e6 with SMTP id
 2adb3069b0e04-5c3ab612837mr281839e87.7.1796710126302; Mon, 07 Dec 2026
 22:08:46 -0800 (PST)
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
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244913@kernel.org>
 <axb7o1aDp4TF2JvF@google.com>
In-Reply-To: <axb7o1aDp4TF2JvF@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:08:34 -0800
X-Gm-Features: Aa3M54rBH_2u0R9rtwmQomggdlI711EA1huC4GKVXSBk58jK_hFZfhaKyer_5q8
Message-ID: <CACpmpof1PBzZ61v3-seVbY2juFdVHYoyOwoXCbEarpAma91PPw@mail.gmail.com>
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the zswap_entry.
To: Yosry Ahmed <yosry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:32=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Wed, Dec 02, 2026 at 05:38:35AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mm: zswap: shrink_memcg() skips non-N_NORMAL_MEMORY nodes in
> >   zswap_list_lru
> > --
> >
> > commit 3dca6b735f1c7e1dee1dc2d9901ad7cbacbdefc6
> > Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> >
> > mm: zswap: Store the folio's node id in the zswap_entry.
> >
> > This commit stores the folio's NUMA node ID in struct zswap_entry for
> > list_lru indexing and makes zswap_entry slab allocations node-agnostic.
> >
> > > diff --git a/mm/zswap.c b/mm/zswap.c
> > > index 9ee20b576eff8..cdca497ef8dbb 100644
> > > --- a/mm/zswap.c
> > > +++ b/mm/zswap.c
> > [ ... ]
> > > @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *v=
al,
> > >  * lru functions
> > >  **********************************/
> > >
> > > -static inline int entry_to_nid(struct zswap_entry *entry)
> > > -{
> > > -   return page_to_nid(virt_to_page(entry));
> > > -}
> > > -
> > >  static void zswap_lru_add(struct zswap_entry *entry)
> > >  {
> > > -   int nid =3D entry_to_nid(entry);
> > >     struct mem_cgroup *memcg;
> > >
> > >     /*
> > > @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *e=
ntry)
> > >     rcu_read_lock();
> > >     memcg =3D obj_cgroup_memcg(entry->objcg);
> > >     /* will always succeed */
> > > -   list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> > > +   list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> > >     rcu_read_unlock();
> > >  }
> > [ ... ]
> > > @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *fol=
io, long index,
> > >  {
> > >     swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> > >     struct zswap_entry *entry, *old;
> > > +   int nid =3D folio_nid(folio);
> > >
> > >     /* allocate entry */
> > > -   entry =3D zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> > > +   entry =3D zswap_entry_cache_alloc(GFP_KERNEL);
> > >     if (!entry) {
> > >             zswap_reject_kmemcache_fail++;
> > >             return false;
> > > @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *foli=
o, long index,
> > >      * to an unrelated live pool.
> > >      */
> > >     entry->pool_idx =3D pool->idx;
> > > +   entry->nid =3D nid;
> >
> > [Severity: Medium]
> > Can shrink_memcg() miss zswap entries queued on nodes without normal
> > memory?
> >
> > Previously, entry_to_nid() derived the list_lru node ID from the
> > GFP_KERNEL slab page backing struct zswap_entry, so entries were always
> > queued on a node in N_NORMAL_MEMORY.  Now entry->nid is set to
> > folio_nid(folio), which for movable user folios can be a node in N_MEMO=
RY
> > that has only ZONE_MOVABLE (such as a CXL memory-tier node or hotplugge=
d
> > movable node) and is not in N_NORMAL_MEMORY.
> >
> > However, shrink_memcg() only walks N_NORMAL_MEMORY nodes:
> >
> > mm/zswap.c:shrink_memcg() {
> >     ...
> >       for_each_node_state(nid, N_NORMAL_MEMORY) {
> >               unsigned long nr_to_walk =3D SWAP_CLUSTER_MAX;
> >
> >               shrunk +=3D list_lru_walk_one(&zswap_list_lru, nid, memcg=
,
> >                                           &shrink_memcg_cb, &ctl, &nr_t=
o_walk);
> >               scanned +=3D SWAP_CLUSTER_MAX - nr_to_walk;
> >       }
> >     ...
> > }
> >
> > As a result, both per-memcg and global zswap pool limit reclaim in
> > shrink_memcg() will skip entries originating from non-N_NORMAL_MEMORY
> > nodes.  Should shrink_memcg() iterate over N_MEMORY instead?
>
> Can you please look into this and insert a patch before this one to fix
> it if needed?

Actually, Nhat has already given his Acked-by for this patch :)
I think it would be best to address subsequent optimizations as
separate patches.
