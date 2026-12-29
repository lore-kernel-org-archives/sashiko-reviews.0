Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586405;
	b=vTAKdSlKkL9pr62V5Fmtch2GsZCjY4W9b52CAijHgFYg1IkRFK6P/h5uSCT5ZKXOSVrS
	 u1HUi87N5CtqrttjIU5AFE1lojgroLfOezu/xJhJYa9laDlsj+h4XyKfw0B34araWZy2y
	 TJ1lLRho7j/Pe612bt3IKDrq//bHK6Rfaazk+bBl24KMT1+M38fBtno5oQbDbX3FznC0C
	 jAqiVF6iqtFPZeOcPT7oWAmm4C6aieO4Wh1WNqfV23PnL9WxPV6/BDM2ooU3Pkvu8smzx
	 I+X1tiPzlKITYRg+tgXCw4XsWFVms446hKjf8CDSjjEb01gKYDwOxOeRw+LhY3k8ZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=DcJUvJGo/flr7UaR3bMLkI72q02nOH0yt1Qf8g7YE8E=;
	b=uGNgZGmyB+Kki4cXyzvPA2AKU3xgk2VdJGAEfKK/jEoapZyTt23g2Odjnb8feTkOhfBx
	 sHnxwUQtTHMcTyNHUb404J15LzCyZdn0AI4BQZ7/1Shy6CkEJIcDla5oOL4Nc87A+OkFF
	 hODzmOYTL8QijM71oiohIlOdt289lW5M2JWPFahOezTAmAtdmoewjfTWigkSV/4DyiLET
	 jFHn12MPDrNgZjCDcNz0zTy1Pk1LzZatFvAFelqiKU9YpwMQ8MN0usFK8B/Cr0wMhNsjt
	 xqx83RP80bsRJQhr4Hbqd8tYrPo1e/VEJ6u6nuW6nf4B16FadDT+J1pJlvERKY/cPvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Ha5gsU8a;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76FC606A335
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 23:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76FC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Ha5gsU8a
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso14715093eec.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 15:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798586404; x=1799191204; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DcJUvJGo/flr7UaR3bMLkI72q02nOH0yt1Qf8g7YE8E=;
        b=Ha5gsU8aDpUZsvLxvl0rgZa064de6Aah/j1kiGgT99b1t9pOzMFjpkjaurY0pfjtyu
         RF++IFOBaEm6VVR75AlWokLO+UWITJUPqKgR7lx9kY/b10RWsPasVykvtO9rznimta9z
         Gai+WF48AVGhzb1c2UVzp+k9i/2HpIynuIoG4c4mt9HCsERrYS2QREhq+qKfu/WORnJ1
         L069sY1OLpAHTmV1LL2t5zSxEZVlhCMcN2F6I6yJ1fhSgyu0tu7tOLryUk3MyuRcTcUh
         IOXYrhtG0QPqvdvIldMTiujyYnaESovk/Qb1/9hGlLpCG+eeENddzC7BcYxUVlbeEsW4
         B/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586404; x=1799191204;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DcJUvJGo/flr7UaR3bMLkI72q02nOH0yt1Qf8g7YE8E=;
        b=g3ThkvARLsumH/TqlKyID3iq9WO0uUVyvIsbCfu5m6np1rvqcnhffkGuxubFA3WuBW
         cF+ldLaM9wS7v7wlD/h83uLx7XtIAAPqQcoAFMyJ9o4RmveBQ1uCiIHSX+7ZYufRVccI
         /eWwCuohhXS911Ye+ViwO+7HDhXQi/Twk4ODMr7OJ7GyBQZYCmNJOadIyCQvRjQ3TpVo
         0d9Lf0MNKvliCQDa4iIwoyvo0uRJY/++MEz53H+xjGKIudCsoXyXpO76vT1gQRHnB9al
         2/8yqmyLlDdLATejHl9qkoNh1seLhvcfR5lquN7mPOfvQ1VNw2wEY/G84nhiiOfGOqGh
         OEeA==
X-Gm-Message-State: AB4q+uF5e+O7PGWOU7PzpsirHsXu/Yr6FVICNHPHnZrOVpMnGagGyh7W
	yTPoq29eCx07mGF8ym+vQUn0xSZK3O0kVRD1A+6cVtgbeXKNNPs1Q9t3DVJt6DsaZNvIFQnOu4R
	FZ0+22qYqh+bzJ7hm1TQA3nUZuivkX1rMjb/oSnVnl7MWI+d+vnowp5g5lLFmEpG80MllJdF9Lk
	pTxx21vkz42v3ltxDXsI/Y2+5E8+P7Kpu9fiiErwtIe0ogjrYFL0M/Ao22pCnL
X-Gm-Gg: AZFdTZcgOTmCW1IwETj8vawjGZJ92bSFprxkKw/fkdrPYN/bScPlVQggZRoc7Q6WmcY
	NZdVaw31oFfb4UhZuL3n+2u4pfwHEAWn/h9kbPmHJMO9OjnPuBTm3K02+JogsfFgfNcksPrblMF
	2QPsYrIQhD1QmTjrs2r/hiCL2KwYwvbX8hFCFPWRcGAnAKdHIY/j2IiIHCe/OtMtqTIa6gNTKWS
	Wcn6xz2feBQkwlaoCyQCrgAgwavT/GTq78Ca8dGZvzH7fwoSea0CUFbGTIdX1RcC36blr+ns96k
	L2KxkOUH5CctuSq5Rx+d9+DkEPPLpQANxDnmBJiFvW3tgEgxJ0SIL7mC05a274u7lP+Ijl3gJoz
	xlMAt+uiJ9gZxbeV2QdiMEyYRFtAfxw6xpXj6aAdQu3C0w0kPQFnnSIaVebN00rSPMTDcbXshUO
	NWnWveNfBfCpaO0ohK8lB4B24BZyAOnEYBbQ8wBgzI1wetrzX9JeBbQpkLGM46S4kKynJ/WEWVx
	SisD66dNemlzTnnOgoLW/HvTKOGh+98lod9ARWLAMoFUnbB1cyRkl2+L7reoT8eGAQutwecXL00
	RS3xjUAn7vHoqvx/ZHK4BkrzEjKZqLN/MC9Zc+apI1oPjcth/NTfz2efLIOSEWGFP6MT4OA=
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr25911558eec.23.1798586403062;
        Tue, 29 Dec 2026 15:20:03 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm45962020eec.26.2026.12.29.15.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:20:02 -0800 (PST)
Date: Tue, 29 Dec 2026 15:20:01 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 12/17] nvme-fc: start error recovery instead of
 aborting timed out IOs
Message-ID: <20261229232001.GI1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-13-mkhalfella@purestorage.com>
 <sashiko-outbox-286872@kernel.org>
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
In-Reply-To: <sashiko-outbox-286872@kernel.org>

On Thu 2026-12-24 04:41:44 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] nvme-fc: error recovery permanently wedges LIVE controllers in
>   RESETTING
> - [High] nvme-fc: hardware I/O queues deleted before aborting I/Os on
>   reconnect fail
> - [High] nvme-fc: TOCTOU in nvme_fc_start_ioerr_recovery() allows work
>   UAF on delete
> - [Medium] nvme-fc: Disconnect LS and I/O errors ignored in CONNECTING
>   state
> - [Medium] nvme-fc: __nvme_fc_abort_op() sticky NVME_REQ_CANCELLED
>   breaks auth retries
> - [Low] nvme-fc: nvme_fc_fcpio_done() acquires ctrl->ctrl.lock on every
>   error/abort
> --
> 
> commit 38d309a30a3eb68ba80dc05c95e549e58a017dfb
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: start error recovery instead of aborting timed out IOs
> 
> This commit changes NVMe-FC timeout handling on live controllers to start
> error recovery instead of aborting individual commands, counts all aborted
> operations in ctrl->iocnt, sets NVME_REQ_CANCELLED on aborted requests, and
> routes error recovery callers through nvme_fc_start_ioerr_recovery().
> 
> Link: https://lore.kernel.org/all/20250529214928.2112990-1-mkhalfella@purestorage.com/
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 0b9ff50d26ff3..2f2bd6371b3c8 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> 
> [ ... ]
> 
> > @@ -1569,7 +1571,8 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
> >  	 */
> >  
> >  	/* fail the association */
> > -	nvme_fc_error_recovery(ctrl, "Disconnect Association LS received");
> > +	nvme_fc_start_ioerr_recovery(ctrl,
> > +				     "Disconnect Association LS received");
> >  
> >  	/* release the reference taken by nvme_fc_match_disconn_ls() */
> >  	nvme_fc_ctrl_put(ctrl);
> 
> [Severity: Medium]
> Can a Disconnect Association LS arriving during NVME_CTRL_CONNECTING leave
> the LS ACC response unanswered and allow the controller to transition to
> NVME_CTRL_LIVE?
> 
> nvme_fc_match_disconn_ls() stores the request in ctrl->rcv_disconn and
> nvme_fc_ls_disconnect_assoc() returns false, expecting teardown to send the
> ACC response.  In NVME_CTRL_CONNECTING, nvme_fc_start_ioerr_recovery() is a
> no-op because NVME_CTRL_CONNECTING cannot transition to NVME_CTRL_RESETTING,
> and unlike nvme_fc_ctrl_connectivity_loss(), ASSOC_FAILED is not set.  If
> the LS arrives after the last connect command finishes,
> nvme_fc_create_association() sees ASSOC_FAILED clear, transitions to
> NVME_CTRL_LIVE, and leaves ctrl->rcv_disconn pending.
> 
> Transport errors in nvme_fc_fcpio_done() have a similar gap during
> NVME_CTRL_CONNECTING: they complete with positive NVME_SC_HOST_PATH_ERROR
> without setting ASSOC_FAILED or clearing NVME_FC_Q_LIVE, so an error on
> keep-alive or an optional nvme_init_ctrl_finish() step (such as
> nvme_configure_apst()) is ignored and lets an out-of-sync association go
> live.

This was discussed on v7 [1]. It matches nvme-tcp and nvme-rdma, where
error recovery is also a no-op while CONNECTING. If the association is
broken then the next required connect command fails and so does the
connect. If the error arrives after the last connect command, the
controller goes LIVE, the first command after that fails and starts
error recovery. The response to the Disconnect LS is sent when the
association is torn down.

[1] https://lore.kernel.org/all/20261221232830.GB724369-mkhalfella@purestorage.com/

> 
> [ ... ]
> 
> > @@ -1807,31 +1810,36 @@ nvme_fc_exit_request(struct blk_mq_tag_set *set, struct request *rq,
> >  	return __nvme_fc_exit_request(to_fc_ctrl(set->driver_data), op);
> >  }
> >  
> > -static int
> > +static void
> >  __nvme_fc_abort_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_fcp_op *op)
> >  {
> >  	unsigned long flags;
> >  	int opstate;
> >  
> > +	/*
> > +	 * Every abort is counted, not only those issued by the association
> > +	 * teardown: the teardown waits for iocnt to drop to zero before it
> > +	 * deletes the hw queues, and an abort issued earlier, by
> > +	 * nvme_fc_timeout() while deleting or by the CONNECTING recovery
> > +	 * path, must not still be in progress in the LLDD then.
> > +	 */
> >  	spin_lock_irqsave(&ctrl->lock, flags);
> > -	opstate = atomic_xchg(&op->state, FCPOP_STATE_ABORTED);
> > -	if (opstate != FCPOP_STATE_ACTIVE)
> > -		atomic_set(&op->state, opstate);
> > -	else if (test_bit(FCCTRL_TERMIO, &ctrl->flags)) {
> > +	opstate = atomic_cmpxchg(&op->state, FCPOP_STATE_ACTIVE,
> > +				 FCPOP_STATE_ABORTED);
> > +	if (opstate == FCPOP_STATE_ACTIVE) {
> >  		op->flags |= FCOP_FLAGS_TERMIO;
> > +		op->nreq.flags |= NVME_REQ_CANCELLED;
> >  		ctrl->iocnt++;
> >  	}
> >  	spin_unlock_irqrestore(&ctrl->lock, flags);
> 
> [Severity: Medium]
> Can setting NVME_REQ_CANCELLED here remain sticky across retries and fail
> authentication commands even if a retry succeeds?
> 
> During NVME_CTRL_CONNECTING, nvme_auth_submit() submits auth_send and
> auth_receive with NVME_SUBMIT_RETRY, which clears REQ_FAILFAST_DRIVER.  If
> such a command times out, nvme_fc_timeout() aborts it here and
> nvme_fc_fcpio_done() completes it with NVME_SC_HOST_ABORTED_CMD and no
> NVME_STATUS_DNR.  Because nvme_decide_disposition() does not check
> NVME_REQ_CANCELLED, it retries the request.
> 
> On retry, nvme_setup_cmd() skips nvme_clear_nvme_request() because
> RQF_DONTPREP is already set, so NVME_REQ_CANCELLED stays set and
> nvme_execute_rq() returns -EINTR even if the retry succeeds.  Against a dead
> target, this also stalls connect for up to nvme_max_retries + 1 timeouts.

Yes, the flag stays set and the auth command returns -EINTR even if the
retry succeeds. In that case the connect attempt fails and we reconnect.

> 
> [ ... ]
> 
> > @@ -1892,6 +1899,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
> >  }
> >  EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> >  
> > +/*
> > + * Start recovery only if this caller can claim it with a state change.
> > + */
> > +static void
> > +nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> > +{
> > +	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> > +		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
> > +			 ctrl->cnum, errmsg);
> > +		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +	}
> > +}
> 
> [Severity: High]
> Does transitioning to NVME_CTRL_RESETTING here permanently wedge live
> controllers in NVME_CTRL_RESETTING at this commit?
> 
> ctrl->ioerr_work still invokes nvme_fc_ctrl_ioerr_work() ->
> nvme_fc_error_recovery(), which returns immediately whenever
> ctrl->ctrl.state is not NVME_CTRL_LIVE.  Any I/O timeout, transport error,
> Disconnect Association LS, or connectivity loss therefore leaves the
> controller stuck in NVME_CTRL_RESETTING with in-flight I/Os stalled and
> manual resets rejected.
> 
> This is fixed later in the series by commit "nvme-fc: perform error recovery
> directly from ioerr_work", but it breaks git bisect and creates a stable
> backport hazard since this commit carries Fixes: 52793d62a696 ("nvme-fc: fix
> io timeout to abort I/O") while the follow-up does not.  Folding that change
> into this commit or ordering it first would keep each commit functional.

This is not a real issue, the next patch fixes it. Patches 12 and 13
were one change, I split them to make the review easier. The commit
message of patch 12 mentions that the next patch completes the change.

> 
> [Severity: High]
> Can racing nvme_fc_start_ioerr_recovery() with controller deletion cause a
> use-after-free of struct nvme_fc_ctrl when ioerr_work runs?
> 
> NVME_CTRL_RESETTING can transition directly to NVME_CTRL_DELETING, and
> ioerr_work holds no ctrl->ref reference.  Because dev_warn() runs between
> nvme_change_ctrl_state() and queue_work(), a concurrent deletion can finish
> cancel_work_sync(&ctrl->ioerr_work) before the work is queued:
> 
> CPU0                              CPU1
> nvme_fc_ls_disconnect_assoc()
>   nvme_fc_start_ioerr_recovery()
>     nvme_change_ctrl_state(...,
>       NVME_CTRL_RESETTING)
>     dev_warn(...)
>                                   nvme_delete_ctrl()
>                                     nvme_change_ctrl_state(...,
>                                       NVME_CTRL_DELETING)
>                                     nvme_do_delete_ctrl()
>                                       nvme_fc_delete_ctrl()
>                                         cancel_work_sync(&ctrl->ioerr_work)
>                                       nvme_uninit_ctrl()
>                                       nvme_put_ctrl()
>     queue_work(nvme_reset_wq,
>       &ctrl->ioerr_work)
>   nvme_fc_ctrl_put(ctrl)
>     nvme_fc_ctrl_free(ctrl)
>       kfree(ctrl)
>                                   nvme_fc_ctrl_ioerr_work()
>                                     ctrl->...  <-- use-after-free
> 
> Once nvme_fc_ls_disconnect_assoc() drops its reference, nvme_fc_ctrl_free()
> frees ctrl while ioerr_work is still pending on nvme_reset_wq.  Taking a
> ctrl->ref reference before queueing ioerr_work (or using disable_work_sync()
> in teardown) would close the window.

This window is not new. nvme_reset_ctrl(), which was called here before,
also changes the state first and then queues reset_work, so it can race
with delete the same way. To hit this, the whole delete has to finish
between the state change and queue_work(). I will leave this as is.

> 
> [ ... ]
> 
> > @@ -2049,9 +2069,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >  		nvme_fc_complete_rq(rq);
> >  
> >  check_error:
> > -	if (terminate_assoc &&
> > -	    nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_RESETTING)
> > -		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +	if (terminate_assoc)
> > +		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> >  }
> 
> [Severity: Low]
> Does removing the lockless state check here add unnecessary ctrl->ctrl.lock
> contention on every failed or aborted I/O completion?
> 
> nvme_fc_start_ioerr_recovery() unconditionally calls
> nvme_change_ctrl_state(), which takes spin_lock_irqsave(&ctrl->ctrl.lock).
> During link loss or association teardown with many in-flight I/Os completing
> across MSI-X vectors, every completion bounces ctrl->ctrl.lock across CPUs
> and slows multipath failover drain.  Checking
> nvme_ctrl_state(&ctrl->ctrl) == NVME_CTRL_LIVE first would skip the lock
> once recovery has started.

This is the error path, so I do not think the lock contention matters
here. nvme-tcp and nvme-rdma also change the state directly without
checking it first. I will leave this as is.

> 
> [ ... ]
> 
> > @@ -3180,6 +3207,15 @@ nvme_fc_create_association(struct nvme_fc_ctrl *ctrl)
> >  	dev_warn(ctrl->ctrl.device,
> >  		"NVME-FC{%d}: create_assoc failed, assoc_id %llx ret %d\n",
> >  		ctrl->cnum, ctrl->association_id, ret);
> > +	/*
> > +	 * A failed connect step has already completed its request, but
> > +	 * other requests, such as keep-alive, may still be outstanding in
> > +	 * LLDD. Abort these requests and wait for them.
> > +	 */
> > +	__nvme_fc_abort_outstanding_ios(ctrl, true);
> > +	spin_lock_irq(&ctrl->lock);
> > +	wait_event_lock_irq(ctrl->ioabort_wait, ctrl->iocnt == 0, ctrl->lock);
> > +	spin_unlock_irq(&ctrl->lock);
> >  	/* send a Disconnect(association) LS to fc-nvme target */
> >  	nvme_fc_xmt_disconnect_assoc(ctrl);
> >  	spin_lock_irqsave(&ctrl->lock, flags);
> 
> [Severity: High]
> Can this wait_event_lock_irq() hang forever when
> nvme_fc_recreate_io_queues() fails partway through reconnecting I/O queues?
> 
> During reconnect, namespace I/O queues are unquiesced and
> nvme_fc_connect_io_queues() sets NVME_FC_Q_LIVE on each queue as it
> connects.  Because __nvme_check_ready() allows I/O on live queues in
> NVME_CTRL_CONNECTING, requests can be in flight on earlier I/O queues when
> connecting a later queue fails.  nvme_fc_recreate_io_queues() then jumps to
> out_delete_hw_queues and calls nvme_fc_delete_hw_io_queues(), freeing the
> LLDD hardware queues and setting queue->lldd_handle to NULL before returning
> here.
> 
> __nvme_fc_abort_outstanding_ios() then walks ctrl->tag_set, increments
> ctrl->iocnt in __nvme_fc_abort_op(), and calls fcp_abort() with a NULL
> lldd_handle.  lpfc_nvme_fcp_abort() returns without issuing an ABTS when
> hw_queue_handle is NULL, so against an unresponsive target ctrl->iocnt never
> drops to zero and connect_work blocks indefinitely.
> 
> Deleting the hardware queues before clearing NVME_FC_Q_LIVE and quiescing
> I/O queues can also pass a freed or NULL lldd_handle from concurrent
> nvme_fc_queue_rq() into LLDD fcp_io() handlers such as ibmvfc_nvme_fcp_io(),
> which dereferences hw_queue_handle unconditionally.  Aborting and draining
> outstanding I/Os before deleting the hardware queues would avoid both
> issues.

Yes, this can happen. I changed nvme_fc_recreate_io_queues() to abort
the outstanding requests and wait for them before deleting the hw
queues. This also clears NVME_FC_Q_LIVE first, so no new requests are
sent to the queues being deleted.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=12
