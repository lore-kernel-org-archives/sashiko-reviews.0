Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641031;
	b=QAoMyQqHvYSx2l1mym9B91O3JJBGLQB8S6WounhihR5ieNR2FTeqJzpOGrwtHWUhL4OU
	 CchlbeXgJJmVvSWiIZlVevkXS2nnmJ/QrFM+bZ4YQawUc3oO35G7DL4Xm64TFGgi7N4pg
	 rxxpln6rPLNN/x9FFS9kG5KZloJ+Ac7NSPa+mtM1+KCv3Q5YaZhYdsMm7pPhZJwPpWe2I
	 PU/OSjo7sb9oYsxwVpYZoLWYDeDG73oSnM8koMYiCfuUB1BRYyL5o1dtgzL7Ps53y/w9Z
	 YXOlE5ijGLmc161rrHgCYsJRkwi6KjXDq6gztKjfDcdz+q7ZhvcRvR//aLeDwApVx3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=ObPF7mWICHPxHDP+EyvUSTJb90pbFfqQ9bjn9zIhpTE=;
	b=OZftnqQq5GEA8cV7RLR2wGAWraMuh2qWvAXnT27XPv4TK1ELbGoTT8XOd/clGTknImZ0
	 1awb4Gzi8in8bXvRfBJxH29yCOZcBROp30cVT22G/URQj5op5I9NTaiwoDYCjCmzcstbp
	 kc8G7kuL6kVi/a4OGO6G66AeR4Go19Eh1uFHYIer47zE51JgNlkJdFeDCSkWl5gNxIaVW
	 i3xwDtgFY3xoK//gXTy1/RGE4mS7J9MSnJdNpkLYj0T2G1gOOaMgk0lBjql0wCjsoIgbs
	 ySwS3ZxaE/+bmg/zB/ukwMga1/2asV0VRrFuxntuOqfTLfsNXofwo0e/tMyIfW9mTRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KpmhBc79;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA98606A32D
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 00:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KpmhBc79
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-53644ab1f7bso22889261cf.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 16:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797641030; x=1798245830; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ObPF7mWICHPxHDP+EyvUSTJb90pbFfqQ9bjn9zIhpTE=;
        b=KpmhBc79HLg5JSQN4Hs5krZwnA5GYJHlbhy8X1uemlOIa5+625FzpmdOdJppV6LyHt
         ozN8VinBT2jT7WE0/h91XVe+Vk5P/vXKb3HdEYo5/IGdRNOSANd7czgv06Eq/k3cf+O3
         /szFoWFTe81I08YEeN4Wq+Gw4H3Gb+qQ78JF8HnCD3tpDgpL8bcDU2klHyFVTTv3ihf6
         IImgJ4eTBGB+Wll4d9MVLZTkPdSbkqaUMsqsMCB6wYHzcyyjefEHiiUnc6LywoUUPXVM
         SQCI8R/J8uAaW+A0UyussJ77cWoLWLWzALePsEvyS7C8VtOUS3ysy/SD0flosLCJT8jy
         5vPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641030; x=1798245830;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ObPF7mWICHPxHDP+EyvUSTJb90pbFfqQ9bjn9zIhpTE=;
        b=i4ICVrw4yrvziqAiThehK+2F+VvjlEL/e5LTALS/CQFwwGu4FBqtq59muUnOA+ZxcV
         16N1pmTtrnRL5LgKjTLc9rXpsmyfx/J3/lvt42xtog1c6Jxg8882Q9xvnyNt4QCyR80+
         Tdzs9Y9FBqXgcENLVeT2sthXJ9NT/6N220cO2DJNzXdtVObcc/6xBuY/ISp85Nne4d5S
         NIdRODh5VdCorHaArXAZXwUB/EX7vyVQ4nwAkg0HhKn/ru3NDL27yPCHOl6rpRavH0ju
         UdKqppJkoSpgmgSqjRKN9wITCPosEP+FkD5Sx1pOH7rdn00hmiRI522lFOsbHVPw9sc1
         5uwA==
X-Gm-Message-State: AB4q+uHm7nCDzGYtrm7NFcAWeIEfoacf4A1etW7onwYDBLjqylCFceHf
	YW0v4xsz4Btu85lIdA47miwMuQ2zgC6ET0WUK0SjLAdMlkXCbLM/Sqn2VKUzjn81rLE=
X-Gm-Gg: AZFdTZcGr1xcT6MIoM5ZzFLbz8S27DQhgGyuMRWOwzVjcOF2+hDOGMXAlMPcQlSJkh5
	p/3Iyo4apLt9FficfbJiFuM6IABMBwyQDDPJx77iCO49CJ3bvWz/bFAH8X4IOOswvdqQra2cfbP
	oQimuBEJkNUkphAX7Qn+zs2QOA3yTWQlRS479fib/JgqqNg1hNy1uWndeAH9tNzLFVjVOQmkxxp
	Ar+0WUYlOGldJHp0VoSVbZvKSKtQmuHX8AsimMIjvVyYIZLNfYmxEqkPFJtMfdr2/GvCeRujXiv
	vvgXa9iJA230PrgPPuhhbePU481TJR2/o0cvh92oaWn/Y7+cJsEzkCyDmToTpFXsYXfTSYsHkeF
	6b4R7wEAAQzETwNXuuxJ1ICsR2cckVPgtF9n7B5KYoG9BW8FSz5llqejsO1LXyQFubEajc8qhIg
	Wt3kqLOLmyCYp2iJjwRYhBI2Z/krtvTBkqHumudVw/5wtvbaN2ZGwPbgZnD+hu463SbalEIJlaH
	y/3HU511oEKcr1LzAJy7EmfrR7H/F3qMbcaLq0iJvWUxRPTPE56KBFrx09YRh56XNyRiN5U2jel
	LDfpmZBT7sXD+ZkTEErgYW1Q5EGTz87HOkWiI6BrahIRB9jCWI5dixiGHmaVGZVErJovX/hzi4E
	3BJdkq2PC/9nO+vetRbOr1HaUPi4=
X-Received: by 2002:a05:622a:8304:b0:535:1fe4:64df with SMTP id d75a77b69052e-5606a50f36amr4866931cf.12.1797641030008;
        Fri, 18 Dec 2026 16:43:50 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a685105sm2004911cf.26.2026.12.18.16.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:43:49 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 5/9] sched/numa: separate VMA placement from scan
 continuation
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org
In-Reply-To: <sashiko-outbox-278737@kernel.org>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-5-73f0f321026d@gourry.net>
 <sashiko-outbox-278737@kernel.org>
Date: Fri, 18 Dec 2026 19:43:48 -0500
Message-Id: <179764102840.3888756.2324771101641925221.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-18 22:31 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] sched/numa: missing release/acquire ordering for promo_only via
>   numa_scan_offset
> - [Low] sched/numa: overlapping task_numa_work() windows can clobber
>   promo_only flag
> --
> 

both of these are either pre-existing or partially pre-existing and have
a very limited effect (once misplaced scan).

At this point i'm concerned any fix is going to cause more low concern
reports than they'll solve, but i'll give it another shot.

-- 
Gregory Price (Meta) <gourry@gourry.net>
