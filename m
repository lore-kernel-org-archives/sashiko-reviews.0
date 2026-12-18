Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797582385;
	b=w9uLpDoOqOLaKvGnjr4sdWcEd5mfMiAoHAGtIx7ri+QCHbD1HrurUjLpgee42W0dhKOA
	 PGVikAgcnAv8QaScbl7ksAONNPQrUUJi3KYxh6/PzSYnR/+e7VtqoGcphOj8c8SjbTZEJ
	 As57pGX5aWm1g0zK9vHcwup81H7tbs4FCJ7ZBlXLXTHst8JoV15feCbvVLoesCjahmP4N
	 JjGlw84d6sD8uU/TeTxF0f9UimSjURvC8jvZsGcoeD5SC2G147BBBV7Y41NZtgsUU+WaJ
	 EuEdBJFaCT9MVk2DJArFPQCpjraWkIdbmpWYoSqTihIhQKQ7DKtdUTO6siOmBOt2nlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/zt+lfvMOhJ4dvU+uOtk0oqADQB0fjP7/fdxSVX6Y9o=;
	b=zgi2BaBomsKc2KxvfdUVAV5vBOeQPuhwBMRncEDT7mO3VELzizcKpti2hTwFXwJwCAU8
	 JwGzrBYoTvSYTPR2textmshsN3s6BsLHVpaW/4zUWH5topgkJVdMoEJi+XcNB8TDcMHeR
	 +ge7LRY2raa6H6rJf9qYHEWwfJpsSN8TyLblRzAGXt5a7rHKmclEx0JrJ8oFE6NFx86lz
	 i13xXQMfLCoyY9hERgj1dTq3BTJbZphiEaJzcBuYAzAy+wI6/FO1UwZLLnLtyaQ5XIyxP
	 un4dUSE9vVBFnojGT4iXn2q+ZBum0qvR6CBELhN9jHzh1RyeEGg607V6l2TvP1p5PNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBF9Gwlj;
	arc=fail smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A118A606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 08:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A118A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBF9Gwlj
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566b9e2899so302997666b.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 00:26:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797582383; cv=none;
        d=google.com; s=arc-20260327;
        b=IJ93aXK6glKlF+8Z78EZESvJ7mHXYzfW61ZyyCC8SwD3xHZDf9Pn1AiT5z+dboqMJV
         SJFskU2hiYevfKBwL6vDP8EchlKkVzC9FMboHyh7fvJ/WRHkwbu3/nDktqc5m2I5OAc2
         MW71fNttfmH7L1T725uU6aoX165slLXb6hKMftsKlL0lppi3AoqKhm6gvYAxnXWrYLdW
         aJisEL/nlAWVaxsVac5elegPiqC8vEskhh85oTq6xXTBQu3Hf/kiPa77v1lbUAwCNLQf
         7j4HXGI1Hn5v6zKgCx8piftx2Kl+fdpXK7G6dO1a0xW4KmLRYX01cgjXZkUl+lJENr9y
         uMmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/zt+lfvMOhJ4dvU+uOtk0oqADQB0fjP7/fdxSVX6Y9o=;
        fh=7lqQcz6y0EDsM1HyHbHmqra/gUr01WQ3al67POPqCxs=;
        b=rgQKBxrDSaiNAOYgceTEACF/PWoFWAISGgCy2K4RUoGQ4kfC5OQiNchvVnkxQcmBQt
         vQBqWxAZEIDbANQoQHMVELZl/PgSYrKdxAGyIjMb4AR2BvpdA2sFUhdhCNfBtEcWvxQK
         8sowWMIQujRfSerqF2Ek5d4rOooHfgWco7GmNeF9nXV3NJPYysuHw8zaDSdH8jA+f6Or
         /dvIPznVP83ipbOb2RZ3klVRQ7GtA3Oib5BtzcQQXDHiGQKlhNKhA/LyhWTydaisYSie
         7GA3cQ3u5TmiX35hKJ7JvaNT3gTxSZcBoirL0WWwuc1bNgLM84nj6CKaHYEnJD6yuj2W
         KsbQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582383; x=1798187183; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/zt+lfvMOhJ4dvU+uOtk0oqADQB0fjP7/fdxSVX6Y9o=;
        b=uBF9GwljDg7w7HePSApHqsVc1OG5n2oj/CkaYNR5Ygwk0ih76qcVP/U2mtnM+4YeJO
         FC5frTGi6AfiIEYoRF+Az7OQxWHrHbYUsKLhcNCPUQB2+KpKLHmxsRE6KiQ8Qh3uG/9h
         ZmwB+5QuH8yHqosCH4lEaBZGV3Av4sgv6OSeS1tGBVF7FYVQR7K4bMqC/MqKJ4snIMH9
         zmBirqmRlOUMk1Rv16RJwBS+JOs3cKtSOwQ9ha+/u0vdQBj9EMB/u926wdkNcV/X4BGR
         yaZVLR9EY018xbWymJJxZs7yCMVkz1oBo2YANLeLG0gj1pwMLYDxiOP3ds76uidxQX1w
         9gtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582383; x=1798187183;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zt+lfvMOhJ4dvU+uOtk0oqADQB0fjP7/fdxSVX6Y9o=;
        b=V0XK4ERT1M69a9vwAPxRV84clXM77pnFcmebTiyjJfUFw4i9vmYddw5ElMnjWOaSgW
         fJklv9XtdWhnZqFfkZF4DDzGF2iUpEjYxrnPdcDfKpRMUgHFihoyiuNcWmShJDswFewb
         kEXgwZ4v/oBxYykeH3KZi3SOv6KXaRER4NZP/OuwGEQTC5vH+lVmtrkW1XsdkkWxFh0R
         l6UhQrzyYQ0NN5lAfKxICI+bUNrZPib6KR5hYpeEigoji6DYQsMUR14Mw/N/Q24dY6f6
         JSFSewgoHns8eojjRgDlSuS1WUrDQ3g4Vi5RjBBrqywng+pWpxXSLTfrB2sQlBMfCIdd
         oOEA==
X-Gm-Message-State: AB4q+uHBYiQMAgga8zst3vFNXBVyDppzrh2Fio32s18xJA6gbPAU/qgR
	hxe3HNSwxaqhgzELrmq7iX2Qjxgy/UexpTyIExeHGdlryr0Vyvpuxr/Ia2yg8oeFAR/SVuv3LjO
	N2+ksnYZn4iotmK57ugzxyLyqgNMc68KH+Eql8+hoRw==
X-Gm-Gg: AZFdTZfCn6vXgb7IjSG4x5u2BU+IQgt4Knh3uRr0P2CqkQ2TkzO4Bq399dmWclCjQLQ
	0PSIlLZh94lSSzH7QYKsYISf9f+uvRXToGRQyMzwC8CkVssT8j/ipVqpU1qZ4TlOJL8L8I7bOt3
	K00isQtWVbKCDP6HpEjIQ39mg6N/Do2c9PYxpbXjBlzkCJzWKXJ7cpPWk4Fddm90ohPqB2hA6ZK
	u3H0P1za6ICXv8iv6Fxj6pCzYq4kfUfw0od62YjED6oqrSwqTQLNiXApsp1t6YD3024YYqiGxR6
	VM/H/ywXZMC06Cm9eZFQm6tPdp1PY7JLOU3tp9MngJt4Lu3GAmUcPdwxahfnDcaQ3kzurGW3nUX
	2KL5xY/+jmtCi7bKIJb5UbzCeRdUTbTesujvVUvQyC2XiLes5v4MO4OLP+Q==
X-Received: by 2002:a17:907:9447:b0:c55:8953:a755 with SMTP id
 a640c23a62f3a-c56a376939dmr342135366b.44.1797582382635; Fri, 18 Dec 2026
 00:26:22 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218054520.84792-1-r772577952@gmail.com> <20261218054520.84792-3-r772577952@gmail.com>
 <sashiko-outbox-276798@kernel.org>
In-Reply-To: <sashiko-outbox-276798@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Fri, 18 Dec 2026 16:25:45 +0800
X-Gm-Features: Aa3M54r13nA3efQGprMA_RAkSBhYogtPlz-dKWwyualnbE1tJ3ZFzkoXI1Ed900
Message-ID: <CANypQFbuC0Q3RekEhMef0hHrh9z=i-YRcPUOsVQST=91yTp7YA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=91=
=A8=E4=BA=94 13:59=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] gfs2: gfs2_inode_lookup() check leaves alloc_dinode() race
>   window open
> --
>
> commit 86b330557cdbeead56237f22c8ad33e618e11185
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
>
> This commit checks for a no_formal_ino mismatch inside the DT_UNKNOWN
> instantiation path of gfs2_inode_lookup() before calling unlock_new_inode=
().
> On mismatch, it clears the glock object and unwinds through iget_failed()=
 so
> the inode is unhashed.
>
> > diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> > index b8a06007e62e4..bfa30b1fa06a1 100644
> > --- a/fs/gfs2/inode.c
> > +++ b/fs/gfs2/inode.c
> > @@ -215,6 +215,12 @@ struct inode *gfs2_inode_lookup(struct super_block=
 *sb, unsigned int type,
> >                               glock_clear_object(gl, ip);
> >                               goto fail;
> >                       }
> > +                     if (no_formal_ino && ip->i_no_formal_ino &&
> > +                         no_formal_ino !=3D ip->i_no_formal_ino) {
> > +                             error =3D -ESTALE;
> > +                             glock_clear_object(gl, ip);
> > +                             goto fail;
> > +                     }
> >               } else {
> >                       ip->i_no_formal_ino =3D no_formal_ino;
> >                       inode->i_mode =3D DT2IF(type);
>
> [Severity: High]
> Does checking no_formal_ino after gfs2_instantiate() close the race with
> alloc_dinode() when a stale lookup carries the same generation as the
> on-disk dinode?
>
> In gfs2_create_inode(), alloc_dinode() marks the newly allocated block as
> GFS2_BLKST_DINODE and drops rgd->rd_gl before insert_inode_locked4() and
> init_dinode().  When the glock LVB is cold, gfs2_inode_already_deleted()
> returns false and a stale NFS handle for the old inode F_old can race in:
>
> CPU0                              CPU1
> gfs2_create_inode()
>   alloc_dinode()
>     gfs2_alloc_blocks()
>     gfs2_inplace_release()
>                                   gfs2_get_dentry()
>                                     ...
>                                       gfs2_inode_lookup(..., F_old, ...)
>                                         gfs2_check_blk_type(...)
>                                         gfs2_instantiate(&i_gh)
>                                         unlock_new_inode(inode)
>   insert_inode_locked4()  <-- -EBUSY loop forever
>
> Because the on-disk dinode still holds F_old with di_nlink !=3D 0, the ne=
w
> no_formal_ino !=3D ip->i_no_formal_ino check is bypassed.  The resurrecte=
d
> stale inode stays cached and traps gfs2_create_inode() in the same infini=
te
> -EBUSY retry loop while holding the parent directory's i_rwsem and glock.
>
> If alloc_dinode() allocates a block without a valid GFS2_METATYPE_DI head=
er,
> gfs2_instantiate() calls gfs2_metatype_check() and withdraws the filesyst=
em
> via gfs2_withdraw() before the new check runs.
>
> Even on a generation mismatch, gfs2_instantiate() runs inode_go_held()
> under the exclusive glock, which can call gfs2_truncatei_resume() on stal=
e
> metadata pointers if GFS2_DIF_TRUNC_IN_PROG is set.
>
> Closing this race requires synchronizing the window in gfs2_create_inode(=
)
> and alloc_dinode() rather than relying on a post-instantiate check in
> gfs2_inode_lookup().
>

Checking no_formal_ino before unlock_new_inode() only avoids caching
and retaining a newly instantiated I_NEW inode when its generation
does not match. It does not close the broader preexisting window
between alloc_dinode() dropping rgd->rd_gl and init_dinode()
initializing the block. However, I think the latter is out of the
scope for this patch.
