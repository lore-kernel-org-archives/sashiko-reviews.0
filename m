Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346137;
	b=mNkymAFQt+GYQqt/LJguXhUsr2Vtd9uEgfWI6puMowEVexjce0jmE/NUzjlraAYOAAam
	 p95QJYm2oOjiiSG3EvOFT13NurDpVB0c3DhOGacu4FbHFQLxAKkEzcwLeRvIFigPbnqRc
	 C/hCMvruXopYO5SkCnIZXR2xJGyRaCCqgA5f7VzqCJnXBb42jAAQqXOZ4kmg/bHSePk00
	 zXvuMv5LY9AVH1RvXZcPQmj1RneOJrxuGHrzpY8gfbItpYrGwQ+fMtVjM9wi2HEqb9Ppd
	 ctAxwUMe8znoHoss86t2XACIuPGBGMnBf24SJ0PvEK5m+trsAUGtO7MyX0gLG6Q7z+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DiUrwHZkVatq9TqpWcWCeX4Vk2J0D20n1sMZcqbbPEU=;
	b=lmHFdS37X6/XpkLVqrlzXdtPehqeK2z4+5erDUtfa5VjiQt777w9VyXAMsjzLnJzYXGm
	 HIba/NlMIdXzXyTwkcjtd5IApUg+cl8cCAq6SG9bugWoMipfM7GriZDg4noZgsclHLoCk
	 p5wmi2Jjay9r6mHWrfRwNlS+ct3ViPT7Ir0vPU+WKDIX62ct2JMbYKi9ZZw1AqI65mmJ+
	 izkyWIR2VwvZ84dqVsY7Pp2WoAwZ35A6QqhqK+2jixWIzOZQ4bvoddDz3QgN+0qqwfHJ4
	 sfIXgmwjqZ4RUW074miy2u9EbLEhHlwcstMuFxIw/+CWIqSewXgE8Mx2NC630O2ZSWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UaTxEmie;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECC7606A324
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECC7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UaTxEmie
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8643070b8d8so118513a34.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:48:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346136; cv=none;
        d=google.com; s=arc-20260327;
        b=Zqb9S6MadQ0tVWdrUQ66zgkMV+urhPpOL8szQw4yiq0YQJz02ufANq1f/XItVG6D/c
         +ieMFPwjSs6bB7CTgKuZJH2orP8+Pq0p8jPfLL4pTMvu0O7lBTha5xObRrIJIfyUUzM7
         P+f/FVlV14M56Haf+EF6jJB+gVd4B6Gel/EndXEk4XjUEfFzuqSUy9/4qo3MPyGUl4s/
         DsydEIbPy0gh7YJ3CtdyxZZCD6gqtHRqxrz8XPcsIxr9dVflxmOsHQ35oybKSFfdcRWy
         mJasWsybrm3EPQu6DT/y/GZW4Cskx6hCyhSaFVJDNcJQMZJq5F18s5qi4OIBEOdUjpd0
         TgoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DiUrwHZkVatq9TqpWcWCeX4Vk2J0D20n1sMZcqbbPEU=;
        fh=XJS0DXWzxf4gJ/YJe0tkhPr260MiYC4Cn+XIvDyx5ts=;
        b=gedGWqa5lJ1TOrH/2KoMLkYOrCG25l1OgtAy+6oa+ARzmjgOqLV2bp0MJdCFJFePF5
         +jOcqHIUXMm2NU6YKIgGXWSnU7BWgLKmEMEo+YWLeXoBo6M5FM0g+UxLdoS+8zHd7jTY
         lChu0ndNOvWBDTlR3ayKz4AZ5NPGTbFRJFVdtZDGeCF/GJsmpgG6V6cleheVhZ+EppD9
         /SBHsoYuHU4faRZYMPtGA21mDYZIOwXQCGR9gL4lxqmlhIMquztPgxfXEsydXSlE+wOw
         MjiHk3MmnXTFHCCQ52hqmR0iMDtUqIPRYtpUfW6E3SjAgXaDDvFURmhT3V2n1LtohRyh
         RW6g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346136; x=1797950936; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DiUrwHZkVatq9TqpWcWCeX4Vk2J0D20n1sMZcqbbPEU=;
        b=UaTxEmievu/Xxk8TSQ/Wrv8nS1FeJbKJ33FSBssWDUjHODvuRaYh5lsj4FPxqyzxOP
         vDCvYdAaMUcZclUInQp9+/tXOx6xKPd/XOexw/3ssv2KfKDDtubdS++F4fNSCZ0C1u//
         jmfPbnO4twbbxusSs70LETIO2vf6+fagMM86vAlatPbo1zFRxdmRT9tUN3Q36zxV458u
         btNb7oKTjIOk06WN035qOQSrGwBJfUUphwsmHigZaUprTFz/E2IalFyg/G7MWyPEV6kb
         ikIqN+KAS4frmEIZzrWGzwKsEDsT6volc+FpJ0QA7l061MwMi/jlf3HQVss+fCVDDz3w
         uA+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346136; x=1797950936;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DiUrwHZkVatq9TqpWcWCeX4Vk2J0D20n1sMZcqbbPEU=;
        b=F7Xd+zN8Fki4DRqlY/jBTk0rnPmesXg0X+6MLqVrKnfr32UoEm9yjygW7zemaMiaX+
         EvUMl/grUICYkla6X+ctoisuiBuImHiWj9uci5/igrnaNtlia20Y8O8wMtoglJs2zcKi
         jmx4p+L2ZEQaQgaW0jBN+6uOkedAl7iWE8nEcSNgx0Ajd4O8v4G/uzCjX0AXqUN8ovzi
         Fi4MeV5p1e45oYXI0YDpWdXwcoLxhjnZY1BL0pg014mDb6iOaCbkI3bMDwWdSA1T4BoL
         FK8mKO/MoboGB+ppnVnPrnqwvyG8ZzszK8HiqCXgDhaLaEObO2iOTlrZgsbuTdi+RRkj
         63KQ==
X-Gm-Message-State: AB4q+uEsGjewNRk6s0lMfW6X+jNAEY8cxA/jtfAZk3yxjPXwTD3GV5cl
	w4r1x4OX6m8ObicAKWm5XiKxbw4nij0/9t61unoExAAgo4c0rEEiwecz6pK/C7nGFbiEaO8uZ95
	SIK93W6+9ot65Hkr9Rf6Ls4e6FwxJ8KDbFQ==
X-Gm-Gg: AZFdTZcduIbpnj07ytpqf/dab5/ZgcvaOsMiHvXNt6nFtYJKBfOKZ5uKJzn5QDgu/EY
	e6KOF3uTF7yk5vWb0S4EZ6/005W4Y9KZWqMM0w29Nw3e4V1QhzfIzYbIr37Y20oXTHolUEircjg
	tZbS2kXsTJzsW9dVJA8l/l6vTofK/gl3vw7YqLVkyYbpsoDqVF77BBoCEwSSKOHVk5NPL7UYL9j
	CMWyu4GmTSK4aGIsOVbtLv0QIr7G2WZYr5Kj6y9U4rHLdBSz0tefBmd34Cq9MXFDQDQazXDYw8I
	VLocVo4oydZl6byXBd6WSuUx7mVh1NY+2UC6xSLBowUyrqgJX8YJ1BsgwbjkayZeolL4KvdsSEP
	Mwxz6RSzL4hB+7SG7re6x+MkMs5IR2KxzgPrTW9uQ0xypw7uSQbBOBKNcCwc7ITvH4GqEdrFiS7
	OsnaTcjNp1OQs/XasLuzfXInDaaMWwiSKey+T5maFQsW38TcYPemfRCFeChvk=
X-Received: by 2002:a05:6820:7614:b0:71a:e311:e842 with SMTP id
 006d021491bc7-71dfa0ba352mr1946256eaf.1.1797346136098; Tue, 15 Dec 2026
 06:48:56 -0800 (PST)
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
 <sashiko-outbox-235187@kernel.org> <CADnq5_PLjisR_34szOrmeg3fCQb-AZMwfLD0z0XaLZQrgUQw4w@mail.gmail.com>
In-Reply-To: <CADnq5_PLjisR_34szOrmeg3fCQb-AZMwfLD0z0XaLZQrgUQw4w@mail.gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 09:48:44 -0500
X-Gm-Features: Aa3M54obsYMu5MkhrpQawFWpeCuLrPAG-QFbUnLkgR5i6MSFXM6UmDsejLHNKzA
Message-ID: <CADnq5_Nc5vyP4vaoyyGTdG8wBmjN07FOzTmJL=qMg80OFygiSg@mail.gmail.com>
Subject: Re: [PATCH v5 02/15] drm/amdgpu/ring: During multi-queue reset, only
 call begin helper if needed
To: sashiko-reviews@lists.linux.dev, 
	=?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
Cc: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+ Timur

On Tue, Dec 15, 2026 at 9:47=E2=80=AFAM Alex Deucher <alexdeucher@gmail.com=
> wrote:
>
> On Thu, Nov 26, 2026 at 5:16=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] drm/amdgpu: ring->guilty_fence check in
> >   amdgpu_multi_ring_reset_helper_begin()
> > --
> >
> > commit 142729efa2e6db09ea45e10147ee07f2ee131c88
> > Author: Timur Krist=C3=B3f <timur.kristof@gmail.com>
> >
> > drm/amdgpu/ring: During multi-queue reset, only call begin helper if ne=
eded
> >
> > This commit skips calling amdgpu_ring_reset_helper_begin() in
> > amdgpu_multi_ring_reset_helper_begin() when ring =3D=3D guilty_ring and
> > ring->guilty_fence =3D=3D guilty_fence, to preserve the ring backup fro=
m a
> > prior failed per-queue reset.
> >
> > > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/d=
rm/amd/amdgpu/amdgpu_ring.c
> > > index edae764eb0c42..c71e1c3b6d7bb 100644
> > > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > > @@ -1027,8 +1027,10 @@ void amdgpu_multi_ring_reset_helper_begin(stru=
ct amdgpu_device *adev,
> > >                * Backup current contents of the ring.
> > >                * The helper takes care to only reemit unsignalled fen=
ces
> > >                * so we don't have to worry about that here.
> > > +              * A failed ring reset of the same job already backed i=
t up.
> > >                */
> > > -             amdgpu_ring_reset_helper_begin(ring, ring_guilty_fence)=
;
> > > +             if (ring !=3D guilty_ring || ring->guilty_fence !=3D gu=
ilty_fence)
> > > +                     amdgpu_ring_reset_helper_begin(ring, ring_guilt=
y_fence);
> > >       }
> > >  }
> >
> > [Severity: High]
> > Can checking ring->guilty_fence =3D=3D guilty_fence distinguish an unco=
nsumed
> > backup from a failed queue reset in the current timeout from a prior re=
set
> > of the same fence that already completed?
>
> @Zhang, Jesse(Jie) Can you double check this?  It looks like it could hap=
pen.
>
> Thanks,
>
> Alex
>
> >
> > amdgpu_ring_set_fence_errors_and_reemit() leaves ring->guilty_fence and
> > ring->ring_backup_entries_to_copy unchanged after re-emitting a ring so
> > that amdgpu_ring_backup_unprocessed_commands() can detect a second time=
out
> > of the same fence and stop replaying:
> >
> > drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c:amdgpu_ring_backup_unprocesse=
d_commands() {
> >         ...
> >         ring->ring_backup_entries_to_copy =3D 0;
> >
> >         if (guilty_fence && ring->guilty_fence =3D=3D guilty_fence) {
> >                 ring->guilty_fence =3D NULL;
> >                 return;
> >         }
> >         ring->guilty_fence =3D guilty_fence;
> >         ...
> > }
> >
> > When a soft reset succeeds and the re-emitted command stream times out
> > again before guilty_fence signals, ring->guilty_fence is still
> > guilty_fence. Skipping amdgpu_ring_reset_helper_begin() bypasses that c=
heck
> > and leaves ring->ring_backup_entries_to_copy at its previous non-zero c=
ount,
> > so amdgpu_multi_ring_reset_helper_end() keeps re-emitting the stale bac=
kup
> > in an infinite soft-reset loop. If new jobs were submitted after
> > drm_sched_wqueue_start() at the end of the first reset, their fences
> > advance ring->fence_drv.sync_seq without being backed up;
> > amdgpu_ring_set_fence_errors_and_reemit() then allocates the smaller st=
ale
> > ring_backup_entries_to_copy DWord count while re-emitting all unsignale=
d
> > fences up to sync_seq, underflowing ring->count_dw and re-emitting stal=
e
> > commands from ring->ring_backup[0..] for the new jobs.
> >
> > Conversely, if a second timeout runs a per-queue reset first,
> > amdgpu_ring_backup_unprocessed_commands() sees ring->guilty_fence =3D=
=3D
> > guilty_fence and clears ring->guilty_fence to NULL; if that per-queue r=
eset
> > then fails and falls back to amdgpu_device_ip_soft_reset(), this condit=
ion
> > sees ring->guilty_fence !=3D guilty_fence and backs up the ring again i=
nstead
> > of terminating the replay loop. Also, if an engine-wide per-ring reset
> > callback (such as amdgpu_sdma_reset_queue_legacy() or
> > amdgpu_vcn_ring_reset()) fails after calling
> > amdgpu_ring_reset_helper_begin() on a collateral ring with a non-NULL
> > ring_guilty_fence, this condition still calls
> > amdgpu_ring_reset_helper_begin() for ring !=3D guilty_ring and clears t=
hat
> > collateral ring's backup.
> >
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261126093417.=
192538-1-Jesse.Zhang@amd.com?part=3D2
