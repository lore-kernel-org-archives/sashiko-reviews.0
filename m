Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905836;
	b=Y+apmmbfneNZck/fYXXlrjCMijfqzYZU/BWKZCWIMrLJqbw/Dii4tOPCOxxm/TN2gSuQ
	 u1gp0AzUo1pNTb/fhbWQqHARZfWOsCcA6TOI9hW4leX1ZWoJByIdsjQWM2BLeOTNcP8sy
	 1vLxKqProMYawQbVVSYXed73ZBWFB26am5dXfjhQiWFTkUkVStTTGa4Ywdeahjz/ZIlAz
	 9c/y8VZFXM2FNZc0MbEo68td3a413aBLzBLXkJqzcTwKXfTS/ugPaRqWWlZwLCZQaNdDm
	 QjkPCXFu3eyZU3CaLu87OblYVu1St/E2dszB7/I152Fs5LlsuLihL4ma3RFQYsasgGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KWdELzIqyLdXEKf4Ic+nvKF4+gmM8Wu4CmGFYjoqPj4=;
	b=PCKNAgWBVzevq2X5P4Khs9i2vhtsRZUo10K9N/7pEJkEhkZQjpnCsSymI8KkmwE7NvW8
	 futlm28HkOlDXaPgnUtwZEAN4+YR0fUOJaauI8EG9ctlpYg42QTSAJdTLA/9RUFjaH0CB
	 BQA8arFpBpoFPVaUPUiuQvqDykUSry2HwmjsNfNU+9Ckpy5iAJeU+cn1zABlFmxuRuwtB
	 G5nKHUO1Ko15BJH3nLqA05vS/WT309hrqBECdOltYXf2t7/Txa+YZ/it/zfG+zKUyrtoY
	 FJahWxZGJuFsbqqjWOVz0mdqt4IaIlB9KgnBAU4+LUYfE+WJSba2eekKAvogJtKeAiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gFgaepde;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69377606A325
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 12:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69377606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gFgaepde
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so438863f8f.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796905835; x=1797510635; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KWdELzIqyLdXEKf4Ic+nvKF4+gmM8Wu4CmGFYjoqPj4=;
        b=gFgaepde16wdo+6Y728dp4VB1JbHYnvNwJyWxDDC8bfssDCN1GbSUUaiJ6lFB6RXCn
         0le98IHiFJ6EdjGEXJFv6btRZYMVbin0xhez+Mh1+zHoprWM2MjzNTpFVk2LCkXW8iGY
         MXadmXd0AiNSI8hFkf+ka85ruuoWOi9YuctrBgL1jWFKGTQJtokWaUZaY1kfOIm39Z43
         JaSrOV0syw4xualJV6yvR9UmIeVyfgb0VbeZY5SbHpUj+8PaLeWhiqV0Pc8vq3/PfdAe
         TayCOD+wAsrhXSxgIwFdZs0lEnab/Gxn908AHTYPPjZ9z9xw+uasrDDTqAx3HYvIsbzG
         XGww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905835; x=1797510635;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KWdELzIqyLdXEKf4Ic+nvKF4+gmM8Wu4CmGFYjoqPj4=;
        b=hObA7K/diL5qOWLdJcowCZEE5bR6TpsSaaitfP2kK04QCFFx0qNBRNXJ68ZtG8mnbX
         TG8/Q+Xi7jKrpGXBQ7HbpOdnZ9FY62UDe06F6/v+oJWz/LzKnLEiC3o50RGeW4f5TAAB
         eXTG7rnvqINq0rE46J7e2ELJsy1tv4gjPpHUpfLdTzK3p3ti9U6sQ8EDlFc0/cA2JWVl
         bj7cZRc4toXazh+xRKC2DNbpd+JUVnvbDQjSh01hSWYt3T0H/dugQDBb4X0xnZuq0R4Q
         O83PDvuYUzF+mZY46uwMIw4QlISIDQrMDnSB4+Ka2xNcYj4o1ZwpVQE2m2gsJVW+GPqE
         xhpQ==
X-Gm-Message-State: AB4q+uG11T/OU00vdHFVj5MJ3hfF0bHsqN5aER2lY3G0Nx98y0L9qYoY
	yZZHMbcx0umHKMHoQsw1/WO14v20UueoqtvbqmbwObvmDQa3aKiQDD9hKhPZP6Rvgaw=
X-Gm-Gg: AZFdTZdc5Nx93KnZJ8MWIn5sA2Lt1U9q9QGgcF3/4HO/cpJxusHZs6YAtObisXWClda
	3gETbpg9BkkJNNpBDh7en8gemLXOYC0nUONGLPJVolUfG2M139wOTj+PTSpxinEpIlwjIDzcghr
	Fuw76H8qsLXM/KAV2/ystjfelGlMEZacekzdGerVTDUFOguYASh44srfeDmRgu1r1RqL0aeeHWa
	0jvBedK5tF+kz7y63aOd2Sv0Jt0jYWZSZivkAe70UxCER9JComR6QFccljLrwGiy9qTTOf/+nNt
	pnTLY+V8rFaMcuZ35FJ5b3EY+Iu36uLCkNX0WGitfChlXzUD6xP1YQri3o0g8yzaxKd0HiK+IGL
	ZIMg/lA7EWI6cB/hm67KjCzR+UE7pnOylxXULnXSIqXTCo1tpvnJa1pkrHonN1ys1qGSAYe4hl+
	+FCpdSPhTT/s4Rf597el5gv/FMSUGq3YEEvV8W4Z+hiext1OffVRzeub2+kTnTUhyUb/KAuhD6P
	3L+5UD86TpCOJQdcspQH6jac9x1/L48u4ZbtdesSZOp4wsjHafGXrU1+JEUSnoweDtbsFXc2AKH
	1lKCNuttfiee4ThzdUmsnCyIjhxM2JqqBxBVEFkx1tFlEgibb5jzwxMOISOUKOFN
X-Received: by 2002:a05:6000:2909:b0:4d1:41c0:23ad with SMTP id ffacd0b85a97d-4e0466ffd68mr10245798f8f.24.1796905834629;
        Thu, 10 Dec 2026 04:30:34 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e1c18ddc47sm5678767f8f.11.2026.12.10.04.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:30:34 -0800 (PST)
Date: Thu, 10 Dec 2026 13:30:22 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <axqbXhKs7_IlQuqb@tiehlicka>
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
 <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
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
In-Reply-To: <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>

On Mon 07-12-26 09:38:48, Paul E. McKenney wrote:
> On Mon, Dec 07, 2026 at 03:42:30PM +0100, Michal Hocko wrote:
> > Let me add Paul, see the question at the end please. I am leaving the
> > full report for more context.
> > 
> > On Sat 05-12-26 09:08:49, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Medium] mm: unconditional rcu_barrier() in exit_mmap() causes
> > >   host-wide IPI fan-out
> > > --
> > > 
> > > commit 9787fa5ac768ab0418163ad0ad5fc79777504b21
> > > Author: Michal Hocko <mhocko@suse.com>
> > > 
> > > mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> > > 
> > > This commit moves mm_flags_set(MMF_OOM_SKIP, mm) in exit_mmap() to run
> > > after free_pgtables() and tlb_finish_mmu(), adding an rcu_barrier() for
> > > OOM victims before setting MMF_OOM_SKIP.
> > > 
> > > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > > index 43e2a1ede9b84..754e3efa73666 100644
> > > > --- a/mm/mmap.c
> > > > +++ b/mm/mmap.c
> > > 
> > > [ ... ]
> > > 
> > > > @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
> > > >  	free_pgtables(&tlb, &unmap);
> > > >  	tlb_finish_mmu(&tlb);
> > > >  
> > > > +	/*
> > > > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > > +	 * killer will only skip this mm if it's already freed all it can.
> > > > +	 */
> > > > +	if (mm_is_oom_victim(mm))
> > > > +		rcu_barrier();
> > > > +	mm_flags_set(MMF_OOM_SKIP, mm);
> > > 
> > > [Severity: Medium]
> > > Can calling rcu_barrier() unconditionally here cause host-wide IPI storms
> > > under memcg OOMs?
> > > 
> > > rcu_barrier() serializes on the global rcu_state.barrier_mutex, sends a
> > > synchronous cross-CPU IPI to every online CPU with pending callbacks
> > > (including nohz_full and rcu_nocbs CPUs), and flushes bypass queues,
> > > hurrying CONFIG_RCU_LAZY callbacks host-wide.
> > > 
> > > Because memcg OOM kills are not rate-limited and mark_oom_victim() sets
> > > MMF_OOM_VICTIM on every victim, an unprivileged workload in a
> > > memory-limited cgroup (especially with memory.oom.group=1) can trigger
> > > repeated host-wide rcu_barrier() waves as tasks exit.
> > 
> > Yes, this is quite possible.
> 
> True, although concurrent rcu_barrier() calls will share a
> single underlying rcu_barrier() operation.  See the use of
> rcu_state.barrier_sequence for more information on how this is done.
> 
> But to your point, an unprivileged user-level workload could cause a
> continuous back-to-back series of underlying rcu_barrier() operations.
> Which would not be such a good thing.

It is not like unlimited run but a group of thousands tasks being group
killed might exercise rcu_barrier synchronization and this is avoidable.
At least that is my understanding of the Sashiko concern. How much of a
real deal this really is I cannot really judge TBH.

> > > This also runs when MMF_OOM_SKIP is already set (such as by
> > > oom_reap_task())
> > 
> > Yes, I will add the test. Adding a barrier when the oom_reaper wins the
> > race is pointless.
> > 
> > > or when free_pgtables() queued no RCU-deferred page-table
> > > frees.  Skipping rcu_barrier() in those cases, or using
> > > rcu_barrier_throttled(), would avoid unnecessary global barriers.
> > 
> > Paul, is using rcu_barrier_throttled generally recommended.
> > Documentation is not really explicit about that but talks mostly about
> > tests...
> 
> In another thread, there was concern about rcu_barrier() latency, and
> rcu_barrier() can be invoked directly from rcu_barrier_throttled().

Yes, that was latency (resp no fwd progress guarantee) in the oom
reaper. Here we are in the exit_mmap path which is not critical (for oom
victims) from that perspective. 

> But you are already invoking rcu_barrier() directly here, so presumably
> this is OK.

Yes.

> Also, please look carefully at the rcu_barrier_throttled() function.
> Is its brand of throttling really what you want in this case?  What
> it does is:
> 
> o	Loop until it has been 1/16th of a second since the last start
> 	of a throttled rcu_barrier() and this task successfully updated
> 	the start-of-throttled-rcu_barrier() time.
> 
> o	Each pass through the loop waits 1/16th of a second, then checks
> 	to see if some other call to rcu_barrier_throttled() invoked and
> 	completed rcu_barrier() in the meantime.  If this check passes,
> 	the rcu_barrier_throttled() does an early exit.
> 
> o	Upon exit from the loop, rcu_barrier_throttled() invokes
> 	rcu_barrier() and returns.

OK, thanks for the clarification. It seems to be overdoing for what I
really need here. Especially for the group kill I would be more than
fine to wait for the first batch of rcu callbacks. This should free up
just enough to not worry about delayed frees anymore. The problem is
that I have not enough information to make that decision at that time.

So is plain rcu_barrier acceptable considering that in a group kill
situation it might hit many tasks at the same time?
-- 
Michal Hocko
SUSE Labs
