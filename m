Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446334;
	b=REsYZ08wGPeEJRsOaF2ErD1FbmydP+wTdNl87QGMagjz7JHOZt3oVgaraGNWofecbAZm
	 dwdfqAUWq7tkHxYwF9JbA+TY7jqYZbehdrfBWCu0SE0B5lq4Kpce53tE3vyo+UDe2Fe3n
	 OAsd+kd7Xuw29NCulLVdVsVwuPgaOYQi2oQw1g0wCZIKJfRM3Q6Q58NiDE1UykgpdcqrT
	 uFGROouiaI9H2JC0dPZltFkFay+0/ANoBGnwx+6feLSWtHeVDjhZhyuSDSq0p+P7wzBEo
	 UOiqsiReVf3W0BBZZloW6QJ9+e1G8AnRYYaQsRyz4jZUsnt28ZCQ6gmWXvwdh1EZapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=fBKjSv6G0izXEesvB8TIh/xaF8qCdLlsWmd/wdTh92c=;
	b=11L1tRhsNMt/EdcQAHrfHW5N/sQo5xHmAmHUCYEXM37cW2hgW2Sg7V/V25Yk185nNh5n
	 NnxtxD4GEMyQ7/TjMbQKwLBAPsV+/pYR3X/PVy7DpavunUQ4Ymosr1LannrLaOSkoH/q3
	 t4FVG82U9P5kW//2kUTVszq37iwymea0fSyWecnzlLMxIgD8Kwyk12JH/USYFEFWswpPU
	 cIDaBl7FZmYAVysn5yMQx8H2PGhXKFSYZGF7th+C6x3qCZxYqn3DzbNJvoQsAijjLevOK
	 NIP0JnzGVB2eeOcr7dgafJR0OQx7qvDNLaTGiS5ORyjTw8x9w9C6veNMBhIF370X6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HQn5mrYM;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF68606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 18:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF68606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HQn5mrYM
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5365d26ccbdso23070751cf.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446332; x=1798051132; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fBKjSv6G0izXEesvB8TIh/xaF8qCdLlsWmd/wdTh92c=;
        b=HQn5mrYMHpt7f2ESURyu6Dt8sriXXMybjN0KJpmirmSsEv2cPWArxjEkcE9lHjnRlz
         jLSd1KH1EXnvWR5aq+qfwyqYhw3A5ZiQzmlNvrZGGkwkFMR/u+VHq83dREmekTSThQlU
         ZnfWB/VMU+n4SCd/Nm3gtebCQqcA0jmp2W1vK0vd9/R6hVc/0s4iSQcwvC+sCY5N2Cb0
         mkyTMznLr1Fc91+cmScYRmR4hkbrD6ZfmaGTvvFk3UEVB1PQmVC6YP0qY1H3BhJk6Lf6
         3+lo8F7ZbCEBG7QJTxEJQGNDbwAF4HTznvATgc5tFpLbMbmXyqO4FeSA5znNeC7G93/T
         3cgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446332; x=1798051132;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBKjSv6G0izXEesvB8TIh/xaF8qCdLlsWmd/wdTh92c=;
        b=i9DHS/JXK9Gr8VjD7samfQwBKg+W2gdZhnfBI+/Gb2dOY7YPaCGTVhXxG/2oniB2pe
         iCJ8QKNODtqTAqiNQ8439rcRjnt/kWRUyJt1GO2FeJUy9GBKmn20ToeXmND8YoekGBGt
         +aKyRh/5zU6yFTselxaZpMI9SMgeuaCu7oRItFyAwJKs/SDritxRjj3bjAWd1O4XWi1S
         K1Xivp8Uw4PMwLFaiYU8AgxtCQ5PX7Hboh89j/wmnvyJTiQVJNCi+SBKEVhBPi2CPJ+C
         7gwlBHMMKnr2IB5ulSMEMGT1z8Ux2FRZ+Kl2J6t6qoEhRZe/SVKhCw5E4gyAyq4S2Zpj
         CgvQ==
X-Gm-Message-State: AB4q+uHCCy4wJWCEs5ThmU+3KagZ7btjYZ8oQJSYKiJCULtuo1xijcdH
	OCJ+sn29U7WDYiVaRRGavZGOoj9KmfHV6ljdgAryQVzijQn5VZM35QQMuLSkDx645tk=
X-Gm-Gg: AZFdTZeLYrc7Pj6HCu7PNnozAv3byo9wrv9Lq4S4lwJCXrRezmK6Jtp7Gg4KMIWrzz0
	f5k39IQXMgyoVUpPoQ8c0L0wGTGUtaANC4uiLwCUO9mNYLzfS4sDT9BGdz+296mp1T9+fB6ikOu
	Y4jl+R0gt7NJzfo8dmxAmlhJRlPWWf3PKrrIO2iYPnQoyfW03vBdCW+v7qa8zfuViOsz/9wO0iG
	bXy+dKAuNMaIA4thYx4cp9mjMpJfyy32TMJzxIs1DmZouNXkiFShwRFzs5/BO2tZlVnsKUGcsjj
	QgUcjUQ0sCtSZWGkG/hZluEAOhpeqrZMhucykmkSbtIe7JSVApebuQot0ND/41xfoaTurV7bqoJ
	wOt3kvlY1TP8sfu6Rl0gbwb6nP094t4ZyPCfrFRci9U9inoAqiD1kmUztrFknd0HZnKGFZZYSAy
	XahckEaUdLeysbxKJ7iFa+TTa6aCwWeztv2MKYGMvhjia0CNwyufgfazeL4LsPY/Zb4pUOVm9so
	rYOVs+nT9n+IJJVWI72wKkpSFJxKpR7NxVGQQ1FHxqdow86PSEJVZLg9azcLvfAZ/DoJx3903bz
	ReTsMEY0mVxxbwY5OKRU18Y3PCSliGqeMtCkw7ff2NVpD3muPjsB8CM5mFwMODvO/LRJe0GVKbb
	F3BXMRrwn8NIjcwrE6VlCVIlyiQc0UHqa1hVug0PKijO8mcJI
X-Received: by 2002:a05:622a:191f:b0:55d:876:8691 with SMTP id d75a77b69052e-5603dcf7dd9mr57887371cf.4.1797446332572;
        Wed, 16 Dec 2026 10:38:52 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0a31sm25213971cf.26.2026.12.16.10.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:38:52 -0800 (PST)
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
Subject: Re: [PATCH v6 3/8] sched/numa: scan read-only file mappings in
 tiering mode
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, linux-mm@kvack.org, 
 kernel-team@meta.com, david@kernel.org, liam@infradead.org, 
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, 
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, 
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
 ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
 ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
 lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
 akpm@linux-foundation.org, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
 ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
 apopple@nvidia.com, ljs@kernel.org, surenb@google.com, 
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, 
 yujie.liu@intel.com, raghavendra.kt@amd.com
In-Reply-To: <sashiko-outbox-262374@kernel.org>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-4-gourry@gourry.net>
 <sashiko-outbox-262374@kernel.org>
Date: Wed, 16 Dec 2026 13:38:51 -0500
Message-Id: <179744633124.1830275.5801495638060469337.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-11 02:29 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can task_numa_work() reach this loop with both balancing and tiering false?
> 
> This happens if kernel.numa_balancing is disabled after task_tick_numa()
> queues numa_work.  task_numa_work() then still takes mmap_read_trylock(mm),
> walks every VMA, emits false NUMAB_SKIP_SHARED_RO trace events for writable
> and anonymous VMAs, and calls reset_ptenuma_scan(p) at the end.
> 
> Returning early when !balancing && !tiering right after resetting
> work->next = work would avoid the extra VMA walk and bogus trace events.
> 

reproduced and will have a fix for next version

-- 
Gregory Price (Meta) <gourry@gourry.net>
