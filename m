Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895714;
	b=BiYGza66JXKRupdk07J9n9N5cCEiZusMA+tdAz6cYBfDWO78XAclZFV81010QeW2D2h0
	 nadNTISmonxg5gMpMaxtUxXFHyPogWl1tyEUhEWMfGmFya/pEs/erLqY9j+LN1okPyHOM
	 n+2dVv78hYuFKTS8u6jinX9Okib85LmH0KNy3sbBsbww3am+F3J+JSvzm8jfYQRVjAte5
	 Y2K3TZJjuCQ74Q149/F5P1v6PeUbJkbVmnezNlyJwemoW2MKzVdiAQpOIFKm5XkLxmkKo
	 TMLENDUsPEkywXEcX0GCZ2GmzjJuX3Qp7B3rTd66LW4V3rDaGb5sVbdXZeLGomp99hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=hwaGhQmoNzJtW4USsHayalvxuSsQWs/FWMNyPudO9Do=;
	b=sljFzd9VJwuAAW7c7KTyYcEjBLMhlr1GKox8fwGlDSglF/5ugIiljrWKeDh1TXEXh4Au
	 arf9Eqc9caG72nRG9u9+317v9tV8YX+kFCnfR/1BiPHKuPahNPzHxtqx5VDxQzIDanZXN
	 RUdQ1S/7mFW5jvazGTnCrmbh8KRctuv6Pk/gttrwYiArETr0R/2qu0o4Kg0O2iKCYjw/W
	 zwmXXMrTlkKOUM5pz94zk1XnzXZ2uohTbvotSmkJ0ZMxuMlNjk+/aU//j4cgVkL/tm94g
	 keMKMYIpt8/8b4aVl1JBa8CSXcBxk4ezM/kvN0+auem3mpoSzokxCjJuAEqxp11jqIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=LYT0iJ4R;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F3F606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 23:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=LYT0iJ4R
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso216302c88.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797895712; x=1798500512; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hwaGhQmoNzJtW4USsHayalvxuSsQWs/FWMNyPudO9Do=;
        b=LYT0iJ4RIQoPgPqURvGSFZSXNIsgqBtDM5tQ4g7KoWqoAXvPcTWYQBQC3bKi1SCUW4
         aAyPm6Ppen133sgQe/7FY3vb7ihWdRgX/J1eXpSGxMDZA8LfWSWI4Gy9OHqnOA+iGge5
         2+/moGU6kT5JEasQ/0Ozx20tNpwTZ89DO1WYs68UaDXn5xIA1TP/k6earAxvLbIcftwd
         3DaX+iYrCWnC3EUeLMRAMaWlQVzFmEYMe9odWZTV9zUh6yElSXMD2BNejOX8aDMaRWHo
         iuCRJVLGEsp0wj1sL68Sd8P0d+yjFZXLBT7FQLDK2dgoEjsr1/LtzZtzvnARkNIFy73B
         FFVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895712; x=1798500512;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hwaGhQmoNzJtW4USsHayalvxuSsQWs/FWMNyPudO9Do=;
        b=JXWHsaQ5S9Q8YFTk3+JxFIIE5XDkZ/k1Hw61JRv04vzWUJRh7yt4MbkVWkowdHoWGk
         cUPgwcDzElovzph1cpczhQGNsPoVPxvCXykxlSMRRLUifHC4HBsNsZUKCaeQcEBhmBGw
         8eSQpBsv5J46nlRcyVkmdcyY2FZ1IX3XFsepMnuoo149g+9dPJbzHC38jpHfEBA9MZyG
         CarjEn7soWWH+3oIxXRwW19P7nan2yIYvAVvrepjoBxgg5eAb0sGk9uzDwM0r0hmZbi1
         dOtol0YiuTQLqPTxjy3c8SEc5/oWjLDFkslDsCB5iTL7YFwgXyZzv+lkvV/E7wp7pXOd
         8tBg==
X-Gm-Message-State: AB4q+uEs/KvS1RUAcn3rRHa1y9jRRYmYE1GWQS9ko3ZNnMDbHduY+u8R
	6lL2CNrSMquQa/Qty1+Cp+sYbMiMQRRsTg4Db5VOuyvAM+EuyeTuwJtN8XRTJ83i45wSnSTj6YB
	VN78KfHK8ugZTCgf05V3foScl6Nh+WUMunCWkUJes4BeY5MrdDDXHnyZG4x43rnLyCiU3ssLWI/
	DgwlpjxIo/oBq+1lJHSrEYzIIx6mGM+bf2QpxZ3tFNvrAwxD8EjWOf0VFp0/XA
X-Gm-Gg: AZFdTZdecctbXxqInrUkRSe9ceDbN2EClEOh1u2TbUKAyAP9HWm7tWBHT02USsBzhMW
	qtr+M6HmBvbboHooiZ8uzqV85zVnNIwrHNnVK25+m6+vaMr+m5lwqGAO8m1aqkwEWtirKhvHf+v
	eyj/YNqoawvp1MTJHpnVzpvUK0SBIyuTKOEX5AeMamxbtPOpk3JaySeLqel+livnAWaw2+ckZO+
	SCOkkiJ/9SD7V71FlpI7WLCRXDdPOBIMmSKlHbI0kK314bU4mJUnDVWcDfQUUn++KRT2Q0VtfbA
	E+L6QZfi/HYj4MmULHdfzaosHxWwjnHrffw7r9EvbtE1nwaDnvSVD4NWHvVqAupuBEODO1N8hp6
	J8jSCMBwjU8B6PwYXZAKSlIgrYGaMvtidrsaYOexKyoz9MG0LRNRrzEsMYqQplg0MiVvscY7MjB
	Rd/tHKCII4WQRs/EiYlkO1kE7rwKfJ5AoyQGyx5o4fJTP+GL3lATjkC1ZTCOncax1k4uDHJKcTQ
	UplsYf0JwTtvvVaqX1R+t+B49dkz2FGHYu/xjdSksMuPNLvHCbhML2PrSPPNt7G5feC5Kh0edey
	yM8x5LlPia7gatuz6rtuRvD/2gE66tnjfEyAJQF8oQGRq3lA1HNCJMig6O2kjJAdg4xfIg2TPTw
	83wR72mFOj9dabcUb
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr179575c88.0.1797895711530;
        Mon, 21 Dec 2026 15:28:31 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c160189a4csm26879050c88.13.2026.12.21.15.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:28:31 -0800 (PST)
Date: Mon, 21 Dec 2026 15:28:30 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v7 12/17] nvme-fc: start error recovery instead of
 aborting timed out IOs
Message-ID: <20261221232830.GB724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-13-mkhalfella@purestorage.com>
 <sashiko-outbox-214127@kernel.org>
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
In-Reply-To: <sashiko-outbox-214127@kernel.org>

On Sat 2026-11-14 03:46:45 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvme-fc: ignored errors in CONNECTING state allow broken
>   association to go LIVE
> - [Medium] nvme-fc: nvme_fc_timeout() leaves queue live after non-LIVE
>   command abort
> - [Medium] nvme-fc: missing abort drain before queue deletion in connect
>   error paths
> - [Low] nvme-fc: missing Fixes trailer for commit 52793d62a696 in commit
>   message
> --
> 
> commit 0a8f4b079afa7a27de6edf488747423c0c7e82ab
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> > nvme-fc: start error recovery instead of aborting timed out IOs
> >
> > Aborts issued from the timeout handler run outside the FCCTRL_TERMIO
> > window, so they are not counted in ctrl->iocnt and
> > nvme_fc_delete_association() does not wait for them. The association
> > can be torn down while the LLDD is still working on the abort.
> >
> > Instead of aborting the timed out command, reset the controller like
> > the other fabrics transports do. The association teardown aborts the
> > outstanding IOs, counts the aborts and waits for them to complete.
> >
> > Count every abort in ctrl->iocnt, not only the ones issued while
> > FCCTRL_TERMIO is set, and do not reset the count when the teardown
> > starts. An abort issued before the teardown is then waited for as well.
> >
> > Only a LIVE controller starts error recovery. In every other state the
> > association is being set up, being torn down or already gone, so abort
> > the timed out command from the timeout handler instead and return
> > BLK_EH_DONE. The command completes through nvme_fc_fcpio_done() once
> > the LLDD has finished the abort, and the abort is counted so a teardown
> > that follows waits for it. This matters for a controller being deleted.
> > The delete path drains the IOs itself and tears the association down in
> > nvme_fc_delete_ctrl() once the drain is done, and DELETING cannot move
> > to RESETTING, so without the abort a timed out IO would hang the drain
> > against a dead target.
> >
> > The new nvme_fc_start_ioerr_recovery() is the common entry point for IO
> > timeouts, transport errors reported by nvme_fc_fcpio_done(), Disconnect
> > LS and connectivity loss. It moves the controller to RESETTING and
> > queues ioerr_work only if that succeeds, so nothing is ever queued on a
> > controller that is CONNECTING or being deleted. A Disconnect LS or a
> > transport error received while CONNECTING is resolved when the inflight
> > request fails, or times out and is aborted.
> >
> > ioerr_work still calls nvme_fc_error_recovery(), which returns without
> > doing anything for a controller that is not LIVE. With the controller
> > already in RESETTING when the work runs, no recovery takes place yet
> > and the controller stays in RESETTING. The next patch moves the
> > recovery into ioerr_work itself and completes the change.
> >
> > Link: https://lore.kernel.org/all/20250529214928.2112990-1-mkhalfella@purestorage.com/
> > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> [Severity: Low]
> Should this bug fix include a Fixes tag for the commit that gated
> ctrl->iocnt accounting on the FCCTRL_TERMIO flag:
> 
>   Fixes: 52793d62a696 ("nvme-fc: fix io timeout to abort I/O")

Makes sense, add the tag as suggested.

Fixes: 52793d62a696 ("nvme-fc: fix io timeout to abort I/O")

> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 0b9ff50d26ff3..c4603be381445 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> [ ... ]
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
> > @@ -1813,11 +1816,18 @@ __nvme_fc_abort_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_fcp_op *op)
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
> >  	opstate = atomic_xchg(&op->state, FCPOP_STATE_ABORTED);
> > -	if (opstate != FCPOP_STATE_ACTIVE)
> > +	if (opstate != FCPOP_STATE_ACTIVE) {
> >  		atomic_set(&op->state, opstate);
> > -	else if (test_bit(FCCTRL_TERMIO, &ctrl->flags)) {
> > +	} else {
> >  		op->flags |= FCOP_FLAGS_TERMIO;
> >  		ctrl->iocnt++;
> >  	}
> 
> [Severity: Medium]
> Can the connect failure unwind paths in nvme_fc_create_association(),
> nvme_fc_create_io_queues(), and nvme_fc_recreate_io_queues() delete
> hardware queues while an abort or asynchronous request is still active in
> the lower-level driver?
> 
> Previously, a transport error or Disconnect Association link service while
> connecting ran nvme_fc_error_recovery() ->
> __nvme_fc_abort_outstanding_ios(), which quiesced the queues, aborted busy
> requests on both tagsets, and waited for completion.  With
> nvme_fc_start_ioerr_recovery() becoming a no-op while connecting and
> nvme_fc_timeout() incrementing ctrl->iocnt for timed-out commands, an
> in-flight keep-alive command (started by nvme_init_ctrl_finish()) or an
> abort from nvme_fc_timeout() can still be running when a later connect step
> fails.  The error labels in nvme_fc_create_io_queues() and
> nvme_fc_create_association() call nvme_fc_delete_hw_io_queues() and
> __nvme_fc_delete_hw_queue() and clear the active association flag without
> aborting outstanding requests or waiting on ctrl->ioabort_wait for
> ctrl->iocnt to reach zero:
> 
> drivers/nvme/host/fc.c:nvme_fc_create_association() {
>     ...
> out_delete_hw_queue:
> 	__nvme_fc_delete_hw_queue(ctrl, &ctrl->queues[0], 0);
> out_free_queue:
> 	nvme_fc_free_queue(&ctrl->queues[0]);
> 	clear_bit(ASSOC_ACTIVE, &ctrl->flags);
>     ...
> }
> 
> Because the active association flag is cleared there, even a subsequent
> nvme_fc_delete_association() returns immediately without waiting for
> ctrl->iocnt to drop to zero.

This is partially correct. True nvme_fc_error_recovery() in the old code
did abort all oustanding IOs, but the part of "waited for completion" is
not true. That is said, this part does drop the abort that a timeout,
transport error, or Disconnect Association LS used to trigger while
connecting. I will update tdhe error handling above to abort outstanding
IOs to close this gap.

> 
> [ ... ]
> 
> > @@ -1892,6 +1901,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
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
> > +
> >  static void
> >  nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >  {
> > @@ -2049,9 +2071,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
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
> [Severity: High]
> Can nvme_fc_create_association() transition a broken or disconnected
> association to the live state when a timeout, transport error, or
> Disconnect Association link service occurs while connecting?
> 
> While ctrl->ctrl.state is connecting, nvme_change_ctrl_state() rejects a
> transition to resetting, so nvme_fc_start_ioerr_recovery() is a no-op and
> neither sets the association failed flag nor calls
> __nvme_fc_abort_outstanding_ios() to clear the queue live bit and mark
> requests cancelled:
> 
> 1. When an admin command times out in nvme_fc_timeout() while connecting,
> __nvme_fc_abort_op() aborts the command without setting the cancelled
> request flag on op->nreq.flags.  nvme_fc_fcpio_done() then completes the
> request with positive status NVME_SC_HOST_ABORTED_CMD (0x371) instead of
> -EINTR.  If that command is nvme_set_queue_count() in
> nvme_fc_create_io_queues(), nvme_set_queue_count() treats positive status
> as non-fatal, sets nr_io_queues to 0, and returns 0, allowing
> nvme_fc_create_association() to transition the controller to live with zero
> I/O queues.

This is a pre-existing issue. The old nvme_fc_timeout() also aborted op
without setting NVME_REQ_CANCELLED. I will update __nvme_fc_abort_op()
to set the flag foe very aborted op to address this issue.

> 
> 2. Likewise, optional commands in nvme_init_ctrl_finish() (such as
> nvme_get_effects_log() or nvme_configure_apst()) and asynchronous
> keep-alive commands ignore positive status codes from transport errors or
> aborts, and a Disconnect Association request received in
> nvme_fc_ls_disconnect_assoc() after ctrl->association_id is set stores
> ctrl->rcv_disconn and calls nvme_fc_start_ioerr_recovery() without setting
> the association failed flag.  When the remaining setup commands finish,
> nvme_fc_create_association() sees no error, moves the controller to live,
> and leaves ctrl->rcv_disconn unanswered:

This matches nvme-tcp and nvme-rdma today where error recovery is also a
no-op while CONNECTING. If the association is broken, the next required
connect command (set_queue_count, or IO Connect) fails and the connect
fails. If the error arrives after the last connect command, the
controller goes LIVE and the first command after that fails.

> 
> drivers/nvme/host/fc.c:nvme_fc_create_association() {
>     ...
> 	if (!ret && test_bit(ASSOC_FAILED, &ctrl->flags))
> 		ret = -EIO;
> 	if (ret)
> 		goto out_term_aen_ops;
> 
> 	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_LIVE)) {
>     ...
> }
> 
> > @@ -2548,24 +2569,32 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
> >  	struct nvme_fc_cmd_iu *cmdiu = &op->cmd_iu;
> >  	struct nvme_command *sqe = &cmdiu->sqe;
> >  
> > -	/*
> > -	 * Attempt to abort the offending command. Command completion
> > -	 * will detect the aborted io and will fail the connection.
> > -	 */
> >  	dev_info(ctrl->ctrl.device,
> >  		"NVME-FC{%d.%d}: io timeout: opcode %d fctype %d (%s) w10/11: "
> >  		"x%08x/x%08x\n",
> >  		ctrl->cnum, qnum, sqe->common.opcode, sqe->fabrics.fctype,
> >  		nvme_fabrics_opcode_str(qnum, sqe),
> >  		sqe->common.cdw10, sqe->common.cdw11);
> > -	if (__nvme_fc_abort_op(ctrl, op))
> > -		nvme_fc_error_recovery(ctrl, "io timeout abort failed");
> > +
> > +	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
> > +		/*
> > +		 * The association is being set up, being torn down or is
> > +		 * already gone, so recovery cannot be started from here.
> > +		 * Abort the command so the connect or teardown it would
> > +		 * block can make progress. It completes through
> > +		 * nvme_fc_fcpio_done() once the LLDD has finished the
> > +		 * abort, and the abort is counted so a teardown that
> > +		 * follows waits for it.
> > +		 */
> > +		__nvme_fc_abort_op(ctrl, op);
> > +		return BLK_EH_DONE;
> > +	}
> 
> [Severity: Medium]
> Does aborting a timed-out request here without clearing the queue live flag
> or marking the request cancelled allow the request to be retried against a
> dead target while deleting?
> 
> During controller deletion, nvme_do_delete_ctrl() runs
> nvme_remove_namespaces() before nvme_fc_delete_ctrl() ->
> nvme_fc_delete_association(), so the queue live flag is still set on
> op->queue->flags.  When the abort finishes, nvme_fc_fcpio_done() completes
> the request with NVME_SC_HOST_ABORTED_CMD (without do-not-retry), so
> non-multipath requests (such as del_gendisk() writeback before the queue is
> marked dying) or retryable internal commands are retried by
> nvme_decide_disposition().  Because op->queue->flags still has the queue
> live bit set, nvme_check_ready() returns true in nvme_fc_queue_rq() and
> re-dispatches the request to the dead target for up to nvme_max_retries
> additional timeouts instead of fast-failing via
> nvme_fail_nonready_command().

Again, this is a pre-existing issue. The old timeout handler aborted the
command the same way, without clearing NVME_FC_Q_LIVE, and completed it
with the same NVME_SC_HOST_ABORTED_CMD status. In DELETING state
nvme_fc_error_recovery() did nothing and so retries went to the target
until nvme_fc_delete_association() ran.

Fast-failing retries while deleting is a reasonable improvement, but
since the issue is pre-existing, it belongs in a separate change rather
than in this series.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261114030454.2836543-1-mkhalfella@purestorage.com?part=12
