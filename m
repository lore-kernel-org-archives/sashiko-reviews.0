Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614796;
	b=ZEW6jTnHVpxqg7hzpPsuU+RsXkpn5HyMeHnzdwhbtCQ4YIALPzkOBIVAqwqmyMNwF1T0
	 /+CMoVmeuNgBadvtqFbVMVJF8YXGzApIuj3+WAaVqry9UijTVUkj5F2TTomcooB1U1247
	 8ibEuzVDXDEEpqgHV+AwGHYPnF4vFV+Cse9PHx74MnsxzTKWbS88fzihL3t24IJ3WPonf
	 4xdTBAdG7GCnduAO1vZ3H8lP4F0CaKOAWWsHF7PM94Yc7lFv5VMEm6T1EFGSjOpQjV3es
	 hAPa5FZzIhPsdJNIb7WllqYgVo45Wcv5aNVTu50ztvskci5UhLGgCbcEbJ7dEo2Ab1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/9emMk3KjsE9OzU8MJm+f6WAbJQqcIk7tWV4lTE5eYQ=;
	b=4gfyCtDX+YIGeWX4Ssj8ApjxiPks3HdBBWRyX+HV9EKgN7Ah1GVkU3+HltGXraz8pn90
	 GRWZ4bj/qVsphxTzwJXhGKPMkBI5cIK1ojr7xsdVfDw2ORZ6ejRTwgAKPQgFEVukqyavc
	 OdFXCjRvaj82zNmV4G4NHirsCqvCrqZZyZ3oJgj0dgbFebe/u3EOF4UFZHL92ikMTRXm2
	 3VAcyTJQbbwNy9MRS7R07mlq1x2A+kpkPFX/dOTrIBw3qwpxodUQg87miX1IHsbdT1RBl
	 tQG507aeu8QgteBovfzA4pkXdqFd8yRYo2WfVctJgyZTHRiQthBG9IhDEyoKgKNt/yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3eXNGa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927FF606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 17:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927FF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3eXNGa1
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c599178442fso30600966b.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 09:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614794; cv=none;
        d=google.com; s=arc-20260327;
        b=n4Xl069swNR0EA7pcVuTtSdxOmW/+NLNW7oiv2izmIgtwxhijy6Rcc/B2hzl9pZxsV
         hsyOSZ63WWicYS6qz1TMnQw8Xjwhy1v67bb82EIdAh3fA3MRZgnhHQzJuCpD8XlnUgT2
         3WTRioZEJHgbJ7Jvd9DEBoL3Wvns/IjZfdLpVYR4AGtIyWFQ1VtfZ1iFU11oIfKXJ+H0
         NghUlFWTMb+N2dW3th95qGjZ+9auQNu2UrLNbXWoXDqMJ/FahguOGBQ6WfAKPV7N5sLM
         pBNjeCUvxRAq+fNY5ivgY87w9cBHyXq9MI/oM9hBA21sHlpypUdqkhgJ/T4sCv0/Gr3C
         j86A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/9emMk3KjsE9OzU8MJm+f6WAbJQqcIk7tWV4lTE5eYQ=;
        fh=7lqQcz6y0EDsM1HyHbHmqra/gUr01WQ3al67POPqCxs=;
        b=SSUMCi5TexHfRXd0u/D9I2cMunuk1tsuw53KzWL1aGGGogqp9paQPSEgw79gJ7v3rx
         7qEGdDgm2ny4V0UbwmSsTyeAofcxXjqnJv21HxMJ8jkcB+d5HYV6zxjVVZVwcBmY8Z7J
         8I21BLw0xP/9lfI2fjLNZnX8GrZkQwQDMAKd8ILx1a6dujkB3hclrPQxDXS1sGG/7t1k
         VZXgXHghtDyIf131P2IWS2YSLRKPOWJEHHOCrgO7FXszv1OXvDIlbSPi9SBeUVdBw8Yj
         5I1Llg0xJIeIef7rRWBy5Jti8KmPMR0wBwIKT9SBazrmidztfHJ7R3ZAtiXpKLSVKl0h
         +QqA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614794; x=1798219594; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/9emMk3KjsE9OzU8MJm+f6WAbJQqcIk7tWV4lTE5eYQ=;
        b=s3eXNGa19aoFNTM5hnA3CLIfxcN3jwevIrBJCa/hRxZ1JxqBteJSR/JFc2dpzV7Cec
         25GDCAIi2MOgsiwIzWeYYIG622x3lg9848Cf6P9QwqOmgeRz/XHPadfnbsUf0lRrq1As
         JnO6uTwjGGxENyq3PJxrKmNobdCNqj1jFEy+WsisudyOS6ww6Z0Ej05OzbvWtD78QGWp
         WiILAoE5g6NjT0/nvWvCVV4ZQM6MakYLKMu3De7MvUNE0GiOs0ZcDFLJv0gIuiQBDajx
         cVJ+8tdMEAKnVvevSMmdSuF5VsWk15vYp/BBws6ggz7/tjA4EyKRrq0VKlyBI9FGEgOj
         CPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614794; x=1798219594;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/9emMk3KjsE9OzU8MJm+f6WAbJQqcIk7tWV4lTE5eYQ=;
        b=pNMexFjZmm/3sLOQAPsbkekBROkceE0pZOnFlISVxHDMCk27sTXgbvJQ2I2frMhuuW
         QLdl9sFHDNKQYWkpAZ6LX81hJ01JyE3pnLmX1lxxtKEZiuTTy5GGDAVwPV+1K0jIZef6
         tx3ijJ1Wis/VKCH81DZPmxw2YPg0foScK/IpBPT9+yjha6L2mEhAzpUcnl9nemdXWHpf
         7zxpAuWhCEQI/Y5pmNLDgMRYhK0eI6OcFdjFvPgxyk5ZilHHoRpdub8Wcfbo4B8NbJIB
         WTxLGxJJDjPip0EOFp2ntK8hzx6urDqgvr+m1m5h/keKKyAZOVaNUKvjcyrMQ63q9OUg
         JVaQ==
X-Gm-Message-State: AB4q+uE2Bsd0yUPB21g3yS/pEk0P8PO/PmlA5y7D/AxVz68Q8GBGIiRu
	VPHyN3wYPoI4TcDEdtHM4xpFBWbc/8NqSFQO72R+8DIDYbNqRkPv/ne4HaJ/giq0YM6NwmGiotf
	zRs+ZD7faUEpPYz7OU2KuCywiTMkL4UN9B/JmsBG8szwx
X-Gm-Gg: AZFdTZcXqw7Y9yHi7CC4hhgfUPfY+ZtzAHXlYjP3J3lSrUq1KXT3WhVsd7UyZNCk2iV
	TmV5EmuvukQMNTW1WMOwFSxhbIv2Hnfmzz2DsojztSNddZ66AqkXelDNxQGQoGQigbsQchZZZXi
	CQ+4ZOOypFonG9yHKRPKzigW0gMqQjA6eYF594Tp3pvy6PKRpNX+wy3LkBDr28wJ7rXmMosWhW4
	/j22zcObUUVrMxxGj2pvVC5w/wRbdX79QQLMiRzPtnNWogr4Hhtj9MicEvs/2fcracFc2bdjzY2
	Hn8nmziBK/bewxTPQNC8OuACxXzNq8UFHUMQhIUTG7bYaEbTowQLmLqbtYGJDgsMgkHHc5cAyFR
	HMzhxrl3ilja2Bqj0q3ZdKOYVma80j9vqqiYW5zzzq6lwOYqHKsVOqMBY5sto
X-Received: by 2002:a17:906:c14c:b0:c46:7645:861 with SMTP id
 a640c23a62f3a-c56a32708admr441992766b.7.1797614793611; Fri, 18 Dec 2026
 09:26:33 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218142648.396382-1-r772577952@gmail.com> <sashiko-outbox-277950@kernel.org>
In-Reply-To: <sashiko-outbox-277950@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sat, 19 Dec 2026 01:25:57 +0800
X-Gm-Features: Aa3M54qYJIxDTptTGiUwVO5PXCjHumxEwqzxpxzO31ue56u9XNwZT8L6UbLA66Y
Message-ID: <CANypQFYDqM-4++0Z8m66u_ux6vaqzQVANYErsGn_GLNKmkv0ZA@mail.gmail.com>
Subject: Re: [PATCH v5] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=91=
=A8=E4=BA=94 22:40=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] gfs2: gfs2_inode_in_cache() TOCTOU and I_NEW skip leave -EBUSY
>   livelock
> - [Low] gfs2: data race on i_no_addr in gfs2_inode_in_cache_test()
> --
>
> commit f0d7c52e3d88a1cf4c0e776e0ee06e2e85b5cb0b
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
>
> This commit adds a lockless inode cache check in gfs2_alloc_blocks() befo=
re
> allocating a dinode block, failing via rgrp_error on a live collision.  I=
t
> also defers gfs2_cancel_delete_work() and gl_no_formal_ino setup until af=
ter
> insert_inode_locked4() succeeds, and adds cond_resched() on -EBUSY retrie=
s.
>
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
>
> [Severity: Low]
> Can the unlocked read of GFS2_I(inode)->i_no_addr race with
> gfs2_create_inode() clearing ip->i_no_addr on error?
>
> find_inode_rcu() walks the hash bucket under rcu_read_lock() without taki=
ng
> inode->i_lock.  On error after insert_inode_locked4(), gfs2_create_inode(=
)
> frees the dinode block and clears ip->i_no_addr without inode->i_lock bef=
ore
> iget_failed() unhashes the inode:
>
> CPU0                           CPU1
> gfs2_create_inode()
>   insert_inode_locked4()
>   ... -> fail_dealloc_inode:
>   gfs2_dinode_dealloc(ip)
>                                gfs2_alloc_blocks()
>                                  find_inode_rcu()
>   ip->i_no_addr =3D 0;               gfs2_inode_in_cache_test()
>                                      GFS2_I(inode)->i_no_addr  <-- data r=
ace
>   iget_failed(inode)
>
> This triggers a KCSAN data race (and a possible torn 64-bit load on 32-bi=
t),
> violating find_inode_rcu()'s requirement to take inode->i_lock and check
> i_state first.  Moving the i_no_addr check after the i_state check under
> inode->i_lock avoids the race, as i_no_addr is immutable once live.
>

Checking i_no_addr before locking matches the existing logic of
iget_test(). I think the current approach is appropriate.

> [ ... ]
>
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
>
> [Severity: High]
> Does this pre-allocation check still leave gfs2_create_inode() vulnerable=
 to
> an infinite -EBUSY livelock?
>
> After gfs2_alloc_extent() marks the block GFS2_BLKST_DINODE, alloc_dinode=
()
> drops the resource group glock before gfs2_create_inode() inserts the ino=
de
> or initializes the dinode.  Even on a healthy NFS-exported filesystem, a
> concurrent filehandle lookup can unlock a live inode in that window:
>
> CPU0                              CPU1
> gfs2_create_inode()
>   alloc_dinode()
>     gfs2_alloc_blocks()
>       gfs2_inode_in_cache() -> 0
>       gfs2_alloc_extent()
>     gfs2_inplace_release()
>                                   gfs2_get_dentry()
>                                     gfs2_lookup_by_inum()
>                                       gfs2_inode_lookup()
>                                         unlock_new_inode()
>   insert_inode_locked4()
>     -> -EBUSY  <-- spins forever
>
> Once the block is marked GFS2_BLKST_DINODE and the LVB has been cleared b=
y
> glock eviction or remount, gfs2_get_dentry() passes gfs2_check_blk_type()=
,
> reads the unzeroed old dinode, and calls unlock_new_inode() before checki=
ng
> no_formal_ino, leaving the inode live on the LRU even on -ESTALE.
>
> On a corrupt bitmap, gfs2_inode_in_cache_test() also skips I_NEW and
> I_CREATING inodes, so an already-hashed concurrent gfs2_inode_lookup() fr=
om
> gfs2_dir_search() passes the check and unlocks a live inode before
> insert_inode_locked4() runs.
>
> gfs2_create_inode() then loops forever on -EBUSY while holding
> inode_lock(dir) and the exclusive directory glock, hanging the parent
> directory and blocking unmount.  cond_resched() hides soft-lockup warning=
s,
> and repeated iput() keeps I_REFERENCED set so the LRU cannot reclaim it.
>
> Since inode_insert5() already waits on I_NEW and retries after
> iget_failed(), gfs2_create_inode() needs to handle a persistent live -EBU=
SY
> collision directly rather than retrying indefinitely.
>

As noted on v3/v4, eliminating the window between alloc_dinode() and
insert_inode_locked4() is out of scope here.
