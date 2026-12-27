Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798342216;
	b=34IrUhx27DF8h1n/l+MGXvk4bJrEYGgl3mEsxeWLmzP7Mtjb5Zxz5DWRj0wGL3oeBhGz
	 RlKpv2oe054XXZy7LsGLf/5+Rauy8xx44KVI2euORy/Hz3CfO+Gz+X3+Hb4puxnQ5NTaC
	 ZiqsvsV+1uC8BekBrLzrIzRJbDjBrbrRlGmn90rFrz/hr1BWkp8AfC22Hi5hGXuC0gh5s
	 nX4FHnCjni9sMuHiNa4zfmStUFUyEgGa4SjACzFxRrtRTz8d5i7AP/cthZEmkt0KUyQ/3
	 qx3W1m0773VMiwBmlbcTvAqUQ/313d17muqLsNUgGsMG6Xib4BIB/s1heG2DxetCMyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798342216;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UQ4TQpwVzyYE0IPHg4MUkZz8hzUkrWCwiMCbom3QtXk=;
	b=vB0LFb/zarFQGWTzrCsfcjKzGuDRgQwcAl4YtX8LjXExdYL95oCU1Y0Ac/HrkxC6Q8ax
	 +cBDSgEOVoLjGvYj2eYRlAQQ3BocODebdnQiLVk7Sw2kiw4Hf/atblq1T01vnOppgCrkI
	 diZNiaWskka8+81zmFTSKRzhhFRohivhqsngQ/wpUaVOp60VGjtCPtaY1HIsp/uq+8QLl
	 RTn81sbgS5gmgef2Gc7/yz6/vOhQxYx/Spz8WFvz925DpaEA9xBPHh6/qqWoNBRXIk/MU
	 sBWNo8cYxu0ZTVJo2HGzVq5A6mBM0FsrhS8XSCBB+04eZQTA339RMs6Z3cdvHyPyXww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmxtO2rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C39606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 03:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmxtO2rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD79A1F000DA
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 03:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798342215;
	bh=UQ4TQpwVzyYE0IPHg4MUkZz8hzUkrWCwiMCbom3QtXk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jmxtO2rxSJbjwnXjvXjgLNgOLt9FTO9PrcPq85rRqegX/nLoje3gs002iqspFl8Zo
	 /o0POB3rLFHSRVJhdfk1RV299SL0vUYBCY12aFzivs7hMiNdOC0vp8s2o0I/AE5Jpk
	 TWIOnGXz6KvnZ6KmVm6VOGEEZWH93mHFntSr0I+Ud2Jn8cfbfwdvvX5rxA1BZKs/fj
	 rXXoiXiRYw7aSqNP+ZKfwtaxYWHOcZ5ZC3V7/0bqblx22Gb/DlFnTbXO79IK3XErOU
	 tK3XJlDBYiPR8ReHGmG5M7ERk5g5jvk4r0ywx1Nh7JqUnriXaBdI1u03cIO63bT0kP
	 5hrs7vUJot/4A==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59f95a796eso484616866b.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 19:30:15 -0800 (PST)
X-Gm-Message-State: AB4q+uGIu6L491bAgB0pmhQSWagjd75KPLGNyP6LNNfw98rFPtOaN2bw
	bUVerB/ULggWsmW0TgHzAmRgwzNfmqMa27Eji/1doWUh9n7nNAuV8JU1NHthmNQe48+rMWsiGQP
	0nQ+QDmca+xTPOqUQPJVHDUwmRZPNzEk=
X-Received: by 2002:a17:907:2d86:b0:c56:81ad:3103 with SMTP id
 a640c23a62f3a-c59ea82a1aemr927984766b.34.1798342214423; Sat, 26 Dec 2026
 19:30:14 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225222027.74138-1-mike.michalo@gmail.com>
 <sashiko-outbox-288497@kernel.org> <CAO+rqLgxNuVaxspuvexHpqmr-u-nn=HRtXCUD6TZKU9j3bb2hg@mail.gmail.com>
In-Reply-To: <CAO+rqLgxNuVaxspuvexHpqmr-u-nn=HRtXCUD6TZKU9j3bb2hg@mail.gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 27 Dec 2026 12:30:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-LjDQD9JJK2NyEXP3tynjuBSE6kf=K940nLf0R8huS4A@mail.gmail.com>
X-Gm-Features: Aa3M54ovBQ70qd5VOll8xLrYhNnXIchT9IZsKKRwVA3ucTQw-UuqD7zmiv6p70Q
Message-ID: <CAKYAXd-LjDQD9JJK2NyEXP3tynjuBSE6kf=K940nLf0R8huS4A@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] ksmbd: do not turn the ACL mask into group permissions
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 8:24=E2=80=AFAM Michail Andreas Michalopoulos
<mike.michalo@gmail.com> wrote:
>
> Hi Namjae!
>
> I checked the Sashiko comments on v4 against the old code, on tmpfs.
>
> - An allow ACE followed by a deny ACE for the same user: this is real. On=
 a
>   0640 file, "allow bob: Delete, deny bob: Read" still gives bob read. Th=
e
>   old code does the same. I will fix it in v5.
>
> - The owner and group bits of i_mode, and the ACL mask, are not updated f=
rom
>   the DACL: also real, but the old code does the same. On a 0606 file,
>   "deny bob: Write" has no effect, because the mask stays empty. The patc=
h
>   does not grant anything new here. Changing this also changes what allow
>   ACEs do, so I would prefer a separate patch.
>
> - set_posix_acl() skips the hooks of vfs_remove_acl(): this is new in v4.
>   From reading the code, SELinux and Smack make the same check in
>   notify_change(), which now runs just before it. nfsd also calls
>   set_posix_acl() directly. I can add a line about it to the commit messa=
ge.
>
> - A chmod at the same time as the SD is set can be overwritten. The windo=
w
>   is small and the old code has it too.
>
> There are also two regressions in v4. Please do not apply v4:
>
> - Setting an SD fails with STATUS_FILE_LOCK_CONFLICT if the file has a PO=
SIX
>   ACL and an NFS client holds a delegation. The old code waited for it.
> - On a directory, a DACL with an ACE for the group but none for the owner=
,
>   sent without a group SID, gives a default ACL with "user::---". The own=
er
>   then cannot open new files in it.
>
> I have a v5 that fixes both, and the first point above. Shall I send it, =
or
> do you have other comments first?
Thanks for checking these. I found one more case in patch 1/2.

> + if (pa->e_tag =3D=3D ACL_GROUP_OBJ)
> + *mode &=3D pa->e_perm << 3;
What if an ACL_GROUP entry has the same gid as the file? If the file's
gid is 1000, an ACL with group::---, group:1000:rw-, and mask::rw-
still lets other members of group 1000 read and write. Here,
get_group_mode() returns 000. If no new POSIX ACL is added, those
members lose access when the old ACL is removed.
>
> Best,
> Michalis
