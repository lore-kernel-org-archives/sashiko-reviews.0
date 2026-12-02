Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207182;
	b=42m4uwTwRblRAalhivlbZj/bMGy9vZ9Qtgo9Bga6M7qB57bkJAqwg5Y2T8i6lAyh2zcM
	 0NMN2a8EMTuJiyWsJ8XwijAUjf7GM081SZy4yxnsdWDH0B+vvYnlxxmbiKKim3RMfYmzU
	 024ATnsOA45T93uSKkekbiasnC3HluUYZSIVV2ErJXop3ExVQefjQMqd/HN0pYZAgrPHn
	 4KzG9kKULCaBfintOCs5xG7+OASyQsVCRPHdUy+crLT+L/5681C2AYJU9jOoQGe2/aSmh
	 /GLQJnxYX4E3JQpiU440XT2p8FrlVNNL6sPtbveV1ke0TltpvsEkc+OHqYkAuB5wprA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Zx7ZLtwvUFzt0lO6fICBgbE9aX6Fb7a1/R101HO3TDE=;
	b=3h76xhoaJrjSfVQ8Qa/GbYaJWAjKtNfAM7EnqCcD/R1+c6SmaylmJG5dcvD3D6JoGbci
	 OL6fdDm5tbqqvvU6Xjeej9yawlY/bIn1GWy5+tUUyNK4j2DL3GvrXdgyaCA56aADJ8whd
	 sMKI4CMBwwyApHqYYBrvFbbNGRzgUHZP55ENfCyC4OblAJR1eo/eSvWaLvz4EO42PB1ft
	 rwQNFsDdwwgVMbi6uWW5YJL8fj88KDEQ9rjkcb1GPAucNfOSyAXw/G23ZwEGSubiuJx5+
	 /Mid+NOmtsd6HhPVLBQczfnme0CFX1SiGXc3oxDXrFnHeFfFIEkQV1sxQMaadJakyAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Rd/ZF0eY";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23529606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 10:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23529606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rd/ZF0eY
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7726065f8f.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 02:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796207180; x=1796811980; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zx7ZLtwvUFzt0lO6fICBgbE9aX6Fb7a1/R101HO3TDE=;
        b=Rd/ZF0eYipsNi3SkF31IpKOUxVJxH2AyLhef9CnqD+ywv20xT/tGUNfnYx3aaUIIFo
         RjcVGxbFThb5Ya8fpGCei3Sxx7+cbsvosx3QQgbXRTAUlwz+Nm4X+rxn/AQE05RZuce1
         MHUiJXmfBlXv3BUnbZ7xUb5LPwsgQRH5wZhnhGppGoHyk3Nc/bMlRoRNM0jV9mXwgeyu
         db8OCtnZnPeThg8EufUsENY5WrcRzXQ5Djy1BWEm7w0IjasgwxQkV4hb+f74Srsc3PvN
         hKQOK/AIMxNjD3CfhZJ5fIGHy7KLwAwVDm1lMhRfXL5riAGJcTxo5e5uP7kw4z0M3la8
         wM9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207180; x=1796811980;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zx7ZLtwvUFzt0lO6fICBgbE9aX6Fb7a1/R101HO3TDE=;
        b=Rsv2hCwOHRpGK5mr9lTCwkIA8J1CQt2hNohTCLks1Pxu9ChTN5aop/2VSviaaVcWm3
         6EwWiL+eguuCzTBI+2oXxxz4VZR18LsoFOWNvBVWB7Grrr1oAzOcK2pKomfdUx0XVDyl
         ae1qUgfyToSPEPk/rAsgLhepbKQ/Q1Dt+2AEew8Qogx0bhfZsNWY10W2IPKVsTAkn9lR
         uI1d0OjCuXByeydhBiD/VIKCn45zj0FzYktIoc+e6r/b3crAG6qyaAt/dqh6VVrJxRXJ
         ROJAFG4c89Bz6lNrGKPR7mMeEkfE/dDIwLDxQpj/he0qyEDkIyjIdmFFgexU0S2z0VNU
         i6Rg==
X-Gm-Message-State: APuU4Z8hidFBow41ijicGrn6gPe/5FHSLPfXss2pLXP0fzqqa5sGoYkH
	wEnzMqxjg4XrUpGaK8SeFpWFAE1mzgM647U/6R6kdSskAExyfb9LGeLk4fZgkcDlS5DRY6IHwG/
	k95xXDg==
X-Gm-Gg: AZFdTZfUYBXe50WqeuBPIE/PUQ6eWDQcHYeKllVwzDBs9D6yxAX0+wg92DTjnUFsaFL
	7GM6WGtz43vDTRbSi7T100tSloWb4/LzHshJOlErYQ3d4vWBA7KTJ5fx1/2v8RyJreFw50sc0W5
	vaa0JCZeAxSM0832NRm5i32Cx+M3IffmlEAgaIjl3DcxOfKrFmPuV6cMURltSeb1kpN46JKmeEe
	awIvK88w4nK7YK6QCqnxvocpSEKrM6pAAJgnjHfR8iKZyJxDSnPufj/V5soPGXD3/jcuTnkXKaB
	RNW8T+nfDSSunNIpWEczKOgDa/lGkFczsM51X6Yi+Fqt8BguA5d3RAbzl2CxL0cEOogufZRkLjY
	mLtp0HTiNCM4WTqWONnwlp6hcAsTW2gXblpENlS4NHYuu5LMlISbhe+6vIT6Z6jiVBbsYicVGG5
	jHWpt7+e+ii82QJmKAt6TMAw4g9BCYPeUuHXmFgvtvse9/9q//tz5V3ZgnVn/dhW0tkte0/5mLk
	jgOucetzBhj+LhHM/IMqaP8yfdqNOEDtnfn+mibfsOwNk/LPawr+DZYRj9bLx0vg0erV14fcWNA
	OIcFdzRvFBWLt6g5hsGSjy9mhFF3vtLNc+qczF4/XdkJo0wGbh3xWYii2ZNXSaZniTHathI+sSv
	Ludocis4RDTexnq1UWfGq
X-Received: by 2002:a05:6000:2681:b0:4a7:dcc2:a36f with SMTP id ffacd0b85a97d-4aa5a2dc7bfmr103920696f8f.26.1796207179997;
        Wed, 02 Dec 2026 02:26:19 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78429891f8f.58.2026.12.02.02.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:26:19 -0800 (PST)
Date: Wed, 2 Dec 2026 10:26:16 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v5 25/25] KVM: arm64: Stage-2 huge mappings for protected
 VMs
Message-ID: <aw_ySIAMK9X04Cf7@google.com>
References: <20261130155710.2371874-1-vdonnefort@google.com>
 <20261130155710.2371874-26-vdonnefort@google.com>
 <sashiko-outbox-241597@kernel.org>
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
In-Reply-To: <sashiko-outbox-241597@kernel.org>

On Mon, Nov 30, 2026 at 04:38:59PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: repeated PMD locked_vm over-charge in
>   protected_pkvm_mem_abort()
> --
> 
> commit 941a975a4322f6921d62e29967a4f68fd50e4378
> Author: Vincent Donnefort <vdonnefort@google.com>
> 
> KVM: arm64: Stage-2 huge mappings for protected VMs
> 
> This commit enables PMD-sized stage-2 block mappings for protected VMs
> when the backing host stage-1 mapping is a THP, falling back to a
> PAGE_SIZE donation if the PMD range overlaps an existing smaller mapping.
> 
> > diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> > index 1db10d8d6db73..df8ec7c798ddc 100644
> > --- a/arch/arm64/kvm/mmu.c
> > +++ b/arch/arm64/kvm/mmu.c
> [ ... ]
> > @@ -1893,26 +1872,83 @@ static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
> [ ... ]
> > +static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
> > +{
> > +	struct kvm_s2_fault_vma_info s2vi = {};
> > +	struct kvm_vcpu *vcpu = s2fd->vcpu;
> > +	struct kvm_pgtable *pgt = s2fd->mmu->pgt;
> > +	struct mm_struct *mm = current->mm;
> > +	struct kvm *kvm = vcpu->kvm;
> > +	unsigned long unaccount;
> > +	void *hyp_memcache;
> > +	u64 size;
> > +	int ret;
> > +
> > +	hyp_memcache = get_mmu_memcache(vcpu);
> > +	ret = topup_mmu_memcache(s2fd->mmu, hyp_memcache);
> > +	if (ret)
> > +		return -ENOMEM;
> > +
> > +	ret = pkvm_pin_user_pages(s2fd, &s2vi);
> > +	if (ret == -EHWPOISON || ret == -EAGAIN)
> > +		return 0;
> > +	else if (ret)
> > +		return ret;
> > +
> > +	size = s2vi.vma_pagesize;
> > +
> > +	ret = account_locked_vm(mm, size / PAGE_SIZE, true);
> > +	if (ret)
> >  		goto unpin;
> > +
> > +	kvm_fault_lock(kvm);
> > +	if (mmu_invalidate_retry(kvm, s2vi.mmu_seq)) {
> > +		ret = -EAGAIN;
> > +	} else {
> > +		ret = pkvm_pgtable_stage2_map(pgt, gfn_to_gpa(s2vi.gfn), size,
> > +					      __pfn_to_phys(s2vi.pfn), KVM_PGTABLE_PROT_RWX,
> > +					      hyp_memcache, 0);
> > +
> > +		/* undo transparent_hugepage_adjust() and try again */
> > +		if (ret == -E2BIG) {
> > +			u64 ipa = ALIGN_DOWN(s2fd->fault_ipa, PAGE_SIZE);
> > +
> > +			size = PAGE_SIZE;
> > +			ret = pkvm_pgtable_stage2_map(pgt, ipa, size,
> > +						      page_to_phys(s2vi.page),
> > +						      KVM_PGTABLE_PROT_RWX,
> > +						      hyp_memcache, 0);
> > +		}
> >  	}
> > +	kvm_fault_unlock(kvm);
> >  
> > -	write_lock(&kvm->mmu_lock);
> > -	ret = pkvm_pgtable_stage2_map(pgt, gfn_to_gpa(s2vi.gfn), PAGE_SIZE,
> > -				      page_to_phys(s2vi.page), KVM_PGTABLE_PROT_RWX,
> > -				      hyp_memcache, 0);
> > -	write_unlock(&kvm->mmu_lock);
> > +	unaccount = (ret ? s2vi.vma_pagesize : s2vi.vma_pagesize - size) / PAGE_SIZE;
> > +	account_locked_vm(mm, unaccount, false);
> 
> [Severity: Medium]
> Does charging s2vi.vma_pagesize before checking for overlapping stage-2
> mappings cause repeated PMD over-accounting and double mmap_write_lock(mm)
> acquisitions across a partially mapped THP range?
> 
> When a 2MB guest IPA range already has at least one 4KB mapping in
> pgt->pkvm_mappings while the host stage-1 mapping is a PMD THP,
> get_user_mapping_size() still returns PMD_SIZE because donating a 4KB page
> leaves the host stage-1 PMD intact.  Each subsequent 4KB fault in that 2MB
> range charges 512 pages under mmap_write_lock(mm), hits -E2BIG in
> pkvm_pgtable_stage2_map(), falls back to PAGE_SIZE, and then takes
> mmap_write_lock(mm) a second time to uncharge 511 pages.
> 
> Across the remaining faults in that 2MB range, mm->locked_vm is temporarily
> charged up to 511 + 512 = 1023 pages for a 512-page region, which can cause
> spurious -ENOMEM fault failures when RLIMIT_MEMLOCK is sized to the VM memory.
> 
> -- Sashiko AI review ·
> https://sashiko.dev/#/patchset/20261130155710.2371874-1-vdonnefort@google.com?part=25

No accounting would leak.

For anonymous memory if a THP overlaps an existing PTE-level mapping, then the
VMM has played games with the mappings and I believe it is alright to punish it.

What could be slightly improve is to fallback to PAGE_SIZE if
account_locked_vm() fails with PMD_SIZE... but that would make unaccount more
complex.

-- 
Vincent
