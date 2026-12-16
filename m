Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437491;
	b=MgyA0ZY2jRj6WzzrKSKC7H0Qv7CF/ht+g71G4jQ1Fkruqg5wkKtJ6zDF3obkq8ypJLsw
	 YlckMtBXyMzjhFmRtYyEG/VXiEVp6Lehg7ZhCyBJU9zDju+NJnjzqGtBkji2Mrbx1WZD7
	 EbOr8CVnv2JaasajOEB6AkS5po+HTO2lDOJW5bB4aa3zUflO6CwEgJwTO4ErU5orgKx+Z
	 13Sw8P75N8YxPZNAYQJ/ROic4KnqJwr+v/UNfG4mIzV6nZUzPHWVkTkAdXbCPft8sygJe
	 QPmG2fjE9EF4dY185RDtc8W9Z8xD6hk1HZNQx5lN8effq1zyqIlgetBlquJ4EuHCKCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437491;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=SE+Aj1il7EyG74k8dof0ss2s66mxc36PEkRGRVLuLmY=;
	b=1JYWiRhymkXK+8ERJWN2R9+G9KF9qnxl0norQOZaP7dj//kG9WmvCsqb/4WAYQXhYT6Q
	 jwEz7yzPnebgIF0XNeoy7lGQGdwM5n3AW31k1K4416Fbzq8P5Ny//bSN2CJcSZNCDnasO
	 ZgOttZim0/5QK5y0Xd+kPlBimTu5ELX9Qyps1oHeymeuYjdf2TC5C/LT3keXu1CSmA1Z5
	 I7WqnkqK2e0iOP9ajnx4OQNQgtUsZzWkGh2G88krvTuUnnx77KBEm+R3J9m1VSrXFmSUI
	 5bzHUb4cnmNyXxLxlJKfTKJBy6qUgvvcZgSDz42XBZzXsZ7HMgQtKBdmJ6PDSUc7T0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=XWQCHhr2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.123
Received: from sender5-pp-g123.zoho.com (sender5-pp-g123.zoho.com [165.173.182.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C17606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 16:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=XWQCHhr2
ARC-Seal: i=1; a=rsa-sha256; t=1797437484; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=l3IELvQ72cE6HJt3/yauOpzfyMXiAPNp7yMxgbKspDeBo+Kw17pp42bSZtUToIPtjlWTvst0L8g/UlUhO2fLMG7v+ZUcd17PzDqKwkudX+ha2v2QllaxvR7Q9dBa9bT41Ryv4ShJjSqmePjbVCVpOkbvx/Ebwlvf98D7CDtKHJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797437484; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SE+Aj1il7EyG74k8dof0ss2s66mxc36PEkRGRVLuLmY=; 
	b=KaPVwXljlcw3Odhqaw+JetsAJZr27D3TzFMfzW+YgqzVRwbq+RIJcUgYElEUt7/uA8ksvWEN3TCrjCjbWU6wCfMApNwiCh/OhCDxNQ5sEqlGQBO1vA6mBH5CI4zEdK/sk3qrmRUgEvu5+zpY/TwzwruZiaH3dCT9F4cWFU7Bnd0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=XWQCHhr2vGuqKUzv1GN9mFKh/zYi1dhRce5GC5BUJMAEsY4jZdZ4IM91P9Cf1BmZtDx2YZXo2RUFgPmeCM+uGO3nue0vugW99Bat4amUrbjrRBO5l2dh7HhR9iQbSIM0YQhctQS+yF/HGrpfi9ua/F2TxdoSqlhxQk3rFuDpP6c=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=SE+Aj1il7EyG74k8dof0ss2s66mxc36PEkRGRVLuLmY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797437483267108.87033288643329;
	Wed, 16 Dec 2026 08:11:23 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 2/2] drm/xe/guc: Replace direct pause_submit access
Date: Wed, 16 Dec 2026 17:11:20 +0100
Message-ID: <bfFoXIo2RKKjgylFJvYUWA@collabora.com>
In-Reply-To: <sashiko-outbox-273407@kernel.org>
References:
 <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
 <20261216-drm-sched-fini-race-v2-2-ca8319d70f99@collabora.com>
 <sashiko-outbox-273407@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Wednesday, 16 December 2026 17:05:32 Central European Standard Time sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] drm/xe: direct sched.base.running dec breaks workqueue
>   stop/start
> - [High] drm/sched: unsynchronized wqueue_stop()/wqueue_start() race and
>   UAF
> - [Medium] drm/xe: patch order after pause_submit removal breaks XE
>   build/bisect
> - [Medium] drm/sched: drm_sched_is_stopped() returns false during
>   teardown
> --
> 
> commit 925c74acfbf835e0eb5efeff3323cb372c0f7ba2
> Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> 
> drm/xe/guc: Replace direct pause_submit access
> 
> This commit replaces Xe's direct write to sched.base.pause_submit in
> guc_exec_queue_init() with atomic_dec_if_positive(&q->guc->sched.base.running)
> after the removal of pause_submit from struct drm_gpu_scheduler.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> > index 0b231228bde8b..f968b3e8a056b 100644
> > --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> > +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> > @@ -2183,7 +2183,7 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
> >  		INIT_LIST_HEAD(&q->multi_queue.link);
> >  		mutex_lock(&group->list_lock);
> >  		if (group->stopped)
> > -			WRITE_ONCE(q->guc->sched.base.pause_submit, true);
> > +			atomic_dec_if_positive(&q->guc->sched.base.running);
> >  		list_add_tail(&q->multi_queue.link, &group->list);
> >  		mutex_unlock(&group->list_lock);
> >  	}
> 
> [Severity: High]
> Does directly decrementing sched.base.running here leave work_run_job and
> work_free_job enabled while running is 0?
> 
> Commit "drm/sched: Prevent wqueue from restarting during teardown" removed
> the drm_sched_is_stopped() checks from drm_sched_run_job_queue() and
> drm_sched_run_free_queue(), so stopping submission now relies on
> drm_sched_wqueue_stop() pairing the 1 -> 0 transition with
> disable_work_sync() on both work items.
> 
> When a secondary queue is created while group->stopped is true (for example
> during job timeout handling), leaving the work items enabled causes three
> regressions.  Jobs submitted to the new queue still run and send GuC
> commands while the group is supposed to be stopped.
> 
> Later, xe_guc_exec_queue_group_start() calls drm_sched_wqueue_start(), which
> transitions running 0 -> 1 and calls enable_and_queue_work() on work items
> with a disable count of 0, triggering the disable count underflow
> WARN_ONCE() in work_offqd_enable().
> 
> In addition, a subsequent drm_sched_wqueue_stop() such as
> guc_exec_queue_stop() during a reset observes running == 0 and returns early
> without draining work_run_job or work_free_job, allowing lockless
> pending_list traversal via xe_sched_first_pending_job() to race with
> drm_sched_free_job_work() for a use-after-free.
> 
> Should Xe use a DRM scheduler helper that keeps sched->running and the work
> item disable counts synchronized rather than mutating sched->running
> directly?
> 
> [Severity: Medium]
> Does updating Xe in a separate commit after commit "drm/sched: Prevent
> wqueue from restarting during teardown" break CONFIG_DRM_XE builds and
> bisectability?
> 
> That earlier commit removes pause_submit from struct drm_gpu_scheduler
> without updating guc_exec_queue_init(), so CONFIG_DRM_XE fails to compile at
> that commit and cannot be backported standalone via its stable tag.
> 
> Migrating Xe off direct pause_submit access before removing the field (or
> combining both changes in one commit) would keep the tree buildable at every
> step.
> 
> [Severity: High]
> In commit "drm/sched: Prevent wqueue from restarting during teardown" earlier
> in this series, can concurrent drm_sched_wqueue_stop() and
> drm_sched_wqueue_start() calls race on sched->running and permanently wedge
> the scheduler?
> 
> In Xe, guc_exec_queue_timedout_job() schedules xe_gt_reset_async() (which
> runs xe_guc_submit_stop() -> drm_sched_wqueue_stop() on gt->reset.worker)
> and immediately jumps to rearm calling xe_sched_submission_start() ->
> drm_sched_wqueue_start() on gt->ordered_wq:
> 
> CPU0 (gt->reset.worker)           CPU1 (gt->ordered_wq)
> drm_sched_wqueue_stop()
>   cmpxchg(&sched->running, 1, 0)
>                                   drm_sched_wqueue_start()
>                                     cmpxchg(&sched->running, 0, 1)
>                                     enable_and_queue_work(...)
>                                       <-- WARN_ONCE: disable underflow
>   disable_work_sync(...)          <-- disable == 1 while running == 1
> 
> Because there is no mutual exclusion around the state transition and
> disable_work_sync() / enable_and_queue_work(), work_run_job and
> work_free_job end up with a disable count of 1 while sched->running is 1, so
> subsequent drm_sched_wqueue_start() calls return early and the scheduler
> stays stalled.
> 
> Concurrent drm_sched_wqueue_stop() callers also race: if CPU0 transitions
> running 1 -> 0 and blocks in disable_work_sync(), a second caller sees
> cmpxchg return 0 and returns immediately while work_run_job or work_free_job
> is still executing, allowing guc_exec_queue_stop() to walk pending_list
> locklessly while drm_sched_free_job_work() frees jobs (use-after-free).
> 
> [Severity: Medium]
> Also in commit "drm/sched: Prevent wqueue from restarting during teardown",
> should drm_sched_is_stopped() check atomic_read(&sched->running) <= 0
> instead of !atomic_read(&sched->running)?
> 
> During teardown, drm_sched_fini() sets sched->running to -1 and leaves it
> negative, so !(-1) evaluates to false.  Callers such as
> xe_sched_process_msg_queue() then treat the tearing-down scheduler as active
> and can still queue work_process_msg, while drm_sched_job_is_signaled() can
> trigger a spurious WARN_ON(!drm_sched_is_stopped(job->sched)).
> 
> 

Note: if any of these are actual problems, then Xe is currently already
broken because pause_submit wasn't SMP safe. Not sure why Xe needs to
touch it at all here.



