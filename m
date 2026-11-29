Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795963036;
	b=PJrjTPkOB8Q3qXuY2CA/13RbjgX5Oy3R79iimRgLyQVRqi3zqWDc6LHvCAy5xgx53axX
	 NztcUgmBkjINsBSuHQIkL1Js73fyp9RhzT28AJJr2ZySnQvuwyNfJAh2nD+1h7AoMme7M
	 GJ6sdhVb5wRlGvrFmnqf2+tu5IJ+Q/SoWSBI999+Hhlwo6zkk6hi4yEXKhmpK02+HVjhM
	 STtRejLCSh5ZIep0amy/rPk1Jm+ywQV6l2YJl7UwB0wynHZn7ZnByzHIBDHDLiqUq7+WK
	 /JdnhlQECmGQ01B/8oxixFqVhcUsjfHBMJpfG2saaFN7DuVX1fEr8YL5rskblRpWvdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=q1FDswpNXeBVDh3Z5ey7J4Xp6IFpD/lIdiJNyCVUxm8=;
	b=2SKCMB5TZ6pPLU+rgyV8cJNNwggftsUSWBAMJ4RecwoZw0+kaJtrxUK/+AzmjaX+S5kM
	 FMYsg8BfJQxxBZ7SNkJDZZRX705B2vRXLs38yNbbe43mWBQa8vVfseUMrld2ZrUckEuy0
	 v04OOJKHwZ9S+BU2a+w46+DPX47OMBTgtmafQX/khEkWjK6P89GjL5CsIxBHcrk8UE2Kt
	 WhPxhVYFxQLkbA/Erz5kOnWNvIofSxtPqD5IFYyhwFZF7MWBhChKtaQif5S+NMcVWg6dE
	 Fm4m8L86LWuOXs4OSUD4wFM2l2529+yHLZg49OGIC2ROzIi7IIqDACMA14y1odXlcTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fW0vB2HZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D06D606A323
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 14:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D06D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fW0vB2HZ
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4bdbc87e007so257824fac.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 06:37:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795963035; cv=none;
        d=google.com; s=arc-20260327;
        b=c+lpgu0SUxAWa8LfYmfO4gg44UOciAZzNqfq58QNptqXnAZzZY4UxMKba7Zy0LJ0tw
         re/Hid0EC39TCGszftxV3PBYp5w2JJnn/70C7pl7LcLKXiTokJCKRSDtCJTaSmjHU7Go
         OKk1KgcNEOBun+CQIDa7M1ivgR2EG8Pc+H+hPgJAl/VBic3tXZ4PtLy4EF+6PHMkjQTL
         bImuztuBtAZjP282D1NsMGBHJWEz1Q9X+C7zfmGsKP7nib6aKLfachFuP0B3THcGLwC/
         rukqZoFG40DvqqxgDemOYUKiQtQ6LVIXgGSNZPj4+3YnY9a9zNvqdy5ynzPuFkx0SZyE
         0t7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q1FDswpNXeBVDh3Z5ey7J4Xp6IFpD/lIdiJNyCVUxm8=;
        fh=Necl0CGf8xSCpIZ6iv8+GAQKt6qZIvE/fv3YOKNU6o4=;
        b=RFPHTZAljkfQWoxRObg8SR0exKRp8C4Ct17qWCXOw1zTZ766kXmzNyeIpbN8WP00Gg
         0D7l3Qc+0X25oYInOuYLeulju+FEww5i4CWTbyTRjEX2faVzAqaJcZTyAvYjhEAL0Lae
         rmk2zJW69/N5U76fRGLqzKwz6M6sIThOKI4S9G1/gC5jR6VeuZhG4aguwhz770qYo0k/
         Ca+arruZ06vC6ULbG8pxrU8N34OKU4kh2HyTYWo8/83K+ICKtOgMwLAtFQyYYBLH+fA6
         jQlt5hfAipTC8vXcNAncXz3zJQUK3er8raKHbhqWsagwni/G2njIwblTJuYaY6O5o08v
         1y3g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1795963035; x=1796567835; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q1FDswpNXeBVDh3Z5ey7J4Xp6IFpD/lIdiJNyCVUxm8=;
        b=fW0vB2HZ+9JLxtea6fTqj+ysh57rjViCrNSfb0nCiTdNN6p/Ph8/ugJmSz3FVw81ks
         P2MtLsk7Vge6tjpPZx+ZzStmIbCp4ncrh0MuL8PjtbD+wPOz46tsLEDHT/UT5wRrPgNF
         x5vI3+Wm9G8eRSzDZLLDlBVLnnCOEz7+yAYujytkXOG4Nd/mReKdlZr8JYc9kcKdLRZ7
         TASA5w0Y2wzWaZRFLHMjwgC1kt58CNXTx2xTc/N5LHRfkRiuy5z9zWtlnVjU0PT0ORV8
         HfgruZ/PAOb4jYOoxpjaZHbSqA+vC8Xuw/5oXqMB3kDjQR8gpoJYj3TYvS15hcepTMo/
         3KZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963035; x=1796567835;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1FDswpNXeBVDh3Z5ey7J4Xp6IFpD/lIdiJNyCVUxm8=;
        b=eQsOx5Qali6gimUNyDZA9puSqrSTegigN5vA52GUBGNV0AfzUmxiicv4UnbPgaPLt5
         +3o0Wjk1AUtf+CGnu3J8Nl39Ql758ijJqeJW8yrUwMvGmB0MOtkzbkE/xldFsVtvgYuc
         f3SJPDnxryK1VQNzIZcZuX3pclSPPPf8684umAJHNuO2zzRZ6TatELm9GBbyz9qjOv9i
         +4ylZ0quzN3IzPqHrfW0JUxQ73QJrvxrH8caEivh0ERYh01uLIUsCwcVkWPsfQMd/8ob
         83de94uJ6s6ZBcGJH6Ao/cLc32J/RQ8LDa7B75PPZZZX+bHBy4Yvic5EblVxVk2YNac9
         03Hw==
X-Gm-Message-State: APuU4Z9amZ+VVAQTfDTS9LRef0zue6Nz8X83diDntrGcD+lGjpsOeuoL
	iMYr9N7/OUbu6TpGmb8ANurYZveX8AGaFgoVFovBw0eHP/gDwVVu9Uk79cYHyT9DwkTeoQd8xIB
	aVDJzgqah6HD9mPhKRBsTE4DAlNi1zI6USaiIFs0iHUC/aqoIXLfonSHSs7hoCw==
X-Gm-Gg: AZFdTZdzc7zgn8HoIHouqAepou8zrLOsmfJXvuRZO7pRS4nf0OD5wMWJQfZ/x5KDDqz
	l9Jt8yU77jnmzHgfeF3SpicztIDbX77Rb9bHNC438On9RMyTAtkrQhziBdKaraA1x82vrQth8SF
	FRXvK2gID45CqHFZx2tNcppSA7z2Tygs751FalYpi4C8cj4g0n2/H7mioQ/IjFFP3oyI/V/FPbX
	wqfrGbjB+WjJ5kl8XSYQNAsCarN9l0zi/lp5Hpo3CkrxKLqL7mGZ8A3DsdzryXjSrMkW4ohXRFq
	TWGFVutQG7d0+9sTmkffl7+X3X7MA0sIPlWgy3mnf9F/0lygy40Vdc8Hr7MdA6bgfXWf/OOwOjN
	DMdzE0eEUimEJC3g1QPZtujCeZ64N5NEuY4o=
X-Received: by 2002:a05:6870:390c:b0:4ad:2118:4adb with SMTP id
 586e51a60fabf-4bc82489bbdmr43319958fac.4.1795963034845; Sun, 29 Nov 2026
 06:37:14 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128-b4-ext4-eintr-v1-1-dc38ab39d1e7@northecho.dev>
 <sashiko-outbox-239322@kernel.org> <CALgo1C9+s+g35HRv2krQaM8LO7-1Yo15d0nAVoze7ncfn31E2w@mail.gmail.com>
In-Reply-To: <CALgo1C9+s+g35HRv2krQaM8LO7-1Yo15d0nAVoze7ncfn31E2w@mail.gmail.com>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 29 Nov 2026 09:37:03 -0500
X-Gm-Features: Aa3M54pyL0GxzDA3_LFtOpAgQ7ybkSoosc2sqYgeNuS4Nhya27egGOlCLJA1Wxw
Message-ID: <CALgo1C_Yc59vzJax_t1rwAVbkUM0z4ynjUXMMetUX=E7BBOHag@mail.gmail.com>
Subject: Re: [PATCH] ext4: do not report interrupted truncate as filesystem error
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, yi.zhang@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 8:48 AM Christopher Lusk wrote:
> I think the zeroing should move before that point, as
> ext4_truncate_up() already does. Zhang Yi, does that match what you
> intended for the iomap path, or would you prefer a different approach?

Some lab data on the two options. Each result is three runs in which a
kernel probe confirmed that ext4_block_zero_eof() returned -EINTR. Every
hit was a truncate-down, not the truncate-up that v1 described. The base
was the ext4 dev tree at aceadbccd428, mounted with buffered_iomap.

Returning -EINTR from ext4_setattr() without ext4_std_error(), leaving
the orphan record for the next mount:
- orphan_file: a later remount,ro logs "Orphan file not empty on
  read-only fs"; deleting the file and remounting logs "bad orphan
  inode". Both leave the filesystem read-only.
- ^orphan_file: remount,rw after a remount,ro is refused ("unprocessed
  orphan inode list"); deleting the file and remounting fails the mount
  with "bad orphan inode", although e2fsck -fn reports the filesystem
  clean.

Zeroing the new EOF block in ext4_truncate_down() before the orphan
record and the new size are committed, and skipping the second zeroing
in ext4_truncate() for that caller: the interrupted shrink leaves the
file unchanged, with no errors, clean remounts and a clean e2fsck, for
both orphan formats.

That change also affects the non-iomap path, so I'll run xfstests on it
before sending anything. I can post it as an RFC if the direction looks
right.

Thanks,
Christopher

On Sun, Nov 29, 2026 at 8:48=E2=80=AFAM Christopher Lusk <clusk@northecho.d=
ev> wrote:
>
> Subject: Re: [PATCH] ext4: do not report interrupted truncate as
> filesystem error
>
> On Sun, Nov 29, 2026 at 04:54 UTC, sashiko-bot wrote:
> > - [High] ext4: incomplete truncate-down and orphan corruption in
> > __ext4_std_error()
> > - [High] ext4: infinite loop in ext4_orphan_cleanup() on -EINTR in
> > __ext4_std_error()
>
> Both points are correct, so please don't apply this patch.
>
> Suppressing the error in __ext4_std_error() hides it from callers that
> rely on EXT4_ERROR_FS. ext4_orphan_cleanup() can then loop forever, and
> an interrupted truncate-down leaves the filesystem writable with its
> orphan entry leaked.
>
> The test claim in the notes was also too strong. The validator stopped
> after the first kill without confirming that iomap_write_begin()
> returned -EINTR, so "clean in 3/3 runs" does not show the path was
> exercised.
>
> v2 will handle the error at the caller. Truncate-up fails before
> anything is committed, so ext4_setattr() can simply return -EINTR
> there. Truncate-down zeroes the tail only after the new size and the
> orphan entry are committed. I think the zeroing should move before
> that point, as ext4_truncate_up() already does. Zhang Yi, does that
> match what you intended for the iomap path, or would you prefer a
> different approach?
>
> Thanks,
> Christopher
>
> On Sat, Nov 28, 2026 at 11:54=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] ext4: incomplete truncate-down and orphan corruption in
> >   __ext4_std_error()
> > - [High] ext4: infinite loop in ext4_orphan_cleanup() on -EINTR in
> >   __ext4_std_error()
> > --
> >
> > commit 58e5e8252974ec4aca8d6342e1b1e890589567bb
> > Author: Christopher Lusk <clusk@northecho.dev>
> >
> > ext4: do not report interrupted truncate as filesystem error
> >
> > This commit ignores -EINTR in __ext4_std_error() when a fatal signal is
> > pending on current.
> >
> > > diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> > > index 880f664d6c04b..112dfae7a7386 100644
> > > --- a/fs/ext4/super.c
> > > +++ b/fs/ext4/super.c
> >
> > [ ... ]
> >
> > > @@ -1022,6 +1023,9 @@ void __ext4_std_error(struct super_block *sb, c=
onst char *function,
> > >       if (errno =3D=3D -EROFS && journal_current_handle() =3D=3D NULL=
 && sb_rdonly(sb))
> > >               return;
> > >
> > > +     if (errno =3D=3D -EINTR && fatal_signal_pending(current))
> > > +             return;
> >
> > [Severity: High]
> > Can ignoring -EINTR here leave a file half-truncated and leak its on-di=
sk
> > orphan entry when a shrinking truncate is interrupted?
> >
> > Unlike ext4_truncate_up(), ext4_truncate_down() first commits a transac=
tion
> > that adds the inode to the on-disk orphan list and shrinks i_size and
> > i_disksize, and only then calls ext4_truncate().  On buffered_iomap, wh=
en
> > the new size is not block-aligned, ext4_truncate() calls
> > ext4_block_zero_eof() -> ... -> iomap_write_begin(), which returns -EIN=
TR
> > if a fatal signal is pending, aborting before freeing blocks past EOF o=
r
> > removing the on-disk orphan entry:
> >
> > fs/ext4/inode.c:ext4_truncate_down() {
> >     ...
> >         if (ext4_handle_valid(handle)) {
> >                 ret =3D ext4_orphan_add(handle, inode);
> >                 *orphan =3D 1;
> >     ...
> >         i_size_write(inode, newsize);
> >         __ext4_set_i_disksize(inode, newsize);
> >         up_write(&EXT4_I(inode)->i_data_sem);
> >
> >         ret =3D ext4_mark_inode_dirty(handle, inode);
> >         ext4_journal_stop(handle);
> >     ...
> >         truncate_pagecache(inode, newsize);
> >         return ext4_truncate(inode);
> > }
> >
> > ext4_setattr() then runs ext4_orphan_del(NULL, inode), which clears onl=
y
> > the in-memory orphan state and relies on ext4_std_error() to mark the
> > filesystem in error.  Returning early from __ext4_std_error() leaves th=
e
> > filesystem read-write with blocks still allocated past i_disksize, an
> > unzeroed tail block, and a leaked on-disk orphan slot (causing a later
> > read-only remount or freeze to fail with EFSCORRUPTED in
> > ext4_mark_recovery_complete()).
> >
> > [Severity: High]
> > Could returning early here also cause an infinite loop in
> > ext4_orphan_cleanup() if the mount or remount task has a fatal signal
> > pending?
> >
> > When recovering a linked orphan (inode->i_nlink > 0) with a
> > non-block-aligned i_size on the superblock orphan list,
> > ext4_process_orphan() calls ext4_truncate(), which fails with -EINTR in
> > ext4_block_zero_eof() before updating es->s_last_orphan:
> >
> > fs/ext4/orphan.c:ext4_process_orphan() {
> >     ...
> >                 ret =3D ext4_truncate(inode);
> >                 if (ret) {
> >                         ext4_orphan_del(NULL, inode);
> >                         ext4_std_error(inode->i_sb, ret);
> >                 }
> >     ...
> > }
> >
> > ext4_orphan_del(NULL, inode) only unlinks the in-memory list entry, and
> > the while (es->s_last_orphan) loop in ext4_orphan_cleanup() relies on
> > EXT4_ERROR_FS being set by ext4_std_error() to break out.  Without
> > EXT4_ERROR_FS, es->s_last_orphan never advances and the loop spins
> > forever on the same inode.
> >
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-b4-ext=
4-eintr-v1-1-dc38ab39d1e7@northecho.dev?part=3D1
