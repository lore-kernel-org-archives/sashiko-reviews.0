Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712544;
	b=Gn+sWc/MU1eU8Scy9z3Upuup3PlT3gqIuCTcqoUX8gXhzjg4WQ8elvG/XrjaTFquO4TC
	 +40rII4ArHD8soEMb8sJm/eLV0/PzazoN3MqPw0f9WIiLH7Iqena6SPRnyW9vi9u8NKU0
	 SwntP6C95DB2iULp78BrDBQhlNIjufV58Q+XpB1uh6Ug3wttai6W1YSVvXlHClTqBJLlR
	 OIzrk9Bc6KuR6dwQS0T+e2e/WlWXDCw/pmAvIZO8bAMEHRpVj2fl4szZCVzhmT+yZRf3W
	 jnXNVbj96YWWtB5KLp3nywqESh80EDcprTY1OC9BP/tV3+5sVC2Aeyk0YI1q0xJX/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=A5MzdaQNtGiyP3oVanG90UCnJVJB3eAC8FOhWFc6ZoE=;
	b=GlwxS5QcDKTNPnpjWGZGc0C49Mq7NEV7TZNiSErmriT9FKmtZhFka0leuKsCwNH7U0Up
	 yxBTl1gNxkAXE2SKqWqhpYlXcA9jO5JTctkV2liZZuSjjheCtsGh9JslyylRrzw7o+V2p
	 Dy0mJFNtks3jnESTAwED6PYcral2ShHIDhTS6FUyvtEzhuxjzFy0YkVMgxVAOdoNaTynN
	 TA0yA5uhI7KG4no8qBLtviwpWoIvfogTP8tI8P0gWDqyPac0W0RBgbTAn2W2hJzt1p31r
	 9t85UPf7j1I0vDLfVQbq9Y9AG8SraYrdqSHOBBeiq31cp62HuMSkbsejoWuBv5+JnSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MFHvSHsq;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5611B606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 10:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5611B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MFHvSHsq
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so71998675e9.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 02:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798712543; x=1799317343; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A5MzdaQNtGiyP3oVanG90UCnJVJB3eAC8FOhWFc6ZoE=;
        b=MFHvSHsqi0icfz1p0rxpRTI3M7URWWjdQecnTPrXZp6a6vBt45ugDy3XAcXZ6+MAik
         AKQXEbWipBI0TFEshOsRa9s3yLn1ln+VQ04Ip60DLF0h/+/VK36P5C7OH7U0THNfs2e6
         N+ZKHYYxgA6RoayzTezN1LoJzCnsLCZRMuWiizVlpEMkPK5t6/1LGSn3TpZgI2u6uHWW
         MqXNRFXRLzTXkPBXaoD0pob4MPUOrWOMh6RbX3RVIbCZuHysjkscW229vjXMWS958Abu
         ryrg7dH4JXwf9HTcPKIXWSBRn/kwRR0Mh4Oyoq8UsxHg0jdvjaWl+Eiv75cPkpq3JbWN
         btXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712543; x=1799317343;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5MzdaQNtGiyP3oVanG90UCnJVJB3eAC8FOhWFc6ZoE=;
        b=kebY+K16ulp2+CPaHyxUEUOqcii2Nq/VH8He5uvMDb5MMkPPUJPqQGaOtkSzf0W0VM
         ht5NefjEsluFlA4wIJ75JZFIgx0M6a259LEXHW0z+aJF3VSmVIOA8npn/S/FARW8hiQk
         IMyhtdraLJdmhQHbSalssW9B9uJRfM5AfBoLGcFHQwPoMqr+7nbJa3A3WW8Vcut/8qgq
         yWIMICu/90VR94i76jKh2E71owy60oAUZZ3t8DvC8eejzEBjx8MPpRXLZm95sjTVBvHb
         7fk4yl7cLF2dmkTyRRV7ZcpAuWnSVKHYJxqGIqKz3o/yOEIcOj5DcNPiPyAl7dNTdHfq
         O0Mg==
X-Gm-Message-State: AB4q+uGwxENaATYPrVIA+0CuPZ66eMVZVdHOx281K815xY3//JU/RlkD
	rPFWWVV+cmnFRh5/Xl4jZAvabE6WTOpFEDWoWqCseHu0mA+cWa9MvNSuJII2tBu/akY6nmSpjfn
	RNBAmIcA=
X-Gm-Gg: AZFdTZcSYNMsVYW7arJe34QYhEGwewEO6R+s6hX2jMkt3Y1cMBOJ8k/GlgdQnRE0zYU
	2FBHOYMT000XR4JC3Clb5CmkhrSWFbwxA7qPm6kA4W/3It8gW4oMoi3skyhdoyHdLBlwIfRGgUF
	Sp5CnLWwydz17/Bw7qcpjz5TkGzKTbsc9owSQVFqckjz9KtUmMZ99ySuc9hewPy3k+9lhWvtFnf
	hQNfqO3Nq1nyaaMCOhbdScpJfj97JtR0Jy1D0+Sjl99TDmUzJsHmDnbZLfwfowEwsPu8i/A4vWr
	5mZD8rM/SgWraQ4Kg+OJVEKEtoL29LwsFMozwtm+XolPjpwuJB/Db4sCfnDI0GO/TshnfQ/KL22
	Ps+CvxPGShsaYYgQAma0G4gR4q099Hh64w7Yoip65aTwazbTbU2mLGSRmDL4fuC+sfq6fryjBfc
	v3ojgoo/ys3Y8k7NaBAXsL8ShMV74JNXy6MViHkSrZs8QeAza64reMNb2T9X/uA1hxDAhJb9OFo
	PISaZmVdjKqR38f4mlFxPFi305KnXth1kiEPlORxH9R+F0ldegm7LONWgqQtLDTImXTkEteuoSP
	28DUV5QyYAmE9bzYbCdJFiAtsmPuraR8eTtOPpWEafA8s8OvO0Fwk1AXI2eMZbY174MeklxRsOq
	TOYsXvM1k
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr499782515e9.8.1798712542656;
        Thu, 31 Dec 2026 02:22:22 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm1005147605e9.13.2026.12.31.02.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:22:22 -0800 (PST)
Date: Thu, 31 Dec 2026 11:22:21 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>
Subject: Re: [PATCH 3/3] memcg: do not skip draining completely on contention
Message-ID: <azYs3ZEvA5Rh_0tG@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <20261230095927.237372-3-mhocko@kernel.org>
 <sashiko-outbox-293835@kernel.org>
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
In-Reply-To: <sashiko-outbox-293835@kernel.org>

On Thu 31-12-26 10:00:05, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Is 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining code")
> the commit that introduced this bug?
> 
> That commit only folded the existing drain_all_stock_async() into
> drain_all_stock().  The mutex_trylock(&percpu_charge_mutex) bailout came
> from 26fe61684449 ("memcg: fix percpu cached charge draining frequency"),
> and the one-shot drained guard in try_charge() was introduced by
> b70a2a21dc9d ("mm: memcontrol: fix transparent huge page allocations under
> pressure").
> 
> Should the opening sentence and Fixes tag point to:
> 
>   Fixes: b70a2a21dc9d ("mm: memcontrol: fix transparent huge page allocations under pressure")

Yes, this is a better fit for the fixes tag indeed. I have fixed that up
localy.

> [Severity: Medium]
> Can mem_cgroup_resize_max() fail immediately with -EBUSY when
> drain_all_stock() contends on percpu_charge_mutex?
> 
> Unlike the v2 callers, mem_cgroup_resize_max() has no retry counter:
> skipping continue falls straight into try_to_free_mem_cgroup_pages(), which
> returns -EBUSY immediately if it reclaims 0 pages.  When the excess usage
> is held only in per-CPU stocks with no reclaimable LRU pages, the shrink
> fails on the first iteration without ever retrying drain_all_stock().
> 
> Even when reclaimable pages exist or the contending drainer already covers
> this hierarchy, skipping continue regresses by entering reclaim before
> re-checking page_counter_set_max().

I do not see this patch would be changing the actual behavior much if at
all in that respect. If we had a contention then we simply follow the
same path.

> [Severity: Medium]
> Does returning false unconditionally on percpu_charge_mutex contention
> defeat same-hierarchy drain coalescing?

It doesn't change the existing behavior at all. It just allows user to
retry which was not possible before.
 

[...]

> [Severity: Medium]
> Can __GFP_NORETRY charges fail prematurely with -ENOMEM when
> drain_all_stock() returns false?

Again, not a new thing and the patch doens't make the behavior worse or
different.
 
> [Severity: Medium]
> Do memory_high_write(), memory_max_write(), and try_charge_memcg() still
> trigger premature reclaim or OOM on percpu_charge_mutex contention?

Same reply here.
-- 
Michal Hocko
SUSE Labs
