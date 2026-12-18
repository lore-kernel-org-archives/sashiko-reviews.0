Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607658;
	b=Q8L80Sma0fkoRV2m1rv1Gy5nZwX7jGWm3Fpt7CrURjuB9+RtSqHCNgq8rGpn+xIv9mAx
	 gb+VCreLhx2+SWDFBJerO53/F6WBMYa1WCnuyC7QJ3CXNdT5iHyEu5uN2QHBSzL5X5RnB
	 9HHBy7LOfiVdxojWNvdZ05OfG8akQeXYlsH2Y+QbYrhyYri5PZ3RLg40aCHHVteE15uv2
	 H0XILOPORsL7gOC2rx2RQtRP1TfgYVXbYLUhH/eubaRys+A6z0AM2Emlo951gmnBJ47h7
	 06HGpz7Pmmip+jkRpNz6F3DdihBPmr5HmWRh7E7DQuMyHo0Tt/jfwcd56i+sbcWHKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cfTI5uMbLoUd70zsQbPniZWQ1nT0a1wStQF0b5t0IVE=;
	b=0HWU0coPLUbEIJz/DODEsFYC5b5oYkg9JkPOmaHL3DeoDypqK6ZgLBkbNSM/vV+/kN4V
	 VksjiLW9NDTY3MdOkNsYggq8Z6tkyo/4PDIFq4EMSqAYA+QaI+T1fLqknir1JTVKEae94
	 wCcUr8V8D2XA186eebgg4VscfkG9Cjr0CpG4D7iInjPPzYy4Vax7YEtVRndXTf8oWYRQR
	 8GwUqg/bJHbn0jxH31VZbuow3hepyWJgV2DCDlpGWW2rGI3uiff+YhGVg2VdjoGS+NFBU
	 AwJlN9FxhP7IUBrXk1AOcTn+3sEVCAmK2xyQBymMyiCjWw1Jkps1umWIg74fZiXUKhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jQC6bRj5;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AD2606A33C
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 15:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3AD2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jQC6bRj5
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd97f89731so405038a12.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 07:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797607655; x=1798212455; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cfTI5uMbLoUd70zsQbPniZWQ1nT0a1wStQF0b5t0IVE=;
        b=jQC6bRj591+CxoAN4m1F276uLA9NJWxeFo9gPFPy4PBnBVjkDx7ewoXaNSEMj5K27Z
         1C+6hGxggT5UtKQOT/7MikcsjuKNOhnTEvEsEfHUmHX4f3vNyAIZ+ZXeM3HtRUgE3SZ8
         LO3ebWiaju9fXAld1oqjCoEIxlR20M3vOs5vNJTQCdgdzXEBZ5zKcdvh7V7GRYwCFDYb
         Np/9rE/roKWkUznim0Cfy/XyPWHKBKyaYR8gj6+b8QNRMAQglE4yseWxouEePBggLVxk
         V5rvNyuzGo3Ksd7xsF26MI+FSvhkxKGWP5X1EGNGPy2ukN/62qh1NXATXPhUxHSSn+sW
         7DMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607655; x=1798212455;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfTI5uMbLoUd70zsQbPniZWQ1nT0a1wStQF0b5t0IVE=;
        b=rx2X89V6UWCxVr/qcVHzHQ1U1graOQ/EIcGJSmecs2GHf3zDE/VoiW1/yNLYGR/nj8
         hha5zR4eUBt9TMhVZn6juc57ba2ZwkqTOP6viKYJWwdiiMH1A8PkEjFVi3B5AUcmQwmv
         71DecdySYmTne/GwFLfU+mJfGfM9Kf9i3bbDgqVKyvAxMALRCHgHenoSLCa5kAORUEPW
         yLv6gGyb8w1gOBiwEaiiHYu0IV8SnSJZOa3yPHnQ2NADHv53VnmHhUmULDlQbbjaStPo
         xH6BlRTTwNRS0gujjSMtu5LAKQB0XaXihj3c+9EO+DcPwXUhPjIiPDwf/khKE9DHvkR+
         d8ig==
X-Gm-Message-State: AB4q+uFrsrKU+arkjYwCx9arcRiuUOnP/HYaLiXaAMRpZAzGpYuH3vAi
	hTpLGMucEZLN6p651YUHKTdVDkOzrVmCvQnZuRKpNJ6mAl9nBJDiFdKIvO5X46zNsRqTldKCC6P
	ogsdB8N+EixMKH/5XUZRri0lrJvOB3wEuwmLoo8I/6St3nKhRSuBoVopdNeBwr8az3n3gc/87+0
	hwXxG0eWyFyRCT7IOsk/Yf3CUZ7jOdTeo8JprbNdbo3dBXkA8q
X-Received: from pgin17.prod.google.com ([2002:a05:6a02:8791:b0:cd6:23e7:ad7a])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:7d9a:b0:427:935d:3c9d
 with SMTP id adf61e73a8af0-42c3e49d358mr209735637.32.1797607654681; Fri, 18
 Dec 2026 07:27:34 -0800 (PST)
Date: Fri, 18 Dec 2026 07:27:33 -0800
In-Reply-To: <sashiko-outbox-277968@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261218-kvm-msr-filter-fastpath-v2-1-c57d1ac0b7d1@ahmedabdelfattah.dev>
 <sashiko-outbox-277968@kernel.org>
Message-ID: <ayVQ5YckJPW_ubAT@seanjc-mac.roam.internal>
Subject: Re: [PATCH v2] KVM: x86: Document that MSR_IA32_TSC_DEADLINE can't
 always be filtered
From: Sean Christopherson <seanjc@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>, kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 18, 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: x86: TSC deadline filter doc contradicts
>   __handle_fastpath_wrmsr()
> --
> 
> commit 5a2cb4ace8cfe8539c6731427f1f4e1f06c5e508
> Author: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
> 
> KVM: x86: Document that MSR_IA32_TSC_DEADLINE can't always be filtered
> 
> This commit adds a warning under KVM_X86_SET_MSR_FILTER documenting that
> MSR_IA32_TSC_DEADLINE accesses cannot be filtered when the local APIC is
> emulated in-kernel and TSC deadline mode is advertised to the guest.
> 
> Link: https://lore.kernel.org/all/ayPosHeWqK0erOzy@seanjc-mac.roam.internal
> 
> > diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
> > index 03d5e1241196a..f454033badda9 100644
> > --- a/Documentation/virt/kvm/api.rst
> > +++ b/Documentation/virt/kvm/api.rst
> > @@ -4355,6 +4355,10 @@ an error.
> >     x2APIC MSR accesses cannot be filtered (KVM silently ignores filters that
> >     cover any x2APIC MSRs).
> >  
> > +   MSR_IA32_TSC_DEADLINE accesses cannot be filtered if the local APIC is
> > +   emulated in-kernel and TSC deadline mode is advertised to the guest (KVM
> > +   may or may not honor such filters).
> 
> [Severity: Low]
> Does __handle_fastpath_wrmsr() actually honor MSR_IA32_TSC_DEADLINE filters
> when the local APIC is in userspace or TSC deadline mode is omitted from
> guest CPUID?
> 
> Unlike the adjacent APIC_ICR case, __handle_fastpath_wrmsr() handles
> MSR_IA32_TSC_DEADLINE unconditionally without checking lapic_in_kernel() or
> whether TSC deadline mode is enabled:
> 
> arch/x86/kvm/msrs.c:__handle_fastpath_wrmsr() {
>     ...
> 	case MSR_IA32_TSC_DEADLINE:
> 		kvm_set_lapic_tscdeadline_msr(vcpu, data);
> 		break;
>     ...
> }
> 
> kvm_set_lapic_tscdeadline_msr() silently returns void when
> !kvm_apic_present(vcpu) or !apic_lvtt_tscdeadline(apic), so
> __handle_fastpath_wrmsr() still skips the instruction and returns
> EXIT_FASTPATH_REENTER_GUEST instead of falling back to kvm_msr_allowed().
> 
> As a result, L1 WRMSR writes to MSR_IA32_TSC_DEADLINE bypass a userspace
> deny filter even with a userspace local APIC or without
> X86_FEATURE_TSC_DEADLINE_TIMER advertised, neither injecting #GP nor exiting
> to userspace.
> 
> Should __handle_fastpath_wrmsr() return EXIT_FASTPATH_NONE in those cases,
> or should this warning drop the in-kernel APIC and CPUID conditions?

Ya.  Untested, but this should do it.  Want to insert this as patch 1 for v3,
assuming it works?

diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
index e91650af44c2..9c1cd2fa5940 100644
--- a/arch/x86/kvm/msrs.c
+++ b/arch/x86/kvm/msrs.c
@@ -918,9 +918,13 @@ static fastpath_t __handle_fastpath_wrmsr(struct kvm_vcpu *vcpu, u32 msr, u64 da
 	if (!kvm_pmu_is_fastpath_emulation_allowed(vcpu))
 		return EXIT_FASTPATH_NONE;

+	/* All other fastpath MSRs are contigent on an in-kernel local APIC. */
+	if (!lapic_in_kernel(vcpu))
+		return EXIT_FASTPATH_NONE;
+
 	switch (msr) {
 	case APIC_BASE_MSR + (APIC_ICR >> 4):
-		if (!lapic_in_kernel(vcpu) || !apic_x2apic_mode(vcpu->arch.apic) ||
+		if (!apic_x2apic_mode(vcpu->arch.apic) ||
 		    kvm_x2apic_icr_write_fast(vcpu->arch.apic, data))
 			return EXIT_FASTPATH_NONE;
 		break;
