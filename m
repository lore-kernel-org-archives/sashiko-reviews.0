Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778985;
	b=5e5anyaH0d7iA4P93SX5mQaFaqdbDMRiu7zYfPMhYp7GcQTUdl7WS2sckJiMbvH1tqdE
	 nnX1gXDuqBYAaHvuZpLPilpAg5BIV7TMd06dBJr7McgjEjj7807bg2QIuVzvlEi59obox
	 MkrVoWxXEy/GqyiEGihc5JCdKjAPKxZGkYbfugY7Ey5hyYltk0VMT3Uiwww3k9rhr73bs
	 dWse7qoyKXZ6MOEmytXg5vu6Lns2GhxaEloe+4Qnqefp6bT2vLPJjc5RHLvGC7dX3LGey
	 lrO6Y6fRT4bqNPa1nhNEDvUEgxSAwl1ZxtnAe04Nua3TBa7+LUWtSETtEZ+qRLhD+HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778985;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=J/weuvSXJVJL0M4Qd4DP4NqdQCWiOfk4fSDUN1rnu20=;
	b=OsHpKNFk0dTe4vYrtmXZneSWLS3y/1zt84hDwBWBErwi99rRKcXxyZcdHROmNyviQ6pJ
	 N1debf0E3emEnl8nccydQXG8yHVYlyP8EV9IJEoov3KE05T6n7raYYPzALbKnjuMvdnWp
	 C+IgrOnR8EUlSzRcahAdHvwpsL2+y0+IBR70zfL/J4E4HwS/gmnUSn6pEV1BY4Jgsdhzp
	 hil6Hv52a5AirbPD/CrIO2Q29ErXhFKow0Y2Ge6MCsoom99r1k9FetnY/ESNvhe2R8cb+
	 VZNefzsN5nf/lrBM7Blke249dL+BOroud/zWDo67tysZ5OGZ5bCl+cIXQqgkglMVG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6NtwJ1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D5B606A681
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 01:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6NtwJ1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75BA1F00A06
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 01:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778984;
	bh=J/weuvSXJVJL0M4Qd4DP4NqdQCWiOfk4fSDUN1rnu20=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z6NtwJ1zgKZxf/u4C79h4YLzglwzk4/2IUHlnrOnT5rSR5hFxh+XdRLv6zd9wO69w
	 mzUS2ZIAUa9E8nQioNcdXoERIFI7TXzSBBeYBSGGdjnpCpHa08LNszIgFysgpSs0Jo
	 61ZQRaKmWBKFtZ/Zi0BX7kGdXQqsQ0YNYv0YXloJrVk6pGcJFR01dQj50BJC7Hm1lf
	 Q49vVGG/EhFBIBb2AjwzvT4lo73vUYgh9VuYAh7uC/KFgtdY6+pMZCOy99IF4+BSdp
	 4Kk5JymkyPRHXdlyDPApcADr3yZLLPep7D243JZ1weRRCf7vTxZWZCNvvqduVFXIMB
	 JQdjB7Zq0/3Dg==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5198302d38so55827666b.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 17:16:24 -0800 (PST)
X-Gm-Message-State: APuU4Z+7SFfWBLlKaNtgTeSKS+Fea8UdK0hyDPcvr/jCkuJZ2sF6rwmk
	JNtqZ2u0a7QREW4BbK3aRz030FWln2nuBXI1R8b/L/XVNIds6+ETdFa4lsyxmbL+16Exrc50/mL
	mqTvZleUwExAXfl4+0MaG2axyGYRDGz0=
X-Received: by 2002:a17:906:d315:b0:c55:4b52:67ac with SMTP id
 a640c23a62f3a-c559661b7damr59397766b.42.1796778983771; Tue, 08 Dec 2026
 17:16:23 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-12-yosry@kernel.org>
 <sashiko-outbox-257772@kernel.org>
In-Reply-To: <sashiko-outbox-257772@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 17:16:11 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMCQf6kJO_nUP7YdHmFb+8sWryoo1HFaREQDpDpYEQptA@mail.gmail.com>
X-Gm-Features: Aa3M54prSB9CLvB8DNj86Tra5duFRr7IfAru2U86FwFkO8RTeiquHX9f4b-T3xc
Message-ID: <CAO9r8zMCQf6kJO_nUP7YdHmFb+8sWryoo1HFaREQDpDpYEQptA@mail.gmail.com>
Subject: Re: [PATCH v4 11/27] KVM: SVM: Only flush the fallback ASID when used
 by a different vCPU
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: SVM: unconditional cross-CPU cmpxchg on svm_data in
>   svm_vcpu_free()
> --
>
> commit 9c862ff899ccbf8005bd2bb186e30ec2580ffed3
> Author: Yosry Ahmed <yosry@kernel.org>
>
> KVM: SVM: Only flush the fallback ASID when used by a different vCPU
>
> This commit tracks the last vCPU that used fallback_asid per pCPU in
> struct svm_cpu_data so pre_svm_run() only flushes the fallback ASID when
> a different vCPU uses it, and clears the pointer in svm_vcpu_free().
>
> > diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> > index 8fbd05d101db5..90847188c1de9 100644
> > --- a/arch/x86/kvm/svm/svm.c
> > +++ b/arch/x86/kvm/svm/svm.c
>
> [ ... ]
>
> > @@ -1417,6 +1419,11 @@ static void svm_vcpu_free(struct kvm_vcpu *vcpu)
> >       svm_vcpu_free_msrpm(svm->msrpm);
> >
> >       free_asid(svm->asid);
> > +
> > +     for_each_possible_cpu(cpu) {
> > +             sd =3D per_cpu_ptr(&svm_data, cpu);
> > +             cmpxchg(&sd->fallback_asid_vcpu, vcpu, NULL);
> > +     }
> >  }
>
> [Severity: Medium]
> Can this unconditional cmpxchg() loop cause cross-CPU cacheline bouncing
> against hot VMRUN paths during VM teardown?
>
> On x86-64, cmpxchg() acquires exclusive ownership of each remote CPU's
> svm_data cacheline even when the comparison fails.  Tearing down a
> multi-vCPU VM therefore issues O(vCPUs * possible CPUs) remote RFOs even
> when fallback_asid was never used.
>
> Because fallback_asid_vcpu shares a cacheline in struct svm_cpu_data with
> save_area_pa (read in __svm_vcpu_run()), save_area, and sev_vmcbs, these
> remote writes invalidate svm_data out of the L1/L2 caches of active pCPUs
> running other guests.
>
> Checking READ_ONCE(sd->fallback_asid_vcpu) =3D=3D vcpu before cmpxchg() (=
or
> tracking whether the vCPU ever used fallback_asid to skip the loop) and
> keeping fallback_asid_vcpu out of the svm_data cacheline would avoid this=
.

I think this is fine, kvm_arch_vcpu_destroy() already has a similar
loop in the vCPU destruction path. This should be rare.
