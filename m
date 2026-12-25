Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798241082;
	b=qZEUwh/Hq+e03a+7DbKbccLl7JgVXsuFBquGYQ55a5sliS86De9lGbCteq0lO8vzeyRF
	 abjVQG2H1t7sspxkAB3SyTF5n+N8cpxvkf2jWhtmWs3fy2r3TzZl0Pgft2xJncij81XQ6
	 0b7TssLxM322zA4LbYwKfoXFuiJejMOjA8srznihl6np4pmys1kfTrNEcR4dK4JYw8vmf
	 1g8DQ9oe/fZH71kWr0CS2yweBeOmVIRQuEAXfJEf5yzQAVX7urMI1MlruMrnmhsxNopx+
	 xNdC4sv8mTefTqvBB8EAucPi8Iz0laX6g7LPNvE/VDI/WZs2+J4V2VUJtf2qSbCF+Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vTH41ueVbd6+H9hv4ivcIuwL/Pyo3bTI72UbTl25eOg=;
	b=CUiLSsULsWHEmK6HwoOeDPy1+D+rWKV0E5Lgv6Xvl6sTIeOo9W3I5tV0eMrAAkWb4GGI
	 33odzJ0I8KE/hDl19afRnzWKTMwbSRnJzXBjtvuyBKHyAdQZmEyCJHAHGh6DHIBEyJOKB
	 TDzZA/GumhZgyZh51mVcsofMs00uVCg/IlhTzJb66Asa2otmbgTKqKn2hiz/5x6f8ZFam
	 9qRcc++AisyVObbxbWSsT3zm0o+ps97+1qdMrfWYZdOYQ9TPlJrmCC2BXmS7L0+07/mb8
	 3fWQ8/ok8viF2KOOqP9uOwagRVl338FuuSHrcq7eyuPrUU50bcZqh+/89o4eW8pLahA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLH2O7Y3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37DC606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLH2O7Y3
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso3704798a12.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 15:24:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798241080; cv=none;
        d=google.com; s=arc-20260327;
        b=V6mJcylOKsOiXJZjs8JwciKie+vXKT3gpzYISU+8mt8jzgUeUexFq0SLSI7MPZrdxZ
         1mCNNonnTvJ5j6pqITQpTxiR5ENgVDBQsCL1+3vlOPADuqfRGrifcXoeHmaECBIX/HgV
         cDdO9xpyG/UbWie+twmDc8R+N2LMW0IIvUB5yW4qzyGuM+D0KlPTTbLtkoLJgxxgkj0L
         4xFgTOvPdhRLGXImvrMQyUJm/TdWyd6XmztQzym9Bzj1FzK+keZjmY/TFQUJegt2oHJ8
         ArmAMOAgVLx6HJk+lzX1K9sy5VKNJHCqQ1qM1eINYluu22IVJrwKwOV1ij5EAFZFEQ5/
         94QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vTH41ueVbd6+H9hv4ivcIuwL/Pyo3bTI72UbTl25eOg=;
        fh=XrgLAaBvFPPNKAZ4bOG4WOANJCuT0ZHAzj3WlDVLakM=;
        b=HH9cM7PwhzpU/fVt7wfoWa8IMyEz3hPQ/yj8vEiP1cYZcJBWKizw+iAXmzHyB7umf8
         FpxzOjXCgsOejuVdpFFz7KHMsw2b0zBysdlnR7rBS1GIWALOO/3yJBHNRaXWzkgVFXid
         5pJZ9tL+GBJlN2oSOMzLxTT3zgK0jES05xBmeN0pIELp0dNym5NtimUa5rpQTaq7W70U
         H27VohB4mSneGUdcZXmrLZDv9l1NehSfDC2+8BlhW6sEdaK3MKsut2518Pin8f6/ZgLP
         AFs3b4cD0WFFC/H9+3YwS0v190UplxP3MYKDDxrokA0q4XHaAlxouswK4Y34GH6IkL6h
         inkA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241080; x=1798845880; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vTH41ueVbd6+H9hv4ivcIuwL/Pyo3bTI72UbTl25eOg=;
        b=jLH2O7Y30N5DAgb0J8OoJHZFJd7yyvKUHDFw7JhDcW2xOZ1HgLddNgYNQpCGesV04c
         9GQA5/aCv5d0U189qP1wU1ju2Yy46mMzsNsDoRyUXJZ+O7cDX1YYoGnFlgDBVmdLjUgS
         1u1Z+quHRABNquUjQBL6Z6Fapuz7UdghsJG79XdzgfAV3V94QTIEfcDswhPvM4vdJzNv
         4PeNFm7IyA0p2KU6dodXX82KWHf3yRltfglkyHAkE/Is4r8IlOEhL8cVkbq+SsMcOKxr
         xIMViMYtMYagVpdKDiMXo2BYD2f4BaK2hmAKIw7qn9cn7bO/y7XFkWZfioQQxnC8VGWF
         nsCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241080; x=1798845880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vTH41ueVbd6+H9hv4ivcIuwL/Pyo3bTI72UbTl25eOg=;
        b=HJ3nNFN2ql+4Y2AWZ3nLCQCu5/VWXikZhJQHHXHTjtTSeJrhWBeW7TSdfPAJtNdQrL
         s8h8RiRy65UZ2D3HTu6RGg603lkJFo3XVzsYePKHaDgwD1KC0zUbp7xB6LOUoSOYB/vY
         1j5JVOSOeQtaq5Xxb/XcI6Dd7re2bphq/XRnjBoncqZAqbQs/2eD2EFlDjIlDg+2dL3M
         mIi2sN6FR8zyNAuS7AdFYs2iswRCtTvn5x3jJQFhq8ZYL+M6SRNPmodt2zRL5//6oaxj
         COHvEmepQSi6V4FYz51Pd3aa8gvmniunjxjnyul9UToa4aFET+nbwMvbspkg0+/+PjVG
         JkNg==
X-Gm-Message-State: AB4q+uG8PdKRctTYOUOdkFRhxKn93UPXmzD+CqjyLHSVJf9hgmyMRAqP
	gDfLvaHJKVqc8WLkiMc1Adu3lWOotUxLxinYlX8TsQkxgivoi6Nwyg51IQAAga2fzStAqm2bsIX
	DI0P4HNZ/Ekg9YyGnNCegYNGeDJCnfmypC/WL1Xmdjg==
X-Gm-Gg: AZFdTZc2v+OMOwX5IaT7U+Jrm1y0K6/9FXAljcjMuuywOqwcd15nZYgZ6bGEorxUZGw
	kLo1tq1/aoLy1f7ysfF9nc5yQ2VfvDJfXyCDp9w2TvkkqbPfcjyQEGEKX3nAUE71fIRghwxllk/
	oSdjW6VT2LHazNaCGlY3QrD/nhnEPlGICj+E+Ti7UOQ1eTCHD+E/swpGQy7nvuRlH+CJdu5x+NF
	kYCsMz/rmAddXIgJNnDqct7YE2lxzTj/lGwf6QUESjqvsfHEAE1g0UcFDKULal60WVUuCXgBUG9
	zMhngGeUKh46ojSA3kHloPov6GUXBnF9UwZvKih3gPFYmynGkwbO/1vbLLISu5j5dhyyXlyN4Vq
	ff6vu78Qa/WO1BjbxcFNXK1ODqCH3qkLi4Gk3ihClvuzj8Cm+WairJnQShtpujefhwWLcnOW4ba
	egEo5U8lW9jzjbb3uDSA3LOjmRzVnJYzepHcvu/doXYY3CJPXpMdesASjtjS59V3wtrBEL
X-Received: by 2002:a05:6402:5003:b0:6b8:854:da16 with SMTP id
 4fb4d7f45d1cf-6d2ffabcff3mr6639658a12.18.1798241079743; Fri, 25 Dec 2026
 15:24:39 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225222027.74138-1-mike.michalo@gmail.com> <sashiko-outbox-288497@kernel.org>
In-Reply-To: <sashiko-outbox-288497@kernel.org>
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Date: Sat, 26 Dec 2026 01:24:28 +0200
X-Gm-Features: Aa3M54ppf65wUkVU72CcjWoKlFBEqN_gcXvrVdYnZlGILrWfvu8koDZPPewTSEc
Message-ID: <CAO+rqLgxNuVaxspuvexHpqmr-u-nn=HRtXCUD6TZKU9j3bb2hg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] ksmbd: do not turn the ACL mask into group permissions
To: sashiko-reviews@lists.linux.dev
Cc: linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namjae!

I checked the Sashiko comments on v4 against the old code, on tmpfs.

- An allow ACE followed by a deny ACE for the same user: this is real. On a
  0640 file, "allow bob: Delete, deny bob: Read" still gives bob read. The
  old code does the same. I will fix it in v5.

- The owner and group bits of i_mode, and the ACL mask, are not updated fro=
m
  the DACL: also real, but the old code does the same. On a 0606 file,
  "deny bob: Write" has no effect, because the mask stays empty. The patch
  does not grant anything new here. Changing this also changes what allow
  ACEs do, so I would prefer a separate patch.

- set_posix_acl() skips the hooks of vfs_remove_acl(): this is new in v4.
  From reading the code, SELinux and Smack make the same check in
  notify_change(), which now runs just before it. nfsd also calls
  set_posix_acl() directly. I can add a line about it to the commit message=
.

- A chmod at the same time as the SD is set can be overwritten. The window
  is small and the old code has it too.

There are also two regressions in v4. Please do not apply v4:

- Setting an SD fails with STATUS_FILE_LOCK_CONFLICT if the file has a POSI=
X
  ACL and an NFS client holds a delegation. The old code waited for it.
- On a directory, a DACL with an ACE for the group but none for the owner,
  sent without a group SID, gives a default ACL with "user::---". The owner
  then cannot open new files in it.

I have a v5 that fixes both, and the first point above. Shall I send it, or
do you have other comments first?

Best,
Michalis

On Sat, Dec 26, 2026 at 12:38=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ksmbd: set_info_sec() mutates ACL mask and mode without
>   rollback on error
> - [Medium] ksmbd: set_info_sec() amplifies metadata transactions under
>   inode_lock()
> - [Medium] ksmbd: remove_posix_acl() bypasses LSM, EVM/IMA, and fsnotify
>   hooks
> --
>
> commit 71ab1180634aa7a301edfbddc55732e0a2920935
> Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
>
> ksmbd: do not turn the ACL mask into group permissions
>
> This commit changes set_info_sec() to read the owning group's effective
> permissions, update the mode before removing existing POSIX ACLs via
> set_posix_acl(), and perform the mode and ACL updates under one inode loc=
k.
>
> > diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> > index 75ad9a6148fd7..27c03dfc00fa4 100644
> > --- a/fs/smb/server/smbacl.c
> > +++ b/fs/smb/server/smbacl.c
> > @@ -1490,6 +1490,103 @@ static unsigned int smb_parent_derived_rights(s=
truct ksmbd_conn *conn,
>
> [ ... ]
>
> > +static int remove_posix_acl(const struct mnt_idmap *idmap,
> > +                         struct dentry *dentry, int type)
> > +{
> > +     int rc =3D set_posix_acl(idmap, dentry, type, NULL);
> > +
> > +     return rc =3D=3D -ENODATA || rc =3D=3D -EOPNOTSUPP ? 0 : rc;
> > +}
>
> [Severity: Medium]
> Does calling set_posix_acl(..., NULL) directly here bypass the LSM, EVM/I=
MA,
> and fsnotify hooks that vfs_remove_acl() previously ran?
>
> On an inode with an EVM portable immutable signature, evm_inode_remove_ac=
l()
> rejects ACL removal with -EPERM, but the preceding notify_change() passes
> evm_inode_setattr() when uid, gid, and mode are unchanged.  An SMB client
> owning the file can thus strip its POSIX ACLs via SMB2_SET_INFO.
>
> Skipping security_inode_remove_acl() also misses ima_inode_remove_acl(),
> leaving IMA appraisal and measurement flags stale, and omits fsnotify_xat=
tr()
> after removal when no new access ACL is installed.
>
> [ ... ]
>
> > @@ -1585,37 +1688,29 @@ int set_info_sec(struct ksmbd_conn *conn, struc=
t ksmbd_tree_connect *tcon,
>
> [ ... ]
>
> >       inode_lock(inode);
> > -     rc =3D notify_change(idmap, path->dentry, &newattrs, NULL);
> > +     if (!fattr.cf_posix_mode) {
> > +             rc =3D get_group_mode(idmap, path, &fattr.cf_group_mode);
> > +             newattrs.ia_mode =3D (mode & ~0070) | fattr.cf_group_mode=
;
> > +     }
> > +     if (!rc)
> > +             rc =3D notify_change(idmap, path->dentry, &newattrs, NULL=
);
> > +     if (!rc)
> > +             rc =3D replace_posix_acls(idmap, path, &fattr, mode);
> >       inode_unlock(inode);
>
> [Severity: Medium]
> Can a failure in replace_posix_acls() leave the existing POSIX ACL mask
> permanently shrunk on disk?
>
> Because notify_change() runs with ATTR_MODE while the old access ACL is s=
till
> attached, posix_acl_chmod() persists its ACL_MASK shrunk to cf_group_mode=
.
> If remove_posix_acl() then fails (e.g. -ENOSPC or -EIO), set_info_sec() e=
xits
> without rollback, revoking named-entry access in the old ACL.
>
> Similarly, if set_posix_acl() installs the new access ACL in
> replace_posix_acls() and the trailing notify_change() fails, the new ACL
> stays active (with cleared owner bits if the DACL lacked an owner ACE) wh=
ile
> security.NTACL is not updated.
>
> [Severity: Medium]
> Won't this sequence add several redundant journaled transactions while ho=
lding
> exclusive inode_lock(inode)?
>
> Calling notify_change() with ATTR_MODE before remove_posix_acl() triggers
> posix_acl_chmod() to rewrite the old ACL right before deleting it.  When =
a new
> ACL is installed, the trailing notify_change() in replace_posix_acls() ca=
uses
> a second setattr and posix_acl_chmod() write.
>
> In addition, remove_posix_acl() calls set_posix_acl(..., NULL) unconditio=
nally
> even when no ACL exists, which still starts a journal transaction on ext4=
,
> btrfs, and XFS.  On directories, holding exclusive inode->i_rwsem across =
all
> of these writes serializes concurrent lookups, readdir, and file creation=
s.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225222027.74=
138-1-mike.michalo@gmail.com?part=3D1
