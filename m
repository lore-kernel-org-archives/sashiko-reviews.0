Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541038;
	b=sib/yJr7elwV12VWeR3wDZCKsbtOATPhMPiQVFHCbtsFljHrRn+toDEIGTjGsk3ckVPT
	 CISCdY/nShvfpUabJGDB5Zc3mLmQImjhBZWu29XDORiAxZPq7bZnMtX36Ntatc5bWWgh3
	 lh5QOPYzGQVc8OP6FBX+vE8JH6fqdOTsm6AzqmTZS+9wsRR1V6ftmpTjeex3QNl8JxH4d
	 9MXhDwQI67yMjNf8w/o1jMrfs6eQEeFmWmQBa7aQghyf1phsUUopWSTVn1WQJxAQsr2Zv
	 L87jrrpTrQoQcf0sSlVBQFzoslq9ACqG6uY/JrztpbIRzjtAcEnYLWd2bS0z/8bC1fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541038;
	h=Received:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5RtTKBfQvAqvNu4cblztoLrfgE4fzaF47Y3mXjgpt7g=;
	b=KqJLGhr/HzOxryw4pzUSgxeIzUvfhIqt62vmm3QAota8j9fFRizfbyq4+cSZIsr292Z0
	 2tvllmDP4Mmcuymqy8TGLXt1wcKEEyT6N73TgXjPKS2QYiV8OURN6N4RIiW6hV7K/68dd
	 0RayOXwNFUj0mzXt/iF0d7D+mHahi0emtaIOPqD9dIuedpDSXoIFymWAkCF5hu6qiKqiD
	 1npC4ALcDt/LWQmdgCZBuUgdUI6721li7+MXrHcffs2eJsvb6E+f8PR/VakRmsEXc+ZQo
	 1G4ySxzYwdPdKGRH+YcM9MrhKmYZtWa9fnoQWQoDs3doWNaOooMkbU0O90PLeml3CQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f8+XDtK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0618F606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 20:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8+XDtK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F481F000D9;
	Thu, 17 Dec 2026 20:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541037;
	bh=5RtTKBfQvAqvNu4cblztoLrfgE4fzaF47Y3mXjgpt7g=;
	h=Date:From:To:Subject:Reply-To:References:In-Reply-To;
	b=f8+XDtK//jxGHe+t0AJJuQ44S4Z7le0ksB6ggYY8pnwY7KLpvrJdee9P1BCwf11us
	 OmGUzD6I5xgyYLK2Bch7jiJSc8aY/wSUCAK8EL+hr+R4uQAAFEXhpB0Ecst8+VkF/G
	 ABoYmxqfdE3PJy02kHeTk1Gv+YFm5mRICHnKbAuyv6oRXSOALa5ayS96j3+pJFt6aD
	 Lg+UVdBWslW/uLvnleHRxlQcjMKjhQ9GqtA4gfEHYL9N8migC6IFPEI3QECnj0Yuld
	 CbczLuJJi4VTTpkxYD43HZfsuj5sQxaVoqIKgiT9qjmW32IONJQHqDcQyAc60Mkehs
	 sE9K41tAnvYfw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 7C1B3CE0421; Thu, 17 Dec 2026 12:57:17 -0800 (PST)
Date: Thu, 17 Dec 2026 12:57:17 -0800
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
Message-ID: <55eab37d-90ec-4924-a72b-e7435b2424e7@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
 <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
 <axqbXhKs7_IlQuqb@tiehlicka>
 <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
 <1f639f5e-802e-41ae-b07e-cff29a499a0c@paulmck-laptop>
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
In-Reply-To: <1f639f5e-802e-41ae-b07e-cff29a499a0c@paulmck-laptop>

On Mon, Dec 14, 2026 at 11:53:17AM -0800, Paul E. McKenney wrote:
> On Thu, Dec 10, 2026 at 09:34:46AM -0800, Paul E. McKenney wrote:
> > On Thu, Dec 10, 2026 at 01:30:22PM +0100, Michal Hocko wrote:
> > > On Mon 07-12-26 09:38:48, Paul E. McKenney wrote:
> > > > On Mon, Dec 07, 2026 at 03:42:30PM +0100, Michal Hocko wrote:
> > > > > Let me add Paul, see the question at the end please. I am leaving the
> > > > > full report for more context.

[ . . . ]

> > > So is plain rcu_barrier acceptable considering that in a group kill
> > > situation it might hit many tasks at the same time?
> > 
> > It should be fine.
> > 
> > And if we do hit scalability problems, we can apply the same techniques
> > that we currently use for synchronize_rcu() scalability.
> 
> For example, if you do run into rcu_barrier() scalability trouble, the
> commit below might help.  My testing indicates that rcu_barrier() is
> most at risk on large systems having absolutely no RCU callbacks queued.
> In other cases, the increased rcu_barrier() latency reduces contention.
> 
> Of course, your mileage may vary.  And if it varies in the wrong
> direction, you know where to find me.

And rcutorture showed me the error of my ways in the positioning
of the change to "div" vs. the testing of that same variable.
Please see below for a more heavily tested version.

							Thanx, Paul

------------------------------------------------------------------------

commit 72fc8bf686e963823b251d513dae783fb5c2080c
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
index b55907f4bac12..3d557ac2f560e 100644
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
+		div = div / 2;
+		if (div <= 0) {
+			mutex_lock(&rcu_state.barrier_mutex);
+			break;
+		}
+	}
 
 	/* Did someone else do our work for us? */
 	if (rcu_seq_done(&rcu_state.barrier_sequence, s)) {
