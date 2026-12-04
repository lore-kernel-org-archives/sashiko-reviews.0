Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357184;
	b=4AopnqEVOZj2pmohyG9UYdxOrAYsRL8iaVax6Qu5Q/ZpxIZLmSKKcv+6FfneLJviEiS3
	 7q0hMR6FojSyyQCKUNo+TRCV41+QZsFlh99xWM5GtgZPE3Az+/bS4nRAO1UH53Qk7NSx8
	 Uph+EqPBtQ5ZtM+wTVgH1nzK5lj09MfMO5/ynBpdNbEHyn7yVVi+tSjdPdszH+AJj06U5
	 kykDwrqXyHmEcA2u467UYOSUelNATxLCoXbRvdB0Gxe7lhf105E6sz95Os/htE0KCAQv3
	 Y3BRrNvGYZqHMf3BJsIOr98uWPtQRa9Tq9TUdgXqB15nvarQ+dK3FbtMw3wVXvrJgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357184;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=bZBMpEh+mg0q6iIAHeCQ5Ts4DH/1X17xOdb6g57ZlhY=;
	b=d8GemsI9e7fLkV8FrNSn9vUHoc2hACcEbFT4ZHp+0N3WMM0gj/ximIqECf1JX+koJ3wy
	 SuEEs1nXCIGNXTOhcib0EbT+KON5GwFgmtaTTads8QrpMTLMtZVtYLJLXHMTGcg8tqQsl
	 uuREy3LsADUKfHNwSZpg+VkR9pmCMqDV31yEsN+ExfMbuJcGyAuXpGZOnInEKffBd3g/9
	 uamoMnM91LWB/ocKWBxGY1HaMQHb+Hnyt95SoDvNCHHGnsOiq1qKtNkGt3mmQGsu0y8My
	 Lu7TNl7WhT0HLs/1mT8Rvi3l5C0pwbqR83DdPR00xLh5efjDZJ2bvWWi6YEk0XPkt3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qeZrg7aK;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E64606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 04:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E64606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qeZrg7aK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=bZBMpEh+mg0q6iIAHeCQ5Ts4DH/1X17xOdb6g57ZlhY=; b=qeZrg7aK07f16sHmajQQpWkK1V
	qwFlNWHIjw8ZvIVrakv4TxvhJTjX1TrV7AVkokOfcu/a1aLpKbs5AHvl82l4FPEI3C0QVcv1+WoVe
	D1qRDQ7zCSUzevundy6aW/03niy+5kGX0dnhjtIc3+88iAHpLyDCONBO6mToJ79pYFDD+KiuNHUgV
	okh6z4Pyvc4geIMR56fkcQk80njznb7V1TtXEyba2FZWZl/uJaZrRbSmXAOgMt/34uOseqfqXA+U9
	GBWDzG1QmhUDi9xvPh/iida+J6b5aaM+8SfBsbQaVkohS4xCbqeK3Y0VzYbzESLA5/QBvIw2QzsRH
	GGoU3t9w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKYi-0000000GaTo-28Q0;
	Fri, 04 Dec 2026 04:06:19 +0000
Date: Thu, 3 Dec 2026 23:06:05 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Michal Hocko <mhocko@suse.com>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <2opad4tkrq4pwriih5gld6elvqmi3o26zdptgxhj24gvhd7lrl@3k2lrcnjhrgj>
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <sashiko-outbox-246678@kernel.org>
 <axEsTXWnUA9cwArC@tiehlicka>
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
In-Reply-To: <axEsTXWnUA9cwArC@tiehlicka>

On 26/12/03 09:46AM, Michal Hocko wrote:
> On Wed 02-12-26 22:08:16, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] mm: delaying MMF_OOM_SKIP in exit_mmap() breaks oom_reaper
> >   synchronization
> > - [Medium] mm, oom: redundant rcu_barrier() in exit_mmap() and
> >   oom_reap_task()
> > --
> > 
> > commit d8b9a20b6dcaba9ce0a826a457c923a1fe4ea9c1
> > Author: Michal Hocko <mhocko@suse.com>
> > 
> > mm, oom: add rcu_barrier before hiding victim from the oom killer
> > 
> > This commit calls rcu_barrier() before setting MMF_OOM_SKIP in
> > oom_reap_task() and exit_mmap(), and moves setting MMF_OOM_SKIP in
> > exit_mmap() after free_pgtables() under mm_is_oom_victim(mm).
> > 
> > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > index ec55ccbb88055..deec8f3d20d05 100644
> > > --- a/mm/mmap.c
> > > +++ b/mm/mmap.c
> > > @@ -1318,19 +1318,11 @@ void exit_mmap(struct mm_struct *mm)
> > >  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
> > >  	unmap_vmas(&tlb, &unmap);
> > >  
> > > -	/*
> > > -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > -	 * killer will only skip this mm if it's already freed all it can.
> > > -	 */
> > > +	/* Free batched pages during unmap_vmas ASAP for oom victims */
> > >  	if (mm_is_oom_victim(mm))
> > >  		tlb_flush_mmu(&tlb);
> > >  	mmap_read_unlock(mm);
> > >  
> > > -	/*
> > > -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> > > -	 * because the memory has been already unmapped.
> > > -	 */
> > > -	mm_flags_set(MMF_OOM_SKIP, mm);
> > >  	mmap_write_lock(mm);
> > >  	unmap.mm_wr_locked = true;
> > >  	mt_clear_in_rcu(&mm->mm_mt);
> > > @@ -1338,6 +1330,15 @@ void exit_mmap(struct mm_struct *mm)
> > >  	free_pgtables(&tlb, &unmap);
> > >  	tlb_finish_mmu(&tlb);
> > >  
> > > +	/*
> > > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > +	 * killer will only skip this mm if it's already freed all it can.
> > > +	 */
> > > +	if (mm_is_oom_victim(mm)) {
> > > +		rcu_barrier();
> > > +		mm_flags_set(MMF_OOM_SKIP, mm);
> > > +	}
> > 
> > [Severity: Medium]
> > Does delaying MMF_OOM_SKIP until after free_pgtables() and rcu_barrier(),
> > and gating it on mm_is_oom_victim(mm), break exit_mmap() synchronization
> > with oom_reap_task() and process_mrelease()?
> > 
> > oom_reap_task_mm() and oom_reap_task() rely on exit_mmap() setting
> > MMF_OOM_SKIP before acquiring mmap_write_lock(mm):
> > 
> > mm/oom_kill.c:oom_reap_task_mm() {
> > 	...
> > 	/*
> > 	 * MMF_OOM_SKIP is set by exit_mmap when the OOM reaper can't
> > 	 * work on the mm anymore. The check for MMF_OOM_SKIP must run
> > 	 * under mmap_lock for reading because it serializes against the
> > 	 * mmap_write_lock();mmap_write_unlock() cycle in exit_mmap().
> > 	 */
> > 	if (mm_flags_test(MMF_OOM_SKIP, mm)) {
> > 		trace_skip_task_reaping(tsk->pid);
> > 		goto out_unlock;
> > 	}
> > 	...
> > }
> > 
> > With MMF_OOM_SKIP moved after free_pgtables() and rcu_barrier(),
> > exit_mmap() holds mmap_write_lock(mm) across sleeping anon_vma, i_mmap
> > and RCU barrier waits while MMF_OOM_SKIP is still clear, even though
> > unmap_vmas() and tlb_flush_mmu() have already freed the victim's
> > anonymous pages.
> 
> Correct
> 
> > If oom_reap_task() runs during this phase,
> > mmap_read_trylock(mm) fails repeatedly and oom_reap_task() finds
> > MMF_OOM_SKIP unset after MAX_OOM_REAP_RETRIES, emitting false "unable to
> > reap" warnings, task dumps, and debug_show_all_locks() output.
> 
> Right. This is likely unnecessary but I would consider it mostly
> harmless. debug_show_all_locks is nop without CONFIG_LOCKDEP which is
> the case for most production workloads. Dumping the victims stack
> is more noisy than necessary but I would rather wait for this being a
> real problem than developing a specific solution for that.
> 
> > Leaving MMF_OOM_SKIP unset between mmap_read_unlock(mm) and
> > mmap_write_lock(mm) also lets oom_reap_task_mm() grab mmap_read_lock(mm)
> > in that window, walk already-unmapped VMAs while blocking exit_mmap()
> > from starting free_pgtables(), and set MMF_OOM_SKIP in oom_reap_task()
> > before page tables are freed.
> 
> Yes. We cannot have both. oom_reaper is delayed to allow normal victim
> to finish properly before meddling with it.
> 
> > In addition, gating mm_flags_set(MMF_OOM_SKIP, mm) on
> > mm_is_oom_victim(mm) means processes killed from userspace never set
> > MMF_OOM_SKIP in exit_mmap(), breaking the MMF_OOM_SKIP checks in
> > process_mrelease().
> 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 0b19c720473a..eeb39eaeb23a 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1330,10 +1330,9 @@ void exit_mmap(struct mm_struct *mm)
>  	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
>  	 * killer will only skip this mm if it's already freed all it can.
>  	 */
> -	if (mm_is_oom_victim(mm)) {
> +	if (mm_is_oom_victim(mm))
>  		rcu_barrier();
> -		mm_flags_set(MMF_OOM_SKIP, mm);
> -	}
> +	mm_flags_set(MMF_OOM_SKIP, mm);

Since we don't set the MMF_OOM_SKIP first, doesn't that mean the reaper
may continuously find this mm to try-lock, then fail while the
rcu_barrier() is running with the mmap_write_lock() and rcu's
barrier_mutex?

>  
>  	/*
>  	 * Walk the list again, actually closing and freeing it, with preemption
>  
> > > diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> > > index 3fb70495f0826..6ff2650e1d58c 100644
> > > --- a/mm/oom_kill.c
> > > +++ b/mm/oom_kill.c
> > > @@ -614,6 +614,13 @@ static void oom_reap_task(struct task_struct *tsk)
> > >  done:
> > >  	tsk->oom_reaper_list = NULL;
> > >  
> > > +	/*
> > > +	 * Make sure that pre-exising call_rcu users will get a chance to
> > > +	 * free up memory. This might have been exiting task itself as well
> > > +	 * so call this before we hide the current victim from the oom killer.
> > > +	 */
> > > +	rcu_barrier();
> > > +
> > >  	/*
> > >  	 * Hide this mm from OOM killer because it has been either reaped or
> > >  	 * somebody can't call mmap_write_unlock(mm).
> > 
> > [Severity: Medium]
> > Can oom_reap_task() and exit_mmap() both run a redundant rcu_barrier() on
> > the same victim when MMF_OOM_SKIP is already set?
> 
> They can. Unless I miss something I do not see that as necessarily wrong
> thing to do. On the oom_reaper side of things this could slow down
> operation unnecessarily but this is not a fast path and it should
> provide a way to ensure we do not allow oom killer to go after another
> victim while there is memory being freed through rcu.
> On the exit_mmap side we are flushing after the victims active
> contribution to the rcu freed data structures from the page table
> freeing.
> 
> So I would say prefer a simpler solution for now.
> 
> Let's see whether there is a general agreement with those decisions
> before I send v3.
> -- 
> Michal Hocko
> SUSE Labs
> 
