Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960095;
	b=wraNq/u9LWyzNMwXiEgIMT0P0iGKm5feXwg4gGYnhXjJ/9cOc0zaxLKsZ8oEx2bytKgb
	 zxIjDhcPXDock2/xmzyyW0XoY22b3CWxar6lfsLvNp+7zA2+MbiUmRLrRfEPaOz6W04ly
	 iPaOs078QpbkFAQs6mrnDc0frnxjWtO2aVp9TugIb+O6Xeq2UU6gzXcOfwPqjvz6/MiZr
	 7EGoRqYFe2/3JUmxsyMZ24P+l42SK0YzXPcBzkt3zJo7vxPJQtOQPTT2tj2+Uabtvgiw9
	 tMWgFt4siAWX/+PP7ueUvF3FbBOTQwYAwEx8hPz6+1Z0pwNmGV1BgNwYjjg/0mvALEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8cyQurQT/YdXlOHUeZCW9euNugabC88zZJ7ivKhuemM=;
	b=QgXkfQCbKBYyaHKv0APaKtChcrbtcEpdJnx+csnZOtN2wNGV5zwGmfiEiMvrgQJZJbFb
	 z/gi+kRF6iE83mwIRXbOW4tzZkLo6tZd91qXZ2setL8uQF1c7Y+Zj39hKi4ohyucq7OGa
	 etuMTzqYWIxLiR7yMPFLkcEQLtJY2vUrfe48F2+LHfIbhU7GoECGvm3DN2C037hxJ+5D7
	 POys7Ts9SjJqw22smyRdyp6iViawsSuJsKjsazRMYUUTkH7UuJ2Nj5WeJ3T/Dlwa9HQyR
	 MnW41PuYBQjUAy5vC5idVXpsk0ptlehzaF1DkdOpmIpwJg707U9FuLvGsNAtO8myF2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmB5gnLS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A05606A327
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 13:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A05606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmB5gnLS
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86320a60314so1515914a34.2
        for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 05:48:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960094; cv=none;
        d=google.com; s=arc-20260327;
        b=sut4+SnTTSptl0DnDZ/QBd0n2b4gaAYVcYV8gXvkhkKQsxKe2zu3/k7ZjSqDnGP4/q
         hcUpGTyqGLtOVIzZF8fvNho4uE5QdXyRJJpo/j99LCnxWFI9hGu98/6hyk9tfzP386Fm
         8vzVXB5IheRNP4LxIxB50UZk/SfvuPO30HCexsupfEb5enNqjh03DkpJSv77x0sFppvg
         eALL3/0tFNfz3TjGo+QvsRCiyreHhi9XX1Bwng+I12za28S/I2lSvhtxZgHjsiSNqLDF
         0FMNIqvlI9TpQ+m29SlX/8hyiVY3J/IY7Qxr/Fmb8wTh7YS8EaUwc0R+4xFMvtkKa4Dh
         41Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8cyQurQT/YdXlOHUeZCW9euNugabC88zZJ7ivKhuemM=;
        fh=Necl0CGf8xSCpIZ6iv8+GAQKt6qZIvE/fv3YOKNU6o4=;
        b=fXPpFQ0u4cTqx0qYk/td1wse3xx7l+KhewoJneZnZ9volsquxAbj0dmXS792npra3O
         /iiS8WPgtdw7XXp4Fizk5hRqSwT+YwTf/xY7ulcJY0giDX8R3F2IgtJ9FjJmBpF3ZaC2
         KHEVN30zevo+jEWtb+I3TQbFrORbaeQ1lD6/0JWrQXGvTGJdJdtDOYptoTMcxmuVRloa
         oYySrl1Z4GddOsgvjjvi032Yaw8msCU2HvG+P7wKAoHkIYw6vH0U42gfXBFxomIzRgGP
         Xc2NyQmlTk71GOMVfFzoa2ITgqG6zN3IFnihNRf0AXbcD6FT7pFrhxCaAcQm+yMSHx0X
         fj5w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1795960094; x=1796564894; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8cyQurQT/YdXlOHUeZCW9euNugabC88zZJ7ivKhuemM=;
        b=FmB5gnLSRuIbSXEjVmhrOSaBo0qYvQjSSggtSabuJ0OPHm03QyrE0WdlZK845o+hFy
         +LWvyBz6PPAI1SSxeeYkm2GdNXG3ixO3ZZ6GhzT5aKVZHlnTWZiPQE5DYmMAPymgz/1n
         PO8Pm2w4W/8tQldASbaIr4rPLdbc2kDkMydlvzI12kEyLr2YZzfbvPBRO2tWaKbIe5uz
         9m1QXq15Wt28mGhq60bbepNlchEBy4kIgMLU9pNLGukEaMROxC5dIBs0U5RIo5JBvm14
         OHsyAKYVl9rQO410j4B46KkQVAn8RXwwhad9d1XbmMaSvKitwiVYPTDJ5iOnvoaBVW2j
         zjIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960094; x=1796564894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8cyQurQT/YdXlOHUeZCW9euNugabC88zZJ7ivKhuemM=;
        b=vP5Ozi0i1wCC50WLOLkkiJSRNZSgCrEj2zuFD1gnBZEaNW0syQgaJXmLYUB4FqL6af
         YDsZANrN8gkmg0uMJjy0xdxuA/rlAaRiUFRBjNyfBDeniH8wUOpr5dnRaaKGDk2lm8pA
         LFMQUgpXxGWyKTAk5VND3iL/boIEP0z1hQgOnEWH8fKiF6O3c5KPau1F88imcOth4cna
         dcu42rNjReiSyyD85D3yLEkkiithuz2dq6odLDKjH0tIrFS6PE/ohaNCtzPRacWPcHaP
         eqR6hQuYqTC6ANp8Jgi/ziX6r8UE1QO+Qfi1emsx3Ml7Xj43yRvlbvW94wfqhgodho7o
         oa3Q==
X-Gm-Message-State: APuU4Z/+1voGSXdr1ZMMdvnMVSs/hR0gjvrq5zUz5uSwIm6ggIxTSxXx
	9El5R3rPyD+UE++RhSEyGo0Q0crJL4zmCFIR7HkX3cFUts69mhjgGo4Rh/QN+0xVVzNqR5Uis7C
	ZHLsJlFAzsHTu14cMCjqWe3XQcyWA/nJegDe4/msBh+Ln0ZxXxQPD+7ZCit2OYg==
X-Gm-Gg: AZFdTZe2dwjvVcrT5mMQAqnWcGLIAggB2g3doQwxIst7hwp6f4m4y4S+TB2qGLDby/9
	T8k0gFlDYJRZYZUW1LlHlQBTwpQhUeXazlcKNPvAMGvzAacETEcrbuaEdakDZ8eLhg+FTap2TIl
	ZNaM8iwrnahF3Ao/+mz06L3svqvyzCswoQSt6/+ScIJlr/6JD302Rk5H+1Yvrt53GPl8xxOqIW4
	I5sdXgxz1dLArjvyW2Yn36gSTCVgbGQax5+Scjz0Whim1ZFuJhlmSCc3Bt7u/G2Z7nwDgHiFWl1
	jTdL1dseTvI+FowrkprWfoK8G/jBcMFs269480nVNaazs7Uw3vdRPTSO2GxkTrdXVRnVNRMcpaH
	G9ex3uHBebTouwJ75qwTUclwBD3XgsQe+U+A=
X-Received: by 2002:a05:6830:19e9:b0:85d:4f96:48b3 with SMTP id
 46e09a7af769-863153046c6mr36211735a34.1.1795960094402; Sun, 29 Nov 2026
 05:48:14 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128-b4-ext4-eintr-v1-1-dc38ab39d1e7@northecho.dev> <sashiko-outbox-239322@kernel.org>
In-Reply-To: <sashiko-outbox-239322@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 29 Nov 2026 08:48:02 -0500
X-Gm-Features: Aa3M54rTt9jVxqQkhHG497IW_l81EZ3fTPenZLZv32BlCo8DHvoFKZ5ShKJSKgQ
Message-ID: <CALgo1C9+s+g35HRv2krQaM8LO7-1Yo15d0nAVoze7ncfn31E2w@mail.gmail.com>
Subject: Re: [PATCH] ext4: do not report interrupted truncate as filesystem error
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, yi.zhang@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Subject: Re: [PATCH] ext4: do not report interrupted truncate as
filesystem error

On Sun, Nov 29, 2026 at 04:54 UTC, sashiko-bot wrote:
> - [High] ext4: incomplete truncate-down and orphan corruption in
> __ext4_std_error()
> - [High] ext4: infinite loop in ext4_orphan_cleanup() on -EINTR in
> __ext4_std_error()

Both points are correct, so please don't apply this patch.

Suppressing the error in __ext4_std_error() hides it from callers that
rely on EXT4_ERROR_FS. ext4_orphan_cleanup() can then loop forever, and
an interrupted truncate-down leaves the filesystem writable with its
orphan entry leaked.

The test claim in the notes was also too strong. The validator stopped
after the first kill without confirming that iomap_write_begin()
returned -EINTR, so "clean in 3/3 runs" does not show the path was
exercised.

v2 will handle the error at the caller. Truncate-up fails before
anything is committed, so ext4_setattr() can simply return -EINTR
there. Truncate-down zeroes the tail only after the new size and the
orphan entry are committed. I think the zeroing should move before
that point, as ext4_truncate_up() already does. Zhang Yi, does that
match what you intended for the iomap path, or would you prefer a
different approach?

Thanks,
Christopher

On Sat, Nov 28, 2026 at 11:54=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] ext4: incomplete truncate-down and orphan corruption in
>   __ext4_std_error()
> - [High] ext4: infinite loop in ext4_orphan_cleanup() on -EINTR in
>   __ext4_std_error()
> --
>
> commit 58e5e8252974ec4aca8d6342e1b1e890589567bb
> Author: Christopher Lusk <clusk@northecho.dev>
>
> ext4: do not report interrupted truncate as filesystem error
>
> This commit ignores -EINTR in __ext4_std_error() when a fatal signal is
> pending on current.
>
> > diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> > index 880f664d6c04b..112dfae7a7386 100644
> > --- a/fs/ext4/super.c
> > +++ b/fs/ext4/super.c
>
> [ ... ]
>
> > @@ -1022,6 +1023,9 @@ void __ext4_std_error(struct super_block *sb, con=
st char *function,
> >       if (errno =3D=3D -EROFS && journal_current_handle() =3D=3D NULL &=
& sb_rdonly(sb))
> >               return;
> >
> > +     if (errno =3D=3D -EINTR && fatal_signal_pending(current))
> > +             return;
>
> [Severity: High]
> Can ignoring -EINTR here leave a file half-truncated and leak its on-disk
> orphan entry when a shrinking truncate is interrupted?
>
> Unlike ext4_truncate_up(), ext4_truncate_down() first commits a transacti=
on
> that adds the inode to the on-disk orphan list and shrinks i_size and
> i_disksize, and only then calls ext4_truncate().  On buffered_iomap, when
> the new size is not block-aligned, ext4_truncate() calls
> ext4_block_zero_eof() -> ... -> iomap_write_begin(), which returns -EINTR
> if a fatal signal is pending, aborting before freeing blocks past EOF or
> removing the on-disk orphan entry:
>
> fs/ext4/inode.c:ext4_truncate_down() {
>     ...
>         if (ext4_handle_valid(handle)) {
>                 ret =3D ext4_orphan_add(handle, inode);
>                 *orphan =3D 1;
>     ...
>         i_size_write(inode, newsize);
>         __ext4_set_i_disksize(inode, newsize);
>         up_write(&EXT4_I(inode)->i_data_sem);
>
>         ret =3D ext4_mark_inode_dirty(handle, inode);
>         ext4_journal_stop(handle);
>     ...
>         truncate_pagecache(inode, newsize);
>         return ext4_truncate(inode);
> }
>
> ext4_setattr() then runs ext4_orphan_del(NULL, inode), which clears only
> the in-memory orphan state and relies on ext4_std_error() to mark the
> filesystem in error.  Returning early from __ext4_std_error() leaves the
> filesystem read-write with blocks still allocated past i_disksize, an
> unzeroed tail block, and a leaked on-disk orphan slot (causing a later
> read-only remount or freeze to fail with EFSCORRUPTED in
> ext4_mark_recovery_complete()).
>
> [Severity: High]
> Could returning early here also cause an infinite loop in
> ext4_orphan_cleanup() if the mount or remount task has a fatal signal
> pending?
>
> When recovering a linked orphan (inode->i_nlink > 0) with a
> non-block-aligned i_size on the superblock orphan list,
> ext4_process_orphan() calls ext4_truncate(), which fails with -EINTR in
> ext4_block_zero_eof() before updating es->s_last_orphan:
>
> fs/ext4/orphan.c:ext4_process_orphan() {
>     ...
>                 ret =3D ext4_truncate(inode);
>                 if (ret) {
>                         ext4_orphan_del(NULL, inode);
>                         ext4_std_error(inode->i_sb, ret);
>                 }
>     ...
> }
>
> ext4_orphan_del(NULL, inode) only unlinks the in-memory list entry, and
> the while (es->s_last_orphan) loop in ext4_orphan_cleanup() relies on
> EXT4_ERROR_FS being set by ext4_std_error() to break out.  Without
> EXT4_ERROR_FS, es->s_last_orphan never advances and the loop spins
> forever on the same inode.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-b4-ext4-=
eintr-v1-1-dc38ab39d1e7@northecho.dev?part=3D1
