Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993577;
	b=haaVeaxG9lWcn7fw8z6kU6NguJKGtBm1T98wbXD6rnhwPg89+PnK8KeQPBiSsjnhq/4T
	 txVSlH1jhrhylcB/LLY4fDRKELQlPBV8b02amlfBy1nO9RGyXa6mXae/YchypV4qtFKs2
	 pPPqPRyAt2Wd7w02DB5gfc+K1GO3JyHEF+85YVIR0UcaCVyTYZxk/lU9B54Il8GXKzTb2
	 /uvUWh7dr4Y03NWcguNaw6ZEgJKh9FdJuYbs6pRCFSq5SJZ5o7/pAQ8lJaSgSRPkWFspj
	 +Shco3cNQachxi2cvrfZwqdjoFqXYp8fsFJXiw+pdwdts3AEmK505wynpra2nbU9ufw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Lnv9Wg0YCxtda+RMLCe2Izn2Ncr4i8n+vTzk0xSt/9M=;
	b=g3llFnDWToIoM4gIxaDsbZHzTcXwnslgFUdJlnhK3/+/tutro6PQHLS54ZlitECKJSHR
	 cVXHRqO0EwE7YH43MRue9FG0L2UTYRTBERTEX2p0JjHJ7FLR8ajNydddokpu8ytlTydq9
	 4yiPzu8ejbpWB5oWQyvQdKGBERBBReal17USUNPv20HIaNvzz06mcK7W1qJl2YhjbmuCT
	 GYJobRvqDsSvAZzhaulIgry9ie9L5THEha74CcOwi7c7NSYNfIhE6lZa3Z5kG1Ja/Sdfs
	 Qt5epYcYIumKziAPa5jrVp3pxoA/n+WZ2Qukq3NQIiJj8BSDfO5O11zRm1tVyIBCjMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQk7zhsr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA460606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA460606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQk7zhsr
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b5f67966adso7391257b3.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 04:52:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993576; cv=none;
        d=google.com; s=arc-20260327;
        b=COeqtjHwmsKfGHTEiTLfX+mnDCH8byPnyc3yGH3FWJGRjbEPr3l2eyDayUouwtkS+o
         fiX4FberWXEy6GgqifMhPNsRn0uEmCQ83HZcPWirSe1s7VbATVBBPWPtMQBIBf1l/VZX
         x6aGwor8Nn4ksoi7131O/W2I1ZoCKkC+4fgHgX36vK/7xlLEtp8xx4GI8oa+JpgjJXSf
         ZEMbCzNsIG7qQyLxmRGW4oAYLMXO1/zVsQGALRqWyIcbmmSeMXfnomkGiro1PUlE5LHy
         A55vGPOdyyjmjuDTLFnkLbeEVGeiFMA70eVhUn+sMP3hsVBlM3npIoeDF8Rl3T6/+JBg
         zUyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lnv9Wg0YCxtda+RMLCe2Izn2Ncr4i8n+vTzk0xSt/9M=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=LagLJeXgndZJz2vcu5n+x0BFUg6a/kuf0xwoNhBdrEWTdds1pxzSbQ5vpUhRnFy8PQ
         DuPB+vglOaD172pCr54G5jpVETCe6OJE+YNHWTepVcaWmoaSybS7c1cZaqN7dC67zB5R
         91BbwbKb+NbXS7rrByeLM1UKWXu7M85sPtsW3Rk7QCEctufSZ4Zbz3jAkZako76LrN1I
         IIOjMODboYwrdu1NCSds8mvE7qeiQU9Ye8h0W/cX3jb9mwNYtlEsA/d45BYLE6Lysoqb
         +e58gRB59J9qnHtyDZH2sunr0g58hxYLNl4rKX94r9ZFd58UJiJv1dZ4uF9KKGajPqa3
         tsHw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993576; x=1797598376; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lnv9Wg0YCxtda+RMLCe2Izn2Ncr4i8n+vTzk0xSt/9M=;
        b=QQk7zhsrxYAJqJ2nIIBrUL9jzaJL75mPw1dmL2lhjT6klY96igqQBQvK1dTzFEV7+r
         tv3n+9jlRjYbxkunQSrx0qxJkloMtfi9lNdhiDdsKSmKYlNBn6WhquJbCXd2SmuuKZIv
         5euLeADvGU9YVIFySqOe470lxlXMhAvIMMAZRaMvZe9+l5whu1xQiiz9j05iJJyun0KE
         3q3tvB+OCNE18IuRhr+GZEWmkIeg+pr8yNWK/3+X06G8JdkYXHC5E8x1P7j7TRe5/Nli
         OQeI52fdYluR1oFDOvfiGuQg4DCn/im0HQTi/QofvWFylNnMEHHYrxlDxoG8ira20aKH
         ccdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993576; x=1797598376;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lnv9Wg0YCxtda+RMLCe2Izn2Ncr4i8n+vTzk0xSt/9M=;
        b=hxst/G3hUPbIqaks0BKYbkoW9nj6/f6quS/MgiLT4fnxIV2MIwJEs0FKtzUzG6wXgJ
         G5E5aw0DZC04Ap6rCmMI8bSiFx2GizJwWRhXw4BLlDitMRJsNDZc8k5FMIA1NC99Orlo
         2FSrm1yk4yXSvCJH9YFG+KIt8OuUAE0tij39B57QhM6snOdNFRlPBn90EIluAHNgxE5h
         wA77iGMBjF/yJRsIOwlMcNpyBUDmTBry06B8MCicartaqVJsi7adQeS16Wz17UBDzpmE
         DBqRXUAb63aPjOecmrJT7C9o6/iBaW/EBGQxpXDSIdpXwGVZ8wCKzCC3ke4J82uUb1Vh
         buQQ==
X-Gm-Message-State: AB4q+uGCVu8ep1yZZqkOcI8AT7necUXTFh9SNx7UM2sz7r/ZEey30P3D
	q1aw365y0XtaKZYkzQ2LEBBlnudXjacVMEbCNIyc/3tgPB8pofutsRINQ7CFP37Lc9Et749aC1F
	hTMvfHdsI2+JuEarFNfrdNn9UWLj9M8bRhUTQqEg=
X-Gm-Gg: AZFdTZfOp0Jb0jLDJKzObAKNMXIMV24Ony5QCEfZeGsPJ8bW331VfgM5Wp+R5siN3lD
	Gxbwgy1CZ6gscQuvc9nN6UmEhAWP43IElatRYMkkcI1Dh+seA5Hp/qinC0hFfrHAWgveRAPsYWa
	ocAMGFr915y8Yb4b1ZzujyI/iiozgZP528Ss30/x5R85F/Cxl7OK0DR9RkVZokUg0A5kHq2BBjO
	MnP0fvPiL0f1b+w9ZLCPJsDXg5rvjW6mQoBH6X9RDyNsWH41lHecl+UX1n2TPpYG6xjH3Tscf2v
	H3SeiyJjL9GhkP3r0OVRkbTQgHDfuFhWuj7qyYbTKI4l51547jN3T8g8D3tn+OEQtOEE16a6mZm
	jjZUClF2qsfVL4XBh7VTbCG7Bsp6JwjCht0vEk5AiJB3e6Eqg+khaD18bhF0=
X-Received: by 2002:a05:690c:300a:b0:8b3:2b8:856 with SMTP id
 00721157ae682-8b75eb2fde3mr15177407b3.68.1796993575518; Fri, 11 Dec 2026
 04:52:55 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210140734.994655-1-a.s.protopopov@gmail.com>
 <20261210140734.994655-4-a.s.protopopov@gmail.com> <sashiko-outbox-261346@kernel.org>
In-Reply-To: <sashiko-outbox-261346@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 11 Dec 2026 13:52:43 +0100
X-Gm-Features: Aa3M54rrfQTCgoGyzhoXqKWXAuX73i78agp7A9GHYamrv7Y6Mk_w35mbbX4oUdA
Message-ID: <CAGn_itxt857kbomG5eD86K6HNK=7Bi8YFi0B+LkviB+igvYfyA@mail.gmail.com>
Subject: Re: [PATCH vfs.bpf 3/3] selftests/bpf: Test xattr kfuncs on new hooks
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:47=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: test_inode_xattr() fails instead of skipping on
>   ACL/ioctl
> --
>
> commit fbcf3636479e8a1d991bb9b375258f4bbd657813
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> selftests/bpf: Test xattr kfuncs on new hooks
>
> This commit adds the inode_xattr subtest to fs_kfuncs to exercise
> bpf_get_inode_xattr() and bpf_get_dentry_xattr() on inode_mkdir, inode_li=
nk,
> inode_set_acl, inode_remove_acl, and inode_file_setattr, along with verif=
ier
> accept/reject tests for xattr kfuncs on inode_copy_up.
>
> > diff --git a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c b/tools=
/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > index 43a26ec69a8e3..bc9af940bcd41 100644
> > --- a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > +++ b/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
>
> [ ... ]
>
> > @@ -194,6 +202,98 @@ static void test_set_remove_xattr(void)
> >       remove(testfile);
> >  }
> >
> > +static void test_inode_xattr(void)
> > +{
>
> [ ... ]
>
> > +     /* The ACL and file_setattr hooks read the label of the file */
> > +     memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
> > +     err =3D setxattr(file, "system.posix_acl_access", &acl, sizeof(ac=
l), 0);
> > +     if (ASSERT_OK(err, "set acl")) {
> > +             ASSERT_EQ(skel->data->set_acl_ret, sizeof(value_foo), "se=
t_acl_ret");
> > +             ASSERT_STREQ(skel->bss->read_value, value_foo, "set_acl_v=
alue");
> > +
> > +             memset(skel->bss->read_value, 0, sizeof(skel->bss->read_v=
alue));
> > +             ASSERT_OK(removexattr(file, "system.posix_acl_access"), "=
remove acl");
> > +             ASSERT_EQ(skel->data->remove_acl_ret, sizeof(value_foo), =
"remove_acl_ret");
> > +             ASSERT_STREQ(skel->bss->read_value, value_foo, "remove_ac=
l_value");
> > +     }
> > +
> > +     memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
> > +     if (ASSERT_OK(ioctl(fd, FS_IOC_GETFLAGS, &flags), "FS_IOC_GETFLAG=
S") &&
> > +         ASSERT_OK(ioctl(fd, FS_IOC_SETFLAGS, &flags), "FS_IOC_SETFLAG=
S")) {
> > +             ASSERT_EQ(skel->data->file_setattr_ret, sizeof(value_foo)=
, "file_setattr_ret");
> > +             ASSERT_STREQ(skel->bss->read_value, value_foo, "file_seta=
ttr_value");
> > +     }
>
> [Severity: Low]
> Should test_inode_xattr() skip instead of failing when /tmp supports xatt=
rs
> but lacks POSIX ACL or fileattr ioctl support?
>
> The base tools/testing/selftests/bpf/config enables CONFIG_TMPFS and
> CONFIG_TMPFS_XATTR without CONFIG_TMPFS_POSIX_ACL, so on a tmpfs /tmp the
> earlier security.bpf.foo check passes while setxattr() for
> system.posix_acl_access fails with EOPNOTSUPP and trips ASSERT_OK().
>
> Similarly, FS_IOC_GETFLAGS returns ENOTTY on xattr-capable filesystems th=
at
> do not implement inode_operations.fileattr_get (such as 9p), failing the
> subtest instead of skipping.
>
> Checking for EOPNOTSUPP / ENOTTY and calling test__skip() with a reason (=
and
> adding CONFIG_TMPFS_POSIX_ACL=3Dy to tools/testing/selftests/bpf/config i=
f
> tmpfs ACL coverage is expected) would avoid false failures.

This is always enabled in CI.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140734.99=
4655-1-a.s.protopopov@gmail.com?part=3D3
