Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222709;
	b=LhcOokcHEkOBSSJG97zNKXFJU9rzd5zv9eTgKWrb4iKfEDlpwTHmwYpHQJoTqSKJiigg
	 fY9wfIvZ5ISRCfPRYCEUn4Gwb7IflVEFUA49ia8lIlntju28GwEorY/pj3zc3sdR+23iJ
	 ZyfCZRI+h17Y4lhoc8ElepMIP/krQQUbPgtX5uJvFJopMmrp9pwkgat14rvbetR6Jar1b
	 n0ZgaYRKtvzMDEEIilAozvveScK3DFbR7kchheu/MHglxuwzbFJCGRFc/DX1Y4KW9J4fS
	 3266ze9bTN7oDZ2i8WYi109VEzFyguXa1B3A5j8sYg76Podo70NnHiwTN9DZPRbF+rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dbeJzkuRfol1ryepVOKINXxNNHAdXFIAfzz2ygwIpiM=;
	b=3vy1LPuNPWn4x3Rjl7Nt9uCMFPUAl0stFJXixTgDqtrfMMm1F7jD8HLL2gYU3+QCpRGQ
	 Wh1W0N56EVPEGm8GlPBia/sOSbItQSWDG040hdVoWbPZr/0eKEyaDToeAcRVtzH2Z2qxk
	 F65r0VDh3f+4JAgAR95n+zCM8Cdp9Ev4GaufCUqvhdtzfLTjTOMoDx+zxe0QYDj6AHICM
	 lLVIIxb4OFabzwc2YzuJCYY4vbJBNe+Mopbo0C91dPFDFvHETPW0nXfh46nvwRydBkQ/u
	 wDbX36KnT30/lox3n4vH4IiXngWxadZqPQ0KeNFVqK9b6hmw053Gkmb4NNyv6RG9q2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fTEhvFTz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D52606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 04:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fTEhvFTz
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57297329b3eso1423836b6e.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 20:31:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222708; cv=none;
        d=google.com; s=arc-20260327;
        b=DM7/drPe/IE5QNkEsa/vC8eXNlvwuYIiFB5FZAI0t49oTOZ1SKCjHw7Wr40g2U7V/z
         R89+W+kFQqrEdZRUcrSTHWi/mGdvjU2To1uDgzeO2BB/QkqSldrPg7s1WXoTmtpUE4lF
         Jwj8Mbiwli9FxDnMoErfREqDVF4iSXamAXZYN5MJS1rzeezzqFSAX8/bxdKMyXsWKq84
         8CtLZ0CEb5gxDWh6xSLWcVUnabl69VDMkwqumaTk8RhyMx2rpbYrdchTpOSXkFwOUELp
         nNUBB3hUyYtXeGbrbe4JKmV5I4JIR2rY+Py/9sN1pmVD2+sftSgNyV1Qa345kENpQS6T
         LdFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dbeJzkuRfol1ryepVOKINXxNNHAdXFIAfzz2ygwIpiM=;
        fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
        b=Rffci37Ilg0H2YlDa9/08FwUp0MtoI/0lSEkvvU9YvV550OmReIrG3s8I+eyzFqnOZ
         O0WIGnFnMihaeZpOzGn+Jh0/LSSHlgw/bfcMfZs7zB4vRmHiEsL2r0iqpiJYd09wMyLm
         cmsHC2KnurNVoJKkVlSCmt+INQrFFtg8LfAlxl/adJP3TK7FpIrSl6tdsLAU8ChpUNKr
         I+X/azagvu4GdxwvNErk8KSzGgHHF3QvyvK7kBMXwJVIX2ZUv2GX4AO+4eCRrV8J86cR
         x4b1LtUO4KJA4Z/9dY0jd544Rddt81rohZ+bv1wjEHuX8oSM3BCdvz0wWcRG7pa19RxO
         9qgA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797222708; x=1797827508; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dbeJzkuRfol1ryepVOKINXxNNHAdXFIAfzz2ygwIpiM=;
        b=fTEhvFTz9ytcGXkdHMb6dPOZJ1F1YZiqSiT4B+NXzL/3rl447evmJhDfVJdupCcvzg
         aUyY0dAX9xaNEKnv0rId/F8zdy+RkNe+fbWuuCO0VZm/44g6oMDBCX60SGmCH5kKccJZ
         xztM89o8Nkx8yPwNAhikXY2lnGeQlrMOf+/YI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222708; x=1797827508;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbeJzkuRfol1ryepVOKINXxNNHAdXFIAfzz2ygwIpiM=;
        b=h43DcYCnfIqIXFFwiOGil/03RvrD6/V7vCN5qIsYXej0WD98R9YH8KPGpBfVWlLUVI
         HUsCbA53NNrTbqK53OKxd5AkrqamRY0E6rFQKTofg4r3EWS2jo+A41yiStFnGU13MA7L
         p4ZbiuW605oipoYAlI4vAWz7N0DyFqdmd+Mk3vkbNV3gsodSDyO5c2Fu4YlX1LxActTe
         IuD79VZCM+NzGzsCtZmmBXELG8zWbmnx6Y6VZW1k/Bh6WGviU52Y46zpjlBV/cbIV8gv
         Kpf5NXnI0IY5D43/NkSGVp9WT7Yc2aZ3+qwEiB6wJ0/FjQ78aJkMG8fWBG+D2HKl0Po7
         eRAg==
X-Gm-Message-State: APuU4Z9AWm+JBaooLO3V/pdPZp1wt3CcXMuhrsSxIYiGfS/RVkoArswr
	5XdEdnR7vfiD+xJwNbHqK/0kM50sKOPx6HLLWUHzeOHPSRSgh/CvEoT1JJsJZVvCICLy1pRCk9l
	h1yl9pxiVBcIX5JztcStnQPtiCCpEedt6pwRniL1CnnUzKxPyRpMyx382
X-Gm-Gg: AZFdTZdlSzFslpvQddZRUSSC3SjS3MKWVACH37xLMa4o5iODWS7kgQNowi+slfjrBiP
	ug/22XSgzIiPty/PKQZB3InAjda6LfIrQhjcwwb5W7o3oCp2AzVuupR1ydu/2Vo4MdqyXAI5HCW
	uIjdFIm6aQu21JW+sHLvypPEHcp7l+7qU1XeS5GbnDsf/uO/d+MkM+7X4KH7DBQc6gwcFFfn/6x
	rbSqSgwnu0fuIBnB8oFbmMs/9A20vEEIz2i/BCYwLoZ4Xy4Y4MHDcD0SUUg7rRw+O5UpKLpHDGT
	0KwDudXRkF6LJBmj/NvtBw55P9rw1GraJTjgeLpKCx2n5fivDSxI3nqQb48w26UPSBuFylbI14m
	HC7wpRcxmIVMp6Qi0TXvS69ysv2+S4HVXC/isF2WH5ZZZA0Qfhq44XYHneZ3/2zuoTwirlZMaiN
	2pum5eQiLUJQtP
X-Received: by 2002:a05:6808:2516:b0:4bb:ac05:9ebf with SMTP id
 5614622812f47-58014a3a1f2mr1143099b6e.14.1797222707756; Sun, 13 Dec 2026
 20:31:47 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209092741.3169037-1-wenst@chromium.org> <sashiko-outbox-258431@kernel.org>
In-Reply-To: <sashiko-outbox-258431@kernel.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Mon, 14 Dec 2026 12:31:35 +0800
X-Gm-Features: Aa3M54qlc5TNA8u2RKTwaztlhLrWPQikmyPmB3BPt_g1Z0ad1daZuk7w16nZ2G8
Message-ID: <CAGXv+5Evm=1k4R8ezXO7Dk8P3TnSpa40wABOWt8axJz3++ABew@mail.gmail.com>
Subject: Re: [PATCH] drm/exynos: Switch to drm_gem_fb_create()
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/exynos: unbounded chroma pitch widens interlaced VP DMA
>   OOB read
> --
>
> commit a2b770c3dbf4e8c71c6d3eea8205122cf0db4415
> Author: Chen-Yu Tsai <wenst@chromium.org>
>
> drm/exynos: Switch to drm_gem_fb_create()
>
> This patch switches exynos_drm_mode_config_funcs.fb_create to
> drm_gem_fb_create() and drops the driver's custom framebuffer creation
> helpers and IS_NONCONTIG_BUFFER().
>
> > diff --git a/drivers/gpu/drm/exynos/exynos_drm_fb.c b/drivers/gpu/drm/e=
xynos/exynos_drm_fb.c
> > index 4cff2b2b630f7..e73bf05e68a21 100644
> > --- a/drivers/gpu/drm/exynos/exynos_drm_fb.c
> > +++ b/drivers/gpu/drm/exynos/exynos_drm_fb.c
>
> [ ... ]
>
> > @@ -158,7 +33,7 @@ static struct drm_mode_config_helper_funcs exynos_dr=
m_mode_config_helpers =3D {
> >  };
> >
> >  static const struct drm_mode_config_funcs exynos_drm_mode_config_funcs=
 =3D {
> > -     .fb_create =3D exynos_user_fb_create,
> > +     .fb_create =3D drm_gem_fb_create,
> >       .atomic_check =3D drm_atomic_helper_check,
> >       .atomic_commit =3D drm_atomic_helper_commit,
> >  };
>
> [Severity: Medium]
> Can switching to drm_gem_fb_create() leave fb->pitches[1] unbounded for a
> 2-line NV12/NV21 framebuffer and widen the interlaced VP DMA read out of
> bounds?
>
> exynos_user_fb_create() checked height * mode_cmd->pitches[i] +
> mode_cmd->offsets[i] against exynos_gem[i]->base.size, which bounded
> pitches[1] even when the chroma plane height is 1.
> drm_gem_fb_init_with_funcs() instead computes:
>
> drivers/gpu/drm/drm_gem_framebuffer_helper.c:drm_gem_fb_init_with_funcs()=
 {
>     ...
>                 min_size =3D (height - 1) * mode_cmd->pitches[i]
>                          + drm_format_info_min_pitch(info, i, width)
>                          + mode_cmd->offsets[i];
>     ...
> }
>
> For a linear NV12/NV21 framebuffer with fb->height =3D=3D 2, plane 1 has =
height
> 1, so mode_cmd->pitches[1] drops out of the GEM size check and is only
> capped at UINT_MAX - offsets[1] by framebuffer_check().
>
> In interlaced mode on Exynos4 Mixer, vp_video_buffer() adds fb->pitches[1=
]
> directly to chroma_addr[0] and writes the result to VP_BOT_C_PTR:
>
> drivers/gpu/drm/exynos/exynos_mixer.c:vp_video_buffer() {
>     ...
>                 } else {
>                         luma_addr[1] =3D luma_addr[0] + fb->pitches[0];
>                         chroma_addr[1] =3D chroma_addr[0] + fb->pitches[1=
];
>                 }
>     ...
> }
>
> Although vp_video_buffer() already reads past a 2-line chroma buffer in
> interlaced mode, dropping the pitch bound lets a DRM master or lease hold=
er
> point VP_BOT_C_PTR at an arbitrary 32-bit offset past the GEM object,
> causing out-of-bounds DMA reads or SysMMU page faults.
>
> Checking the interlaced bottom-field bounds during plane atomic check wou=
ld
> prevent this.

Yes. I will send a separate patch adding plane atomic check to cover this.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209092741.31=
69037-1-wenst@chromium.org?part=3D1
