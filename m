Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549406;
	b=s6nWqponcru9dgzsADX9/0QwDvqBXz5uCp06qqF9fPZrGliq80rRlsj/dozdsYFY97Am
	 3RbbxSsCo1jUAB/8a+C4daHjvd2cUBP9hE7WDd56oaNSW9DZVSqUNG/US/b0+BZvMo/7f
	 ZeOZjq9Gav7hVlpnWroJv7raIDKWE+Dk6ZCXXtMCEDfOLyWfipEOaydjtVK6/1t80lQHY
	 0DE1CBTGIErozXKdrIn5Mii8pDQa+D+HdjADK3MXPOEN6W283zn2lC9lJ4TAuIoWDxQ/B
	 eGmWYZJlZKwvBOGh0CYicI7Rg+wRrey10uVdkpiGZuPNzN0zMTQ7BGucZo90j8pJliw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549406;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=aOxHwcFB9zhDzGPhN6RobRvXKJ4fCEIwEorlqMNVX6w=;
	b=OUGcWOyEnMYxZbsZys40HYgWO3O+Ri5uaqdTLuP29QjpAbCBc759UBLRz8E4dyhyPbGS
	 v6HQ46tf5yUQDp++bpeUmLU2i8ZEdUJRvYhLgHkOwjJOLOfeNs7aEsdUBRtOVtFeNaRwN
	 6ZcBJc2if2xt/OvgR1f5w8aOxVDr3GCP3AFLEaBsa9xiF6aEHLDWAuXFxJ00vmuLzQtBp
	 bhj1qG4JyKxzkeceIS9T9xXfNmMkZgkGyESRx+/gBnQRSjdbkukTyqE+CuET9v5+WcvYz
	 O1Dwg1oLrE98aEMmUvrDGkhtL7T4hTUdcDmSvgDdNWGntXMlkr4YdIGqNFythU69PgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MSUsRs/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EA3606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 13:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSUsRs/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB43A1F000DA;
	Tue, 29 Dec 2026 13:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549406;
	bh=aOxHwcFB9zhDzGPhN6RobRvXKJ4fCEIwEorlqMNVX6w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MSUsRs/oqvMxGeWFms4NM7ALJiKg+i0Ug8cjbCWa1JI2ZBuLlTXnUMrBL+LWfz6pH
	 jZarmmVIxwwBHGmMA1VYXgT8+GVffCsQO0GptQoAoPppYoo0Hfyqkzc6BDy0dn1ild
	 IuAVV4ekdDPx/n5ORnCuM/b1GZHJzfS66LotZNqV+HBIt29y5cnxKAzlItQGAHsYtG
	 okRF05009ClVBk3AJyxo/ESOYBdDrQJysS020nM7PdrNj0zjikntmar9r+VSuuzQbg
	 R8KRQqpm5ifVosjB4kNM3OyqvfNLGJiPLzfD6q+TXwpfVEJhLIYp8BPHAEMorNqYp0
	 PULbEJoSiYgFw==
Date: Tue, 29 Dec 2026 14:03:23 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@kernel.org>,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 2/4] sched/cputime: Flush pending vtime when TASK_DEAD
Message-ID: <azOvm3aeD5bNJ3sq@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-2-keisuke.nishimura@inria.fr>
 <sashiko-outbox-287366@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-287366@kernel.org>

Le Thu, Dec 24, 2026 at 01:20:04PM +0000, sashiko-bot@kernel.org a écrit :
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] sched/cputime: vtime_task_switch() skips TASK_DEAD flush on
>   non-vtime CPUs
> --
> 
> commit fb0df21b7c6d47ba637f0c494865e8fd52c0808d
> Author: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> 
> sched/cputime: Flush pending vtime when TASK_DEAD
> 
> This commit flushes pending user, system, and guest vtime in
> vtime_task_switch_generic() when switching out a TASK_DEAD task.
> 
> > diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> > index 17f3cbd5d403a..822c55a5e4a06 100644
> > --- a/kernel/sched/cputime.c
> > +++ b/kernel/sched/cputime.c
> > @@ -1001,6 +1001,23 @@ void vtime_task_switch_generic(struct task_struct *prev)
> >  		__vtime_account_idle(vtime);
> >  	else
> >  		__vtime_account_kernel(prev, vtime);
> > +
> > +	if (unlikely(READ_ONCE(prev->__state) == TASK_DEAD)) {
> > +		if (vtime->utime) {
> > +			account_user_time(prev, vtime->utime);
> > +			vtime->utime = 0;
> > +		}
> > +		if (vtime->stime) {
> > +			account_system_index_time(prev, vtime->stime,
> > +						  CPUTIME_SYSTEM);
> > +			vtime->stime = 0;
> > +		}
> > +		if (vtime->gtime) {
> > +			account_guest_time(prev, vtime->gtime);
> > +			vtime->gtime = 0;
> > +		}
> > +	}
> 
> [Severity: Medium]
> Does this miss flushing pending vtime when a task migrates from a nohz_full
> CPU to a housekeeping CPU before exiting?
> 
> vtime_task_switch() only calls vtime_task_switch_generic() when
> vtime_accounting_enabled_this_cpu() is true.  On housekeeping CPUs,
> tick_nohz_init() does not enable context tracking, so that check returns
> false.
> 
> If a task accumulates sub-tick vtime on a nohz_full CPU and later exits on a
> housekeeping CPU, finish_task_switch() -> vtime_task_switch() bypasses this
> flush and up to TICK_NSEC of pending vtime is lost.

Right.

-- 
Frederic Weisbecker
SUSE Labs
