Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575236;
	b=xjY9xcZ4bq61ZFxgfe5kHXk8igKe7FIxQOZh9HSLqN9C37s5a1pq+3jBCafzvm1jXLDc
	 g6qL5i3h5TGIyWjHbnKKeiGKm0i7rvPi/bOraieZMcoIxicWJmGU/rrJiRoWbrV760VUm
	 Ljv85JXWY7nnQFmtp3iPxM1GS6hT8oCvT4LYLfLw6g2AvamaN6DYFRn7lyz8WVOszDlif
	 GEBgI1znsxlBZcclVnCw4QZLgOvcoTz+lP4oLJK3YXhaa6YT5s6YBQFwC6CgjRVtA+CnX
	 pc84mRZmecASzHKgmivLFSwKkhgK7VqaBbYY4WDqc0AMG2cuABBU/DpyHb3pjGKZNvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ej0yYb65/VuruJYXE7LlmfRHPDKvEUfYZQxiqaCwRxo=;
	b=pEgq5IYe1JEb2VfxICm/0CLhxOfB0fsxUGUdJQHoyJjKxGdfBnPDFyCM+BWlByDSxa0S
	 O8xZL/OxTSbJxfflE66DgBPgCymaS8Tnw+D2kYyIprWTZupdntZZUdtDpOON9ZvuKxlre
	 768K51N27Z0P6bHGyuRt3hyrGBgbnFsQuxhyfqr1bGh5jsqIzkaZMTBXqTX846bzZ0rQQ
	 f98Nu5+CO5q3ShIhuIAQCXuEAD5ImmN7KyYsyC+bQvs/ANqRpezc8CCy0JLuFL2cpCNzj
	 PTBotGo9Y/bxPtg3HXo6vHt7jVQM3cAF8IzlnjmLE7OWTz7jwXq/hLqBn9z09PlcNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=L5ppAFzZ;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA70D606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 20:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA70D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=L5ppAFzZ
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so609149c88.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 12:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798575235; x=1799180035; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ej0yYb65/VuruJYXE7LlmfRHPDKvEUfYZQxiqaCwRxo=;
        b=L5ppAFzZ0kkZeswgC1rwfw5evowzL2G+ph/OxXpaGJvR0qylxyxCGaEhjxsOWv0azj
         5w9nZzO5vgmUD2Mut2pkZM0gmcRJfr4f4Q9ko/Yp5Slf4q1QW6h5xw6gXUHvCdzb65H6
         zvAs+p4CmlYqjaBstv22kLp9rB2p6uWJHz/Ey3vN1UbSfXslyxtzeCXXtFUWDjpg567I
         kK813nIdYdaCg5ESGD/K+qFa0K0fxRoGL10whuuIdi6IMvpModDbXYoevgxjffkvPvt+
         Of1LIzZTEV3APv6vRCTTbs0H2r1ywnzyj8L+pmhOv7fVdGdvAZjN+9ZnFv/H3T212jFP
         zHQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575235; x=1799180035;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ej0yYb65/VuruJYXE7LlmfRHPDKvEUfYZQxiqaCwRxo=;
        b=jITx5mARHw2pXAHTelVfm1JEkP7djqP/mW4twjoehlSbKpmuc9nB1VRZEFgJGXD14K
         /xmdf3+rtd4UyMrGWCyVbrEfmgBsf8xkZO36Im2+2mZOJonEXJ8ofej/1TPRlXWzk+7w
         P6z4jsyLuv4kgWUo82eFL14kUFtr/F8zsBAK9oPBr4m9hSzpCeJK/1sLYJ4N6TEUi8Za
         Ozl3bj2vxXSdo8LUIOvYPjEp0+EmnQkLWtoyS0n45FtAn9ndKH6BbavgnnrD1JLShAao
         4HMv8K5xeFyyPjTZoPntJilPypBowB6TLmGEIWHNudmongHfDPLcqLD0YtYfgydYKX7D
         Oxyg==
X-Gm-Message-State: AB4q+uHPmnu00vsG4iP6LgGwgwFHIzaoFoTdX12fwApmnUrKOf8b+brV
	OYNTGbU8aM0PcreSd4K//0vmQ+/rRWlRHCKg6TXdDkULvNgc6J/o6lTfpS6QCtIpLjT8rlU4Jgi
	5Jpgcy8trkrhI0jaDWggp3CCh40aOhqt40APK0AIwjH8UW8e0CfxwTp9/VjkVCfNnAE05Fi0iA8
	G+tGYdLxanp+WwmLmqu9Z6JAxh8lDwoYGERYm/j12OF2YhS9X2267snzkiUseG
X-Gm-Gg: AZFdTZfLD4U0A4x+pNBzKFsewIExuL0up1zHpRuf2cY1Sfa25odkhT+N+oEzbpCHX6l
	M/voOJBIVALSnTCSBAHpffX5DYqBezhxA/W6C0/IGLWx3cim07kc+XEXzc30dDjoLcz/h/v7dcY
	gcs33jyQT7NtQ0uvPPnsqwSM+rlvjr2QlFTezssevWPVFpaF2cO7cxg3AnFwcWqeCDY6Y8rRAyH
	ulnHxpJ8Un2GlO55kD/TJBuTtzGQAWgbFCY/ewAYq9eN2inzBFos2THfo0WK5fCslKcZyJ8RH+G
	lv+FSqd26xMe4UBaoIQdQl6JTU1qj6uDafNidfygbSMPzM5otpJIcc56IfYlOpLGG6uArd5BQKI
	8H5EcRCm/cS/lLc9j7kdRprtiTp8qdx3jhLM2puRdVRQm5gGiepjktfPrtnMNjGAOYH2uKHu5KZ
	DASxmjSI1pbL71iaCfTJgzpDNBu8E8R4tLI/IngAAQwkOPZPL72+uZWN7kyRXnaDkPUwgHX56H7
	bPy9f6fWv8j0ZEkP/IwaksNYyeNk7OpY2HBIlvUBu1Nqjy/mCkSOdS8CWGV7dLO7L19FF3Z1qqx
	n1Ai0ezzTL2/x0UBPlV7f+UsE0p34x+J+A8ok8MT7DreqDc9G1FK2gVq0uohaIj8eZ5l6vMm
X-Received: by 2002:a05:701a:8152:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1c9b373832dmr23274910c88.2.1798575234499;
        Tue, 29 Dec 2026 12:13:54 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c160189a4csm91528182c88.13.2026.12.29.12.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:13:54 -0800 (PST)
Date: Tue, 29 Dec 2026 12:13:53 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 07/17] nvme: Introduce FENCING and FENCED controller
 states
Message-ID: <20261229201353.GD1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-8-mkhalfella@purestorage.com>
 <sashiko-outbox-286863@kernel.org>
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
In-Reply-To: <sashiko-outbox-286863@kernel.org>

On Thu 2026-12-24 04:33:02 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] nvme: failfast_work re-armed after fencing expiry and cleared
>   on reset
> - [Medium] nvme: FENCING to FENCED wakeup lets nvme_wait_reset() wedge
>   controller
> - [Medium] nvme: unlocked nvme_start_failfast_work() on FENCING races
>   with delete
> - [Medium] nvme: unlocked nvme_stop_failfast_work() cancels new fencing
>   timer
> - [Medium] nvme: deleting from FENCING re-enables live queues in
>   nvme_check_ready()
> --
> 
> commit 8eded73de814fd74a4c29a66bfa02c19c46356f4
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme: Introduce FENCING and FENCED controller states
> 
> This commit adds NVME_CTRL_FENCING and NVME_CTRL_FENCED to the NVMe
> controller state machine, updates failfast timer handling and readiness
> checks for these states, and exposes them through the sysfs state
> attribute.
> 
> > diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> > index 01f11d2ff1426..b613a8e1689d3 100644
> > --- a/drivers/nvme/host/core.c
> > +++ b/drivers/nvme/host/core.c
> 
> [ ... ]
> 
> > @@ -596,10 +603,29 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
> >  			break;
> >  		}
> >  		break;
> > +	case NVME_CTRL_FENCING:
> > +		switch (old_state) {
> > +		case NVME_CTRL_LIVE:
> > +			changed = true;
> > +			fallthrough;
> > +		default:
> > +			break;
> > +		}
> > +		break;
> > +	case NVME_CTRL_FENCED:
> > +		switch (old_state) {
> > +		case NVME_CTRL_FENCING:
> > +			changed = true;
> > +			fallthrough;
> > +		default:
> > +			break;
> > +		}
> > +		break;
> >  	case NVME_CTRL_RESETTING:
> >  		switch (old_state) {
> >  		case NVME_CTRL_NEW:
> >  		case NVME_CTRL_LIVE:
> > +		case NVME_CTRL_FENCED:
> >  			changed = true;
> >  			atomic_long_inc(&ctrl->nr_reset);
> >  			fallthrough;
> 
> [Severity: Medium]
> Can nvme_wait_reset() steal the NVME_CTRL_FENCED to NVME_CTRL_RESETTING
> transition from the fencing completion handler and wedge the controller?
> 
> Because nvme_change_ctrl_state() calls wake_up_all(&ctrl->state_wq) on
> NVME_CTRL_FENCING to NVME_CTRL_FENCED, a waiter in nvmf_subsystem_reset()
> wakes up immediately and races with the fencing handler:
> 
> CPU0                              CPU1
> fencing completion work           nvmf_subsystem_reset()
>   ...                               nvme_wait_reset()
>                                       wait_event(&ctrl->state_wq, ...)
>   nvme_change_ctrl_state(FENCED)
>     wake_up_all(&ctrl->state_wq)
>                                       nvme_change_ctrl_state(RESETTING)
>                                         -> succeeds
>   nvme_change_ctrl_state(RESETTING)
>     -> fails, skips error recovery
>                                     reg_write32(NVME_REG_NSSR)
>                                       -> fails, returns without
>                                          nvme_try_sched_reset()  <-- wedged
> 
> When reg_write32() fails on the broken or fenced controller,
> nvmf_subsystem_reset() returns the error without scheduling
> ctrl->reset_work, leaving the controller permanently stuck in
> NVME_CTRL_RESETTING until manually deleted.  A concurrent nvme_reset_ctrl()
> can also steal NVME_CTRL_FENCED to NVME_CTRL_RESETTING and queue
> ctrl->reset_work instead of transport error recovery.

This was raised on v7 [1]. nvmf_subsystem_reset() leaving the
controller in RESETTING after a failed NSSR write is a pre-existing
issue, not specific to FENCED. If nvme_reset_ctrl() wins instead, the
fence is already over, so it does not matter which path resets the
controller.

[1] https://lore.kernel.org/all/20261118022945.GI1670230-mkhalfella@purestorage.com/

> 
> > @@ -622,6 +648,8 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
> >  		case NVME_CTRL_LIVE:
> >  		case NVME_CTRL_RESETTING:
> >  		case NVME_CTRL_CONNECTING:
> > +		case NVME_CTRL_FENCING:
> > +		case NVME_CTRL_FENCED:
> >  			changed = true;
> >  			fallthrough;
> >  		default:
> 
> [Severity: Medium]
> Does allowing NVME_CTRL_FENCING and NVME_CTRL_FENCED to transition directly
> to NVME_CTRL_DELETING re-enable I/O dispatch to a broken controller while
> nvme_stop_ctrl() waits for fencing to finish?
> 
> While fencing, TCP and RDMA leave transport queues marked live and rely on
> __nvme_check_ready() returning false and nvme_path_get_state() returning
> NVME_PATH_DISABLED_CTRL_DOWN to keep new requests off the controller.  Once
> nvme_delete_ctrl() transitions the controller to NVME_CTRL_DELETING,
> nvme_do_delete_ctrl() blocks in nvme_stop_ctrl() flushing fencing work
> before nvme_remove_namespaces() sets NVME_CTRL_DELETING_NOIO and
> ops->delete_ctrl() stops the queues.
> 
> Throughout that multi-second wait, nvme_path_get_state() treats
> NVME_CTRL_DELETING as NVME_PATH_ENABLED and nvme_check_ready() returns
> queue_live (true) for fabrics controllers, routing multipath and
> non-multipath I/O back onto the broken controller while it is still being
> fenced.
> 
> > @@ -664,8 +692,9 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
> >  		if (old_state == NVME_CTRL_CONNECTING)
> >  			nvme_stop_failfast_work(ctrl);
> >  		nvme_kick_requeue_lists(ctrl);

This was raised on v7 [1]. I/O in DELETING was allowed by commit
ecca390e8056 ("nvme: fix deadlock in disconnect during scan_work
and/or ana_work"). Deleting a controller while fencing is a known
limitation described in the cover letter.

[1] https://lore.kernel.org/all/20261118005710.GF1670230-mkhalfella@purestorage.com/

> 
> [Severity: Medium]
> Can nvme_stop_failfast_work() race with an immediate NVME_CTRL_LIVE to
> NVME_CTRL_FENCING transition and cancel the new fencing timer?
> 
> During reconnect (for example in nvme_tcp_setup_ctrl()), transport queues
> and error callbacks are already live before nvme_change_ctrl_state() is
> called for NVME_CTRL_LIVE:
> 
> CPU0                              CPU1
> nvme_tcp_setup_ctrl()
>   nvme_change_ctrl_state(LIVE)
>     WRITE_ONCE(state, LIVE)
>     spin_unlock(&ctrl->lock)
>                                   transport error callback
>                                     nvme_change_ctrl_state(FENCING)
>                                       WRITE_ONCE(state, FENCING)
>                                       nvme_start_failfast_work()
>   nvme_stop_failfast_work()  <-- cancels new fencing timer
> 
> Because ctrl->lock is dropped before nvme_stop_failfast_work(), CPU0 can
> cancel ctrl->failfast_work and clear NVME_CTRL_FAILFAST_EXPIRED while the
> controller is already in NVME_CTRL_FENCING, defeating fast_io_fail_tmo for
> the entire fencing and reset window until NVME_CTRL_CONNECTING starts a
> fresh timeout.
> 
> > -	} else if (new_state == NVME_CTRL_CONNECTING &&
> > -		old_state == NVME_CTRL_RESETTING) {
> > +	} else if (new_state == NVME_CTRL_FENCING ||
> > +		   (new_state == NVME_CTRL_CONNECTING &&
> > +		    old_state == NVME_CTRL_RESETTING)) {
> >  		nvme_start_failfast_work(ctrl);
> >  	}
> 


Yes, this can happen. I moved the failfast changes to a separate patch,
and nvme_change_ctrl_state() now stops the timer before the controller
goes LIVE. FENCING can only be entered from LIVE, so the stop can not
cancel the timer started for the new fence.

> [Severity: Medium]
> Will nvme_start_failfast_work() re-arm ctrl->failfast_work on
> NVME_CTRL_RESETTING to NVME_CTRL_CONNECTING even after failfast already
> expired during fencing?
> 
> Because nvme_failfast_work() now expires in NVME_CTRL_FENCING,
> NVME_CTRL_FENCED, and NVME_CTRL_RESETTING, a fence longer than
> fast_io_fail_tmo sets NVME_CTRL_FAILFAST_EXPIRED, logs "failfast expired",
> and kicks requeue lists.  When transport error recovery later moves
> NVME_CTRL_RESETTING to NVME_CTRL_CONNECTING, nvme_start_failfast_work()
> schedules a second full timeout without checking NVME_CTRL_FAILFAST_EXPIRED,
> causing a duplicate timer wakeup, log message, and nvme_kick_requeue_lists()
> walk.
> 
> In addition, if ctrl->reset_work runs from NVME_CTRL_FENCED to
> NVME_CTRL_RESETTING, nvme_stop_ctrl() calls nvme_stop_failfast_work() and
> clears NVME_CTRL_FAILFAST_EXPIRED, reverting already-expired failfast state
> back to queueing before NVME_CTRL_CONNECTING starts a fresh timeout.  Also,
> the commit message says teardown counted towards fast_io_fail_tmo when going
> straight to NVME_CTRL_RESETTING, whereas direct NVME_CTRL_LIVE to
> NVME_CTRL_RESETTING transitions never started ctrl->failfast_work.

Yes. I changed nvme_start_failfast_work() to not start the timer again
if it has already expired, and fixed the commit message.

If a reset wins the race in FENCED, it still clears the expired flag
and starts a new timeout. FENCED is short-lived, so I will leave that
as is.

> 
> [Severity: Medium]
> Can calling nvme_start_failfast_work() after releasing ctrl->lock on
> NVME_CTRL_FENCING cause a use-after-free of struct nvme_ctrl if the
> controller is deleted concurrently?
> 
> CPU0                              CPU1
> nvme_change_ctrl_state(FENCING)
>   WRITE_ONCE(state, FENCING)
>   spin_unlock(&ctrl->lock)
>                                   nvme_delete_ctrl()
>                                     nvme_change_ctrl_state(DELETING)
>                                     nvme_do_delete_ctrl()
>                                       nvme_stop_ctrl()
>                                         nvme_stop_failfast_work()
>   nvme_start_failfast_work()
>     schedule_delayed_work(...)
>                                       ops->delete_ctrl()
>                                       nvme_uninit_ctrl()
>                                       ...
>                                       ops->free_ctrl(ctrl)
> nvme_failfast_work()  <-- use-after-free of ctrl
> 
> nvme_stop_ctrl() is the only teardown path that cancels ctrl->failfast_work,
> and it runs before ops->stop_ctrl() and ops->delete_ctrl().  Neither
> nvme_uninit_ctrl() nor nvme_free_ctrl() cancels the delayed work, so
> scheduling it after dropping ctrl->lock can leave the timer armed on freed
> memory.  Moving nvme_start_failfast_work() inside ctrl->lock and cancelling
> ctrl->failfast_work again after ops->delete_ctrl() would avoid this race.

Yes. I changed nvme_change_ctrl_state() to start the timer with
ctrl->lock held, so it can not be started after the controller has
moved to DELETING. If it was started before that, nvme_stop_ctrl()
cancels it, so there is no need to cancel it again after
->delete_ctrl().
