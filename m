Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797450031;
	b=I2JWdO2PGX8+Si0HtxYWq3EhPrDSIdkS0KqgP3GbFI+DqC57jY8U0ym5IrqAjwafUtDy
	 Xj/j5SBrdLpr3ylAk1hCsdt/47ee5SDqiRRY8YP/NLVaXEEWW6Iuix3OP2Jbw7oqgvCT/
	 QCdz0QDPUarKF2OnqZiSiwouWIBXNwrCHlBuMvpJgN0pk0kucVifXKn/sXAKu3uMhtKbC
	 q22Oa/FWLhoEHfy6JfTNBWSLxe4LyHHZXN67cD+M9GOSuqyp2T5J/c7wDf4HupCY3Ty+D
	 d8kYA7kY4OEfQdZYNP1n3sQdC5z9urSdPk5hnskyhU5JbAqpC9Kieu8/GOIYPlrucHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=WqQXx3n0fpxcnxqsbd2kr34QOywYGhfBO0/B2NSJExU=;
	b=Nbqy1Iis2MFvm6F47CvepCnfIkLKS3NXVfwYGRGWsdc2vO4OXXQ2N0etFQbJJWHPW1kR
	 FU+UJ/w63kojNH+JI5rC0gk5DAW4Q84uBuG+yO+DxZly9EppsMi2D4u+/9EGOwjuSec9v
	 f2ntHTkDwnjNwGxAoQtUkWkGI7rotTteUi/8R86YE9GWnxFp8YGup9YLPl1OuluuN2RcK
	 ZKGGBf72pcC7NHKzZ/Hjd4TB3x5M8+eO65/a5iemtUnXuSbQ+PWY1KxdkTfaUTnygs3N2
	 WLVOrlFKnDWGVo3M6yjCig7CV2LeKGK1IfW3LV9eiJXguuU+INNwEbpRioXvROpB4bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ta6+c/Je";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFEF606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 19:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ta6+c/Je
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so336675a91.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 11:40:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797450031; cv=none;
        d=google.com; s=arc-20260327;
        b=RL6u4GfY2uYL2bWPR3b3jfXMfX4bLNKOUiEly/2U0/zf+YfuAvNpW1IhNZDhfbr5X1
         icEKt96K3THb/CCyzbbZTZKHj/QVSDlgarFFKE+Dy/xb9+QFtiCMrE/vr1Me6dGRedXM
         4xiabR2NMjD+HmPS6gWp6WFoccOmYF3jcC2oVSdExGxF+1QX4PdXrdaXz0ByD5ii5Wjg
         YDB+W/jiyC+BS5Hn1f1MreEIBEOufQStq03Up8xLcEZHPwavfulrKt1ztcGbn6DjdM4b
         yDcfxfLVdajx7/YMamfkuXBIZTmkmA6XEE6Axu+GCjWZoDLazdt23D/PzvScvLEUoPte
         qZcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WqQXx3n0fpxcnxqsbd2kr34QOywYGhfBO0/B2NSJExU=;
        fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
        b=WJ10Bz6l1yQIJNSqY2MkJcOEz5CQTv0Bcg5Fg9DXBoWrfWP/lwiFDb3BVFDwrY6XYb
         0/Foh0DkbLpUIsXTXEnrJEu0fViUwCgrjD8ZaM3oD4v8ApDcHQbt1jegFBbPsL7cCRTX
         XjlMVVFkkBvKVuEmmWnoSf9Z5uwBwdpcJ2K7PKzzbpGcsmwXlrNA7rcc0VIZWduD4dfh
         bPov57Y0HfRS4iqUPGLmp697090JjWM8XV2nyi4N59M3f37rp+NjE2zo57bcAG/lkKCf
         75UQaiV77PjTvGu1mLyrFYo0a7/RWJUjyBHEjolIf6Ge3y0z2Z95tHN04AgQbwgjJj4U
         WuUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450031; x=1798054831; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WqQXx3n0fpxcnxqsbd2kr34QOywYGhfBO0/B2NSJExU=;
        b=ta6+c/Je9wSD2mk8itmukj1NWlHg+X908qmgVJUEudP/Jwt9M4myUlC1Ym6O2qqGTn
         F7ifueJKbkA0755pQx9Oerx1nqeIx4OSDtHfb8metknXWavLE+8SB1je2x89XkUyheVr
         KPONQy2VyxSTeMdUPn8GG/kZQvtMxKDECGMehBj3QKVPEPCkR1e9kQEHdzFsOkFhj0s+
         4f9HUNbjJMsiLVqArTh90n9/hFYKNBHO0EQHBFiqZGL6FSwFJCNj9nM5zcCthJOD1712
         iGLWwAfvzQ/4T2q2KwLyol++T09Prox2gKuhvAztY7QKO2QBNBGX9BDgf3yZB/rx4rmz
         TKxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450031; x=1798054831;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WqQXx3n0fpxcnxqsbd2kr34QOywYGhfBO0/B2NSJExU=;
        b=ONiLdM4WUxI5KGuT4gagi6q8dVLukUQFNNY/lIez2OdEGsgL2HfVyzqKymWHf9+uP+
         KTGsPmMuTtv0OkrrVNtUk3Vl4sBQoOIVErSSyMCLmLmMQ0BRPZFAgHCVU8i5+AJ7ajWs
         n1ZinryIafWHYUgg5lf3GVq1UMAzmas8tDIYsJHVjrut+sG41chNF3GrBBCha2W5ulaV
         /VTlPzvAnZ7v3U+D1Gsk/XGxmiU+gGUPGclKaLGU+zUDbV8q64TmMEn7Y41+xr+03Vpu
         inFco39DyBGnJU8DDMfiD0PNk6yj4r6R3P/YrDhV/+odMj8yYDc8belBgtMAUvqwJpu6
         Tf6g==
X-Gm-Message-State: AB4q+uEj5UntHDV16UmvvTsjWDHBso/LMqvsug5DKwih419TVFxcOKES
	mWJ4hugl0AhON2rQ9/XunAcYK83wJnarikTrRhegvk2+yPfXr2CRuk+ftb/H0yIjKu75UV8a35+
	Q6XLh63SDMZrscwzAQETadvLNL/AvsCzTIA==
X-Gm-Gg: AZFdTZdRvLbTYyxr+IUxyorW+56a3fRGZ2clhQ2weZXXej1ghA1j4CVbBs+s8AnLOki
	3QSAxlWRS2WPZc4ZqEXxHXDdz/BcXfmvsA3k1ZsqSRVBPtV3mdGZXyfYQXrVCvVKTcAcgTdBZRS
	8iUPixMHTC7RuhYQps+THquXnF++LVgU+nP/EkyQaJCDP/QcekP6LKQYbUL4HAQAYXI3LNyVedm
	nsVRJZWW9URz4SSzXwWT2ab25h00ZOTCdjh0qEZPtufhVqhHquNJkn8nq1JJWjmtsvufFnKT+9b
	8ZRx4AnF6dsiShi6aZAbv0jl4nWF4e88ugbv/zEeCWAVXawtLV6NgutCQjHUl7c51MtCAYqdd//
	im68O2cr/faZCQ5mZd8Qgcx7ANChh2iyjMlkDae/emLaog1UZmKBkYOKWmwWMSwFatOx0/588pT
	JfARJVTvaIE6aoQQ4=
X-Received: by 2002:a17:90b:1646:b0:3b5:dd3e:8fc8 with SMTP id
 98e67ed59e1d1-3b945e35548mr6381949a91.0.1797450030472; Wed, 16 Dec 2026
 11:40:30 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
 <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com> <sashiko-outbox-273637@kernel.org>
In-Reply-To: <sashiko-outbox-273637@kernel.org>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 14:40:16 -0500
X-Gm-Features: Aa3M54rjaUG9jO1dr055NLL_fcQuVCX6ZU2Y-jR0rdwEXus-WvdcZ_mRl8JSKDo
Message-ID: <CACu1E7FbDJe=opKMfhus08npNiW_FNdVH7ruxVPUYZg4b4BUKQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:07=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm: MSM_PARAM_GMEM_BASE silently changes from 0x100000
>   to 0 on A702
> --
>
> commit 13c987b6369bf6c22826d66c4debc165e2bd438b
> Author: Connor Abbott <cwabbott0@gmail.com>
>
> drm/msm: Add MSM_PARAM_GMEM_BASE_V2
>
> This commit adds the MSM_PARAM_GMEM_BASE_V2 parameter returning
> adreno_gpu->gmem_base and updates MSM_PARAM_GMEM_BASE to return
> adreno_gpu->gmem_base for ADRENO_8XX_GEN1 and families older than
> ADRENO_6XX_GEN3.
>
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/=
msm/adreno/adreno_gpu.c
> > index 2c0f4d4dad918..9e31cb88f2b98 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > @@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct =
msm_context *ctx,
> >               *value =3D adreno_gpu->gmem;
> >               return 0;
> >       case MSM_PARAM_GMEM_BASE:
> > +             /*
> > +              * This is wrong! However it is kept for backwards
> > +              * compatibility with (broken) old userspace. Older Mesa =
relies
> > +              * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but th=
e
> > +              * actual value is non-zero for some A7xx. It still relie=
s on
> > +              * it being correct up on A6XX_GEN1 through A6XX_GEN2, so=
 still
> > +              * return the correct value there.
> > +              */
> >               if (adreno_gpu->info->family >=3D ADRENO_8XX_GEN1)
> > -                     *value =3D SZ_64M;
> > +                     *value =3D adreno_gpu->gmem_base;
> >               else if (adreno_gpu->info->family >=3D ADRENO_6XX_GEN3)
> >                       *value =3D 0;
> >               else
> > -                     *value =3D 0x100000;
> > +                     *value =3D adreno_gpu->gmem_base;
>
> [Severity: Medium]
> Does this change MSM_PARAM_GMEM_BASE on A702 from 0x100000 to 0?
>
> In a6xx_catalog.c, A702 has family ADRENO_6XX_GEN1, so it takes the
> fallback else branch in adreno_get_param().  However, adreno_gpu_init()
> excludes adreno_is_a702() from the SZ_1M assignment and sets
> adreno_gpu->gmem_base to 0.
>
> Previously MSM_PARAM_GMEM_BASE returned 0x100000 on A702, so returning
> adreno_gpu->gmem_base here silently changes the legacy UAPI value for
> older userspace on A702.  If A702 needs to keep the old behavior for
> backwards compatibility, this branch should preserve 0x100000 on A702.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-msm-g=
mem-base-a7xx-v2-0-2e079d2b7264@gmail.com?part=3D2

From what I can tell, it seems like the old value was broken on A702
and it happened to work out because the HW ignored the offset. It
should be safe to change it, even with old mesa, to a more correct
value.

Connor
