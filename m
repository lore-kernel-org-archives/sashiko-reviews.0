Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796712074;
	b=B0XZzd96v0yVsQ+63W0CP3vyvwxlyabsYAc7rXqz7BnNc1fePMQ/T+0QFD6vsj456/j3
	 97vH4JvCV9cP5vCn17KLpAD+FZrQig8Gpki2BDyxvpePxS5lNuyNSv2kLAhbnUpb6Qx0S
	 8AVKz8UNtArDQib4lBZu8iKOfATOaU0Lvvhhx07/48vraxait1vdE1xruVP1eTXAFYxzD
	 Q8cdXFDfK/hZBZewKvIyJe8Hgy1Nl7fsOw/FuPmC+DPvLccgog9NgbX5fnT0SmTOodGD3
	 Yi/MYWvo8T76SvWDaAEsIpe7H13zl/n5VSx4oqlViGvDzUHvcZqaS2rO8NGqwalAgew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UbnxyHWv6xREcFLzD5UXJRmAqsBeYwXOfAY+XyRe9nA=;
	b=PS9ITmk+CWuemQj25xmDPHFsGAAo377AWlfBRyda1b1O7PQFlfHDejOLlExnShsF1lIf
	 zUVXaV621wRG03zNFzhOrLpmQaZRq1tdoVrgdDUeTzvmriIwj3oLyfz2gMwOdTmO+BPiX
	 nJS4J3h27i71TmngZtftvCWqysiKw1MA+KvKeIJCBM3gl38re/8mNCE2/oT8FoZkbARKa
	 MMKaeTBbYiw8N4cPLwC7oo94n1Jl6RR0Hp5XLA+Uh5N1tKR9zwZqlUhwm+yoeNdgJnwaN
	 sFiUflH/DXY7BsxJSRROHIuxljXKMohKQ1pSjRAIEA2f4FGJuCFGkpTkm4dcQl+5o3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Gudl+1jK;
	arc=fail smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73C3606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 06:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73C3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Gudl+1jK
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da62357acso527614d50.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 22:41:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796712072; cv=none;
        d=google.com; s=arc-20260327;
        b=Q+zUkGBwbeK6ZZie3y27iMW1dCpOn0w2m/dO3o9d8wBP3qh+Lvnpb+EajvcK7JE2WW
         Dv5QzzrdHCfMCVfCAb8HddskEnDhaA3XgI+mjEuOIhevyTRU/qZ2ZbCzLG198UanRJUI
         z1QVhfHscU2RN0LwQ8ADyjb8ODEF4KN8JPw05yNHRsTvDKLgs6tOxgTZUKdUjlK3Bu/b
         X+ViOZNUVQ/pkzBobShAfukHAzKR3gyFblawqAxMCK3eTK/IuVlP6Y4DTemADkDVdOs/
         VLBDrEI2PBW4ifMR2GVDYaXL4go36CTExhJtnbpSNuNsanKsawukRoHseG8W3c6Bba4z
         No1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UbnxyHWv6xREcFLzD5UXJRmAqsBeYwXOfAY+XyRe9nA=;
        fh=xv2PzK2OrppitVgPEpJV6EfBrgOXdxjwCM5jJKQHS10=;
        b=NYVprw21ZsUqN8r+o2U/QjZ0ortUfaMjAZ3URWxBQNHb02DpIxOGxiGjq2modn2mwb
         z4d1XW0EBXRPtO/jT7oXgrD/ZfVDHuDoNIL1Vh0rRERIDf1Ih0zfvGre4u7LD+vD5Ll5
         n+6lRqHkfz78zLfihEv/oIbCG8NpunCRr36WeV9sVQ4bVqWONC8mdA9ogByvS6JL1Kmz
         nFuqNfLBEEE+HPXUEMtcSrYVxKHr7Lk6gJXS2P1lE9WvOB1gH1Dmxv5n9sKN5WcU8lMJ
         Noy01ofpuhL42ZG1a0VZg8zoOSFwH75kHTdzyjxUVjfxUqLcUdzR+wOYSqOf69FC5261
         OgCg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796712072; x=1797316872; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UbnxyHWv6xREcFLzD5UXJRmAqsBeYwXOfAY+XyRe9nA=;
        b=Gudl+1jKyjU+DIQ7piRPNB7k+Qt8/mnaWOUy2zab0Mh46UOZHngaR+p57dqp0jPQeh
         IUz4s4uAis0LXJLxiWAzjtab5dqtPiCG/UeKcAqfjYgG0c/tnvVIPd+Cc0554E4vwJov
         dBdi4YNXUIBM+p5GjbkBsXZEg2AjUC7bMzntg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796712072; x=1797316872;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbnxyHWv6xREcFLzD5UXJRmAqsBeYwXOfAY+XyRe9nA=;
        b=LphAiJv0M2FfMDzpDeER3bWv+7WdxNBHxOKG8NrL+awgxevmhEGb9MhmGnH7QyZv6U
         wKtoKJTCF5lTXrm1+40bqPoOlsWTS55WoHFqAude3bJzKndyY9OQNDHKaAEZv21mxIDA
         kaWJrbH4TgqMKkS31xy5LKx0WBiQt2u725WmCW6ziyhlXcOt9hKTudv38H4qE+nh1lhW
         EP63HIMFWF9Hpy+uF46Pna+s1JnLh6ce//IaufjxdfmlcV2ke3jo8xQnriwpPfF5Opqr
         wwrSzO7Ujs0LISarV3eDKqGMyVR4Yl7LtXmS4MQtr4/3/p+6fUIsUoGWTDGmfVRSy9iF
         RTaw==
X-Forwarded-Encrypted: i=1; AL+hErGQyhTunTHPxSO5kwCG7Lblk3QNi2prSRD2pPspbGWUtgv3z578cWaWLXqt2RqTDaHL3EbmBwMatenKiRHU1gQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFWHdQ1gBDIp3gBmfli8c/gMeSuKx6AEyRhCfakUkpdwJ+i15Ix
	IYlPF84Lp1g6jHwLu9azz+PZN8aR9sgcpc/C7M37JSHHK3qfF8DHnSCbIBbMhY+NvRYVSDsEdAt
	OGlWCWGFkYZmw7PR50+meiQX+c3zaFNGSFtQ9WumT
X-Gm-Gg: AZFdTZf5i4ay8347wVZysOKc2BYMUrGLPu4K/EJ2T0TMwaDXFcFcNDECip0JvwtXJxT
	8axGybWR1VbvHv3OOC9ChRcxg4IKpr2UKbp4O7bILONAsXr4YPhG/TUnQvbG6VEN3gLPUehh95N
	EyXSDgRs2Q/2scKeMIVyEfbDyZq7TP4iEVr1rggAkweHnFDOt/qPccrraLaAF3Y3/m95YS88exG
	140BlKz/l3rUx9kj9EwdgTIisHcQMjzy3BmeLcQH2+9xepK2vT9imnc66mpsqsHK/FKlaLwGovz
	6x3/Jkvwlus4CPdCkBLRQXEqm1nnuhqZxkQ19HWRZ83Qs4sjZLZVxv5Gn97zI6arDeCIgxyS5dW
	spvxhYEwmcQ2kxTCWMXYRk9eftwnQQF68GJJe7g==
X-Received: by 2002:a05:690e:150d:b0:67e:9de8:f73c with SMTP id
 956f58d0204a3-67f7246d9e7mr4882856d50.52.1796712071919; Mon, 07 Dec 2026
 22:41:11 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207213828.842285-1-me@timsurber.de> <sashiko-outbox-255253@kernel.org>
 <CAGXv+5FfoYUn2VgTTT-YK0hxMXdLwxGv1gvPLPQk+tCYuM_gOw@mail.gmail.com> <69b6fc54-e5c2-43e4-a8d3-13d4862cf563@rock-chips.com>
In-Reply-To: <69b6fc54-e5c2-43e4-a8d3-13d4862cf563@rock-chips.com>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 15:41:00 +0900
X-Gm-Features: Aa3M54ov77OoXcP5CE_ultnnLO3X77nIa23FtQq2shDd5YMYz3Y9TVKh1FAqu88
Message-ID: <CAGXv+5EkgKrm405e=h7h3MM50B4LY3KYLM_t0W2awBfikM4cPQ@mail.gmail.com>
Subject: Re: [PATCH v3] drm/rockchip: vop2: Reset the AXI master after
 detaching the IOMMU
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Simon Xue <xxm@rock-chips.com>, 
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, Tim Surber <me@timsurber.de>, 
	dri-devel@lists.freedesktop.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:18=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chips.=
com> wrote:
>
> Hi,
>
> On 12/8/2026 11:25 AM, Chen-Yu Tsai wrote:
> > On Tue, Dec 8, 2026 at 7:12=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> >>
> >> Thank you for your contribution! Sashiko AI review found 2 potential
> >> issues to consider:
> >> - [High] drm/rockchip: vop2: AXI reset still races with PRIME IOMMU TL=
B
> >>   zaps
> >> - [Medium] drm/rockchip: vop2_disable() detaches IOMMU before resettin=
g
> >>   AXI master
> >> --
> >>
> >> commit ebceebaf30f19a8c68728d80ba6f88bbd8afe86d
> >> Author: Tim Surber <me@timsurber.de>
> >>
> >> drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU
> >>
> >> This commit reorders vop2_disable() so that rockchip_drm_dma_detach_de=
vice()
> >> runs before vop2_reset_assert_deassert() on vop2->axi_rst.
> >>
> >>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/g=
pu/drm/rockchip/rockchip_drm_vop2.c
> >>> index 76d151b8bc52b..539181570127f 100644
> >>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>> @@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
> >>>
> >>>  static void vop2_disable(struct vop2 *vop2)
> >>>  {
> >>> -     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> >>> -
> >>>       rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
> >>>
> >>> +     /* Resetting with the IOMMU still attached can hang the SoC */
> >>> +     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> >>
> >> [Severity: High]
> >> Does detaching from private->domain still leave the IOMMU active durin=
g the
> >> AXI reset for PRIME buffers?
> >
> > So I think the bigger questions are:
> >
> > - Does the AXI reset also reset the IOMMU?
>
> Yes, it will.

Bummer.

> >
> > - Do we need to keep the dynamic IOMMU attach/detach for vop2?
> >
> > AFAIK the dynamic attach and detach was added at the time for vop becau=
se
> > the IOMMUs lacked control of the shared clocks (and power domains). Tha=
t
> > is not true for vop2, so perhaps we could just drop the code around it?
> >
>
> Could you please provide more background information?

My understanding is that when VOP MMU was added initially on RK3288 in
v3.19, it lacked associated clocks. The clocks were later added in v4.18.
Meanwhile, the VOP driver was added in v3.19 and DT enabled in v4.0.

For the IOMMU to work correctly its clocks need to be enabled for any
IOMMU maintenance operations. There is also a large comment above
rockchip_drm_dma_attach_device() in vop_enable():

/*
 * Slave iommu shares power, irq and clock with vop.  It was associated
 * automatically with this master device via common driver code.
 * Now that we have enabled the clock we attach it to the shared drm
 * mapping.
 */

OOTH, when vop2 was added, all the IOMMUs had clocks described. Only
catch was RK356x on which the IOMMU initially was missing its power
domain, but that caused a hang and was fixed, and the fix was backported.
So I think vop2 doesn't really need dynamic attach/detach. But the AXI
reset complicates things.

> > And all the IOMMU clocks for vop platforms missing were added in v4.18 =
in
> > 2018. Maybe we could revisit the mechanism? It makes adopting GEM DMA
> > helpers in the Rockchip DRM driver very complicated if not impractical.
> >
>
> Could you be more specific? Does this imply that the private domain
> should be removed?

The recent rework of 32-bit ARM DMA API [1] should allow the driver to
just attach all vops to the same domain (probably the one on the first
vop), instead of using a private domain. Then the standard dma alloc
API could be used, instead of the custom allocator and iova mapping it
currently has. In short, the driver could switch to GEM DMA helpers
and drop a lot of custom code. (It's probably doable now, following
the pattern of the exynos driver, but the API rework makes it simpler.)

But if the driver needs to manage the clocks around IOMMU operations,
it just gets messy. I haven't really mapped out what a workaround would
look like yet.


ChenYu

[1] https://lore.kernel.org/all/20261118-b4-arm32-iommu-dma-cookie-v4-0-0c5=
561288e22@nvidia.com/

> >
> > Thanks
> > ChenYu
> >
> >> On ARM64 with CONFIG_IOMMU_DMA, iommu_detach_device() re-attaches vop2=
->dev
> >> to group->default_domain via __iommu_group_set_core_domain().  Because
> >> pm_runtime_put_sync() has not run yet, rk_iommu_attach_device() adds
> >> vop_mmu to group->default_domain and calls rk_iommu_enable().
> >>
> >> Meanwhile, rockchip_drm_dma_init_device() sets drm_dev->dma_dev to vop=
2->dev,
> >> so PRIME dma-buf import and teardown map and unmap on group->default_d=
omain
> >> without holding vop2->vop2_lock:
> >>
> >> CPU0                             CPU1
> >> vop2_disable()
> >>   rockchip_drm_dma_detach_device()
> >>     iommu_detach_device()
> >>       rk_iommu_attach_device()
> >>         rk_iommu_enable()
> >>   vop2_reset_assert_deassert()
> >>     reset_control_assert()
> >>                                  rockchip_gem_free_object()
> >>                                    drm_prime_gem_destroy()
> >>                                      dma_unmap_sgtable()
> >>                                        rk_iommu_zap_iova()  <-- SoC ha=
ng
> >>     reset_control_deassert()
> >>
> >> When a compositor frees PRIME-imported buffers while the display is
> >> disabled, rk_iommu_zap_iova() can still write RK_MMU_ZAP_ONE_LINE to
> >> vop_mmu while axi_rst is asserted, causing the same RK3588 hard hang.
> >> The new comment saying the IOMMU is detached is also inaccurate on ARM=
64.
> >>
> >> [Severity: Medium]
> >> Can detaching the IOMMU before asserting axi_rst expose untranslated D=
MA
> >> reads if standby times out?
> >>
> >> If wait_for_completion_timeout() on vp->dsp_hold_completion times out =
in
> >> vop2_crtc_atomic_disable() (such as after an IOMMU page fault, which c=
ommit
> >> 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robus=
tness")
> >> used axi_rst to recover from), vop2_disable() still runs with aclk ena=
bled.
> >>
> >> rockchip_drm_dma_detach_device() runs rk_iommu_disable(), which ignore=
s
> >> stall timeouts, disables paging, clears RK_MMU_DTE_ADDR, and releases =
stall
> >> before axi_rst runs.  Any wedged AXI read using an IOVA can then hit
> >> untranslated addresses or fail rk_iommu_enable() with a WARN_ON().
> >>
> >> --
> >> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207213828=
.842285-1-me@timsurber.de?part=3D1
> >
>
> --
> Best,
> Chaoyi
