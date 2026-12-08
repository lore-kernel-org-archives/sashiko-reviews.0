Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737975;
	b=lIdEmUTBSKj1nRsOZA/GczCf3ccgLq8bWwGzaN2IQyUBJ6f0eBGtUeonMDsrslLvdXq7
	 EwZb1u4SVCBOuhb1JNPHarir6etw1R68X6Ch283s8SP8ew6K5m1GombJoSAku6x5RNquc
	 v9cDPwb/P9DWIdIJK/S1K3HBboGRqIL2bCJ3AGYShekWJUrKO8Y41FSc8JLOhMkHkcWbw
	 cZ9wsKxLPqc18zNuUBIysdLyoCO3Odt8ZVl87RH+KXAeqWwNnrxdNU5HGlUFUFJOFbQrA
	 FlGP3eenvIdvBG/+2xkMY7ClXcorb9vuQw2dyeVpF6mKFmtArBPTz/90d/N8G59CTmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ytDr4pbYxsk2qspDK7GePE7pYQKTV+KcTdXEpQuibm4=;
	b=SYVt7kDHaa0+n4aB+83G1by4S7D+dn81ruzFb5YrGmUPiz5GBY7qfLG10U50Ucb9n9wI
	 Pt/701qLFMkgDlGW8zx5/Ht7KYe2nBy2A6iWvBNoNZW8sy2y8/mkLN/OTFE7vlti4UinC
	 1pW3B0uq6Ci+qKXEomm/LXzgH2dGS2Yc9vzS02W5AjI+DVghcJAzRDPPBia9wlPEhmspT
	 YXwYyGguUSAH3RTbKVDzID8qDDch0SEyKCQ/YmBHNCV+OdGZ8pxjs3hVdL5tkF0+7bPt9
	 ZK8AxFQQOjj8B+GCDcy3JVxDMILX4sWb+NddEzbsJP1GIxvM+xL5R+mIeocDsGp9LPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GEJ6q8ZC;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100E1606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 13:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GEJ6q8ZC
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so39494595ad.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 05:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796737973; x=1797342773; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ytDr4pbYxsk2qspDK7GePE7pYQKTV+KcTdXEpQuibm4=;
        b=GEJ6q8ZCgH+n8nlsOxTqiCLJsBN6wEtbJDnzmyfgtV207AG2MirYoXx7Ir6sM4PXzV
         OL/BGfi7ribr5td3HyoesjNZrGjvqbEZjMcnBEG2b0ciR9IuTZcIxgrh1IpGPREBj9dV
         J+kgdh5tjfNdUXlkg7Wp1tUjRqT42p/emUPY0CaBWbsHNIwpuyWi+28J4QBXiRqlXZjO
         RWmYtincg8Opjz/fW3VScmfxJVulNF1d9pcBfDhkVWVc5r8hX2aoInIojvsQqYV5+t6j
         tAqNv0GViPuS4F8fBa1/vNOMFNk7lAgr+Ty4N/RJzinebw7nSGVkJDZeMQEKeQis/55e
         GeKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737973; x=1797342773;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytDr4pbYxsk2qspDK7GePE7pYQKTV+KcTdXEpQuibm4=;
        b=bCgSAhZbG3FusSkhHeX/SV7NicJl1pj5wk5LJNE4NgyTD3AcaoyDvokpt0RPKnS3B3
         s8n2AXyks9fMedbN/jMvuSbFyg/wzvLOwWlU3EcpOdQduwE5dfwf7O4qmnc1DwKq2ssb
         ZgPrHyoFgzh+FXmnGwCvjOqAfk73N/JHrzPo0T9IT/1jpYava1324MF6/aJLdnzELgl2
         EGXnQyUNSfmnxfbinjugRJJx1beBQXcYp9MEgrt9eTzLwdvt44tz+xZiB3urnsS2Jbgt
         p/A6aGDH2AsHZ7IKBJwi5WWi5lr4OgegZW/QHG5UIB/KnbniGiCsH8W7nBySzw9LWMiU
         l1zQ==
X-Gm-Message-State: AB4q+uH2RPriP49TFwP5C4Y3IjdNCTxPXA1nxr+lMo3sCSKJpB8YXcVK
	yikmwzeM5xj7LVqesXOYucPRte0bOLgJ7fDQSJqUua/tlAET4aODEDqZOhihRjHwDzvXaolzJQg
	dMNy+9A==
X-Received: from plbje6.prod.google.com ([2002:a17:903:2646:b0:2ef:d8b5:15f5])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e88d:b0:2ef:e864:e0fd
 with SMTP id d9443c01a7336-2f1b9e667a2mr142122895ad.5.1796737973123; Tue, 08
 Dec 2026 05:52:53 -0800 (PST)
Date: Tue, 8 Dec 2026 05:52:52 -0800
In-Reply-To: <CADrL8HVYPgokEzo-XZwC-hSqvwJbipKXAOBdAXptd3uaQHrV8A@mail.gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208001008.76958-1-seanjc@google.com> <sashiko-outbox-255455@kernel.org>
 <CADrL8HVYPgokEzo-XZwC-hSqvwJbipKXAOBdAXptd3uaQHrV8A@mail.gmail.com>
Message-ID: <axgLtP4PKQlWiIOi@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: VMX: Don't WARN if APIC access page isn't backed by
 a refcounted page
From: Sean Christopherson <seanjc@google.com>
To: James Houghton <jthoughton@google.com>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026, James Houghton wrote:
> On Mon, Dec 7, 2026 at 7:17=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] KVM: VMX: inverted refcounted_page check leaks page reference
> > - [Low] KVM: VMX: dangling comment reference in
> >   vmx_set_apic_access_page_addr()
> > --
> >
> > commit 521560f0d959539f355289a1c991fd0a2c801dd6
> > Author: Sean Christopherson <seanjc@google.com>
> >
> > KVM: VMX: Don't WARN if APIC access page isn't backed by a refcounted p=
age
> >
> > This commit removes the WARN_ON_ONCE() in vmx_set_apic_access_page_addr=
()
> > when the APIC access page is not backed by a refcounted page, and updat=
es
> > the accompanying comment.
> >
> > > diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> > > index af52568b551b9..63c96e6e372e8 100644
> > > --- a/arch/x86/kvm/vmx/vmx.c
> > > +++ b/arch/x86/kvm/vmx/vmx.c
> > > @@ -6953,10 +6953,10 @@ void vmx_set_apic_access_page_addr(struct kvm=
_vcpu *vcpu)
> > >       /*
> > >        * Do not pin the APIC access page in memory so that it can be =
freely
> > >        * migrated, the MMU notifier will call us again if it is migra=
ted or
> > > -      * swapped out.  KVM backs the memslot with anonymous memory, t=
he pfn
> > > -      * should always point at a refcounted page (if the pfn is vali=
d).
> > > +      * swapped out.  As above, userspace can muck with the VMA; don=
't WARN
> > > +      * if the pfn doesn't point at a refcounted page.
> > >        */
> >
> > [Severity: Low]
> > Does "As above" refer to a comment that is not present in this tree?  C=
ommit
> > 65af5b974fee ("KVM: VMX: Re-pend KVM_REQ_APIC_PAGE_RELOAD if getting ba=
cking
> > pfn fails") is not an ancestor here, so the preceding comment in
> > vmx_set_apic_access_page_addr() does not mention userspace modifying th=
e VMA.
> >
> > > -     if (!WARN_ON_ONCE(!refcounted_page))
> > > +     if (!refcounted_page)
> > >               kvm_release_page_clean(refcounted_page);
> >
> > [Severity: High]
> > Isn't this condition inverted, leaking the page reference on every relo=
ad?
> >
> > When refcounted_page is non-NULL, !refcounted_page is false so
> > kvm_release_page_clean() is skipped and the GUP reference acquired by
> > __kvm_faultin_pfn() is permanently leaked, pinning the page in memory. =
 A
> > guest can also trigger this repeatedly by toggling MSR_IA32_APICBASE.
> >
> > Since kvm_release_page_clean() already checks for NULL, it can be calle=
d
> > unconditionally.
>=20
> :( d'oh. Consider my Reviewed-by to be on the version of this patch
> that reads `if (refcounted_page)`.

Doh indeed.  But I did make the WARN go away!=20
