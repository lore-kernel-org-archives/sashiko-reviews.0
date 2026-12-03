Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311359;
	b=QQVKFDG3Iawzjhl1MdxfL9mvvj6ct2l/qjMZDuy8JwZjJPjZf4g039OY3jpu9YgCPu7P
	 tosY+AtJlg9EESweIriA4Yx3Ocdln8kEDN3Y/sMekHqhxdjsWJBXy3Pvglue5a0/DOqqs
	 ZG3skUtxgpNDPklRArTLlK/MuvirbyJzYrV4qfH77hCmgheMZUbVZgE5Bj+MwnVLaZk1x
	 xg8vQN9n5N5xe8QVxV9Dtr//c99Wf9RyNH2gnjDGQwMfntFv4rIbvbG0LNjaKWYAgd5or
	 X+83DcNUEmFx4PHOM5W6XELF7X9RHlJWUIAgiDshB2DwpSYixLm8Vbd3FKMlk52hgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=k0j8poGhhO+cB3HCDhUkwZdf4PqyUjGMvwyk5XBinG0=;
	b=ltY+x9zUnwrDw+SGHjQ/GH4NSbGEEt02Bk4QGaDIYc5WgDEZ6s7VRGDeIrdPPhyNUcPa
	 QtV2O3/+sdOaHfw26j0Wisog4xUwSZlr50dTOmfXsraKeK0xORaUYeaUBv+EwPhba6EqX
	 s75XKSC1r7GzZb67Wd6dmSA6qqwoLNGcM+iVAvUiTvLn0rfYm7JiKkx+yDAlWh1BkvV/b
	 6RcB9JAGgOW3gMgtsXRQiVi1yi9Ji5Z6SdGKDFTiBw9X0XX1sl0giLq8iKXAFjbTCX33d
	 u6b8e9HWoxkwAnK7WppaeNnOy/sOzdhplZr7923CrzaD39CFagT3Q+IDDGmz74T6WiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5F1Ttc0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECB6606A339
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECB6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5F1Ttc0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso137782325e9.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 07:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796311357; x=1796916157; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0j8poGhhO+cB3HCDhUkwZdf4PqyUjGMvwyk5XBinG0=;
        b=L5F1Ttc0JoXiDe01J8HfuWfyl5+qum5R2w4vQYb4L7NCq7Tkq8NrHHxEJ+WbgSfcTV
         FgbocIUGv/uiDGdmdEKoeRu6QKvUWEYUbdFRaRwrHsb73T8/SkFDmL/CSov1ovn/+usx
         hR0RdYPHP5JFCqhmFHDhJu1m4CUhZi/bhIN7HXuoQJsGPWqbXrGS6Xg7zFc02VlxzRAG
         xkUnzwcJ7wCpdeSUpoFGpn6xkWTU+pUehWLgCNsBKL5jqKcDL5FNNJrldGH3D6Sw3772
         Cfx+44hw/A7jkr/9HFDp6QjpKyoeiJ/IL6Uo3mk+WGfRBgcNVb7u/hZAFrhaCk2aRcm8
         mc0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311357; x=1796916157;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k0j8poGhhO+cB3HCDhUkwZdf4PqyUjGMvwyk5XBinG0=;
        b=ppYBHWdQbd2ZadNH4Y/hCsxEaGAexefU5m9pfY6GhuP1U5AYekIjA4qKgn8ajh1bif
         xg60mT09APsHrIlkzlmolSiHeG1jSDVxSdPVFE34CtqUP4GrxtM7lfmCuraacrwv0EsE
         Dbhb2mAy7q6v5ExJROqzmUyZ4RjnecU3mg/nkkB2s2wlE6fBA9iCqSquEXh6XMOuWWGv
         h/9PiWQGEMmG9uKpLVzAWqSXYhzD9l9siLn9/luAZsKnXnEo8caHXs1L1D2C6PErXf6N
         Cgsa0BOVK5UKGrzHCiXnlwMH/YjpBdBRnjdgo+QH3X9iwbf4dVJ3+fDZBaZn+g7EgHx8
         YnzA==
X-Gm-Message-State: APuU4Z9ioCZmTkCYBeBdl87ffkZJ8WgNAv9Q3WiFbMaoZbBtOuFCSMpt
	Tw3o86K2Hf428oocRRuB1jxJs4/CvU2cPAZmr1aZesPtJMs9ECujx4rQoT/yqZN0
X-Gm-Gg: AZFdTZdJ3/C+vMCSzYTiXIVvXarXdUB272jdU71lLaYNXYZ5RaB0HE5oCkEurrnN8U+
	OsmFNF+TP5N9+Lt/m4KcMSlaTjcyZjlKUy1bNKWx40GGV1OSdaKSP9Hyf9v5hLUipKwhFUJucQd
	XMy0f6+H/Yoyqfrcx8meS6b7pPeCBr1rT7C+lwvDZz76ZMZlApKajKVAJoVHGGyuDjkFA0FYlui
	7zZyNjtGA/6K0HYEpaEXWxxFDFYdthpjDgI23F8TpJBR7mQ0w9CpWbNc5VNhHasI+EkA5bAQ1Rv
	SXuYTahLw/1a9c9eHpwyBwpwDScxdiQ0zpR2Ev4M3CSafZ4GHZgiegP2baK3LcftQ0mShFqffou
	TXUdMl3BxPvMxPaJMlidHCO8f0lsqvdem/U8UVhz23CODB2T/6jgBbPbvzoYKiy8pN3zxEzVVix
	aX5/Ay8uqaDLF6jBO48+fZFPGP8Y102QqlGTjWhRaPasOinyRu5UbrIimt2wvba4YnSX6jac3a7
	9KhQUBKWx5ZHnFPsmV4xM38N2g2hkpTERABizRU3PLMGz+tqne/Ec8J8RKnUwA2u/VVio789YhL
	Gn1h0EaXHG7+kqSNc+r94h73y1pqcu34DJ4I
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr910171365e9.22.1796311357281;
        Thu, 03 Dec 2026 07:22:37 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680355sm70820909f8f.27.2026.12.03.07.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:22:36 -0800 (PST)
Date: Thu, 3 Dec 2026 15:34:18 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH v1 bpf-next 1/3] bpf: Let sleepable LSM programs attach
 to six more inode hooks
Message-ID: <axGL-mKOujj7q7_t@mail.gmail.com>
References: <20261203134411.1092433-1-a.s.protopopov@gmail.com>
 <20261203134411.1092433-2-a.s.protopopov@gmail.com>
 <sashiko-outbox-247902@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-247902@kernel.org>

On 26/12/03 01:54PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] bpf: deadlocks on iint->mutex via bpf_ima_inode_hash() on new
>   sleepable hooks
> --
> 
> commit c74a8d22d2a0ea129adadaaf835239097c8412ae
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
> 
> bpf: Let sleepable LSM programs attach to six more inode hooks
> 
> This commit adds six inode LSM hooks to sleepable_lsm_hooks, adds three of
> them to d_inode_locked_hooks for xattr setters, and blocks xattr setters on
> inode_copy_up.
> 
> > diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> > index 1e2acb7581e70..62303210dde91 100644
> > --- a/kernel/bpf/bpf_lsm.c
> > +++ b/kernel/bpf/bpf_lsm.c
> > @@ -340,18 +340,24 @@ BTF_ID(func, bpf_lsm_file_open)
> >  BTF_ID(func, bpf_lsm_file_post_open)
> >  BTF_ID(func, bpf_lsm_file_receive)
> >  
> > +BTF_ID(func, bpf_lsm_inode_copy_up)
> >  BTF_ID(func, bpf_lsm_inode_create)
> > +BTF_ID(func, bpf_lsm_inode_file_setattr)
> >  BTF_ID(func, bpf_lsm_inode_free_security)
> >  BTF_ID(func, bpf_lsm_inode_getattr)
> >  BTF_ID(func, bpf_lsm_inode_getxattr)
> > +BTF_ID(func, bpf_lsm_inode_link)
> > +BTF_ID(func, bpf_lsm_inode_mkdir)
> >  BTF_ID(func, bpf_lsm_inode_mknod)
> >  BTF_ID(func, bpf_lsm_inode_need_killpriv)
> >  BTF_ID(func, bpf_lsm_inode_post_setxattr)
> >  BTF_ID(func, bpf_lsm_inode_post_removexattr)
> >  BTF_ID(func, bpf_lsm_inode_readlink)
> > +BTF_ID(func, bpf_lsm_inode_remove_acl)
> >  BTF_ID(func, bpf_lsm_inode_removexattr)
> >  BTF_ID(func, bpf_lsm_inode_rename)
> >  BTF_ID(func, bpf_lsm_inode_rmdir)
> > +BTF_ID(func, bpf_lsm_inode_set_acl)
> >  BTF_ID(func, bpf_lsm_inode_setattr)
> >  BTF_ID(func, bpf_lsm_inode_setxattr)
> >  BTF_ID(func, bpf_lsm_inode_symlink)
> 
> [Severity: High]
> Can adding these hooks to sleepable_lsm_hooks deadlock on iint->mutex via
> bpf_ima_inode_hash()?
> 
> bpf_ima_inode_hash_allowed() only checks bpf_lsm_is_sleepable_hook(), so
> sleepable LSM programs on inode_set_acl, inode_remove_acl,
> inode_file_setattr, and inode_copy_up can now call bpf_ima_inode_hash() on
> dentry->d_inode, which locks iint->mutex in __ima_inode_hash().
> 
> vfs_set_acl(), vfs_remove_acl(), and vfs_fileattr_set() hold inode->i_rwsem
> across their hooks, inverting IMA's iint->mutex -> inode->i_rwsem lock order
> and causing an ABBA deadlock:
> 
> CPU0                              CPU1
> ----                              ----
> lock(&iint->mutex)
>                                   lock(&inode->i_rwsem)
> lock(&inode->i_rwsem)
>                                   lock(&iint->mutex)
> 
>  *** DEADLOCK ***
> 
> CPU0: process_measurement() -> inode_lock() -> ima_appraise_measurement()
> CPU1: vfs_set_acl() -> security_inode_set_acl() -> bpf_ima_inode_hash()
> 
> On overlayfs under IMA or EVM fix mode, security_inode_copy_up() can also run
> while iint->mutex is already held, causing a single-thread AA deadlock (and
> normal copy-up inverts OVL_I(inode)->lock against iint->mutex across CPUs):
> 
> process_measurement()
>   mutex_lock(&iint->mutex)
>   inode_lock(inode)
>   ima_appraise_measurement()
>     ima_fix_xattr()
>       __vfs_setxattr_noperm()
>         ovl_xattr_set()
>           ovl_copy_up()
>             ovl_copy_up_start()  /* locks OVL_I(inode)->lock */
>             ...
>               security_inode_copy_up()
>                 bpf_ima_inode_hash()
>                   mutex_lock(&iint->mutex)  <-- deadlocks
> 
> Should bpf_ima_inode_hash_allowed() exclude hooks called with inode->i_rwsem
> or OVL_I(inode)->lock held, or reachable under iint->mutex?

Yeah. I think I will add another patch with

 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
-       return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id);
+       return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+              !bpf_lsm_has_d_inode_locked(prog);
 }

as it might affect older hooks as well, not only those added by
the series.

And then add the security_inode_copy_up as an exception (because it
doesn't look to fit into the d_inode_locked list).

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203134411.1092433-1-a.s.protopopov@gmail.com?part=1
