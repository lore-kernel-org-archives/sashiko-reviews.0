Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668754;
	b=GNNUvub0R3U5bWptAGSLLD8HJKCm2nnVmlrqEDz35ifbt3SO5/1a202F9nUidn2vXdCH
	 rH+xwyNbWMDoliv+SubwCIxtMe67OVO3s2wrwyFD1AEI2d4o4JqqPHjOO2CcA6Z7+U42n
	 fd2a1NPLL3ExncP5fia8ws/aQKtxNwgMXyliZj4P1zwWnFwaxEjd7yaLODXAFeMIz5GXe
	 pzzAcbBXi7hwBTi1E0aW6FefbVOwjP4x66WU6ookpWv0q4e6qm7ERubA6usuARRysdq5z
	 mKTf/x5CRoQblaGU+cPRf+zBO+NHf0LFPWy6f8VyccrBtf2SwMcTO9ZVxdb4595hQjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=okVn6ZwE7y5ZNHW9Y2vma5x+QPIqqoFQFlJxMtujk3M=;
	b=LnzFX2FfGcc2IB/oyJK3xjTajcB7nZetXPf0Bob/UNAvYrF6FZjl/tNMjk+jY7eVVCAJ
	 /WNjzPYn5ghzeedAsdorozN4tK9Xu+5YgERMBYSIIjQxGfq461JPgjnIELoa/BC4UxVVk
	 ZVeeExZq+8yziGVo5OZoU56lhrCEOXOmH4ITUn7GlNpwtzOb4aQ93Fbprh/Kdst+8kK9F
	 0lIHTtkT4AyjM76PdjKQuCVPQ6YwpcXqPJ5lNrGYgiy87Q60fmQw18//av8qQBkVNkl9X
	 1rTs7Jj4sxy+OCma2WZydXknhrBtlZekrtpEhvmKCNRXIxS5mH6dpbufUC/y7ZYxyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=E8iDv8uX;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD167606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 22:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD167606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=E8iDv8uX
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1d46385cc5aso2189313c88.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 14:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798668753; x=1799273553; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=okVn6ZwE7y5ZNHW9Y2vma5x+QPIqqoFQFlJxMtujk3M=;
        b=E8iDv8uXYDmpbB8BrDJxAWm273yTjEV2TDcSeVZmk4OP5ca5Y0fj3eRdXXWy0Hv/wn
         YNyE8POuIJY9YTBGi4CyuIQjs4Qvpd505DP237SGT2RHt5uyhp+SieGUygDNZr3UAdSY
         OT3NJSUqOq91JKPm/Ss7ut4mwlMRNs32O2myzdLOGJG5uqIhiFR/spUImEP2fdDXhHcr
         a2a0m8rn+QSCaCOUIgk0NoTJCjvIBHz2ewimPwxCk3K4Vqo5AVHEWMF5E2tlvIQXkTnE
         0L08FcZb/0CA3N/lQvYpR0koJtb3zz2pejhQUNpKEtLeLXpdkOwjwG/DQskxQExaWj13
         eKrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668753; x=1799273553;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=okVn6ZwE7y5ZNHW9Y2vma5x+QPIqqoFQFlJxMtujk3M=;
        b=dcsKTrNMxHb5jbRbVeTHjRW8sTB1ku0L6VsQuP3+ZelaUl1Z24U899GC/jF+A0/S4Z
         89TLXVlCHuKd2vZKLY4PKj5CjakVYR4aTOMd6JuCR+DO9JddaPHQBHSHv5uZw9X9gDJK
         EkmSMTtUS5jZmZ1o4r3MEqVahQxeKCbF2As1b6meNmycLm3Guri/2r5SAX8uJV84UpiK
         mDoLWAnCxHqlikVrVgSZd3xhsarvPYTizgjHUjo5hXEU0/XO8/v8Cxx3ldaGoBCf1G6O
         B5JXtzoxfcfOoxa+3Uq+lBInPORyndtpnfID+pnSwtSnAwGqlLDJu7tI7K5MmfdA2b/c
         ye2w==
X-Gm-Message-State: AB4q+uFaccnnNExal2iXnPaATu/J8a8GINrGq7hwljD2H2cN7ShNr6zF
	TBeMJ0h++ONSy73OnZjJ+ZZWPmcSfZponC2yBzPMsmFFUXmfYG772IbxHpDglMG4u5Lc2WRjkim
	brO9izDUvvKQXF0Majnaih+PYqCMDNLAsriGSTjtoWHg9ERf4Uqw/weIOq2cSIvloa0/jXWCqk+
	cSt4ELGg7kpsaLIL4+ZoptQWVipBJLoPfYPWHt19RYhutXB0tgw6jKs5fewbPT
X-Gm-Gg: AZFdTZeUhtWU1zG9Tx1awnq8nZyX7I74F8mhNZsKa9vzr1Hcmqwz8vsKi/XNdxBcpeN
	OVXncwUCIlxl025Zv/2VbSunP605Fk5k8smo0zIMbobYq8p0Z11xujovVCZ5Nx/9EIlqpuAt7l3
	9hiwYobsLmrViqIqo8rmsXtpWSzWIpzA4s73TEe5VgjktqQ+OaTQXohRY3Zj90H7UzcW7ea6Z4X
	CEQld/jYPZMLujrBVmt1JaSJD5XGhUojv8C5JquiqwSFEb7JOynZb5vEXjALrmMWFCSAtwJ6rvV
	GmPpMPZ8Il/dt6Bddxikx8u55Q6Q9eWNYoIW0z1TCzgRkixv9IjNGcAKdJ38ZtIkiaUt2rxIxK1
	fQOL9hmBD7zflMXe/7vqZFRw4Z6cOL4HllKdLIFgMwJKrlYWdOOYZme8orUHAVFICDgF4phqNJV
	6QWQAwGGYnUL/3IZnpEyX14xWkzmrpzB1++KpVIkJRgqrGScQDEBNf0BLvme+c+ELVLb+b1e5rs
	5lUZOY+2qN/BZ/JKf6TPm9n2g91SbV1a/sM7f2o1+YIoivssPx10+OOMjI4UoPPHuRDvfPLK+TV
	NfwGZYz/BuUYs+XRWsHhRv6kGU2bPiD1QQyGxiy4cD2lvgDN2yh0SO9dOwEqsixNlk0pgzw=
X-Received: by 2002:a05:7022:b18b:10b0:187:c940:21b9 with SMTP id a92af1059eb24-1c9b96c91c5mr25531759c88.30.1798668752123;
        Wed, 30 Dec 2026 14:12:32 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm102556776c88.6.2026.12.30.14.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:12:31 -0800 (PST)
Date: Wed, 30 Dec 2026 14:12:30 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 15/17] nvme-fc: Hold inflight requests while in
 FENCING state
Message-ID: <20261230221230.GL1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-16-mkhalfella@purestorage.com>
 <sashiko-outbox-286879@kernel.org>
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
In-Reply-To: <sashiko-outbox-286879@kernel.org>

On Thu 2026-12-24 04:48:51 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvme-fc: fencing_work races with delete causing UAF and double
>   completion
> - [Medium] nvme-fc: AEN error races with teardown and reinit in
>   nvme_fc_fcpio_done()
> - [Medium] nvme-fc: held requests keep streaming DMA mappings past
>   localport_delete()
> - [Medium] nvme-fc: nvme_fc_fencing_work() runs nvme_fence_ctrl() after
>   ctrl deletion
> --
> 
> commit 57ff698482f19a264e4e7e0e2f7f930004cf145c
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: Hold inflight requests while in FENCING state
> 
> This commit splits nvme_fc_delete_association() into association teardown and
> a separate flush of held requests so that inflight requests failing while the
> controller is in NVME_CTRL_FENCING are held in FCPOP_STATE_HELD until
> nvme_fence_ctrl() finishes.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index dba0dbb062c9d..e2174eb45607b 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> 
> [ ... ]
> 
> > @@ -1890,12 +1900,14 @@ static void nvme_fc_fencing_work(struct work_struct *work)
> >  	 */
> >  	nvme_stop_keep_alive(ctrl);
> >  	cancel_work_sync(&ctrl->async_event_work);
> > -	nvme_fc_delete_association(fc_ctrl);
> > +	if (test_and_clear_bit(ASSOC_ACTIVE, &fc_ctrl->flags))
> > +		__nvme_fc_teardown_association(fc_ctrl);
> >  
> >  	rem = nvme_fence_ctrl(ctrl);
> >  	if (rem)
> >  		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> 
> [Severity: Medium]
> Should nvme_fc_fencing_work() skip nvme_fence_ctrl() if the controller has
> already moved out of NVME_CTRL_FENCING?
> 
> If nvme_delete_ctrl() (for instance from nvme_fc_unregister_remoteport()
> with dev_loss_tmo == 0) transitions the controller to NVME_CTRL_DELETING
> while __nvme_fc_teardown_association() is waiting on ioabort_wait,
> nvme_fence_ctrl() still runs.  That stalls earlier-held requests, leaves
> queues quiesced, and blocks nvme_do_delete_ctrl() in nvme_fc_stop_ctrl()
> for up to the full CCR/CQT timeout.
> 
> Checking nvme_ctrl_state(ctrl) != NVME_CTRL_FENCING after teardown and
> jumping straight to nvme_fc_flush_held_requests() would avoid the stall
> and align with nvme_tcp_fencing_work() and nvme_rdma_fencing_work().

Same as the comment on patch 14. The check would not change much. If delete
starts right after it, the fence still runs and delete waits for it in
->stop_ctrl.

> 
> >  
> > +	nvme_fc_flush_held_requests(fc_ctrl);
> 
> [Severity: High]
> Can nvme_fc_fencing_work() race with controller deletion and cause a
> use-after-free of fc_ctrl and its tagsets, or double-complete held
> requests?
> 
> nvme_fc_start_ioerr_recovery() transitions to NVME_CTRL_FENCING, logs
> dev_warn(), and only then queues fencing_work without pinning a
> controller reference.  Because NVME_CTRL_FENCING -> NVME_CTRL_DELETING is
> allowed, a concurrent delete can flush fencing_work before it is queued,
> and nvme_fc_delete_ctrl() never calls cancel_work_sync(&ctrl->fencing_work):
> 
> CPU0                                CPU1
> nvme_fc_start_ioerr_recovery()
>   nvme_change_ctrl_state(FENCING)
>   dev_warn(...)
>                                     nvme_delete_ctrl() -> DELETING
>                                     nvme_do_delete_ctrl()
>                                       nvme_fc_stop_ctrl()
>                                         flush_work(&fencing_work)
>                                       nvme_fc_delete_ctrl()
>                                         nvme_fc_delete_association()
>                                         nvme_remove_io_tag_set()
>                                         nvme_remove_admin_tag_set()
>                                       nvme_uninit_ctrl() / put_ctrl()
>   queue_work(..., &fencing_work)
>   nvme_fc_ctrl_put(ctrl)            <-- ctrl freed
>                                     nvme_fc_fencing_work()
>                                       nvme_fc_flush_held_requests()
>                                         <-- use-after-free
> 
> Even if fc_ctrl stays alive (e.g. an open char device),
> nvme_remove_io_tag_set() and nvme_remove_admin_tag_set() free the tagsets
> and destroy admin_q without clearing ctrl->tagset or ctrl->admin_tagset,
> so the unconditional nvme_fc_flush_held_requests() still dereferences freed
> structures.
> 
> If fencing_work instead runs concurrently with nvme_fc_delete_association(),
> it skips teardown, unquiesces queues mid-teardown, and races
> nvme_fc_cancel_held_request() on FCPOP_STATE_HELD ops: the cmpxchg from
> COMPLETE to IDLE leaves op->state as FCPOP_STATE_HELD, so both threads can
> call nvme_cancel_request() on the same request.

Right. nvme_fc_delete_ctrl() now calls disable_work_sync() on fencing_work
before nvme_fc_delete_association(). A fencing_work that is queued late does
not run, and one that is already running finishes before the association and
the tagsets are torn down. So the two can not flush the held requests at the
same time.

> 
> [ ... ]
> 
> > @@ -2104,22 +2116,63 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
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
> > +		op_term = __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> >  		atomic_set(&op->state, FCPOP_STATE_IDLE);
> >  		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
> > +		if (op_term)
> > +			__nvme_fc_fcpop_count_one_down(ctrl);
> >  		nvme_fc_ctrl_put(ctrl);
> > -		goto check_error;
> > +		return;
> >  	}
> 
> [Severity: Medium]
> Can starting error recovery before the FCOP_FLAGS_AEN check race with
> teardown and reinitialization of aen_op?
> 
> For a non-aborted AEN transport error, op->state was already exchanged to
> FCPOP_STATE_COMPLETE at entry, so nvme_fc_abort_aen_ops() does not
> increment ctrl->iocnt and teardown does not wait for nvme_fc_fcpio_done():
> 
> CPU0                                CPU1
> nvme_fc_fcpio_done(aen_op)
>   atomic_xchg(&op->state, COMPLETE)
>   nvme_fc_start_ioerr_recovery()
>                                     nvme_fc_fencing_work()
>                                       __nvme_fc_teardown_association()
>                                         nvme_fc_abort_aen_ops()
>                                           (state != ACTIVE, not waited)
>                                         nvme_fc_term_aen_ops()
>                                       ... -> nvme_fc_create_association()
>                                         nvme_fc_init_aen_ops()
>                                           memset(op, 0, sizeof(*op))
>   if (op->flags & FCOP_FLAGS_AEN)
>     (false; falls through)
>   nvme_try_complete_req(NULL, ...)  <-- NULL pointer dereference
> 
> If CPU0 resumes after a new AEN is submitted, setting op->state to
> FCPOP_STATE_IDLE overwrites FCPOP_STATE_ACTIVE, letting a later teardown
> free aen_op->fcp_req.private while the LLDD still owns it.  Since AEN ops
> are never held, starting recovery after handling FCOP_FLAGS_AEN avoids this.

Right. AEN ops are never held, so there is no need to start recovery before
handling them. nvme_fc_fcpio_done() now starts recovery for an AEN op after
it is done with the op, and before it drops the controller reference.

> 
> [ ... ]
> 
> > +	if (hold && atomic_cmpxchg(&op->state, FCPOP_STATE_COMPLETE,
> > +				   FCPOP_STATE_HELD) == FCPOP_STATE_COMPLETE)
> > +		goto check_op_term;
> 
> [Severity: Medium]
> Does jumping straight to check_op_term leave streaming DMA mappings active
> past localport_delete()?
> 
> Skipping nvme_fc_complete_rq() defers nvme_fc_unmap_data() until
> nvme_fc_flush_held_requests() runs after fencing, while decrementing
> ctrl->iocnt lets __nvme_fc_teardown_association() invoke
> nvme_fc_ctlr_inactive_on_rport() and localport_delete() immediately.
> 
> If the HBA unbinds or is hot-removed once localport_delete() completes,
> DMA-API debug flags pending mappings and PCI removal can release the IOMMU
> domain before fc_dma_unmap_sg() runs.  Calling nvme_fc_unmap_data() before
> holding the op avoids keeping DMA mappings past teardown.

Right. nvme_fc_fcpio_done() now calls nvme_fc_unmap_data() before it holds
the request, so the data is unmapped before the teardown stops waiting for
the aborted requests.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=15
