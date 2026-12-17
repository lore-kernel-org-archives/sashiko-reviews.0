Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506341;
	b=HeIqx9PI7bCGCqx3WKbVfyFUBjeREF5bGhzZFC7hXfCOq2XC8hb0BIR6soF8zUuWZJYP
	 69yYNp5w9zxAtq0BuYV+34iBUhRwzxeAsyTB3k8HSLOV/M+K+B1K06ZpV1kIzDV8Vgd5r
	 gW2ZNmrx/I7A1acfuaaPR1YqvL5VFJ0yFCI4eb4HsjkMs2K8PjwAtBN0GpESrQDuY9AzE
	 CffdaRkOjWtHk25eSgYnKdT4tE8tWSdj3AvBRtIdcPDQfMBpD4mfur8ICsT3r21GSxCco
	 q0wGwreei1dUZLGu+fZLPYNeNLZvoegDJblw4aVrLodmVxj7EgynuXrAVi6JeO6rrlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=20uNjc/hdtEBh7qPWkg5hKRbE9a78om9V/DMHo/nBj0=;
	b=4ILgFitCFJUGS3m6yERNQzjlTuXLYb+ONBAOiPun88hvGRrdvsTny2xwcCkow8mqCe5y
	 a9Ys0jXQ3jiuHBRzafzvXillSaxSrgwUwOe6lfBr8wxmoRYDaTbxZW9Shiw4VTp8QKOuE
	 wIc9MNIN3Ly3m6hoBp5NT5pchOStJ30XGAKCTwKCPs93qF9N5Sa1Hg3c2MGP5WGMZs+3C
	 KWIFEyHvUJRMhMVF2Spt3Dp+JGg37qk+DVHW04RcrUjgEk4LUATFuqtUSzZmMwY6xtXXn
	 CXQppJ9qQ9ry6lcrLwg22ajjzColSA3jWKy6yUVwCgHDMEWaPmgKHxCpvLkdyjJLUYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=idsZbqQc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34704606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 11:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34704606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=idsZbqQc
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso5777045e9.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 03:19:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506339; cv=none;
        d=google.com; s=arc-20260327;
        b=rh4exOm8vvTBsayJevw8gHL2w/XHaq/L+LmAinJxaflkReSdeLaVt0aNWHz2WhUg9/
         KRZOqtqTQgfszsFrbm0PU0dA77moXXS4vuoB63vupwSZ8RvudZUdRCi+YUs0ijLNX0gi
         ZCPVWIJ04DRWcMtADf78i39SDQoWst1SI76uBpTrNTfIL8pQpmwCW9/OKZQLK/aiDeHn
         9Vk2nYYqh6IG0D9AN61bL7oB6puOEMKMsNFLf3/dHfCIt5fiGBZ2fhIs2bC4qfT7saK+
         lLe9cySjAmaRUQjpQ3gkCHB7WQA642+hSp0Tmc0ZeU6Dq02zLX2d8mzilzJJS3wAe/i8
         0dqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=20uNjc/hdtEBh7qPWkg5hKRbE9a78om9V/DMHo/nBj0=;
        fh=n9dU3i5kQPBG8KJS6aJC46h33B/C+3MB3reUNjDZq4I=;
        b=OsA3tAz7j+STPf3dR+MhU7spnsprY8PCh1VpgpVv9eEiBdtPhaC1ftjjM9h8NJasJn
         ST+sWfolYWPkrTLOLJ3OLtbUBL4kKat1tP1jLcfHU95JPDQ94X/t98g9XYY28uwPAhEg
         jyGUjih9qvMutQoUJyFqV3btYaz/zhgBtG9mLvvONMsNqyTEaXL2t3IeIDcYbmSbxipJ
         dUdDpfKV/CPJU36JG6JJqoruUqH13KzbECWx1wMx6uLval4Uu0hkLkY2du8N9lQgwE+i
         nLADizw56I5jwxBM7gnMtRI18KSItgCSCoHS5IemVOWuBVydLjuBQeYh0wptURojH7VN
         D/Sg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506339; x=1798111139; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=20uNjc/hdtEBh7qPWkg5hKRbE9a78om9V/DMHo/nBj0=;
        b=idsZbqQc0Yw/VDuocMMpNC2oW7IfmyzZwcmq0LK4ZB7ySj6nJiFHjHoNiJhpCKlESU
         dN6zYuWCXLxQ/RZmQwzQM3GDflt6TXTYrpDjozVKfcZqWdIDNsKMzvRrpfoQ1K7i6/O9
         oPfpV8AbGtHb+eDbv7QkQGBOAl6sZ+X1M7SGdAcwQsw7hcdmIAwLYCAMuG3KykJ1lCam
         JUc3KFdYg/OqnwRAm5DLAZYmtuKerqCgctJJKgqkuz+zMP9w9uODnGfT0+uUql0zzlLI
         p2zZ/ATJuyVCZWURzQMZHryOylRBT/w9KqWS590u6ofSdstROu+w8OHIH3RraJ/yMt8p
         CE3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506339; x=1798111139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=20uNjc/hdtEBh7qPWkg5hKRbE9a78om9V/DMHo/nBj0=;
        b=wajS2emzCPQ2MH+mP0JIKnuJ3J19/OsI4EWQGfyP3R4cofevPCa6UNvYtl3JMgIvAz
         32gkXUh5hoINvqF6pUkWX02Q6S+CCmyHNVmlsAWzHhFh6yz3KMQnOwj/GeJ3VKxu1yYs
         QSrz5DkDvgkIoIdlSHbjqbqN62cWvxlFyV6OW/ME6wWGpL4R16ZoFWWT18aU/D8vlh96
         aZWbHrWVJa9mIFRzU34FYMmo5jv+op3SHbm/SFgZbB/5ngd4W4MVXHga2gY6s7o3ckfc
         XggWM3JHA8Yg1liPcC2FGZ80v0XPv+wwJrnkjJ0JdV4hiCW1VNKtav7smC6pGjs8cwCq
         4xAg==
X-Gm-Message-State: AB4q+uGyor98yzTr8IoPqGjPgUDzUNcAdUZ5jhWzyLeWxAqz/8F3O9Ri
	28KkiKTD5bESwc12ZtE1cgr4FUtVAyoiMw30yKA2pkJ45HyRCnuVC65NE1zdfMR1Dnw5IE81HUO
	qOUwocjZN/LNhTN+qo2rUFD72mPXMq2dlz/TrxaSX/vAtuD8=
X-Gm-Gg: AZFdTZdhT4/6+U4eMHieMwMVjlkUTSwAiuSoFNBfY2bwHTjrdH4KoCoFdLdRueSpoPa
	pNthsdYRbDE56Nvig8waZsxKIocKqT8eyOsc6Urq/CHTS4PbWdOhMGd4FUGz69nSc9Mc/LIKSGT
	Ul6dABtykql11h6tG87tU/VLM92A6mnNg4iBZzX19SyYkQBtrB/FfQZiEaraf7JMvoNH0M5vB4p
	N2klASYjWik76Mo9FIcGL5zqG2S24C4Xggzs4f6F5qGOZga99dvUyObh0ppTVHfU1aNTGl8PMcv
	iObX27gh+l/JxNJQKFOn01Hg5OjlK+RxsJFIaMFK9fNwUGeUimHqyL3LOuFJbTFgM8yvtgHlQmi
	qkuCD8RdCq7ZlmUj76+r1SbyzmWTkuxxO5isjpr8XS/ifbEPvr4wMIQ99XkuFfRYPtFguNUzP8V
	NAKe/0si+a4rzUAezP71q6A4CuMbeD9ClA6UBhQA==
X-Received: by 2002:a05:600d:3:b0:4bc:290e:3f46 with SMTP id
 5b1f17b1804b1-4bd9e0eeb99mr20132135e9.33.1797506339162; Thu, 17 Dec 2026
 03:18:59 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
 <20261217-batch4-work-v2-3-f1f3d101d82d@gmail.com> <sashiko-outbox-274926@kernel.org>
In-Reply-To: <sashiko-outbox-274926@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 19:18:44 +0800
X-Gm-Features: Aa3M54qrYrXcIsWbTfe1adFXnCFzBeGzD3tWi8k_YOQnwkaOEr2WD9UtfE9QQuU
Message-ID: <CAGdLfDf=54qW2abQp1UqZMz7VG0o5PQM4b02Tjg=DzZjcX2-HQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] drm/tyr: synchronize firmware sections for device
 after loading
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'll look into the rounding and channel state issues, and update
the commit message in patch 2/2. I'll allow time for maintainer
feedback and address the findings together in the next revision.

Shengqiang Zeng

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=91=
=A8=E5=9B=9B 17:48=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/tyr: map_wc=3Dfalse breaks firmware visibility on
>   dma-coherent GPUs
> - [Medium] drm/tyr: vmap alias kept live across sync_for_device() in
>   init_section_mem()
> --
>
> commit 49c09768ddf019739a5201c4c83db1f64fd820bc
> Author: Shengqiang Zeng <poilandgginchi@gmail.com>
>
> drm/tyr: synchronize firmware sections for device after loading
>
> This commit switches kernel-owned Tyr buffer objects to cacheable mapping=
s
> and wraps firmware section writes in DMA ownership transfers for the CPU =
and
> device.
>
> > diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
> > index aea151ff1f934..3c9ae8010fa9b 100644
> > --- a/drivers/gpu/drm/tyr/fw.rs
> > +++ b/drivers/gpu/drm/tyr/fw.rs
>
> [ ... ]
>
> > @@ -179,10 +180,22 @@ fn init_section_mem(dev: &Device, mem: &mut Kerne=
lBo<'drm>, data: &KVec<u8>) ->
> >              return Err(EINVAL);
> >          }
> >
> > +        let sgt =3D mem.bo().sg_table(dev)?;
> > +
> > +        // SAFETY: This is a newly allocated, cacheable native shmem B=
O. `sg_table()` checks that
> > +        // `dev` owns the BO and keeps its DMA_BIDIRECTIONAL mapping l=
ive. The MCU has
> > +        // not been started, and no other CPU user has access to this =
firmware BO.
> > +        unsafe { sgt.sync_for_cpu(dev, DataDirection::Bidirectional) }=
;
> > +
> >          for (i, &byte) in data.iter().enumerate() {
> >              vmap.try_write8(byte, i)?;
> >          }
> >
> > +        // SAFETY: The mapping, device and direction are unchanged. Al=
l CPU writes
> > +        // above have finished, and the MCU is only started after all =
sections have
> > +        // been loaded. The CPU does not access this BO again before i=
t is unmapped.
> > +        unsafe { sgt.sync_for_device(dev, DataDirection::Bidirectional=
) };
> > +
> >          Ok(())
> >      }
>
> [Severity: Medium]
> Does keeping the cacheable vmap alias live across sgt.sync_for_device()
> violate the vmap DMA coherency rules?
>
> With map_wc set to false, mem.bo().vmap::<0>() creates a cacheable vmallo=
c
> alias earlier in init_section_mem() and does not drop it until function e=
xit.
> dma_sync_sgtable_for_device() and SWIOTLB bounce copies operate on the
> physical linear mapping rather than the vmap alias.
>
> On architectures with VIVT or VIPT-aliasing D-caches, such as 32-bit ARM
> permitted by CONFIG_DRM_TYR, dirty firmware bytes in the vmap alias are n=
ot
> flushed until vunmap() runs flush_cache_vunmap() on drop, so the device s=
ync
> can observe stale data and corrupt firmware loading.
>
> Acquiring vmap after sgt.sync_for_cpu() and dropping it before
> sgt.sync_for_device() would keep the vmap alias coherent with the DMA
> ownership transfers.
>
> > diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
> > index 3bf3787f5c3fd..b0ffdb7e914e2 100644
> > --- a/drivers/gpu/drm/tyr/gem.rs
> > +++ b/drivers/gpu/drm/tyr/gem.rs
> > @@ -118,7 +118,8 @@ pub(crate) fn new(
> >              ddev,
> >              bo_size,
> >              shmem::ObjectConfig {
> > -                map_wc: true,
> > +                // Match the cacheable linear mapping used by SWIOTLB =
bounce copies.
> > +                map_wc: false,
> >                  parent_resv_obj: None,
> >              },
> >              BoCreateArgs { flags: 0 },
>
> [Severity: Medium]
> Can switching KernelBo::new() to map_wc: false break firmware visibility =
on
> dma-coherent Mali Valhall CSF platforms?
>
> Tyr binds to the generic arm,mali-valhall-csf compatible, whose Devicetre=
e
> binding permits dma-coherent.  When dev_is_dma_coherent(dev) is true, bot=
h
> dma_direct_sync_sg_for_device() and iommu_dma_sync_sg_for_device() skip
> arch_sync_dma_for_device() and assume the device snoops CPU caches.
>
> Tyr currently hardcodes the GPU and MMU to non-coherent operation:
> COHERENCY_ENABLE is never programmed, MEMATTR::attribute_from_mair() alwa=
ys
> encodes Coherency::MidgardInnerDomain, and coherent_walk is false.
>
> On a dma-coherent platform without SWIOTLB bouncing, writes to the cachea=
ble
> firmware BO stay dirty in the CPU D-cache while the non-coherent MCU fetc=
hes
> stale or zeroed DRAM bytes, causing firmware boot and probe to fail.
>
> Either enabling GPU coherency when dev_is_dma_coherent(dev) is true or
> rejecting dma-coherent devices at probe time would avoid this regression.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-w=
ork-v2-0-f1f3d101d82d@gmail.com?part=3D3
