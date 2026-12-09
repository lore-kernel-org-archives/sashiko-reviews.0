Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837142;
	b=R792iGwGy7P7w30NcC7CpiqE4jkvl/J+6grXDNppTNbmK0qitTsXvhHGxCZlIbacSgNt
	 C51fL8E/92x6EvX8nuGiDzArTTPQSP/Qnio6ybi0v1e+rYq8iVbiHjI8XRcf7LoGyvcFA
	 0M0xmt6zsCd+Qd9qcmm5ZCV2WtPkP1e7FX7vxezI9VB8jrcQDAVTZBQd24xbyYc2OFdnA
	 8/U1j2+/6s3UTLIuAK9KunM/jdjbDbK371Ya5j53fD6wZ2aEAWAd1G7CuRwT1GHonB9ix
	 wmBLiry/AE6XggHCoegBpw8pFhwtXhaslxwR+0lggjTmkPUavP/SZ4Hj7GIaEDE/bPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Az7vEVG0qbe+oL1/yfot/EcFXRWkGa7QcPE1kX/z3oY=;
	b=FEVgAgOzLwcLcXQoxnB1CWh+XlyMBakiGis+Gg4Rdwhp5lypZudJGppkm1ajcs1jghVL
	 +/daL7D8aKenw2+vpsiCCcDxQ0BdCxg7FRhKOMXwcyaUyQexbPoHqYMslc/xRrpafuTai
	 kQE4cMpKdpyWd9XztUcRzDKrPiKtUSkeQ0x+nrePr1fEEycG1k4GSqHOtHxxC2Vf706hI
	 CxA9QmGzCZW+xXcKZXDomO+HiY4ztapEOiHNOZXbUkE7CSQ5fezPeU88St76YC1x8YTuJ
	 YqT2ahUWPqMDOxktLIERudFjV0n+LJ1uRHXkmZ+aTticoBXdTalrS2n8tAmYiDfBk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tzSLuqc7;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC34606A33E
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 17:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC34606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tzSLuqc7
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d26094beso11954497b3.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 09:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796837141; x=1797441941; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Az7vEVG0qbe+oL1/yfot/EcFXRWkGa7QcPE1kX/z3oY=;
        b=tzSLuqc7hv9FhjQf2C/aqBu8ToJ72aKRv1Uyw7ynQ2Oqs+bvwoLTJHiTxD5bSIS8MP
         NnY4+O7czaJQFdUyASmhOOpMZyeb7cX9D7pH1jZZyv7GsP7h204xwdFg9L/4/zhSdwjQ
         gAc4etgCkzIxcglczX/joD99Yw26oUK0+L1ec=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837141; x=1797441941;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Az7vEVG0qbe+oL1/yfot/EcFXRWkGa7QcPE1kX/z3oY=;
        b=FGlNoOQvsDAg2L8qkKswRmJ6Eq8qiVbXsLRwRaMYLwsinxQtQJzcF2pCLz9cAW3kZ3
         wsrUEwCvdWzzyMKbreFK7dmTR5CQSafAmN+MQD0a3hKIoNkKglrwGrIQsZi9GuchS85V
         p8TpuzzUGttcKVnibPpv8YQLYRsPSNrHLTMHlFfTCDBrFmiUVZCRAvPYJIaAhuodWZT1
         CYrZe2E46leLqXIc6pYToxIb7pu5kBSEcWv/QhVZqIy3+hqILVT65qd4Xg2KOXla/mcV
         +lUcmgClPxNpeZjLqsFO/iwgovqzJ3J8sOxeAP4/AcAvwDIEMQA7Sj8SwAI1KY9W7YYH
         WHxg==
X-Gm-Message-State: APuU4Z/tUB+i7EgyQjP4Wnpff/urmBvrXkgxnpbCL3GftzYd4pz/j9RS
	t7gd6TOoG3DRSm6b6KlpY9nuzCHAMsiNkOdXDSFZEqCEoU5y7TPRbqwEyfcVMxF2F31qJPsZEdU
	ytNpSgF050rG8gMc=
X-Gm-Gg: AZFdTZdF0TdXUk61dYJCNomMePZd5JrQIvsJJGXsCo8GKMNMrOXzISZV07sj1OWMkU3
	KyaWsWDnH68Oq0y0uR3MME7TOu9BU9TwI5dtD+exGy/c27uzEd0V02oq8Gw/Kzhv/IGQ+EpOmSS
	HT0tCC9YPCela4a31t0E8d6i7Q8j0Dsp2GxW6xYw0WihXmFFCC/m65+gMGvV2wnJfbIQHPKUWnX
	/7b8JuehTgGW5eSO/dN0CYZWck9MVVHh+ZrzC2gT23Lygc/86QuEqBDsuI4rT6DP4p9jC9eWVYM
	Exl6eTl49S23Wkdvr25iVEqGpT508VgIfHob9waoUi8G1B1XReUwDDhwyQT0kJDos4XSkhgDX+u
	Se/Z9n86wX4wtxfEQ+9wuxZvZKnng2lKrD+AGICTsBG9GvzJCVGLGl+D0jdpQV+X/wdAUeXObKf
	cUSD8CJTba5R41Y8czsvBksWU+9DFmuw7PN8isPoTfp+f90wBOKU1DTTHzF13bzn1xjxILYf9W/
	fbit70uu1piT5ZRnD6zTnGOD/+garIVoVdcXPZXfns0+Tr9TurgY2l3i8L4UQ3xaKTGh7EjL3cZ
	ZnHs9Fv4M8W0mcNB+Z5BDoiSF1jV3blpluPaSLE3Xk82VrLr6sereofSAka2/OaEdT26BWMT30I
	Loz9mgSK2tM114F2w4hb8HBI5x9nHdd1qLxiAuxDu3Htby3G+umW6K+ELIW8F/MlYvQFc2pckr7
	diRr+/M8Y19pn8A4C14ATiJ+yBnYn80DXAkxKSOj3HIUar5TmiKPHDT1ojq2cij7XuOJB0YvmaJ
	2C1WS5j9cntkGEuxl3p
X-Received: by 2002:a05:690c:c623:b0:8b4:c615:62fa with SMTP id 00721157ae682-8b735b8dbcdmr11569117b3.61.1796837141482;
        Wed, 09 Dec 2026 09:25:41 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73690b611sm12398757b3.0.2026.12.09.09.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:25:40 -0800 (PST)
Date: Wed, 09 Dec 2026 12:25:39 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, axboe@kernel.dk,
 urezki@gmail.com, willy@infradead.org, kernel-team@meta.com, tj@kernel.org,
 mkoutny@suse.com
Subject: Re: [PATCH] mm: page_alloc: support __GFP_ACCOUNT in the bulk
 allocator
In-Reply-To: <sashiko-outbox-258040@kernel.org>
References: <6343f6e1254d75be39b27e612af5845b4a951ad5.1796704193.git.chris@chrisdown.name>
 <sashiko-outbox-258040@kernel.org>
Message-ID: <axmPE0p4ztR4jvFP@chrisdown.name>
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
>Does adding __GFP_NORETRY to batch_gfp actually prevent the batch charge
>from retrying?

The comment needs updating, but the code is correct. I'll do that in v2.

>Does charging the entire batch in one obj_cgroup_charge() call bypass both
>per-CPU charge stocks for batches of 50 or more pages?

It does, but these requests get one page per call right now, and one trip
to the page counters for a whole batch is still a lot cheaper than that.
Here are accounted pages being allocated and freed in a four level deep
cgroup, by one task and by two tasks on different CPUs (the guest only has
two), in ns/page:

               one task       two tasks
    pages  before  after  before  after
       32     140     42     141     42
       50     161     45     160     50
       64     164     45     162     48
      100     175     43     176     47
      512     270     42     270     46

>Can objcg be freed while obj_cgroup_charge() blocks, leading to a
>use-after-free or NULL pointer dereference in obj_cgroup_get_many()?

This isn't new in this patch. __memcg_kmem_charge_page() and
__memcg_slab_post_alloc_hook() also take their reference on the objcg from
current_obj_cgroup() only after a charge that can sleep, so if this can
happen, let's fix it for all of them in another series.

(I also couldn't get it to happen under KASAN, but I digress.)

>Should BULK_ACCOUNT_MAX_PAGES scale with PAGE_SIZE rather than being fixed
>at 512 pages?

Oh yes, I'll do that.

>Does routing __GFP_ACCOUNT callers into the pcp_spin_trylock() loop cause
>long preemption-off stalls when pages are zeroed inside prep_new_page()?

That's what the cap is there for. Requests without __GFP_ACCOUNT are zeroed
under the lock as well, with no cap at all. A call for 512 pages with
__GFP_ZERO takes about 60 us here whether it's accounted or not. Preparing
the pages after the unlock would be a change for every bulk request, so if
we want to do that it's not urgent, and should go in another series anyway.
