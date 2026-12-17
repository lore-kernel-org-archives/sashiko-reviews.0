Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488843;
	b=bWKzp5uUmB60TvoXFY4Ea/jLqpgPOuIZz+7PPhxLGrNKDfYRc8PQaKHZNYl0yHVruj4v
	 IWhiRM48dTQX/gJYKxr7brfByC+vKdkoc6Y+xVRTQSetRwQ3OaGuR672T2DqyK9+NgWIP
	 6TSbl3GiUYNMjmrjP/GsOBF1p6KYr6AJSAzNnaWIqN/vvPu1PfsLgJEBBG3qXk8JYaKMt
	 ob7MqEFIX6VzEUCKbxzovCQ1hvsNPn2g1YgfJmH4REx41XpwXOiamwY+f+IhL+f+xT8Zh
	 vNpM8igd4xFXvB/r9QeIrznh444Eto25WXf8iK27CLp5h+TK3Ks2c6YUt3XdRIyvT5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
	b=XveYxEy7x8QP2Fxr7wqUck1Bdb/0ZhtWsWOT+wD+obaWs/8VTz3UcNhDLqR5KLx7p8vp
	 MjuyH4z5HetdP+L2Tucy8oCpppV3oehhVMzwqiwXSkqI1xtf6cfhZazOF20HYhtCPExKS
	 PHY+5d1r80KVEaCpoMGIBpF4CdOKKmmmkIuRariklA6YaqN3euih/HpLip0e+mGhKAe6C
	 +spAaBCykQm4btIXhRJZ/VEVe4btrBwKem9XABSGPjGEbbmrXBEzcbrh4gH5DN3SB8KRs
	 WI9uOyht2ZQC5NldmwAn48j7FZ8OuUNsU/+Gj3C9qZ5RiDN861kPBuEnd87wkbfm8uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNgxmr2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F09D606A321
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 06:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F09D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNgxmr2m
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56020306a65so169411cf.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 22:27:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488842; cv=none;
        d=google.com; s=arc-20260327;
        b=W4evT5XnWPkvLOmn2DJzFCrDZ3DoKUs13cGoNU48nFUMCvFhz6OFZDxG/MY7fSNswm
         kFYtFLI5QebUNpKqLnJPvVFbh2yo94zwHbKEnfRAnmOZB7HznFK3FdL5y68P4hpVhspX
         Olli8+ZakUeN93mtzUS3xKx/DT590UZTBLK5rdjHKErioLLOc7n2RTgRrOpGOMVLpANv
         vj1mw76ZOp9YdzsN0Wpe3Bo1NUhq7/Yff//douJWL3fE+i5ma/nYzR3k9bn0TK2qoA1m
         L+nkslCvgYgpcoc402gfsa0rLlTzzPSEFGaukEuXbFlPdp+kpSRQb8KeoDSHKn4iKFXd
         n0/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        fh=jdJfVoS70Pvhmu+rXVWKGF4gxu/QBETTKJsBQ+f4+8Y=;
        b=qhPMvtX6/LExuuHeVZtFSB+fks6YmELS58Lw7HhtzeL2iFeioRgii8GR4RHDPQR7Ae
         kgOpgHo4GGmywq8/m610eKft2UKyIYyvg5RwYqrF8wLG0Jqq7I+KUKCMWOqDADp4H0H4
         5O/kx74shodvXUhsH9L42qtIEHhUh9ulvCs9ndoQeilPX2styQ2EeF9nce9WlTfD4afd
         VvsGCOwQsDULlln7NcOl3MoaUcZX77yNDVRbAyu/cCPiiN5a3PguVG428w5nIhjjMepb
         21zNUAGUqePGqcDjCKquHuylShcXmO1qidQ18AWbKE9G3rneBtuHF+msZioDSK1UPSii
         o1Iw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488842; x=1798093642; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=KNgxmr2mQa0mlRXtOLgEbdfvYKW37Kqykctb/FIss0gWrnL2MlEGq4Zr6uVaZ8TvOy
         v/kaxXNImuNZXmu2c3BspbBsnipS2vMaLbZxAANX8AyN4iLE9V9Q3DiZBBA077v8THuJ
         CHsUPktmAdi6vfZtIPuaf5Xbk651lMOq6xDNiB7+D2VdvYh2Lut2s+igehCiM/3z6ILq
         +SpLD9cdRwNzHT/p/NFZHuowIPLotOJp38Z4K0yEo+I3eZUl2Bq3/7IMLSoogYX1J3pD
         s2Ex1NGL/vTPesM3QMi3S9sosF2jMsHpbgwy8vd7sAbGeHnUYXFmA9nVU/DmuVFoo3gZ
         4Tyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488842; x=1798093642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=nuuT5Xy7LfQ4kcdPo2qxs9am7uQ5MSJhVrMI1BD6+xx2fIudeQ+kMnkt+N8Ly3JS96
         DKNW4TfPSGN+uHNkyLSSJ/a6Du8LSQhYl5UV+gFlvlKUrDKG3+e83CPj+g4mgReM27n8
         PLuDRxEHBIaBZ+mQ/yu9C7VznNbOYcpT0fRxSW7nHxwY3cNAJbAwYBGUU+4gl2dwsiuU
         o3jbyld/t3gH19qm0Yx0XTLkeuJ/NItpi1cYuVSHpku873dDr1Jm6uYzI15MiiHJd/aK
         rGLWzBW9J88yxsO/hrjlJo4jpdmJ6uX44V53V0w0thna1/RHZaDOyupSVUv+1gpziUXU
         Vv8g==
X-Gm-Message-State: AB4q+uGAGTS//C0aPR/rFmKLapN2BLP+xZZiPFiqNF8AS7QA4oItpGWa
	Q3tZqmgUpmImQCocwCxNxOA1rMrDzTLDT5QTWwnQA7thhm7msiF7VYlOnIdV8qWSVRC/dm/yRCG
	uniKlKJPODCTrkb5Ws4/WL/PmfY5ColzMpZJA84BmnQuCqALzegIMouLec7eAJg==
X-Gm-Gg: AZFdTZc9x9hHw9hUL85GO5Ir5cJwKfMr/Hubz7T9QhNY3IJjyl6w4efMQYzP73azUpn
	8jGxMVyOO1yoPtiUj4OGOF2YIoN7IBGblfgrbhbr+3O2BuqB1k3kdXR2Aj20ma0MFd0O2HRNbQn
	sXFb7PrQGT1JOD4VZpwypetEvstlLILQHQOzCdzqZQ7ht7NC3Uz+Uu1D5PEa0bP9hCLS/aQrobl
	Y+1eZteyIwJTlYErO+STSyOi1Uu0s1aosG9gDpVOYT49MN+221CvcQmwlkxG/AK+pJUwXzdkxyy
	xYZ0tCKb2mU0PxsXc94Nm8qVoEQeIjx+YpGmEZoPjg9+TRjYzWWgLatJ9mhD+K3Yc1kZpAsKURu
	bc3rY1hlIvsfxTXtaie2fgpjsGGaHF2M55bADg4FhEpiiGxUpzckjq3kJ+tB6htI+zfN/fuotWw
	/LvUovPdWLJK3qn0KJ17jvfIRe3dms8NW+Heb9VCUKj21sKzqMJEr5qRyt+ZF5zA6ysmQQ
X-Received: by 2002:a05:622a:5592:b0:560:2907:1a80 with SMTP id
 d75a77b69052e-5604a1c03d2mr7489861cf.8.1797488841892; Wed, 16 Dec 2026
 22:27:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-6-souravpanda@google.com> <sashiko-outbox-269889@kernel.org>
In-Reply-To: <sashiko-outbox-269889@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:27:10 -0800
X-Gm-Features: Aa3M54orp5QOt8cXYMSLfbyz80qV50ZkBHz-7r9iUZnkxdxb27Geko1w64Ont68
Message-ID: <CANruzcQFt3U5emrAM5fDN840sO7Jdp6iR5A4uJrJO7TysKSnYQ@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: sashiko-reviews@lists.linux.dev
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] vfs: vfs_fallocate() enforces hosting fs s_maxbytes on
>   character devices
> --
>
> commit 6d13bf4529f92542a200a3e47ccb0d1a3df67cb7
> Author: Sourav Panda <souravpanda@google.com>
>
> vfs: allow fallocate() on character devices
>
> This commit allows character devices to pass the file type check in
> vfs_fallocate() so drivers such as device-dax can implement ->fallocate()=
.
>
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..95ae2d2c1f075 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff=
_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !S_ISCHR(inode->i_mode))
> >               return -ENODEV;
> >
> >       /* Check for wraparound */
>
> [Severity: Medium]
> Should vfs_fallocate() enforce inode->i_sb->s_maxbytes on character
> devices?
>
> Right after this check, vfs_fallocate() rejects requests where offset + l=
en
> exceeds inode->i_sb->s_maxbytes with -EFBIG.  For a character device node=
,
> file_inode(file)->i_sb is the hosting filesystem's superblock rather than
> the device itself, even in drivers like dax_open() that redirect f_mappin=
g.
>
> If a device-dax node lives on a filesystem with a smaller s_maxbytes (suc=
h
> as 1 KiB-block ext2), mmap() still allows mapping above that limit via
> file_mmap_size_max(), but madvise(MADV_REMOVE) or fallocate() on those
> ranges will fail with -EFBIG before reaching the driver.
>
> Character devices without ->fallocate() will also return -EFBIG instead o=
f
> -EOPNOTSUPP for offsets past the hosting filesystem's s_maxbytes.
>
> Restricting the s_maxbytes check to regular files would leave device
> capacity checks to the driver.

That no longer applies in upcoming v2.  Following Christian's review
it goes back to letting through only character devices that implement
fallocate(), so the others get -ENODEV before this check. See:

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.28=
26328-1-souravpanda@google.com?part=3D5
