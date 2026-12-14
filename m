Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277997;
	b=4NuC4fuXRgo7FPRL1AfbT4Xcog0Hz9gCyL4/tMz7YqDaJDFTXTPIlsmFgUdpTMcWo7je
	 hq6r9tdt9lil6mwDB+sqIW09RbscMVwacWD0mhyTB5qargNJSH98bGoFoGnmR3hmvFFKL
	 LimDzn1PGgceQUhPrKAsuEvkALBGH2XNljCF4+tCvJu40H84OeEb5+CYfb3ZKbwG2aNvn
	 QDlSj3mG5DCkvk6dG8h1yLqzJFhvBtA1Zab1PRQQ2HO462uE4euUh/RWuT2wK7PzepVLP
	 hmVoB4kSNOBoGgCMmo5K9KlwgY3mM5HRpQ59KZsmuLbglVFReuLE7GdMKNQlvcs3Lhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277997;
	h=Received:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=UjRBlAbQsPsedtWuzfopa+G47yRwEY24JulMRmmQj1s=;
	b=hxQGvQ6yNDHFOPKZ34GIijLlR6Nj02VN+O5R7uODZIc2GDXtU6xf6AXE7VFCXQBiEfJg
	 E/p7ePkbd17jBqcO7EaXjMYe7ZTicD74sqL32bFAp0jSyHEgWY7AWHKD5JnBGOcN+4H0C
	 OuA8nH4o01tPLJF9JaeyEdQYWtmc8rulJDRp0TAd3f7WooGzwcIhAer9Auy4wii2cY3kv
	 QuBmFhqHkXVSabt6cE64VYf48tcT9sKewxzSoI9xPcExXamMFY8X3Fl9TYB/eoiJ5B3qb
	 NfcVP3a72aVDeevUomM7sORirYjGD9eTrp3Z+GJagk/RWfzqbdtKnmy2EN8YmbKc8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0B5rhbN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95714606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 19:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0B5rhbN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704051F01565;
	Mon, 14 Dec 2026 19:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277997;
	bh=UjRBlAbQsPsedtWuzfopa+G47yRwEY24JulMRmmQj1s=;
	h=Date:From:To:Subject:Reply-To:References:In-Reply-To;
	b=j0B5rhbNz0JeK3HSx+TSTfH3R3dz+McjZnOYf9yey+woagNjUYe3NfHwtS4UgeY8Z
	 xb0xESHB/2LtZmf8GBELF3/vCkUd9xUy/WV3ZBt+lWq7iE3MWhbwIJ66m2N7pJFAZM
	 c75unycvsHuJzLPqYUzgEZ+ugUv5Nve5sqX/sUnZKitkXeeEb3DpwHhxVCeJwElFQy
	 9mOru3HJuotD0eU46fueN7UB1ldgD/ruB2GbK3r/IKJiMfLYWfiaZ5x+WcQLD3OhIC
	 P2YpMUCs/SSQoVt/8hvqEif/6v7UhJ5Crk08ulQ/7WLkNyvmq7g/nz+rP4fgLnsV9e
	 7dI/j9QbWcl5g==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 2B52BCE08E8; Mon, 14 Dec 2026 11:53:17 -0800 (PST)
Date: Mon, 14 Dec 2026 11:53:17 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>, sashiko-reviews@lists.linux.dev,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <1f639f5e-802e-41ae-b07e-cff29a499a0c@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
 <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
 <axqbXhKs7_IlQuqb@tiehlicka>
 <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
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
In-Reply-To: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>

On Thu, Dec 10, 2026 at 09:34:46AM -0800, Paul E. McKenney wrote:
> On Thu, Dec 10, 2026 at 01:30:22PM +0100, Michal Hocko wrote:
> > On Mon 07-12-26 09:38:48, Paul E. McKenney wrote:
> > > On Mon, Dec 07, 2026 at 03:42:30PM +0100, Michal Hocko wrote:
> > > > Let me add Paul, see the question at the end please. I am leaving the
> > > > full report for more context.
> > > > 
> > > > On Sat 05-12-26 09:08:49, sashiko-bot@kernel.org wrote:
> > > > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > > > issue to consider:
> > > > > - [Medium] mm: unconditional rcu_barrier() in exit_mmap() causes
> > > > >   host-wide IPI fan-out
> > > > > --
> > > > > 
> > > > > commit 9787fa5ac768ab0418163ad0ad5fc79777504b21
> > > > > Author: Michal Hocko <mhocko@suse.com>
> > > > > 
> > > > > mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> > > > > 
> > > > > This commit moves mm_flags_set(MMF_OOM_SKIP, mm) in exit_mmap() to run
> > > > > after free_pgtables() and tlb_finish_mmu(), adding an rcu_barrier() for
> > > > > OOM victims before setting MMF_OOM_SKIP.
> > > > > 
> > > > > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > > > > index 43e2a1ede9b84..754e3efa73666 100644
> > > > > > --- a/mm/mmap.c
> > > > > > +++ b/mm/mmap.c
> > > > > 
> > > > > [ ... ]
> > > > > 
> > > > > > @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
> > > > > >  	free_pgtables(&tlb, &unmap);
> > > > > >  	tlb_finish_mmu(&tlb);
> > > > > >  
> > > > > > +	/*
> > > > > > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > > > > +	 * killer will only skip this mm if it's already freed all it can.
> > > > > > +	 */
> > > > > > +	if (mm_is_oom_victim(mm))
> > > > > > +		rcu_barrier();
> > > > > > +	mm_flags_set(MMF_OOM_SKIP, mm);
> > > > > 
> > > > > [Severity: Medium]
> > > > > Can calling rcu_barrier() unconditionally here cause host-wide IPI storms
> > > > > under memcg OOMs?
> > > > > 
> > > > > rcu_barrier() serializes on the global rcu_state.barrier_mutex, sends a
> > > > > synchronous cross-CPU IPI to every online CPU with pending callbacks
> > > > > (including nohz_full and rcu_nocbs CPUs), and flushes bypass queues,
> > > > > hurrying CONFIG_RCU_LAZY callbacks host-wide.
> > > > > 
> > > > > Because memcg OOM kills are not rate-limited and mark_oom_victim() sets
> > > > > MMF_OOM_VICTIM on every victim, an unprivileged workload in a
> > > > > memory-limited cgroup (especially with memory.oom.group=1) can trigger
> > > > > repeated host-wide rcu_barrier() waves as tasks exit.
> > > > 
> > > > Yes, this is quite possible.
> > > 
> > > True, although concurrent rcu_barrier() calls will share a
> > > single underlying rcu_barrier() operation.  See the use of
> > > rcu_state.barrier_sequence for more information on how this is done.
> > > 
> > > But to your point, an unprivileged user-level workload could cause a
> > > continuous back-to-back series of underlying rcu_barrier() operations.
> > > Which would not be such a good thing.
> > 
> > It is not like unlimited run but a group of thousands tasks being group
> > killed might exercise rcu_barrier synchronization and this is avoidable.
> > At least that is my understanding of the Sashiko concern. How much of a
> > real deal this really is I cannot really judge TBH.
> 
> If a thousand rcu_barrier() calls happened at exactly the same time,
> with high probability there would be a handful (maybe as few as two)
> internal rcu_barrier() operations that would satisfy all the requests.
> Very large systems might see contention on rcu_state.barrier_mutex,
> but similar setups have passed muster on 1000-CPU PowerPC systems, so we
> have some reason for optimism.  (I am setting up rcuscale.c to test this.)
> 
> Oddly enough, the most stressful situation is where there are zero
> RCU callbacks queued, because in this case each internal rcu_barrier()
> operation completes quickly, reducing the number of requests that each
> such operation services.
> 
> > > > > This also runs when MMF_OOM_SKIP is already set (such as by
> > > > > oom_reap_task())
> > > > 
> > > > Yes, I will add the test. Adding a barrier when the oom_reaper wins the
> > > > race is pointless.
> > > > 
> > > > > or when free_pgtables() queued no RCU-deferred page-table
> > > > > frees.  Skipping rcu_barrier() in those cases, or using
> > > > > rcu_barrier_throttled(), would avoid unnecessary global barriers.
> > > > 
> > > > Paul, is using rcu_barrier_throttled generally recommended.
> > > > Documentation is not really explicit about that but talks mostly about
> > > > tests...
> > > 
> > > In another thread, there was concern about rcu_barrier() latency, and
> > > rcu_barrier() can be invoked directly from rcu_barrier_throttled().
> > 
> > Yes, that was latency (resp no fwd progress guarantee) in the oom
> > reaper. Here we are in the exit_mmap path which is not critical (for oom
> > victims) from that perspective. 
> 
> Very good!
> 
> > > But you are already invoking rcu_barrier() directly here, so presumably
> > > this is OK.
> > 
> > Yes.
> > 
> > > Also, please look carefully at the rcu_barrier_throttled() function.
> > > Is its brand of throttling really what you want in this case?  What
> > > it does is:
> > > 
> > > o	Loop until it has been 1/16th of a second since the last start
> > > 	of a throttled rcu_barrier() and this task successfully updated
> > > 	the start-of-throttled-rcu_barrier() time.
> > > 
> > > o	Each pass through the loop waits 1/16th of a second, then checks
> > > 	to see if some other call to rcu_barrier_throttled() invoked and
> > > 	completed rcu_barrier() in the meantime.  If this check passes,
> > > 	the rcu_barrier_throttled() does an early exit.
> > > 
> > > o	Upon exit from the loop, rcu_barrier_throttled() invokes
> > > 	rcu_barrier() and returns.
> > 
> > OK, thanks for the clarification. It seems to be overdoing for what I
> > really need here. Especially for the group kill I would be more than
> > fine to wait for the first batch of rcu callbacks. This should free up
> > just enough to not worry about delayed frees anymore. The problem is
> > that I have not enough information to make that decision at that time.
> > 
> > So is plain rcu_barrier acceptable considering that in a group kill
> > situation it might hit many tasks at the same time?
> 
> It should be fine.
> 
> And if we do hit scalability problems, we can apply the same techniques
> that we currently use for synchronize_rcu() scalability.

For example, if you do run into rcu_barrier() scalability trouble, the
commit below might help.  My testing indicates that rcu_barrier() is
most at risk on large systems having absolutely no RCU callbacks queued.
In other cases, the increased rcu_barrier() latency reduces contention.

Of course, your mileage may vary.  And if it varies in the wrong
direction, you know where to find me.

							Thanx, Paul

------------------------------------------------------------------------

commit aa6c34da52db6cedfdd29dd56de4d70a178dff73
Author: Paul E. McKenney <paulmck@kernel.org>
Date:   Fri Dec 11 15:36:16 2026 -0800

    rcu: Add limited exponential backoff to rcu_barrier() mutex acquisition
    
    Running an rcu_barrier() throughput test on more than a couple hundred
    threads on a 300-CPU x86 system results in excessive delays due to
    contention on rcu_state.barrier_mutex.  This commit therefore applies
    limited exponential backoff to this mutex acquisition, but also checking
    to see if someone else did the needed underlying rcu_barrier() operation.
    If the backoff would exceed a full second, fall back to unconditional
    acquisition.
    
    If limited exponential backoff proves insufficient, another instance of
    funnel locking can be put into service.
    
    Signed-off-by: Paul E. McKenney <paulmck@kernel.org>

diff --git a/include/trace/events/rcu.h b/include/trace/events/rcu.h
index 991fd6f41e4b0..747dc4ca39fcd 100644
--- a/include/trace/events/rcu.h
+++ b/include/trace/events/rcu.h
@@ -788,6 +788,7 @@ TRACE_EVENT_RCU(rcu_torture_read,
  *	"Begin": rcu_barrier() started.
  *	"CB": An rcu_barrier_callback() invoked a callback, not the last.
  *	"EarlyExit": rcu_barrier() piggybacked, thus early exit.
+ *	"EarlyExitNoMutex": rcu_barrier() piggybacked without acquiring mutex.
  *	"Inc1": rcu_barrier() piggyback check counter incremented.
  *	"Inc2": rcu_barrier() piggyback check counter incremented.
  *	"IRQ": An rcu_barrier_callback() callback posted on remote CPU.
diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index b55907f4bac12..58fabb945a77a 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -4028,6 +4028,7 @@ static void rcu_barrier_handler(void *cpu_in)
 void rcu_barrier(void)
 {
 	uintptr_t cpu;
+	int div = HZ;
 	unsigned long flags;
 	unsigned long gseq;
 	struct rcu_data *rdp;
@@ -4039,8 +4040,24 @@ void rcu_barrier(void)
 	s = rcu_seq_snap(&rcu_state.barrier_sequence);
 	rcu_barrier_trace(TPS("Begin"), -1, s);
 
-	/* Take mutex to serialize concurrent rcu_barrier() requests. */
-	mutex_lock(&rcu_state.barrier_mutex);
+	// Take mutex to serialize concurrent rcu_barrier() requests.
+	// Use exponential backoff for high contention.  If this proves
+	// insufficient, there is always funnel locking.
+	for (;;) {
+		if (mutex_trylock(&rcu_state.barrier_mutex))
+			break;
+		schedule_timeout_uninterruptible(HZ / div);
+		if (rcu_seq_done(&rcu_state.barrier_sequence, s)) {
+			rcu_barrier_trace(TPS("EarlyExitNoMutex"), -1, rcu_state.barrier_sequence);
+			smp_mb(); /* caller's subsequent code after above check. */
+			return;
+		}
+		if (div <= 0) {
+			mutex_lock(&rcu_state.barrier_mutex);
+			break;
+		}
+		div = div / 2;
+	}
 
 	/* Did someone else do our work for us? */
 	if (rcu_seq_done(&rcu_state.barrier_sequence, s)) {
