Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949493;
	b=FbJUywlz4YRrRl5BgZVB4afVquFBmh7mS03pRy869B5wNSpwM3mLGaFNVS4oAa7UrQH5
	 tst4Sd9TkazAn6uv2xnYqc+kqTxgcjn76cYZN3sUY6S/O8PIXzcFD/Wpw+QSfw+ouERE1
	 QPD4Tt7sjjNxFm+dxdt6SpeiQgIUWek+UeIqUUIxyNFux1eNHEy2DnZJOFFN8z9B77SOc
	 Fj3sFS1Ab+BNC9b+PyPEPeVl1werZkvTtwm7aWk+36b6K7K4rhfCg1PuXVAbgQE+pcy5D
	 xHhOmv2LuJ/uWxPf3OKnvNADMh3ffCCaKdjh+LnVLQzl+Be31UBnLsGSq51S9sCZyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949493;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ydxAY5v0oGMDdQ+3gFiuS+NiVeEkXmdYSnpXJQhCX8I=;
	b=5CjtTVAbAgTRxbKfv0T7WSEUEaWD5T47+d3bJDEE5tsZip9GNOuQI56sDHurquw3FKGa
	 2fRv+AgmDHLGenG/WNEiD3aAwst2AorUcCVJQ1PaqpT7F05dvNcBrhLbIYegF51uiyygO
	 AD37f4EdZDkmNJnhJPSe1tMufvMhBLEFCjhdzsrdhXpv9TILpdyYtEpJhMkca4/RSUcBb
	 LPf5yTlTClFzpgjxVFLJbXKM9r/fCy7J/hmfKruX6jxBK+91Z0kSWs3kXaA+RcSGaCXo/
	 4qIEnDk/tLDXOW+q1xVFHJpb/uVKEcLZb28CJN8xxaDmxe8h3VMgPrO/rQCz9zabXyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/Z97isk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4F8606A684
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 14:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/Z97isk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FF091F000DE
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 14:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797949493;
	bh=ydxAY5v0oGMDdQ+3gFiuS+NiVeEkXmdYSnpXJQhCX8I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=m/Z97iskDeADPqwhue+x1H5eoI/JqxS4+hFKvr3vSWK7HAz+Dy1/gcCHv14k1H4sZ
	 KNdUVXd3W1ADWWAyPGszwftguPQbl221bVNw4f4AvIr9ciPKrh2Oi/ia1Jc68a7nb9
	 ShZLvwRGewF/VD5/3mEAHxJgyQ/dxDC0/f/lmoyKeNjy6P9YY02m+/QS4tVFTSyow0
	 XT2EuvJ1b/kX1L/Q1Y2HI1yNm+oH5M86WhCMoRKbW7Ux+5vTm9IWskLyRwk20N7k2z
	 17gQwlZ130wmpL9kZcX7zGr70xQCfzHrGKEHmi674USVOgWQ66HQs2A6g8uMsU85/9
	 9qNcr69OYHUNw==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d3aed79e43so503168a12.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 06:24:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErETi6gQvPxTlCUK3bqXj2XlFIDxoQK8vXZfZl0IvpiLpxCbkdvh69mcO9UeLbMX//QeiUlVr72Xfr8cfAC6rc0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFesEjdf5CEiaZ4Tis//JMRUhqxhRARVES7GMNevvSe+9MaXRJG
	DnL0CDbupQBIF9Je3+tSMnQY2L64h0nRS97nuDWAd/qJoAY3QRobSMPp6BcrDtmwnv+Kb9Ohprp
	BUqIzOuu8Kaa/90yvSWo0Ge0UvAEF6DM=
X-Received: by 2002:a05:6402:3647:b0:6b9:c43d:893 with SMTP id
 4fb4d7f45d1cf-6d30045ec63mr1678117a12.35.1797949492204; Tue, 22 Dec 2026
 06:24:52 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221051409.1009-1-sid753855@gmail.com> <20261222133936.487-1-sid753855@gmail.com>
 <20261222133936.487-2-sid753855@gmail.com> <sashiko-outbox-284429@kernel.org>
In-Reply-To: <sashiko-outbox-284429@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 23:24:39 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_nzL5DMp8ma0Amm-W2x9Rp+69WAG_XaPdppLUSHc97eQ@mail.gmail.com>
X-Gm-Features: Aa3M54pWmNOresg4BKkYUGumrXs7Pd0_NqMKiENkgs4MFbfZtzNKTOJzSvZer8c
Message-ID: <CAKYAXd_nzL5DMp8ma0Amm-W2x9Rp+69WAG_XaPdppLUSHc97eQ@mail.gmail.com>
Subject: Re: [PATCH v9 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
To: Hyeonwoo So <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 10:56=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ksmbd: parse_dacl() -ENOENT drops owner, group, and
>   DACL_PROTECTED
> - [Low] ksmbd: Fixes trailer cites unknown commit SHA 818336c6eff7
> --
Please fix two review comments from Sashiko.

Thanks.
>
> commit 15238eac1edad6a7c3a54f51c44baa9f6a031e76
> Author: Hyeonwoo So <sid753855@gmail.com>
>
> > ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
> >
> > smb2_create_sd_buffer() unconditionally passes posix_open=3Dtrue to
> > set_info_sec(), which allows any authenticated SMB2 client to inject
> > SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
> > context, even without negotiating POSIX extensions.
> >
> > When posix_open is true, parse_dacl() honours sid_unix_NFS_mode ACEs
> > (ACCESS_ALLOWED, num_subauth =3D=3D 3), applies the full 07777 mask and
> > returns early, leaving the ACE in sd for ksmbd_sd_encode() to persist
> > in security.NTACL.  On a non-POSIX create this has four effects:
> >
> >   1. SUID/SGID/sticky bits reach the inode via notify_change().
> >   2. parse_dacl() returns early, skipping all subsequent Windows ACEs
> >      and leaving cf_acls/cf_dacls empty.
> >   3. Inherited POSIX ACLs are removed by ksmbd_vfs_remove_acl_xattrs()
> >      without replacements.
> >   4. The NFS mode ACE is stored in security.NTACL, letting
> >      build_sec_desc() return it verbatim on SMB2_QUERY_INFO so a cifs
> >      client mounted with modefromsid reads back the SUID bits, and
> >      smb_inherit_dacl() propagates it to children.
> >
> > Thread the actual posix_ctxt from smb2_open() through
> > smb2_create_sd_buffer() and set_info_sec() into parse_sec_desc() and
> > parse_dacl().  Add a strip_nfs_mode flag, set only when type_check &&
> > !posix_open (i.e. non-POSIX CREATE), so the SET_INFO path is not
> > affected.
> >
> > When strip_nfs_mode is set and parse_dacl() sees NFS mode ACEs, it
> > skips applying the mode, strips the matching ACEs from sd->aces[],
> > and -- when stripping removes every ACE -- returns -ENOENT so that
> > smb2_open() takes the usual inheritance path instead of storing a
> > DACL-absent SD.
> >
> > This was found with AI assistance.
> >
> > Fixes: 818336c6eff7 ("ksmbd: apply POSIX mode ACEs in security updates"=
)
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
>
> [Severity: Low]
> The Fixes trailer cites 818336c6eff7 ("ksmbd: apply POSIX mode ACEs in
> security updates"), which cannot be resolved in the repository; the commi=
t
> with that subject is cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in secur=
ity
> updates").
>
> Also, set_info_sec() already skips storing KSMBD_ACL_ABSENT SDs on create=
;
> without -ENOENT, sd->dacl stays KSMBD_ACL_PRESENT with sd->num_aces =3D=
=3D 0,
> which encodes an empty (deny-all) DACL rather than a DACL-absent SD.
>
> [ ... ]
>
> > diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> > index 25a7e3c5e664e..3f3405fe153b5 100644
> > --- a/fs/smb/server/smbacl.c
> > +++ b/fs/smb/server/smbacl.c
>
> [ ... ]
>
> > @@ -499,7 +502,35 @@ static int parse_dacl(const struct mnt_idmap *idma=
p,
> >                               ((acl_mode & 0700) >> 6) | 0004;
> >               }
> >       }
> > -     if (fattr->cf_posix_mode) {
> > +     /*
> > +      * On non-POSIX creates, strip NFS mode ACEs from sd so
> > +      * ksmbd_sd_encode() does not persist them in security.NTACL.
> > +      * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
> > +      * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
> > +      * clients are left intact.  When stripping removes all ACEs,
> > +      * return -ENOENT so smb2_open() takes the inheritance path.
> > +      */
> > +     if (strip_nfs_mode && fattr->cf_posix_mode) {
> > +             unsigned int j =3D 0;
> > +
> > +             for (i =3D 0; i < sd->num_aces; i++) {
> > +                     if (sd->aces[i].type =3D=3D ACCESS_ALLOWED &&
> > +                         sd->aces[i].sid->num_subauth =3D=3D 3 &&
> > +                         !compare_sids(sd->aces[i].sid,
> > +                                       &sid_unix_NFS_mode))
> > +                             continue;
> > +                     if (j !=3D i)
> > +                             sd->aces[j] =3D sd->aces[i];
> > +                     j++;
> > +             }
> > +             sd->num_aces =3D j;
> > +             if (!j) {
> > +                     fattr->cf_posix_mode =3D false;
> > +                     ret =3D -ENOENT;
> > +                     goto out;
> > +             }
> > +     }
>
> [Severity: Medium]
> Does returning -ENOENT here drop the client's owner, group, and
> DACL_PROTECTED?
>
> Before calling parse_dacl(), parse_sec_desc() decodes sd->owner into
> fattr->cf_uid, sd->group into fattr->cf_gid, and DACL_PROTECTED into
> sd->control.  If a non-POSIX create sends an SMB2_CREATE_SD_BUFFER whose
> DACL contains only ACCESS_ALLOWED NFS mode ACEs, returning -ENOENT causes
> parse_sec_desc() to abort and free sd, and set_info_sec() returns before
> calling notify_change(), silently discarding the requested owner and grou=
p.
>
> smb2_open() then treats -ENOENT from smb2_create_sd_buffer() as if no SD
> context was supplied and falls back to smb_inherit_dacl(), which ignores
> DACL_PROTECTED and inherits the parent directory's ACEs, owner, and group=
.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222133936.48=
7-1-sid753855@gmail.com?part=3D1
>
