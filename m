Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346051;
	b=4o4J1Y79ZrZOaAFi47qJyyny7so8en1CZEhxPHQR5hSRFllCNEtGcHGPuj1llM87lMcc
	 JsXXYpWjUrKbk8wrJeEHtvOy/2h2y07A5kLO/yh7Azw41jrOUJ1S32+TWb1KFusO2rc/d
	 MgTUfw1s8HtDphiWTchYtycaUgT0CSQS9Cs0coRhFpuw3zRemuW5FvWYs+/TwcjtPt4nH
	 QDRtPlcZ8B3XpZDKNUTF1ZEJsNSB2a8hvAN2OoYdeiEKP8lF4vHe8awGK0IaJIQhiTiji
	 MADbVlthOhOfSCFI1eN3vInbwG7LWu0adK6OW0nqgz4jorXIE/8LO/jfwZ8fitvm5/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8VqH0YXX8bUi3JsQFL0vX3xPuMzQN5eYZL6KarUz/H0=;
	b=0wuQsgsSwTXIbLAjWRznBk8zcT9LOOD6LzGeXvuVnoWX8P8xU4t6+Sw8OTmOwCqSnLBi
	 cU/+p1m0wY9/+Fr766w/jnvry0NZHkcIKIJkZEYBTz/gMyIlUcvhmnW1oV9bEphzkXAIb
	 rbJW3eqlTjHO9XSacf+zctW0hsGvRz8E1/D3APXqlDJqrpQK1Hc/RreSl/uoXZLJbBurJ
	 t33brio3PqW+fovPzrGvp77+G354acAHyKQfXr9C4X6mCbZ6+39Ix6A+5M2uDllI22I87
	 /iC1lfEAwTX9OAEgf4fNL9qtc+DWDcaLIsOxtmZnFl+O8mK2OZlYluV6r5jeGMUE52w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKMDw7Kr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F32606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKMDw7Kr
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8643c9b8a28so104858a34.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:47:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346049; cv=none;
        d=google.com; s=arc-20260327;
        b=Ba3suOGpoDj7tsXsVUYZyyygJBZbEX7yN9W6U2P7cAetrjtfC6+CrXZ6BwN6K2bDA6
         hvJ4ajaOk7J4laqmjf/tVdvBIlCxaeAciqS+r8pjWQv46C1z06/DPIvrxukJqfKxLgPa
         DO7rb4XL6tj3Uc82li6lzVf17xHSY8Ffs45Qxq7lNvr/Wvf9BgS6kjanMd/NG4I4PhBx
         g/nb8p5c16EBXef1KCyrtv5XBb4nWjHKsLN16Gu5hm1vbpZNTB13ocwQdPgUR0K52XmP
         OsnzKupFA2ZQx0IpMaFf9vOvM9zL7bd00FOaOOPo1WgqgLSkGSGX4EYpfgo4a70IKOdG
         Q0XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8VqH0YXX8bUi3JsQFL0vX3xPuMzQN5eYZL6KarUz/H0=;
        fh=gQQxxXFqlCDeHUqby8faFfbOPL/sdPo1cwt4MlCUDxw=;
        b=OvAiaxniS7KpoZgNNLnZnD/mSRYJR2QGav9HUvJnuhUm9umhx0C2Ct1dAkmenk/9y6
         U+HaRn4vidF3Ss1Y526L33/FRm9uHUJ1EHas0Fo5U+xUpIElpvARHlAIIjv+ScZpprpj
         QI9dvZNi++fTRugY/NkEGDvWrr3dpV0uoEukzix7JT3y5ZNk5z12oIbUpl/Hijp0CSdR
         3Zr41RgHQwh+9GhteCLLVja9pl+p1cgoJTI2oX69RR95CrCcpTdBsrqr2Z7HpqofjaLI
         1WUT/TLF4mxQ+bazIAmQVQt7nTihqV13SyVYXqhZPbfiq9k8E6mg2p7Qh5b34BZulnHm
         w2Bg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346049; x=1797950849; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8VqH0YXX8bUi3JsQFL0vX3xPuMzQN5eYZL6KarUz/H0=;
        b=YKMDw7KrodA/LO3VsryVRKCr8NiZhBLbnWyG+cL7YkkidzGNL2Y87Zb+8eDpHM8kRJ
         mzN985E/vB3yuk0goCexYg/dn+2N2uv7/qBHM9WqsJ8+nqN3+/oJhWgB5Y5UYeWPuFae
         DR3NHDd+y/0J86Sg2bzaXP6ficFLP8pEqwUfQXJxzyAHECxXFQlACBJ63NWdbKKbPiQA
         BW7Ieu9rejY2YScWJWrbKvLB51Jkf6dddwMCLbF/KkFAqI2yXgw9hxPyhxb7W4ythd/1
         Xtvtxj79wtBHYy3UFBiNY9AwZvJTOAQR4hA2O/WUvhdvSrRTy4NeA4eUUH3C+kz7gxjK
         mxFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346049; x=1797950849;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VqH0YXX8bUi3JsQFL0vX3xPuMzQN5eYZL6KarUz/H0=;
        b=YYdSql3xjojJ1uPyHCgH7byWdf5MN751NYLwnWgneF3X1yzO+DIrljJKth17LlezGo
         6AyfAkvVlaLnnEboiKENn38tlAvpvp1YSB4fqGHfNAQIiXaZblY8nqktRHcAEGerie8E
         6XSWzR32InVZ93ddpCG2Oq46Q0tDnS3wuVO3IpwUIeotfVegug+fCFk2lqxegtZbEBXi
         uxhCAK5BrYpjwxGZ+k9tNfhPWWU/J0ESqOMMrboc/b3CGfvO/oxBEnfLWAmEALHVjL3/
         O0VthmSDf39MiJ5SukvA/abvOe12oa/kzop7CCP/YxI38ZBRXKEH772bgSxq6xB0J/Ap
         Ct6Q==
X-Gm-Message-State: AB4q+uFMVdYAIGtDr7OgUMDHRHkBbzxhHm5C4S+17p1sjLpF0cGkiXGB
	FzJb/9/ywxy38pv5qUNWGXp//MC+MKF1CMDeu38UJk5Joqxd0EU6ASV0dn5mGB1VusuPtllt9Jy
	0THyf21TpxRxM+kwsyDAJg1WuK2oE3WDzPw==
X-Gm-Gg: AZFdTZfCor/gm+H9CYK/8twQ8sipdvC6PF5cutFZnaK/bORjIP8529TTAAVoyUMNqxI
	KHFKM8X5cvbS3Y+osi21rtJmOQOTazB1i1QrnA18plzEFAwxsL3RyeW1gIgEC76/hQ4cD1I42+v
	3eZFFb2awAAHi5ibt6XpngVlSAZElgZzURZCir761/0Ac8FVVG3zaqemKI28a8siVDccyrEkbxt
	ZWdAZtqRv1Y00h0MocHCU6uaTqI4aRJidhKalEUd313yMP9HERJd+hkYfTykA9780io+bnEbVzj
	DhHw0WcLXzZF29USUgWc35bfXAl1vqpGT9kpUHcmyoLmQ4mR0ntdHmI4VdAhMmtP0m7xu1g/GMk
	Tb0568M4ko0FuakG9ZVkFmjGZHLhAOiIZHHaimvdQOL/WGlqQBj9qJJzoYzloBQV2nwvQTUWk3T
	akYjFR5gwO+0eVQYNz4r4FMtRqlX4J2XNsQYASq0Fcc+kihHLWj+hrHIJZPbs=
X-Received: by 2002:a05:6830:6404:b0:7e9:d593:896f with SMTP id
 46e09a7af769-8657412d25cmr3065012a34.1.1797346049375; Tue, 15 Dec 2026
 06:47:29 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126093417.192538-1-Jesse.Zhang@amd.com> <20261126093417.192538-2-Jesse.Zhang@amd.com>
 <sashiko-outbox-235187@kernel.org>
In-Reply-To: <sashiko-outbox-235187@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 09:47:18 -0500
X-Gm-Features: Aa3M54qHwIxOQyZLAhyEf8KtKyLW3e9G2X7V4Cp-WuT_OxUeyMUIE7M4rARWHJU
Message-ID: <CADnq5_PLjisR_34szOrmeg3fCQb-AZMwfLD0z0XaLZQrgUQw4w@mail.gmail.com>
Subject: Re: [PATCH v5 02/15] drm/amdgpu/ring: During multi-queue reset, only
 call begin helper if needed
To: sashiko-reviews@lists.linux.dev
Cc: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 5:16=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/amdgpu: ring->guilty_fence check in
>   amdgpu_multi_ring_reset_helper_begin()
> --
>
> commit 142729efa2e6db09ea45e10147ee07f2ee131c88
> Author: Timur Krist=C3=B3f <timur.kristof@gmail.com>
>
> drm/amdgpu/ring: During multi-queue reset, only call begin helper if need=
ed
>
> This commit skips calling amdgpu_ring_reset_helper_begin() in
> amdgpu_multi_ring_reset_helper_begin() when ring =3D=3D guilty_ring and
> ring->guilty_fence =3D=3D guilty_fence, to preserve the ring backup from =
a
> prior failed per-queue reset.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_ring.c
> > index edae764eb0c42..c71e1c3b6d7bb 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > @@ -1027,8 +1027,10 @@ void amdgpu_multi_ring_reset_helper_begin(struct=
 amdgpu_device *adev,
> >                * Backup current contents of the ring.
> >                * The helper takes care to only reemit unsignalled fence=
s
> >                * so we don't have to worry about that here.
> > +              * A failed ring reset of the same job already backed it =
up.
> >                */
> > -             amdgpu_ring_reset_helper_begin(ring, ring_guilty_fence);
> > +             if (ring !=3D guilty_ring || ring->guilty_fence !=3D guil=
ty_fence)
> > +                     amdgpu_ring_reset_helper_begin(ring, ring_guilty_=
fence);
> >       }
> >  }
>
> [Severity: High]
> Can checking ring->guilty_fence =3D=3D guilty_fence distinguish an uncons=
umed
> backup from a failed queue reset in the current timeout from a prior rese=
t
> of the same fence that already completed?

@Zhang, Jesse(Jie) Can you double check this?  It looks like it could happe=
n.

Thanks,

Alex

>
> amdgpu_ring_set_fence_errors_and_reemit() leaves ring->guilty_fence and
> ring->ring_backup_entries_to_copy unchanged after re-emitting a ring so
> that amdgpu_ring_backup_unprocessed_commands() can detect a second timeou=
t
> of the same fence and stop replaying:
>
> drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c:amdgpu_ring_backup_unprocessed_=
commands() {
>         ...
>         ring->ring_backup_entries_to_copy =3D 0;
>
>         if (guilty_fence && ring->guilty_fence =3D=3D guilty_fence) {
>                 ring->guilty_fence =3D NULL;
>                 return;
>         }
>         ring->guilty_fence =3D guilty_fence;
>         ...
> }
>
> When a soft reset succeeds and the re-emitted command stream times out
> again before guilty_fence signals, ring->guilty_fence is still
> guilty_fence. Skipping amdgpu_ring_reset_helper_begin() bypasses that che=
ck
> and leaves ring->ring_backup_entries_to_copy at its previous non-zero cou=
nt,
> so amdgpu_multi_ring_reset_helper_end() keeps re-emitting the stale backu=
p
> in an infinite soft-reset loop. If new jobs were submitted after
> drm_sched_wqueue_start() at the end of the first reset, their fences
> advance ring->fence_drv.sync_seq without being backed up;
> amdgpu_ring_set_fence_errors_and_reemit() then allocates the smaller stal=
e
> ring_backup_entries_to_copy DWord count while re-emitting all unsignaled
> fences up to sync_seq, underflowing ring->count_dw and re-emitting stale
> commands from ring->ring_backup[0..] for the new jobs.
>
> Conversely, if a second timeout runs a per-queue reset first,
> amdgpu_ring_backup_unprocessed_commands() sees ring->guilty_fence =3D=3D
> guilty_fence and clears ring->guilty_fence to NULL; if that per-queue res=
et
> then fails and falls back to amdgpu_device_ip_soft_reset(), this conditio=
n
> sees ring->guilty_fence !=3D guilty_fence and backs up the ring again ins=
tead
> of terminating the replay loop. Also, if an engine-wide per-ring reset
> callback (such as amdgpu_sdma_reset_queue_legacy() or
> amdgpu_vcn_ring_reset()) fails after calling
> amdgpu_ring_reset_helper_begin() on a collateral ring with a non-NULL
> ring_guilty_fence, this condition still calls
> amdgpu_ring_reset_helper_begin() for ring !=3D guilty_ring and clears tha=
t
> collateral ring's backup.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261126093417.19=
2538-1-Jesse.Zhang@amd.com?part=3D2
