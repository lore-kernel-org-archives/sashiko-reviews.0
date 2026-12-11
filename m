Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988254;
	b=ZkfaEf5+o8HyJJ14rXcHJTrjxdGCOpu8E7VElN8YCaM0rEfAJUp4KEzKLEe+LVTm4jO2
	 JzUqn4M0V3+l30fL4n0XfLoUOPm2HIEpE/na0utV8yvUc45fTCnpFqsL5lXo7mkbxPBkL
	 8NeLgF0uvxT2upcHva1f03qyhSFdecLnnMA1FLoJTo6uzcx7APlY0f/YhwuPuSVNQpitl
	 MpqJTMGSrhBLPfaVEyGcCrZXYo0mn4xj7fpmTzh54HETQpG2agh0YzmR/ARXzIAbyQ9IF
	 m2MIqD6hR25TKeUVnlL1LC3iPAAvbxTtdQF1KnGek1GeAIdFvPk9fZClruZdm3eJ5ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=rZocj71hfTKsgzSCwUHDUWwuBZ4ogK7Bkc51LkVGNxc=;
	b=qUUb9BTlBX9UGV+CRqJaPYkE9LoNK7b8nb5CTxlOalknIoPIFZbYrX0ZwrMPuDa8wsyv
	 nhUcQOMiF92y4tvkWXAkHTfx8jZD7xpzDQubkjNaF8QKG4mvqv14pL5/IIr16oOxW/bic
	 yUi2IB8+7K9Um3sx1IxAjBbPPshPy8PmKNEkT/M0kZ3G6h+cc1xQsw2NpMgU0PsNbqcMF
	 YTEQHumjy+Zzl7NPsr7bAObAH67+5rs+1e+Ypj0blkPPTVQAPP5/OX98elRgMFPYlb4eb
	 +ltFNEL/2HTLLBYwHAgtI7J3iOdr8cHsl+Os+c9B7OBClMlKcAf8IOxCgors5ftMeMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkcYnRVm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0865606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 11:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkcYnRVm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E601F0092B;
	Fri, 11 Dec 2026 11:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988254;
	bh=rZocj71hfTKsgzSCwUHDUWwuBZ4ogK7Bkc51LkVGNxc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UkcYnRVmMl2uk2TbGAL5aWovVLsRsom2UPKmdheUJKifdI9S8aS0ji8rzldyvTEHo
	 K1VOIOh3ZrSo1C3aZzLHxFb4+lHN6vnBueiueDKnyeRYGZtd48uokr6ZK7ydAejIXk
	 Kddv0QfG+dKw67FJ48QftNDFuyFWwQrnNRv+y9vZ2YgIiLqQSXOe1Ftq9VD7i9WCdb
	 mqcWwTRjAxFEnyzI8/NeTVVKzC22ciNQhkx5buTilPEtsMYiKX5c6bLrKL5ka/npsa
	 e3wyw02ldzRhE1oy7ZM0cFNX/G7jypMTtsYnlKke5R82MTNq5Vfaz8q06eKA8+YAl2
	 F3wVk6K0wIuIg==
Date: Fri, 11 Dec 2026 11:24:12 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
	David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in
 kvrealloc()
Message-ID: <axvcXeRfd-nc5L5U@minisforum>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
 <sashiko-outbox-259224@kernel.org>
 <CABFDxMEYr7P9-X719qrSr00yd==SwhsX3Sp90q1NhJEV4RKRWQ@mail.gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABFDxMEYr7P9-X719qrSr00yd==SwhsX3Sp90q1NhJEV4RKRWQ@mail.gmail.com>

On Thu, Dec 10, 2026 at 03:20:12AM +0900, Sang-Heon Jeon wrote:
> 2026년 12월 10일 (목) 오전 2:02, <sashiko-bot@kernel.org>님이 작성:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mm/slub: kvrealloc_node_align_noprof() drops
> >   kasan_check_byte() guard
> > --
> >
> > commit 5f50febd27e53311ec4acf4542f11bb33db7b899
> > Author: Sang-Heon Jeon <ekffu200098@gmail.com>
> >
> > mm/slub: copy only the requested size in kvrealloc()
> >
> > This commit factors out realloc_orig_size() from __do_krealloc() and
> > uses it in kvrealloc_node_align_noprof() so the fallback path copies
> > only the requested size rather than ksize(p).
> >
> > > diff --git a/mm/slub.c b/mm/slub.c
> > > index 8e6e900fc39ba..187d43372d0c8 100644
> > > --- a/mm/slub.c
> > > +++ b/mm/slub.c
> >
> > [ ... ]
> >
> > > @@ -7272,10 +7284,10 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
> > >               if (!n)
> > >                       return NULL;
> > >
> > > -             if (p) {
> > > +             if (!ZERO_OR_NULL_PTR(p)) {
> > >                       /* We already know that `p` is not a vmalloc address. */
> > >                       kasan_disable_current();
> > > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> > > +                     memcpy(n, kasan_reset_tag(p), min(size, realloc_orig_size(p, NULL)));
> > >                       kasan_enable_current();
> > >
> > >                       kfree(p);
> >
> > [Severity: Medium]
> > Does replacing ksize(p) with realloc_orig_size(p, NULL) drop the
> > kasan_check_byte(p) guard on this fallback path?
> >
> > When a caller passes a freed or invalid non-vmalloc pointer,
> > __do_krealloc() rejects it via !kasan_check_byte(p) and returns NULL.
> > kvrealloc_node_align_noprof() treats that as an allocation failure and
> > falls back to __kvmalloc_node_noprof(), which can reach this memcpy().
> 
> Right. I'd prefer kvrealloc() to return NULL in that case.
> 26a5ca7a73be ("kasan, mm: fail krealloc on freed objects") explains
> why krealloc() returns NULL, and I don't see why kvrealloc() behaves
> differently. If so, should I make that change into a separate patch?

Yes as a separate patch please.
The change itself makes sense, but not as part of the fix.

As I replied elsewhere I'll take v1 of this.

Let's separate 'factoring out duplicated code' part into a follow-up
as well.

-- 
Cheers,
Harry / Hyeonggon
