Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985041;
	b=xr1qvgCZLpLy+j2Z69+WT+EO0QJKZnBIkMzbbiTSz1wPJSp4/eheHVrMSwHPepxqFdN6
	 5HKil7AyS8SMm4oEJxRTTDKRqK7/cDRbRCwmMAR8Vc4L6cE/yaI8fUxzRueJb4ObXwslY
	 9JQltLoTUpaRQvl2GnQdB00cJRAoBdNVgzxDxr3rl6B8FmorHA+WYkMzPC0el6LhsaDCe
	 O2nIWjH7tuZ6vwbQiUEr0ZKnJbH0TEek6pYDILXouuxNUrDQIUCdCsqseCXItR4imWHaf
	 Mh1p+qvEU2zOByCl9GZMEKdWiH91DsUl+4G/BhqAPJp9eDkEa+dd7TMJLoGKF/TkqqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cOPXudeZjudGTaeUTHqmX0B522NygzuCGheQYPEpxDU=;
	b=x8/LjnKUwQ/IF1mqyR0swBHkU+99fgyc37Gsz0Qmta4chwIaHwcw/4JCAGhQVjPtzn3w
	 H1yudv9/+GJOuDuXzXVhgjEe7xg7hVplx0c3PmxdBRturiOkUkOyTm8csY2SgJBHz6f0r
	 ZNnq6e5N+gyZnlR/s5ZK9tByOdHRYkVXnPYDkyHKR4XhCjJgckoxM/g1Ubhs057wzJQB9
	 nOkA1AKn2JjxGE3Q4exIj8h4mJ4KLufbRYk/PUMfOMuR5eWjuyQOe8TictREDfZnqci7J
	 r/95E7TEyfawC9bVFjt1dHSb/Hf5NL/NnAGjg1lsGQWEUG5vfKxLVDxQLnNa+BbjtuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Y6sQhw+C;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF01606A333
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 00:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF01606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Y6sQhw+C
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so160739eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 16:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797985040; x=1798589840; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cOPXudeZjudGTaeUTHqmX0B522NygzuCGheQYPEpxDU=;
        b=Y6sQhw+CrmJnOIiZ0hV3Aq58bF5IW8ips2JiuUfImCJhlRGXZKhuAQNPlLDcxiZZ2q
         AoEeleB4zKj4m54Szkan2kbqyP4lzfR3pu78yLoNdCEXwOVWe2QX+hn29iFcVlco4Vgm
         Ct05d4Xl+gIk3VHw5h3uP3W5w/dvR08DG/EhB+g9l7BP1mgaiHtOerEeME8CaG5Za8Wy
         a2G1jMEkizEmjcqtV3JmV+jHX/HEgbBg/PFo6Gkf19sgZvLcNf/jHRBkGqAP9Q+X+rbF
         8sx/LGucm2RvqoE3hsDOj0AOKGhn0fh5dxEQKBQo9C3k/BCTiYAWnRPOzbUjE9M01Uvo
         gt+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985040; x=1798589840;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cOPXudeZjudGTaeUTHqmX0B522NygzuCGheQYPEpxDU=;
        b=w1p/Byjv3tJrnvv/Y4HDqnigTV4BfbrbNjQrors23Wrc15P9kTR/GSVzvUVLJfmHBg
         lG6TB/UWSZXIMWSMh54scqOQMearYXLw3emNqkrClWUmXW4zpqbenyg24sg1QCsSaOzR
         Dx+7gO60j1NLyTltBq88Od9uwz6E9Eh+j9wVOAIyjcEAHOwl03wdTu3xNfxgbo/22C+a
         Hf7C86UOf1Os0yv0dXccBXowlgW8mNciv8QzE+/ydKD26VFFttcftO0VXBoL6ZRmJ+Md
         tFcBXkhDZuJnGuveOoimnYtkUaJayYM9j5j9Xzbhs4FqZsiBpwW4hsFjnzbpD38hOU/P
         6EJQ==
X-Gm-Message-State: AB4q+uE5Hu03rXbbggjNM9/+JIYUSY5mEMbSMu8jdhtM4YbylCt5n5hi
	KOVfBWtqDE3Rw0zn1nsFpif0S+X/HMBEJg5K5brslq/czdmUp3OtCr6cHBKGw/ALTW54qgynPvd
	RaR8HlKGw2ygBsJ6rWGTG4Y6sT3GYIY6QkMT3nDf0DoUDZLAVS1sx0/nnJ/7pKP8iziAiHCgolS
	iKTILyanwAXZ6o1VEbjAl/sS7gF75TFVjKwOY48NhudJLA4f678KuDlcEi/QKT
X-Gm-Gg: AZFdTZfBMQefK2FgjN5BkIbAKPPWAhTWG5Xi4ZuCNTVeuRpVRN0HOzonZRRJnpZppqU
	fvmBSmhMmf/UPoWt2R0aDq18uavotsJO7AyNsGbzvusR+3AeKUqyORv8e2FubSaqrYCEgtwVt5Z
	QzFLCwu9FBFUN/Q2tjGoypsNsjWk9OMXs6NsKc+beJSek4Q9UWjpj2wcmhEpOnIDa+PzQDhliKt
	nuuSp+YIiFaQtFiFAjCaShDWb8R/ZUN0JIIQZ6Dwfs5WuEzIE1d19NZsa3e5wf3oy4Lloqp6X8k
	40q1bzKvwwRAzNqP0Dnk7d9flr7mlDYPcz/Tg1J0HplMlj5V3/8wNwe2tOUnUQwspyWFSOnpQfp
	88UP6UaR3VEVgOs2/8vcNfOoO0k9yGkk9wPHaP9enjO6uptWKd8gRIl4nNX09sAIOwoiQOHgZhv
	DmXt8zhDRxm8QD/YrQxeXvd0nJickHSVyDgJ8OHNFnaJ8Us56GzQTgtp9Wff75WrsQR1z7HyPqB
	4GvcbG4vcI8/kfrkt3mhwLBQE/wkl7w8e6T6NqKAsNxRu0kLGBnujBRzf08HtMHrsjMPo7msCGD
	LfaqgAqrEs4zAATTva382VgonOZsJ9X0+iZ3/pDtKeJTzdU+AClKAnCwsn8drD5m1kKd+Zc=
X-Received: by 2002:a05:7300:50a:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-38b27b0042amr5158871eec.30.1797985039414;
        Tue, 22 Dec 2026 16:17:19 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm31054318eec.4.2026.12.22.16.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:18 -0800 (PST)
Date: Tue, 22 Dec 2026 16:17:17 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v7 15/17] nvme-fc: Hold inflight requests while in
 FENCING state
Message-ID: <20261223001717.GG724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-16-mkhalfella@purestorage.com>
 <sashiko-outbox-214135@kernel.org>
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
In-Reply-To: <sashiko-outbox-214135@kernel.org>

On Sat 2026-11-14 04:06:48 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme-fc: use-after-free on ctrl in nvme_fc_fcpio_done() after
>   completing rq
> - [High] nvme-fc: missing drain of completing ops in
>   nvme_fc_fcpio_done()
> --
> 
> commit 37b80917265ea84d22dcb27e9731ac42994f67a4
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: Hold inflight requests while in FENCING state
> 
> This commit splits nvme_fc_delete_association() into teardown and request
> flushing helpers, tracks held requests with FCPOP_STATE_HELD, and delays
> completing in-flight requests until controller fencing finishes.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 095adc9011ccd..5e8977ad51cf8 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> [ ... ]
> > @@ -2113,22 +2125,58 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >  	terminate_assoc = false;
> >  
> >  done:
> > +	/*
> > +	 * Start recovery before completing or holding anything. A held
> > +	 * request is only completed by nvme_fc_flush_held_requests(), which
> > +	 * fencing_work runs once the fence is over, so a request may only be
> > +	 * held once FENCING has been claimed and fencing_work is guaranteed
> > +	 * to run. If the claim fails because a reset or a delete already owns
> > +	 * the controller, the request is completed below and that owner
> > +	 * tears the association down.
> > +	 */
> > +	if (terminate_assoc) {
> > +		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> > +		hold = nvme_ctrl_state(&ctrl->ctrl) == NVME_CTRL_FENCING;
> > +	}
> > +
> >  	if (op->flags & FCOP_FLAGS_AEN) {
> >  		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
> > -		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +		if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
> > +			__nvme_fc_fcpop_count_one_down(ctrl);
> >  		atomic_set(&op->state, FCPOP_STATE_IDLE);
> >  		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
> >  		nvme_fc_ctrl_put(ctrl);
> > -		goto check_error;
> > +		return;
> >  	}
> >  
> > -	__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +	/*
> > +	 * We can not access op after the request is completed because it can
> > +	 * be reused immediately. At the same time we want to wakeup the thread
> > +	 * waiting for ongoing IOs _after_ requests are completed. This is
> > +	 * necessary because that thread will start canceling inflight IOs
> > +	 * and we want to avoid request completion racing with cancellation.
> > +	 */
> > +	op_term = __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +
> > +	/*
> > +	 * If the controller is FENCING, do not complete this request now.
> > +	 * Move the op to HELD and let nvme_fc_cancel_held_requests() cancel
> > +	 * it when it is safe to do so. HELD is only reachable from COMPLETE
> > +	 * through this cmpxchg: if the cancellation has already walked the
> > +	 * tagset it moved the op out of COMPLETE, the cmpxchg fails and the
> > +	 * request is completed here instead. Either way exactly one path
> > +	 * completes it.
> > +	 */
> > +	if (hold && atomic_cmpxchg(&op->state, FCPOP_STATE_COMPLETE,
> > +				   FCPOP_STATE_HELD) == FCPOP_STATE_COMPLETE)
> > +		goto check_op_term;
> > +
> >  	if (!nvme_try_complete_req(rq, status, result))
> >  		nvme_fc_complete_rq(rq);
> >  
> > -check_error:
> > -	if (terminate_assoc)
> > -		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> > +check_op_term:
> > +	if (op_term)
> > +		__nvme_fc_fcpop_count_one_down(ctrl);
> >  }
> 
> [Severity: High]
> Can __nvme_fc_fcpop_count_one_down(ctrl) cause a use-after-free on ctrl
> when a non-held aborted request completes?
> 
> nvme_fc_complete_rq(rq) drops the FCP op's reference via
> nvme_fc_ctrl_put(ctrl) before check_op_term runs.  When
> __nvme_fc_fcpop_count_one_down() then decrements ctrl->iocnt to 0, a
> concurrent controller deletion can finish teardown and free ctrl before
> wake_up(&ctrl->ioabort_wait) runs:
> 
> CPU0                                  CPU1
> nvme_fc_fcpio_done()                  nvme_do_delete_ctrl()
>   nvme_fc_complete_rq(rq)               nvme_fc_delete_ctrl()
>     nvme_fc_ctrl_put(ctrl)                ...
>   __nvme_fc_fcpop_count_one_down()          wait_event(..., iocnt == 0)
>     atomic_dec_return(&ctrl->iocnt)
>                                           ...
>                                         nvme_uninit_ctrl()
>                                         nvme_put_ctrl()
>                                           ...
>                                             kfree(ctrl)
>     wake_up(&ctrl->ioabort_wait)  <-- use-after-free
> 
> Acquiring an extra reference on ctrl around
> __nvme_fc_fcpop_count_one_down(ctrl), or dropping the op's ctrl reference
> only after check_op_term when the request is completed, would keep ctrl
> alive across the wakeup.

 CPU0                                            CPU1
  nvme_fc_fcpio_done(admin op)
    __nvme_fc_fcpop_chk_teardowns()
      --iocnt == 0 -> wake_up                     wait returns, teardown continues
    nvme_try_complete_req() == false
    nvme_fc_complete_rq(rq)
      nvme_complete_rq(rq)  -> request freed      (admin queue teardown no longer waits
      nvme_fc_ctrl_put(ctrl) <- op ref gone        for this request)
    ~~~ stall ~~~                                 ... tag sets removed, uninit, kfree(ctrl)
  check_error:
    nvme_ctrl_state(&ctrl->ctrl)  <- use-after-free

This is a pre-existing issue. Similar use-after-free can be hit by
execution paths above. This is rare to hit because it takes long delay
on nvme_fc_fcpio_done() for the controller to be freed. I think the
proper fix need to come from LLDD by implementing something to drain
inflight ops, similar to ib_drain_qp() in RDMA. For this series, since I
will take the easy path and keep maintain a reference of the controller
in case we know that we are about to terminate this op.

+++ b/drivers/nvme/host/fc.c
@@ -2181,6 +2181,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
         * and we want to avoid request completion racing with cancellation.
         */
        op_term = __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
+       if (op_term)
+               nvme_fc_ctrl_get(ctrl);

        /*
         * If the controller is FENCING, do not complete this request now.
@@ -2199,8 +2201,10 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
                nvme_fc_complete_rq(rq);

 check_op_term:
-       if (op_term)
+       if (op_term) {
                __nvme_fc_fcpop_count_one_down(ctrl);
+               nvme_fc_ctrl_put(ctrl);
+       }
 }

The diff above should fix the issue for now.


> 
> [ ... ]
> 
> > @@ -3323,13 +3372,71 @@ nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
> >  	__nvme_fc_delete_hw_queue(ctrl, &ctrl->queues[0], 0);
> >  	nvme_fc_free_queue(&ctrl->queues[0]);
> >  
> > +	nvme_fc_ctlr_inactive_on_rport(ctrl);
> > +}
> > +
> > +static bool
> > +nvme_fc_cancel_held_request(struct request *req, void *data)
> > +{
> > +	struct nvme_fc_fcp_op *op = blk_mq_rq_to_pdu(req);
> > +	struct nvme_ctrl *ctrl = data;
> > +
> > +	/*
> > +	 * A single cmpxchg decides who completes this request. If the op is
> > +	 * HELD, nvme_fc_fcpio_done() is done with it and we cancel it. If it
> > +	 * is still COMPLETE, nvme_fc_fcpio_done() has not decided yet: move
> > +	 * it to IDLE so its own cmpxchg to HELD fails and it completes the
> > +	 * request itself (nvme_fc_complete_rq() sets IDLE anyway). Doing this
> > +	 * as read-then-cmpxchg would let the op become HELD in between and
> > +	 * leave it with no one to complete it.
> > +	 */
> > +	if (atomic_cmpxchg(&op->state, FCPOP_STATE_COMPLETE,
> > +			   FCPOP_STATE_IDLE) == FCPOP_STATE_HELD)
> > +		nvme_cancel_request(req, ctrl);
> > +
> > +	return true;
> > +}
> > +
> > +static void
> > +nvme_fc_cancel_held_requests(struct nvme_ctrl *ctrl, struct blk_mq_tag_set *set)
> > +{
> > +	if (!set)
> > +		return;
> > +
> > +	blk_mq_tagset_busy_iter(set, nvme_fc_cancel_held_request, ctrl);
> > +	blk_mq_tagset_wait_completed_request(set);
> > +}
> 
> [Severity: High]
> Does nvme_fc_cancel_held_requests() return without waiting when it wins
> the cmpxchg against an in-progress nvme_fc_fcpio_done()?
> 
> When nvme_fc_fcpio_done() exchanges op->state to FCPOP_STATE_COMPLETE
> before __nvme_fc_abort_op() runs, ctrl->iocnt is not incremented for that
> op.  If nvme_fc_cancel_held_request() then runs before nvme_fc_fcpio_done()
> reaches the hold cmpxchg, it moves op->state from FCPOP_STATE_COMPLETE to
> FCPOP_STATE_IDLE without calling nvme_cancel_request().  Because
> blk_mq_tagset_wait_completed_request() only waits for requests in
> MQ_RQ_COMPLETE state, and rq is still MQ_RQ_IN_FLIGHT until
> nvme_fc_fcpio_done() calls nvme_try_complete_req(), the flush and fence
> can finish while nvme_fc_fcpio_done() is still executing:
> 
> CPU0                                  CPU1
> nvme_fc_fcpio_done()
>   atomic_xchg(&op->state, COMPLETE)
>   dev_info(...)
>                                       nvme_fc_fencing_work()
>                                         __nvme_fc_teardown_association()
>                                         nvme_fence_ctrl()
>                                         nvme_fc_flush_held_requests()
>                                           nvme_fc_cancel_held_request()
>                                             cmpxchg(COMPLETE -> IDLE)
>                                           blk_mq_tagset_wait_completed_request()
>                                         ...
>                                         /* reconnects to NVME_CTRL_LIVE */
>   nvme_fc_start_ioerr_recovery()
>     /* enters NVME_CTRL_FENCING */
>   cmpxchg(COMPLETE -> HELD) /* fails */
>   nvme_try_complete_req(rq, ...)  <-- completes rq during FENCING
> 
> A late nvme_fc_fcpio_done() from the old association can then trigger
> nvme_fc_start_ioerr_recovery() on the new association and complete rq
> immediately while in NVME_CTRL_FENCING because op->state is already
> FCPOP_STATE_IDLE.

An nvme_fc_fcpio_done() that has already moved the op to COMPLETE is not
counted and not waited for, but that is not new. The old teardown had
the same gap like shown above. A late completion queued ioerr_Work on
the next association just as it would now start error recovery.
Completing such request while the next association in FENCING is safe
because it belongs to the old association, which has already been
fenced, and the command is not expected to still be running on the
target.

> 
> In addition, for AEN ops in nvme_fc_fcpio_done(), calling
> __nvme_fc_fcpop_count_one_down() before resetting op->state and op->flags
> lets __nvme_fc_teardown_association() proceed to nvme_fc_term_aen_ops() ->
> __nvme_fc_exit_request() (which unmaps DMA and sets FCPOP_STATE_UNINIT)
> while nvme_fc_fcpio_done() is still accessing the AEN op and subsequently
> overwrites op->state back to FCPOP_STATE_IDLE.

__nvme_fc_fcpop_chk_teardowns() before this series decremented iocnt and
woke the waiter before op->state and op->flags were reset. This is a
pre-existing issue. The fix is easy though. Use op_term for AEN ops just
like we do for requests.

+++ b/drivers/nvme/host/fc.c
@@ -2165,10 +2165,11 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)

        if (op->flags & FCOP_FLAGS_AEN) {
                nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
-               if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
-                       __nvme_fc_fcpop_count_one_down(ctrl);
+               op_term = __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
                atomic_set(&op->state, FCPOP_STATE_IDLE);
                op->flags = FCOP_FLAGS_AEN;     /* clear other flags */
+               if (op_term)
+                       __nvme_fc_fcpop_count_one_down(ctrl);
                nvme_fc_ctrl_put(ctrl);
                return;
        }

The diff above should address the issue
