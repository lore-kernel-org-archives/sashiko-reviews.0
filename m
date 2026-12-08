Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689336;
	b=uOfdWBMMozXqzTfWwP8rg6+IE3wVVdE23ithEY4huHS1kxTQuGpLlNQuPOk+Iu+Fg7KO
	 xl4NJ/bb8W/HEQeBETjQCuqb07OszfgWDz4GR0B41WiYib7P75vxqDP6RNwL6JfLvn56L
	 NmynjL7ElW6Z4NtNRg6bEcxVYkZEzCW/dVwmtaVJ1FQ2jyZ8gR6jLimm4uaWsUpizrkYR
	 7miScPJrK/XRs7fBKJW0dEGsRe+AvdwWZEtx2ZFFBT7o5LOzOzuhy54L+5PaJSHfH5bT2
	 GlNLrePb+orR5z6XcUnEDIlEleW0zl0VdXV0G3gT5m/ykV2AaTvl0is3Qf+XRkpZ9cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vDQl3DPyFsUCdp29NDyrf3jwAjJGMcD1SphSkctuPlY=;
	b=JEwOZsKRbSzkV8nL0eVcXOmxY4nAovkLf1gKTByc7bDlc3UUF+UpFXvsqMz7jBByFFHX
	 47+NymRGl+hCLo0GhDcRMrn6OUsUA3RyyaAFlFPBiY+I4cz6qgAH/20kgkuruNBSvHl8j
	 madr1Uprqz8ZpIf784lut7ao4a6d4MU3DCp7f8xwR59wIqSUW3BFUr6pV6vOBrZ1W1b4h
	 vBmJ6iGc1dHVCL+xjijuknBRRtF47qi2QyKdmHk9UyDFrdX3ApCkYyU7cYSnM17IKenBT
	 prc9CAlyts1yOVCz1+JYLKdkG6eekqzwSJfQUlghhjXoMGPA1nylGqA7lVbH90fL56Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oqj/kRdl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15251606A338
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 00:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15251606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oqj/kRdl
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5572edd73cso79688766b.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 16:22:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796689334; cv=none;
        d=google.com; s=arc-20260327;
        b=k9hq2W8j3dmv+p8vGFff9NNOejMXbP3kDnP50lPJRZCIfNTvs5s6k6Z/D3Fw4Utgg0
         f4zVgMksAmfFM6hb5VbDg5e1C3QLOe5ecPvwIyrJpX0MleoGCo5rwlZ/aebpUf7GPH87
         H/BeoXwr9t3V+olYCqpq8fFqASWARamVRmkxjYCn0d0lZvJSKZnIBB0diuOqvYB5V23z
         d9HrcxSqk9bLZxhMNZ9E/+dPs8OaCtJKuZ+/WkUqu+3lz0GTKs1T3V3nEJG9Ijj+Ob5X
         VhEMPVny9fPOdMYEeSMHv1UGOXqQ6mLiccR7fO5SOzfEvqFLfIoS/yaZf4Q6QajB6alc
         2Heg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vDQl3DPyFsUCdp29NDyrf3jwAjJGMcD1SphSkctuPlY=;
        fh=qpwZeMbmjtuqzm6oN21ZZORC306X5Ft3GNHvn2HC3gg=;
        b=AvxCvVLN14P4gjOdZOx4Vkoozv0RKouwCXw/4fyc+hr5vjrHCzxjtN4j3UFXMRG48s
         ayseYwpaImNGi0FABXGrnThCqoalHWfGMepydkz1lXzdOy2QIIv52JoK0h5Lbed5Sba+
         1jQYCKe2puFspCu2HPlxQTVhf4LiUCQnAqkODMpXbq5oPASNSvQHDloPbsJ/ImhRrv6V
         FnzzuM4sa86vPyPllSsvarYZx0vhGkzIjEXA07XCKOk5pMbuP6/hLt1vxBeAoJVR50k7
         Kh1hff22vZmZvc197bHMSSxp3RBA2f7rRNizFjoRC4WdMgKBwYNW6lXBxR0CmUpe5fH3
         5eaw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689334; x=1797294134; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vDQl3DPyFsUCdp29NDyrf3jwAjJGMcD1SphSkctuPlY=;
        b=oqj/kRdlcWnhSfWwsex+96oBxtpxiPAhaPTsIkh/uatj/fSl/yYok1yX8FCjKiwC2T
         gXKmRAyN/PB9UghMUDh6QCvoqPH39oNwY3RgSGllOOVBcoZx2DqA3SE7CH3d80DWVjCp
         /uCbKn1YdPTAcMTKP60R/kMFBxcoE4WZwKdk/CGv8Rb4JDa76w/3pT/90UwVKMFI2v5j
         IUHuyMDALD3CAKGknA4U+8UhJrjAFAM4zSj7vmawvgPr7+7f6NbQK6IFy8d9Jool2/4Q
         vDV0ZS/DhRmPAV18TAWGe+oqzJe2IA2h8YPsJhTUf3SRT0ERX1UvvsB+a65zy0j2l2ch
         J9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689334; x=1797294134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDQl3DPyFsUCdp29NDyrf3jwAjJGMcD1SphSkctuPlY=;
        b=Hv4wVx2B6lA2tCTsivrCLU3HLvTXSG1v1Mzn3zKJv9jaY4G4uwPnv6BqqoURWoH3xQ
         Z/daoA7bVX/IMI6mr+44n1e29rLdSe3zMO62Y02g33w1ozWQRvdqbbjHHfYiBrhzK+eh
         +9nEX/pVkzkaEr6l+mf0SbegPm3rMbJXPCEFzrYiCr8MtBitvozZqZZUM2ccXMX1HGeV
         j/cSNE9vFOnsMRMkHLCv64Yq1ijgvQwC2pOSAeHKXZocqgfjs+crxBRpMxlZum3rmVCp
         7DcnyHUt42Hwg8LtT5YAoxo2+UqFEKSvPSnn4Q5GKEHSxIQWnX7m2RGa/WYlq1O7UeI9
         qkag==
X-Gm-Message-State: APuU4Z8QZe9use7FNM6w4X6FVpNLKbqJKA/CzgxFljDPDo+5V1kA7EUb
	ultERpfOvYV7MYt32l+RfQOenTq79YrjSl4/RnBku41ursgATVpbUEnwDZ8Nh7t/S4iw5Kf0dBR
	FYYWkoPEkzk2WoPrfJDYaDxDFjSUktev4xJFI6Ij6GsrgyAAVZTWNli93
X-Gm-Gg: AZFdTZfgG2fDQ2g/tpw060mbvxVoaOPl/PoNOjMCwghBBx1Fi0KzOMi4YHCuG+oC+m+
	bDhRfHxW1Xudj4wnSGE85Gh5dfZXbEHvhRJTi8FY7Wnv9D9DqfQl+XNM5H3hbQEIGfE851MJiDj
	KlxLgMDlY8xErbt/eQUsMnXjoyO5thLra3WX42xJDhMPB43+Y76mJDRy4dZWWU8fDOktb2D1rgY
	vhxvvBogL8r5EZ1QTcXD2gMv75fjdOjazaKG+IdqYmaiwirc0czqpqF0dVn9NCDD/6ELhMlQusf
	jSNz9uorpMr2GRC6varWqXpW2hfOQRl1S/hEL9UGJIyPKyA+sgztMyxq38PQuAR6miwmCXVoEDW
	ng0DSXts1rTCU47YTDyBTj+jm2cWjHvN79VutToska0oThfqVaJHFsJRIl+PfSzjhueHXwJGLer
	j4XBslvNMXkhNVJfdri3nK7XxW4NkJ6s6ajGiK3EskToUIRyi2A8lcoQKRqldsmd4whdFFxZALW
	NBqE5ZHVTG3LxaLX8eRQJEBmVHP9bJs
X-Received: by 2002:a17:907:9403:b0:c25:afb6:2d91 with SMTP id
 a640c23a62f3a-c5261b39fbdmr793911566b.2.1796689333950; Mon, 07 Dec 2026
 16:22:13 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208001008.76958-1-seanjc@google.com> <sashiko-outbox-255455@kernel.org>
In-Reply-To: <sashiko-outbox-255455@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Mon, 7 Dec 2026 19:21:37 -0500
X-Gm-Features: Aa3M54rvuTjtaKwpZKTE9KMztpYF5QOGI4Cun3OK4HEJzO_ApbHBo_U9cqixBdk
Message-ID: <CADrL8HVYPgokEzo-XZwC-hSqvwJbipKXAOBdAXptd3uaQHrV8A@mail.gmail.com>
Subject: Re: [PATCH] KVM: VMX: Don't WARN if APIC access page isn't backed by
 a refcounted page
To: sashiko-reviews@lists.linux.dev
Cc: Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:17=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] KVM: VMX: inverted refcounted_page check leaks page reference
> - [Low] KVM: VMX: dangling comment reference in
>   vmx_set_apic_access_page_addr()
> --
>
> commit 521560f0d959539f355289a1c991fd0a2c801dd6
> Author: Sean Christopherson <seanjc@google.com>
>
> KVM: VMX: Don't WARN if APIC access page isn't backed by a refcounted pag=
e
>
> This commit removes the WARN_ON_ONCE() in vmx_set_apic_access_page_addr()
> when the APIC access page is not backed by a refcounted page, and updates
> the accompanying comment.
>
> > diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> > index af52568b551b9..63c96e6e372e8 100644
> > --- a/arch/x86/kvm/vmx/vmx.c
> > +++ b/arch/x86/kvm/vmx/vmx.c
> > @@ -6953,10 +6953,10 @@ void vmx_set_apic_access_page_addr(struct kvm_v=
cpu *vcpu)
> >       /*
> >        * Do not pin the APIC access page in memory so that it can be fr=
eely
> >        * migrated, the MMU notifier will call us again if it is migrate=
d or
> > -      * swapped out.  KVM backs the memslot with anonymous memory, the=
 pfn
> > -      * should always point at a refcounted page (if the pfn is valid)=
.
> > +      * swapped out.  As above, userspace can muck with the VMA; don't=
 WARN
> > +      * if the pfn doesn't point at a refcounted page.
> >        */
>
> [Severity: Low]
> Does "As above" refer to a comment that is not present in this tree?  Com=
mit
> 65af5b974fee ("KVM: VMX: Re-pend KVM_REQ_APIC_PAGE_RELOAD if getting back=
ing
> pfn fails") is not an ancestor here, so the preceding comment in
> vmx_set_apic_access_page_addr() does not mention userspace modifying the =
VMA.
>
> > -     if (!WARN_ON_ONCE(!refcounted_page))
> > +     if (!refcounted_page)
> >               kvm_release_page_clean(refcounted_page);
>
> [Severity: High]
> Isn't this condition inverted, leaking the page reference on every reload=
?
>
> When refcounted_page is non-NULL, !refcounted_page is false so
> kvm_release_page_clean() is skipped and the GUP reference acquired by
> __kvm_faultin_pfn() is permanently leaked, pinning the page in memory.  A
> guest can also trigger this repeatedly by toggling MSR_IA32_APICBASE.
>
> Since kvm_release_page_clean() already checks for NULL, it can be called
> unconditionally.

:( d'oh. Consider my Reviewed-by to be on the version of this patch
that reads `if (refcounted_page)`.
