Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714362;
	b=sfz3Z8vqKZylzXmsFWRqmXAs0CBXC6wZVPVlrPUk6btGl3vERDv9HIZFBdtCs8pLYzDu
	 sD2PX7ktO0jcZI6GbjRf/NZvZAG94Hgtk74r5YXrufw8F907nfOXZpj5BdmVsH8Aui1BV
	 DQVLVizsWt2u+Aoo/ImllDUUAOn+Ti+Uz50NiNEnLYxdi1O32865P0ziwIg377TNLczGH
	 RKR0rNDquyg3LV++Ia5+JLdBvo5jglmto5ayHor5nKocF6ip3BS43Q0GKhf/6RQ8/gpDg
	 oPzBXAbHtCliuvjw7N++wF4b+zUPxm7HGswM/iTbUt61Tk6bxokyE+epOwos42OZ/iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AHssdtrmickVsWHafJ1yB0hzeGv/Jip6l/6UVAb01v4=;
	b=0pVO2cHi270CPBBhU5d6oRl37U11dC4hGvWA3rzXiLWSUxZZ00WTmc45A5FdJrM55PRy
	 UqmisJ2sI6smKQhI8WN8pkglWzlFhZWMHl2ycCMInXWDbUM+JXOH/7stlkd45PgxV0oLg
	 csds8Z6spYKxOdvNMbz0nQwjxXkg5Z7w9ARmJT4XkQP6Yw7LgV+Zg7SyKOvpUwZNtIX5/
	 tFwTBZAK3d65GXJOaM4lzCJ3heo1lzlr4TLCzisrwEJmyRsSNrFWO3rcvaNlZgy9uooC7
	 HUB45PKctMMqdN58/BQpFKgQndqXLdlmaRjIzU56j8opVYAl05DusprBlKpmEReGzFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=V+0WeuXp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F15606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 07:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=V+0WeuXp
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db3a48dc6so3863588d50.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 23:19:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714361; cv=none;
        d=google.com; s=arc-20260327;
        b=GUuZW1DDvAdfBJSnIX3d20t8R291MDH4tJILEV00zBzOd8m5sZoytg6IUGIkgIZypS
         0tR0AC8/YsITwY5EgjIKQiSaR6O3yyz3rgt8DbXVgrvbJcXNEeVMphTqZPS7J/MM6xzK
         ymWbnwWinRNrK8UTKl9XGmbSxGVD1x18k/8da+QSklg2wnmaevGVQFU7JiRYzVQQobci
         gWyQ9W1OVxsnv1G9NMSW99IPYoNe2Rq+EsFsp9nu2QLk50btmHJP2T92XA5VrZnKmJ9K
         oDo37+5v2/QzxxopYEnBSKvwJPcInwPkMrTaKmrXjgQNuNdqJhCfGGRTwwBzeXdQwtBq
         +ZRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AHssdtrmickVsWHafJ1yB0hzeGv/Jip6l/6UVAb01v4=;
        fh=NSK7LZxlDSM+Dr7c6sYx8LMd225kqmCFNtmewprY/gI=;
        b=JCpf6vq8wge13N3Xav5lb6cwcIx4kSeuatrt+89rwCOcHMq02alf7SaAwpQWxC5gZS
         M0ULm2HH0Li7j75CGVbuOVGV1Jp4uO6SQxkjMJhFvyd3LWXbP/HKIBlpr1U/SvULwmsA
         qV7SYd0WYnvmXEuRC7sBb9flPsFnk9v7FqxlQ/nP0HF434UrIAN68W/aZuOt779e7QgZ
         6sQdIZdfckWEF4MK9Wcx7K9x+nrwbNUJ3bxnijkPfVrH/vfom7sWkSxQiIqaLEyMFf8f
         IeQX7q4TBwSPA34eeZRc360kabQ6YFeCzZz+C36i1tnSi9FzJ+YUyuKTg154rBBl/LCU
         jQtQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796714361; x=1797319161; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AHssdtrmickVsWHafJ1yB0hzeGv/Jip6l/6UVAb01v4=;
        b=V+0WeuXpnB31kVjXEq5JwZrEVfmEg5cgIHxMAtRKyr/zKIa0ZojLCT9niHsCy2KHzf
         offNomxB3c+kY6GAGG+9epi/sAFG/XxOkZBBgCm0kNQvLbeXqLAtKdqjIgV4QRrQxRK3
         BLVjIEruFSgrvBj6vQzyFi6vj8ezmQJBXScIw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714361; x=1797319161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHssdtrmickVsWHafJ1yB0hzeGv/Jip6l/6UVAb01v4=;
        b=lfUYUhLSDEKxEUHGjctUHvaYXHyHT2AviwReEk4B8/Kk9x2Y8Pmv8F+QsInrcc8ZtG
         rH/WdElI5m1o8y1baFj7+j06FV1kdJoHM4Z6MgAovkFD94f+TpvhuWhiE0g3imOZSTXK
         iKbwnBPRAneuycIdU7PZtWCfftECus2EAYh7PEjKqgffIf5ozrqPZ67W/XNY2yq9qDL7
         pGCJqyuaQhZTe5vnThLafcsw/dTX6BidfzB+r8vVB5UheSepPcCpDifWPNJ6z/T0H2Qh
         aca6uQH993EcrUt674BUJ7gSlBtP79IToUaKk0OLz/PMv4QzZmeVqDuz47u1+Y3ZYviO
         kGsw==
X-Forwarded-Encrypted: i=1; AL+hErGUEv7xjtUfZzPu1+jjg9Uu1ops/5Wkxrxjk4K8aht7SQMYu+6xaDhPztF2FvT9cyovePjYxBXkuVYdVbS8XkA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGmFRAm8PfOs1osJEcI4AKrrVLXelS8at4ego9cgfjaxrJRNoqw
	o1xvixNM+ScGdA82zmg01y2DsN2jbtzY5h2cjOx9Zi9j+1ebqo9Cc9BqNCYlTTGTPPzARfAbW83
	lRxWwM0Rjv5UmM/tX4eHOOh1wDtybaQDawTYsRY9+
X-Gm-Gg: AZFdTZdZ/H7lrDmfCCLsFdwgwu3EQ0oCp3LaTBeCY4wfKd6U2f0zgjbZ6JOrjEvIkX1
	pxQp96maK223oIQ1snHjIY3p08XMXK2572Bj+qNk8P1FA/fM9B3t6b025hvJzjXvqW8bD5RXg5l
	dEQ6uX3l4fkA6Jp8pH9zeWvGg7G2k0UMMlXxZx7GCWXmqdgdvZ14UGEY9Aiq+tpstDUD11IupWp
	VD5YmzKEQRUdXTcbSY7x7zA5UBxQLveYAb/LdsoR2rPGk/x/LmutWpjJKdkGiD1PvSxneNJjw7i
	aKt1xusjwxGx/JEyLXMCfGDYtHW8O/cjH8GjPU39oX7AtsrI3PKbcnPSdpScJxbmWB6b+VYJRR8
	FzXTM81QtGGL0f/t7+QtVa7CUf+BkpwuXfK5Hptc=
X-Received: by 2002:a05:690e:1447:b0:680:a3:31c1 with SMTP id
 956f58d0204a3-68000a333f5mr2810563d50.85.1796714360712; Mon, 07 Dec 2026
 23:19:20 -0800 (PST)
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
 <CAGXv+5FfoYUn2VgTTT-YK0hxMXdLwxGv1gvPLPQk+tCYuM_gOw@mail.gmail.com>
 <69b6fc54-e5c2-43e4-a8d3-13d4862cf563@rock-chips.com> <CAGXv+5EkgKrm405e=h7h3MM50B4LY3KYLM_t0W2awBfikM4cPQ@mail.gmail.com>
 <403385d4-317e-45ac-b785-9799845b4ba4@rock-chips.com>
In-Reply-To: <403385d4-317e-45ac-b785-9799845b4ba4@rock-chips.com>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 16:19:09 +0900
X-Gm-Features: Aa3M54raJgg-dyK1DEKesq8kPXsV1naYTFnZdege9QFMSSp_FVQi43nCvyzzP1s
Message-ID: <CAGXv+5FnL8HXNSmUSws6Lzzy0nMV8kj2Vs3yZ3EAh=ScmizCuQ@mail.gmail.com>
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

Hi,

On Tue, Dec 8, 2026 at 3:54=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chips.=
com> wrote:
>
> Hi Chen-Yu,
>
> On 12/8/2026 2:41 PM, Chen-Yu Tsai wrote:
> > On Tue, Dec 8, 2026 at 3:18=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-ch=
ips.com> wrote:
> >>
> >> Hi,
> >>
> >> On 12/8/2026 11:25 AM, Chen-Yu Tsai wrote:
> >>> On Tue, Dec 8, 2026 at 7:12=E2=80=AFAM <sashiko-bot@kernel.org> wrote=
:
> >>>>
> >>>> Thank you for your contribution! Sashiko AI review found 2 potential
> >>>> issues to consider:
> >>>> - [High] drm/rockchip: vop2: AXI reset still races with PRIME IOMMU =
TLB
> >>>>   zaps
> >>>> - [Medium] drm/rockchip: vop2_disable() detaches IOMMU before resett=
ing
> >>>>   AXI master
> >>>> --
> >>>>
> >>>> commit ebceebaf30f19a8c68728d80ba6f88bbd8afe86d
> >>>> Author: Tim Surber <me@timsurber.de>
> >>>>
> >>>> drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU
> >>>>
> >>>> This commit reorders vop2_disable() so that rockchip_drm_dma_detach_=
device()
> >>>> runs before vop2_reset_assert_deassert() on vop2->axi_rst.
> >>>>
> >>>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers=
/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> index 76d151b8bc52b..539181570127f 100644
> >>>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> @@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
> >>>>>
> >>>>>  static void vop2_disable(struct vop2 *vop2)
> >>>>>  {
> >>>>> -     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> >>>>> -
> >>>>>       rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
> >>>>>
> >>>>> +     /* Resetting with the IOMMU still attached can hang the SoC *=
/
> >>>>> +     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> >>>>
> >>>> [Severity: High]
> >>>> Does detaching from private->domain still leave the IOMMU active dur=
ing the
> >>>> AXI reset for PRIME buffers?
> >>>
> >>> So I think the bigger questions are:
> >>>
> >>> - Does the AXI reset also reset the IOMMU?
> >>
> >> Yes, it will.
> >
> > Bummer.
> >
> >>>
> >>> - Do we need to keep the dynamic IOMMU attach/detach for vop2?
> >>>
> >>> AFAIK the dynamic attach and detach was added at the time for vop bec=
ause
> >>> the IOMMUs lacked control of the shared clocks (and power domains). T=
hat
> >>> is not true for vop2, so perhaps we could just drop the code around i=
t?
> >>>
> >>
> >> Could you please provide more background information?
> >
> > My understanding is that when VOP MMU was added initially on RK3288 in
> > v3.19, it lacked associated clocks. The clocks were later added in v4.1=
8.
> > Meanwhile, the VOP driver was added in v3.19 and DT enabled in v4.0.
> >
> > For the IOMMU to work correctly its clocks need to be enabled for any
> > IOMMU maintenance operations. There is also a large comment above
> > rockchip_drm_dma_attach_device() in vop_enable():
> >
> > /*
> >  * Slave iommu shares power, irq and clock with vop.  It was associated
> >  * automatically with this master device via common driver code.
> >  * Now that we have enabled the clock we attach it to the shared drm
> >  * mapping.
> >  */
> >
> > OOTH, when vop2 was added, all the IOMMUs had clocks described. Only
> > catch was RK356x on which the IOMMU initially was missing its power
> > domain, but that caused a hang and was fixed, and the fix was backporte=
d.
> > So I think vop2 doesn't really need dynamic attach/detach. But the AXI
> > reset complicates things.
> >
> >>> And all the IOMMU clocks for vop platforms missing were added in v4.1=
8 in
> >>> 2018. Maybe we could revisit the mechanism? It makes adopting GEM DMA
> >>> helpers in the Rockchip DRM driver very complicated if not impractica=
l.
> >>>
> >>
> >> Could you be more specific? Does this imply that the private domain
> >> should be removed?
> >
> > The recent rework of 32-bit ARM DMA API [1] should allow the driver to
> > just attach all vops to the same domain (probably the one on the first
> > vop), instead of using a private domain. Then the standard dma alloc
> > API could be used, instead of the custom allocator and iova mapping it
> > currently has. In short, the driver could switch to GEM DMA helpers
> > and drop a lot of custom code. (It's probably doable now, following
> > the pattern of the exynos driver, but the API rework makes it simpler.)
> >
> > But if the driver needs to manage the clocks around IOMMU operations,
> > it just gets messy. I haven't really mapped out what a workaround would
> > look like yet.
> >
> >
> > ChenYu
> >
> > [1] https://lore.kernel.org/all/20261118-b4-arm32-iommu-dma-cookie-v4-0=
-0c5561288e22@nvidia.com/
> >
>
> Thank you very much for sharing this information. We've actually been
> running into some issues with the private domain recently as well[2].
> Once we're able to migrate to the default domain, I think the problem
> will be resolved. :)

The following is from my coding agent, which I had already asked it to
dig into refactoring the rockchip drm driver. I believe what it drafted
makes sense, but I have not verified all the code paths.


Right =E2=80=94 with a default domain, once rockchip-iommu implements
.get_resv_regions, the IOMMU core handles reserved-memory / direct
regions automatically without the DRM driver having to duplicate any
of that logic.

Note though that moving to the default domain won't by itself solve the
RK3588 axi_rst issue in this thread. Since SRST_A_VOP resets vop_mmu as
well, pulsing axi_rst while vop_mmu is still runtime-active can still
race with concurrent DMA unmaps / rk_iommu_zap_iova() on the default
domain (just like the PRIME race Sashiko pointed out), and on a quick
disable->enable modeset where vop_mmu's async runtime suspend hasn't
completed yet, vop_mmu could also be left unprogrammed after the reset.

> Btw can we also make multiple devices get the same default domain on arm6=
4
> or other platforms?

Yes, (assuming you mean across multiple devices on different IOMMUs,)
there are two ways to do this:

1. In the DRM driver (like drivers/gpu/drm/exynos/exynos_drm_dma.c does):
   keep the core-owned default domain on the first IOMMU-backed VOP via
   iommu_get_domain_for_dev(dev0), set drm_dev_set_dma_dev(drm, dev0)
   for allocations, and attach any remaining VOPs to that same domain
   with iommu_attach_device(domain, devN) (detaching on unbind).

   (me) This part I have verified as I am working on the exynos driver
        on and off to convert it to GEM DMA helpers.)

   This already works on arm64 (CONFIG_IOMMU_DMA) today without touching
   rockchip-iommu, and will work the same way on arm32 once Mikko's
   series [1] lands. The one caveat for [2] on dual-VOP SoCs (RK3288,
   PX30, RK3399) is that iommu_attach_device() won't automatically merge
   devN's reserved regions into dev0's default domain. (Single-VOP /
   VOP2 SoCs only have one vop_mmu, so they don't hit this.)

   (me) In the exynos driver it currently has a separate code path for
        detaching the 32-bit ARM IOMMU domain, but after it is detached
        it works the same. You can check drm_iommu_attach_device() in
        drivers/gpu/drm/exynos/exynos_drm_dma.c

2. In the IOMMU driver (like mtk_iommu or tegra-smmu):
   have .device_group return the same iommu_group for the VOPs that
   should share an address space. Then the IOMMU core gives them one
   shared default domain automatically and merges reserved regions from
   all devices in the group.

   On Rockchip that's a bit more involved because vopb_mmu and vopl_mmu
   are separate rk_iommu platform devices rather than one shared IOMMU
   instance, and on arm32 multi-device IOMMU groups also depend on [1]
   before they work with CONFIG_ARM_DMA_USE_IOMMU.

   (me) I think for older chips with one IOMMU per VOP, this would be
        a bit more ugly, since you would need to track multiple IOMMU
        instances in the IOMMU driver to be able to put them in the
        same group.

(One small behavioral difference to keep in mind either way: with
default domains, booting with iommu.passthrough=3D1 puts the VOP on the
identity domain and falls back to contiguous DMA allocations, whereas a
private paging domain keeps translating.)


(me)
If you meant multiple devices on the same IOMMU, I believe using
generic_single_device_group(), which rockchip-iommu already does, gives you
that.

Hope this helps.


ChenYu


> [2]: https://lore.kernel.org/all/20261204102757.47697-4-pavone.lawyer@gma=
il.com/
>
> >>>
> >>> Thanks
> >>> ChenYu
> >>>
> >>>> On ARM64 with CONFIG_IOMMU_DMA, iommu_detach_device() re-attaches vo=
p2->dev
> >>>> to group->default_domain via __iommu_group_set_core_domain().  Becau=
se
> >>>> pm_runtime_put_sync() has not run yet, rk_iommu_attach_device() adds
> >>>> vop_mmu to group->default_domain and calls rk_iommu_enable().
> >>>>
> >>>> Meanwhile, rockchip_drm_dma_init_device() sets drm_dev->dma_dev to v=
op2->dev,
> >>>> so PRIME dma-buf import and teardown map and unmap on group->default=
_domain
> >>>> without holding vop2->vop2_lock:
> >>>>
> >>>> CPU0                             CPU1
> >>>> vop2_disable()
> >>>>   rockchip_drm_dma_detach_device()
> >>>>     iommu_detach_device()
> >>>>       rk_iommu_attach_device()
> >>>>         rk_iommu_enable()
> >>>>   vop2_reset_assert_deassert()
> >>>>     reset_control_assert()
> >>>>                                  rockchip_gem_free_object()
> >>>>                                    drm_prime_gem_destroy()
> >>>>                                      dma_unmap_sgtable()
> >>>>                                        rk_iommu_zap_iova()  <-- SoC =
hang
> >>>>     reset_control_deassert()
> >>>>
> >>>> When a compositor frees PRIME-imported buffers while the display is
> >>>> disabled, rk_iommu_zap_iova() can still write RK_MMU_ZAP_ONE_LINE to
> >>>> vop_mmu while axi_rst is asserted, causing the same RK3588 hard hang=
.
> >>>> The new comment saying the IOMMU is detached is also inaccurate on A=
RM64.
> >>>>
> >>>> [Severity: Medium]
> >>>> Can detaching the IOMMU before asserting axi_rst expose untranslated=
 DMA
> >>>> reads if standby times out?
> >>>>
> >>>> If wait_for_completion_timeout() on vp->dsp_hold_completion times ou=
t in
> >>>> vop2_crtc_atomic_disable() (such as after an IOMMU page fault, which=
 commit
> >>>> 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve rob=
ustness")
> >>>> used axi_rst to recover from), vop2_disable() still runs with aclk e=
nabled.
> >>>>
> >>>> rockchip_drm_dma_detach_device() runs rk_iommu_disable(), which igno=
res
> >>>> stall timeouts, disables paging, clears RK_MMU_DTE_ADDR, and release=
s stall
> >>>> before axi_rst runs.  Any wedged AXI read using an IOVA can then hit
> >>>> untranslated addresses or fail rk_iommu_enable() with a WARN_ON().
> >>>>
> >>>> --
> >>>> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/202612072138=
28.842285-1-me@timsurber.de?part=3D1
> >>>
> >>
> >> --
> >> Best,
> >> Chaoyi
> >
>
> --
> Best,
> Chaoyi
