Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398343;
	b=d+uzPMi/ci4JPzTHdY4NZ0dcfYTSbk6oe7cdmXqToxj+jTjslojcY0gQVqjWagqJXaZe
	 t5/oOYsiPnkJVLDi9EuTUHMDrf2ON95WSwQZKysmNnJia/f29oZWuUHq/Ho+S3O4OVxmJ
	 /n4elC5T7dxx5zARt2d43icaqLbrI91m9UAiSdOlpf5qXCoqcgtz/xAUvcL6aGBBfXLXD
	 vANCSJWGFItK5YhHG5Hd23tppbvG1Dd73FYTnSrT5yz9H55iqbiWLAfL3D7sfUwVA4ZYe
	 NPHIqfif2LUQbAqMtZH1jmuBbzrKjGCC7WfcUg+mibX0rs9eUepKf4Ug4MW5W921G3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=fCiq5z2nrj7nt4M9It/aT6eOSBGaabCZzBx4g31jmmc=;
	b=kUn6jrLCvgeXAlLCmkyWY04IRU9TFpzCpp7yuUhPjuqpMOugX/KXThJAxBYy99rozxjC
	 oXMK5vqLhgUF2xdR4qIdEkPhUtR/cWcMXCAA1IuZtnHA9BFoYGQMglBlQ3K6UVRuUUB0s
	 j3duW638V4dedpWakquQdGraY4bKTBVkB4WGo99hArItuWJJUxEoAJSNLq75VRi3zpl4z
	 3vGhfzDFMKWpD8jRc449KnuZcvJpN1t77/DHzNEXIltUPxxMVdcpDiMId5LizMhQs/2Cl
	 aBWyHfDr1tHHdhjiwcwGNyOLNVJZ1K+2vV3VB2Vfo8Wr2ZeE5hwfG8/O2VHo7fSRp2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sgWORv6x;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF05606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 19:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sgWORv6x
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c91e29ebaso633258485a.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 11:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798398342; x=1799003142; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fCiq5z2nrj7nt4M9It/aT6eOSBGaabCZzBx4g31jmmc=;
        b=sgWORv6xRRYWT+vS7FUjRHxVuA4VI7Vu+ckQQCzK9yA0s+I052A7bNxvlk+aOA3R8d
         bMwfy5eK55s8sPHRF/wRecL5Q7O7RJbApUpEd0zT1YIWCRN0kfiU3Q2LZQNHvT9OIyNc
         SvL1ppO+LUz7yt4d3V6LHVkbAKDCUuOJxM7eyb516tHOuBfSmxDVcxHUBTO5oUTjmfBx
         P482x2T3znujTtXIeG4JI9u2Sg6EnAmjeFNxlIkDJZf+h/yk/ysQcFeO16tWrN/VdAOM
         8ibdZSg46k+cGAQYSe8s6sVq7aoavozg0z6qWKqlAsPwd8l8pw9+ylpYLTirXKAV9l9U
         iduA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798398342; x=1799003142;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCiq5z2nrj7nt4M9It/aT6eOSBGaabCZzBx4g31jmmc=;
        b=SQIWeJsW93Nj/p7fZ+lYrH62qd+6SG+P4O+2LqWsyADvT66a7PTE7Rf6e1uNqWFjIL
         DYxJr9H5xbbSzVZr611dg1FJ23fYiCLtbeW7Ch/uX/xolnf4bsGb0D+EzG4ULM6fyGGK
         lO4TO8SZFJ4xgKLRhWIhIGdnMJ+7FsrWz9IGayBAY4RJwxcYSxxiRz8/2u1u+PyjJeKm
         Fm4ia3SzpcGpFC/ZlrCEUCO2LJgduJCtYm5ggFcTnnsCMe4RbhPLBDi+NkByJFRsG1AA
         WWXKhIavzS5coCd4F6OdM6uQlgWcFOQWpnQXb9xbArqZa2pV7xA2JMBy3or/qCFyTiv8
         /isg==
X-Gm-Message-State: AB4q+uG5kRppFG+JUQ6uqkZcoE0uATMTNi0kFrS5GXS9mIv41RXNLVnk
	hl+6DN/IC/0j6tHXenAUdCSxxP2K6KK99Qb03p5BZbYiuBzEObX6IlHFzroTUpxLGe4=
X-Gm-Gg: AZFdTZcLBRtrmwtcZPfm/+Gl0wpPPCu6zK7cLDoHyH/realldarL/zQAk+yT36Y6UN6
	U2aSeR0xEyiwYh4ZW0WbM07pvbVJQfpinF/njst0rOwxLWeDyFB703IJ9QEgR6uxtuf6ytZfiB1
	ZN2gc+LuJMjRUUH4EM3wkizvpyeaGYDG9+pWZrZGwLpYl4R3U4WR78ZCgbXzW3fc34b27xRpyRG
	MKbJxkZTzwTAN7vaN7ZIgJ0xq+iKHixL/iAnQAlVCHdqt7OuHsJWEzLvCbY7DsyoMAqHUWiLmnl
	qtLasmCkF6R2FYW0wYYmdWSNn5uR3j76hez2pZ2nMh+x8MALhNCfHe8Qh9BqhDSAKuKUZwHXLfJ
	HYrrJQYNute2mJ6FuPH1TnholOvSLX3W4ZgwZJ4nhWrIE65rL1wSNEPqOH7k2ITq2PQScE7E99J
	XJ7dmcxoE++GP2eC6EMprOn3ULi7gX09DGG2n+O1Ay0/oyi8Kx+iVOcuLGhbzYyePvZaY2ARasN
	G+SAnMmlph42QEo2WbURhmUOMCclMrtvoysVDsEadnuOML/MWkTnxf3bsXJrUlzhjOzu1L7uAcu
	npSfk9vz3GwtZmS3d+i0a8bnhNgswYpzJMV+gJm5khsmw034vCRV+BXAmdxtoxIgs2mEm0AyERb
	yr2BQY9KVweBNO61dCPGsWC9/QCQ=
X-Received: by 2002:a05:620a:2986:b0:953:de73:456e with SMTP id af79cd13be357-9562b554942mr3497340685a.13.1798398341751;
        Sun, 27 Dec 2026 11:05:41 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm1778779585a.38.2026.12.27.11.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 11:05:41 -0800 (PST)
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
Subject: Re: [PATCH v7 7/9] sched/numa: scan PID-inactive VMAs for
 promotion in combined mode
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
In-Reply-To: <sashiko-outbox-278739@kernel.org>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-7-73f0f321026d@gourry.net>
 <sashiko-outbox-278739@kernel.org>
Date: Sun, 27 Dec 2026 14:05:40 -0500
Message-Id: <179839834013.3888756.16957802833195234277.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-18 22:31 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] sched/numa: deferred promo scans advance scan offset past
>   retry_pids
> - [Medium] sched/numa: resumed deferred scan skips retry_pids or scans
>   only tail
> - [Medium] sched/numa: read-only file VMAs spuriously set
>   vma_pids_skipped
> - [Medium] sched/numa: combined-mode promo scans walk and zap inactive
>   top-tier VMAs
> - [Low] sched/numa: overlapping scan race on promo_only in
>   task_numa_work()
> - [Low] sched/numa: unmarked prev_promo_scan_seq and numa_scan_seq
>   accesses

After some extensive review and testing, I am going to break the
combined mode fix into a separate series because it's going to
require some general refactoring to make the code reviewable.

I also now have really solid reproducers for almost all of these
issues, which i'll post as a separate series of selftests after
some massaging.   In the meantime, patches 1-6 should be solid.

(posting in the new year, happy holidays)

-- 
Gregory Price (Meta) <gourry@gourry.net>
