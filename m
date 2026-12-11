Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958975;
	b=V7DK+Av7TWDnC887ZsDtRbN/RWeof/LRTZBH1d3RXiIvHCDQ7UGTzw2SaJhfxWYJf3wk
	 xMm5+OioTPzU2mHl4Nc0Hx7NxJVF7piDnYwlh3X7eLH5Fb0PuYiDkdtH6VtC9UGqSRsSj
	 wAXgJ7k9SMuCF/GG/eDlQHqWPdPp2M1+I0vqUJagNhCc77jA3h1nRCOZ4B06wfb2hROrx
	 x5cJIqcqr6T7K/92LIZr/a//c433frhvIYoHmk23rN/NuvZuFMQy7JdaIO6uMBRm8suoC
	 uAcWoK8Jwnw7+ZxTlNlbMWjmWeWSW4HAFRteTdOmIIaT0eul1/jjeLynADSIKpWNDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958975;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=soG3yGc7CGVuPLzPv78o8xbUUIo0cafQ9H2FWr17osI=;
	b=tzgAzmEImHDO2Ygukd23YrLy7NpVr4vm172Tkec2/Yvn8qZKXz5lvRBmxRekbuwG+zd9
	 TmAYi4XGkzO+9aU6EZOGCizSkrENSpiOpIwPdMSrCzYC33d12+k7lRpa6USGDv2yuqmHB
	 pIagW4oR6AcGFWTuyyJrzj1kTIbR3P/n8TAIpIH/5prJotCF7d5VMY3CorTZxXiq8gCS3
	 2/D4DgLyymWGkYmhNVMVxHKS9y3XxWoEPrOjHeUoLni/fnDIrQHQfMFH8LZTRDKjUb5+2
	 AhsN81zjgCDEDvf/5S8CAQqjL00STIUhY8XgSMMCvDAzsirpxd17rW6tE37nIT1Paow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LmKxlJbB;
	arc=none smtp.remote-ip=95.215.58.95
Received: from mta1.migadu.com (out-95.mta1.migadu.com [95.215.58.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F28606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LmKxlJbB
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=0YZAFBQZtZh/jJ1AiqJi9KqM4Z3hC4r0fWrEawMdjmw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796958972; v=1; x=1797563772;
 b=LmKxlJbBcHL0jcrObMWZqdd5IqhIscRbYMpMnMhaV2IkLyGdS4JjQPVegGhQwR/pR5thx44Z
 STRQKa/bJ+zokCONgBLqv/3vPzNnRmrCmadTroFrZvY8MqGXCzwXOTHRArFQiZreGZ7O4EHex3W
 imEnTQMqGKndEOQGH90hjFUs=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 50d9f2e1f46f3158;
	Fri, 11 Dec 2026 03:16:12 +0000
X-Mizu-Trace-ID: 50d9f2e1f46f3158
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 03:16:06 +0000
From: Hao Li <hao.li@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: vbabka@kernel.org, harry@kernel.org, akpm@linux-foundation.org, 
	cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev, 
	linux-mm@kvack.org
Subject: Re: [PATCH slab/for-next 2/2] mm/slab: simplify conditional logic in
 new_kmalloc_cache
Message-ID: <axtnb0CfWOivwoac@fedora>
References: <20261210124722.154275-1-hao.li@linux.dev>
 <20261210124722.154275-3-hao.li@linux.dev>
 <sashiko-outbox-261769@kernel.org>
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
In-Reply-To: <sashiko-outbox-261769@kernel.org>

On Thu, Dec 10, 2026 at 05:44:14PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: sysfs unique ID collision in sysfs_slab_add() for
>   KMALLOC_NORMAL
> --
> 
> commit cba6402a0d073bf46de5de54db22de812a285856
> Author: Hao Li <hao.li@linux.dev>
> 
> mm/slab: simplify conditional logic in new_kmalloc_cache
> 
> This commit simplifies the SLAB_MAY_ACCOUNT and SLAB_NO_MERGE flag
> assignment in new_kmalloc_cache() and stops setting SLAB_NO_MERGE on
> KMALLOC_NORMAL caches when memcg kmem accounting is enabled.
> 
> > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > index b369b1d9c28da..14871e2cd99a3 100644
> > --- a/mm/slab_common.c
> > +++ b/mm/slab_common.c
> > @@ -1024,21 +1024,17 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
> >  		flags |= SLAB_NO_MERGE;
> >  #endif
> >  
> > -	/*
> > -	 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
> > -	 * KMALLOC_PARTITION_CACHES cache and not aliased with any other type,
> > -	 * make sure it's never merged with any other cache.
> > -	 *
> > -	 * In other cases the kmalloc cache may end up being used for a
> > -	 * __GFP_ACCOUNT allocation so mark it as such. The exception is a
> > -	 * KMALLOC_NO_OBJ_EXT cache.
> > -	 */
> >  	if (!mem_cgroup_kmem_disabled()) {
> > -		if (type >= KMALLOC_PARTITION_START &&
> > -		    type <= KMALLOC_PARTITION_END &&
> > -		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
> > -			flags |= SLAB_NO_MERGE;
> > -		else if (!(flags & SLAB_NO_OBJ_EXT))
> > +		/*
> > +		 * 1. Unconditionally set SLAB_MAY_ACCOUNT for
> > +		 *    KMALLOC_RECLAIM, KMALLOC_DMA, and KMALLOC_CGROUP.
> > +		 *
> > +		 * 2. For KMALLOC_NORMAL, only set it when slab_tiny is
> > +		 *    enabled.
> > +		 */
> > +		if (type > KMALLOC_PARTITION_END && type != KMALLOC_NO_OBJ_EXT)
> > +			flags |= SLAB_MAY_ACCOUNT;
> > +		else if (type == KMALLOC_NORMAL && slab_tiny_enabled)
> >  			flags |= SLAB_MAY_ACCOUNT;
> >  	}
> 
> [Severity: High]
> Does removing SLAB_NO_MERGE here cause sysfs name collisions in
> sysfs_slab_add() for KMALLOC_NORMAL caches?
> 
> With memcg kmem accounting enabled and default settings (slab_tiny_enabled
> false, CONFIG_HARDENED_USERCOPY=n, CONFIG_KMALLOC_PARTITION_CACHES=n),
> KMALLOC_NORMAL caches now have neither SLAB_NO_MERGE nor SLAB_MAY_ACCOUNT,
> so slab_unmergeable() returns 0.
> 
> Meanwhile, __kmem_cache_create_args() sets SLAB_MAY_ACCOUNT on every named
> cache.  Because SLAB_MAY_ACCOUNT is in SLAB_MERGE_SAME, find_mergeable()
> does not merge named caches with KMALLOC_NORMAL, leaving both caches
> separate and mergeable.
> 
> In mm/slub.c, sysfs_slab_add() calls create_unique_id() for every mergeable
> cache, but create_unique_id() does not encode SLAB_MAY_ACCOUNT.  A
> KMALLOC_NORMAL cache and a same-sized named cache therefore generate the
> same sysfs ID (such as :0000064).
> 
> The second kobject_init_and_add() then fails with -EEXIST, triggering
> boot-time sysfs_warn_dup() warnings (which panic with panic_on_warn=1) and
> leaving /sys/kernel/slab/ entries missing.
> 
> Keeping SLAB_NO_MERGE on KMALLOC_NORMAL when it lacks SLAB_MAY_ACCOUNT
> avoids the collision without changing existing /sys/kernel/slab/ names.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210124722.154275-1-hao.li@linux.dev?part=2

Oops, this is indeed an issue.

To fix it, this patch would need to be based on top of Harry's series [1].
With patch01 merged and the resulting condition already quite clear, this
cleanup isn't worth the extra churn. I'll drop this patch.

[1] https://lore.kernel.org/linux-mm/20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-1-7c680f02a734@kernel.org/

-- 
Thanks,
Hao
