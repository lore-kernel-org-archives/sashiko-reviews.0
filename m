Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796700339;
	b=oL7h1MAorpz9J0kwPXh2vXlYnZN+FNhmjLwUvLvGPWtzIkkPD2FjamEJ56Od5Qb2D7c8
	 h1mROpKw5JIYHinqcfmxa67fzpbed8PKMFHIGyEy5QVMSv22Nwjy5SwfZ/sJR8dVEjQeE
	 3A4s0LkbnB8nzmwjFVO8PLfXCfmT5iFDbJKp1Nd6BSXTBMcrqtmBiZTxads51QpEt+RIY
	 pvl0/7G1QbRMpUrmeaos9pm6BLQxdi0rYAo1+xyF5eYzIkJcfhylz6TKj60QUxcmM+xSH
	 NDiIMHoTjZZurjJQU9JKBU4DflIxzUZP+37LPvdIDZPG8vTlZUTVymJdQbaLY++N5wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9O1urhbxNfpJ+ivfkkZeI9Lwmpj3oc/jlbCp9/60qT4=;
	b=bImKEeOBK/Q9Be5xEnC5DrnkKs3vZOnUcAaSJloeDJejpQ5+dtkYWZ8VfyaoU0Co3DOe
	 u6CRYnpa8wkrAPfaFepd6IpUem2R8Vr0WKN6VWRr8fdMkE75C+gJJPPVyTrt9W6H3z00o
	 QqYxst7Uy6a/zczS8mxJJBkRoU9j+g7ZdM+7dNiLtpz1Owm0BGJYntHBlZCsUqfOv0LHQ
	 WjRcUk3OcVA4m3cD9LJPGbx2coGD6UMAd4/lCRigSLUGm/pUDI1nyzL9eU293UQh8QBS8
	 SO1UijEiJqN+izWk0RvZ2tp0EEp0Bn1NBjcDK7zVV5xDU+BxcUVouQc9dCiDXLkBtIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CfsdCmbQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE21606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 03:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CfsdCmbQ
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db6d4054eso3698600d50.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 19:25:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796700337; cv=none;
        d=google.com; s=arc-20260327;
        b=q2xXsJcc0ypBJ6vAT0RqMvycl9E8E9Nm1EW04HgVcyuFOvMwTeH0/3tyn37vFilCP5
         StqU+dxPiVAaj6PM7Vpuc5jDcqSFnesiVYiO6GNy0JUa6zu/VeHXQrm7wailaholMwKS
         BuuH1C9ivYnF6o6aSFVjGhzPTkhcqAia+4puica+zyx+tH4tJ+/WCW509HHI4PuJaaA7
         a0d5wh0Kd0mKbenecNikAbu8jgimYsDyVqtsG8FYqbmOF2gAK2/I8RZbXjGn5OWajgKl
         GrRVxKM/H/MXkCLVioPRMSkLsYbFsMXVJEG0ieZC1Dbi8q/0JgTJK/yCRfFoXRtb5D9a
         /WOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9O1urhbxNfpJ+ivfkkZeI9Lwmpj3oc/jlbCp9/60qT4=;
        fh=IbawaD5SVRxb6uIJImvVIlS2ydWBgWkx3DxEy4ksODI=;
        b=PCEBv0Kpcg/dkAo0lEHYEfsCns8aIw6wa2A1+LXA8oyjXhFqXQ5nuWrFvpup5WcIge
         LKxVnQfW3om7IOnMzV3Kpbu/u2CLpmmLc5/WGzg0YaVUoUIXsNwlu7eiqR4XI71tAtJb
         BXzworsxOtsbdw1WjJ8TtkVJujGGcYsFh/xj7X5pmOCNIa5KndEavrmu/LfFK584//2g
         E9tvICHCcJzuWgHMoKjY6RVaEIyth+2j2jLyVKos4KBanYohr2CP9XMHxUZvjCVguQ4F
         3Q0Ohc2Vpk+GSZnzPRmtUG+le6tCYoL1+/RUk5l/El4KKv5iSQD9AFkhivxR/HgwDCXp
         YywQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796700337; x=1797305137; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9O1urhbxNfpJ+ivfkkZeI9Lwmpj3oc/jlbCp9/60qT4=;
        b=CfsdCmbQwWEqR8grcmVGwcW/cYusifN1Bvihp5k8mDVXAtG6WslLYybn3ia3qwsHVq
         YnzNIp4z6Fuf6UypqSACEva635l9ZteINTa3XtA+q1qUy4uBmGk2nOhk3qiAB6YYqr5E
         itxfe804Me0wdtOfOor6pJcTfQ6GqLDVoQlos=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700337; x=1797305137;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9O1urhbxNfpJ+ivfkkZeI9Lwmpj3oc/jlbCp9/60qT4=;
        b=rn3qww32q67tDnKSuMgzeduwiPYCu/1M4LrVRrsKdzwVuAra6hg5gqMkTmcwdbCQU3
         wgevnxlSP8TvX006D6te2dInBExzjVZc+U8IBlgKQvISuk0eBQY+0FJ0n1DewqERVmL7
         ibHaonmq5T4hBqBZNeRsGLvpFz6SWag3PV3C/qWOfssT8D8xradCN3LNRYAbLmrZQEtd
         R/oxY1bsfMeIH5EVLWvgDrVOtcfUgjdto3fVyqpiCJ7i4IQEi+ZKlYigMmFEOhTKNqfu
         GZrsLSBjvzrAf+i6uLEy8W/dXivEJP8Y+/84E/S1F+tCPkA3uLzAts8EPBxHFU3d0Kxj
         Mieg==
X-Forwarded-Encrypted: i=1; AL+hErHnVHg6OVWw/GRvCZKEU0upb0bMM/VzOyYxX4/1cdaNFveEYyv957p0rPRGk0r+jHzw6O0Z4Z+hbjF9ypFa6mE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEP7WblI+RHgcXSjStCjZ9PUeYE9oRfhfzP88ZDPiruUBOK71Am
	MKOdJxRjn5hjHXBe/6H4mrrYt3DdtSs4cx7+hErufcFkuckkCXOWl84xAPs4LbVhyOq5sFz0INP
	2Oxrp8IV7TZ4WUpTsvqE6ahbfZxt81uRAIBQY8LlE
X-Gm-Gg: AZFdTZfwv3P3hm8ApSR0r3fUWcZ1IV9lSE7eahL8SdMOX1gJ7/UJQySfiFw6DZTIPMp
	ziadkmsicc06xNHt2yO5v5leJRTT4o38xwLP0tdfTAzcu0WtRxBAhVP0KaGMA/U2FgZkR2d42ma
	KeiIbKsHebesgWiygx3w5gqjhpIN2407012NYEykis1b0ajN1HNMApJfNtnrVqhl7S9XkXYfuCg
	zN3Doo5VqNAB6iuenw+JlZmfZNDj1ubq23RKIu3gBDuSKLIwwVcI/pksHsola5qfTKpQ3tTLSVT
	hmoSwu7zX/QC5drXo/2IInj4mO8Nj5fFeNCavW+LtMA8AAx/Y0ZNVURPP/AjFZULV0Jy//BOyE2
	Kn8JUFi86ve/PFxC4ppTMZOB5XT5pIXZ9JNizvc0rlNNaxfFRufeVRuvnVXM6
X-Received: by 2002:a05:690e:4792:20b0:67e:a0c1:4aea with SMTP id
 956f58d0204a3-67f724261a3mr3950996d50.78.1796700337595; Mon, 07 Dec 2026
 19:25:37 -0800 (PST)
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
In-Reply-To: <sashiko-outbox-255253@kernel.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 12:25:26 +0900
X-Gm-Features: Aa3M54plfvfUeaYmxOveYuDbxbVOE0GMLyTsmgkuxRR_0d_8PrOjdRYKu0m4XOg
Message-ID: <CAGXv+5FfoYUn2VgTTT-YK0hxMXdLwxGv1gvPLPQk+tCYuM_gOw@mail.gmail.com>
Subject: Re: [PATCH v3] drm/rockchip: vop2: Reset the AXI master after
 detaching the IOMMU
To: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Damon Ding <damon.ding@rock-chips.com>
Cc: Tim Surber <me@timsurber.de>, dri-devel@lists.freedesktop.org, 
	sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:12=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/rockchip: vop2: AXI reset still races with PRIME IOMMU TLB
>   zaps
> - [Medium] drm/rockchip: vop2_disable() detaches IOMMU before resetting
>   AXI master
> --
>
> commit ebceebaf30f19a8c68728d80ba6f88bbd8afe86d
> Author: Tim Surber <me@timsurber.de>
>
> drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU
>
> This commit reorders vop2_disable() so that rockchip_drm_dma_detach_devic=
e()
> runs before vop2_reset_assert_deassert() on vop2->axi_rst.
>
> > diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu=
/drm/rockchip/rockchip_drm_vop2.c
> > index 76d151b8bc52b..539181570127f 100644
> > --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> > +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> > @@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
> >
> >  static void vop2_disable(struct vop2 *vop2)
> >  {
> > -     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> > -
> >       rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
> >
> > +     /* Resetting with the IOMMU still attached can hang the SoC */
> > +     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>
> [Severity: High]
> Does detaching from private->domain still leave the IOMMU active during t=
he
> AXI reset for PRIME buffers?

So I think the bigger questions are:

- Does the AXI reset also reset the IOMMU?

- Do we need to keep the dynamic IOMMU attach/detach for vop2?

AFAIK the dynamic attach and detach was added at the time for vop because
the IOMMUs lacked control of the shared clocks (and power domains). That
is not true for vop2, so perhaps we could just drop the code around it?

And all the IOMMU clocks for vop platforms missing were added in v4.18 in
2018. Maybe we could revisit the mechanism? It makes adopting GEM DMA
helpers in the Rockchip DRM driver very complicated if not impractical.


Thanks
ChenYu

> On ARM64 with CONFIG_IOMMU_DMA, iommu_detach_device() re-attaches vop2->d=
ev
> to group->default_domain via __iommu_group_set_core_domain().  Because
> pm_runtime_put_sync() has not run yet, rk_iommu_attach_device() adds
> vop_mmu to group->default_domain and calls rk_iommu_enable().
>
> Meanwhile, rockchip_drm_dma_init_device() sets drm_dev->dma_dev to vop2->=
dev,
> so PRIME dma-buf import and teardown map and unmap on group->default_doma=
in
> without holding vop2->vop2_lock:
>
> CPU0                             CPU1
> vop2_disable()
>   rockchip_drm_dma_detach_device()
>     iommu_detach_device()
>       rk_iommu_attach_device()
>         rk_iommu_enable()
>   vop2_reset_assert_deassert()
>     reset_control_assert()
>                                  rockchip_gem_free_object()
>                                    drm_prime_gem_destroy()
>                                      dma_unmap_sgtable()
>                                        rk_iommu_zap_iova()  <-- SoC hang
>     reset_control_deassert()
>
> When a compositor frees PRIME-imported buffers while the display is
> disabled, rk_iommu_zap_iova() can still write RK_MMU_ZAP_ONE_LINE to
> vop_mmu while axi_rst is asserted, causing the same RK3588 hard hang.
> The new comment saying the IOMMU is detached is also inaccurate on ARM64.
>
> [Severity: Medium]
> Can detaching the IOMMU before asserting axi_rst expose untranslated DMA
> reads if standby times out?
>
> If wait_for_completion_timeout() on vp->dsp_hold_completion times out in
> vop2_crtc_atomic_disable() (such as after an IOMMU page fault, which comm=
it
> 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robustne=
ss")
> used axi_rst to recover from), vop2_disable() still runs with aclk enable=
d.
>
> rockchip_drm_dma_detach_device() runs rk_iommu_disable(), which ignores
> stall timeouts, disables paging, clears RK_MMU_DTE_ADDR, and releases sta=
ll
> before axi_rst runs.  Any wedged AXI read using an IOVA can then hit
> untranslated addresses or fail rk_iommu_enable() with a WARN_ON().
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207213828.84=
2285-1-me@timsurber.de?part=3D1
