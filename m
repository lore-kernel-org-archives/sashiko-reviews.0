Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613413;
	b=f8E07ThJZnD36dYHen9P3fx7PBpNJMOcXeZqGhICW8L+lc938Yz01CDdVUrN9pE3dm5+
	 Fii51zB/nuFhtn+ilnGADCPtCr7G2Fyty+PZfq+nitCH52bpBF0L7b9vEi0Ugreb4UgKr
	 N+UZs8KvVFZQbQhsaPrwKr/OPuN/TMlXIRx7I4BtMS3EU9c6Y9dSgvd/BjNU/1jJb5WyK
	 qe1h81DCoQpzjTONctTld6yTuthyYeoct81Yg/YE+39TU09Ip1CtQtjzwr/OGeB+PMU6h
	 UHDGl7QSvX8kfravog/S/XwY4XbM8bvjAUMsqwg+oLB/zPiOlVVxLcCGu5y4eyb/grQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=j1ig5bnoaO3FVW9vasvp2FAawLvK2+0KCpo+yIfXlXo=;
	b=QugH0Ny10xI8FxguRwD7yQLnk3TWcpM4IOkjJn4a60LZdyJxcWYtfxcJZ1daEr/f3Zli
	 u9dwJmyWgy1bZiOMEm4HSw41/vJZyfYPgiCjaSJnwOsHJqjWin54cfN+mY2+r/+mnA4Pk
	 TMTXAxBS7CmbZ5vNAfirIISK4XRPzhwLojlKGiiuviV6OI8JFyMCRki0vbV9J9kAjzXZa
	 wo5mDEmXifkxHp0LxaMqFpC5jJpjwUoptxLlzXj55mFX3EZnWpKkiA6lKj9+xSftCZUOM
	 pp27GAsgnjc0hkmftyH5lphJ9cRlM/vlVCVE3i4d3z3jKBAUuFxCqf7JqJJGPyxiS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZmKsEY/L";
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5C1606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 03:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A5C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZmKsEY/L
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0329e57eeso27561235ad.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 19:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613412; x=1797218212; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j1ig5bnoaO3FVW9vasvp2FAawLvK2+0KCpo+yIfXlXo=;
        b=ZmKsEY/LUIBFG0LqwThYf/mHm+s6sVKSdeTy4wl6BNbl3pWasIgnC7VauML9Y8nO0s
         OwAr5mzHPvtUedLubKNJd/mVKmX/vsMAd9pSYhK1l9TBLObKNyrGb3VdNJKsXuwzKdX3
         2dwmIaqR1g3HFm52z55+O1lkdHpQ34EocfKWYUA5Kj6IAHN9Ee1jEE8h9ONFJfpET3wf
         FFjt+FgYw7L1IwFGTcC53cdmEXK3xvaG4TRLo3uuVw6YafnEsAKbsrwrTDCnFcb3frfO
         jYZyCdU/NJ2Fra2XUGdkO8y1CLoxZi05vXxztLehqB0QEHFN1iNNQdaSBESqYleLTbkY
         SbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613412; x=1797218212;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1ig5bnoaO3FVW9vasvp2FAawLvK2+0KCpo+yIfXlXo=;
        b=Qnc0nsncX5lS6+0+zJ1cGIyx0szYfu3cYUdjDcDhfB6yMPessn/Qo+DaUqh5HK2OyI
         VNnqNhYHiOy/Rc26KMkwQbATMBx3mkUA93bszv73GFvOSXr9h5H0jCgYkQ79lu9UzI3E
         H2D19zk6aPxyS3pi/RPemgSzh6YOtJIHn7jyVZ3ROuJBL4mDx8pbfIN9kJ38BZ+fZ7nH
         BFkvZfpOSx3JDd9WHZeme/zGoZObncDAhbgIDv9sYubOWILCnl+uAWt97c/VAcU98B/P
         nTiMgBud9Sskz6VxnENv+wrSWzjcpIkoBNiBAw9omy9s+jE1LgMk2GuqMX6EuVRenuDB
         D0Iw==
X-Gm-Message-State: AB4q+uHRJSHdbiBD3B4Qds8CohY0SAyF3rOyo9hR0wfZxHeIr0QFiMDn
	RzRDoNkvEtWVODV0kZwg+V6FTa0s4VWIQFmPlOswzuLY8W3j7ILn/XgLbJRu1Onw+qpGb0JPAc0
	T8auuCyQxuuEbevMTOaqs56xiWD7bfM9FdAL9m7RMs9tuw1ho10BQ8b75mUoNQbXuiEqHzbbSIp
	kScLs75pgHT1YyhFYJDMHWk2wVAHfM80pEg7MM50c3tnj4ZVCJ
X-Received: from plcq14.prod.google.com ([2002:a17:902:e30e:b0:2f0:3bd4:1112])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1109:b0:2e5:c563:c0dc
 with SMTP id d9443c01a7336-2f1ba1ca3bcmr108912635ad.42.1796613412131; Sun, 06
 Dec 2026 19:16:52 -0800 (PST)
Date: Mon, 7 Dec 2026 12:16:51 +0900
In-Reply-To: <sashiko-outbox-251555@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261205125237.2290932-1-kuniyu@google.com> <20261205125237.2290932-5-kuniyu@google.com>
 <sashiko-outbox-251555@kernel.org>
Message-ID: <axYk6E8WkvWLbSh4@google.com>
Subject: Re: [PATCH v2 iwl-next 4/5] page_pool: Allow drivers to unmap DMA
 before returning pages.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 05 Dec 2026 13:15:48 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] page_pool: unordered dma_unmap_cnt increment risks UAF on
>   pool destroy
> - [Medium] page_pool: dma_unmap_cnt shares cacheline on 128B/256B SMP
>   architectures
> --
>=20
> commit 478e1772cca7ebcaee62ee863cf1ca0ac47a1dc8
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>=20
> page_pool: Allow drivers to unmap DMA before returning pages.
>=20
> This commit adds opt-in early DMA unmapping to page_pool so drivers can
> track active DMA mappings and unmap in-flight pages before they are
> returned to the pool.
>=20
> > diff --git a/include/net/page_pool/types.h b/include/net/page_pool/type=
s.h
> > index 5306e34105eb6..89bde9df0872c 100644
> > --- a/include/net/page_pool/types.h
> > +++ b/include/net/page_pool/types.h
>=20
> [ ... ]
>=20
> > @@ -261,6 +263,9 @@ struct page_pool {
> >  		ktime_t detach_time;
> >  		u32 id;
> >  	} user;
> > +
> > +	/* Separated from pages_state_release_cnt by slow/user fields */
> > +	atomic_t dma_unmap_cnt;
> >  };
>=20
> [Severity: Medium]
> Can dma_unmap_cnt still share a cacheline with pages_state_release_cnt on
> architectures with 128-byte or 256-byte cachelines?
>=20
> struct ptr_ring is SMP_CACHE_BYTES-aligned, so mp_priv begins at cachelin=
e
> offset 0.  On 64-bit kernels, pages_state_release_cnt sits at +40 (+32
> without CONFIG_PAGE_POOL_STATS) and dma_unmap_cnt sits at +120 (+112), so
> both share a cacheline on powerpc64 (128B) and s390 (256B).
>=20
> When early DMA unmapping is active, the NAPI CPU updates dma_unmap_cnt in
> page_pool_dma_unmap_netmem() while remote CPUs freeing skbs update
> pages_state_release_cnt in page_pool_return_netmem(), causing cross-CPU
> false sharing.
>=20
> Marking dma_unmap_cnt with ____cacheline_aligned_in_smp would guarantee
> separation across all SMP_CACHE_BYTES values.

Will add ____cacheline_aligned_in_smp.


>=20
> [ ... ]
>=20
> > diff --git a/net/core/page_pool.c b/net/core/page_pool.c
> > index d7c88c0b67e53..cf2afa2952827 100644
> > --- a/net/core/page_pool.c
> > +++ b/net/core/page_pool.c
>=20
> [ ... ]
>=20
> > @@ -752,7 +755,23 @@ static __always_inline void __page_pool_release_ne=
tmem_dma(struct page_pool *poo
> >  	if (!pool->dma_map)
> >  		return;
> > =20
> > -	__page_pool_unmap_netmem_dma(pool, netmem);
> > +	if (static_branch_unlikely(&page_pool_dma_early_unmap) &&
> > +	    pool->dma_unmap) {
> > +		/* Pair with page_pool_dma_unmap_netmem() / releasing CPU
> > +		 * before reading pp_magic in netmem_get_dma_index().
> > +		 */
> > +		smp_acquire__after_ctrl_dep();
> > +
> > +		if (PP_DMA_INDEX_BITS && !netmem_get_dma_index(netmem))
> > +			return;
> > +
> > +		__page_pool_unmap_netmem_dma(pool, netmem);
> > +
> > +		atomic_inc(&pool->dma_unmap_cnt);
> > +	} else {
> > +		__page_pool_unmap_netmem_dma(pool, netmem);
> > +	}
> > +
> >  	page_pool_set_dma_addr_netmem(netmem, 0);
> >  	if (likely(PP_DMA_INDEX_BITS))
> >  		netmem_set_dma_index(netmem, 0);
>=20
> [Severity: Medium]
> Can this unordered atomic_inc(&pool->dma_unmap_cnt) write to freed memory
> when the last page is returned concurrently with pool teardown?

I'll use atomic_inc_return_release() with
smp_acquire__after_ctrl_dep() in page_pool_release() in v3.


>=20
> In page_pool_return_netmem(), __page_pool_release_netmem_dma() increments
> dma_unmap_cnt after xa_cmpxchg() unlocks xa_lock, and the caller then
> updates pages_state_release_cnt with atomic_inc_return_relaxed().  Both
> atomics are unordered and sit on separate cachelines.
>=20
> CPU0 (last page return)           CPU1 (teardown)
> page_pool_return_netmem()
>   __page_pool_release_netmem_dma()
>     atomic_inc(&pool->dma_unmap_cnt)
>       (delayed / reordered)
>   atomic_inc_return_relaxed(
>       &pool->pages_state_release_cnt)
>                                   page_pool_release()
>                                     page_pool_inflight()
>                                       atomic_read(&pages_state_release_cn=
t)
>                                       /* sees inflight =3D=3D 0 */
>                                     __page_pool_destroy(pool)
>                                       kfree(pool)
>     dma_unmap_cnt write commits
>       <-- use-after-free
>=20
> On weakly ordered architectures such as arm64, the pages_state_release_cn=
t
> increment can become visible before atomic_inc(&pool->dma_unmap_cnt)
> completes.
>=20
> Because page_pool_enable_dma_unmap() requires !dma_dev_need_sync(),
> page_pool_scrub() skips synchronize_net().  When another pool still has
> dma_unmap enabled, static_branch_dec() takes the lockless fast path,
> leaving nothing to order the write before kfree(pool).
>=20
> Using release ordering on pages_state_release_cnt (such as
> atomic_inc_return_release()) paired with acquire ordering when
> page_pool_release() observes inflight =3D=3D 0 would close this race.
>=20
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205125237.22=
90932-1-kuniyu@google.com?part=3D4
