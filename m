Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581159;
	b=OdxVfcs24bRaWNlTVGCxaUbkzBpJuo9iACOpmjepPNu5JlXxfvHMX4nfxbqmABrTHFyg
	 CnLM8Kh7FuoZ0mJq4v+Qs6lRh5pTAnNg0XT8P9z5fHfHnwqAqsqhv0u8bi804vaa7l30m
	 Ngr7Szko4661jL6GcU8z5zp9/KnxRi9YEWXznlOAanu7FWv9ZBvKW0oME4MMNpxerm/H2
	 RdBaAhLPpibiSzKqMAC5VkwLJKgG5Lg4EB2yd6trTN1nXGzpkCPBwDUBPuuDHsTseBlGD
	 KlcXDM0aw36L2Bnf7So6m5OK/GxoK89d5SJmiEMBzKpyi7puC+qRo2PNndz7VtufFtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=D3TqofE4RxMr5vkpZ/oQ5roFldWooDE8Udqco5lvpyU=;
	b=lznd9/s5sShSDZx/kb6uAa64q3MkHqg6iESYWFSg/DFX8g2r4drN5qBgogdwVi61sgcC
	 KGIuF/b9HIeJKJHTFup6TtjjdHXQt99lD+bJKP586PU+zvyLE2WMASLuXKUEKw0avK47D
	 2fMMzmtl5RBiDRuhcD4h9qiBPi+4ZGQ8O8CZGt2C+Xrj7BK4Vmv0DRxgUjbGwUX65oagg
	 oulb80HA/3/z4Zrt3SZ5QCA7IhQroeXEo6ZsKEBUmBw7ibuS0LLTljrOmL+6S6cD9i0LR
	 Tb/p0MumjTeNAh3I7TrQk+NIWnJ/n2/SdmXKUqoUXrBSM2x0R8UYxH3P02S1UGIrCoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="NWp9S/bV";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A2D606A689
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 21:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A2D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NWp9S/bV
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12455707eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 13:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798581157; x=1799185957; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D3TqofE4RxMr5vkpZ/oQ5roFldWooDE8Udqco5lvpyU=;
        b=NWp9S/bVJg8pFQx0v7vKYrFz7WK2OfaZYXdacgALmr7fB4oN3FYXUJVbZgDWN4kvV5
         F/xOqSr6XGcFUgCmCmzlpYLNcQoDRyJus7mYIfJlRWG09UXzgiKGCEt8dqMvSGNb55RC
         aJJsB6HO3JLjkarjwz0NUsMtK/xicNkJb87FqvAhSkOb+ECVTgAN/B6SaHJBM9+gXgc8
         psxiL5DNKpM7Ovo0DQXLlxsih7gNYTQPZIZXwMk30PfA/gxOOej195HiAe4Q1toDKDjc
         KORMU0MLtuQDNpZGVJ40Irbx3IvPks+F5d9MTjGd7+J4jkbh9M4BWBJ8A/kFqBXNwsga
         LwPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581157; x=1799185957;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D3TqofE4RxMr5vkpZ/oQ5roFldWooDE8Udqco5lvpyU=;
        b=HuLuMUKdOrj2o+85am5E60m2nTSSOv2MxIBdJHaSCVdU4JXMQ+0DTAek8uDQVCF7aK
         6idb5ZmIQSwjubRH1CnZPvpKKNVMo8sfndHbFPIuQWjdWQNjOpd6vGkDY4bwAcRBqZ2s
         4Nrv90YgomdSpEe0VDAJeFuC9nVDpKCxzDG76hD5xMjykF/UOY/gheH42veUXAgcLPIg
         b2bgS+JNTeO2zELATmazN2c+h3DxUOyMC3TJEA9pDw9C418PqVF8IEDnbpA0WVQ2E/3+
         gv06A1JLautRKQe8p3MHxhQkckQ+K8TyopbjRjzsHoH4/xdeiWUEMruH3htiB8h6oIC3
         H66g==
X-Gm-Message-State: AB4q+uEaN9Aua+wkCsrNod/c8HwdwqJHzlnjrbGu98Y5DdUmBWvWyOOu
	QRwJNJr4zfhBHPKEtLLT48Ingj50Jgu0N02oxjYltSTUc50CqxXD6Enyry7beT1MaoBV+Tgm7OH
	ljYabPM27g5C5QdCQZoljLUz7kJRT4I9+AVSXbRNU3rmXjSIfIN87dbXBSXjgyWMKIoM7icOHFB
	Y2bpdJX6V9n3KHVFTxB9G7B02PMGeoNnv0QrDf03m7zfXmrfqTxZNaUw8gKAHy
X-Gm-Gg: AZFdTZdaCcJCOeoBhi28kh+MEEY8bmQLV4LeqDdtWd1EV8BHsbK3RWyfhkeA/k12DBO
	rnahJG5huw7/PvHhdznPuEO7JC3nfls5XqlNg5ix056qyJeDvEqAbKLcpepUkCW/EM/BlJHQ+MN
	80crRSMqOIbIADPHebFBz17n8a1HblquDlnK1lh6eU2ryWGnCe6tg1FjAsfxJjLpRGBOF6ktrCL
	2hclIU4QlyIExApApzBVTizm5cVA7nQiU3K/ol9Flir31dFM1yr4z4FUCgQRRwtXFaGKDg5N+na
	BU06gMYzNAO/ejYI+2bCp1kWmWOCQ2ohDw7oE1pKudinyzf7C8EWhrYLccEW0DOsHZtFNKeYH46
	9f1fXXp6RQ0lF/S+sXutVKx6Aj5SASGhLylQ3J/1JrxRwtMzpbTLmPcRL7t3aqZoDd5MkxPs97c
	GkFW8dZ60bl1bQIouYpA+CNsdVbn+oO/295jPOdHNxSz6IY4CfpEJlDoiD+xs4akvhQEX9j76oq
	X6/avXSzW8hPuV4Mw7oyRyOCmdgjZQXkigC0k9mEsZ1hy3dEyeuijGSxmKMUhoTPIkHnB6ZIf2P
	meDIXNxRFWiU+H9IsEr5oZHkieKYFTw1gTQ/A2Rb2LaeAeBBeenBq8ooA/GW7F5rf1LPkng=
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr39091373eec.2.1798581156591;
        Tue, 29 Dec 2026 13:52:36 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm74483505eec.16.2026.12.29.13.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:52:36 -0800 (PST)
Date: Tue, 29 Dec 2026 13:52:35 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 08/17] nvme: Implement cross-controller reset recovery
Message-ID: <20261229215235.GE1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-9-mkhalfella@purestorage.com>
 <sashiko-outbox-286864@kernel.org>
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
In-Reply-To: <sashiko-outbox-286864@kernel.org>

On Thu 2026-12-24 04:33:18 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] nvme: missing host NQN check in nvme_find_ctrl_ccr() defeats
>   fencing
> - [Medium] nvme: nvme_fence_ctrl() issues CCR without checking ictrl
>   ciu/cirn
> - [Medium] nvme: nvme_find_ctrl_ccr() skips lower-cntlid controllers on
>   retry
> - [Medium] nvme: TOCTOU race with quiesced admin_q hangs
>   nvme_issue_wait_ccr()
> - [Medium] nvme: nvme_fence_ctrl() abandons CCR when ccrl slots are
>   briefly full
> - [Medium] nvme: 32-bit overflow and truncation in CCR fencing timeout
>   calculations
> - [Low] nvme: zero kato bypasses CCR and double jiffies read in
>   nvme_fence_ctrl()
> --
> 
> commit c282457205aabf8ea391f820f267fcc11079e24d
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme: Implement cross-controller reset recovery
> 
> This commit adds core cross-controller reset (CCR) fencing support via
> nvme_fence_ctrl(), which locates a LIVE sibling controller in the same
> subsystem, submits a CCR admin command, and waits for completion within a
> KATO-derived timeout computed by nvme_fence_timeout_ms().
> 
> > diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> > index b613a8e1689d3..f6fa30c696f11 100644
> > --- a/drivers/nvme/host/core.c
> > +++ b/drivers/nvme/host/core.c
> > @@ -583,6 +583,157 @@ void nvme_cancel_admin_tagset(struct nvme_ctrl *ctrl)
> >  }
> >  EXPORT_SYMBOL_GPL(nvme_cancel_admin_tagset);
> >  
> > +static struct nvme_ctrl *nvme_find_ctrl_ccr(struct nvme_ctrl *ictrl,
> > +					    u32 min_cntlid)
> > +{
> > +	struct nvme_subsystem *subsys = ictrl->subsys;
> > +	struct nvme_ctrl *ctrl, *sctrl = NULL;
> > +	unsigned long flags;
> > +	int ccr_used;
> > +
> > +	mutex_lock(&nvme_subsystems_lock);
> > +	list_for_each_entry(ctrl, &subsys->ctrls, subsys_entry) {
> > +		if (ctrl->cntlid < min_cntlid)
> > +			continue;
> > +
> > +		spin_lock_irqsave(&ctrl->lock, flags);
> > +		if (nvme_ctrl_state(ctrl) != NVME_CTRL_LIVE) {
> > +			spin_unlock_irqrestore(&ctrl->lock, flags);
> > +			continue;
> > +		}
> 
> [Severity: High]
> Can nvme_find_ctrl_ccr() pick a source controller belonging to a different
> host NQN (or a non-Fabrics controller with opts == NULL)?
> 
> __nvme_find_get_subsystem() groups controllers into subsys->ctrls solely by
> subnqn, so controllers connected with distinct hostnqns share subsys->ctrls.
> On a host NQN mismatch, a TP8028 target such as nvmet_execute_cross_ctrl_reset()
> cannot match ictrl under sctrl->hostnqn and returns NVME_SC_SUCCESS with
> DW0 bit 0 set (Immediate Reset Successful) without resetting ictrl.
> nvme_issue_wait_ccr() then treats result & 0x01 as completed fencing and
> nvme_fence_ctrl() returns 0, skipping time-based recovery and allowing
> in-flight writes to be retried on another path while ictrl is still active,
> risking silent data corruption.
> 
> Checking that both controllers share the same host identity (for example
> ctrl->opts && ictrl->opts && ctrl->opts->host == ictrl->opts->host) would
> prevent cross-host CCR.

Yes, this can happen. I changed nvme_find_ctrl_ccr() to only pick a
source controller that has the same host as the impacted controller.
Non-fabrics controllers, where opts is NULL, are skipped too.

> 
> > +
> > +		ccr_used = atomic_inc_return(&ctrl->ccr_used);
> > +		if (ccr_used > ctrl->ccrl) {
> > +			atomic_dec(&ctrl->ccr_used);
> > +			spin_unlock_irqrestore(&ctrl->lock, flags);
> > +			continue;
> > +		}
> 
> [Severity: Medium]
> Should nvme_fence_ctrl() avoid abandoning CCR when all LIVE controllers
> momentarily have ccr_used >= ccrl?
> 
> Because nvme_find_ctrl_ccr() returns NULL both when no CCR-capable LIVE
> controller exists and when every eligible controller's ccrl slots are
> temporarily busy (for example during a simultaneous multi-path failure
> exceeding NVMF_CCR_LIMIT), nvme_fence_ctrl() immediately returns
> deadline - now.  Excess failing controllers then stall for the entire
> time-based recovery window instead of waiting briefly for an in-flight CCR
> slot to be released.

This is intended. CCR is best effort, and if no source controller has a
free CCR slot we fall back to time-based recovery, which is safe. I do
not think it is worth adding a wait and retry for this case.

> 
> > +
> > +		/*
> > +		 * We got a good candidate source controller that is locked and
> > +		 * LIVE. However, no guarantee ctrl will not be deleted after
> > +		 * ctrl->lock is released. Get a ref of both ctrl and admin_q
> > +		 * so they do not disappear until we are done with them.
> > +		 */
> > +		WARN_ON_ONCE(!blk_get_queue(ctrl->admin_q));
> > +		nvme_get_ctrl(ctrl);
> > +		spin_unlock_irqrestore(&ctrl->lock, flags);
> > +		sctrl = ctrl;
> > +		break;
> > +	}
> > +	mutex_unlock(&nvme_subsystems_lock);
> > +	return sctrl;
> > +}
> 
> [Severity: Medium]
> Does breaking on the first matching entry in subsys->ctrls cause retries to
> skip eligible controllers with smaller cntlids?
> 
> nvme_init_subsystem() appends controllers to subsys->ctrls in insertion
> order, and nvmf_connect_admin_queue() assigns ctrl->cntlid dynamically on
> connect and reconnect without reordering the list.  If CCR fails on a
> higher-cntlid controller that appears earlier in subsys->ctrls,
> nvme_fence_ctrl() advances min_cntlid to sctrl->cntlid + 1 and permanently
> skips any remaining controllers later in the list with smaller cntlids,
> forcing premature fallback to full time-based recovery.
> 
> Scanning the list for the eligible controller with the smallest
> ctrl->cntlid >= min_cntlid would visit every candidate.

Yes, this was raised on v7 [1]. A controller can only be missed after
CCR has already failed on another one, and in that case we fall back to
time-based recovery. I will address it in a follow-up patch.

[1] https://lore.kernel.org/all/20261118010740.GG1670230-mkhalfella@purestorage.com/

> 
> [ ... ]
> 
> > +	c.ccr.opcode = nvme_admin_cross_ctrl_reset;
> > +	c.ccr.ciu = ictrl->ciu;
> > +	c.ccr.icid = cpu_to_le16(ictrl->cntlid);
> > +	c.ccr.cirn = cpu_to_le64(ictrl->cirn);
> > +	ret = __nvme_submit_sync_cmd(sctrl->admin_q, &c, &res,
> > +				     NULL, 0, NVME_QID_ANY, 0);
> 
> [Severity: Medium]
> Can __nvme_submit_sync_cmd() hang indefinitely here if sctrl resets and
> quiesces sctrl->admin_q after nvme_find_ctrl_ccr() drops sctrl->lock?
> 
> CPU0                              CPU1
> nvme_find_ctrl_ccr()
>   spin_lock_irqsave(&sctrl->lock)
>   blk_get_queue(sctrl->admin_q)
>   nvme_get_ctrl(sctrl)
>   spin_unlock_irqrestore(&sctrl->lock)
>                                   nvme_reset_ctrl_work()
>                                     nvme_tcp_teardown_ctrl(sctrl, false)
>                                       nvme_quiesce_admin_queue(sctrl)
>                                     nvme_tcp_setup_ctrl() fails
>                                       /* admin_q stays quiesced */
> nvme_issue_wait_ccr()
>   __nvme_submit_sync_cmd(sctrl->admin_q, ...)
>     blk_execute_rq()
>       blk_mq_run_hw_queue()       /* skipped: queue quiesced */
>       blk_wait_io()               <-- blocks until unquiesced
> 
> A quiesced queue is neither frozen nor dying, so blk_execute_rq() inserts
> the request, blk_mq_run_hw_queue() skips dispatch so rq->timeout never
> starts, and blk_wait_io() sleeps uninterruptibly until admin_q is
> unquiesced (up to ctrl_loss_tmo, or indefinitely when ctrl_loss_tmo == -1).
> This bypasses the fence deadline and stalls failover for ictrl.

This race is not specific to CCR. Any admin command submitted while the
controller is being reset can end up waiting on a quiesced admin queue
until the controller reconnects or is deleted. The window here is
small, and the fix belongs in the transports reset path. I will not
address it in this patchset.

> 
> [ ... ]
> 
> > +	now = jiffies;
> > +	deadline = jiffies + msecs_to_jiffies(timeout);
> 
> [Severity: Low]
> Does ictrl->kato == 0 cause nvme_fence_ctrl() to skip CCR and report
> immediate fencing success?
> 
> If Keep Alive is disabled on an active controller via passthrough Set
> Features NVME_FEAT_KATO (nvme_update_keep_alive()), nvme_fence_timeout_ms()
> returns 0, so the while (time_before(now, deadline)) loop is skipped and
> nvme_fence_ctrl() returns 0 without attempting CCR.  Even if deadline were
> non-zero, nvme_issue_wait_ccr() computes tmo using
> secs_to_jiffies(ictrl->kato), which is 0 and causes
> wait_for_completion_timeout() to time out immediately.
> 
> Also, deriving deadline from a second jiffies read instead of
> now + msecs_to_jiffies(timeout) leaves a 1-jiffy inconsistency window if a
> timer tick lands between the two reads.

A KATO of 0 disables keep alive and is meant for debug. The fencing time
is derived from KATO, so there is nothing to base it on in this case.

Fixed the double jiffies read.

> 
> > +	while (time_before(now, deadline)) {
> > +		sctrl = nvme_find_ctrl_ccr(ictrl, min_cntlid);
> 
> [Severity: Medium]
> Should nvme_fence_ctrl() check that ictrl->ciu and ictrl->cirn are non-zero
> before issuing CCR?
> 
> In a mixed-capability subsystem where ictrl does not advertise TP8028 CCR
> (for example a passthru controller where nvmet_passthru_override_id_ctrl()
> clears ciu and cirn) while a sibling LIVE controller advertises ccrl > 0,
> nvme_issue_wait_ccr() submits a CCR command with ciu = 0 and cirn = 0.  A
> target such as nvmet_execute_cross_ctrl_reset() fails to match
> (cntlid, 0, 0) and returns Immediate Reset Successful (DW0 bit 0 = 1),
> causing nvme_fence_ctrl() to return 0 and skip time-based recovery while
> ictrl is still active on the target.

Yes, this can happen if the controllers in a subsystem do not all
support CCR. I changed nvme_fence_ctrl() to not attempt CCR if CIU or
CIRN of the impacted controller is 0.

> 
> > diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> > index e1619d41da282..a517041c88e71 100644
> > --- a/drivers/nvme/host/nvme.h
> > +++ b/drivers/nvme/host/nvme.h
> > @@ -1409,4 +1419,11 @@ static inline bool nvme_multi_css(struct nvme_ctrl *ctrl)
> >  	return (ctrl->ctrl_config & NVME_CC_CSS_MASK) == NVME_CC_CSS_CSI;
> >  }
> >  
> > +static inline unsigned long nvme_fence_timeout_ms(struct nvme_ctrl *ctrl)
> > +{
> > +	if (ctrl->ctratt & NVME_CTRL_ATTR_TBKAS)
> > +		return 3 * ctrl->kato * 1000;
> > +	return 2 * ctrl->kato * 1000;
> > +}
> > +
> >  #endif /* _NVME_H */
> 
> [Severity: Medium]
> Can the KATO multiplication here overflow 32-bit unsigned int arithmetic
> before widening to unsigned long?
> 
> ctrl->kato is an unsigned int that can be configured up to INT_MAX via
> keep_alive_tmo in nvmf_parse_options() (or up to DIV_ROUND_UP(U32_MAX, 1000)
> via NVME_FEAT_KATO in nvme_update_keep_alive()).  For kato >= 1,431,656
> with TBKAS (or >= 2,147,484 without TBKAS), the product wraps modulo 2^32
> to a small timeout, causing nvme_fence_ctrl() to return 0 prematurely and
> risking premature I/O retry and data corruption.
> 
> Even if this helper used 64-bit arithmetic, nvme_fence_ctrl() passes
> unsigned long timeout to msecs_to_jiffies(const unsigned int m), which
> truncates values above UINT_MAX and converts values with bit 31 set into
> MAX_JIFFY_OFFSET, stalling time-based recovery indefinitely.  Similarly,
> secs_to_jiffies(ictrl->kato) in nvme_issue_wait_ccr() multiplies
> ictrl->kato * HZ in 32-bit arithmetic before casting to unsigned long,
> overflowing at HZ=1000 for kato >= 4,294,968 and timing out
> wait_for_completion_timeout() early.

It takes a KATO of more than 16 days for this to overflow. That is not
a realistic value, so I will leave this as is.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=8
