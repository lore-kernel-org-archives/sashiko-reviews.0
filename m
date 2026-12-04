Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395835;
	b=ivVYQOIGlPlgUSKGk+CiSGvADJlBf2MM2ISlGXCMF6V+KOImPTr0xNb0zV66Nh+EuLKl
	 rDQnMZZDJMqrm2wqAtCSOJ9qQapTdwyrfqdGft565rpjdt++vlhAnFQd8Hk8jlaFJhrfX
	 Qyq2TzuFC18SCDhqgggTk/p0E22xiwjfw0/x2UUK/3jaaeIwvWZ1VYPwzFgCrN77Lkz11
	 lTPSntM6qmam6AvsAPrCVyFZqFYARYQYvv74xXZMFrLcuOZB7PT4vqUO4hZSMETZ3OXXC
	 45UUWDFPo0sXwQw9XJDyLYjvzp913IVFDIN2X29eaGe/DSY+hAQG0vwOMaBNwruAAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=vXUQuRV2ofduY1lngoVWI3Ph4vXl1Hj+i5rKcZym/hs=;
	b=CcSpjG10GwS+2DPaYZRo8JEuRrXKaHuZ3lCi8CCpes1QAbumLcu8RZCIJB0NATrwagE2
	 6mlAq+2KFE2t7Y0QwsWOAlxvgfH1oLINHuIQpFHTcDlIbWAQrIZ0rwuEUNriOXhXt7LGa
	 e8Z0zEKmX5XmNQXFYXlpoZf6kEp31WqBwOJCRgzOfx4CnJ8Q7OpmP0t2CEhfS+hTxh7GT
	 PxaYYif9HSrKo2olSLjT4TV/ZB/Ot9O55tgxgc85Vnnm07/9h/+SGs9OM40e2e9fGTlo7
	 U20e1DZibTaWP+Ua9Ga2EfTme1Rhp7mvQP7AU4mNrVcBNGwHhps70eKbX01hRmZ8nYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MAfaONju;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE6D606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 14:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE6D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MAfaONju
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4aa5833c263so822555f8f.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 06:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796395833; x=1797000633; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXUQuRV2ofduY1lngoVWI3Ph4vXl1Hj+i5rKcZym/hs=;
        b=MAfaONjuHT1FKpVeTmostsfFjOGRLA+qar0TEwu5+vbcTPB87ULXHLsGbxrRR2ZOFB
         b3DSH2kJIw0NPWqvWhCIu8WNR8OBBNjx/S8dp6Rlt4hpnYWJdd12Rf6VbTRwRdzv11WH
         HeEkd3kXCcEdroACbbNA1dOBW6dT94UIkd+13DyKpXNeOOxCunTaqkTx3al6lTPno/4L
         zxGUGdWpXsAP0fLzu0Q20Goes0ZJo1zcSRMRqg42YNVKHU1Nd2WJR/Cxye6rp78BmxWs
         G/mLsjUVjrAnYW49kIkOXoFk7BG2s/ZuEHho3kAEQk1Hk/jUdG6iOrOgwrpgtEGgpIaM
         keQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395833; x=1797000633;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vXUQuRV2ofduY1lngoVWI3Ph4vXl1Hj+i5rKcZym/hs=;
        b=rdVY39wMXtMwCQdnIdYdhAvVFltDYozCd7Ns8NUOjLQ3bBzfZ+wYveJxeR7nLCUU5k
         5GRv5IgXc7qAC2WysnDk/pWtCirrJwH0jyf6ILxgnCZewc7D8Mrr2HecfGByWRUSK5zA
         CqTImFxZ5cwZQLMriEgW901G29msBaNj6caSDJqLVmpp0PqsHFO4h6rHceoNJEMaPaJd
         WDK2borLHl65OWBiKnBojQtuxMei51eXLQQyqgU9cbv+jrbwAY3L+h5NaTjUUbMalYDA
         TmeMAr9XBXpqYhifWyKQKs64ZhG+zLoPePBMC3Wqnq0vNMTbzMO1VVFKFI3O0qMPWwli
         RvQg==
X-Gm-Message-State: AB4q+uHSYvlO1zAWkp3sd5kkck7RhTcNMcU0EVlh3wdKLoW9KB0sPk8V
	ZRHJYoqHkaY89SoSvgI+ROm4ygIL37oCx+dwek7xsPtIGJzg6oeyAKnRxOBcFS5q7q/2zAgif0A
	Ie/x3+Q==
X-Gm-Gg: AZFdTZdAy2HlYNVkyVmnFWbW1V9fVMcJiYr4KBBFYjeLiWjlvO4Qkn3FUIQfmMTZ0Us
	Xh03CpFQStbxPJjmKWP/oITQg9kwn0WDSvvSxAiJoaVRvSqExRRIsPiNuV6AA9U2vGoEsfDQqXM
	sdm2/rMMxndTmbnLnP7y6bY1vjs8KKT8EgCPY7c/QIXdWaBSMRfFX9Kl/HrWw8UAUBH/g/facoL
	fi8W14cAmtY5PVnVVxyxCO6wbwaRn4O0CYuiemFu2AVvBKsc1v/eXKkGp+NOMJ94gxUAl1pf8E7
	tsMefiI13az7uje4ZfdgRpwNnEcu8FiEa/1F1s0w+L1o/20YsVE0u+VQN1x2ktZKO8USHXvlfv0
	Za0zHMTXFXSJeuaT358wtFZ3bZIKhwXGHuwMlJsdTWL9rJXSz4TirwRqCL8vpHSn201Zr1YETVB
	sgAZdbfGpWNZR7yd+gvQnDbYMKpqPcngz2eHbVbH4EGrwH/gpSYv7OAXZGrnqj6ks8p8zC2c1ly
	LVeN2ulZvgTj1kTz3LQrWzd6IMuDOxlOxNRiqgkRYNuYocIbvBHdKaVrUsG9Y4ksrCUs0XHcdXL
	g60qTI24mFuAY9ox5YV9WfchHV2zQr1aU86QqAP70g6CMyjrc23qI3XJoQVtDvVcHWjlcvwq6br
	6sgtJBhGF7HindQrCLZ4n
X-Received: by 2002:a5d:4389:0:b0:4a6:b87:d7a1 with SMTP id ffacd0b85a97d-4d1ec9188edmr3692504f8f.49.1796395832931;
        Fri, 04 Dec 2026 06:50:32 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm5800727f8f.18.2026.12.04.06.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:50:32 -0800 (PST)
Date: Fri, 4 Dec 2026 14:50:28 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v6 24/24] KVM: arm64: Stage-2 huge mappings for protected
 VMs
Message-ID: <axLTNBaoLvHkJ7JN@google.com>
References: <20261203115209.1690207-1-vdonnefort@google.com>
 <20261203115209.1690207-25-vdonnefort@google.com>
 <sashiko-outbox-248504@kernel.org>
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
In-Reply-To: <sashiko-outbox-248504@kernel.org>

On Thu, Dec 03, 2026 at 07:28:20PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] KVM: arm64: unaligned PMD mapping breaks pKVM under 2-level
>   pagetables
> - [Medium] KVM: arm64: missing PAGE_SIZE fallback on -EPERM in
>   protected_pkvm_mem_abort()
> - [Medium] KVM: arm64: PMD hyp_poison_range() holds EL2 host_mmu.lock
>   with IRQs off
> - [Medium] KVM: arm64: locked_vm over-charge and lock churn in
>   protected_pkvm_mem_abort()
> --
> 
> commit 9c8f56cac08156f554f633ca7346cbaaeadec9a8
> Author: Vincent Donnefort <vdonnefort@google.com>
> 
> KVM: arm64: Stage-2 huge mappings for protected VMs
> 
> This commit enables PMD_SIZE stage-2 block mappings for protected VMs
> under pKVM when the host stage-1 mapping is backed by a transparent huge
> page.  It adjusts protected_pkvm_mem_abort() and pkvm_pgtable_stage2_map()
> to donate PMD_SIZE ranges and fall back to PAGE_SIZE on -E2BIG or locked
> memory accounting failures.
> 
> > diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> > index 1db10d8d6db73..33cd54cee0e42 100644
> > --- a/arch/arm64/kvm/mmu.c
> > +++ b/arch/arm64/kvm/mmu.c
> > @@ -1489,11 +1489,9 @@ static bool fault_supports_stage2_huge_mapping(const struct kvm_s2_fault_desc *s
> >  	if (map_size == PAGE_SIZE)
> >  		return true;
> >  
> > -	/* pKVM only supports PMD_SIZE huge-mappings for non-protected VMs */
> > -	if (is_protected_kvm_enabled()) {
> > -		if (vcpu_is_protected(s2fd->vcpu) || map_size != PMD_SIZE)
> > -			return false;
> > -	}
> > +	/* pKVM only supports PMD_SIZE huge-mappings */
> > +	if (is_protected_kvm_enabled() && map_size != PMD_SIZE)
> > +		return false;
> 
> [Severity: Medium]
> Can enabling PMD_SIZE mappings for protected VMs hold host_mmu.lock at EL2
> with IRQs masked for the entire block during reclaim?
> 
> On protected VM teardown, __pkvm_pgtable_stage2_reclaim() passes the full
> mapping->nr_pages (512, 2048, or 8192 pages depending on PAGE_SIZE) to
> __pkvm_host_reclaim_guest(), which calls hyp_poison_range() under
> host_mmu.lock and vm->lock.  Unlike non-protected VM CMOs,
> __hyp_poison_page() unconditionally zeroes and flushes the full range to
> PoC, and __pkvm_host_force_reclaim_page_guest() additionally holds
> vm_table_lock across it.
> 
> This stalls host IRQs on the calling CPU and blocks concurrent host and
> guest stage-2 transitions across all CPUs for up to 2MB, 32MB, or 512MB
> at a time.  On 64KB kernels, HAS_FIXBLOCK is disabled, so a single 512MB
> reclaim loops 8,192 times issuing per-page broadcast tlbi vale2is
> shootdowns while holding host_mmu.lock.

This is out of scope. I will make a separate patch to improve locking in the
reclaim path.

> 
> [ ... ]
> 
> > +	s2vi->pfn = page_to_pfn(s2vi->page);
> > +
> > +	ret = transparent_hugepage_adjust(s2fd, &s2vi->pfn, &s2vi->gfn);
> > +	if (ret < 0) {
> > +		unpin_user_page(s2vi->page);
> > +		return ret;
> > +	}
> > +
> > +	s2vi->vma_pagesize = ret;
> 
> [Severity: High]
> Does calling transparent_hugepage_adjust() here return unaligned gfn and
> pfn values with PMD_SIZE when CONFIG_PGTABLE_LEVELS == 2?
> 
> arch/arm64/kvm/mmu.c:transparent_hugepage_adjust() {
>     ...
> 		gfn &= ~(PTRS_PER_PMD - 1);
> 		*gfnp = gfn;
> 		pfn &= ~(PTRS_PER_PMD - 1);
> 		*pfnp = pfn;
> 
> 		return PMD_SIZE;
>     ...
> }
> 
> Under 2-level page tables (16KB pages with 36-bit VA, or 64KB pages with
> 42-bit VA), PTRS_PER_PMD is 1 while PMD_SIZE is 32MB or 512MB, so those
> masks are no-ops.  pkvm_pgtable_stage2_map() only checks
> PAGE_ALIGNED(addr) rather than IS_ALIGNED(addr | phys, size).
> 
> On any non-PMD-aligned fault in a THP, the unaligned range either fails
> in __guest_check_transition_size() with -EINVAL (aborting KVM_RUN because
> protected_pkvm_mem_abort() only retries -E2BIG), or overlaps a mapping in
> the next PMD and returns -EAGAIN in an infinite fault loop.  Aligning gfn
> and pfn to PMD_SIZE / PAGE_SIZE in transparent_hugepage_adjust() and
> checking IS_ALIGNED(addr | phys, size) in pkvm_pgtable_stage2_map() would
> avoid this.
> 
> [ ... ]

This isn't related to this series, I will make a separate fix.


> 
> > +account:
> > +	size = s2vi.vma_pagesize;
> > +	ret = account_locked_vm(mm, size / PAGE_SIZE, true);
> > +
> > +retry:
> > +	/* undo transparent_hugepage_adjust() and try again */
> > +	if (ret && size > PAGE_SIZE) {
> > +		s2vi.vma_pagesize = PAGE_SIZE;
> > +		s2vi.gfn = gpa_to_gfn(s2fd->fault_ipa);
> > +		s2vi.pfn = page_to_pfn(s2vi.page);
> > +		goto account;
> > +	}
> > +
> > +	if (ret)
> >  		goto unpin;
> > +
> > +	kvm_fault_lock(kvm);
> > +	if (mmu_invalidate_retry(kvm, s2vi.mmu_seq))
> > +		ret = -EAGAIN;
> > +	else
> > +		ret = pkvm_pgtable_stage2_map(pgt, gfn_to_gpa(s2vi.gfn), size,
> > +					      __pfn_to_phys(s2vi.pfn), KVM_PGTABLE_PROT_RWX,
> > +					      hyp_memcache, 0);
> > +	kvm_fault_unlock(kvm);
> > +
> > +	if (ret) {
> > +		account_locked_vm(mm, size / PAGE_SIZE, false);
> > +		if (ret == -E2BIG)
> > +			goto retry;
> >  	}
> 
> [Severity: Medium]
> Could charging PMD_SIZE / PAGE_SIZE pages before checking
> pgt->pkvm_mappings temporarily over-charge mm->locked_vm and churn
> mmap_write_lock(mm)?
> 
> Donating a single page (or splitting a PMD via
> __pkvm_pgtable_stage2_split()) leaves the host stage-1 PMD intact, so
> get_user_mapping_size() keeps returning PMD_SIZE for later faults in that
> PMD.  Each fault charges PMD_SIZE / PAGE_SIZE pages under
> mmap_write_lock(mm) while waiting on and holding write_lock(&kvm->mmu_lock),
> which can push concurrent faults or VMM mlock() calls over RLIMIT_MEMLOCK.
> 
> When pkvm_pgtable_stage2_map() then returns -E2BIG, this drops
> kvm_fault_lock(kvm), takes mmap_write_lock(mm) twice more to uncharge all
> pages and re-charge one, and re-acquires write_lock(&kvm->mmu_lock) (plus
> a fourth mmap_write_lock(mm) if the retry hits -EAGAIN).
> 
> Pre-checking pgt->pkvm_mappings before accounting, or retrying at
> PAGE_SIZE under the same kvm_fault_lock(kvm) and uncharging the excess
> pages once, would avoid the extra lock acquisitions and over-charge.
> 

This is a retry path that should never be hit unless the VMM has played games
with the mappings. So it doesn't feel like optimizing the number of times we
take the mmap_write_lock() is really important...

> > diff --git a/arch/arm64/kvm/pkvm.c b/arch/arm64/kvm/pkvm.c
> > index edc5416bbd8a5..0342f8e93b6df 100644
> > --- a/arch/arm64/kvm/pkvm.c
> > +++ b/arch/arm64/kvm/pkvm.c
> 
> [ ... ]
> 
> > +		if (mapping && mapping->nr_pages == 1 && size > PAGE_SIZE)
> > +			return -E2BIG;
> 
> [ ... ]
> 
> > -		ret = kvm_call_hyp_nvhe(__pkvm_host_donate_guest, pfn, gfn, 1);
> > +		ret = kvm_call_hyp_nvhe(__pkvm_host_donate_guest, pfn, gfn, size / PAGE_SIZE);
> 
> [Severity: Medium]
> Should protected_pkvm_mem_abort() also fall back to PAGE_SIZE when
> __pkvm_host_donate_guest() returns -EPERM or -EINVAL for a PMD_SIZE
> donation?
> 
> pkvm_pgtable_stage2_map() only returns -E2BIG for overlaps in the current
> VM's pgt->pkvm_mappings tree.  If a sibling subpage of a swapbacked THP
> (such as memfd) is not PKVM_PAGE_OWNED, __pkvm_host_donate_guest() ->
> __host_check_page_state_range() returns -EPERM (or -EINVAL across memblocks).
> 
> Because protected_pkvm_mem_abort() only retries on -E2BIG, KVM_RUN now
> fails on a host-owned page that succeeded at PAGE_SIZE before this patch.
> Retrying at PAGE_SIZE on -EPERM and -EINVAL when size > PAGE_SIZE lets
> the faulting page succeed while still failing if it is not host-owned.

That would mean two VMs are sharing the same mappings? Is any VMM doing that? It
feels to me for protected VM we'd rather be quite restrictive... 

-- 
Vincent


> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203115209.1690207-1-vdonnefort@google.com?part=24
