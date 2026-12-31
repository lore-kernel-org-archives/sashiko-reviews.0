Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798739740;
	b=agA0XnRAttBAq/yisPD7H9EbTDk6kNBJuzXA8Eht78zn9AQ8SRK18mGAWCmePoF/UWCU
	 fgyMUfE6YfRKp404gJozkkHY9l/ydSGsGg7amgNBks5z3W357Ao53M8Aq1uIPSuZZdUOY
	 Hsw7nLeHPFQhKbUAfU1lT4Mk5rG+4/DQoWrAICz92Y2aTGl/SVteYGi8F94Y0D9weyrxj
	 /tMntwiW+r/WNsznkLUIrc4sooBfPcsL3Vy+6zon+SBsBDOYLxBHXrzEPBDaPx9igO9i4
	 CSinEl/gTMr2jJue09QQW6zEKbqwPgmCiNuDE9WQKX0naU1fgKALarK7irBozm3JvzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5/uu272YW7Q5Ht4w9N8upiEjxf9A25zkNl6tGakiLJE=;
	b=CbiQkre14scZOmype8MOtkQbc+Es3eGo5XjyDSM8ThVe7nR3it/3qcf8kjhmCSiAy3S2
	 klprzU6x9Dzok4iSfcEFjiQXJnBtYqDbrGbbCVhInUJFL6V91b7ysikttmEJQrL5lGKXP
	 VIEnJ9q5CYeSy2zeSE/N28gBu6XZQMOAu32sE4OjJGDv/VyCyzx0tYvnwzncib0Wd2VlU
	 EFaxBbS8w0jsO9r17AJA0DPgW6aZvjRY3Ocarc+WOrAwq3rnX4lfbnE0VBdDq8Wd+CKTk
	 UJXE/P+r0WCXDJgJ0IyDyfTpGyAZ+gtplPMrkTlRbwBXpZxWp9PQFV4rGwHbqkJzJRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvERcwdS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61D5606A68C
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 17:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61D5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvERcwdS
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-681dae74a85so3069930d50.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 09:55:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798739739; cv=none;
        d=google.com; s=arc-20260327;
        b=VVocFakFxfcNMapI/zpaxNGd6LsIDJuX5pSTqzuu5P18lXaJSIn1iJn6oSb4eUaP5s
         do1/frB5wt/UUGeO8nFXHvMvUwnPp5+Y0UqC7Up5bj2tLP8MQypUwHTDoD9gzClzMX6N
         EibwTtTzgzfpoozbxswshAeHU9vhD6zWHixb02QNk1gb4U0DfLhYPxzsIdNoOmJzMrZl
         CQamhhObFfFO0aCx40sWgJcYPVOxd3LwqnO/YPXt83Ysn9sDbyFX4m3D0+jJKN9bhNd0
         Pvm8MXJdU9aVodYUJ7Xgzx2Vl3zL+h+5QwZJxMW3nO9EphVuXDC9Lgl7B65lJ+Vhe9+k
         IFwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5/uu272YW7Q5Ht4w9N8upiEjxf9A25zkNl6tGakiLJE=;
        fh=U9sbnOujrylAxOTlyl0me+82vmdUsvh/3ve2+WmdWhY=;
        b=GGE4PmDVKu79up7g2bpLTx/qr6InmuSvU71xdHHup0NvmhXsyAt3cwx56lX0rxY5mE
         46yEiz2VAv7cHzUSKRmTdksnalpXD+cRGzbY3giQhGQ3MsOKxIPa39hsEnRlBRP5GaP0
         Eu+sfwgD1h3J0ihnknRSO+/wCWFggap2BY4veSaMwn63iDfnBGUU6W2JtMsZohUMW+PI
         5ZcSn2xHMCR5ZghXJQ2XCAd1+jgvS0rNPTTKGyUoQEaKdMb+W9z1isgEHuuMDCOliMd2
         PXYCZtXyjfYrdDV70A69Fr716EcNtnvpjLab6cQQsw4uU+Y+U8xnVk2toO3wDIZi/auJ
         Dd5Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739739; x=1799344539; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5/uu272YW7Q5Ht4w9N8upiEjxf9A25zkNl6tGakiLJE=;
        b=XvERcwdSnS0slmcqXXn1R1CiZqFIPCaG68vKrhu5gOBzDNaRRzfc3kP5d1drgRSTSw
         RMNdqbyFCd5bt/Np02UZ9C7bOJzGWw2XbZ+JXUB4RbtOCRwIqlStEhvIPz48MnFNHdIV
         K+9CoiQntEzpbysLo7cQmOfKd/goZTHsLb4TVloooJvrPj2HEARHJg+7EbbXw2/Fiz2V
         VU0wjz1gYwjNyTd+kKLbmkhOe9SeCZs0AhgsrazqnixXqjHMmpmy80rBldxcMB0PLSEr
         DPFBMOK/vussZu5c/luPkojavUx/bQIFHwFbS//IPkvF/DAKlK2I3cofs1+Esy0d8qQQ
         s8Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739739; x=1799344539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5/uu272YW7Q5Ht4w9N8upiEjxf9A25zkNl6tGakiLJE=;
        b=Vcd5GzjRmILJjotNXfxjLICiALFDFDTKOlRxKwFQ3WTVhQ4CHV4wlo52OjMAnfZ6wr
         XEX4xedf+Kt/GdFbPRaYENyVQO2gCz+XyXaGqPgGa53Weo2deSCMOXoiL4cz/eA1X3em
         xiEqto9bmhtp+upHJIiXZSj5ubZkcLn1svKPmgSegRUoPoBzg5LTRWvc1Vq/ilD8tjx2
         ouldh/Whz5fTcuz8JDmfTrVhzA+L805VlczzRSTSfgr7wNVouTZwve0/lwXbRBLGiM8P
         E7+rpYsMu+mc8p5zex/v4PNc2e/pO2dsJGzoIDJ2xLc8kLgaWYQ7/lTrw54cOUUBGMwk
         tyaw==
X-Gm-Message-State: AB4q+uH5yRSspXJz35vbgi/ga1+u9quGiKHMTmQ60JHK+4uBBznJqHTd
	izZlIEHXcBAgX7cihN4FboHpF89OjnSsiAczs0ygbyv83BDpqjE9o+Ppmp8qnFfGqNGeXfwYj4v
	Lb0oK/7DdJqXooLM1fkX5mREkWS04QZOVnTpJmkLwJDLt
X-Gm-Gg: AZFdTZduQXyY9EGCr0eYaLi3WDDJ2dlELv2vyVTKamTVhkC0Hj5z0/M4iaTfW+jguQW
	2Qe6OHk1ifoOs7EjKAqHTlnF5le3Lj6mcRaMdAq55ubT1wLH1mznNdyzBQgN4sLMsOEiIbaeF2+
	eQTv0bvXsq8NhM6xjTgipNtAp9VXx2k2lgidXXfytb0uHg3Xs6bThq+476Au6NjoK7Rnq4LRHxQ
	prOBQybRCcj2ozHUcun1W9Wvn8dbvCgHGrneh0o494QNNpyZIowaYLTt2uG7q34bHn3kyMSc+qV
	uPWV1asKMGBvrWyeS3B8LJzJFByHVSdsNZVT5rPVWD3NuHIqeFeddiPSq+LqTMZ14kqfG1GtVr4
	5Ey2jVGisvtRqh8+gwwAtoHRmVYU9lcz2kHfd9bvBKVdcSLJKr7kHbG8=
X-Received: by 2002:a05:690e:4006:b0:681:f9b0:30c7 with SMTP id
 956f58d0204a3-6820eb72bc5mr10525330d50.65.1798739738779; Thu, 31 Dec 2026
 09:55:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230-kvm-pae-root-v1-1-ryingp@gmail.com> <sashiko-outbox-293609@kernel.org>
In-Reply-To: <sashiko-outbox-293609@kernel.org>
From: "R. A. Yin" <ryingp@gmail.com>
Date: Thu, 31 Dec 2026 09:55:26 -0800
X-Gm-Features: Aa3M54qmIWLEMg3rVabGxHpwmA7Btr5Rk4NLxO0Ze8tODbUtyxDJnBP7K_cXF4E
Message-ID: <CAJZZNz17XrC2VBvCszV3pde+TGYn5Rr+Vjx7a25TRUxk0jZZBA@mail.gmail.com>
Subject: Re: [PATCH] KVM: x86/mmu: Don't reuse a root if the new MMU context
 needs PAE roots
To: sashiko-reviews@lists.linux.dev
Cc: x86@kernel.org, kvm@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 9:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: x86/mmu: inaccurate comment on 32-bit nested NPT root role
> --
>
> commit 6dcecf5ec029d241552639446f9af72b1d8846dd
> Author: R. A. Yin <ryingp@gmail.com>
>
> KVM: x86/mmu: Don't reuse a root if the new MMU context needs PAE roots
>
> This commit updates fast_pgd_switch() to free the current root and skip
> searching cached roots when the new MMU context needs a special root
> (PAE or 32-bit paging), preventing a 4-level nested NPT root from being
> reused for a PAE L1 without allocating pae_root.
>
> > diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> > index a0d608e3fceb1..a45651e04dfa5 100644
> > --- a/arch/x86/kvm/mmu/mmu.c
> > +++ b/arch/x86/kvm/mmu/mmu.c
> > @@ -5339,13 +5339,23 @@ static bool cached_root_find_without_current(st=
ruct kvm *kvm, struct kvm_mmu *mm
> >  static bool fast_pgd_switch(struct kvm *kvm, struct kvm_mmu *mmu,
> >                           gpa_t new_pgd, union kvm_mmu_page_role new_ro=
le)
> >  {
> > +     bool special_root =3D !new_role.direct &&
> > +                         mmu->w->cpu_role.base.level < PT64_ROOT_4LEVE=
L;
> > +
> >       /*
> >        * Limit reuse to 64-bit hosts+VMs without "special" roots in ord=
er to
> > -      * avoid having to deal with PDPTEs and other complexities.
> > +      * avoid having to deal with PDPTEs and other complexities.  Chec=
k both
> > +      * the current root and the new MMU context, as the root role is =
the
> > +      * same for nested NPT with 4-level and with PAE (or 32-bit) NPTs=
, i.e.
> > +      * can't be used to detect that a special root is needed.
> >        */
>
> [Severity: Low]
> Is the comment accurate about 32-bit nested NPT having the same root
> role as 4-level nested NPT?
>
> kvm_calc_cpu_role() sets role.base.has_4_byte_gpte =3D !____is_cr4_pae(re=
gs),
> which kvm_init_shadow_npt_mmu() copies into root_role.  Only
> root_role.level is shared across 4-level, PAE, and 32-bit nested NPT;
> 32-bit nested NPT has has_4_byte_gpte set, so its full root_role differs
> from 4-level and PAE nested NPT.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-kvm-pae-=
root-v1-1-ryingp@gmail.com?part=3D1

The review is right, the comment is wrong about 32-bit nested NPT because
its root role has has_4_byte_gpte set.

It is also not exact for 4-level NPT.  On a host with 5-level paging, a
4-level L1 has passthrough set in the root role, and it is the 5-level L1
that has the same root role as a PAE L1.

The code does not depend on this, as it checks the level in cpu_role.  I
will correct the comment and the changelog in v2:

  * Limit reuse to 64-bit hosts+VMs without "special" roots in order to
  * avoid having to deal with PDPTEs and other complexities.  Check both
  * the current root and the new MMU context, as the root role can't be
  * used to detect that a special root is needed, e.g. it can be the same
  * for nested NPT with 64-bit and with PAE NPTs.

I will wait for other comments before sending it.

This reply was prepared with the help of an AI (Claude).

R. A. Yin
