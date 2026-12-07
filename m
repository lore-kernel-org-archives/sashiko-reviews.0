Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637008;
	b=oK9+dDhend+SHA6jTUYtwas8B3E7dwLDp9bOO5viLV+KfRXJH7Qqyb0fmX/Be62JZ+G4
	 TGrSbVQe3cLQdqQY+4jlEYnWuubQC76RqcDF6un1f7RFI17/EPhB0ZcmuWLrVh/Uo9Gzd
	 aEp5UCB1SbtB4EnVYJ69nZfOhnj+bamLQSDJZi4VIRxulg/OooGD99a34dyhTbNCr3jWa
	 L1GlS47571KN2d7vkY32XcxPqpfdZ7yVH7kDaep7zDJeszIymAvtmw2abPWM3D8RrAv+1
	 BPmmDDNRaWZtTfOPd49BhJF3gKU+xkv1AS8wfQdOQrxafma0edr80U44sM3LWYHIC9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zpJcmk0rVQkpRBe2jK2BRV/GIBusr4WPkjtHZmLVz4E=;
	b=Yovri5i3/AaHgpwiS2roW5cysi5u7M8nGK3ruHCVM/rgizbriXtDLYoummmBGhSyaA8X
	 By8VO4YSJ0a7YjGlBdVVrrt2Z7GRA5UzgEi9elMD3aT8j2w4MjmbEY5nOipsMCZnVf5v5
	 EPIOQpL/fI3QE5ZP7c0kM63xEM9VBrArKzI0FrZrTc8d0pS3J9GDhj88mAS6+geriNmuK
	 4NnQJsVmxs2CVSGfvL3XCrvuIq+kcmhqFQojdDaooUNlG4vDi3MaNJI3a96gTXZSnt8ZP
	 sh+X+TYjWxPZkVI9jzGlDWTf4upHUobuJcwOYoE+xX27A065o2UgehXojO7OsFpGtUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oFwmR985;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972E1606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 09:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oFwmR985
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so4400685eec.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 01:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796637006; x=1797241806; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zpJcmk0rVQkpRBe2jK2BRV/GIBusr4WPkjtHZmLVz4E=;
        b=oFwmR985O+MrZj7dwZyq0v21Z2xTrfMAQxETOblvGgb+BQRL4JiytONEpHf1rQNB7U
         P3OW5iJt7NY5AV3KgI2BoSkNEj6LpYo87x18Ksq9U9/tyzu6SPikUb7eU33q/SbCJA+B
         Q/f80FWrw267wv7yNp9bHhcA0bF9oexHyYlYI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637007; x=1797241807;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpJcmk0rVQkpRBe2jK2BRV/GIBusr4WPkjtHZmLVz4E=;
        b=zAb2eKMsfSkEPHlhtze1DlpO6viBFk2lZGwpZKfBdIzQoKSrCKngS9Vy97FoVAR6eT
         Ky+Utk+GnlPjuIOVbGDQeJ86rPnkmOHY0FBHq1SPMzbvRCw6SB78IdT+oRbRk+2+pOLs
         B+JiLd0TCI6Vhwi+LZdel66pCw2X7/J40T4XO2kbnmR7YCs9AQmOSKF+6X/Ggkzqa4rn
         X4EQ2zzBb2JvKGeDAdODT8dMsUVuVDDsFhMCZhVYCkuyRJqeVvN2EMZz/9IafO2HpYKk
         Tjqnu8o0ImXjqNe5X/LSJryF94j2UL2scs1PI1kqLp4gXcQbmdpPUoaBtrFNx44oaLo9
         5qTA==
X-Gm-Message-State: AB4q+uG7zZgwGY2P9WwB6k7TitLACpeLikF2LAZJMBuSQo6b52pqzsi5
	FqPdMvj5BhA0ptrSoIpNgsM6KfV5Xj+ietav7PLbvB0YWTh+S/T7ciBTbsESadP6yO+iugI7GIH
	fyww=
X-Gm-Gg: AZFdTZcBjAOrsO/ajdAggRVf4GKjrMubruqP2an3+mjYA6SoBw+4Hwv4VovQVTBTA3K
	YLcj06GUIdYEE/RAP8wKxlBY269v48vOqB9wybpZLLy7MDwmABiRzUaR8FGWeK7x3NqmS1jyp2I
	N6LQx2sazM6X9eD1agbVJ5sr/jATYgHZiI26Yu12bHRtohGYJaBeP8stDr08J6ryHkiB4gGYcB2
	QptyPU9+1lBCNJJDthwwdLNo+B4pfqg2m5w+iDJabphYMHbj47T5VndG157yCxNyQKy8WlJU4Mf
	UX4UxweCiIggo05rAGHRQhU9pAwy5P4xkt3y1FR8YfhkqkpJKA6d0+dqy7YeXVCGeSxx+wzmQMQ
	RyRLw4kPHLkoWSyslnmQAn7lVGNeM8J0staByWtgnb/54sAyzE2ohfj/FkbMNmIV00ZFZ8f0qHU
	jyUaQ5ERW17L8sBcTX7XtQ4bq6t6G3I6MFCgwXHFRhjT86K/+ozzGDK6r9qIdFPdglf4T6qGmAI
	YRfspHT0NCFG/HXDD7MRM4drlMbKUOydu2MeEryUDqX4t3SmxzbxvrvF8ryiQNP/rQkh6cp2Gth
	k5jtxjHTBq/8QNJ/55gJVH9AUTOIqU3GRuwzqdt0ZeR9zgnoJPo0scRw4lJoPJ1dFmxr
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr10025902eec.25.1796637006517;
        Mon, 07 Dec 2026 01:50:06 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm42456526eec.4.2026.12.07.01.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:50:06 -0800 (PST)
Date: Mon, 7 Dec 2026 18:50:01 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 3/5] zsmalloc: add deferred threshold compaction
Message-ID: <axaA94JbzNofI_7f@google.com>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
 <20261206084905.2849666-4-senozhatsky@chromium.org>
 <sashiko-outbox-253625@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-253625@kernel.org>

On (26/12/07 08:49), sashiko-bot@kernel.org wrote:
> [ ... ]
> 
> > @@ -279,6 +281,8 @@ struct zs_pool {
> >  #ifdef CONFIG_COMPACTION
> >  	struct work_struct free_work;
> >  #endif
> > +	unsigned int compact_threshold;
> > +	struct delayed_work compact_work;
> >  	/* protect zspage migration/compaction */
> >  	rwlock_t lock;
> >  	atomic_t compaction_in_progress;
> 
> [Severity: Medium]
> Can compact_threshold and compact_work share a cacheline with
> pages_allocated on some configurations?
> 
> Every partial zs_free() now calls maybe_schedule_compact(), which reads
> pool->compact_threshold (even when disabled at 0) and
> pool->compact_work.work.data.  Meanwhile, concurrent zs_store() zspage
> allocations and full-zspage frees atomically dirty pool->pages_allocated.
> 
> On 64-bit ppc64le 64K kernels (128-byte cachelines, even with
> CONFIG_COMPACTION=y) or 64-bit 8K/16K/64K builds with CONFIG_COMPACTION=n,
> pages_allocated shares a cacheline with compact_threshold and
> compact_work.work.data, causing cacheline bouncing across CPUs.

oh my god...

> Separating compact_threshold from pages_allocated with
> ____cacheline_aligned_in_smp avoids this false sharing while keeping
> struct zs_pool within the same kmalloc-4k slab.
> 
> [ ... ]
> 
> > +static void init_deferred_compact(struct zs_pool *pool)
> > +{
> > +	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
> > +	pool->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
> > +}
> 
> [Severity: Medium]
> Does enabling deferred compaction by default cause compaction to run during
> zram teardown in zram_meta_free()?
> 
> zram_meta_free() frees every slot via slot_free() -> zs_free() before
> calling zs_destroy_pool().  If recent writes or discards (such as
> unmounting a filesystem) left pool->compact_work armed, the bulk frees
> punch holes across size classes and push reclaimable pages past 5%.
> 
> When compact_work fires mid-teardown, async_compact_pool() runs
> zs_compact(), migrating objects that are being freed and contending with
> zs_free() on class->lock.
> 
> On 64-bit builds, zs_free() does not take pool->lock, so
> rwlock_is_contended(&pool->lock) in __zs_compact() never yields
> class->lock.  zs_destroy_pool() then blocks in
> cancel_delayed_work_sync(&pool->compact_work) until compaction finishes.
> 
> Calling zs_set_compact_threshold(zram->mem_pool, 0) at the start of
> zram_meta_free() before the slot_free() loop avoids compacting a pool
> that is being destroyed.

Not an UAF.  But I guess zs_set_compact_threshold(zram->mem_pool, 0)
makes sense,
