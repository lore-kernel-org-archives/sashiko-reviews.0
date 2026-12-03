Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308270;
	b=sPSd+H2W13BX24CpB3asTAWbFicm2YUrE0n2nxPcNwE6EPgfmN8+5Cs73y2+rmpogXWn
	 p+4alvuHEwvBgCYDj+5gbF2n9QSQHXOrA2qp43T4yX8M3zzX2PrJktz40ya/h8Hw3OH1q
	 RdPS32L6Tmziv6wobTL+XCKXmQpg7/DkNjpHeXHjo4hOPg4W0/jJZo2S3Uih1FptTlCdj
	 gCQByzoyH8M1n3eaMgmUZtwf0NBpLs7nX/Hcl5swYEc8rYv2iJ+gWJY51S91vjr/O6Wgp
	 TpFVONufMgZSk2xKL+byNFLSwmRfT59AY1FSR7Hh9cpMw5dGFQC4zX8zj9pMD4dDJDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=2UeQIFHcdjxMXoXNMc2HcOZFnlgzGrRhPIIvzZAGZWQ=;
	b=T8KGNwFxTqCmz3Uj1KHHpRzeXkYIdiOGaaAnWV+WIpK3wqRWDk0Hty6yjVlVdTFuqd+A
	 ZwqmjWcXuTVCG8bVQvluoo7Q8HkK712+YQd3P/Yg9lwv78rVM0b8RGrfDwVGWuL+mYLUW
	 n7M8C5lk3IknqTOwa7K7Ba/Gx+B7swcPzW2W9EFD16Fx2Te5GMluuLHXkqDYs3lOaq/2a
	 +jDvrjGOxDuUl3f8z2iJqpFMLx5/6A+lQO0cYG8euMHoxtWlyvQmS2JEn+i2V/VUjT2kf
	 c0v9wkJ9hHmjZsFPt4D3w/jHnZ7nrgSzBkMAk9rnEXLZcwndD9eW4YVKJzGeEtyZRIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxqI4nxL;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91DA606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 14:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxqI4nxL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so111778615e9.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 06:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796308268; x=1796913068; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UeQIFHcdjxMXoXNMc2HcOZFnlgzGrRhPIIvzZAGZWQ=;
        b=lxqI4nxLXkRkButFpRVClcr2/EnAv0ph91s8UoanQtX2MFHgZSAnO2ClDKC2D5QD2c
         TvMXtPSmOaquWGFagKjzDpUUoq31t0XEbhCRzfWKBWtXScu96RTptTKWy6q+t8nC11Ww
         mlLdFv+iIiJc1LU1TlGStBSWOgTTjfcyTCsYz12zWLuKJPGvB+ClCsc9jA0OZuSrlikR
         06v0GomOdzPn9ilizfhuF+ZY001iWpP7+lhcSaV2vsSkDOh4Nsb++m2iBmt2nwOiQ4o6
         QQ/XmRNAckg8h2XL4L9/P9ALhkCQ2JUCkODyYZxZ+v+hneNXFWeRrX7TcnN6ygiPRkTN
         1SPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308268; x=1796913068;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2UeQIFHcdjxMXoXNMc2HcOZFnlgzGrRhPIIvzZAGZWQ=;
        b=PvRcUCtkXGxHoCaOO9vx0vfiIN3aQ/WmKh2v55tMpKSfrda4qv3MrT6UN2UVLdl7lZ
         +Zt7cft2ytys4SujD5rZzL9nyaFO0JKbrL0vLtnmnhFcpeuXIn5SFRCSAX5cpxm2EHi5
         6u/+TDgoz1hMk1NO2mrhweR1nikyilEkbdgPj67WRmVkJFVykreHYPWpE9P0MaJhDwfU
         +qRfwDtCQ1ZMKVtUkA1SM3nSt78K87Lk1oRuUS/vI+Vh/pUWVO35Ub/TWFJeCuMQ+VOH
         EluyvikAGdxOTLtxrvZ2o5cny2BC3nv0WqQUXYEzH5ZOwkFBLteDcsug3aax9C6LqW4N
         cCIA==
X-Gm-Message-State: APuU4Z9C/lCpxvecxCtWyOdKwJEHz1I+Rxt8HM3hX90tZ2fPksQC4DcP
	F5chcfe96+XKiheGUHrbBK6Pw8x8fbBElYFP3pASflHYiEgcozsGqe1OcdVMfo1H
X-Gm-Gg: AZFdTZdICCWUtvLEM0bfd8A6c0WUbxT59FsUgXKl2SiMFEJ2It+HkB4iPUEHPL5Bgot
	6mQSxUj7Rb/2NvGfrIFCLaE5ai0b2kmrUwbKJ90FhHgsy4+vdT5iawQnhiz9P7uwb9IiFPiMx9T
	W0CJVeDrcqFNA1vdNx+VUjxJlIdqWnmAZTfqywLlMVsEOKuoadnNcTA3m6IAMQrAfREPPoY5tPL
	ykwOkqsIiagzcdZhTS0IMsMbvf4kd4go8xFgfCtQeqPa1eVXZvMgG8XbtmeHOIE7PrgwOmvT5nV
	z2T4KJKD2JCKWpMn0Uw/brD4QhO+1oRVcQ44Ri+G0zCDEKP7t0RH1dhf8yGa7IdqcCXLcr7FDrM
	rWdl9Xfa6CE72DhBf42ueZiIkNxISzIRqAuG3WN9dq+ZvswxHvEbP95F+jy+a2nBgFoiMvaoEIN
	y6HGKuBKsxhEDcTDatGu+qprV++9v6ZQWt3XSbYxZi+YmeqE7qkuCKoqOhGM1RvxMUJQe8/bxco
	of/v98nj+hlKC9GzMOH7YRy0R9QuRESi8sA12j9ZxDX41QOA2FRNExhNjgLHJZpz6/a5xIA/1vP
	rIRrHioD62LdGkNxYnsx7hJo0X/nZbwI3G4P
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr803316745e9.27.1796308268040;
        Thu, 03 Dec 2026 06:31:08 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm87646885e9.5.2026.12.03.06.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:31:07 -0800 (PST)
Date: Thu, 3 Dec 2026 14:42:49 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH v1 bpf-next 2/3] bpf: Add a bpf_get_inode_xattr kfunc
Message-ID: <axF_6QOj3irV2I-0@mail.gmail.com>
References: <20261203134411.1092433-1-a.s.protopopov@gmail.com>
 <20261203134411.1092433-3-a.s.protopopov@gmail.com>
 <sashiko-outbox-247912@kernel.org>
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
In-Reply-To: <sashiko-outbox-247912@kernel.org>

On 26/12/03 02:01PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: bpf_get_inode_xattr() ignores hashed aliases via
>   d_find_any_alias()
> --
> 
> commit 411b1cdf4c29cccf8363d8423d9bb02ec61b59b9
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
> 
> bpf: Add a bpf_get_inode_xattr kfunc
> 
> This commit adds the sleepable bpf_get_inode_xattr() kfunc to read an
> extended attribute from an inode by looking up one of its dentries with
> d_find_any_alias().
> 
> > diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
> > index 1b973bd4e5355..654340a0bc70e 100644
> > --- a/fs/bpf_fs_kfuncs.c
> > +++ b/fs/bpf_fs_kfuncs.c
> > @@ -169,6 +169,35 @@ __bpf_kfunc int bpf_get_file_xattr(struct file *file, const char *name__str,
> [ ... ]
> > +__bpf_kfunc int bpf_get_inode_xattr(struct inode *inode, const char *name__str,
> > +				    struct bpf_dynptr *value_p)
> > +{
> > +	struct dentry *dentry;
> > +	int ret;
> > +
> > +	dentry = d_find_any_alias(inode);

Yes, thanks, will change this to 

  +       dentry = d_find_alias(inode);
  +       if (!dentry)
  +               dentry = d_find_any_alias(inode);

> > +	if (!dentry)
> > +		return -ENOENT;

> > +	ret = bpf_get_dentry_xattr(dentry, name__str, value_p);
> > +	dput(dentry);
> > +	return ret;
> > +}
> 
> [Severity: Medium]
> Should this try d_find_alias() before falling back to d_find_any_alias()?
> 
> d_find_any_alias() returns the first alias on inode->i_dentry without
> skipping unhashed or disconnected dentries.  Path-based filesystems rely on
> the dentry in their xattr callbacks; for example, cifs_xattr_get() builds
> the server path from it via build_path_from_dentry().
> 
> When an inode has an open unlinked hard link ahead of a live hard link on
> inode->i_dentry, bpf_get_inode_xattr() passes the unhashed alias to
> __vfs_getxattr() and spuriously fails even though a hashed alias exists.
> 
> Trying d_find_alias(inode) first and falling back to d_find_any_alias(inode)
> on NULL, as inode_doinit_with_dentry() in security/selinux/hooks.c does,
> avoids this while still handling unlinked open files.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203134411.1092433-1-a.s.protopopov@gmail.com?part=2
