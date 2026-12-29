Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572349;
	b=XrI6z2vZAgpdRR3HN0sUgJLquo7sM4k27DTKVtA0gy1ScjsTKYiXCv2YylNjkHzAl5+z
	 JZoqsZspT54ZaHUPZtUNuVRCuGSp0Wzq/bV6+tiCFJFFoKHwvuQowKPrQRsONG7P00+97
	 Hlre/rt2yp9Plf1s0kErDxxjtNeEbCMjCIpriGYL3fZ3f1wJDKxaDeMrv15S8TeVGKRCH
	 5uVqXChuge4i0VZIIFYGDRBLJM7zw9XYUGo90XHj5X25hcRckczuANgdYGGZNaWJu0n62
	 iSi+jAtBu5QVW9RLOAwW5E9V50+1/BtxGtma9YjCd8o7XD3I79AHz5Nno6HbShqPutQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=375Oe6zl+u9U3F01ufngmteR8Ledpg3qEtY2RX1nfT0=;
	b=2bXpVgxUugUOd9VFGbFgSsNZa1BSVMgg6C/tQefO23WqNBM4sbPRjq9TNoj0nLLJ7mmL
	 QwwhsoTA77eD/92/Ni53HA8VWgftJK8/yJjadOrvFilLIAMhH38ibU4KuC5J0l1Cc1ot0
	 OVUT+Fn3mC8x8RWRRLSwJd48iEIxtAVDZJuZmaTsCw94BZd95eJfPUDnK8yM5FGP/iBfh
	 gdqo6oBi7CkPtDgXC5lcxIBDziLu7OHAlAklbpVEq9gpR66sN2n56xUt///kXc9ECXz31
	 XFUB2KV+YfvBWCuste2qdRULcBrcr5irF8T/HBuOB5d2IopvHPQIjSAFRoYoVAg90HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XXc9BDph;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455C4606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 19:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XXc9BDph
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56081eabcefso55311501cf.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 11:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798572348; x=1799177148; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=375Oe6zl+u9U3F01ufngmteR8Ledpg3qEtY2RX1nfT0=;
        b=XXc9BDphkvZpIsnefFDk0xhjU/wRGZrvYkj9ejBDrG66gaBZ2puoKyJ93Jlv9Xvg63
         //deXcE1VeyVRRw90mQEH+OKpio7adJM20EvOC7DDYQpIEuxGx8ulZaM+XBLObTj4aNk
         rMAW39mT0juxPDc32gSU/SqCBl+jqejuCTkbmW5nNpy7/L9sB9VfwFSvRMHIc72z9LZa
         SresX1ZgP1cJDOuIDyNW1U4zoiZUM66jO8jsw4rYayA6i4J5v0/5SbCgAWdon11no6O9
         yxbPGQzu27Qg3urOsXXnWb971SY84jGRax67NzcvBRzQP8DqUpa1xEXdkRNf1irzWXt5
         WehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572348; x=1799177148;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=375Oe6zl+u9U3F01ufngmteR8Ledpg3qEtY2RX1nfT0=;
        b=I1swmJBDGaINuASS9QPj/CicorJz85ueCX41wa+D/MN30t6v/WBV+GaDiFILxY/Rf9
         kkstTtgH/fJd+YmtOAe/NzncVdYUyei9F6w1GyH2KZ8P/bVSfbftid+NvzyGVnoCYqgM
         KCRbhA6qIzKMKfRe8FBcz6spO5IPLLwSBw6fZhfltbrca95ZcGF7jbHjmSkRXpZusMwq
         jM7Da3k9hDgu67WXHFNRGra+GhtUnlVFY5oF5LqRq2EZVfEu60PGct/13tOLSzv/7IHs
         ChcpbIWLAC/xfu4Ki1wJAtz7vfyV5txQPfXzOfT90wDOE+6kHxrITZlDmIzp65mL+OZA
         4g8A==
X-Gm-Message-State: AB4q+uHOWPTjyiCRKkhH2YOZ5FP2R0/cCeW78BsR3tI+5LqctBZwQHby
	e6utcYxeqs4kM6smmTAY1bGcOdM/1UqAkWmMfYKmlChEIP3yDmJXoGD3IIH9rNqcejk=
X-Gm-Gg: AZFdTZden/P8QY7E1XikfBrYaXYBC+RpXB1W2GkGwvzC+QOTfh7zTbPeQGpI9KaaApA
	PyE/d7SWOiTmHhtBXplbS221pBGtK8lrNZ8cvrhGIfM3aITfPG+GoO+2A95ZLpSGiFUFCZ1LI7Y
	ui9KI4Omtr830c92SE+pcTXChKqIOVfDvMZU++iYWPfWaPGSOfDuqKnbe4j+fi9yyCy54g7IzO/
	vaQ/AL+xyjwzBaQTJVmC5T0IS+HcRQuSrJ4mFaOL4DG8UzMU9ChJUcJQNHBB6UjJt8tG1CB9E7Y
	Do325C8gteevwgJJMgUkGKZsGPBALdNIgFFn/17TEBDnTXyTatEywyjknVKok8W7JX3673OlF+J
	5uYRuBxr1IOuQKTqK4YXn/Eiev0D9Ftp45igTeUVp2b+S/B7xXgwnqKiS5aEVUBWAtKLNLjEJYr
	oeNSv2+RlY3mByTTuR5BO24CNhpxRmhEkWH0OBixcrpxyPhr93/ob5jvT50qc4AHePbes9iymYf
	TbEuAj2UdX0zZx+h1LA3KLcSzEtx5Lr4/OWoeYsv7kYq6pGxra+fxA/yaBEASpixiLmqnliBb1d
	hmh1CcZeYIIXvcQmVoYlHHYrXZYvAUwY5UujmG4S0ujmqvjpUqPJ3lH/n0Gq/e3LKbp3NC+iimw
	zh+tj3QjckUMLdFSbW/gbTqziby8=
X-Received: by 2002:a05:622a:8d0e:b0:536:6383:577f with SMTP id d75a77b69052e-5608f4a0716mr318166381cf.64.1798572347995;
        Tue, 29 Dec 2026 11:25:47 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm264774526d6.25.2026.12.29.11.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:25:47 -0800 (PST)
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
Subject: Re: [PATCH v7 3/9] sched/numa: scan read-only file mappings in
 tiering mode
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
In-Reply-To: <sashiko-outbox-278735@kernel.org>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-3-73f0f321026d@gourry.net>
 <sashiko-outbox-278735@kernel.org>
Date: Tue, 29 Dec 2026 14:25:46 -0500
Message-Id: <179857234623.3888756.10749601936262708732.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-18 22:31 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] sched/numa: commit message omits numa_scan_offset behavior
>   change
> --
> 
> commit 0c2ec0814a2ced0e5ea895e01ac7b22a7d9b7660
> Author: Gregory Price (Meta) <gourry@gourry.net>
> 
> > sched/numa: scan read-only file mappings in tiering mode
> >
> > Commit 4591ce4f2d22 ("sched/numa: Do not trap hinting faults for
> > shared libraries") excludes file-backed read-only VMAs from NUMA
> > hint faulting to prevent east-west placement bouncing.
> >
> > This filter hides hot file folios on slow memory from promotion.
> >
> > Scan those VMAs when tiering is enabled, but make their scans promotion
> > only to retain the existing restriction. Keep the historical VMA
> > predicate unchanged for backport-ability.
> >
> > Decide the walk type for each VMA from the balancing-mode snapshot
> > taken in task_numa_work(). A VMA gets a placement scan only when normal
> > balancing is enabled and it is not a read-only file mapping. Otherwise
> > the walk is promotion-only, and without tiering the VMA is skipped as
> > before.
> >
> > With neither mode bit set, which happens when balancing is disabled
> > after task_numa_work() was queued, every VMA would take that skip and
> > report a misleading NUMAB_SKIP_SHARED_RO trace event. Return before
> > walking the VMAs instead.
> >
> > On a host with 768 GB of DRAM and 256 GB of CXL memory running two
> > database services using ~430GB each, 169 MB of their shared 185 MB
> > main binary accumulated on CXL and was permanently stuck there.
> >
> > With the change, the binary tier residency tracks its runtime hotness.
> >
> > Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> 
> [Severity: Low]
> Should the commit message mention the mm->numa_scan_offset change in
> task_numa_work()?
> 
> In the prev_scan_seq == mm->numa_scan_seq branch, the patch guards
> mm->numa_scan_offset = vma->vm_end with if (!tiering || !vma_pids_skipped).
> That changes scan-offset progression for all VMAs under tiering mode, not
> only read-only file mappings, which is worth noting in a stable patch.
> 

I will add a comment in the commit message

-- 
Gregory Price (Meta) <gourry@gourry.net>
