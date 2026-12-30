Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666353;
	b=tYylMlzVB7151ctdBZGwmt0nC2Q/C5LgKZmhVMf2EA6BIhkYSBHr4HtIKIzSLCO+rezC
	 g7hLHWjYOJ5X7F+bxPU7Aep4fkaHhP+r7t+NZa25pyOH9jcfUqvpER9CfyyLG+AqUdI+s
	 NE6IPGOK2miMlIxA60e8f0EHO9/k5q0SMai41dzMePZ5gDa5WEJQJm2jbh1l0j1IDkM1b
	 FQkIurWXnMSJ4yHokWHZwA0CBJHFE/2EYYTSJ9BK+V5sB+zjHCdqo+lK5mP1GWgWB/y0b
	 0XIg0s0ZWskDRStVwaIeYWyHjb5/9hXl+uxFwD5Rc9kqc5Oqu6Opw0MelnbiFDglqXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=sXVBoQyRR6gpIKwk45Zg+0dn237ttnUnhS1QseiuCmU=;
	b=Gw8emiI+UY4ecK2iuicZw+eVkt8jrgx/4M0o1kInjvYwa4d46dQVCZOlBYzx7oocG4cD
	 nM9VPTMYoF9AYZkF2f9gW1ndoOI70SB9DH9JiGAbZH+ajhdoqWt/T4MAUAqylEieQ/7C7
	 A012WNnCOQBdVUzQhsukw5/jEtiFnKEQlrhjoGDROEVvXPOEUr0U28a8fHGf7CPICjCS4
	 X188V2Z60uf/+wCQRh7DS38myqrLwqiF/aGlNeam5PO0glzjCurC72+bUx9+apTdkQT7r
	 L+xWvgFMmxBvY0eRwdDhK+vjweVwFyvzMu45JCL6RpdrX59wILUMpqF1Nav+gBPct8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=YPx5V5ao;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641D5606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 21:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=YPx5V5ao
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so8995336eec.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 13:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798666351; x=1799271151; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sXVBoQyRR6gpIKwk45Zg+0dn237ttnUnhS1QseiuCmU=;
        b=YPx5V5aooGRbv9u+jEcdLH5q+/SQv/Ii5/TJ9hFP0rhYpvGTtd/nWJK76dQik7LaOM
         ER8vkn2cC2qQoRGb0n1T+jt1Bz3IDS1AmlaC3jHGbq/Kstaufg/6p8i0PS0RKdjkerg8
         dB36PgZ8LYB0t7jNM27jKFpZ4ASqq+nyuaDbftVL5zBbbJHIuXf3Uk01q0FuI35fbvV0
         U7HgShJndihmGqRHOB3uT6uaEoQmT7UTfOmXM51tC9O4N6M2ZtbDX7HxkCCsSC9enEIO
         b0H5sIGJomAOjQ6SWroto3nxcei2ih7YU3zPRdkXj5vhp/2M+fAyUUZWSlJBwYDve3At
         xCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666351; x=1799271151;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sXVBoQyRR6gpIKwk45Zg+0dn237ttnUnhS1QseiuCmU=;
        b=i0XJo23/xf1BR/+GGaiu71ub3/8cVdbJl06PRx9L4HqiJ3mU2pyN7djvoo39t5tSKO
         d5N7fxIm0jOJg6emSSR7BEVb+5Z1/ttoF+LI9wCaA6iXX0udGyosuI1rsqll+aN03jq5
         tukdmN7Ht/d24+A/Oe07qIs7fTEcA8L90aN0LZKjVhmd4INF1erzb82714fYPl3q78ze
         0P7rPHocvgDfsLzP92D6KFPB1FPkC25GfcRrVWBe3ZTQeSVxpfaJna/TxvvFl1mjDOje
         Tv3set/uzvrmUkZWWfReo1fopc6P2uGKVgtmlfAIvjj0vdv2iLdfBSTaxs6dFIvPbzdh
         EoMQ==
X-Gm-Message-State: AB4q+uE+PmBRGu1oJ9r9vdsyLVS6ttvubxlAjuTNgV+GeI2Zx6p1nn45
	RyhxxwKUl8+REklUtZg2HIZVkVkkkfsg42UOwgxw96L44BgsF+7A9LxUv06hIlwaUoEJ484xg06
	rux9FLAUv7/bhZqKDXerXLIOeJ6IBOZsgilkX9rQuZ8GnY3qfkhRXBItqquikKmYIuV6U6csMs/
	iMWm5Bp/Z6+uvboYiIfq3TsHFpN2bfMTX2roRRzGq4q/qa6kzuH7iMKMro+cJj
X-Gm-Gg: AZFdTZewnAlHkHu29ZdAVyyo+H2mcKp2GXgw+ixs/dbjYWsazTq75AxIOUpw6689yJb
	sp5RYsEJVeArD0f4H7mf79uCiNtKLsRG2I4WBu7ieO5BVof4VI45oF2c+kzRnkc26Xj20fM/9tq
	eJKrEgV546UXxiBK5rk8Kt6OzzXLtwFFjByx2MBLyzWDtILgDPMa53S9WoYSj1WuHxaigs0Wyk/
	JHmGrbta9ShmF2JsVRtHA/I343iOZbW6kTa2S/b11hbtPEhVGEh1imb7X8T1z5amAodx/Td9527
	i3vPIAMmxHgRm2B3kM+s7vGfIa32O0Bp7K/h4OMIPqc2PQ2qaDdiE38LuA/rf4a8Sr4f97Q3mB+
	AT9Ro4hlWnd2prpx75/lPdK3/zRsi7X8o2iVVp4zwijLVWApYAP1O3RoYuKsb+YIGBWhn5nvRFO
	TOFKJ8ee6zW2Bb0n5EMsf/jH0QFJMMcpEvR1K6m2dXAcLfwiFcM6kWySyUzsFILT6K2PQi4OxIS
	ahlMqsH1KMEgpdPOccIFQhYqslyB5TNq39OTOzwO98QCCqfsjSN8WRdrDjU6QlG5oQy+JPLFuhV
	D8BN2QyR/qWnUg/m7FCGo7hqoBi3UsKcrYvlXiMHrQ/GxlWJ6eY4xc2jlxmL0ghRqeeI9pKW/k1
	PTF8ZN5D2eURgStIh
X-Received: by 2002:a05:7300:4349:b0:386:636f:c25e with SMTP id 5a478bee46e88-38b278ce674mr36533760eec.12.1798666350731;
        Wed, 30 Dec 2026 13:32:30 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d267a474csm64267477eec.22.2026.12.30.13.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:32:30 -0800 (PST)
Date: Wed, 30 Dec 2026 13:32:29 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 14/17] nvme-fc: Use CCR to recover controller that
 hits an error
Message-ID: <20261230213229.GK1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-15-mkhalfella@purestorage.com>
 <sashiko-outbox-286870@kernel.org>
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
In-Reply-To: <sashiko-outbox-286870@kernel.org>

On Thu 2026-12-24 04:41:02 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] nvme-fc: nvme_fc_fencing_work() runs CCR on already-deleting
>   controller
> - [Medium] nvme-fc: race between fencing_work and deletion causes tagset
>   and ctrl UAF
> - [Medium] nvme-fc: nvmf_subsystem_reset() wedges controller in
>   RESETTING after fence
> - [Medium] nvme-fc: flush_work() on ioerr_work from reset_work recurses
>   on nvme_reset_wq
> - [Medium] nvme-fc: queueing nvme_fc_fencing_work() on nvme_wq risks CCR
>   stall
> - [Medium] nvme-fc: missing fencing_work cancellation in
>   nvme_fc_init_ctrl() error path
> --
> 
> commit 66e630043a37a6424c5e697ad53a509bd878df35
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: Use CCR to recover controller that hits an error
> 
> This commit switches nvme-fc error recovery to move a live controller to
> NVME_CTRL_FENCING and run ctrl->fencing_work to tear down the association
> and attempt Cross-Controller Reset (CCR) before transitioning to
> NVME_CTRL_RESETTING.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 002a0f8d46a68..dba0dbb062c9d 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> 
> [ ... ]
> 
> > @@ -1873,6 +1874,33 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
> >  	}
> >  }
> >  
> > +static void nvme_fc_fencing_work(struct work_struct *work)
> > +{
> > +	struct nvme_fc_ctrl *fc_ctrl =
> > +			container_of(work, struct nvme_fc_ctrl, fencing_work);
> > +	struct nvme_ctrl *ctrl = &fc_ctrl->ctrl;
> > +	unsigned long rem;
> > +
> > +	/*
> > +	 * Tear down the association before fencing starts. Fencing can take
> > +	 * a long time and the LLDD can't finish unregistering the
> > +	 * remoteport/localport until all associations on it are gone.
> > +	 * Inflight requests are held and only completed once fencing has
> > +	 * finished.
> > +	 */
> > +	nvme_stop_keep_alive(ctrl);
> > +	cancel_work_sync(&ctrl->async_event_work);
> > +	nvme_fc_delete_association(fc_ctrl);
> > +
> > +	rem = nvme_fence_ctrl(ctrl);
> 
> [Severity: Medium]
> Can nvme_fc_fencing_work() run CCR on a controller that is already being
> deleted?
> 
> nvme_change_ctrl_state() allows NVME_CTRL_FENCING -> NVME_CTRL_DELETING, so
> a concurrent nvme_delete_ctrl() can transition the controller before or
> while nvme_fc_fencing_work() is blocked in nvme_fc_delete_association().
> Unlike nvme_tcp_fencing_work() and nvme_rdma_fencing_work(), this function
> does not check whether nvme_ctrl_state(ctrl) is still NVME_CTRL_FENCING
> before calling nvme_fence_ctrl(), which stalls controller deletion in
> nvme_fc_stop_ctrl() -> flush_work(&fencing_work) for up to
> nvme_fence_timeout_ms().

The check would not change much. If delete starts right after it, the
fence still runs and delete waits for it in ->stop_ctrl. This is intended,
and the wait is bounded by nvme_fence_timeout_ms(). I will leave this as
is.

> 
> > +	if (rem)
> > +		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> > +
> > +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> > +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> > +		queue_work(nvme_reset_wq, &fc_ctrl->ioerr_work);
> > +}
> 
> [Severity: Medium]
> Can a concurrent nvmf_subsystem_reset() wedge the controller in
> NVME_CTRL_RESETTING here?
> 
> nvme_fc_delete_association() has already torn down queue 0 and cleared
> NVME_FC_Q_LIVE before NVME_CTRL_FENCED wakes ctrl->state_wq:
> 
> CPU0 (nvme_fc_fencing_work)       CPU1 (nvmf_subsystem_reset)
> nvme_fc_delete_association()
>   nvme_fc_free_queue(&queues[0])
>                                   nvme_wait_reset()
> nvme_change_ctrl_state(FENCED)
>   wake_up_all(&ctrl->state_wq)
>                                   nvme_change_ctrl_state(RESETTING)
> nvme_change_ctrl_state(RESETTING)
>   /* fails, skips ioerr_work */
>                                   reg_write32(NVME_REG_NSSR)
>                                     /* fails on dead admin queue */
>                                   return ret;  <-- stuck in RESETTING
> 
> Because nvmf_subsystem_reset() returns on the reg_write32() error without
> calling nvme_try_sched_reset(), neither ioerr_work nor reset_work is
> scheduled, leaving the controller stuck in NVME_CTRL_RESETTING until
> manually deleted.

This is a pre-existing issue in nvmf_subsystem_reset(), it is not specific
to fencing or nvme-fc. If reg_write32() fails it returns without
scheduling a reset and leaves the controller in RESETTING. The same can
happen today on a LIVE controller. It should be fixed there, in a separate
patch.

> 
> [ ... ]
> 
> > @@ -1918,16 +1946,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
> >  EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> >  
> >  /*
> > - * Start recovery only if this caller can claim it with a state change.
> > + * Start recovery only if this caller can claim it by moving the controller
> > + * from LIVE to FENCING.
> >   */
> >  static void
> >  nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> >  {
> > -	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> > -		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
> > -			 ctrl->cnum, errmsg);
> > -		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > -	}
> > +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
> > +		return;
> > +
> > +	dev_warn(ctrl->ctrl.device,
> > +		 "NVME-FC{%d}: starting controller fencing %s\n",
> > +		 ctrl->cnum, errmsg);
> > +	queue_work(nvme_wq, &ctrl->fencing_work);
> >  }
> 
> [Severity: Medium]
> Can queueing fencing_work on nvme_wq starve CCR completions and other
> controller work?
> 
> nvme_fc_fencing_work() sleeps in nvme_fence_ctrl() -> nvme_issue_wait_ccr()
> waiting for ccr.complete, which is only signaled by nvme_ccr_work() queued
> on the same nvme_wq by nvme_handle_aen_notice().  Under memory pressure
> when nvme_wq falls back to its single WQ_MEM_RECLAIM rescuer, or when
> nvme_wq is saturated during a fabric outage, fencing_work blocks the worker
> needed to run ccr_work, causing CCR to time out while stalling ka_work,
> ana_work, and connect_work for healthy controllers.  Queueing fencing_work
> on a dedicated workqueue would avoid this dependency.

rdma and tcp do the same. fencing_work sleeps while it waits for CCR, so
the workqueue runs ccr_work on another worker. This can only be a problem
under memory pressure, when no new worker can be created and the rescuer
is used. Even then the wait is bounded by nvme_fence_timeout_ms(). CCR
times out and recovery continues as if CCR had failed, so this is not a
deadlock. I will leave this as is.

> 
> [ ... ]
> 
> > @@ -2439,6 +2470,7 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
> >  static void
> >  nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
> >  {
> > +	flush_work(&to_fc_ctrl(nctrl)->fencing_work);
> 
> [Severity: Medium]
> Can fencing_work race with controller deletion and cause a use-after-free
> on ctrl or its tagsets?
> 
> nvme_fc_start_ioerr_recovery() releases ctrl->ctrl.lock after moving to
> NVME_CTRL_FENCING, calls dev_warn(), and then calls queue_work() without
> pinning ctrl.  Unlike nvme_tcp_delete_ctrl() and nvme_rdma_delete_ctrl(),
> nvme_fc_delete_ctrl() cancels ioerr_work but never cancels or disables
> fencing_work:
> 
> CPU0 (nvme_fc_ls_disconnect_assoc) CPU1 (nvme_do_delete_ctrl)
> nvme_fc_start_ioerr_recovery()
>   nvme_change_ctrl_state(FENCING)
>                                    nvme_change_ctrl_state(DELETING)
>                                    nvme_fc_stop_ctrl()
>                                      flush_work(&fencing_work)
>                                    nvme_fc_delete_ctrl()
>                                      nvme_fc_delete_association()
>                                      cancel_work_sync(&ioerr_work)
>                                      nvme_remove_io_tag_set()
>                                    nvme_uninit_ctrl()
>   queue_work(nvme_wq,
>              &ctrl->fencing_work)
> nvme_fc_ctrl_put(ctrl)
>   nvme_fc_ctrl_free()
>     kfree(ctrl)
> nvme_fc_fencing_work()             <-- use-after-free on ctrl
> 
> Even if fencing_work starts before nvme_fc_delete_ctrl(), if it clears
> ASSOC_ACTIVE first, nvme_fc_delete_ctrl()'s nvme_fc_delete_association()
> returns immediately and destroys tag_set and admin_tag_set while
> fencing_work is still aborting requests on them.  Calling
> disable_work_sync(&ctrl->fencing_work) in nvme_fc_delete_ctrl() before
> removing tagsets would close both races.
> 
> >  	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
> >  	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
> >  }

--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -3485,6 +3485,7 @@ nvme_fc_delete_ctrl(struct nvme_ctrl *nctrl)
         * waiting for io to terminate
         */
        nvme_fc_delete_association(ctrl);
+       disable_work_sync(&ctrl->fencing_work);
        cancel_work_sync(&ctrl->ioerr_work);

        if (ctrl->ctrl.tagset)

Right. nvme_fc_delete_ctrl() now calls disable_work_sync() on fencing_work
after nvme_fc_delete_association() and before the tagsets are removed. This
waits for a running fencing_work, and one that is queued late does not run.

> 
> [Severity: Medium]
> Can flush_work() on ioerr_work here trigger lockdep recursion or a rescuer
> deadlock on nvme_reset_wq?
> 
> nvme_fc_reset_ctrl_work() runs on nvme_reset_wq (allocated with
> WQ_MEM_RECLAIM) and calls nvme_stop_ctrl() -> nvme_fc_stop_ctrl() ->
> flush_work(&ioerr_work).  Since nvme_fc_fencing_work() also queues
> ioerr_work on nvme_reset_wq, if ioerr_work queues connect_work, the
> controller reconnects to NVME_CTRL_LIVE, and nvme_fc_reset_ctrl_work() runs
> before ioerr_work finishes returning, start_flush_work() recursively
> acquires nvme_reset_wq->lockdep_map and can deadlock if nvme_reset_wq falls
> back to its rescuer thread.

Same as the comment on patch 13. Right, lockdep can warn here, and rdma and
tcp have the same issue today with err_work.

It is not a real deadlock, also with the rescuer. Reset can only start
after ioerr_work has queued connect_work and the controller is LIVE again.
At that point ioerr_work is already running on its own worker and is about
to return, so it does not wait for reset_work or for another worker. If
this needs to be fixed, it should be fixed for all three transports in a
separate patch. I will leave this as is.

> 
> [ ... ]
> 
> > @@ -3530,6 +3566,7 @@ nvme_fc_alloc_ctrl(struct device *dev, struct nvmf_ctrl_options *opts,
> >  
> >  	INIT_WORK(&ctrl->ctrl.reset_work, nvme_fc_reset_ctrl_work);
> >  	INIT_DELAYED_WORK(&ctrl->connect_work, nvme_fc_connect_ctrl_work);
> > +	INIT_WORK(&ctrl->fencing_work, nvme_fc_fencing_work);
> >  	INIT_WORK(&ctrl->ioerr_work, nvme_fc_ctrl_ioerr_work);
> >  	spin_lock_init(&ctrl->lock);
> 
> [Severity: Medium]
> Does the fail_ctrl error path in nvme_fc_init_ctrl() also need to cancel
> ctrl->fencing_work?
> 
> nvme_fc_init_ctrl() exposes the controller via nvme_add_ctrl() and adds it
> to rport->ctrl_list before moving to NVME_CTRL_CONNECTING and queueing
> connect_work.  If a concurrent sysfs reset_controller brings the controller
> to NVME_CTRL_LIVE and an error queues ctrl->fencing_work before
> nvme_fc_init_ctrl() jumps to fail_unlist -> fail_ctrl, fail_ctrl cancels
> ioerr_work, reset_work, and connect_work but not fencing_work, freeing ctrl
> via nvme_uninit_ctrl() and nvme_put_ctrl() while fencing_work is still
> queued or running on nvme_wq (use-after-free).

Right. This needs a sysfs reset while the controller is still being created,
so it is very unlikely. I added a flush of fencing_work to the fail_ctrl
path, before the other works are cancelled.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=14
