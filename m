Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553509;
	b=gNsG3hEClo1NuW/O0UiYFCnuPmZj3eIE8OW5gccv9zCef9j+GViBJBzuoZR0N0h2WO1H
	 ADQ6bm/w6W1ltsCJ6n53MfsbxaQmRxxLtErBjmjP40eE4CLvtVHgVOYBGnLEGLcMgnOq1
	 tt93sstvPuvku0OdOGTdebpcDkMZKRkPJCuQUlQ70qKC71ZhLQ55tVt7y6FKkOkb4l7yz
	 8iEbaDrKV6Cxv1l551A/VW0yxAMCJ+2gEtlm7pD4xpHqjdUfEKHs5P9vgghv3i6P7IITD
	 7mL3sgRHBr6AJD5jzgjabQ5XAr8PizONZnf9jvv+wqIpsvxaTZJQyTwPh8tVU5H1Jtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=3iZGADdnDJzxWEVbrGon9AzLeyO5R8/i4slDpafRnSc=;
	b=XGfv8Qs4/yj7RFD9jZjjW6NKNzhEPTeJPqANzq9/q0Qw5Cp+4a4YXUnvgxk6eNYeTSQR
	 asai7jzMbtFR1j6Y5hf2mm2Xeg8uqlJEyt3Y4R9cPnIlYljPRmWKzHyBsPoAk2osuymqO
	 D3RDOKw8c9te2eC+jsKsQX3xwy3uc/4J8L1CgkBXYdLMoK51hw1EiuRJRC4cndnQQb/Df
	 31vmPCFi7x9MpxPnznFolhdCtzZjCa1eblxJilBj3u2NzI4Mu0ppfj1ws/tlykZ3KV4mB
	 jX3KaKG8pgFtw11e52PCG8EqOR60i4z3kz14IZ9y0IWj81CdQhMokNurkOB31nQJpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B0rYgcRA;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEA4606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 14:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B0rYgcRA
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a018493d57so372425e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 06:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798553507; x=1799158307; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iZGADdnDJzxWEVbrGon9AzLeyO5R8/i4slDpafRnSc=;
        b=B0rYgcRAYwTNg28OsQMsTHOApW3zfiRr5NMq6RAKD8kCkl4tbC4B0p2y/f+PzGoE2m
         BSfxzYM+ow7L3Y7n0S2HP/+oivrAzW+inxnBtzv8ggIDnucudiwouJaUGrj2OJHjsFBy
         61VDEKOC8jZaADTY+KL+JwP+Nbq+jaNLhWps35TW/38SVWWV/Stwv/xUNYjd0WGv3Mob
         cfKnao5i7vmfBDTXut0MBP2DTnejLM0Xyv4oq5vZLMWwojQ026evGL35Cd4TLHGAQcq1
         g3XEiWCDbS6r87u7d/GR26Iwsb5L4XDjzJak7hUetUWbtNQYDm+20+aamAIlZR9Tt/tv
         GJRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553507; x=1799158307;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3iZGADdnDJzxWEVbrGon9AzLeyO5R8/i4slDpafRnSc=;
        b=KN4spWzbSR8ecO50X9qWUc+tWsOy30rplpVKCnO3p9rR9CJFsPeY7ZpBxMEZmCLpMn
         wv1GvaEgyVzmXQkkNNmaXs7+DFNjfVIqlct2DamXrFAhMpoHHdJZF29NdsdgDJDlH6xe
         3GW7lCcWZ6oA3J7ENKXJLcaMPnuK2qM49+mWZ7RfIC1VMSIoqWwoIqVRfcdEcr8FmP9H
         MTh8kSKvHQ+vgR0uL9L2jUJ1xEV/ShOhrIFzeGS+BlEeq41dCzO7VbEJ9CF9q8aFdhyp
         IqE57qgzNTeTNKjtNiOSro8/dpLLcEQ7YlJKgFtFycZQiAX02ObNmyonC+lJCYD0nLu4
         JpYg==
X-Gm-Message-State: AB4q+uEhab0rf/mgn/1erAWz5kWtp+Mq+qSmAdod4LnzP1aYzaRkxMUP
	1QBrkjMv5E1QNRPbRBWkRmGnZV2wdtTWBx0l2DYtcfWNHNvPCx906mL7SQO8521GtlxQYIKyC1m
	WsaRVvg==
X-Gm-Gg: AZFdTZdgxRLziZkB3B3MGagy46Z1g+tl91sBMQl17vp57jH0g/a0A2QxchRNoCiSlvK
	0pi/CKNJWTKUqJpZ5tbI7kVGWeKnixgK3N58p32vIBeoN7M63uDvIrje45Vhx5VDTwNhggoITFs
	ubtYd3DYcYDJGQhy8dti3DWD/ahodhjs+qfLgOHhCZYcrizm7XHB91sToHdMfP6LGEpCiJ2AIpu
	cJ7PM9sUeF6X8LBSAF3rSdWRmc0xcEJQkf8CU7ZWO1zCjbI1yPu0PrhMiCJjZfml/SHrDXjxNrV
	afqSjwUbrYt/wu6mpQLN496dGg5+aJqx0wU28yZGcr8CJfK0rSs6YwMD3CrhzLax+9uX0+p6y40
	Er1aplLn+4AwIFjE8C1aoOAXvbIVcJVwkAPtCjfgeJnVDsMBBx+9UaBxmoVWRgVbU2rirJhr7Ia
	ZPWAMfzsqeFxUYIqLFZew+q5QHr9MD1Q0I6F1s1bn36BJZxtox+rs+oz3AAaSwbV1rnis7XZ0fL
	nGzXlKEVcej3MRZzlL3SpUtBovFvA6SEckqriG6GWOczGrACJY7WI/aU6XNmnpZh3ATf95b1BPp
	Wj6ZyJzffcFn+1cTy3nMbtr6CnLb+7CZUwtuJXme0xk4wPT9WwGl0kX3Ev4mMYnYiOsypanuWvx
	GDnUFElVyBF5nOocQ
X-Received: by 2002:a05:600c:8b5c:b0:4bc:3860:62db with SMTP id 5b1f17b1804b1-4bdcdf59951mr4079015e9.8.1798553506630;
        Tue, 29 Dec 2026 06:11:46 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm45171487f8f.10.2026.12.29.06.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:11:45 -0800 (PST)
Date: Tue, 29 Dec 2026 14:11:42 +0000
From: Mostafa Saleh <smostafa@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-v3: Notify irqfds on EOI even if
 not seen active
Message-ID: <azO_niMqsmot5Cbn@google.com>
References: <20261229125417.3639792-1-smostafa@google.com>
 <20261229125417.3639792-2-smostafa@google.com>
 <sashiko-outbox-291569@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-291569@kernel.org>

On Tue, Dec 29, 2026 at 01:07:50PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: vgic_v3_deactivate() lock-drop race duplicates
>   EOI notifications
> --
> 
> commit 9771e2a62c57d4b0e0ba4ae623fd9a0898766f93
> Author: Mostafa Saleh <smostafa@google.com>
> 
> KVM: arm64: vgic-v3: Notify irqfds on EOI even if not seen active
> 
> This commit adds a from_lr parameter to vgic_v3_fold_lr() and treats an
> interrupt as deactivated when an actual LR signals an EOI maintenance
> interrupt, even if irq->active was not previously observed as set.
> 
> > diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
> > index 65b77fb35be37..38cd21171bcbc 100644
> > --- a/arch/arm64/kvm/vgic/vgic-v3.c
> > +++ b/arch/arm64/kvm/vgic/vgic-v3.c
> 
> [ ... ]
> 
> > @@ -93,7 +93,13 @@ static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
> >  		/* Always preserve the active bit for !LPIs, note deactivation */
> >  		if (irq->intid >= VGIC_MIN_LPI)
> >  			val &= ~ICH_LR_ACTIVE_BIT;
> > -		deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);
> > +
> > +		/*
> > +		 * The guest can ack and deactivate an IRQ between two folds, so
> > +		 * one that was in an LR may never have been seen active.
> > +		 */
> > +		deactivated = (irq->active && !(val & ICH_LR_ACTIVE_BIT)) ||
> > +			      (from_lr && lr_signals_eoi_mi(val));
> >  		irq->active = !!(val & ICH_LR_ACTIVE_BIT);
> 
> [Severity: Medium]
> Can this race with vgic_v3_deactivate() to fire kvm_notify_acked_irq() and
> decrement active_spis twice for the same level-triggered SPI?
> 
> vgic_v3_deactivate() drops irq->irq_lock after checking !irq->on_lr and
> before calling vgic_v3_fold_lr(vcpu, lr, false).  During that window,
> target_vcpu can populate the SPI into a hardware LR:
> 
> CPU0 (target_vcpu)                CPU1
>                                   vgic_v3_deactivate()
>                                     lock(&irq->irq_lock)
>                                     check !irq->on_lr
>                                     lr = vgic_v3_compute_lr() & ~ACTIVE
>                                     unlock(&irq->irq_lock)
> vgic_v3_populate_lr()
>   lock(&irq->irq_lock)
>   load LR (ACTIVE | EOI)
>   irq->on_lr = true
>   unlock(&irq->irq_lock)
>                                     vgic_v3_fold_lr(vcpu, lr, false)
>                                       lock(&irq->irq_lock)
>                                       deactivated = true; irq->active = false
>                                       irq->on_lr = false
>                                       unlock(&irq->irq_lock)
>                                       kvm_notify_acked_irq()
>                                       atomic_dec_if_positive(&active_spis)
> guest deactivates LR
> vgic_v3_fold_lr(vcpu, val, true)
>   deactivated = true              <-- from_lr && lr_signals_eoi_mi(val)
>   kvm_notify_acked_irq()          <-- duplicate notification
>   atomic_dec_if_positive(...)     <-- duplicate decrement
> 
> The duplicate kvm_notify_acked_irq() can race with an incoming re-assert and
> drop a VFIO interrupt, and the extra decrement can bring active_spis to zero
> early and turn off ICH_HCR_EL2_TDIR trapping while another SPI is still
> active.  vgic_v3_fold_lr() also clears irq->on_lr unconditionally when
> from_lr is false, clobbering target_vcpu's live LR tracking.

AFAIU, the core race is pre-existing in vgic_v3_deactivate() which
drops irq->irq_lock between computing the LR value and folding it.
If a vCPU that owns the SPI loads it into an LR inside this window,
it will remain active after the fold has deactivated it.
For example, if the guest deactivates an SPI from a vcpu while it was
active on another vcpu, then deactivates it again from the latter vcpu
and that traps, it will already send another notification. Which is
not something a normal guest will do.

I am not sure what is the best way to fix this, there are many such
scenarios where the guest can tickle the GIC by touching the same
SPI state from multiple vcpus.

> 
> Re-checking irq->on_lr inside vgic_v3_fold_lr() (or holding irq->irq_lock
> across the fold) and only clearing irq->on_lr when from_lr is true would
> close this race.

on_lr can't be re-checked in vgic_v3_fold_lr() as it would also still
race with deactivation it just narrows the window.

I'd be careful around changing the locking of irq->irq_lock, but I can
look into that as a separate fix.

Thanks,
Mostafa

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261229125417.3639792-1-smostafa@google.com?part=1
