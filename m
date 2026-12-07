Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796683483;
	b=M3ln1DJz6gU6ejd5mCBwNN8qyiZyAUf03DOG/7kmrvCS2899nOtTMKUQh9LGHDEEvlpt
	 +THWu301tBQv+vUeQndDOp7jVO7rQ6/xHDKVGrR4jLs9ajxTH+X4rsGBr8XmLb0Wlpa8B
	 N3j8R/Cpps4qd6FtH3Br05zrpR0lqlVkJm7K9bNvq/0jlj0RgSTauF4UHDNXsR310S0kK
	 Rby3oYwgn9+9OGUn6O4x1D7wU/Nt0D11+WCuZhhxMTTnIE8KPiy0wPh1Ck8ro3jI+QO3X
	 dXS/2Ete5kp7BrAn8LYkVu9TukREZ858ziQlmW6Bpn5kahcK+6s6vLkcogrrvzQjqMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=uOqvWgOm7utDsTf20xAKJjecpjIbuBWeyMveIykArC4=;
	b=UXzWVepHF1rl6UNlJfZl3fsFlyI0uIh+468OJBk53ROiaaon+X2H50TJJGZXL2uK62Hg
	 ANp5cPdprHeOlLyvHw1CBobYXdr9L38nz/joWYbchk99OmOi5km7UHhdnzf9FdelP+Ai+
	 h8jnd3mQPZPospTzA5PGT2U3bpbMEsGxzFHIV/wLyAClFMe2ljoeo/myAheq4XJYCLA5Y
	 EyNaPw0AAzAbw51rcVKBgjHraiHEiNuEBGLwcKhK4BSvh5xHD0Te6FpUl20RKlIH+2b7R
	 T/vMrdc10r2YRILHiKMGkP7vKLJWFSRNRCB0uP+jxqRoS1jECdMYMrgn8mZCDU20IoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxX8SMr5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04F4606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 22:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxX8SMr5
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ba0a93dc4so91049eaf.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 14:44:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796683481; cv=none;
        d=google.com; s=arc-20260327;
        b=dQSD7iGPCoPhZxXGM2xsfwenY0PQ9CyFYvh9/FTKnG/dLFST1CZp8gQKr3pOk6MRX5
         8eFckXUp8yOTMj03ckPxv2eB4Lq9Ke/NXxwLRWgPr0dQJJjruy7qy5K+kfkc5tyFjXNK
         MdTNxeJ8iv+vUpuRU3tJaOX8iqK08OEjhaNOKoUEYqRQbqYBr2/I1Nvft60rSS1TSdDG
         kD836NQ4DLvTQ459GJGNwxdF9TCQ3nnUJhfyanikI2VmFk9fMqRUelyk4FUXnwr+1SwZ
         +4PnPPUnhbHCrg+GnpusgEy7M8Qaw3QvhoK1CG115k6vPnrXr7G07UZx1g5pbx5GsmRY
         Brcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uOqvWgOm7utDsTf20xAKJjecpjIbuBWeyMveIykArC4=;
        fh=z3D2VMVgZRtFLlOVF/65rH5GupzLp302v5VaxWjMctY=;
        b=cbg2dHT1O82+oYlWf6ovfmZje2nqkAXKaFaEYZazy2Ra9iCsTQYTqWQ8NhClXeEB9m
         l+YMh+73xYTY+0/ivc1HfKQdRJNzf9is57RYEDGl9gaEzZ9udZdhcKHZMHn2dJTF1ySi
         mgdHcxYUuDUuG5XGbRXwrjzE40duEDF6po0ROXp5+9ELdQtd2Ps1oiVUBc2A/E8UaqxZ
         PcFjaP5fAbdLQkvwOcEp3x9cIWBlsNygaNiNtrhpefM4D8y2/tcOZjcdlgQnyf6+HK4/
         UA1U2KjyqBP4G0XfWpZtP/3pLXSN7V9XGdAI/5zeSQuQ8HlKnp8pHBuHcyiPoPGzC1xX
         ebzg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683481; x=1797288281; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uOqvWgOm7utDsTf20xAKJjecpjIbuBWeyMveIykArC4=;
        b=uxX8SMr5BU/Udp0Jnbu4uiuD4uLhTr7Ab0Hm6bE6toCUfGDV5/PL5F8o+QTA7rNMIj
         L/2pszvAutLwXOy+fd+8AF6FPaoLJ4vJLtJWcXqOHX0VBJ0lQMCgkkUk4kBObeEo2cxw
         tlbwjTnUH531Yd1a4WUOPee9HnCj7EGafy8fRKaQ5PaLAT+IKNLhhs/6L0O5M2/taosH
         8XNR0uvYj6t3+GiF/hF1/eFIb8Xdrgbax/NpJ2J+2vIUcaMDYz7dlTcg2amF796EhQ8J
         b8WLc9PTwa4+/AgViKyGj/bkR6zc6Remcqap6IH6ONyWB7YhQPTgVseXo4/Z82p59LrC
         kjZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683481; x=1797288281;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uOqvWgOm7utDsTf20xAKJjecpjIbuBWeyMveIykArC4=;
        b=CGlmYQLL2SQreCxuikhjA8UTmaVGmTBODm+jAZSMjfu3xcB64LO+TMc06tOT+lQF67
         Y3RMNHEZ5QiDM7/chUnmlcnKx4Nw3NhFWhaT7NQdsy9cdgxsUYuZNy1f4gSgLBtzoJs6
         Pu4v6x4Cw8Ht7zTIZx9vMzlVeXp5MldJYN9aYniLzldV9iYfV2tJJvOPzv2XxsybI2JT
         UjrwL+1RyGv/T6H94mSDWDlMxb3wE8rxhCeoO+WGnITylpjOl5KN5RI8KmoYYauDawfT
         iOLMjU522Av8yLo0Yx8pbLhzFyf3P1PCZPKYrBKqk2ZeWhNqBdZ8PXS9CpOqgNGAHR2O
         2+eA==
X-Gm-Message-State: APuU4Z93PtDxm2BzzzvC26TWCuIhzpj+Lapa+ySqGUy5LtbbfyrMiX9o
	FIwSon0SaePaj1f0wdZhETkXgwBV/P8j2ftZEZSZRH2aUpnSRzgsn/kk4Bg6FTCu2hhRLAQWC2Q
	Nnxond/5S21brPCuWEiTxUl0KcxUACmGYZHm1
X-Gm-Gg: AZFdTZdjmRYC9Silk+4f4Oj870/+CLZOJbzk0GoUtPbOrnaksziCp+xa+FQZM++ATzJ
	v2E9dH6XL59DSGjZb0jAMIBNHI5K2p0Zs4si7aav7MZqJ5c3/4AGVFffESoREFZeT8I1EKFHPKT
	OAHEJz7k8QYBgb2i83frYeTg+yL0jFCnVXrq88TCGB+L0cyAjslUzq/4DWUFmf03f1Nvrzy5H69
	XSR0L5j9QL9WolqQD50FxDsomgoAV4NJj5p7GeKfGhJukAw+y955+vKx+vJz8pfAGyWXS+AADKJ
	OYtMowMK6SBBWZZyQMiKNW7qfCwGTCNP1a4N/YRdfrUqjSkgRTWqkvlaOCwmvLfqKNVG+I+xNBT
	d1o50azs8hirBfLHq7eE+/omHmvJ47ls6zm1qcqzRo/kxUMgej4vMCK3AmeyOiATLIU5sVnTGbR
	FyNOaES2X+wJB9itBVMxjxE05deZ05QeAfMNHNPvS01SXTRIxTFuJwa7CKOc09zJdHYZ6PxpPo4
	9w/bFQW
X-Received: by 2002:a4a:d802:0:b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71bfac6859emr8359110eaf.0.1796683481413; Mon, 07 Dec 2026
 14:44:41 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207164616.342131-1-siwei.he@amd.com> <sashiko-outbox-254671@kernel.org>
In-Reply-To: <sashiko-outbox-254671@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 7 Dec 2026 17:44:30 -0500
X-Gm-Features: Aa3M54p8mAqQ9IDhTP00gLVgZT9HjGaTiZbVkVLMjQkex_bw-WNHLMS3nO6Qx9k
Message-ID: <CADnq5_Pr-mDjW27K1mfgT2YzfQq_Pd_E=Sa0R1K=+ZVC5_0t1w@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC
 CU masks
To: sashiko-reviews@lists.linux.dev
Cc: Siwei He <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:51=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/amdgpu: unlocked xcp_mgr and fpriv->xcp_id read in
>   AMDGPU_INFO_CU_BITMAP
> - [Medium] drm/amdgpu: unsynchronized cu_info.bitmap read in
>   AMDGPU_INFO_CU_BITMAP
> --
>
> commit 9136819ee01b46141572e7646bc11c38e4e16309
> Author: Siwei He <siwei.he@amd.com>
>
> drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC CU masks
>
> This commit adds the AMDGPU_INFO_CU_BITMAP query to amdgpu_info_ioctl()
> along with amdgpu_gfx_get_cu_bitmap() to return un-folded per-XCC active =
CU
> masks scoped to the file descriptor's partition.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_kms.c
> > index d442a2d963945..b00b25abb74b8 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> > @@ -1452,6 +1452,70 @@ int amdgpu_info_ioctl(struct drm_device *dev, vo=
id *data, struct drm_file *filp)
> >                       return -EINVAL;
> >               }
> >       }
> > +     case AMDGPU_INFO_CU_BITMAP: {
> > +             struct drm_amdgpu_info_cu_bitmap *cu_bitmap;
> > +             u32 num_xcc, num_se, num_sa, nent;
> > +             size_t sz;
> > +
> > +             fpriv =3D (struct amdgpu_fpriv *)filp->driver_priv;
> > +
> > +             /* scope the reply to the partition this fd was opened ag=
ainst */
> > +             if (adev->xcp_mgr && adev->xcp_mgr->num_xcps > 0 &&
> > +                 fpriv->xcp_id !=3D AMDGPU_XCP_NO_PARTITION) {
> > +                     /*
> > +                      * A mode switch is not blocked on open file
> > +                      * descriptors, so an fd outlives the partition i=
t was
> > +                      * opened against. Widening the reply to the whol=
e
> > +                      * device would break the scoping this query prom=
ises,
> > +                      * so report the partition as gone instead.
> > +                      */
> > +                     if (fpriv->xcp_id >=3D adev->xcp_mgr->num_xcps)
> > +                             return -ENODEV;
> > +
> > +                     xcp =3D &adev->xcp_mgr->xcp[fpriv->xcp_id];
> > +                     ret =3D amdgpu_xcp_get_inst_details(xcp, AMDGPU_X=
CP_GFX,
> > +                                                       &inst_mask);
> > +                     if (ret)
> > +                             return ret;
> > +             } else {
>
> [Severity: Medium]
> Can this lookup race with partition switches or lazy partition assignment
> because adev->xcp_mgr->xcp_lock is not held?
>
> During a compute partition switch, __amdgpu_xcp_switch_partition_mode()
> holds xcp_lock and calls amdgpu_xcp_init(), which clears xcp[].valid and
> rebuilds xcp[].ip[] before updating num_xcps:
>
> CPU0                                 CPU1
> __amdgpu_xcp_switch_partition_mode()
>   mutex_lock(&xcp_mgr->xcp_lock)
>   amdgpu_xcp_init()
>     xcp[i].valid =3D false
>                                      amdgpu_info_ioctl()
>                                        if (fpriv->xcp_id >=3D num_xcps)
>                                        amdgpu_xcp_get_inst_details()
>                                          !xcp->valid  <-- spurious -EINVA=
L
>     __amdgpu_xcp_add_block(...)
>       xcp->valid =3D true
>     xcp_mgr->num_xcps =3D num_xcps
>
> Running between the AMDGPU_XCP_GFXHUB and AMDGPU_XCP_GFX block updates ca=
n
> also read a stale or torn inst_mask, and on a primary-node fd
> amdgpu_xcp_select_scheds() mutates fpriv->xcp_id in place across loop
> iterations under xcp_lock.
>
> Holding adev->xcp_mgr->xcp_lock around reading fpriv->xcp_id, checking
> num_xcps, and calling amdgpu_xcp_get_inst_details() would serialize this
> with both paths.

This should probably be fixed and I think we should fix the
AMDGPU_INFO_HW_IP_COUNT case as well in a separate patch.

>
> [ ... ]
>
> > +             ret =3D amdgpu_gfx_get_cu_bitmap(adev, inst_mask,
> > +                                            cu_bitmap->bitmap, nent);
>
> [Severity: Medium]
> Should this acquire runtime PM or adev->reset_domain->sem before reading
> adev->gfx.cu_info.bitmap?

This should probably be fixed as well. The AMDGPU_INFO_DEV_INFO cause
already calls PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(dev->dev, pm);
to make sure the GPU is powered up.  Alternatively, we could drop the
cu bitmap cache update on resume for the affected chips.  The cu
bitmap should not change at runtime.  The values from init time should
not need to be updated again.

Alex

>
> amdgpu_driver_open_kms() drops its runtime PM reference via
> pm_runtime_put_autosuspend(), so runtime resume can run concurrently with
> AMDGPU_INFO_CU_BITMAP.  On GFX6, GFX7, and GFX8, gfx_v{6,7,8}_0_resume()
> reaches gfx_v{6,7,8}_0_get_cu_info(), which zeroes cu_info in place befor=
e
> repopulating bitmap[] over MMIO:
>
> CPU0                                  CPU1
> amdgpu_pmops_runtime_resume()
>   ...
>   gfx_v8_0_get_cu_info()
>     memset(cu_info, 0, ...)
>                                       amdgpu_info_ioctl()
>                                         amdgpu_gfx_get_cu_bitmap()
>                                           reads cu_info.bitmap[]  <-- zer=
os
>     /* repopulates bitmap via MMIO */
>
> The same race occurs during a full GPU reset under adev->reset_domain->se=
m,
> allowing AMDGPU_INFO_CU_BITMAP to return 0 with an all-zero or partially
> zeroed CU bitmap to userspace.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207164616.34=
2131-1-siwei.he@amd.com?part=3D1
