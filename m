Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400376;
	b=lL0l0g/m9OPNAqgmuOFOdLhRzZtSb6G0W3dGgdl3uycbQBCUyXIAV0oWbKNVyfOFC0IT
	 hjjmbx48fSEp0HbIRPs5caqODNbgrYfdPbOl9wWQCjVboW5wxCZQtSsOwPwraFaWhna/E
	 QtGXh1NSHusRg9uLKnpcs4YYDerFiRwp3BR6S0Gh/jxXeXk2+r7y/wM6UkPjNkMDy99Rb
	 ekQ9mViQrevlyVf9g1+w58zHWrxBd2+r//JUwTEb1xoiJh+fXh1XAFpzaiPE/C4z0ReZI
	 LHe5NXJcHR0eCcuInpUNdsLCTkaoPRGH6X41EQY9UmIXcTYbOHs/c8Drw6ZHzWCc9JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ku+p++1aUo7c9cC6npFeD8Wt8Ea8GkoOdCsNiXZZFG4=;
	b=V4Yvwekp6nqt26w58xtKA1z0Yl0ErJaJMyKHkzc0H6SwT9e80l5RqZAQjKgB+xrq8Xc7
	 XzNqGAYxvGDD7pjiMn3ixWO3CS0a1VBLcOm7gKLuzBUYwC8YiPl1ftk9GQePNl7Dodxg/
	 Weik8kq/UPY8F1V9aTlO8h2UIROwt1jIaTi09JiilzoHPOgCOXrEqiT/MpMA58zEdW8si
	 4WgSp60idrk6Tb5u2UcZCjUuwCumrn/hgUYWaEWYH7m+cg5h5izvSDgswPVRyCbSQcw3+
	 brxYmR1tGYWLHPm1PQ1wxmwdpNPCoQa5sthz1SnrLDWCWLdFakwLGZavVS3BoXQ3Slg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJy1C005;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3846606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 05:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3846606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJy1C005
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so1831924a12.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 21:52:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797400374; cv=none;
        d=google.com; s=arc-20260327;
        b=Jtc4xPpCSxqvBA0M34iynrdikOt+km9KMopc09O1+iYFR1lr7svTK1AITjdRB57bEz
         R1IG+cEmGJkSoljp0jG30yhX2VswD9mTzVzZlDTc4D5xqIXZ276n61ZcU4tUXVSo8xYs
         XAg0ob8yrDksISNcDqFk1B71+ZuGsPAXIbNZ482gL5HL23nCogqDYeGHvyzYgcIe8VT/
         jCoWRQtQei81oyOrRQLcDxbV3nRsBaaTk+y72juyvSZk+Uu43K9Dc2yC/7DnTYKX5JXo
         qt4TrgK1WCgmkWYz/HP/fSsGhT1o9fBQkohHyGmmnNLRNgOUg6bIOgzdqmi9lcWMU1m5
         uPHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ku+p++1aUo7c9cC6npFeD8Wt8Ea8GkoOdCsNiXZZFG4=;
        fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
        b=TW3/20q83k2bFQUXEu9Wbw3b049qJpsoTYtcpjm1Slkjry0MM/pBbABh4CgJPWRYkx
         lyBDGESh9y1xIl4bkRKrpzMs+VFjLIYsIsmg6cpJml3hbInj9GUaopY476ytg1A5Fuw8
         UVOaTjl1iznjt+t3eIwZGuRvTnngR6Ups/OtJD33BhsLSX1+YjHZ1tHSIfvkAIzTf4xU
         g1CtuSsRTQhPBUEmFrbRKld47PQJadc9+Efc/T+MPt6XbWyju8UzIwIVn+x6aYOOOcq8
         szrru2SNNjHxDZRQ7mMGTnWyt86gFSytyPBBkgnghM0MYoKhibVwxDfThZenCVx9Bi7T
         q4og==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400374; x=1798005174; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ku+p++1aUo7c9cC6npFeD8Wt8Ea8GkoOdCsNiXZZFG4=;
        b=xJy1C0056GR5qsTluqWyTu30lJ1ZERYTDEc4/OL/EDlh4ZmMhRxq3dHOnhckAubwIY
         oXSeiSukdkGaqpNx7wfjXdw/nBFuCFK/N3hIQgbb8eLc7+KRwelIi4ZpBGusVmCtsYR4
         GJ29oGLXOU0WkMLwqceUUcMLP26nMIyLlhPHo+VagTvYtldKEXKIl34MvNT+b81QjuCa
         tUS54FguZXKIE+Paupe78X0Bm00zReee0z+JJeK4lTYpytkIQwj8O7eGY6L6MWCkfcXX
         igkpWbieartkpltrmdIqj61jPiwgX1fAmFaTtBF/DSx+thpM1lX2QcljpcyAv8W/MFLZ
         F+Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400374; x=1798005174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ku+p++1aUo7c9cC6npFeD8Wt8Ea8GkoOdCsNiXZZFG4=;
        b=nfGoOfqwNRvH3WtCvhCPaB3Uavr47Xc2b8YIMx8h/GXrYK8svxxxs6tV99So8HnsYr
         oqcsqR2uI8FMPCf5Bsdw2/5wCfUNW5kCC1GNgGzwNwbuJ87NXveyBzEh4+bM0GlZHLlk
         vNDLrt4+61JnENTV+FSfUzAhY6xKY/xQHYwhbsi6YYrBSdejP7JUxMc8mo9Cil5uKO1i
         goVCtafdAkU+pA6QITCkFvGI1BPDluJnOv5Oehj/5Ao8XcWh9MmInVAZLJRl4vl1slgk
         PUkRn7YvJALPBYgZID8vQ3yHTorcx4qOsy0uwnNeG36E5zr69YNQzXTmVmhzHTfeQutk
         Cz8g==
X-Gm-Message-State: AB4q+uE3xlGH0NTKLnTQ8680kt+SUlqOrXcmFB4arD4haIVUQtuiDP9i
	Nc7LGosl2kASAhF5+Hhf+wcPm2H/aZvpzMsGv+zvjGU/PzPeLpW/XLeVLn7WRgPRZOvRpZChv3m
	9Mki6aGYIWCi5cc5sKNtiqc/I4M9ERS6i9bH5
X-Gm-Gg: AZFdTZchy2t5pw1sfDB0IFyI0i+Mn+DiOfuRktdl8ziptNbkB434xdIe773eIjNxlbJ
	olpb5vQQbh9hMnhRd5hbOXfzKOtMAn9mRc+AYD0vr9eThqir5FZGO7Blc+x7jZ0dqv1Y1elFs6u
	p81U79fQVo+kZpvOFw3p447XsFTDiBMUi+JiEPTZxZfTueN3wxP8lng0leAAtvUUKPlujzP0PQJ
	5p5JpeyT7AdTq0XM2Z8Zhy5MgrFys916pFwCrEYJQPgLUN61p6ed2qNXXaaO7GTJygjFHJILc/W
	IXhWTvPZlZTzNBhhE72wVQAJskRKks1CmjeHLnwrUeGh8Bi2NeKto5SoiEiV3hsEExCfTKludL3
	OWNGWJodBObgco2PTitOI96HmY+RfhUuWWD05qEPjshI5fLXjEWKlTb/8csx9lhqF4QGsrVp+TF
	i5sn1D8h4LDEDr+vnn
X-Received: by 2002:a17:906:c14a:b0:c52:5d33:2dc2 with SMTP id
 a640c23a62f3a-c5674a66d5dmr62495566b.5.1797400373601; Tue, 15 Dec 2026
 21:52:53 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216052702.79263-1-dracen1111@gmail.com> <20261216052702.79263-3-dracen1111@gmail.com>
 <sashiko-outbox-272187@kernel.org>
In-Reply-To: <sashiko-outbox-272187@kernel.org>
From: Dracen <dracen1111@gmail.com>
Date: Wed, 16 Dec 2026 13:52:41 +0800
X-Gm-Features: Aa3M54qFeQzdBWZaU3At46S9fj6qUfaHF2Bjx13El1iMfW5Zp1x86bhG1BJZLNw
Message-ID: <CABZ_COksE9d+hYfugTEE+8bep+j7jfpV2arJ9qxXmH7+BRSkDA@mail.gmail.com>
Subject: Re: [RFC PATCH 2/2] drm/panfrost: add SUBMIT2 ioctl and advertise DRIVER_SYNCOBJ_TIMELINE
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review =E2=80=94 all three findings are valid and confirmed:

1. Unbounded sync_op_count / kvmalloc WARN_ON_ONCE and OOM:
   I will cap sync_op_count (e.g. PANFROST_MAX_SYNC_OPS =3D 4096 with a
   compile-time static_assert), returning -EINVAL when exceeded, and
   allocate the temporary sync_op and signal arrays with
   GFP_KERNEL_ACCOUNT.

2. O(N^2) chain walk / soft lockup in panfrost_push_sync_signals():
   Capping sync_op_count bounds per-ioctl work (both sorting and chain
   insertion), and adding cond_resched() inside
   panfrost_push_sync_signals() (which runs outside locks) avoids RCU
   stalls or soft lockups even on long pre-existing chains.

3. iter.chain reference leak in panfrost_add_sync_deps():
   Confirmed that dma_fence_unwrap_first() acquires a reference on
   iter.chain that is only released when the iterator runs to
   completion. I will drop iter.chain via dma_fence_put(iter.chain) on
   the early error exit path.

I will fold all three fixes into v2 once there is feedback on the UAPI
RFC questions in the cover letter.


On Wed, Dec 16, 2026 at 1:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] drm/panfrost: unbounded sync_op_count triggers kvmalloc
>   WARN_ON_ONCE and OOM
> - [High] drm/panfrost: unbounded sync_op_count causes CPU soft lockup
>   and O(N^2) walk
> - [Medium] drm/panfrost: leaked iter.chain dma_fence ref in
>   panfrost_add_sync_deps()
> --
>
> commit 8ff26cc3607c5389b23dfb2840807a4b33c7f76a
> Author: Dracen W <dracen1111@gmail.com>
>
> drm/panfrost: add SUBMIT2 ioctl and advertise DRIVER_SYNCOBJ_TIMELINE
>
> This commit adds the DRM_IOCTL_PANFROST_SUBMIT2 ioctl with binary and
> timeline syncobj support, bumps the driver minor version to 1.8, and
> advertises DRIVER_SYNCOBJ_TIMELINE.
>
> > diff --git a/drivers/gpu/drm/panfrost/panfrost_drv.c b/drivers/gpu/drm/=
panfrost/panfrost_drv.c
> > index 8ea0e6aa7bc8e..406ba2da663c5 100644
> > --- a/drivers/gpu/drm/panfrost/panfrost_drv.c
> > +++ b/drivers/gpu/drm/panfrost/panfrost_drv.c
>
> [ ... ]
>
> > @@ -399,6 +413,334 @@ static int panfrost_ioctl_submit(struct drm_devic=
e *dev, void *data,
>
> [ ... ]
>
> > +static struct drm_panfrost_sync_op *
> > +panfrost_copy_sync_ops(u64 user_ptr, u32 count, u32 stride)
> > +{
> > +     struct drm_panfrost_sync_op *ops;
> > +     u8 __user *in_ptr;
> > +     size_t total_user_bytes;
> > +     int ret =3D 0;
> > +
> > +     if (!count)
> > +             return NULL;
> > +
> > +     if (stride < sizeof(*ops) || stride > SZ_4K)
> > +             return ERR_PTR(-EINVAL);
> > +
> > +     if (check_mul_overflow((size_t)count, (size_t)stride,
> > +                            &total_user_bytes))
> > +             return ERR_PTR(-EFAULT);
> > +
> > +     if (stride !=3D sizeof(*ops)) {
> > +             uintptr_t end;
> > +
> > +             if (check_add_overflow((uintptr_t)user_ptr, total_user_by=
tes,
> > +                                    &end))
> > +                     return ERR_PTR(-EFAULT);
> > +     }
> > +
> > +     ops =3D kvmalloc_objs(*ops, count);
> > +     if (!ops)
> > +             return ERR_PTR(-ENOMEM);
>
> [Severity: High]
> Can an unprivileged user trigger the INT_MAX WARN_ON_ONCE in
> __kvmalloc_node_noprof() or exhaust kernel memory via sync_op_count?
>
> sync_op_count has no upper bound and kvmalloc_objs() omits __GFP_NOWARN
> and __GFP_ACCOUNT.  Passing sync_op_count =3D 0x08000000 with stride 16
> requests 2 GiB before copy_from_user() runs, hitting WARN_ON_ONCE in
> __kvmalloc_node_noprof() (crashing panic_on_warn=3D1 systems).
>
> A smaller count still allocates nearly 2 GiB of unaccounted memory for
> ops, and panfrost_prepare_sync_signals() does the same for 24-byte
> panfrost_sync_signal entries (which can exceed INT_MAX on their own)
> plus up to sig_count dma_fence_chain_alloc() objects, risking OOM.
>
> Should sync_op_count be capped to a limit like DRM_SYNCOBJ_MAX_HANDLES?
>
> [ ... ]
>
> > +static int panfrost_add_sync_deps(struct drm_file *file,
> > +                               struct panfrost_job *job,
> > +                               const struct drm_panfrost_sync_op *ops,
> > +                               u32 op_count)
> > +{
> > +     u32 i;
> > +
> > +     for (i =3D 0; i < op_count; i++) {
> > +             struct dma_fence_unwrap iter;
> > +             struct dma_fence *fence, *f;
> > +             int ret;
> > +
> > +             if (panfrost_sync_op_is_signal(&ops[i]))
> > +                     continue;
> > +
> > +             ret =3D drm_syncobj_find_fence(file, ops[i].handle,
> > +                                          ops[i].timeline_value, 0, &f=
ence);
> > +             if (ret)
> > +                     return ret;
> > +
> > +             /*
> > +              * Unwrap container fences (chains/arrays) so drm_sched s=
ees
> > +              * the underlying scheduler fences for deduplication and
> > +              * pipelining.
> > +              */
> > +             dma_fence_unwrap_for_each(f, &iter, fence) {
> > +                     if (dma_fence_is_signaled(f))
> > +                             continue;
> > +
> > +                     ret =3D drm_sched_job_add_dependency(&job->base,
> > +                                                        dma_fence_get(=
f));
> > +                     if (ret) {
> > +                             dma_fence_put(fence);
> > +                             return ret;
> > +                     }
> > +             }
>
> [Severity: Medium]
> Does returning here leak the dma_fence reference held in iter.chain?
>
> dma_fence_unwrap_first() takes a reference on head in iter.chain that is
> normally released only when dma_fence_unwrap_next() finishes the loop.
> If drm_sched_job_add_dependency() fails (e.g. -ENOMEM), returning early
> drops only fence and leaks iter.chain, pinning the chain in memory.
>
> [ ... ]
>
> > +static void panfrost_push_sync_signals(struct panfrost_sync_signal *si=
gnals,
> > +                                    u32 count, struct dma_fence *fence=
)
> > +{
> > +     u32 i;
> > +
> > +     for (i =3D 0; i < count; i++) {
> > +             if (signals[i].chain) {
> > +                     drm_syncobj_add_point(signals[i].syncobj,
> > +                                           signals[i].chain,
> > +                                           fence, signals[i].point);
> > +                     /* Chain ownership transferred to syncobj. */
> > +                     signals[i].chain =3D NULL;
> > +             } else {
> > +                     drm_syncobj_replace_fence(signals[i].syncobj, fen=
ce);
> > +             }
> > +     }
> > +}
>
> [Severity: High]
> Can a single ioctl cause a CPU soft lockup or RCU stall in this loop?
>
> With no cap on sync_op_count, an unprivileged user can pass N ascending
> timeline points for one syncobj.  Each drm_syncobj_add_point() walks the
> unsignaled chain via dma_fence_chain_for_each() without yielding, giving
> O(N^2) uninterruptible steps (around 20 billion for 200,000 points).
>
> panfrost_prepare_sync_signals() also calls non-yielding sort() instead
> of sort_nonatomic() on the unbounded signals array.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216052702.79=
263-1-dracen1111@gmail.com?part=3D2
