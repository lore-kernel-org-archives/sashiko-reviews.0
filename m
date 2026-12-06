Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537190;
	b=Fkw+ks2JrkUkL6lGpkbBPEYkwKX0bF23n0tFBXTqZr0fhU7YQD57E6IfBqcsWwPxs+gO
	 qnkWA+3+z7hM/9OIpid/AV3fWYEyFZTvpTqX+NUytwuBTud3mTK1HDXWAOLiGzfSi6gIn
	 GTXjwkTjq9+g/E7M6QOoEUH2P23EFBA+H6/FEuNi0S3hNy84kDyuWI7G5Pi8NJRC7EymV
	 IN2RyX1yLWd7RpSOoWefHODSokGJ2A0UU6jyad8d8c8vEXK+ZHdc8w+2N/M2shZ2GFKCA
	 wysLI/14rRYk4NVznpBBSH/pTTp2auUhsxIO9Sd266gbI9VizGUCsekAwIl+CKAqIPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=V6mOcTrMyo+qFJrHYt17LhPMtt8MBkd7TxL8D6khYas=;
	b=Z2ndwIFZ/z/roA46wGPTPCjaGNwoym+oA/28+eAbemNnq3HZwjqZ4zLezNgyDbTKry7g
	 ycBBbukBZJHDuhOpOBEa4S9pHuku4JoEEFjCLSQmhHj9ZCDM+G5/vRtJS6RhRZfOPrWcU
	 l5f3cpVbsD603KUPP9xTSFc/eum9JicVI90UaT/MJBzDnmXo+Y1qxzGNJGo5u1fOWU5Eh
	 j/M0n1uYfupGAsDMMCul1nIvIkEs8kNfPHvbgzajJ2yApp85EYpszEdQOGDy+XGwR2yYy
	 WY9y1IznsRVz8T/esJOx6rFU+VR3mX7CDpipSAgeeFaluKs0OjvLYQgZKnI7DafY4fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VGWRZvU1;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46B3606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 06:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VGWRZvU1
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so3402417eec.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796537189; x=1797141989; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V6mOcTrMyo+qFJrHYt17LhPMtt8MBkd7TxL8D6khYas=;
        b=VGWRZvU1THiwU9lpVL10MijH+Z6e6tXIofn6G0Dyw4r7Dsd7Id+D3GmePSVtaNfwaX
         CTQX0LNf3uIjREVmAQFsYt6X/TxDtnQtbV5rvOzJ23p4/eXNxuqJUJUXzxt9gMOUkmg7
         DrsodxdLlzWYf7RGtNUi8Ck8yY4sEW6g64Rvo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537189; x=1797141989;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6mOcTrMyo+qFJrHYt17LhPMtt8MBkd7TxL8D6khYas=;
        b=X/1gwSgfA2MQp+LaiRh1H1I8Ri29OlpraMby1munHhruLaEHMBDEdpW9+zoAaAQesR
         T+pDNTUr2WIdEMKaaPAtEaKaF+qHcW3AJoPiS+XWA5M+bWaXGzi+8Rg9PGMZh12MHW9u
         njIXjRfmvwGU2+G07n6ZEZJXUNHrlBX6bYfGgb6FNWiUo+LneqHHaW0smtPAScrPLEWa
         vCINERpikBZmHflgNw47TVDvLOhBqicO+O2vBMSs3TGu0fGkhX6m3Nrl5GNVdF+qaHD7
         e8pNoea1VyeCL9g/cFPikvfydoy1U4JmYbTEOOh0jPErXEdKnYkLwcfaeN0hixoG+YnQ
         eUng==
X-Gm-Message-State: APuU4Z9WGf+Djq+/tRZnrr96alhEOpiQw7cxwPrgVW7k/SL/dTacuZ5/
	JglKZyoNtM0bL8NGObWlcuS40RrmYUt64gajgr69lsDONIZvzqMLVphYMF6aQILrhZYUUoTeC4x
	/oiw=
X-Gm-Gg: AZFdTZflJE+fthTHFGd3XoY0M7hi/CbVQw2sOIT3BRpGJaVxjNXvkcyN54ZXmNIyTQ8
	2a4BhAAKugkY5ru5tRBLesgu2lXH5xGZORReGZL/603rTqcIxeM1d3+/ITR8yNpf32cTxckrdqx
	InyHsvBTxdVcRxxCcyzaWzX4Z3KXNccQoowvTtx9UgBZzH8UzVp6pFYskXWT2TEQgGdpuUkLnMJ
	IBwqsLCAESmbfsEcRpdTW2RogVQQ4zxkeVHf5o4opi28V01XTg8EVT2DzZEEau/GJpHo5cbaK25
	Cebtli/MKczZiOdgbj4d/746l/uLBTQl0IeZbVYdf/PeGCfk6bq37qu2zy6RQDsuzWBG6mKz2de
	8wDP7ReXMqWrBy9Mk40zmXXXMFmIgaIs+EOkp17wl1XdfSlrBWgvjzd5vS590aVs0PRjrYPzUao
	nr1anGmuIw3JRfA5sH/GekjDMaVenwfrgAofgk+GwvwPojtmgowKYB1jp4BVP502QlxpyAnW0so
	wYYeX5ECe06opwtXYnRVdnCAfd7fpAp95YmzJheajshNOhO4DW3hDrCAWFhTVVq2inBdiyYwWjO
	dtF2Ac9Q8q11H1qbJHcBKQ7bUXyfvou78FubVvKjI6XVAwHyFiDfZehldUoaQGQVpu9Q
X-Received: by 2002:a05:7022:e80d:b0:1b2:41af:c21c with SMTP id a92af1059eb24-1b5d711b4d7mr8961892c88.39.1796537188744;
        Sat, 05 Dec 2026 22:06:28 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm20528017c88.11.2026.12.05.22.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:06:28 -0800 (PST)
Date: Sun, 6 Dec 2026 15:06:23 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH 3/4] zsmalloc: add deferred threshold compaction
Message-ID: <axT6b0lHm44DuS7D@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
 <20261203101411.3609533-4-senozhatsky@chromium.org>
 <sashiko-outbox-249581@kernel.org>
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
In-Reply-To: <sashiko-outbox-249581@kernel.org>

On (26/12/04 10:14), sashiko-bot@kernel.org wrote:
> > diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> > index c0bad8214853f..6c9211d1fae09 100644
> > --- a/mm/zsmalloc.c
> > +++ b/mm/zsmalloc.c
> 
> [ ... ]
> 
> > @@ -276,6 +278,8 @@ struct zs_pool {
> >  	struct zs_pool_stats stats;
> >  
> >  	struct dentry *stat_dentry;
> > +	unsigned int compact_threshold;
> > +	struct delayed_work compact_work;
> >  #ifdef CONFIG_COMPACTION
> >  	struct work_struct free_work;
> >  #endif
> 
> [Severity: Medium]
> Can placing compact_threshold and compact_work here cause cacheline false
> sharing with pages_allocated on 64-bit 8K, 16K, and 64K page kernels?
> 
> On those configurations ZS_SIZE_CLASSES is 256 (8K) or 257 (16K/64K),
> putting pages_allocated, compact_threshold, and compact_work.work.data in
> the same 64-byte cacheline (offsets 2048..2111).
> 
> Every partial zs_free() now reads compact_threshold and
> compact_work.work.data via maybe_schedule_compact(), bouncing that
> cacheline against concurrent atomic updates to pages_allocated in
> zs_store() and full-zspage zs_free() even when compact_threshold is 0.
> 
> Aligning compact_threshold and compact_work (or pages_allocated) to a
> separate cacheline would avoid the contention.

Ditto.  These claims better be supported by evidence.
I can run some benchmarks

> 
> [ ... ]
> 
> > @@ -1498,6 +1505,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
> >  		__free_zspage_lockless(zspage_to_free);
> >  		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
> >  	}
> > +
> > +	/* Created a hole in a partial zspage, check if compaction is needed */
> > +	if (fullness != ZS_INUSE_RATIO_0)
> > +		maybe_schedule_compact(pool, class);
> >  }
> 
> [Severity: Medium]
> Can skipping maybe_schedule_compact() when fullness == ZS_INUSE_RATIO_0
> leave pool fragmentation above compact_threshold indefinitely?
> 
> async_compact_pool() checks the pool-wide ratio pages_to_free * 100 >=
> total_pages * threshold, so freeing whole zspages shrinks total_pages and
> can push existing waste in other classes above the threshold.
> 
> If fragmented non-huge classes sit below 5% alongside many huge-class
> objects (objs_per_zspage == 1), freeing the huge objects always hits
> ZS_INUSE_RATIO_0 and never queues compact_work; maybe_schedule_compact()
> only checks the freed class anyway, stranding pages until a partial free.

No.  Release of a whole zspage is not considered a fragmentation event.

> [ ... ]
> 
> > +int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
> > +{
> > +	if (WARN_ON_ONCE(threshold >= 100))
> > +		return -EINVAL;
> > +
> > +	WRITE_ONCE(pool->compact_threshold, threshold);
> > +	if (!threshold)
> > +		cancel_delayed_work_sync(&pool->compact_work);
> > +	return 0;
> > +}
> 
> [Severity: Medium]
> Should zs_set_compact_threshold() schedule compact_work when enabling or
> lowering threshold on an already-fragmented pool?
> 
> Because maybe_schedule_compact() is only called from partial zs_free(),
> enabling deferred compaction (0 to non-zero) or tightening the threshold
> on an idle pool leaves existing fragmentation above the new threshold
> indefinitely until a future partial free happens.

I'd say no.  There is an exported API to trigger a compaction right
after threshold adjustment.

> > +EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
> 
> [Severity: Low]
> Should zs_set_compact_threshold() have a kernel-doc comment documenting
> its parameter semantics (0 disables, 1..99 is the pool-wide percentage,
> >= 100 returns -EINVAL) and its sleeping contract?
> 
> When threshold is 0, cancel_delayed_work_sync() sleeps and cannot be
> called from atomic context or while holding locks taken by
> async_compact_pool().  The commit message also omits the new
> zs_set_compact_threshold() API and ZS_DEFAULT_COMPACT_THRESHOLD constant.

Maybe.
