Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307953;
	b=IjsKmU8C3uWvjkUtOxNtT2Eu+pxyRtyRO99AKuccYS1iLtCGpERRbFLyKcr/nFds5iyB
	 3/owtzR7B7fUhoyyYTuVlKrP6gUPaqyoavKSzTtyyQ+uo6N9uHHO9iyaDfD5NQ07Wlu21
	 qlHB1jywfxIOgYd/JgzHLaVZloJlF9BnSOTCoRlC0amiwhgejG0yvHOOMUQorwfutOlIP
	 LiULd71yk679aqNvZDVKLYChYFEQ1IDYohjrJkfmmmYIdMA/FGzeDYRovW/kq8320SKm0
	 1XykGaOOMbJV9U4VsBitsI3TXYP4hY1UkCSdMsoXSwIN/xpL5Bsb84Cwr+Frdy+15Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cKCeYuZVqmekpsZ6DKbXTtCk42rrllg0hhId41dV/3c=;
	b=u18mk94OKMpZnJAZPiIFdg32ZvQ9TQCOnEyivduz836Kf3LEy5LmJ/GvyHWTLN5jUZkH
	 nimKhJzWy6aChfvFrHR5SVlSMZyxrEMCJ9dXCx8CxtvKDiSK5RJoNnzrrO5iMGImIZ3Z6
	 7P/mIMmRHKfO8E7t3tTgC/lT6nm/IXlv45nJsh4KNDT3AAUp9/qNr/l6PtmrWoRlUDQaK
	 YCsdrGQsDdIjl/81o+c7LXRUxc+z+/BqkXpH52CUuxo1dwoOHWM52jGYecCecTLEyd7my
	 bYWQpxeO1RgAXHRqMKd4DGPLpwA/wX8pFxParf/JsMr4rGxEWD2OFf+Boaz3XY3gLBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5IMLPdo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BFB606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 14:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2BFB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5IMLPdo
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4efdc8c20so87490597b3.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 06:25:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307952; cv=none;
        d=google.com; s=arc-20260327;
        b=dD817jKL3sH1hJWNMwrn6CapefiA1wnVaew/R2BWnlvseJokX373Ngd1apDJXKNBmE
         Xz3MJH+5Mst9C/kO9wXp8qd+W1LoiO/CY6cLLvRdGne4TCzFHBihlOROSLNO/N8b/cHH
         BWXOa8nFrLvyrmwb5DhkTurO7HSwMpV8kJBhb0YfBO7HxIcaRU7hu5ehZOHQ20dIFUkx
         LLlDHKtxeiZeSOheb+tM1P8d3vD+sFBuNE3n59EHUrhcNJWB1NAJFVk92aadIgGGA59V
         OqnLgQXD34lPZA2MGGDKDgXO5chsV38NXPBCq70g8DrnpdM9iIut+qhi4i/wrN1uhKrl
         l9zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cKCeYuZVqmekpsZ6DKbXTtCk42rrllg0hhId41dV/3c=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=InXvnCaB4qzCKmryTYV4nazFSSLSrg9V56vNOIdNf1/ijRpzvHg6CGnyRfDzhf1PM7
         /eVD6ys8/iQxCQaMT5fqL4hP9frOqnYr515kUBjNi3oQa0KQWmd4/dW15sXBFwPu++oJ
         9mwEQFAuFfIPCYO9TmvZ4azI93Es4thufHTWcGmPkb9i+igGiGkn2WeUf36L9ClVYRyC
         6W15srajpAe7mO+N1uZTNl3M5aRB7OZsavfZ6EO8DVh1OIm3t4t5ZiH2+BvBCmsLTsSb
         +vvaqpJffZ1tNTbTud7W9m5cvCtWZNWhShjNfHfWKWRu8RGXdBrsoodowinJ5GtJlNw5
         hYEA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307952; x=1796912752; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cKCeYuZVqmekpsZ6DKbXTtCk42rrllg0hhId41dV/3c=;
        b=B5IMLPdo64feAuSYK7Lhj8fnIY/GL/NCqiblcb9+w+cDghnV6gvs+3ZNhgetADrhRZ
         kH3W3bvuPI7myZFkcfaX1UrDb5FpA9pzKYhJVvaTZ3DJ1xPMM61nsYEfFYXekETK6GHT
         D9UWPwTfZPlQs1mvzEqBGXLErZ5GlxpBgOk3dDZmfh0IrOpv5n9wPQrncu6pgUPDwO3+
         OtKv7Q81QMrla2PeZZ7vFXP3yX1ijlmcYCMkucaXCHEfhq4sM1UmExoBtZjlutyCCnvT
         /9BW+QtCMG1LfYE4IfTj+pBQfmaZSC754wJ2utgnZyRiDvs75EZ9IzwJgLPqFxy5tFAU
         g73g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307952; x=1796912752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKCeYuZVqmekpsZ6DKbXTtCk42rrllg0hhId41dV/3c=;
        b=23X0QGyxFUVtbR+DW0GFaJgByynpIWDBxlwOErFvtRtE3BUv8pWjIETWXXaVUwZGl0
         YG7EDO03rnErkkuJoKn8d91c3WIitwZSkkS36/SrTbxllcAv9s3s7T2QZjpPTF2pUoBH
         O9kfs33lrTu6CPZt5fqqx+j/iyQsguaUu/840xCYPpkruxNxX6ebOIyYUfhAuriUzmdp
         ce+oyZhdSbCeELR96rop7kkr7Du+oCFVYczsY6mdr4hZ1rD9rbWvJVpMXpdPvnwORK0G
         x2WDktBA1FihcGkhX4ygNRiA63JnUXWgGkuMfVd5+28H2i8TmFJZoyMPp6en1/HbIAcH
         VfrA==
X-Gm-Message-State: APuU4Z+9d4TqSuky/+6ncdak6kT+9nE3Eu2d23FBk0SHecvcTJScQcZ9
	R1GFoUmvrlMs6oxnZhU/XmMC1pPViB9WB5IAWf62KpdLKH5sgA+921vgujeGWn/RlTJvXhluhZQ
	/YmGUYlJ0tsN24rRazS5TDIjUEbUMo/5P96hByyA=
X-Gm-Gg: AZFdTZe6n5w87f8jIKC+e9fGNyILmmGBgU7OWRbcRhLv/h8R2FVoVOvCmdvc1yRdHrk
	SiT+H9SzdZoo/XjF5NOSTCuRmyryUgXnbt7B/j6dMinB2GsO7ZxQiujamuevmyUAhsjlwqHIdjI
	4fn2z2EFD2rSgaBF0sun4ylspQIHyrJGtZutRXBLX+HWTuikbXMNHBi1a+O1HRMbUu3m2qtLOG0
	fFDnFU7KOsiGR7y07zfFkxqTKZdbaFTxTAGeaJszpZgD2zXLMXkPE3IAVf0WveU3T+9Vf5opvWB
	MV4ytzGcCgAnF62Xvw6VxaaUYriiW1WKRxnDMwEEf9sRWFVkT3xp9hh4XivWDsUq7wzeUNCg5GE
	QxBSg37GQq9ZGZsRlUN+kLiA6hTLNvm0V92+hVMk=
X-Received: by 2002:a05:690c:c15:b0:8b3:27b8:2bd2 with SMTP id
 00721157ae682-8b52042f569mr205429797b3.10.1796307951755; Thu, 03 Dec 2026
 06:25:51 -0800 (PST)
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
 <20261203134411.1092433-4-a.s.protopopov@gmail.com> <sashiko-outbox-247879@kernel.org>
In-Reply-To: <sashiko-outbox-247879@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 3 Dec 2026 15:25:40 +0100
X-Gm-Features: Aa3M54p3wg6uQJVgcSK9Cv-NDxkollMxGiBOuH3zHOZMljCRy7CvUqG8Ll0hkmg
Message-ID: <CAGn_itz2LN6GZk0gO5CpeZv9tSD912MeqZ_7ttxAeKsJWNyQAQ@mail.gmail.com>
Subject: Re: [PATCH v1 bpf-next 3/3] selftests/bpf: Test xattr kfuncs on the
 new sleepable inode hooks
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/bpf: test_inode_xattr() fails on missing ACL or
>   fileattr support
> --
>
> commit 4210eebb6e4c6f13c9f673ce6c5fcebebb0b66cb
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> selftests/bpf: Test xattr kfuncs on the new sleepable inode hooks
>
> This commit adds the inode_xattr subtest to fs_kfuncs to exercise
> bpf_get_inode_xattr(), bpf_set_dentry_xattr(), and
> bpf_remove_dentry_xattr() on the new sleepable inode LSM hooks, along
> with verifier accept and reject tests for inode_copy_up.
>
> > diff --git a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c b/tools=
/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > index 43a26ec69a8e3..ad467c7663808 100644
> > --- a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > +++ b/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > @@ -194,6 +202,102 @@ static void test_set_remove_xattr(void)
> >       remove(testfile);
> >  }
>
> [ ... ]
>
> > +     /* inode_set_acl, inode_remove_acl and inode_file_setattr change =
xattrs */
> > +     err =3D setxattr(file, "system.posix_acl_access", &acl, sizeof(ac=
l), 0);
> > +     if (ASSERT_OK(err, "set acl")) {
> > +             ASSERT_EQ(skel->data->set_acl_ret, 0, "set_acl_ret");
> > +             ASSERT_TRUE(has_bar(skel, file), "bar after set acl");
> > +
> > +             ASSERT_OK(removexattr(file, "system.posix_acl_access"), "=
remove acl");
> > +             ASSERT_EQ(skel->data->remove_acl_ret, 0, "remove_acl_ret"=
);
> > +             err =3D getxattr(file, skel->rodata->xattr_bar, NULL, 0);
> > +             ASSERT_TRUE(err =3D=3D -1 && errno =3D=3D ENODATA, "bar a=
fter remove acl");
> > +     }
> > +
> > +     if (ASSERT_OK(ioctl(fd, FS_IOC_GETFLAGS, &flags), "FS_IOC_GETFLAG=
S") &&
> > +         ASSERT_OK(ioctl(fd, FS_IOC_SETFLAGS, &flags), "FS_IOC_SETFLAG=
S")) {
> > +             ASSERT_EQ(skel->data->file_setattr_ret, 0, "file_setattr_=
ret");
> > +             ASSERT_TRUE(has_bar(skel, file), "bar after file setattr"=
);
> > +     }
>
> [Severity: Medium]
> Should test_inode_xattr() skip when POSIX ACLs or
> FS_IOC_GETFLAGS/FS_IOC_SETFLAGS are not supported on /tmp, instead of
> failing?
>
> tools/testing/selftests/bpf/config enables CONFIG_TMPFS and
> CONFIG_TMPFS_XATTR without CONFIG_TMPFS_POSIX_ACL, so on a tmpfs /tmp
> the initial xattr probe passes and setting system.posix_acl_access
> fails with EOPNOTSUPP.
>
> With CONFIG_FS_POSIX_ACL=3Dy on a filesystem without POSIX ACL support,
> vfs_set_acl() calls security_inode_set_acl() before set_posix_acl()
> returns -EOPNOTSUPP. That leaves security.bpf.bar set on file when the
> if block is skipped, leaking into the FS_IOC_SETFLAGS has_bar() check.
>
> Similarly, xattr-capable filesystems without fileattr_get/fileattr_set
> (such as 9p) return ENOTTY or EOPNOTSUPP from FS_IOC_GETFLAGS, failing
> ASSERT_OK() instead of calling test__skip().

NO, CI enables CONFIG_TMPFS_XATTR and CONFIG_TMPFS_POSIX_ACL for every arch=
.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203134411.10=
92433-1-a.s.protopopov@gmail.com?part=3D3
