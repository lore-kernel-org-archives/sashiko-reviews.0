Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670286;
	b=k3JDjWQQnqVx2wkQLrzyfplDS9avBRtinwLm8E4wL3EdEtEt7TxH9qQOM5aGNUAbuXLh
	 Ku5HmruhzOn0lKgd/5DkCLNNvGBGTNYUFV2FxYFdRrhMCcL/TJVbpKfX0nQceZLIS4zUJ
	 HoX2QQ+Yh+O/yJMgfkak7aRfiJmKfhK3M09wnS0srRHzU17W07oiVwCHy/JnVqW9pNUOn
	 BXJFFKg46A3jirE4JxXG3WhUyUugVrqz21Fguv2k+CjHfwhHz6qx72DLdrsB7xdgMmQFm
	 bg/RaaHlSCmAJuNVaP0cOiRqcG5c1r3eb4hbZPSsuAcFRhlvpWVA2EodfoWc6oZKyLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=d/Y7zWf0MemAbATSURnV6Hae8EYAhG6Vye1aKQAVpbI=;
	b=SsD8tR6DRYFJt05rv91H+5Jq5jzEN1HgWSA4tQVIletnk6ZgAJ1ivbD3Y3Qd/B+j8lkn
	 8CYj+5YXEQUbEmtENRrS9GQOBU600Oit7q41YU2gDLShInQO9mMuWZLzH+sgD+61FKCu2
	 d4UTZuo/qSScUqOwdrVCTiCahVKC0jvYzoNGIl24dH7yoVlOetNh/8BoiCW7NhMKja7of
	 KKNNrpZfxsZUW9AxVKCQe53TRPWRpB//BIS6xo0xe8x/RnxIWX/dK0ZT5Db6htI2W0q29
	 RYau9vY7e39P0nMoBbXU3KR7PbppNFoH0xBVuSThRlVEvWflVRytougu8CQRbsD267w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dgXnShCu;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05C7606A330
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 19:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05C7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dgXnShCu
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05b674e3eso87735ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 11:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796670285; x=1797275085; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/Y7zWf0MemAbATSURnV6Hae8EYAhG6Vye1aKQAVpbI=;
        b=dgXnShCut3PcXfPTBanRVJdKtgSfEdt80v5Ham4NqmsX/Qnk/Ve2rysVC1qd9z4lPM
         8t9pvz/A+2VkFFEKJt8vb6K0L7FDjvBpKWL3TqwE2P94UTA6/K57SRSZ863Rn0BWllBx
         8YFoPVKcWal7H5ZE/N8wdtSRJgO0AQJi0Cw9Po9XN7+ousXLJzgMZOkaS+MTXOIgAoON
         ARg8Trdb+B/5QxBglnezyRnJVKQQw7pRlXu+dy3V0A9wEK+rOPi3ShS/q028Alvm3z3i
         f/xTLH7YetZjDA7U5Gr2VlKVSD0773X65U1fTgerN3FSxhZJ3NO7Kk2f0WpGg78TX2aA
         j7bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670285; x=1797275085;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/Y7zWf0MemAbATSURnV6Hae8EYAhG6Vye1aKQAVpbI=;
        b=glMlYvP2ww9fplr4X5VJUHTr/yc27QBZb3tVKMyrQDg9tzRju3DHjXXorJz2UvYd+p
         gl7VplP5NAOh9888szO6Q6nRX6NgxXum1ITvfVLnZnz/b8mI3N2hhLFonKNxZj0oJri6
         bAptCgQwaECelT/Gy/vr3C9wWqyADD23RRrKH4XpNxKMdpjRlPXV7kzIo90N0EtKIMv7
         rX2y/mR9+4EsRkHnqe4z5x/dtQ7RcWj1ktiJ6Nd6J3OlGF/DRQIJ7aMlRP/2Hj3ZUJ3b
         M/9EpVaICo+ozr4eOPtkQ5gbFoiVHsOrGVY4oeEuONHSvr5MtQPpVeKvImGQBsXb4eK8
         CUUw==
X-Gm-Message-State: APuU4Z+su1aWEutsR0GHVtrfqrGys/vAgKmiiaUk+8dXo08QWjH6iee5
	HfnzGAbW2Yl0UC8XodOA9CRF3NScL2iQR5iEI6BBm7iMrA1LWbdmxU7MJer6F9O2wJD9Z18nKtw
	YHGUeMLX3xOVcfa5WVeS4A4pCKxArpbcOAoqb464XDbxA1Rg7vHL+kBIP+Ym7gWpP8/fa5yYey6
	pL9z1vAwhdez8ldjQCfIGVa5r0APrlrlJSBeXvi8AFkl4LNtLD
X-Received: from plbkt11.prod.google.com ([2002:a17:903:88b:b0:2ef:ceca:4005])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:fd8c:b0:2f1:98bb:3c79
 with SMTP id d9443c01a7336-2f1ba19739bmr108543785ad.38.1796670284894; Mon, 07
 Dec 2026 11:04:44 -0800 (PST)
Date: Mon, 7 Dec 2026 11:04:44 -0800
In-Reply-To: <sashiko-outbox-254760@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261207172004.23429-1-seanjc@google.com> <sashiko-outbox-254760@kernel.org>
Message-ID: <axcDTCp9bLbBkJNT@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/mmu: Document that skipping roots when zapping
 children is functionally necessary
From: Sean Christopherson <seanjc@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: x86/mmu: mmu_page_zap_pte() comment misstates 0/1 return
>   value
> --
> 
> commit 708f4790914ce0cfcdb906174a22bd56eefd5e64
> Author: Sean Christopherson <seanjc@google.com>
> 
> KVM: x86/mmu: Document that skipping roots when zapping children is functionally necessary
> 
> This commit updates the comments in mmu_page_zap_pte() to describe what its
> return value tracks and to explain why active roots must be skipped when
> recursively zapping nested TDP child shadow pages.
> 
> > diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> > index b122061b1faba..3a8506e49286c 100644
> > --- a/arch/x86/kvm/mmu/mmu.c
> > +++ b/arch/x86/kvm/mmu/mmu.c
> > @@ -2719,7 +2719,7 @@ static void validate_direct_spte(struct kvm_vcpu *vcpu, u64 *sptep,
> >  	}
> >  }
> >  
> > -/* Returns the number of zapped non-leaf child shadow pages. */
> > +/* Returns the number of child shadow pages that were added to invalid_list. */
> >  static int mmu_page_zap_pte(struct kvm *kvm, struct kvm_mmu_page *sp,
> >  			    u64 *spte, struct list_head *invalid_list)
> >  {
> 
> [Severity: Low]
> Does mmu_page_zap_pte() actually return the number of child shadow pages
> added to invalid_list, or only a 0/1 boolean?
> 
> Its only non-zero return path returns the result of
> kvm_mmu_prepare_zap_page(), whose return type is bool and truncates
> nr_zapped from __kvm_mmu_prepare_zap_page() to 1.  When a non-leaf nested
> TDP child shadow page has orphaned descendants, multiple pages are added to
> invalid_list, yet mmu_page_zap_pte() still returns 1 instead of the count.

Well that's just annoying.  I guess I swizzle it to return an int in v2.
