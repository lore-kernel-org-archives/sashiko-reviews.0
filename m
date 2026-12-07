Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685782;
	b=FDPcCBvnZKnfRHzr6EvY0dZgmtbC2qxg2gYOG7ZtYlC1r95VfUonC5K8XoCPeAYXPocq
	 vCVI3R6YEVpf3R2A+ToalG2Uh5pPq91C82vC4HDut1nLl9EWIjkRqdkI0cL9qL+h9HSn4
	 rf2yVzL9s0QBd5x3wpW4AdGQbU2otk+wSWIe6XiqfW1pItsLi+4003pMRgHmMpZP7uqQU
	 lBIF+X2F5/FN9sY9LPeP8URyu0LmeJ8xHnPpDCUbJK21AvJH203SfKUzEgrS3cXVE2CtH
	 MLwRUpibsOAu3hUw9rYOW2pl/CQRHA0TY6E3nSZZcMHVuJEeLm9X/gY4vtNKfXkHQ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685782;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QJcy/j4wL3go1PCaHpgqt9nUqkmgWZM3IqteImXV/vU=;
	b=WVyFvSSjAI54UBkw6876RAbjjXHO+eMQ8u54+WkQdHUTbmW7SXQIkP7JS8bkMiMOsx9A
	 P1nsbss2q3GYA3hvTTEjtZsHufsUz4iAGwzRv3pCokEci8FmKtKO8z+g/1Io6XYM4xHWt
	 KnIPftQnRjlvmoAxFwJiDNmE52yDDyn/8DgM+EbSycRjXol72Wz/6VFefm3BG4lWIe2/9
	 b6xETyqFoB8b9pYlFjYDmBY/8/ShSR/CiL9Fz5039shpvNLmg9dUgSRuyCUOepYaLU2W8
	 /t3L2eEMCWFuNKzxqvDMemgsFSpg8xEbmgy6LlmklEVikHlc/bfYDz7D252N3LKzZnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0M5yz48;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A83606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 23:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0M5yz48
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D23AA1F0093B
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 23:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685781;
	bh=QJcy/j4wL3go1PCaHpgqt9nUqkmgWZM3IqteImXV/vU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=F0M5yz48lhm7L/R5IMa+2vgXSEyn4jl7hPGstgNM7pDHqOXAo/WYQxyw2owwS0pAu
	 s3OqU4cVNlP2LgT3ZXE33XMIqdqWpLihdFdzud8IwQQcZb2//Uj2qlDPyxu050rbNI
	 6ulcY5hiVP+C19z9Mnkl7hcPaSYSWLMYXwYY0O+4scLc+RCCEOcBfhhwNSXHNjXAjU
	 yj6Htslh73Ks11q5Nu8mIoUO4A6NF/QR1vLrUtASzsy2YNYwIFPt7yLmh9yDeED+6h
	 bV6623FhxumndCJct1CEZgP+UJWmtBeIwAMir3pa4qOhWBvff+sKVHOakZISNyAFAA
	 6SbLOTEn+S/bA==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5336a72359so324259566b.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 15:23:01 -0800 (PST)
X-Gm-Message-State: APuU4Z/zk5W8tBZMzH11syqg/lY1qEcmI0GvokUi7s0nJvzbnSyN2XX/
	Ne5XnpaFxix6C+2fXK+o87+wNLgKWWrkm09IlEsQPlewEts5aL6RsgZ4U7GyiyjyJiDB1iXdkXX
	kV7eVm2bZ/yALSL/RgOv21L6p11L7u5M=
X-Received: by 2002:a17:907:e8f:b0:c31:8cfe:9a25 with SMTP id
 a640c23a62f3a-c52624e5516mr805198966b.9.1796685780781; Mon, 07 Dec 2026
 15:23:00 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207225442.1954184-1-yosry@kernel.org> <20261207225442.1954184-2-yosry@kernel.org>
 <sashiko-outbox-255370@kernel.org>
In-Reply-To: <sashiko-outbox-255370@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 7 Dec 2026 15:22:46 -0800
X-Gmail-Original-Message-ID: <CAO9r8zODv_eAeouzfTV352o=-VPF96gTb8aDJNVzGbyxjGZfSw@mail.gmail.com>
X-Gm-Features: Aa3M54rHStSBYaV4j9LHDtQ6SGPEDCaYWQavHTWbt6IncPXeaqkTyIg_adhOqu8
Message-ID: <CAO9r8zODv_eAeouzfTV352o=-VPF96gTb8aDJNVzGbyxjGZfSw@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] KVM: SVM: Always enable LBR virtualization for
 SEV-ES guests
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:19=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: SVM: stale deferred LBRV comments in SEV-ES and SNP VMSA
>   launch paths
> --
>
> commit 2e5495f86b8c8c2d62d27cf1449816bc3865eb21
> Author: Yosry Ahmed <yosry@kernel.org>
>
> KVM: SVM: Always enable LBR virtualization for SEV-ES guests
>
> This commit makes svm_need_lbr_virtualization() unconditionally return
> true for SEV-ES guests so that LBR virtualization is never disabled on
> MSR_IA32_DEBUGCTLMSR updates before guest_state_protected is set.
>
> Link: https://lore.kernel.org/kvm/sashiko-outbox-250898@kernel.org/
>
> > diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> > index 3a1ddd762d58f..2f59e61918316 100644
> > --- a/arch/x86/kvm/svm/svm.c
> > +++ b/arch/x86/kvm/svm/svm.c
> > @@ -883,6 +883,9 @@ static bool svm_need_lbr_virtualization(struct kvm_=
vcpu *vcpu)
> >  {
> >       struct vcpu_svm *svm =3D to_svm(vcpu);
> >
> > +     if (is_sev_es_guest(vcpu))
> > +             return true;
>
> [Severity: Low]
> Should the comments above svm_enable_lbrv() in __sev_launch_update_vmsa()
> and snp_launch_update_vmsa() in arch/x86/kvm/svm/sev.c also be updated?
>
> Both comments state that LBR virtualization is deferred until after
> guest_state_protected is set because KVM_SET_MSRS can toggle LBRV on
> MSR_IA32_DEBUGCTLMSR writes before then.  With this change, KVM_SET_MSRS
> can no longer disable LBRV for SEV-ES or SNP guests, making that stale.

I think more cleanups can be done in those paths now, maybe even move
LBRV enabling from that path, but I would much rather someone who
actually understands SEV look into this.
