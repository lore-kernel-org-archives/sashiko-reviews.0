Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586248;
	b=xNG3NxolOaejvyrWG15Jq6LOTp3XndaWfZMz0Q9nNH+Nnc+VH6e+Idb6kELcQe8goRMU
	 YNEZxPH7SW+J1O13IvusO2TRdovzPkPsGTXtB+t7TUq4kYrHiuym0Y5IDjsCKMfD42Zh9
	 SjRx26x/Q08rL0JM0UBZ6pJQrEcbMajywq9VcW8KQspuLQphRBY440GuDEOs6Sie4iq0R
	 k64wGtN4RIdxuNpMS2wXx9yNBLFGylAnnH5sSDo+EnaAXFzSsmPMdcEAA8ZTBkaqFa0aT
	 dhBgQ1XmpR7b/m/IoBTZN5mXaD9yA7Gb9dGMcNzPZAoUeobszBRrMHj1+KZUFuqfOCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hzBn576z8VlNKtj8ybl8LnyndXMpe5U/muoXXAq5464=;
	b=tK4/2ObEB2zs0IYsvbSp/HXtZOLbr9pggkbE9yDk0zP2rjMWnq2V7KplQ+m1C5TQ+zfu
	 4224vt0HlWvS9OAZ4ITZ5LQs8Qf0+OJ+G1tRIfHa313TAR9wzoK/hqW+8BnkykEyxS2dv
	 WLPHzi67MXiG2WpjYmBYtTwLUbevrDjyo/CEM87fjQS4tz3tyqN94EjLAiPfR6ZkYXPpP
	 vGbe/y/5dwMi7rt2ouQOTW86KHw9ziPuXyjUeE7F2NBRD6mk69C/Kue1mwakTyenyDE1Q
	 rEenIjyqWM9yRFTRRmtRhQmFwl4u9GZ4q6a/hhaEuojb9ZdLZhakDyaHnf0ypSphJvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbkrMy8c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB92606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 09:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB92606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbkrMy8c
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c530a7692bcso252635966b.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:30:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586246; cv=none;
        d=google.com; s=arc-20260327;
        b=C5x7EJwVxwl/fYqTo4qDObwBGy2uu5pj5PmajWQs444Gz++pu5JS5irk4AIgBwFKSA
         yboz50m8BhZm/aOvwmYBfCXx08go0enVt0fpIHbj+9V8dmGV404ihcxht0ZppBpRXrEy
         dMWyzG/StkPbnuJIZtxxgJJgfn1KGMY52U2SsYNbMJGdo+6RXEU2+lq9qSICA7j+U+a7
         P0aE2M8uAQcSOIrimjQVVWkTNbtLFXY1QeSHRsuRv/oDIeoSiZB/FdGmZ66zcuK7356R
         ePeAnxuNHtxzrGZIQG4G45QSsfVbd5//qqsjhSdid03NHrFDBrTnqkfTa8MA+e69gvcv
         leRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hzBn576z8VlNKtj8ybl8LnyndXMpe5U/muoXXAq5464=;
        fh=7lqQcz6y0EDsM1HyHbHmqra/gUr01WQ3al67POPqCxs=;
        b=Ab0d5HnjDaUXsgF/Yb/32kIom3AaHjgfKnALShNFWoi+voWL+wH3qT0V6vpMYwKIy5
         rTExmKof592QsdS/PF4vSW9vPU8paIHIYCYogQy7xh8lvKGi+W6LlR8jqEw694H9+U6W
         F8PItV/2NwMMjJW25BrsufHYy4D22dPlgzIb10hJnwA3NdxSCEzC5FKd8RoVo7ugNWGD
         JjggGEV8FDijkwnfJII1sSqLI4v4fWROmQ1zcdaVoeu6cZ7PErTbAFuMGuxGLrjMoyAB
         /dxM1WYhpnlFHqfqmw/rvqStCsWVE8/zEbdiJ4XAAccEOZwaRRKbUDaNcjfgkRn8QdUX
         Ekzw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797586246; x=1798191046; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hzBn576z8VlNKtj8ybl8LnyndXMpe5U/muoXXAq5464=;
        b=rbkrMy8cGw3MhSJBDNjwmgJK0wt048y9HG2W1B7D5fVzKO+9dNvdyBHDJA9l0dWN4P
         UiPcTQJbh/27ovu/Op93+QeLdCRM2GNFBMOchkox2TbNkPo/ArqbjK7Nj+moy1m58nhN
         s75Q8yQ6palEZcm82SqOxwwpnL2ckwrh5ZQNiYXUjYmyK86nPF9go76WSkDX1OBBTZSd
         iWz5OOatX+RqDO2OmBUoW4yv9A0d2vCSwCOyGK5ZYke5V9DUsiQ46QGV8bdCcApVcqAL
         I2c3bbJCcsu0oQTx7yte0dDEI+dsO9z4Hkh99r0UfWu5zILONHv4kGeds3piqiuB3141
         DUJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586246; x=1798191046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzBn576z8VlNKtj8ybl8LnyndXMpe5U/muoXXAq5464=;
        b=uGpowiJt3o9MzJ6XFX9D8+nn6clVrnCN8m49UE7tb4Nd2S0UOGBzBHq2ynKCMmlRO2
         8kkh8skYcYnLdI1/Pcqu1ySIGt6sm09ntQKd5V6PSgJuTQutX7XB4AIlfpXdhvJHkt2m
         5YxM4nxUsNQGBav3l0YLgz2FfiendleXPoKUn9Uh1wy94cDWa4hKsmniyrvKpWXW55CW
         Xj57/XVqDzXKzeExPEZNQFQoI+LVGrPbJP4tpscB9pikdyXKGDXDHzcVyhRcGe+a5sPK
         MRmwaHVde0Dx0pLPwRUjk7xY22ENLufpI0C4H2KJmq3p4Fwdy4SGch2t15M96niL9I30
         dxlw==
X-Gm-Message-State: AB4q+uGFlW54YKXSpfgm596kVEqqi4vEX8427PMmE785WEh4DW74PeTi
	3w25a7O9mJ3gGgI+keGutHha2lma/4Ia3AZ5fGNIcrUSQRUgkWHYFq0tObgqTXndjzZVj5IZCkv
	+qdbuRn19rzcSIRVV05UBy3UvAyG3C3yAqN65O4xbnQ==
X-Gm-Gg: AZFdTZdtZpfiZgV7IMaMllZ490OkaGRJ+HMl8aV/jPf+Lz+2nfz9cuZwOu6GIhHUM4b
	9w87BZmPq9QXgnECfyt+hZUCmr/mP7SrSjqhEVR8N93eqzkn5P9rOEI/02K9yf62WFOEabfOSPa
	TKHdwxCmv5C+P+SZTmCU/euq26oMZtTQcy+OP2dLgDpqTdnuCi4cG65v5Ib8JAPbCyXEtC+9Wn0
	yGQBN99QNilsPcSLAFg84alkC+05WEMtdLPwA2kPs5YPDPTZMQN5SdlGTYeFyLQ0ekrSrQNh0/G
	KO9ast/MqN61gCuUOxOfcjj0NyAizHo8OT4Rq9y4YXQbwiG08Wfyt2tdBJHlCqmcLfoeRwKlKdh
	XdXidH2q/P8CbL86Pl7AKc7Wd4soPr26re0Y4AuiKYf5DGdH92lwLwA2ATQ==
X-Received: by 2002:a17:907:7b8f:b0:c55:9f2c:c351 with SMTP id
 a640c23a62f3a-c56a378114bmr340471966b.34.1797586246112; Fri, 18 Dec 2026
 01:30:46 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218083232.251194-1-r772577952@gmail.com> <20261218083232.251194-3-r772577952@gmail.com>
 <sashiko-outbox-277031@kernel.org>
In-Reply-To: <sashiko-outbox-277031@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Fri, 18 Dec 2026 17:30:09 +0800
X-Gm-Features: Aa3M54q8c6GMlwLBqRi23FFw1mDytM6FSjbLjn1lVSsek-ZeJ5yqPobSWc1uEP0
Message-ID: <CANypQFaNE1_L3GMe_GQPPWR2zjiSOwxeCZddJ3OMTUUNXvn1sw@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=91=
=A8=E4=BA=94 16:46=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] gfs2: discarding mismatched I_NEW inode breaks stale NFS
>   lookup caching
> --
>
> commit 362d4cc4e7b5e0a9ece836d663de7d8f81e43ac9
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
>
> This commit checks for a no_formal_ino mismatch during DT_UNKNOWN
> instantiation in gfs2_inode_lookup() and discards the newly allocated
> inode via iget_failed() before unlock_new_inode().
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
> [Severity: Medium]
> Does discarding the newly instantiated inode here cause repeated stale NF=
S
> lookups to thrash cluster glocks and remote page caches?
>
> When a stale file handle hits a block reused by a live inode (di_nlink > =
0)
> with a cold glock LVB, retaining the live inode on the VFS LRU lets
> subsequent lookups via gfs2_get_dentry() -> gfs2_lookup_by_inum() find it
> cached in iget5_locked() and return -ESTALE in memory with no glocks take=
n.
>
> Jumping to fail calls iget_failed() and drops the inode, while the LVB
> stays cold because gfs2_inode_remember_delete() only runs on unlinked
> eviction.  Each repeated stale RPC then re-runs the I_NEW path, taking th=
e
> inode glock in LM_ST_EXCLUSIVE, checking the rgrp, and reading the dinode=
.
>
> If another cluster node is actively using that live file, each repeated
> LM_ST_EXCLUSIVE acquisition forces it to demote its glock and run
> inode_go_inval(), truncating its page and metadata caches.
>

Hmm, looks like this patch cannot fix this issue definitively and may
also introduce new issue, maybe it should be dropped in v5.
