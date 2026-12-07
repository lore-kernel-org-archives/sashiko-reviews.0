Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665129;
	b=ydGMOY5Ik0dq1CnA/j/OAvSoaCc5J2DoLSZvEVv/qDSkSGJQ0cTEVVymcIC9uRgvd/eZ
	 3CBX6TokBV7/JBjVogsfrOi8+EsttdBXoO1R+oWGPEEknjznzIOXIg3wk60eQc7fkhr6X
	 fT6+oXT10/QQYaEAn+yPx6T9POwzZy9PXgRuJRKjWL8CpJLE5ZDYp8F2kZoL4VVdwmoOH
	 eJvxinwlC6uktNw5QJJ9j7dzDcASUrVdOMLJ31EYeexEfVG1LR+RsIu5OsqfFFdZVPKPh
	 dL/YZp1FdcgjvXXh/G/n2qvmBJVoNTtAt/i4Z9CbZOCuI7ho8LvexIoWI6YB8XJpN8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665129;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IQ0rdsOpQoMhupCOXlE00qG9NEbv3dXWFX0uK2Iw+oM=;
	b=gRopXgjKmjV/sVfEhnnThI+3+Js6/S7Q7mJV3zlb/+Vj6U6QjF3S0NJ9yIiY8P4hbx3y
	 wjXa96HC8F8Hnk/4VI3XUFxxNKbKcrhFBgefUFFBOig3Ei5njeHzMvbMp051k1J8DzhCP
	 CpC0cRQP0Xqbv8EFWU1tMnb/hapnm4Cxfu3DqLXpUBAM3o2Co7jg6JxwbKwg+jCRU2gky
	 d5KVwnE7PQ8mhMUyMXxW2bFkXp9gQkLJ9kl/afZXkxXOR7rxuo5r+6XzkOeJZiZM5JPLL
	 WzdZ6ggCIPNgXP+EyrYiC+RFvYbQUu2Xi3EQD+JbVNRSp5pYtzIxBixFRhVugO8NG4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KG4SLcAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA713606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 17:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KG4SLcAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E97341F00936;
	Mon,  7 Dec 2026 17:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665129;
	bh=IQ0rdsOpQoMhupCOXlE00qG9NEbv3dXWFX0uK2Iw+oM=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=KG4SLcAqQIVkz9igLljlx35nM15D5i08Gfs/V77gBTNR/ACRDh5qd04+hGZ5pYlhe
	 b3qYSb330RSZLJsVrhI7WBq5xmvkDDXt94UC9ayTCo4oB+d/+5QzAFGAd9KQwJNL7v
	 zNYZvVelwrBLRXjLZ9ZutJ5H+kHImx2CLRBQHvltawTG0Es0BnP2uKr4rE9Qe2S9E0
	 /ACVNnTsKWwJVW1y38ji8A5lsndnTRMnfQ91bAmOCLm4ToqriXhtzIFBpNLgG11AHq
	 Tys7QeURAWkNNOqKKihThJpgQsc3xhf2zUyuvxy1IV3XBg0T9BkDlKOXfeKQjK/B42
	 9sBa4m/2GD5Mg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id A9700CE08D3; Mon,  7 Dec 2026 09:38:48 -0800 (PST)
Date: Mon, 7 Dec 2026 09:38:48 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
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
In-Reply-To: <axbF1lkAO8Fo8bq-@tiehlicka>

On Mon, Dec 07, 2026 at 03:42:30PM +0100, Michal Hocko wrote:
> Let me add Paul, see the question at the end please. I am leaving the
> full report for more context.
> 
> On Sat 05-12-26 09:08:49, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mm: unconditional rcu_barrier() in exit_mmap() causes
> >   host-wide IPI fan-out
> > --
> > 
> > commit 9787fa5ac768ab0418163ad0ad5fc79777504b21
> > Author: Michal Hocko <mhocko@suse.com>
> > 
> > mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> > 
> > This commit moves mm_flags_set(MMF_OOM_SKIP, mm) in exit_mmap() to run
> > after free_pgtables() and tlb_finish_mmu(), adding an rcu_barrier() for
> > OOM victims before setting MMF_OOM_SKIP.
> > 
> > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > index 43e2a1ede9b84..754e3efa73666 100644
> > > --- a/mm/mmap.c
> > > +++ b/mm/mmap.c
> > 
> > [ ... ]
> > 
> > > @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
> > >  	free_pgtables(&tlb, &unmap);
> > >  	tlb_finish_mmu(&tlb);
> > >  
> > > +	/*
> > > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > +	 * killer will only skip this mm if it's already freed all it can.
> > > +	 */
> > > +	if (mm_is_oom_victim(mm))
> > > +		rcu_barrier();
> > > +	mm_flags_set(MMF_OOM_SKIP, mm);
> > 
> > [Severity: Medium]
> > Can calling rcu_barrier() unconditionally here cause host-wide IPI storms
> > under memcg OOMs?
> > 
> > rcu_barrier() serializes on the global rcu_state.barrier_mutex, sends a
> > synchronous cross-CPU IPI to every online CPU with pending callbacks
> > (including nohz_full and rcu_nocbs CPUs), and flushes bypass queues,
> > hurrying CONFIG_RCU_LAZY callbacks host-wide.
> > 
> > Because memcg OOM kills are not rate-limited and mark_oom_victim() sets
> > MMF_OOM_VICTIM on every victim, an unprivileged workload in a
> > memory-limited cgroup (especially with memory.oom.group=1) can trigger
> > repeated host-wide rcu_barrier() waves as tasks exit.
> 
> Yes, this is quite possible.

True, although concurrent rcu_barrier() calls will share a
single underlying rcu_barrier() operation.  See the use of
rcu_state.barrier_sequence for more information on how this is done.

But to your point, an unprivileged user-level workload could cause a
continuous back-to-back series of underlying rcu_barrier() operations.
Which would not be such a good thing.

> > This also runs when MMF_OOM_SKIP is already set (such as by
> > oom_reap_task())
> 
> Yes, I will add the test. Adding a barrier when the oom_reaper wins the
> race is pointless.
> 
> > or when free_pgtables() queued no RCU-deferred page-table
> > frees.  Skipping rcu_barrier() in those cases, or using
> > rcu_barrier_throttled(), would avoid unnecessary global barriers.
> 
> Paul, is using rcu_barrier_throttled generally recommended.
> Documentation is not really explicit about that but talks mostly about
> tests...

In another thread, there was concern about rcu_barrier() latency, and
rcu_barrier() can be invoked directly from rcu_barrier_throttled().
But you are already invoking rcu_barrier() directly here, so presumably
this is OK.

Also, please look carefully at the rcu_barrier_throttled() function.
Is its brand of throttling really what you want in this case?  What
it does is:

o	Loop until it has been 1/16th of a second since the last start
	of a throttled rcu_barrier() and this task successfully updated
	the start-of-throttled-rcu_barrier() time.

o	Each pass through the loop waits 1/16th of a second, then checks
	to see if some other call to rcu_barrier_throttled() invoked and
	completed rcu_barrier() in the meantime.  If this check passes,
	the rcu_barrier_throttled() does an early exit.

o	Upon exit from the loop, rcu_barrier_throttled() invokes
	rcu_barrier() and returns.

For example, if there is a long RCU grace period (say a few seconds),
and if there are callbacks that cause rcu_barrier() to wait for
that grace period, you can end up with multiple concurrent calls to
rcu_barrier_throttled() all waiting on rcu_barrier().  Maybe that is OK?

Other than that, rcu_barrier_throttled() is declared static, and to be
used in mm/mmap.c, it would need to be exported.  Which can be done.

But please check that it really does what you want first.  ;-)

							Thanx, Paul

> I will fold this into v4 unless there are any objections
> --- 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index eeb39eaeb23a..65d336c8b2ca 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1330,8 +1330,8 @@ void exit_mmap(struct mm_struct *mm)
>  	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
>  	 * killer will only skip this mm if it's already freed all it can.
>  	 */
> -	if (mm_is_oom_victim(mm))
> -		rcu_barrier();
> +	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
> +		rcu_barrier_throttled();
>  	mm_flags_set(MMF_OOM_SKIP, mm);
>  
>  	/*
> -- 
> Michal Hocko
> SUSE Labs
