Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797526642;
	b=rzUfaNPLwNXJ+wZKPaftwtFKcCy2uvIVI4VPhwjQOKs/wbn7Bu3v2Vsa0BK6jRaBIhRV
	 iVMnFS147Ax3cIQnlsTOa4yTqIfwshTV7PC+OJ0uvB19N5xnHoAQUwJ40mX7J8JH+uSAN
	 LGfIeXmZZnpwJ1iLUThN8ORSGC09Y6sxarVP/7Fh8+z6yd1gQK5dcLZoEmxjjFLAD0m3N
	 DeOL65X38QMxhPIUELxC5HKNV7Z7h7ICAFXsL5n6C3bEMm5NJn0vPE7CjvVN3WUl61000
	 aueeZQ3NQSwH/yEwzEwlBYGdKFEdd2FGKQK8PR8cSLNdIWSK1eUIDiCYqAPZrRPIVzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=LbFkrWgEOu3lFd1TcEAoYTJmqw0NL6GQADSFaim7PGU=;
	b=TU/t7luM/QUWbSw8KI2vjAw9AOL7Hw6K/azg7MS47xlGSAAwzBZBfjGvJNJnPWQWULNM
	 bFqlg1MnglVs1k2jkrDy1l6zRig7zZJI+DQJYluFd7iY/pU72vFy0t7GMvH9x7THLgkUJ
	 Nc9O1O0/JKIXSBhCQXHWMszCbk0+DMbz/MnBjnjF82/a1k6K0hqIBQsJ4L1UHlfYpddDQ
	 PWHxhzMJ2FJq8fk3/AP7GZHZZ4N/GosrjsaUt1o93O/wrXbewtKYNtvT/jOtZvxnaUffg
	 kby1FPTBCmwjkViQvZJaU7e2iJ9MfaY/kmOsQ7F+LIgpXRA8YGsAcvL/lvELuKaoVCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdZRXbjJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0359606A33E
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 16:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0359606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdZRXbjJ
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55df91cf1e0so30951cf.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:57:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797526639; cv=none;
        d=google.com; s=arc-20260327;
        b=JjkWa+0VdW+n9lU1qrq6aKJfWsOfGyspFXRI2CJWYyZtQo/dsYQ2V2GjAZXYbM6LIr
         UAT9rE34AJHLQKi/cIJ0gT4ADUzHtr0Eh1nHis7o+txr2Aw4BEwDu8LCsOuTh1/zjMFF
         8k39DZobpemx6bvDMxX9W3Yn2/qJMHGBVMoY6YFxkcGhCzt3sGRQ9vSQeRsZ7uJJoW/j
         E7aNpOv/jw1BrNjeQ8rTtcblTrd33vBvRLdDBfBqbdDaYojpDDSgHYT1YaF2NfFBU6vT
         9Zvxu9NAl3Gt+bnQ1EDNFXbPnenzeCutQi95d3OqZDvOxbb1v9FTggvGqN6QBFhUbhTV
         M3Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LbFkrWgEOu3lFd1TcEAoYTJmqw0NL6GQADSFaim7PGU=;
        fh=fItrUtV5UsY1KSNx1ZNnzv3miYMbODbRRQWQ18AP5Zc=;
        b=i0QbdCoICNZiLTQiUbWGlMd5WTxfOhxLQXb0fRJIKYi7Si3Mm8z+/i3ZAKWTPyXA2I
         H4f5dQL3xKknEsKaqLjQoYekCEmAYMKy4WFuqQOzau9900bNpRXOHtM+yt8z1ghTu4qG
         l7+rlrGyhDgW4GRy0hGkESdNNul/7JFHrOC4odx1DgNqeVqUBQxAw1Z8gdujIfH930Ku
         4nkunzuk3QZ3eVikfKtk4RfNpH/gtLnh+LStbrE+aI2FvN4UkVSDjJm2F2MHNCfN4Jwl
         9zJ3AKhrWTQqYW1e3D7RwmBHkc1EmVFXT/YHhudeBcop7H+Gp39wUaTqH2emrChMYMEr
         oVzQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526639; x=1798131439; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LbFkrWgEOu3lFd1TcEAoYTJmqw0NL6GQADSFaim7PGU=;
        b=JdZRXbjJxsbJFC4oXRvDsPUCDZcG5cSH5URV73ZC6v2ovlovV6UDfY/YxPU6Z8qv2W
         9+P5NTqArxjPHrEibakP8ZK7ea4kYXkS9HjnOiTQv/KvCCQNwyiAHIbXzsJHLE+PxXvA
         SghcnPzTMhU2jUUVdbuqQsYb/p2LU8pp6uWesGKkoDRd3MGydPUGj4sIuJHEpLph+zFr
         KnXHrn93Qu4ysZLmKD72JiY8N9c/QLVWWf928vnNS6z0JSjNq4DWLaJU0Sk9SHz65a6e
         NBorKxIsqBGPLErNBf3JqjMMkUT+ZENTaJgLiUZvMZoTo29OrzX8fktKhivkrGs7LrHc
         hX5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526639; x=1798131439;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LbFkrWgEOu3lFd1TcEAoYTJmqw0NL6GQADSFaim7PGU=;
        b=CCCCH2G4dINtAlvrtBWALtlR4WBS54dyPk/rNjmIxWC9awEcPC/hlz45YH4JDlYen4
         WyOQ3++79Zw2g32GBPKplYcowCSYZcKJfk62BLaLG5xTW4yPPE5g5IlvK/e8ictCRcaX
         XdhKbeymKpebk4ZqDXPym+uLN98eLVLr6gdbZ5i89cE+Vm5MJbQfIHnXzvWY9cVsX4HP
         Jgsi2mraDtXKqN6bjIbgja7VkPr8TgFkJ3Mqgb+0qYnR2MsSfOZGgmOuJrymdaFXRI/k
         /94Wjor8gkckLKL5qEk9eJDrkldYmFLl1efOOpyvSVwlvLkthBfAoq0LXsxLUEHLHEvI
         QMbw==
X-Gm-Message-State: AB4q+uGF96C4PCYBnzTISeymXy2m0dIw6x0Rfx7dtnug+kzDL4U/jDcl
	I/JjGYgcY2eQj32A3Q7ZuU9R9GkHAaGmuDg8Rdj3GhuMAanxhEJYQsfTpSm6wH/OMYqpivAuCoa
	SngBmADZpbfcT28r0CFtBdLYvmG3hgnvI56au6OsHJ7lZSCxOJMCSeb+f
X-Gm-Gg: AZFdTZdIvrh9J8xsCbf4KPdvc47ht9PYKFZo/QWa4KWiuBsdZbZrw4BntcrhVKOXLMh
	R6x16YFv1rIbaErBHsAKlRT4BptOjpLAOMwdau0v11TzarbD8T6xfnqpeDqmlzr8/4uTf6dkXuQ
	xtnUj04ZbeKfZ/WiStNqDPrE+Z4SNPQympYkNgqSJ7YdyRa7XEtuoVKb3YcO683GThHQuVtPmwZ
	wQZKhW0zpasTOe3c2/uPbc1RYeAKHnrE2dfoQg4EM6DPjUfXJmGyo0netwpDzu3CVd91tTHQDNc
	O1zwdTh5OxuSjoiRXF+Dc9h9/bF5xcmX0HWoLba82VfBgdXiOmknRVzIVIq/yQtV7UJEBAXR0VK
	QfKEzp9G/uXcnjhH1wpaz2VyGoq/ZZKeR2j+KVintT4BumAYzw5JLCdk/89z1wjxh8NLHEllMVr
	I9FrBiw1FV5AJXmvxSx5OYt7VCWHm29ATAv2lkVmc3nEqhHiR74WhMvdt77/xfo06EL7/2QcGam
	fw=
X-Received: by 2002:a05:622a:e9c7:20b0:545:7949:80a5 with SMTP id
 d75a77b69052e-5605a92abfcmr821791cf.12.1797526637868; Thu, 17 Dec 2026
 08:57:17 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217140916.2942925-1-jmattson@google.com> <sashiko-outbox-275482@kernel.org>
In-Reply-To: <sashiko-outbox-275482@kernel.org>
From: Jim Mattson <jmattson@google.com>
Date: Thu, 17 Dec 2026 08:57:03 -0800
X-Gm-Features: Aa3M54oT-PMhHRAvKFdDSBfHQlyhZyjL9SV8Cvsk2OWTp1zowX2LVQUsNIAIS50
Message-ID: <CALMp9eSQ-kJtuR0UbanTu7PpEPd6nXHmZNiW+NrwMwsLq5VQ0w@mail.gmail.com>
Subject: Re: [PATCH] KVM: SVM: Clear stale V_IRQ when deactivating AVIC
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 6:23 AM <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: SVM: stale INTERCEPT_VINTR after nested_svm_vmexit()
>   skips V_IRQ clear
> - [Medium] KVM: SVM: stale INTERCEPT_VINTR across svm_inject_irq() skips
>   V_IRQ clear
> --
>
> commit c48b06fe39ef240a2b1cca77984f142178451532
> Author: Jim Mattson <jmattson@google.com>
>
> KVM: SVM: Clear stale V_IRQ when deactivating AVIC
>
> This commit clears V_IRQ_MASK in avic_deactivate_vmcb() when
> INTERCEPT_VINTR is not set on vmcb01, and clears INTERCEPT_VINTR in
> init_vmcb() so it is not carried across INIT resets.
>
> > diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> > index 1a184d167fb58..0a81fb4e061b8 100644
> > --- a/arch/x86/kvm/svm/avic.c
> > +++ b/arch/x86/kvm/svm/avic.c
> > @@ -235,6 +235,15 @@ static void avic_deactivate_vmcb(struct vcpu_svm *svm)
> >     struct vmcb *vmcb = svm->vmcb01.ptr;
> >
> >     vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK);
> > +
> > +   /*
> > +    * AMD hardware may write V_IRQ=1 back to vmcb01 on #VMEXIT while AVIC
> > +    * is enabled.  Clear any hardware-written V_IRQ when no KVM interrupt
> > +    * window is armed on vmcb01.
> > +    */
> > +   if (!vmcb_is_intercept(&vmcb->control, INTERCEPT_VINTR))
> > +           vmcb->control.int_ctl &= ~V_IRQ_MASK;
>
> [Severity: Medium]
> Can stale INTERCEPT_VINTR from a nested guest bypass this check and leave
> V_IRQ set on vmcb01?
>
> While L2 is running, an L1 interrupt blocked by vmcb01 RFLAGS.IF=0 (with
> V_INTR_MASKING_MASK in vmcb12) causes svm_enable_irq_window() to call
> svm_set_vintr().  That sets INTERCEPT_VINTR on vmcb01 via
> svm_set_intercept(), while only ever touching V_IRQ on vmcb02.
>
> On a subsequent nested_svm_vmexit() for anything other than
> SVM_EXIT_VINTR, svm_set_gif(svm, false) skips svm_clear_vintr() when vgif
> is enabled, and __kvm_vcpu_update_apicv() -> avic_activate_vmcb()
> reactivates AVIC with INTERCEPT_VINTR still set on vmcb01.
>
> After hardware writes V_IRQ=1 to vmcb01 on #VMEXIT while AVIC is active,
> the next avic_deactivate_vmcb() sees INTERCEPT_VINTR set and skips
> clearing V_IRQ_MASK, leaving stale INTERCEPT_VINTR and V_IRQ stuck on
> vmcb01.
>
> [Severity: Medium]
> Does svm_inject_irq() also leave INTERCEPT_VINTR stale across AVIC
> re-activation in a non-nested guest?
>
> When an ExtINT is pending with RFLAGS.IF=0, svm_enable_irq_window() sets
> svm->avic_irq_window, inhibits AVIC, and calls svm_set_vintr(), arming
> INTERCEPT_VINTR and V_IRQ_INJECTION_BITS_MASK on vmcb01.
>
> If the guest then runs STI followed by an intercepted instruction such
> as CPUID, the STI shadow suppresses SVM_EXIT_VINTR.  Skipping the
> instruction calls toggle_interruptibility(vcpu, 0) and queues
> KVM_REQ_EVENT without running svm_clear_vintr().
>
> On the next entry, svm_inject_irq() clears svm->avic_irq_window and
> drops the IRQ-window inhibit without calling svm_clear_vintr().
> avic_activate_vmcb() then re-enables AVIC with INTERCEPT_VINTR still set,
> causing a later avic_deactivate_vmcb() to leave stale V_IRQ on vmcb01.

You're right on both counts.  Moreover, in the second case,
V_IRQ_INJECTION_BITS_MASK (including V_INTR_PRIO=0xf and V_IGN_TPR=1)
also survives across AVIC re-activation.

Since avic_activate_vmcb() is the only place that sets AVIC_ENABLE_MASK,
clearing V_IRQ_INJECTION_BITS_MASK and INTERCEPT_VINTR there addresses
both paths and obviates the init_vmcb() change as well.  I'll send a v2
with that cleanup.
