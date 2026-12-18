Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586238;
	b=ti1PJs3DmDqsA3qsCVKRXvMpukNj9hidloP03/lvEAyghZE4vYPW8QAjFURpBDnpiv3y
	 7OIZvKKHBmU7ATMNZb3OBwo/4H0wka3vUrqJ7YBd62UoOh5Db4auxfmRsmDxHCqwpNinx
	 lN+euWhohv8RmAYoOVSavjJVyuifQi8ps6ib9NrxhN3AmKe1PEjyHMA5nu8D3r+djqQbm
	 2+yU6gl4ocfBbTMV2vGOb/9U06RE+cPu4s0QwzdGVVLgznxJkXZziM8Vbiqy1xg27TrRQ
	 fT2wcW1WdisQIF0VrUtuBIg/4YbakvXy5Vv7EeaUnR2aHxSM40vWIAQydX6mqQky/AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3urz6BvLKhs9Es2AWqscEVDDvnek9XyaxJ+VLyqXsJQ=;
	b=wjlA6EKATGfZoFFRiaEChUGU2SO9pPayxxGoAIBCKs5HHOxGGrNREfsyn3izuL0UIrm3
	 0pAd3R+Rpx6rf2jdgPXcNngZBvZFfOTq4sPRu+UV9MO7DcuGbmHhAZ7u6Wu+pxj3dgspS
	 nmGjE1jtV9cfcSOORoB4pXgJG1yBXHxl3hDR8HlpIUJ5EYAjXTKo8f35mEXo3twXZ/ckq
	 AuximBS1He35uDF++YwJ668fp9A6Fivc0pbFAa9prhovPrxo6MyCLiPq1wKeAQmlFfvUb
	 sw1DQdR7UpEhSJNOZsjwwgz2ubV/iVy0bO/LcOurq6enfkpj4tV1OfWhSHr3smaQh9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LK+EoLKN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BAF606A69F
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 09:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BAF606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LK+EoLKN
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56ac34384bso228170466b.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:30:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586237; cv=none;
        d=google.com; s=arc-20260327;
        b=ouyKKBXhvag+nCdcrH+7GBZgH0crKPl/NcNxHYI9m6l4I5AePcbVevPFNAbd5C0GFY
         Q3/AeLNssyYAt8WTvEOd/Rf79VeQlfMVrCu21gYBIjxwqG7HcHt/vg0jRkz286nV8nJo
         yu5+2UmIY4ePTn1I0LRCBrwKVz3PfSCgjm6+ERcLVnkVU7lZhJNprYQXWCTzgelsEDMa
         4M2986B1MV6kzJURAXqGe1ePHyGDGVZ1mTvKl9TtDgTF4osFYSa6ZH/mmD3Ch7a6n2N+
         hQjcC831p/nxXKwdBx43TaBxrh0l/8N2cF/ma5qSFbADMeMujCw/p2P5I8uqZu1tgz2b
         VJlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3urz6BvLKhs9Es2AWqscEVDDvnek9XyaxJ+VLyqXsJQ=;
        fh=7lqQcz6y0EDsM1HyHbHmqra/gUr01WQ3al67POPqCxs=;
        b=EKY+UnNFqx09jOBR2LFZxufYDHxm02wlWHtXDgJ8NlemqpC3cFTayWqFen6w80LcF6
         AulSe5wGKYttcToH3aq8znQKTMjAn1QGAptWj9zb/tkTi/Bxb5LiBheIro9LUo/C7s7J
         wQlYh6z4QaYjABDSZrkluZZdo2Ha2GrhofVqB/KDswgqx0oRyxbGWvimXZmsqqEQo8I6
         2+P0hcdtf34BInNFwpifiGnOMRLADrkV4KPSqu+JE1Sd1KGIm1KWw2UkxnnDSV6DjC1w
         ehbCP/OVxZ1SlRq6bXOLdKTy5lCOQccjP5N3VFX9DGB4ZrIleA03b+UBzF2KtcRAKB4E
         szfw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797586237; x=1798191037; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3urz6BvLKhs9Es2AWqscEVDDvnek9XyaxJ+VLyqXsJQ=;
        b=LK+EoLKNJlXJAHZUlBRrE+VUolNw9HEVslg4ezAWYFI/YeU35WNaha2KkW03JIl+NM
         ZG53cN/Ryzkm/hm15EKX1KZ90G2rwZMzzpp3ZH2u5ZceDZ2MqI+Sc3Vmth6reqGceWsy
         bbVGOjcbNlwQKdweECCwMGIlCLRteQc0668sd21vVS9gqISQzwAQioMzJdLgKY3uIFUM
         86BZwCb2WIWsdmx3AyGFWC3DLZ6q0vhXNkMyjb9SLCFO20UGNk9f5mBC8xJDIHHlL/Gz
         l5cLqDyLPxaY2N54VxYSm1+xo0Mw37NUY0Ia74lowLNejCbLgI0SBcRo3CEpXRpbw885
         eiKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586237; x=1798191037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3urz6BvLKhs9Es2AWqscEVDDvnek9XyaxJ+VLyqXsJQ=;
        b=uexS5LX5CUXB58UTklv+81BtF/r62XIfOje549z//rtvv2rfPqNCeSqRNjzHEL52iR
         J7/fKhTEog9Oli5mzrm566hR+uql+eWPkTwFr7uGsOOjebcWnKr44OEHp8dGgdU9UyyP
         QV2n68s1x8FisneVRqCu5LihfM9Xy8ak92IVFqYr4DrjjAckgczCyav4AVdXroALgPjJ
         Dl5htcaMXh+548pyUeuPuoDgC4y+4CD1lfTV6DAPUlZv7866YfMR3V8oOXZTVv+fWyWP
         UPrCFnBn7tyCJ+MCuUHXQJGR8fcYjl6GbejetE+BDL/SBfXuaaNBfjYGFV9aJpWhXsQA
         qHcQ==
X-Gm-Message-State: AB4q+uGFT6z+LvWRuYk9G0mbKt3QlhsHbCWXAT3/IsQjbNjLfaAnlZx3
	FQzDw0xF05yp1Dxjs53gSZGu6rJICU0cCTU9sE/fmpo6ofwXEl05GSSzLz6VKp9wUmtHhtDNhXb
	5jxXZ5pMLWZVDDP3xHpYeMq4UIg9jN56qlC00bI3FQw==
X-Gm-Gg: AZFdTZdebcqQzrvCoa1veJSiettcqf5zS/j/x5RG4h/6azU62igwf5LNW8K3b1UFoo6
	M9s13XriM78LGZbKkA0Dfl9qfxRlGNPtXiDjzvWGVkC6ZVDb5MEDX89Bc2tcxA31fyEs/0s9D+u
	PkeXTh+3hDfJ0lhQX1qoeg7TGQ5OrOA3C6HAu5iJ/SAkGQIc+WWC0XU1bHor3RqWzhECOm/dU6A
	3ncUlJ+nhl8wXrEXogdccUrwSrRHKroyvHE8N0EEYMYDs7cYEz5wMRecN8prPTs+yHUi2oea+6c
	RQVFD8bPVNb7WHVkcHz3Qg+ZlXCNTUzaxIBEONUIg5u+XMCoi2QD28pZrsKxgVn6K+440z1SdOq
	xnHh/AT3ie+nXkb/IWzPgJkr8+44btt4uUYc1sSpWHV5ONMEBOJTHll6N3Q==
X-Received: by 2002:a17:907:3e0b:b0:c55:7123:77e3 with SMTP id
 a640c23a62f3a-c56a35bcea6mr339281266b.22.1797586236452; Fri, 18 Dec 2026
 01:30:36 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218083232.251194-1-r772577952@gmail.com> <20261218083232.251194-2-r772577952@gmail.com>
 <sashiko-outbox-277025@kernel.org>
In-Reply-To: <sashiko-outbox-277025@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Fri, 18 Dec 2026 17:29:58 +0800
X-Gm-Features: Aa3M54qnnkfcOcKfWkeQHGxUhanJE4kdwUndd7vLL3IJB-7I8Rnefh2E6yD69Jo
Message-ID: <CANypQFYd+-NwXwVDGTVYhLJYTn=xxc7QhC5JR5+Efoyjs+XMKQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] gfs2: avoid infinite retry on inode hash collision
 in gfs2_create_inode
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=91=
=A8=E4=BA=94 16:45=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] gfs2: gfs2_inode_in_cache() TOCTOU and I_NEW skip leave -EBUSY
>   livelock
> --
>
> commit 1cf564744ec675f64e3808b30ba0dea662fc016c
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
>
> This commit checks the inode cache with find_inode_rcu() in
> gfs2_alloc_blocks() before allocating a dinode block, yields with
> cond_resched() on -EBUSY retries in gfs2_create_inode(), and defers
> canceling delete work and setting gl_no_formal_ino until
> insert_inode_locked4() succeeds.
>
> > diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> > index 75fb1a0c91425..b8a06007e62e4 100644
> > --- a/fs/gfs2/inode.c
> > +++ b/fs/gfs2/inode.c
>
> [ ... ]
>
> > @@ -845,16 +846,19 @@ static int gfs2_create_inode(struct inode *dir, s=
truct dentry *dentry,
> >       error =3D gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_iopen_glops, C=
REATE, &io_gl);
> >       if (error)
> >               goto fail_dealloc_inode;
> > -     gfs2_cancel_delete_work(io_gl);
> > -     io_gl->gl_no_formal_ino =3D ip->i_no_formal_ino;
> >
> >  retry:
> >       error =3D insert_inode_locked4(inode, ip->i_no_addr, iget_test, &=
ip->i_no_addr);
> > -     if (error =3D=3D -EBUSY)
> > +     if (error =3D=3D -EBUSY) {
> > +             cond_resched();
> >               goto retry;
> > +     }
> >       if (error)
> >               goto fail_gunlock2;
> >
> > +     gfs2_cancel_delete_work(io_gl);
> > +     io_gl->gl_no_formal_ino =3D ip->i_no_formal_ino;
> > +
> >       error =3D gfs2_glock_nq_init(io_gl, LM_ST_SHARED, GL_EXACT | GL_N=
OPID,
> >                                  &ip->i_iopen_gh);
> >       if (error)
> > diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
> > index 3ac751eea0550..0aed7f614d0ba 100644
> > --- a/fs/gfs2/rgrp.c
> > +++ b/fs/gfs2/rgrp.c
>
> [ ... ]
>
> > @@ -2410,6 +2411,33 @@ static void gfs2_set_alloc_start(struct gfs2_rbm=
 *rbm,
> >       }
> >  }
> >
> > +static int gfs2_inode_in_cache_test(struct inode *inode, void *data)
> > +{
> > +     u64 no_addr =3D *(u64 *)data;
> > +     bool live;
> > +
> > +     if (GFS2_I(inode)->i_no_addr !=3D no_addr)
> > +             return 0;
> > +
> > +     spin_lock(&inode->i_lock);
> > +     live =3D !inode_unhashed(inode) &&
> > +            !(inode_state_read(inode) &
> > +              (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE));
> > +     spin_unlock(&inode->i_lock);
> > +     return live;
> > +}
> > +
> > +static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
> > +{
> > +     bool found;
> > +
> > +     rcu_read_lock();
> > +     found =3D find_inode_rcu(sb, no_addr, gfs2_inode_in_cache_test,
> > +                            &no_addr) !=3D NULL;
> > +     rcu_read_unlock();
> > +     return found;
> > +}
> > +
> >  /**
> >   * gfs2_alloc_blocks - Allocate one or more blocks of data and/or a di=
node
> >   * @ip: the inode to allocate the block for
> > @@ -2451,8 +2479,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64=
 *bn, unsigned int *nblocks,
> >               goto rgrp_error;
> >       }
> >
> > -     gfs2_alloc_extent(&rbm, dinode, nblocks);
> >       block =3D gfs2_rbm_to_block(&rbm);
> > +     if (dinode && gfs2_inode_in_cache(sdp->sd_vfs, block)) {
> > +             fs_warn(sdp, "dinode block %llu already in inode cache\n"=
,
> > +                     (unsigned long long)block);
> > +             goto rgrp_error;
> > +     }
> > +
> > +     gfs2_alloc_extent(&rbm, dinode, nblocks);
> >       rbm.rgd->rd_last_alloc =3D block - rbm.rgd->rd_data0;
> >       if (!dinode) {
> >               ip->i_goal =3D block + *nblocks - 1;
>
> [Severity: High]
> Can gfs2_create_inode() still livelock on -EBUSY despite the pre-allocati=
on
> gfs2_inode_in_cache() check?
>
> alloc_dinode() marks the block GFS2_BLKST_DINODE and drops the resource
> group glock in gfs2_inplace_release() before gfs2_create_inode() calls
> insert_inode_locked4().  On a corrupt image where an uncached dinode bloc=
k
> is marked free, a concurrent lookup can hash a live inode in that window:
>
> CPU0                                 CPU1
> gfs2_create_inode()
>   alloc_dinode()
>     gfs2_alloc_blocks()
>       gfs2_inode_in_cache() -> false
>       gfs2_alloc_extent()
>     gfs2_inplace_release()
>                                      gfs2_dir_search()
>                                        gfs2_inode_lookup()
>                                          unlock_new_inode()
>   insert_inode_locked4() -> -EBUSY
>   cond_resched(); goto retry;        <-- spins forever
>
> gfs2_inode_in_cache_test() also skips inodes with I_NEW set, so a lookup
> already in progress passes the check and then unlocks a live inode before
> insert_inode_locked4() runs.
>
> Even on a healthy NFS-exported filesystem, a stale filehandle lookup via
> gfs2_get_dentry() -> gfs2_lookup_by_inum() can race after alloc_dinode()
> sets GFS2_BLKST_DINODE and before init_dinode() overwrites the old dinode=
.
>
> Because the retry loop in gfs2_create_inode() remains unbounded, any live
> collision spins forever while holding inode_lock(dir) and the exclusive
> directory glock, hanging all operations on the parent directory; each ret=
ry
> also refreshes I_REFERENCED and cond_resched() hides soft-lockup warnings=
.
>
> Since inode_insert5() already waits on I_NEW and retries internally when =
a
> failing lookup unhashes the inode (and find_inode() waits on I_FREEING |
> I_WILL_FREE), handling a persistent -EBUSY directly in gfs2_create_inode(=
)
> without deallocating the colliding block would avoid the livelock.
>

As noted on v3, v2 tried inspecting and bounding -EBUSY retries inside
gfs2_create_inode() after alloc_dinode(), which may lead to
false-positive withdraws. I think keeping the current approach is
appropriate.
