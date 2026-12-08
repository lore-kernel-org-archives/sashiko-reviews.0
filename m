Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726708;
	b=AeBwoBRSBKwxscZDHddpENWIuKWftW5eODWIU2rFKiZQZbQ4HYBOP7HJM+VrPID/jEs1
	 b0e3NcdTJjhPsQvk5cWTptlVKTjG9S6AUv2XkFL2t42FxTK80m991wj8rkOwe13WG8K9T
	 I4oAHTDelyGDW//tL3ZztCkdsso74NwhXWGiT/NpGgNyMlv24vGsLgBBWMUb+7kvobdGq
	 12xpxGeT9P+AlR1NSMAfCaCLeV7YGlO2UDHvLF8YdteJANXPCrcPLWQBTSgSN023AM0ZJ
	 vK3lqO2SD8K2HNNeSUtGhxf8saFEbRcZuMfHdub9eLFDKJYUrHNztjGfd/UjwbnS9Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=HcTCNtmhfDRxbxZDZ4/fuiiNAcnj6utxWQaK+pbPgaY=;
	b=UXcQCI1JlFhNICOndTAqHnggOCGaR3Hv5juNRn8JjsaKJD5LqHGbCQKLFn/kKxjIgrqp
	 xnWW8rJ2byjIYcfd+/fGnNCpCehXksBhnF9ixkPqZys7lvW61cqm62iTmlIsWz8+3ehqb
	 Y/FgS4hKmlo4INEDkrSPaIn7QZ42inSE4bJiEQpJLMX9e+A+ZHTEQO6O4TVB+LBGXABVt
	 SLIa8wJfAAMjb2dZIOg5h75kTi0f+bHQNJ2j80xd864h8StUAu3HgNWk/zdR8k9tYP3hB
	 cCD/gNptjTlrfvjWEk47GGLcm3+Kp+h6EC955sdXEEHjJcVnBUxdg6JP+Xq7+hGEVyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XJNVnbCe;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3125A606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 10:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3125A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XJNVnbCe
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3565320f8f.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 02:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796726705; x=1797331505; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcTCNtmhfDRxbxZDZ4/fuiiNAcnj6utxWQaK+pbPgaY=;
        b=XJNVnbCe8xtXZr6eRXOwjgjUhjBgnVCUnfS5qp8Np0K+PiyBvA01bTN1s+AXvN/jYL
         nzkMb/P251ctjeZ3AiyONeNgF1Wt7NHDWGSGlsXwXRrRB36L6BP6bD03Y8OyeE8cw2qn
         revqJ1tbLdJO8BzfITEt2mfrVFWIkuJCWaQk5JKvAzBT/ohTHTs9fMmWP16/3a9woaqi
         Sgo1X7tmkWw64RX0VLeffcZ8JLkZAKHCJ7iwHlLpmp+iK8PaWbP6FIha05FJCJZXCPC6
         pbrdVfo36DnmZJwkH79FO8Ooywn/P/z3lO1upayuhwPKqY8XDfzmT0RJsU8rXl0Jvpjz
         yhKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726705; x=1797331505;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HcTCNtmhfDRxbxZDZ4/fuiiNAcnj6utxWQaK+pbPgaY=;
        b=FV2Kp1i85bwLOY+n5ccoqetDEchdYrH9EeGUM66xRTwzZCF9MJND0ZHcx/nKUT7t97
         13nV5Q+upFky6RKtZ1804tsAwigtiFsQ2mESopKslumlnPOZX9oKo2pACNn0WJOz5FXk
         wbclJI0J/5o467fAzpshI+fLJW2iaBt0a7GRX58d8eEbGqcanEl2FY8YgCcPZXi4x3Sl
         styAwW5Sg+APH9MnHOsNW1Dfr0xPf2rxOt3Vf3DREnFfk/XsdpkXTnoQcJ3yc/5mtOVl
         94Oyh0DBK5nJMKw0Yyoeu9TpTcKzxt3FWXMknPkw1WZvZwK0L+sKk5QsxIyxxMEPBCSz
         2/kw==
X-Gm-Message-State: AB4q+uFgrgr4PT7aWTNfNQ8cfQ4MNzrYSC0NZ32oB0S2H5HWK31MoVkl
	mSQMS48dn3TBS+EUNE2wIjYFqDF7u8lmRa0g9cqGvkGh6ouY2x5vzLnUaFc9cohijjI=
X-Gm-Gg: AZFdTZf9M1yvIIhAvcbQUslxTWfH0kMScjh4389CTL8gc40rmVTy9hKoYXbNwkJYKRE
	Xi8qv6POv0O2+sYQNfHMl2e3Eg78FbYVgiUNddDm0pZtJucXWMROIgxgwZpXgivMvutHhogCGPr
	QBsoxH6/9EqQ0m0vYNnRDdAbYu5c6U9XNUgAToYT7Jx6K+o/aCeibNPWv8LUlGKWBTz1zKYhndM
	lc8wADo9up/+3io9iZLydVCvwokYpNPirWruPh7hpa/7Y7Gio6EKNjiHGS3iNHJFw/4SBJe3iDG
	dynTtlQo1aM0AG4sJLIpdsi/87mTu91fkOUQkRPftp6rX9qdE++LOu52WcGq5CsMvfpBTowmLHF
	q98yKWkot7Gy9sN+cT0jg3YTr/LWusR2qgDHmK5YgMf0yr8oj0WVL2amaD/DPFby81AIf+AVD1X
	HEq39mPs0WQgh4Pi7bDxLLLhkQdjcpPI8JIbEUrjk0u0ZEUSc9JG3GzRaITqGhgvg5+q1RSiqgf
	CCOFOMbq+KCcgiF/X+6ChOZD8VL8UEIGtzfkNtZvCCoHGPQ6Kc+k6hWY3uxkogbCEh7czPdwowT
	9PXXc5dDZYYSsT1sMTtbAZu9ZoD+dw==
X-Received: by 2002:a05:6000:2c09:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4d1e8cc360dmr27883034f8f.18.1796726705527;
        Tue, 08 Dec 2026 02:45:05 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm31053129f8f.7.2026.12.08.02.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:45:04 -0800 (PST)
Date: Tue, 8 Dec 2026 11:45:03 +0100
From: Petr Mladek <pmladek@suse.com>
To: Yafang Shao <laoar.shao@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, jpoimboe@kernel.org, mbenes@suse.cz,
	joe.lawrence@redhat.com, song@kernel.org,
	live-patching@vger.kernel.org
Subject: Re: [PATCH v2] livepatch: Avoid blocking tasklist_lock too long
Message-ID: <axffrxl62sQ6I4cA@pathway.suse.cz>
References: <20261123024119.16154-1-laoar.shao@gmail.com>
 <sashiko-outbox-228569@kernel.org>
 <CALOAHbBQytiNG1+JQi0kDGRtkXzQR0Lua-DyeB1xq86HNBGASA@mail.gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALOAHbBQytiNG1+JQi0kDGRtkXzQR0Lua-DyeB1xq86HNBGASA@mail.gmail.com>

On Mon 2026-11-23 11:56:13, Yafang Shao wrote:
> On Mon, Nov 23, 2026 at 10:52 AM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] livepatch: broken current handling in
> >   klp_try_complete_transition()
> > --
> >
> > commit 9627aa0e09bd9a194e83552843dfca92987dfda2
> > Author: Yafang Shao <laoar.shao@gmail.com>
> >
> > livepatch: Avoid blocking tasklist_lock too long
> >
> > This commit splits the task iteration in klp_try_complete_transition() into
> > a first pass under rcu_read_lock() and a conditional second pass under
> > tasklist_lock to reduce tasklist_lock hold times during livepatch
> > transitions.
> >
> > Link: https://github.com/redis/redis [0]
> > Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail.com/ [1]
> > Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [2]
> > Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimboe/ [3]
> >
> > > diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> > > index ef70ff582da18..e5df13fa6fbde 100644
> > > --- a/kernel/livepatch/transition.c
> > > +++ b/kernel/livepatch/transition.c
> > > @@ -444,12 +444,38 @@ void klp_try_complete_transition(void)
> > >        *
> > >        * Usually this will transition most (or all) of the tasks on a system
> > >        * unless the patch includes changes to a very common function.
> > > +      *
> > > +      * To avoid holding the tasklist_lock for too long, we iterate over the
> > > +      * tasks in two passes. In the first pass, we use the lightweight RCU
> > > +      * read lock to iterate through most tasks. This pass will cover the
> > > +      * majority of tasks, except for some newly forked tasks which may be
> > > +      * added into the tasklist concurrently. In the second pass, we acquire
> > > +      * the tasklist_lock to handle the tasks missed in the first pass.
> > >        */
> > > -     read_lock(&tasklist_lock);
> > > -     for_each_process_thread(g, task)
> > > +
> > > +     /* First pass: Iterate over tasks using the lightweight RCU read lock. */
> > > +     rcu_read_lock();
> > > +     for_each_process_thread(g, task) {
> > > +             /* klp_check_stack() requires preemption to be disabled */
> > > +             if (task == current)
> > > +                     continue;
> > > +
> > >               if (!klp_try_switch_task(task))
> > >                       complete = false;
> > > -     read_unlock(&tasklist_lock);
> > > +     }
> > > +     rcu_read_unlock();
> > > +
> > > +     /*
> > > +      * If the first pass succeeded, grab the more heavyweight tasklist lock
> > > +      * to check current and any newly forked tasks.
> > > +      */
> > > +     if (complete) {
> > > +             read_lock(&tasklist_lock);
> > > +             for_each_process_thread(g, task)
> > > +                     if (!klp_try_switch_task(task))
> > > +                             complete = false;
> > > +             read_unlock(&tasklist_lock);
> > > +     }
> >
> > [Severity: Medium]
> > Does deferring current to the second pass still call klp_check_stack() with
> > preemption enabled on CONFIG_PREEMPT_RT?
> >
> > As the new comment in klp_copy_process() notes, tasklist_lock is a sleeping
> > lock on CONFIG_PREEMPT_RT, so read_lock(&tasklist_lock) does not disable
> > preemption.  When task == current, klp_try_switch_task() calls
> > klp_check_and_switch_task() directly instead of going through
> > task_call_func(), so klp_check_stack() triggers
> > lockdep_assert_preemption_disabled() and leaves the per-CPU klp_stack_entries
> > array unprotected if current is preempted by a task that runs
> > __klp_sched_try_switch().
> >
> > Skipping current in the first pass also leaves current unswitched whenever
> > any other task fails to switch (complete == false), and forces an
> > unnecessary second pass under tasklist_lock when current itself cannot
> > switch.  Disabling preemption around klp_check_and_switch_task(current, ...)
> > in klp_try_switch_task() would avoid both issues and allow current to be
> > handled in the RCU pass.
> 
> Makes sense.
> Seems this is a pre-existing issue.

I agree.

Well, I wonder if it could break anything when the current task get
scheduled while checking its own stack.

IMHO, the only weird thing is that it might get migrated during the
schedule by __klp_sched_try_switch() so that it will became
running again already migrated. But this should not break anything.

So, the only problem might a lockdep warning. Maybe, we should do
something like:

	if (task != current)
		lockdep_assert_preemption_disabled();

But there might be more similar lockdep checks in the called code.

A simple workaround might be to just disable preemption around
checking stack of the current task:

	if (task == current)
		preempt_disable();

	if (!klp_try_switch_task(task))
		complete = false;

	if (task == current)
		preempt_enable();

We could do this in the 1st stage under rcu_read_lock(). And we could
skip the current task in the 2nd stage. It does not make sense to
check "current" twice from the same context.

Best Regards,
Petr
