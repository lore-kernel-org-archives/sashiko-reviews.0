Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446270;
	b=pBPaBAhainc+O3HrtkcTHhtaChlx9qfBC7mf5w0xwErDTMuO4/r8LRRUq0F5QUt5izJr
	 Pza0IvvX5W51rjUSLq1nZL2QqBpB2PafZ6fJKsgIFlNOGhV9swSG1rrBQ/dm1g/fRtFGf
	 cZe409DtzybmwZETiHCTm0a4c3VFF9lyAIUn0QVJU389f0vA3VCPTn02UTlcKXxRm4rga
	 V7GDv8EoPd9MIiLBlQ7hQ72s52cpeTeY7oy36Dg2KtEcawV7uNL9FLo+5faI+BurcgEE9
	 nZHADE9Q0mo90s+zGWSf78cs7FqmZIY7Qi2vp4pAP+imr/cZAr2tFmdxUqW4FjAo2+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=SfiF0v0q8AzAz0BKnr5rVGjWnA38O9ofd/5dzFJcFXk=;
	b=NlVjWIDPzxwrrVzvgTQHMw/GI/ddaKAm8KqxXKO47bXl4RmO5YZZ5I7sa1CTHfp513E+
	 oQvdTHp6GQ6WuYMUmMc0iaH3qNlSv4/Pn49bRDGC9SVgogVkZPgC7cPCgUsTBXh5JIGbq
	 ciSFOAdzZHSPxR1+vKTVKB81W8st1NieqpFd2cwTvW+aJTydjohQtFAu3C3MMAC82RPZE
	 7AZUL/y1Y2KqaO+fkqcrkigpsoETeSamYdEbY7fA6Qh2eXozRwEt2j+t2TYQoz01t/T9j
	 yCaAWMBzD95QFH4qzG/UEmCOBE3pL2k/vobYLdOefpR8RML4snYTtedm4QoGWN1eeUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=F6bWANzx;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DBE606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=F6bWANzx
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0361b7cfso212215885a.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446269; x=1798051069; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SfiF0v0q8AzAz0BKnr5rVGjWnA38O9ofd/5dzFJcFXk=;
        b=F6bWANzxNiQMMekSva4qv0pF0JVET4qYk0jJtY6D4ufuG4TyN6GyU50CwBb6x6Agjb
         BUg4W22aVJCciMw3PXbOUErpV3azCqXvTmBVQypPv2XwwXIHEAesrXanOiYkyXSNP35B
         wKGloaKc1NvuLVlOb3hVEKn0dWQWfXE7g14QaCJ9PWqWzIggPc/iw3UAdpPHRT+JmKyM
         M1v8EOfZgzcg78p288sx3axap0LCt7jAQrlStDOUsC3sGm+24PXqxig2dMBsmfwveVUm
         UgFenHxsBdTDjo/A5UB7pgbNtu8biiAo6t2wRHnqZN0T16Ym1QguOoWp8y7nFnz9Z7/M
         tuBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446269; x=1798051069;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfiF0v0q8AzAz0BKnr5rVGjWnA38O9ofd/5dzFJcFXk=;
        b=AuvcxDfdBURXeFA+lNR3RMDQIKwoNwz9yvasQXam9Y1t6T9ypmyk58+WhujoQNnwdU
         4+N5pBCUn15oZrOnMjIUFrLMHX6d+U113th3mGBe1KwcgoyGrJIvzB84rDJkvJSkDixk
         Qyli/d3tX4WDMSfV2ELglh3+kg7KamMKRN9cmO8pufMMmNvgJpP6WwvG8oo95b38zBVB
         7Aq8aaHIFv4xVTreHF0gIwOR3EuSX7IfbE4ZrvjJSQvj4yigup8UJEfsd/kSYzqmJRVM
         7k2NhrcAMR80GgnwMR06LHHcy+oZYMJPKNgd9ssaGjuQIuaAe7UClHeJccaufUf8TGJy
         /23Q==
X-Gm-Message-State: AB4q+uF6Gb10i8+v71eSzflG+QdDv0Fuilf4KxOQTQ6B827tT9KmawUX
	fFt5kShjhRJgkRGQjRZ9xr/+qx5goXaftpBKc85lINRQI8FL7RA6SPrxT9aWpcBeZF0=
X-Gm-Gg: AZFdTZcwMQudY1sHmnYg7iKoBpb2SZ2rwCHeVcdw7JHFBT1z6BfUfCahceE3/pO0AXh
	iSMDYpIpsYmITZHIyNLH1Xo7sRSFlTMn/jArStCVDXMVBJY514Iwyn3mCly5ZTP4jS4slm7yMUp
	fPDNmnFx3+aR9BlbvDrXq7O+45iSxZCB932YIAH7U/nMLkBno2jnpPt2hMgxraCIY15NvyVdmaN
	G+1lkP2dAfW+s7NrGctbC/dxyuA2xKhLPvISN4UbcfsoKt+vA0VU5KiII4qOWq3klltm6RcSI67
	87RH61hJ5CWvkHbpheLPP4D1zusgRfWQhVdIPUbYs/PQyl0s7CC6aWJAJmgsgJd0ueU2Uii1Z7V
	kiBe2n58v5GTGIsgqOtVSrBsayjsRVJrjWtpaitgotBG2py4XHL7aol2SjSi46mkpmzCwIJUDNn
	ZdOtNBCQC/4vULWA+OkxQXg8+PIINEAT7ujswN5QeCsO2sEvjqJjdNRlgMzDFX1PfQ2qJ8HItL8
	DXBAmmRdUWCtrxpJW/uTrxq6Jpw6Q4GQVgGaglbZ+eDpPNsQKnvJr9QKTezZFCtpRUuRSOt5WpL
	USHRP7qoVlSRYD+jhJB0SK/hYQhxX3wzHE5lz/xbHTWRsKVl0Y5K3pBXFTMBnCIAeBs4lcUik5f
	KQdNZLzmDNu3yTriUDu2Ifvi3zWhxI5oTdVzEQN6M07aaK7+Z
X-Received: by 2002:a05:620a:28cd:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94d4991fba0mr634552185a.67.1797446268673;
        Wed, 16 Dec 2026 10:37:48 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581b1bdsm24460676d6.25.2026.12.16.10.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:37:48 -0800 (PST)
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
Subject: Re: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for
 promotion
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
In-Reply-To: <sashiko-outbox-262377@kernel.org>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-7-gourry@gourry.net>
 <sashiko-outbox-262377@kernel.org>
Date: Wed, 16 Dec 2026 13:37:47 -0500
Message-Id: <179744626712.1830275.9783540100091884170.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-11 02:29 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] sched/numa: tiering bypass in task_numa_work() starves
>   placement scans
> - [Medium] sched/numa: tiering bypass triggers zero-yield walks and KVM
>   EPT zaps
> - [Low] sched/numa: unsynchronized promo_only and
>   prev_placement_scan_seq accesses
> --
> 
> commit f708787a0c151e3466369814420d2d0d39e7fe5b
> Author: Gregory Price (Meta) <gourry@gourry.net>
> 
> sched/numa: scan PID-inactive VMAs for promotion
> 
> This commit allows PID-inactive VMAs to be scanned for memory tiering
> promotion in task_numa_work(), keeping the scan policy fixed across
> chunks via promo_only and tracking placement scans separately in
> prev_placement_scan_seq.
> 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 7cd8a667f1948..3e1faacca6c83 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> 
> [ ... ]
> 
> > @@ -4464,10 +4465,13 @@ static void task_numa_work(struct callback_head *work)
> >  		 * Do not scan the VMA if a task has not accessed it, unless no other
> >  		 * VMA candidate exists. If a scan is already in-progress, finish it,
> >  		 * but track continuation separately from starting a new one.
> > +		 *
> > +		 * The PID filter must not gate promotion. Allow PID-inactive VMAs
> > +		 * to proceed when memory tiering is enabled.
> >  		 */
> >  		placement_due = vma_needs_placement_scan(vma);
> >  		scan_started = mm->numa_scan_offset > vma->vm_start;
> > -		pid_scan_allowed = vma_pids_forced || placement_due;
> > +		pid_scan_allowed = tiering || vma_pids_forced || placement_due;
> >  
> >  		if (!pid_scan_allowed) {
> >  			if (scan_started) {
> 
> [Severity: Medium]
> Can unconditionally bypassing the PID filter when tiering is enabled cause
> zero-yield page-table walks and KVM EPT/NPT zaps on top-tier DRAM VMAs?
> 
> Previously, PID-inactive VMAs were skipped in O(1), and the vma_pids_forced
> fallback scanned at most one VMA per window.  Passing every PID-inactive
> top-tier DRAM VMA to change_prot_numa() -> change_protection() ->
> change_pud_range() fires mmu_notifier_invalidate_range_start() with
> MMU_NOTIFY_PROTECTION_VMA for every non-empty PUD before
> folio_can_map_prot_numa() filters out top-tier folios.
> 
> For KVM guests, kvm_mmu_notifier_invalidate_range_start() acquires write
> KVM_MMU_LOCK, unmaps the guest EPT/NPT range, and broadcasts
> kvm_flush_remote_tlbs() IPIs while updating zero host PTEs.  Because
> nr_pte_updates is zero, task_numa_work() does not decrement pages and keeps
> walking under mmap_read_lock until the 8x larger virtpages budget (2 GB
> default) is exhausted.
> 

This issue is partly pre-existing (unnecessary zaps), and won't be
addressed here, but we will address the the skips.

-- 
Gregory Price (Meta) <gourry@gourry.net>
