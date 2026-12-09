Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778615;
	b=naRXPi5u/pGruUNk7ogrp3tqAvPjcotbruRaiazP1URWzOvkVMLIONFD/SzeneLJCmxa
	 MRORfi3AI6OfkLXa6DZQ9UVGKBgypfEl6w5G37cQhT7gv8ORlds1+pHv6phXQXy5UUMr/
	 zKpViZgJru5evrGz45GKM67MYn6zC1cti8CA8KDDWkPhGC6QFhwMo/oYmtr+dn9OdoAGs
	 oiIDdPB1nNiajhVaK51hzBsZch7EcBVpLc2EFgbAC/aPoOwD1chLKgbJu6YVnqKU2j8nQ
	 VhNKh7tdEBYbdwMWj1/1dMUOe8jtO+uYrFN+5UIauxn3V8oEyopVTh5oTYvourFSvJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=0djM9YNzSFNvOwYeooxBdgEuGkCDHNSs4ytyF7k2Kuw=;
	b=k433lGuRPhSCQnSSurrdFXenU/jrSzpiOyoUmawyr1hK56O7rahhZILLKium43CypYa3
	 NzH3et92r5GTxm70zZ7HvbXwOUHvNANZS3h80DgEkUK1hkB22bsq2G1rnl2bJf88zGog0
	 SMaSAhyrFo5t9knHf0AkrgBVHAzE+jv3BNgTE9u0lO5ihQg43SEeneqiFCwIXh86QKUbr
	 DXimUjA1k4smNLGLIMlT4H9RARVUgdwC+abF8cpsLG0TqkSptLeNQ+gcz9FQGMTp9Psw1
	 9gmw5QlXao7J1JG8Vmr3SvsOjGvBW0bYDxzX8ugFH7MyEpM73jYMXH1+mJbMNCkKDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=obFcqES7;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4CF606A698
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 01:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4CF606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=obFcqES7
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db8985419so533427d50.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 17:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778614; x=1797383414; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0djM9YNzSFNvOwYeooxBdgEuGkCDHNSs4ytyF7k2Kuw=;
        b=obFcqES7xLyBAHcwk7clsKJFsEQdtGF6lg//1pQUgZTNwLxNccfkUB5cqofGddndMn
         XXmCmmzpnL+gJpzTa1jXSLcBz7tzx82LfTAl2T7izWO7aRrFBXscXnvgVDOQcq6Mq3IO
         c5pF9YP7YhUH4Z53FWKc3MqOrvQQHS/KCov/0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778614; x=1797383414;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0djM9YNzSFNvOwYeooxBdgEuGkCDHNSs4ytyF7k2Kuw=;
        b=nv/i5q9mI3UV+IhMyoHoQhcC2VbqaWkMFEALpDjnVLTxhDoUefw4ViHM0Crc9Uy5WB
         8tCrxjrp6k0C9p17AO9/7UXK0mt4HdOig4hgdhdFQBlf4k9jX8ejoTFLQiNqPEOZAO09
         Kxp51jpMbjJmeS44cd74bFPlzF8gdKG3AzOp1Sn7/plioSneaAT2qkEgYezEPfTT2Bxi
         p6LXBMco3ZynDFS4SrWC/XsBgrBSGAKN74ydtsqzLtTA7LTHuZYIST4QLMjlHXVw2xH8
         OgrKf44v8CyyPtOQhiwXqgWpaizmW4wPRx07c1VmJVwxC7obJcDnwMqwyHb4qapXR9HU
         O3Zg==
X-Gm-Message-State: AB4q+uGosV/QTpdyARsGxYbIWCsyuUHTqCWUP4d1CWaY0I0T3cKhp5nB
	gxIETprbwo4K7eJi3quL5NLTS6j802OORMWAvDiDFH7PuYEyf+Mqw9Ur38UxXvMgnYOgT9vLVts
	ZUzgzWMg9v7wSNRw=
X-Gm-Gg: AZFdTZcXVy3wypbQCk+OOILgd17ZE3k14ppxDvHgCcfSv+k7bkb6270LMKX4fOvbUtj
	j6rX39wSxsCkZcdhoMqqqf3RyzzyQaIbcVYVQWhvxK46JFNw/Kd7jX70gAfxQ0nes5p6jwiGG/T
	vLaVfnDjzmZ/7FRV1GjTqWEeNv81gcrKTnQGwYqCPw9Ks0CCxUUfvk96fyQV2FL7z/y8Sg56DTh
	ygZ/N4npuXYsn2dGiLf//nwfjbvWlAhzNGZutgKdU7JH88vR3p1N42r/NRVNaXoN8/gbkch5VbV
	jveKCg0A2MP2GQCdCR00e8GCbQM8vCDOzlAOGMbEYwJfw5dm4/is+79sV80BI1BIl8EkrqIFotk
	rSahnGxZ4lfpSCEWKFic69a3308ADlZs6R0H8Ebdt00fCAciHLhvymjAybOXdLLqxqiXRL8Hk6d
	z7L1NJ/fOJ+Z6SXqMhiT5SY8wAdJd0vajUjqK1uhIPKmAV83m/x0QrYnxZUR6MLFxBn9hSasnXO
	ju3o3OiJAlLz1fHAjyS895ptXO9aV8u4qVP9P8URk/g259wVtv3OWiLxIuQYUKO9VInl+RFPzyF
	DDEmPJgwBezDo90QuFgSQZpis9DKOHtvPFh28TX6G+VTGr0hdDQz1Ng03/ZJrvSbWTAM1x9YOe4
	ingLiXJMFCh+pIJfNFfy7sH6y92epZI2233XWM06ZPubj7dpx/uFIrV5ygFPehxzernnrXcAm1k
	R0BmvkrvsC7d8Y+fPjaGmVAbS2ppXPbYfnMXrtG86HdMhc5HJGcws/LtS43BdOc4pb0kVxGK9Wa
	us5ZZHz8QVP/t6m0Z0=
X-Received: by 2002:a05:690e:4087:b0:67d:c638:4a0e with SMTP id 956f58d0204a3-6802d929a35mr587646d50.2.1796778614221;
        Tue, 08 Dec 2026 17:10:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369437sm634116d50.2.2026.12.08.17.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:13 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:11 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-mm@kvack.org, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH 3/4] memcg: cache whole pages in the per-CPU objcg stock
In-Reply-To: <sashiko-outbox-255282@kernel.org>
References: <cover.1796670031.git.chris@chrisdown.name>
 <3cc982520a64babca03cbeb8588bb6eb32ef9336.1796670031.git.chris@chrisdown.name>
 <sashiko-outbox-255282@kernel.org>
Message-ID: <axiqc3qMqlEbf5m5@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Should hot-path slot eviction in __refill_obj_stock() demote cached whole
>pages to memcg_stock instead of calling memcg_uncharge_kmem() directly?

drain_obj_stock_slot() already uncharges the whole pages it finds in a slot
this way, and the patch only changes how many of them there can be. So
there's nothing really to do here for this patch series, I don't think.

I also did a small check where I freed 256 byte objects that belong to 6
and to 8 cgroups in turn in order that every free evicts a slot. That takes
the same time with and without the series (92 ns per object for 6 cgroups
and 95 ns for 8), so I'd rather not add a second way to empty a slot :-)

>Is calling percpu_ref_is_dying(&objcg->refcnt) safe here without
>synchronization or an objcg reference?

The scan is under rcu_read_lock() and the objcg is freed with kfree_rcu(),
so the load is fine, and percpu_ref_exit() leaves __PERCPU_REF_DEAD set. If
the slot was evicted under us, the worst that happens is one drain of that
CPU that wasn't needed. So yes, this is safe as far as I can tell.
