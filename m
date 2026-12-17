Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525342;
	b=Tkfb1mWnppkme5Di3nyMysqBA5ZxQqU9UOByIG7bZUiWrK4hu9hodIjsIYv6JQ6tgSVw
	 G/ngxkZtDcf/LZNTxjDOV4Y1yyyB57Jkej/mBqmHvY19MmnES4Y2Y1NOUQsj0tqb1oKJE
	 NcuitnXHOccjipkTT9PRq6la9D0ruCG8sD9aNo2H+yegydhlpYUPLfDXgLNSPKw/7/mkH
	 ubkXlBzSp9/T0o/5mrM7fk4G/vuebVmF3LdEVDl+pY4xQVuJorojU3UdC+lLN08X3xrNC
	 zWEpGg5G4ovhmJvlHXGFvCiFoZh5/60kWrhefkbAcmbCMyG3LfYck7J87plloAPyhrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525342;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Uz2F59m0+VYn206t5ks9QAHz1q/ZVO08WvWR4CbT0QQ=;
	b=RMY/VZ75Z5pFgjZCFiIg0zuc/G8yI8NrdSZoMMy2RgkchTnj0yv11eyCHCUAfPqGmJxa
	 Scv3EfqUKR7TMxYIUDIyN02WK0qKasGkCtdo1Nj+GUsofqRPKUMY+igOM18JsgECRkYyR
	 QDK/J/HuKRVdl28mdBJyj6ud4m/kfTPZ14M1K7LpRDjTPBhSseJ5vEURIvuk4wSX9AgQJ
	 IRh2FywzofyA7wgCpmNx5mdGaW5GB84tcfg07D3lku6qyIkMyjUncJ6s6jr6fN3xNcVIU
	 XwE31EDr08jihMAfVd4POeWP5humvt3YTC8B3ufSRLBcXYT0ytOBFEpYe7ibyJxLyqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfHyUHSB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF32606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 16:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfHyUHSB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4B71F000D9;
	Thu, 17 Dec 2026 16:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525342;
	bh=Uz2F59m0+VYn206t5ks9QAHz1q/ZVO08WvWR4CbT0QQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DfHyUHSBBJroHMKr7Tp8U3twBWH+8yvdaZ2upsIfW1vc3AwXBtSQciPnYyMzcl+33
	 ybtX3Bp54kMnyEe6TaT/csX8Dx+rI6/5GFOJLKh7FjrfCLceJfuZUhOPS7sjrZOSKv
	 eCe0Xn6ezuf0IuTzAz75oRb12NXHMl46hq2+T8NOBtZVRKN+3tMeLPfimghOyCXuDu
	 vPv9oDRT5pCSX3uhard4hrXGyvzw9pcFHWoYVnmgwZQEiva+Ht6YSFQ5rUhxIVeGF9
	 ubzklilCZjAMsGoIhwSFM3IEJMoXg+Wzuld2gMBRGeXG11T1K3IExyRjMq8unGxOcs
	 ZFHBySB2i9uQQ==
Date: Thu, 17 Dec 2026 16:35:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
	Manas <manas@hacktron.ai>
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
Message-ID: <ayQO6l2_dwN-_ppe@gremlin>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
 <sashiko-outbox-275650@kernel.org>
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
In-Reply-To: <sashiko-outbox-275650@kernel.org>

On Thu, Dec 17, 2026 at 04:27:06PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Critical] mm/mmap: dup_mmap() corrupts vm_pgoff on non-anonymous
>   wipeonfork VMAs
> --
>
> commit 1952c993644e8c9ac375abb73e72731cd6249df0
> Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on fork
>
> This commit resets vm_pgoff and the anonymous page offset to
> tmp->vm_start >> PAGE_SHIFT for VMA_WIPEONFORK_BIT VMAs in dup_mmap().
>
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 7618e72766a52..0471c8d41b713 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
> >  			 * don't copy pages for the current vma.
> >  			 */
> >  			tmp->anon_vma = NULL;
> > +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> > +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> >  		} else if (anon_vma_fork(tmp, mpnt))
> >  			goto fail_nomem_anon_vma_fork;
>
> [Severity: Critical]
> Can calling vma_set_pgoff() unconditionally here corrupt vm_pgoff on
> non-anonymous special mappings?
>
> madvise_vma_behavior() only checks vma->vm_file and VM_SHARED for
> MADV_WIPEONFORK, not vma_is_anonymous(vma).  An unprivileged user can
> therefore set VM_WIPEONFORK on special mappings like [vdso] (installed
> with vm_pgoff == 0 and non-NULL vm_ops), even when sealed.
>
> On fork, dup_mmap() then overwrites tmp->vm_pgoff with
> tmp->vm_start >> PAGE_SHIFT and skips copy_page_range().  When the child
> faults on the mapping, special_mapping_fault() walks sm->pages for
> vmf->pgoff entries.
>
> On architectures where sm->pages is not NULL-terminated (such as arm64's
> vdso_pagelist in __vdso_init()), this walks out of bounds into adjacent
> kernel memory and can pass an arbitrary kernel word to get_page(),
> causing kernel memory corruption or a crash.
>
> Guarding vma_set_pgoff() with if (vma_is_anonymous(tmp)), matching
> dontunmap_complete() in mm/mremap.c, would avoid corrupting non-anonymous
> VMAs here.
>

Sigh we will never be rid of 'special' mappings :) (this time VDSO, et al.)

Will respin with something like this.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org?part=1

--
Cheers, Lorenzo
