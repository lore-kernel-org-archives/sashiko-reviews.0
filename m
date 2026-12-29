Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583601;
	b=gxKVrLlHrEsvXvT9NKSOWLNoONF9rGGJBtp17d9I0oZmhWGNSzAV10Po5iyUp3ytPXqq
	 +m/vn1slndwd7EsbufxAbMl/rQ1OR/3TAwcldYkqIAyfQCnD6AH5fBRaX/Zao6/IRFu85
	 Q6FEftB8riNgbAroVN8jKW0j4B2EyActzXFNb1VwphaAqskj0qb/iYveNy0py85iWro5i
	 FOP74OnG8lFRDDl9uWmPa49RqP4Wi/uJakT6rz0viY/bpNFJGP5HC6cMgwK5UAstf21ms
	 Rqioj1cXpTTzjUuo4M+HsR1WkwgYFAayNRpLhwETVV1UrMnNBYRARc0bajGN7A194KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=gxvYa9xRet2Vv030xVIvxMWRguOOxozGLXbTKROnVoQ=;
	b=Dw4fVeIi/XN81xAHmH/xKO6L8Nhiql2FqsKbX97/TqCJeg4HQqk35dyy60ioQKy5axyz
	 nN/UpX0EJcDFZKo1FwWem9+86XMjNNBlm0IABVuI1D4VBtHol+/wSilR1dQx/3VQMX7mn
	 jrECuS72b9QoT7xqvqUbS/+rmqMS4x36SOQrwzHLqJMJn/mIcy41R5b8ULanJ/zra15HD
	 IyY1DFINStUAeV15c2ao95SEDe6az7tW76rkAnka8JCNBEY6wMLOCFfLmHf+uV5e8JBU6
	 odTBf5BVnxGi6LESfJCi2tLngRUSUHFP0vCHhdathgPmAHk4ZxPgkAg2QxRZLne7DJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=MuCqH6cx;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D44606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 22:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=MuCqH6cx
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so8757621eec.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 14:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798583600; x=1799188400; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gxvYa9xRet2Vv030xVIvxMWRguOOxozGLXbTKROnVoQ=;
        b=MuCqH6cxlzICVOdyX6Gm1pNPkXtO71zJW0kgt+Ldm3fxOv4qWQTHzU3P6kir/z4hgA
         4rJ4U6NMAYWPJf3kZXAl93Nov+bV4BbgdLIRfMa+MgkIEroixj4xNjYu/L0X9TjnBC2t
         3HhMHck0Clu6Ld+XWsWfveXjFLb6e3LR43WTNV8EbR0WBTMwmy9KerQoO0Rj1vYJl9L6
         8CMNrMg8OBAQPnAMIqsUpbnmzxXQeNPtXh4GeF7kvO17Am8GrISCKEW/bGKDBK+FYCVM
         FbBXtmMLjGhq+LaPY+Ov+RMmHdLk37FmqWiDb57+JZbeIl0tE/x9CqB7QYAOClr1JEWi
         tBCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583600; x=1799188400;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gxvYa9xRet2Vv030xVIvxMWRguOOxozGLXbTKROnVoQ=;
        b=KW/U+dYV2P8umiAfo3wvjLEVtbu2288yTuKS26JTSSmaiWC5VKHZi2sc2mztTXpjsP
         DLTyzlOIvmzHuitEC2PN7Iq/HM9AfXxkg2Oz+1HCyWiYLc7paGuO/p0Y5ZTC5/kfdJgd
         lwHzLICnKeGsR48Vst62cws/UpwYsAN0K627R09AOjV8jk8OBPt+TmZMrxUOaw610cQa
         j0WvzUeRQG+8A/+wV+ogdO+Z/MDxwzzCuepH8ibXshv0oudg1hr3M8jjLzZ2QIfPcJQ2
         2DhdJ9b4hOg/WbWA+eIsq7oQvhUzRyna1UHDgnltI44cqUCSxAzAbb7SSRJIKSUXSM69
         a0PA==
X-Gm-Message-State: AB4q+uFZAoaKzJWLIfK8in3PhsJvtrWyGl1/Oqq3Pp6UF7+/xJBdFXfz
	7snaDXUeFcctNtmU9A8nJsThja4uC4G3/n4tc2T3xVipR3XfdjtRIuh2268K5faPGFr7tuQEEgP
	Ma2jo3jhSwSatndWQkFiwsemratqlWtbd9S+S1skuJX8sHH7ufQ1vcoOqxvkAWaWJsSvlVTAi9s
	R9NaWFxHRySvp8regtg+yIByrgPGP8qa4ckIGDI1JYisAa1XPIiarTDftafC+b
X-Gm-Gg: AZFdTZeZbW9eGlFKkIW9z/LDxZmRFgv3G4o8O1xtF35MWxKLHghvhWau9byXDL7KxK8
	rDqvQUahhgsefLGx0ya/T1TSZpfFyAuk/jjlBsxtRe628i32JRQ9s1fExdSmILWxkrruGjBP+6d
	z2821xayCsnCkdseAwkNKms7T0GAnSYgT6Js2wgzp5sn+KjcFYGfCm+hLJrLk39ddgIyUL2FeWo
	Bq22P/fg6gtRq3FKanB9jqZCa8rkClQiSuJFhJdzFdd/QbY9gLxlgmc/61wwx0rt718iSmuUu/4
	rToEAMlIIynmYpkjqw7yHqpEKLO7WyHP8QyVj4FdjDBAovqNPFW0hRK1VRmXkU+beRbt/oiZ7Xe
	DNb9NpO9rCvM3XkPcuImKSQhtjrE9mnuzPfjTyXpG/d+o0gevVfNezsIHpcrN1yC+eISMz+1aYb
	J1+PbIFiyqS1ynO33ZHQwOitcpgiuQa+ahTLYazCYtUmtqXH/jSicOsp1ZT6HcsNQvgVr/4cWx8
	qwMCd2dLtgZfNgUmHuwBWmxx+QBikmgfZFzZtAmHwUDYd0Nzs20XyuSUeYUjRY/Nph7wYd/pP08
	FodFdTtxXUxUttxgyf4cDxsxeOP8VGHR3L8pLng0ffxUsm0HdiYM4UTQSdxiEUtAFMTqCVLb
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr33279244eec.22.1798583599374;
        Tue, 29 Dec 2026 14:33:19 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm40696695eec.6.2026.12.29.14.33.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:33:18 -0800 (PST)
Date: Tue, 29 Dec 2026 14:33:18 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 11/17] nvme-rdma: Use CCR to recover controller that
 hits an error
Message-ID: <20261229223318.GH1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-12-mkhalfella@purestorage.com>
 <sashiko-outbox-286859@kernel.org>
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
In-Reply-To: <sashiko-outbox-286859@kernel.org>

On Thu 2026-12-24 04:28:24 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] nvme-rdma: nvme_rdma_timeout() completes I/O during fencing if
>   deleted
> - [Medium] nvme: nvme_find_ctrl_ccr() skips lower-cntlid controllers in
>   unsorted list
> - [Medium] nvme: missing try_module_get() in nvme_find_ctrl_ccr() allows
>   UAF on unload
> - [Medium] nvme-rdma: fencing_work on nvme_wq stalls ccr_work under
>   reclaim/load
> - [Low] nvme: 32-bit overflow in nvme_fence_timeout_ms() and
>   msecs_to_jiffies()
> --
> 
> commit e18e4e4fd37845a3e819de1d0836fb08b7bbfcb0
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-rdma: Use CCR to recover controller that hits an error
> 
> This commit transitions a live nvme-rdma controller to NVME_CTRL_FENCING on
> error and runs nvme_fence_ctrl() from ctrl->fencing_work before starting
> error recovery.  It also rearms timed-out requests while in
> NVME_CTRL_FENCING and flushes fencing_work in nvme_rdma_stop_ctrl().
> 
> > diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
> > index c45e45dec2878..66988c17755c4 100644
> > --- a/drivers/nvme/host/rdma.c
> > +++ b/drivers/nvme/host/rdma.c
> 
> [ ... ]
> 
> > @@ -1147,6 +1149,26 @@ static void nvme_rdma_reconnect_ctrl_work(struct work_struct *work)
> >  	nvme_rdma_reconnect_or_remove(ctrl, ret);
> >  }
> >  
> > +static void nvme_rdma_fencing_work(struct work_struct *work)
> > +{
> > +	struct nvme_rdma_ctrl *rdma_ctrl = container_of(work,
> > +			struct nvme_rdma_ctrl, fencing_work);
> > +	struct nvme_ctrl *ctrl = &rdma_ctrl->ctrl;
> > +	unsigned long rem;
> > +
> > +	/* Skip fencing if the controller has been deleted */
> > +	if (nvme_ctrl_state(ctrl) != NVME_CTRL_FENCING)
> > +		return;
> > +
> > +	rem = nvme_fence_ctrl(ctrl);
> > +	if (rem)
> > +		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> > +
> > +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> > +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> > +		queue_work(nvme_reset_wq, &rdma_ctrl->err_work);
> > +}
> 
> [Severity: Medium]
> Can nvme_fence_ctrl() skip remaining live source controllers when CCR fails
> on the first candidate?
> 
> nvme_init_subsystem() appends controllers to subsys->ctrls in connection
> order via list_add_tail(), so the list is not sorted by cntlid.  However,
> nvme_find_ctrl_ccr() breaks on the first live entry with
> ctrl->cntlid >= min_cntlid, and nvme_fence_ctrl() advances
> min_cntlid = sctrl->cntlid + 1 after a failed attempt.
> 
> If subsys->ctrls holds cntlid 10 followed by cntlid 5 and CCR fails on 10,
> min_cntlid becomes 11 and the next lookup skips cntlid 5 instead of trying
> it, causing CCR fencing to fail prematurely.  Selecting the candidate with
> the smallest cntlid >= min_cntlid across the full list (or keeping
> subsys->ctrls sorted) would avoid this.

This is the same issue reported on patch 8. A controller can only be
missed after CCR has already failed on another one, and in that case we
fall back to time-based recovery. I will address it in a follow-up
patch.

> 
> [Severity: Medium]
> Can nvme_put_ctrl_ccr() trigger a use-after-free in unloaded module memory
> if the source controller belongs to another transport module?
> 
> nvme_find_ctrl_ccr() pins the source controller with nvme_get_ctrl() and
> blk_get_queue(), but does not take a module reference with
> try_module_get(ctrl->ops->module).  In a mixed-transport subsystem (for
> example, nvme-rdma fencing via an nvme-tcp controller), unloading the
> source transport module can complete while nvme_issue_wait_ccr() sleeps:
> 
> kworker (nvme-rdma)               rmmod nvme_tcp
> nvme_rdma_fencing_work()
>   nvme_fence_ctrl()
>     nvme_find_ctrl_ccr()
>       nvme_get_ctrl(sctrl)
>     wait_for_completion_timeout()
>                                   nvme_tcp_cleanup_module()
>                                     nvme_delete_ctrl(sctrl)
>                                     flush_workqueue(nvme_delete_wq)
>                                       nvme_put_ctrl(sctrl)  /* ref > 0 */
>                                   /* nvme_tcp.ko unloads */
>     nvme_put_ctrl_ccr(sctrl)
>       nvme_put_ctrl(sctrl)
>         nvme_free_ctrl(sctrl)
>           sctrl->ops->free_ctrl()  <-- use-after-free
> 
> Pinning ctrl->ops->module with try_module_get() in nvme_find_ctrl_ccr() and
> releasing it in nvme_put_ctrl_ccr() would keep the transport module loaded
> until fencing is done with sctrl.

This is the same issue reported on patch 10. I changed
nvme_find_ctrl_ccr() to take a reference on the source controller's
transport module, and nvme_put_ctrl_ccr() to drop it.

> 
> [Severity: Low]
> Can nvme_fence_timeout_ms() overflow 32-bit arithmetic or get truncated by
> msecs_to_jiffies() for large keep_alive_tmo values?
> 
> nvmf_parse_options() allows keep_alive_tmo up to INT_MAX, stored in the
> unsigned int ctrl->kato.  In drivers/nvme/host/nvme.h,
> nvme_fence_timeout_ms() computes 3 * ctrl->kato * 1000 (or 2 * ctrl->kato
> * 1000) in 32-bit unsigned int arithmetic before widening to unsigned long,
> so large kato values wrap modulo 2^32 to a tiny timeout and abort fencing
> prematurely.
> 
> Even without wrapping, nvme_fence_ctrl() passes the unsigned long timeout
> to msecs_to_jiffies(), which truncates to unsigned int and returns
> MAX_JIFFY_OFFSET whenever bit 31 is set, leaving an effectively infinite
> fencing deadline.

This is the same issue reported on patch 8. It takes a KATO of more than
16 days for this to overflow. That is not a realistic value, so I will
leave this as is.

> 
> [ ... ]
> 
> > @@ -1174,11 +1196,11 @@ static void nvme_rdma_error_recovery_work(struct work_struct *work)
> >  
> >  static void nvme_rdma_error_recovery(struct nvme_rdma_ctrl *ctrl)
> >  {
> > -	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING))
> > +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
> >  		return;
> >  
> > -	dev_warn(ctrl->ctrl.device, "starting error recovery\n");
> > -	queue_work(nvme_reset_wq, &ctrl->err_work);
> > +	dev_warn(ctrl->ctrl.device, "starting controller fencing\n");
> > +	queue_work(nvme_wq, &ctrl->fencing_work);
> >  }
> 
> [Severity: Medium]
> Can queuing ctrl->fencing_work onto nvme_wq stall CCR completion under
> memory reclaim or heavy load?
> 
> nvme_rdma_fencing_work() runs on nvme_wq and blocks in
> nvme_issue_wait_ccr() waiting for ccr.complete, which is only completed by
> nvme_ccr_work().  However, nvme_handle_aen_notice() queues sctrl->ccr_work
> onto the same nvme_wq.
> 
> Because nvme_wq has WQ_MEM_RECLAIM, under memory pressure it falls back to
> a single rescuer thread, so a running fencing_work blocks ccr_work until
> wait_for_completion_timeout() expires (up to kato seconds per path) and
> also starves ka_work and async_event_work on healthy controllers.  Queuing
> fencing_work on a separate WQ_UNBOUND | WQ_MEM_RECLAIM workqueue avoids
> this same-workqueue wait dependency.

This is the same issue reported on patch 10. It needs the system to be
so low on memory that nvme_wq falls back to its rescuer thread. Even
then the wait for CCR completion is bounded by KATO. I do not think this
justifies adding a new workqueue.

> 
> [ ... ]
> 
> > @@ -1985,17 +2007,19 @@ static enum blk_eh_timer_return nvme_rdma_timeout(struct request *rq)
> >  	struct nvme_rdma_ctrl *ctrl = queue->ctrl;
> >  	struct nvme_command *cmd = req->req.cmd;
> >  	int qid = nvme_rdma_queue_idx(queue);
> > +	enum nvme_ctrl_state state;
> >  
> >  	dev_warn(ctrl->ctrl.device,
> >  		 "I/O tag %d (%04x) opcode %#x (%s) QID %d timeout\n",
> >  		 rq->tag, nvme_cid(rq), cmd->common.opcode,
> >  		 nvme_fabrics_opcode_str(qid, cmd), qid);
> >  
> > -	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
> > +	state = nvme_ctrl_state(&ctrl->ctrl);
> > +	if (state != NVME_CTRL_LIVE && state != NVME_CTRL_FENCING) {
> >  		/*
> > -		 * If we are resetting, connecting or deleting we should
> > -		 * complete immediately because we may block controller
> > -		 * teardown or setup sequence
> > +		 * If fencing has finished or we are resetting, connecting,
> > +		 * or deleting we should complete immediately because we may
> > +		 * block controller teardown or setup sequence
> >  		 * - ctrl disable/shutdown fabrics requests
> >  		 * - connect requests
> >  		 * - initialization admin requests
> > @@ -2011,7 +2035,9 @@ static enum blk_eh_timer_return nvme_rdma_timeout(struct request *rq)
> >  
> >  	/*
> >  	 * LIVE state should trigger the normal error recovery which will
> > -	 * handle completing this request.
> > +	 * handle completing this request. In FENCING state the request must
> > +	 * not be completed before fencing has finished, so just rearm the
> > +	 * timer and let the error recovery pick it up.
> >  	 */
> >  	nvme_rdma_error_recovery(ctrl);
> >  	return BLK_EH_RESET_TIMER;
> 
> [Severity: High]
> Can nvme_rdma_timeout() complete an in-flight request before fencing
> finishes if the controller is deleted concurrently?
> 
> nvme_change_ctrl_state() allows an immediate transition from
> NVME_CTRL_FENCING to NVME_CTRL_DELETING (for instance during HCA removal in
> nvme_rdma_remove_one() or an administrative disconnect).  While
> nvme_rdma_stop_ctrl() then waits in flush_work(&ctrl->fencing_work),
> nvme_rdma_timeout() sees NVME_CTRL_DELETING instead of NVME_CTRL_FENCING:
> 
> CPU0                              CPU1
> nvme_rdma_fencing_work()
>   nvme_fence_ctrl()
>     /* waiting on CCR */
>                                   nvme_delete_ctrl()
>                                     nvme_change_ctrl_state(DELETING)
>                                     nvme_rdma_stop_ctrl()
>                                       flush_work(&ctrl->fencing_work)
> <timeout work>
> nvme_rdma_timeout(rq)
>   state == NVME_CTRL_DELETING
>   nvme_rdma_complete_timed_out(rq)  <-- completes while unfenced
> 
> nvmf_complete_timed_out_request() completes rq with
> NVME_SC_HOST_ABORTED_CMD, which nvme_decide_disposition() treats as a path
> error and fails over immediately to another multipath controller.  Retrying
> an in-flight write on another path before CCR completes can cause silent
> data corruption.

Yes, this is the known limitation described in the cover letter and in
the commit message of patch 7. Requests of a controller deleted while
fencing complete as in any other delete. This is not specific to RDMA
and will be addressed separately.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=11
