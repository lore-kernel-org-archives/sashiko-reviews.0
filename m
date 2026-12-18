Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582397;
	b=FiOC2pptoptUQMouupmMfqG+PUJWFsZYs2Mf6s2zaYf47nVhIxxFFFPXOwh7aejTjjTK
	 9dTswmfaWQYerdBtLtDMVakK+5SEJvngNK2grec3rHteq4mosrBlgpV7+kiZZffGWDENb
	 2V2/hzV1Dp/+4X2dBKY7IHz+lkzpNxgSWHmcjgf1XnY19ei8iTN6Ktfl40lU0qmfFfP8x
	 aaoXJFFoLIqyT+erb1lQ2T41yn9AxXBwS/OLGbitkiNjKDWHV9mAYJybvPgIrMvqXnD1r
	 aSZCPLiUctlDM/DndG0Uqd7AF2gUckDt86tZR9gjtI42gAXMjZN4XSpNYQGtLDOKKHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TV9aWvLc0JyQCCrhpZ2IkTu3NUfJ77wMKSr/JfNVcd0=;
	b=xrZeQ8DYFw2qwpcnmnY5kecJ0dKLqr9PqM0LuALRyiWdqJJwVe3+cYqFJEUacMkmtV5s
	 IXCayRhgVeubqaRdlL18lUVtDTkTgFA5aVjU4luwF4Os5NvIzFht8bajBoSexptpbbtAG
	 A+TEwM9R94nNLkTZDoGVBQ1y5wYd0u8gN9YykAcrljq1u8V6MNpdfc/1hVc+yXGAh/6i9
	 X888CCdRqOTfBMVCn9Dr+bKyXKzVbI0S81DpUzx0Tx1XKamLeGn9HngQgRty7A19lJiqc
	 Dc6Ja6DSJ1ChkQBP6JCkerswotgsFGOZkSRhstrUzVfrKdmzi/xH4k+3WtRYtI3W9zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjmxZtwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6623606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 08:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6623606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjmxZtwS
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c559930c761so238510366b.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 00:26:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797582395; cv=none;
        d=google.com; s=arc-20260327;
        b=nEjJU8fUs89uAdQzZblaZWAYb8cwd3cnmg2P3JiWmNxbk+jOzSVuxGSCyu7L7LY5kb
         poR2qn5agtBBIGPIfSoDc9hoIACOnggGMRpTMfJgJwQnqwyOdI6Ng0D/lX7D0qI+crCP
         LpNkAJvfWZB/W6tJq+Cf7yJ1GpOqEDwjUVpcJiGg8csnqgSm3eW1uXpEJQvTEzXLlzG6
         6iDs+M/rrmw2pq3G7+7Mtl24vMyuiECn+Ycf7qISJitElA5HZhAlsZSfMj5SHzuC/5jq
         lBxlHtaKGKUkC7owUkSH8GGVWVqSkMJ3IdfmlsHqQ9ywHdVBdIMiSd+ODyVltorN1nRn
         aQQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TV9aWvLc0JyQCCrhpZ2IkTu3NUfJ77wMKSr/JfNVcd0=;
        fh=7lqQcz6y0EDsM1HyHbHmqra/gUr01WQ3al67POPqCxs=;
        b=DHdZeiDHb4nr4rR/Nsieq2PsLHHC/EFsre854fk3OruYTZCze9RKF1RChCPRjBbcY2
         dEcXEv89bFWiI7LA6x7Gwrigaq/SMGjEBAICKncory4P7MLXyJ1Av2Mas4Ai3UYAvDdn
         LKubqna78RDCLx9aG83b+6H/3K8KXmBFX0cLvGN9F6S3OLOkeqDXzO6qSKdI9NrXPYvT
         DTYc8gwgHrU84fO9NhirdaXV1WlZkWsK2PfirGPjGZnyvjYoNl/nRVJJb8yN9R1t958D
         L5weWOPtinZdNHetqTWHt/Cq1m/hGI/3oyNujbamtEYTN3zs7xMcxTBV3YwvFOeUdXu/
         rJsw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582395; x=1798187195; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TV9aWvLc0JyQCCrhpZ2IkTu3NUfJ77wMKSr/JfNVcd0=;
        b=LjmxZtwS+sxhFHjkTF1bjAp0nHuWW12zQ4sI9xIzxNYXpESrBGvjiNmeTOYMXWnZHd
         n0OaEZepvYd4Vgh27qiomViNZB2I6OCl8NxB7GsdbOcpETyMYYdHB2mlS/r3nvi6Q1o3
         py09Bu0FLIBqakmGGtSs1u64EL1ka4jiMf2CyS17fg+zJTjFkEUgSRIpDj2pw2Gmz6d0
         Gdm39uCv6u5v7KarIY7DYp5YNoIU+imHdkoTKUle8ZCRrLKw4usKSzwj/llr0zddBZp1
         m3v13hpc9jtW0FoGK++vSKePdk/K41BiDjZD67cbRjEk48JEo20uAX1cGIgvZwMyf+Zx
         Fpuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582395; x=1798187195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TV9aWvLc0JyQCCrhpZ2IkTu3NUfJ77wMKSr/JfNVcd0=;
        b=nHx/f5sISrTNChK6CRjWz+L4svSfG+ZxpDp+REdbfUfOwHrk0hqdVoE+8TL3mFBdJ/
         YAWA8vL5dAUIBwSLI8LnvxY9vr4Q6GsZYm70ANDkydaICS+71hjt6C0VBNdRb3wmj4T8
         e9L2fzEUwp94yuKFnCTDnRjgsB45gkw44cPvtk5cE33Lct8gDH+kmXbv1aCVcr8WQmfF
         WjCp3YDt6YqxoHBOfja1E69guhFtFnB7+ge81VSAgG7Q3jm5M06xlblSM1pQEYruC5hr
         3SA6g4r2Z7PsODm53FEkCigSJVeZaCjfjpzwGpE3wORo1KOjbRMy/7iiu32ZSQrjs6Zv
         ZauQ==
X-Gm-Message-State: AB4q+uFXbWhT38nkOWGb8F0sgVQHpZLfge9ghpX+JchsTmQQsXBirVt0
	g63shLmTevgi7hvXPXy90OGv8umYfkyC84f3nAGbfQ8nf6bmPKqMP6eQ6Wqs5gch7rVzk/5EuRS
	DmlhGkvkaCpZxRF5GOPvoV8J5pyMT74/aTvLz2iyS5Q==
X-Gm-Gg: AZFdTZfEekzPuf5b+f+6OFb/ZsDQhTey+oXDfkJChu3vY+gq/TtepLvdINy2Pxt/8wQ
	l+POKiEZRoZ07l9PnQYsYTXpYHS6Spv7SVQas8rHr/E3PZa95m2FlcSdSUvYSUccg7NIG2a8YUO
	jl8rX1oSrSX4ry9nUlM0ovGS85X1aYvZkAuMTy9MHx6h/O9KLILcK45RxlmS88EMfEoDGGq6Zeb
	56sG3XdP65N667fTHVODHwltiCkIDv9n2obYD0l+oOowPTeVg7bwvGOB+XiiBi4Dg5M4uFuH7ov
	cqInezWaedECXVtQSwUeh7lTCbZ1uXiXg9ATJfFNXMU2R6XDF560eBRODT7W43w7XKddiSxsSzV
	Rp3axyC2guQyHyNJOT/lJHBZQdxYsBJzbe6z6P5nln4NxFVCd7hYdoP5ZQLh1wsvbRJnKpgLRcS
	yFzNw=
X-Received: by 2002:a17:907:c1b:b0:c55:9f2c:c345 with SMTP id
 a640c23a62f3a-c56a35bfe37mr291638566b.19.1797582394748; Fri, 18 Dec 2026
 00:26:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218054520.84792-1-r772577952@gmail.com> <20261218054520.84792-2-r772577952@gmail.com>
 <sashiko-outbox-276799@kernel.org>
In-Reply-To: <sashiko-outbox-276799@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Fri, 18 Dec 2026 16:25:56 +0800
X-Gm-Features: Aa3M54pqC5coVsF3kPsDmYwxKVurlvUTvhL7Drpc_ZBPaAkmm6kqDdp-pixrlrE
Message-ID: <CANypQFamzu5taxO=vyaH4_0fSV=KMm_-hxhkN6eqDJv9JbFj9A@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] gfs2: avoid infinite retry on inode hash collision
 in gfs2_create_inode
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=91=
=A8=E4=BA=94 14:01=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] gfs2: gfs2_inode_in_cache() TOCTOU and I_NEW skip leave -EBUSY
>   livelock
> - [Medium] gfs2: find_inode_nowait() in gfs2_alloc_blocks() adds global
>   hash lock
> --
>
> commit 188e57453d3603946f14521989171c158264e2e6
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
>
> This commit checks the inode hash table via find_inode_nowait() in
> gfs2_alloc_blocks() before allocating a dinode block, yields with
> cond_resched() on -EBUSY retries in gfs2_create_inode(), and defers
> canceling delete work and setting gl_no_formal_ino on the iopen glock
> until insert_inode_locked4() succeeds.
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
>
> [Severity: High]
> Can gfs2_create_inode() still spin forever on -EBUSY despite the
> gfs2_inode_in_cache() check in gfs2_alloc_blocks()?
>
> gfs2_inode_in_cache() runs before gfs2_alloc_extent() marks the block
> GFS2_BLKST_DINODE and before alloc_dinode() drops the resource group
> glock, leaving a window before insert_inode_locked4() runs:
>
> CPU0                              CPU1
> gfs2_create_inode()
>   alloc_dinode()
>     gfs2_alloc_blocks()
>       gfs2_inode_in_cache()
>       gfs2_alloc_extent()
>     gfs2_inplace_release()
>                                   gfs2_get_dentry()
>                                     gfs2_lookup_by_inum(...)
>                                       unlock_new_inode()
>   insert_inode_locked4()          <-- -EBUSY, spins forever
>
> Even on a healthy NFS-exported filesystem, a stale filehandle for a
> previously unlinked dinode (whose unzeroed block still holds the old
> formal inode number and non-zero link count after glock eviction or
> remount) can win this race and leave a live cached inode at ip->i_no_addr=
.
>
> gfs2_inode_in_cache_match() also skips inodes already hashed with I_NEW
> set, so an in-progress lookup can pass the check and unlock a live inode.
>
> Because gfs2_create_inode() holds inode_lock(dir) and the exclusive
> directory glock across the loop, operations on the parent directory hang
> indefinitely, while each retry's find_inode() and iput(old) keep
> I_REFERENCED set and prevent LRU reclaim.
>
> Since inode_insert5() already waits on I_NEW and I_FREEING | I_WILL_FREE
> and retries internally when a colliding lookup fails, could
> gfs2_create_inode() detect or bound persistent -EBUSY collisions and
> abort instead of looping forever?
>

v2 attempted to inspect and bound -EBUSY retries inside
gfs2_create_inode() after alloc_dinode(), but that led to other issues
such as false-positive withdraws on stale lookup races. So I think the
current approach is appropriate.

Eliminating the window between alloc_dinode() and
insert_inode_locked4() looks like a broader locking/ordering change in
GFS2 rather than a retry-loop workaround, which is out of scope for
this patch.

> > diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
> > index 3ac751eea0550..a775d7fdac5bb 100644
> > --- a/fs/gfs2/rgrp.c
> > +++ b/fs/gfs2/rgrp.c
>
> [ ... ]
>
> > +static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
> > +{
> > +     bool found =3D false;
> > +
> > +     find_inode_nowait(sb, no_addr, gfs2_inode_in_cache_match, &found)=
;
> > +     return found;
> > +}
>
> [ ... ]
>
> > @@ -2451,8 +2478,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64=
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
>
> [Severity: Medium]
> Does calling find_inode_nowait() in gfs2_alloc_blocks() introduce
> unnecessary contention on the global inode_hash_lock?
>
> Every dinode creation now takes the kernel-wide inode_hash_lock twice
> (here and in insert_inode_locked4()), and takes it here while holding
> rgrp_lock_local(rbm.rgd) and an active journal transaction, extending
> resource group mutex hold times and delaying log flushes.
>
> Because gfs2_inode_in_cache() only probes for existence and GFS2 inodes
> are RCU-freed, could it use lockless find_inode_rcu() under
> rcu_read_lock() instead?
>

Sounds reasonable, I will change it in v4.
