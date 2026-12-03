Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796323596;
	b=FdRRSJsx4Y4vjCwzNR12ivnnfIRZJL7kTrS6NOcgmwDE8kFrhrGi+4VV07LMGn2gzMBE
	 oIFh96Me5qzNKL20Fq9pjtxgOx1jD6Xb+5qJuYX/52wyyZrzC/gi28nIIP7B6Ts9MtbID
	 I7aUTONoShJY5m7AHTtZw7tlP17cRzNh5rXDHFXI9J839/iU+7YrHvuTZXEheZaMNcixp
	 Wua5uj6vY4ZlenDWppaG54KPbZ0P0WYui3RZSk30sJVuMvv/DDvMsZT1/5qoVZXoncDRk
	 EpkH3d2haaU6VClaVtoHhhw7UnMn0xs0tyR1nGXkT4xvy8/pBWjHwmfncwSnBs1/BKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2/pBZCsMydxMeNiQnaz4aRWpE1Lqer5teYIAcAoKI+g=;
	b=h8PKVnQGkkxaMggaCUwUb8Prjw7AKmy8m93Pg8TUJ9mbjTy5pGdUK7d5iMkD+k3t5Y9z
	 p+Xn2i4sdsLODFkl3yCaw+UdkJoeXqE3xhNMPQBqiwzALX0oBVeI88BybVyDdYR8csF1G
	 DmblQ8bwC6pi8HtXeVuJs1GKfYVKZEqHqJNuicKMSnEeINyEpoeSDPPGnEDbxy0c4o0ou
	 tiNrfODO5t2rdUzaMvwDdjd4FN//nlgumi2qwwRiwJBW5xxEoFubGx+dMehj6pEHxu4/B
	 xYZkIDQht5xBwUpwcSwb7mglXjQnlcfMnQsKekkIbP0kG1HroDaSyWE6IpvWB3oJxZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BUyhDx4y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3CD606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 18:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BUyhDx4y
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4efdc8c20so642137b3.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 10:46:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796323595; cv=none;
        d=google.com; s=arc-20260327;
        b=adPoFYTaVc2j7JGKCKGRZ6QMcJw87Tco4/+/Dwexr8HBgkKR9tiHIZmuqTdA5MPi/l
         SpYxPuy9S1jm5wNoQDfgAj53XIUuYY6LoJIKrgPIGwI72javT0fQoRUeLzndI33wUhZI
         JQmcVM84bUlPq7CYreyrXx3+MN6F3SJWPcdg5h3HxeR6lf4Mvv/b7Dh00tl2UUOkeweM
         wT1zEaegZzVmWY8NTURp+cQQfQ+M+DUAL/FrA48F0KUKpO7PrVHq1OB1WUi0TYIOlSkS
         ZjZ6XhYniG3NbGv5IUrfdfrk4CB4C7FRQ+gmMedpVS34l44xWod9OjExVMD7G5+OYq7v
         NeVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2/pBZCsMydxMeNiQnaz4aRWpE1Lqer5teYIAcAoKI+g=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=jUWwq/r1+mTp88Dzm+JfUh8TDX1KedrG+BiOs8tDIpovARmn5xbUZgvy7tNi8yZySR
         bmOVG8+CaDZ6IZH8CQyv3166LziEe50Mc82DmI/QyJQJ2a46KzDH8IbcAOLnJbBJpuDk
         K7D4v9zXEE8yqnzYzRw6M3BMpFrB+R+TDPV77Mc57oCmMpmdI9YwJBq0Kjy9639E441R
         QopvIOP/Pi0QpM+SVbfuv4kZ4ef37xQbpUWxo0DgzCtGFMKjG/oRHHBurOMIQOR8MaN+
         4KSCuUI0fA/sYCvPWTO7hgFZ7YqVzWVxRhCoiwVuMUGvtWegaNRjBkRWf/NqLk4U7ISc
         rCiQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323595; x=1796928395; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/pBZCsMydxMeNiQnaz4aRWpE1Lqer5teYIAcAoKI+g=;
        b=BUyhDx4yxa6w9KBO9jWFeq1XnXKoA3g4y4xgL3vSnB7h4n54VGfZZNNaM7C9bi7Gdr
         EoFNVxE8+gB4rI9sjjnBxyHDOLZ5OvVDP4j0shEhzLx/+HBHCfhvp87AfMdCgqwiqyen
         0Ia6K9HlFbyM1+aO4Ze2ksN9FG2eIk1IAWnWXoSOz+egyTGEfxdhdi3JNUbDH0RJSl0U
         ZVjxGoKlABUggXVxx/IrRp7nNoM5LR7nI7ICCbpLmBlYbYcYCvodLxPmJZ0jSE3qBfc/
         Sf4Pcb7dXklKTHTsWafS3m+lWp8szQwoygcFAWSPcbmBE1rA54B0TWWatDc5o98I9SPd
         4/Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323595; x=1796928395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/pBZCsMydxMeNiQnaz4aRWpE1Lqer5teYIAcAoKI+g=;
        b=2JxRa8qDvBHx3IcE0W+eX3FElAqQXHK2pVx6Ma4B3mgmrknVnBP6Feg8KNoMS61cvj
         iNtWoQ3swcIWX5uvHpXw15ekDLfRAH261oAcT+PVaXyt7T5kqPf9Js7DTH0UZ8/RGnSt
         J84CjlPAopWmn/LjHAcTRMIxrzDxGo4D/km7yQE4Rs0PJU0IK33QSa2QxqigqSHSbxF3
         TOEhdR3VHDyBOnF0iQpZihfeTHQSsrb7wBIg1uu79dofdyzEnzd8FzObyvI7ExwSekGO
         B1+xdefON7agZQ5mxEAJjOu1+1Xatq9ZJgq2ZhUzwHPxaWd3YMi3x6WNGIbF5P5w1W0W
         rPhg==
X-Gm-Message-State: APuU4Z97WykhVxiOvKTWDqMFYL1SEau7Fvhrm6JtCwhe6fHPfzhhc/fQ
	R5/+XE+xC9o5nEfgsSBesywWw8ewXRbaZQW4KvP3P9gK+5pHdJIoKvyZ133WFzXjCTsKP3Y3oKj
	6zbFwHotFW6DxcKPFgxl3riYe/UtKh/nUfgkWTJRnDw==
X-Gm-Gg: AZFdTZd40mZAS1QNSWzoCRNjN5jOq7NvLdkA2MQumn8Ba2vXoBsPAk42leYwBJBRcMb
	Gl5sf6BxU4xPkzm0Gbl3by/GGFu5ML00ZZqnzUJ7p1YnrH7/IjdwHdXpszPyBBMWDqi2igC1u2j
	PGDjgDnUWeOY0oePCnbrXviLs/NSAzH6ypNhz6KBySzxqLCle8JWduI5PHKtJjp/+d1Tta3+1WR
	4gsCbZK6BwhaRKo19oTJ4VyhZEefGNY8WS76K1CsRs2z7hvTHi5JSgv8rR2hUIS/kaNEmJr72X7
	v3oJwN/tT9MtC95+CikEQmiPVDVnvkAcHtdCfYub3tVYpaf1p++B5wBED3VbxEahyniSbaiz7/+
	PEmmH9vrteUN7dSvl8T6Bo0mZNh1m93Juumn4hg==
X-Received: by 2002:a05:690c:e194:20b0:8b5:7ebc:f814 with SMTP id
 00721157ae682-8b57ebcf8cemr89500087b3.9.1796323594409; Thu, 03 Dec 2026
 10:46:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203134411.1092433-1-a.s.protopopov@gmail.com>
 <20261203134411.1092433-2-a.s.protopopov@gmail.com> <sashiko-outbox-247902@kernel.org>
 <axGL-mKOujj7q7_t@mail.gmail.com>
In-Reply-To: <axGL-mKOujj7q7_t@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 3 Dec 2026 19:46:23 +0100
X-Gm-Features: Aa3M54rFtBXpTr6DDvEjl1_DP9yzLL7LAOBCgXC_HqOsQXwDxk6mY0rh0MrH7RA
Message-ID: <CAGn_ity7K6XwwSbiFk-80pKKKmBsiwGUWBKn-uqa76kSthj9XQ@mail.gmail.com>
Subject: Re: [PATCH v1 bpf-next 1/3] bpf: Let sleepable LSM programs attach to
 six more inode hooks
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:22=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On 26/12/03 01:54PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] bpf: deadlocks on iint->mutex via bpf_ima_inode_hash() on new
> >   sleepable hooks
> > --
> >
> > commit c74a8d22d2a0ea129adadaaf835239097c8412ae
> > Author: Anton Protopopov <a.s.protopopov@gmail.com>
> >
> > bpf: Let sleepable LSM programs attach to six more inode hooks
> >
> > This commit adds six inode LSM hooks to sleepable_lsm_hooks, adds three=
 of
> > them to d_inode_locked_hooks for xattr setters, and blocks xattr setter=
s on
> > inode_copy_up.
> >
> > > diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> > > index 1e2acb7581e70..62303210dde91 100644
> > > --- a/kernel/bpf/bpf_lsm.c
> > > +++ b/kernel/bpf/bpf_lsm.c
> > > @@ -340,18 +340,24 @@ BTF_ID(func, bpf_lsm_file_open)
> > >  BTF_ID(func, bpf_lsm_file_post_open)
> > >  BTF_ID(func, bpf_lsm_file_receive)
> > >
> > > +BTF_ID(func, bpf_lsm_inode_copy_up)
> > >  BTF_ID(func, bpf_lsm_inode_create)
> > > +BTF_ID(func, bpf_lsm_inode_file_setattr)
> > >  BTF_ID(func, bpf_lsm_inode_free_security)
> > >  BTF_ID(func, bpf_lsm_inode_getattr)
> > >  BTF_ID(func, bpf_lsm_inode_getxattr)
> > > +BTF_ID(func, bpf_lsm_inode_link)
> > > +BTF_ID(func, bpf_lsm_inode_mkdir)
> > >  BTF_ID(func, bpf_lsm_inode_mknod)
> > >  BTF_ID(func, bpf_lsm_inode_need_killpriv)
> > >  BTF_ID(func, bpf_lsm_inode_post_setxattr)
> > >  BTF_ID(func, bpf_lsm_inode_post_removexattr)
> > >  BTF_ID(func, bpf_lsm_inode_readlink)
> > > +BTF_ID(func, bpf_lsm_inode_remove_acl)
> > >  BTF_ID(func, bpf_lsm_inode_removexattr)
> > >  BTF_ID(func, bpf_lsm_inode_rename)
> > >  BTF_ID(func, bpf_lsm_inode_rmdir)
> > > +BTF_ID(func, bpf_lsm_inode_set_acl)
> > >  BTF_ID(func, bpf_lsm_inode_setattr)
> > >  BTF_ID(func, bpf_lsm_inode_setxattr)
> > >  BTF_ID(func, bpf_lsm_inode_symlink)
> >
> > [Severity: High]
> > Can adding these hooks to sleepable_lsm_hooks deadlock on iint->mutex v=
ia
> > bpf_ima_inode_hash()?
> >
> > bpf_ima_inode_hash_allowed() only checks bpf_lsm_is_sleepable_hook(), s=
o
> > sleepable LSM programs on inode_set_acl, inode_remove_acl,
> > inode_file_setattr, and inode_copy_up can now call bpf_ima_inode_hash()=
 on
> > dentry->d_inode, which locks iint->mutex in __ima_inode_hash().
> >
> > vfs_set_acl(), vfs_remove_acl(), and vfs_fileattr_set() hold inode->i_r=
wsem
> > across their hooks, inverting IMA's iint->mutex -> inode->i_rwsem lock =
order
> > and causing an ABBA deadlock:
> >
> > CPU0                              CPU1
> > ----                              ----
> > lock(&iint->mutex)
> >                                   lock(&inode->i_rwsem)
> > lock(&inode->i_rwsem)
> >                                   lock(&iint->mutex)
> >
> >  *** DEADLOCK ***
> >
> > CPU0: process_measurement() -> inode_lock() -> ima_appraise_measurement=
()
> > CPU1: vfs_set_acl() -> security_inode_set_acl() -> bpf_ima_inode_hash()
> >
> > On overlayfs under IMA or EVM fix mode, security_inode_copy_up() can al=
so run
> > while iint->mutex is already held, causing a single-thread AA deadlock =
(and
> > normal copy-up inverts OVL_I(inode)->lock against iint->mutex across CP=
Us):
> >
> > process_measurement()
> >   mutex_lock(&iint->mutex)
> >   inode_lock(inode)
> >   ima_appraise_measurement()
> >     ima_fix_xattr()
> >       __vfs_setxattr_noperm()
> >         ovl_xattr_set()
> >           ovl_copy_up()
> >             ovl_copy_up_start()  /* locks OVL_I(inode)->lock */
> >             ...
> >               security_inode_copy_up()
> >                 bpf_ima_inode_hash()
> >                   mutex_lock(&iint->mutex)  <-- deadlocks
> >
> > Should bpf_ima_inode_hash_allowed() exclude hooks called with inode->i_=
rwsem
> > or OVL_I(inode)->lock held, or reachable under iint->mutex?
>
> Yeah. I think I will add another patch with
>
>  static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
>  {
> -       return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id);
> +       return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
> +              !bpf_lsm_has_d_inode_locked(prog);
>  }
>
> as it might affect older hooks as well, not only those added by
> the series.

(A small update: looks like path_chmod and path_chown should be put
into the locked list, and maybe more hooks. I will also add this
change to v2.)

>
> And then add the security_inode_copy_up as an exception (because it
> doesn't look to fit into the d_inode_locked list).
>
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203134411.=
1092433-1-a.s.protopopov@gmail.com?part=3D1
>
