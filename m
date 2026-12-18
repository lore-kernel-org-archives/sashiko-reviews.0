Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612592;
	b=QUcdSf+aQthBkSbgfMrSJxr+Dmk1SmHkmKcmGbqS02oy0m4DYJl+P+hzF7EacLbAbcan
	 CoawejeSOlfjtni1CaJJqFomXQWjJJvQ1FWu2i/eboVVi+ylAPys7qp0RUfIkpkWfz3Kj
	 2Ys14tEWFq+5DGHWCd5YQPyHcrcK5GEq82WDvEybf1zgSfLdMSr+zAScgpUScehAXyF8+
	 4FV27DZ2tX37DDMLa2NRJVe4VNPfH0cdjsUA2EG9vJWcukUgkz8FHA2eJEIyz1X35YX8m
	 GsWJsSCuDo0zvxSMiYPf2yH650rtldz8bvAAB4OKXjXkUlg2F49P2IdQh215PB0AFUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EDd3drPDZyDbWF7RccU6yM0xgMsQR2AsCEcotYmjbUQ=;
	b=FnoRchsGul/vBR2XJtTvgnD5vUGPpWnJIh0d96S8ZXtVbW1I4LqLNtwkPze6RMVGrMTt
	 NVqmS0G9jBYfFSa/4w4edcK9zUeD+uQQuCNqzYjvJXjTnbr57CB6emh1qBr1m5KgpevMe
	 iGn6Be18ZemZX7ZrxNi61G+oZx6iFgneXyNTiqlwzmYSZwHCcL2u7NSvkZql84+ereq2K
	 JnfInsv6jQ3MDMFn1phnM3KND1RcY62l+GWtHQBPWxtXJC5dE8iq6G62HGJ7jzhHvKNEZ
	 cLqWulfDXml9RpP5HAcj72PFLm317Q16h+wW16+5ORAqV/vLY+1u5gdVz5L8ilXU+JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o+9VGcWI;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29852606A683
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 16:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29852606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o+9VGcWI
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so2052641a91.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 08:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797612591; x=1798217391; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDd3drPDZyDbWF7RccU6yM0xgMsQR2AsCEcotYmjbUQ=;
        b=o+9VGcWIpSsfVM2//g6z+17nRgUgk1bjo1SgyoIgPPFuVe/nl29T1Lt1rYqfIU8wEO
         fprlppiqvMgDAzo3WfE7U4jfOsyTvUMhsiMT9Vp7N9VWDeWzdZq5NAk/LSQWLeCRbDHH
         gEqGqE90x8iuSOckMBO5uuAWCAtQsWehowT7Li+dQUfETfbM/pV6+ZcSIaxQkHfOVG8B
         qQKCshoKBAxb9TQXg0S9Jz2Kg3hEaKGVD+NYj9/931HAc+uI6GGaeSxco0mcnTzJDY4i
         Z0wMrqhyuz8p2D7QcIO+s/KH8uFBEO+tiMZYWRc8aeywm5XlIrOkQ22ZMm9uSsgZlsMu
         2RoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612591; x=1798217391;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDd3drPDZyDbWF7RccU6yM0xgMsQR2AsCEcotYmjbUQ=;
        b=f4OJb/kByjzOIAZ/PM4sdeLq+W/6b0YR6dq7Ff1/ueLNoRVB66o7uZ+s4SJw4gRLc+
         PtbMv8NcWoN8YwIpsEQKFsI34tkEzIfDZvTy0cL31RzjVUr6bWIkZg1ASaOf5KlrI5wk
         fIk8XPbTUP0XhWVKHpbvNbNNZopYF8YT3IW7CrvMTqpVQ1LgiXUdaz6ygbGh44cdyUdW
         v9Up0yETAONV+m21hslTK+TzasrA2ycaHqjV+O+43XH5nyg833OXynw0YiKgdrj2Ssgv
         +G/Hj+4kWrlenM8HDa2G2BabeppTbDuC9uj7Mm8C1P/gvxIbm8g38I+yCTjOh7aaqTsC
         9lTA==
X-Gm-Message-State: AB4q+uFpZ3MevWOBinDGje3Nxz52nTezF9unG2ePGQU6R5eCaGKsxu8a
	ayE/BgZcG7rSwACdIVV7hK8PfPKtG7D4eXEIdOHqwUoEcfOP9ARgd608zT3yZdk/AGIbgj5H/01
	X9EG0BagIlUkhEiSJCGIQDmMdiXj7HwwoYxJlkEVIgcccGwqiGaMBS3CBAb6DPNLN/Wypw/i44K
	tLgbn14QX17AjvkbXmC5cVUKFlJMe7og5Lu5IFX6yc8PbZqEj7
X-Received: from pjut1.prod.google.com ([2002:a17:90a:d501:b0:3b4:d6a5:d3c1])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1fc8:b0:3b9:48dd:29b7
 with SMTP id 98e67ed59e1d1-3b96fad11f8mr5078905a91.5.1797612591359; Fri, 18
 Dec 2026 08:49:51 -0800 (PST)
Date: Fri, 18 Dec 2026 08:49:49 -0800
In-Reply-To: <sashiko-outbox-278201@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261218163505.93385-1-nanx95726@gmail.com> <sashiko-outbox-278201@kernel.org>
Message-ID: <ayVkLbGe0N3z7dFs@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/mmu: Wait for lockless SPTE walkers before
 freeing shadow pages
From: Sean Christopherson <seanjc@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: nanx95726@gmail.com, kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 18, 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: x86/mmu: kvm_mmu_commit_zap_page() kicks running vCPUs with IPI
> - [Low] KVM: x86/mmu: kvm_mmu_may_use_lockless_walk() is redundant and duplicated
> --

...

> [Severity: Low]
> Is kvm_mmu_may_use_lockless_walk() needed at all?  It duplicates
> kvm_memslots_have_rmaps() in arch/x86/kvm/mmu.h, and its predicate is
> already guaranteed true at its only call site in kvm_mmu_commit_zap_page().
> 
> Shadow MMU pages are only allocated when !tdp_mmu_enabled or after
> mmu_first_shadow_root_alloc() sets shadow_root_allocated, while TDP MMU
> pages are never placed on invalid_list.  Once kvm_mmu_commit_zap_page()
> gets past list_empty(invalid_list), the check is always true.
> 
> > @@ -2832,6 +2842,10 @@ static void kvm_mmu_commit_zap_page(struct kvm *kvm,
> >  	 */
> >  	kvm_flush_remote_tlbs(kvm);
> >  
> > +	/* Wait for lockless SPTE walkers, as arch TLB flushes don't. */
> > +	if (kvm_x86_ops.flush_remote_tlbs && kvm_mmu_may_use_lockless_walk(kvm))
> > +		kvm_make_all_cpus_request(kvm, KVM_REQ_OUTSIDE_GUEST_MODE);
> > +
> >  	list_for_each_entry_safe(sp, nsp, invalid_list, link) {
> >  		WARN_ON_ONCE(!sp->role.invalid || sp->root_count);
> >  		kvm_mmu_free_shadow_page(sp);
> 
> [Severity: Medium]
> Does KVM_REQ_OUTSIDE_GUEST_MODE kick every running IN_GUEST_MODE vCPU with
> a synchronous IPI here?
> 
> KVM_REQ_OUTSIDE_GUEST_MODE sets KVM_REQUEST_WAIT, so
> kvm_request_needs_ipi() transitions every IN_GUEST_MODE vCPU to
> EXITING_GUEST_MODE and sends a synchronous broadcast IPI while mmu_lock is
> held for write.
> 
> Lockless walkers only run in READING_SHADOW_PAGE_TABLES, while
> IN_GUEST_MODE vCPUs already had their TLBs flushed.  On Hyper-V L1 hosts
> (VMX and SVM), hot zap paths like kvm_mmu_track_write() now pay both the
> hypercall and a broadcast IPI, negating the enlightened TLB flush.
> 
> Also, checking kvm_x86_ops.flush_remote_tlbs does not show whether
> kvm_arch_flush_remote_tlbs() succeeded, contrary to the commit message.
> When kvm_flush_remote_tlbs() falls back to KVM_REQ_TLB_FLUSH, this still
> runs and can send a second IPI to vCPUs that re-entered guest mode.
> 
> Finally, the comment above kvm_flush_remote_tlbs() still says it waits for
> vCPUs to exit guest mode and lockless shadow page table walks, which
> contradicts the new comment below it.
> 
> Could this wait only on vCPUs in READING_SHADOW_PAGE_TABLES after a
> successful arch remote TLB flush, and skip the extra wait when
> kvm_flush_remote_tlbs() fell back to KVM_REQ_TLB_FLUSH?

Heh, Sashiko beat me to the punch.  +1 to everything Sashiko said.  And I would
much rather fix this in __hv_flush_remote_tlbs_range() anyways, e.g.

diff --git a/arch/x86/kvm/kvm_onhyperv.c b/arch/x86/kvm/kvm_onhyperv.c
index ee53e75a60cb..f906fea19b0c 100644
--- a/arch/x86/kvm/kvm_onhyperv.c
+++ b/arch/x86/kvm/kvm_onhyperv.c
@@ -9,6 +9,7 @@

 #include "hyperv.h"
 #include "kvm_onhyperv.h"
+#include "mmu.h"

 struct kvm_hv_tlb_range {
 	u64 start_gfn;
@@ -89,6 +90,10 @@ static int __hv_flush_remote_tlbs_range(struct kvm *kvm,
 	}

 	spin_unlock(&kvm_arch->hv_root_tdp_lock);
+
+	if (!ret && kvm_memslots_have_rmaps(kvm))
+		<do something here>
+
 	return ret;
 }
