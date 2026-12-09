Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778758;
	b=Ir5j62ShyzleH1/qqZAyGRa3nFpM0pwS7m302KIcZ8/64WySSRmcSL/DFp+0GOTxraXJ
	 u9I1yDMQuKnvdT4pjnlS70sr67DvwlH95lP6QcfSq7Zo97JKcvvxv1H6QVzgO5YxvB4uj
	 TWIVQTviSm5iugIJcJRADaIDzNrqiS/ZEHLuSz3pK5FEP7/1LH+MIAxWPN1YiklJZCfPx
	 b8ljbpQIrdlbSvEn+3tCbxJW970sJCSQPa85OdyGrtGqZIrC3ByT+bQ+sSySJxfwydYIU
	 tF3Ys4Blix4gAXUMFrhA7VlYxyg6ItGK5rHK7QZTobtBgjS7KI7LSCE6aHpljW5QwBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778758;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IaWRSueTSyaT7Eh5bSZ3ND/lnTvg+ku8SUy/w7su5d4=;
	b=PnDb/SuC8cMJ5felge2YXnN19xaBs8otlK4Uo5vJHRK15gK+V1zkIHrM2jyatQ0rxQn6
	 pwflwDVOI/DhIZZLM15xQz3mz7INwrsYnXkS/xticEEp05Es3QndTfXXaKkYwM1cV46PI
	 NuucgfwrwzVVAl99lgpIK5au6+CVgKHwrXMMl8oSjINCkUD+P5R17tnaw/Z1f5YMbgXlP
	 Us1gGn87PwoY7tPEvtQPcUUZdUR1u7gSBr5k+7WppSrFbJEciCO9a7o/7uTgO5sLlYjKo
	 eEqOBpcKouT6RtWkQcKx33K4L9klIthmUKBouX42Z68QDqy40FeNceTAbvalMX2CTlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsQuo8lL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03622606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 01:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsQuo8lL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84FBC1F00936
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 01:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778757;
	bh=IaWRSueTSyaT7Eh5bSZ3ND/lnTvg+ku8SUy/w7su5d4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PsQuo8lLs/K1KCeD9haGWbrG+kGigZfzzEO5lT+0RUyeQ9bp7tWB/CtMIv+gQwFoS
	 CCBIzwlaDsPFyxxB8a98UXLLP1g7l08MXCTZipI3z1W22UtXyfkis2blNeM24KfV4E
	 +omdLFjfsABoFoW/i94vYL2SzOJmETPXalJQ+vVaFo2TquYpENHg8Kk9p/5fkC7wmi
	 ZWpCIiTLiZhfbyI9ahX77MFB5qSUAaKNsBwTtVotWGScpxtLjRQ0apqyhknMqUMU0W
	 /KZdyQ0eNOM7tLmRjio51RhTfqP421QiV0hS5kS5bprcOj3Io5fP2i0m6w7CcxzroE
	 Zx5mRgrjYv94g==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5545be03b2so44638866b.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 17:12:37 -0800 (PST)
X-Gm-Message-State: APuU4Z8X40C2XtKPn40zY418XWHUdGAy0go3RxhATVF/YhyZ/6/kF5Bz
	6xBymjKVZFESSJj70QF299pUca7PbV17EAkDS2HxS75BSpsV5jC5qTA66ulhM3PCZfhxJwvYkLS
	4lfDIcO/LFshKXwv9TQwHUH/a+0y9izA=
X-Received: by 2002:a17:907:9305:b0:c55:4409:71b8 with SMTP id
 a640c23a62f3a-c5596137d0emr102395666b.20.1796778756465; Tue, 08 Dec 2026
 17:12:36 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-4-yosry@kernel.org>
 <sashiko-outbox-257762@kernel.org>
In-Reply-To: <sashiko-outbox-257762@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 17:12:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMA5dtuVC+eYd49m+F1dnJQ9i7hGTQ3n4wyKQvbBKQWVQ@mail.gmail.com>
X-Gm-Features: Aa3M54pFmnBurESOA7I8i8KazF1Ro9VAkSGs0C-DmmMA86surrKLTF9SGPsRMiM
Message-ID: <CAO9r8zMA5dtuVC+eYd49m+F1dnJQ9i7hGTQ3n4wyKQvbBKQWVQ@mail.gmail.com>
Subject: Re: [PATCH v4 03/27] KVM: VMX: Generalize VPID allocation to be vendor-neutral
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:11=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] kvm: vmx: tlb_tags.bitmap leaked on tdx_hardware_setup()
>   failure
> - [Medium] KVM: VMX: vt_hardware_setup() leaks tlb_tags.bitmap on TDX
>   setup error
> --
>
> commit 0c5a8c3adbd32fd27029abad590b2ca0d1736096
> Author: Yosry Ahmed <yosry@kernel.org>
>
> KVM: VMX: Generalize VPID allocation to be vendor-neutral
>
> This commit moves VMX's VPID allocator into common x86 MMU code as a
> dynamically allocated TLB tags allocator, initialized and torn down
> during vmx_hardware_setup() and vmx_hardware_unsetup().
>
> > diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> > index 47608d6f015a0..844e75b95cdd0 100644
> > --- a/arch/x86/kvm/vmx/vmx.c
> > +++ b/arch/x86/kvm/vmx/vmx.c
>
> [ ... ]
>
> > @@ -8760,6 +8732,10 @@ __init int vmx_hardware_setup(void)
> >
> >       vmx_set_cpu_caps();
> >
> > +     r =3D init_vpids();
> > +     if (r)
> > +             return r;
> > +
> >       /*
> >        * Configure nested capabilities after core CPU capabilities so t=
hat
> >        * nested support can be conditional on base support, e.g. so tha=
t KVM
> > @@ -8767,8 +8743,10 @@ __init int vmx_hardware_setup(void)
> >        */
> >       if (nested) {
> >               r =3D nested_vmx_hardware_setup(kvm_vmx_exit_handlers);
> > -             if (r)
> > +             if (r) {
> > +                     destroy_vpids();
> >                       return r;
> > +             }
> >       }
> >       vmx_nested_ops.enabled =3D nested;
>
> [Severity: Medium]
> Can this leak tlb_tags.bitmap when tdx_hardware_setup() fails?
>
> When CONFIG_KVM_INTEL_TDX and enable_tdx are set, vt_hardware_setup()
> calls tdx_hardware_setup() after vmx_hardware_setup() succeeds, without
> calling vmx_hardware_unsetup() on error:
>
> arch/x86/kvm/vmx/main.c:vt_hardware_setup() {
>         ret =3D vmx_hardware_setup();
>         if (ret)
>                 return ret;
>
>         return enable_tdx ? tdx_hardware_setup() : 0;
> }
>
> On a non-ENODEV error from tdx_hardware_setup(), kvm_x86_vendor_init()
> skips hardware_unsetup() and kvm_mmu_vendor_module_exit() does not call
> kvm_destroy_tlb_tags().  This leaks the 8 KiB bitmap and leaves stale
> tlb_tags state in kvm.ko across subsequent vendor module loads.
>
> Calling vmx_hardware_unsetup() when tdx_hardware_setup() fails in
> vt_hardware_setup() would fix this and also unwind the pre-existing
> nested_vmx_hardware_setup() and posted-interrupt wakeup handler setup.

This is a pre-existing issue, as mentioned in previous versions.
