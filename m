Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670246;
	b=WnHApn9zOWdYXQ9jAnLz2RXvZcMo0c4x2qR3RqfnUYjzv/YVFXKxmZWJ9eX6noKVSJVl
	 LQW8R0YLCxKkcemimeEsE6VXFfZbhoEQsvqGaQoM4x0gTthf07Fp49ja5x1KzgR4+fGjE
	 IGyWJ1we4AzmcoRYOCFX+pxFqgmTz1HO9TMpl30wLaRuBNsPZ0tbHWj9KJbF36Xm/+eiZ
	 Cp1hNn8TG07wfBstMvfRFizsWBj5vrm3v6jF2C5LN1WDyIFNfgKnedCPaO/qRawl2Cs5c
	 zUl3I8MMcu0nHIFyhm3LOI8vr3496nZo0HbDU58M2FzH4pYQt9igDsDXeHOIeT9nOzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=064Ax4dK6h3Wc+gPhGk0B3Yrc2kvW09rDw9o8ULJF5A=;
	b=xjWm7Zf8BiQtlP1gpQaBcJnoJpbYBThPusd62RsEKBvLVOm1g5nGbeiyLFunl97VADB9
	 WIbVPe3W/mFfrUHGEOZG+eBNe0KgecrgdYRWabM0nbDeRXAg+zrJxQibeKjJ6mI+GajKE
	 bW3FL72AZ4IHzuNVTb2rUVokXxD47Ik/TXMmh4jxqqXH9HGjnoAutXF7gDRNIs0CQAfKk
	 /rpKkQYhspLVwc6NUfU+QZCbOL/LVrdLCbsd7lbMqxhWQd29NdHUgC8b6OwC8txnazxcg
	 0LBWlIocwdU2cinCo/S0u9njraolXoXiZHND6AKs6bB2JnXKvev21ovSqZ103HETTMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=LY9+xJao;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535E3606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 22:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=LY9+xJao
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so10191095c88.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 14:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798670244; x=1799275044; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=064Ax4dK6h3Wc+gPhGk0B3Yrc2kvW09rDw9o8ULJF5A=;
        b=LY9+xJaosVu3ed+ErRnrmSyBwDo415WWqOB4etquRm9L2fztKHEjdqatja9PMUB7lb
         LGlmVAw/W9G2HdW3Wk0odU8PEkUbasRIL7slMuniedItivWnwOA3FruN7oKaQA3nk6sl
         OBxzQARq957T24SAebvmJ4XCeLdEkV9KW+ch27xyBGPGSlQ9x40G1LCjZChe3CVOh96v
         VeuNDUdkZZtJeP4+fqHMO9D/8pspu7scTdsx+vxw674gzYGBK2ItkwgldeOs6RxyhZAb
         qqIL2rq4p9MC7Ur81NcLtZK828Uph/stQoJSyDio5L7bd7TLTzwjodBESAOhuKj8aCuD
         nS4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670244; x=1799275044;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=064Ax4dK6h3Wc+gPhGk0B3Yrc2kvW09rDw9o8ULJF5A=;
        b=VU7td5QN50748x6QWZuwWAix0Ofx2Cdw3ZA83vEdcIqzlH5zr0v8OxUoVbgFKDY/Ge
         rDPz/KfN7RG7C4NlNBrmM5gDWF+v6WU1ZO3oLXf9p8gKD6T6WM5aHYTG1Qu0srsQjeT1
         14/yhTRH/uIC+5szfAgKOIaPGXqS4dfwHa8tP89DtNOgeOPAixTTvQzJbXioMeQEwObE
         l0T3evGxsiAMdDzqU8TQ/wftwUODNpAP47OGYEyl4b3x7zxA6KL78lj5/dFRxskfoCj6
         Z265ldXl6MBlyPCfcUsnaluVjmpExLLsEIX9ods2vt8i2XP3giMtJlTDD3FIQQOYHT2d
         GVaA==
X-Gm-Message-State: AB4q+uGJgOrlotOxtcH/6cA6h1lQRmr0EFe2k+ovJ1fCJSXr+OZeIRCj
	mIQGpo5HaOd4EAEFirAxpFpMvgBdeLpZqGJto3a14eE62fWZQlm6dHeM3oONHxFVZhiHiXF+yLw
	BRXfAE7yVAjN9ZSupI7mtFQ7lm79dSX6zQVPYk7ZLZTP7MhFC8whJH/zrImbF1oY0HdDnOAqsgT
	eGsUFlS9PMPNlo2cyClbWziuIzQ2L085gYNeOb4kZfgNgPv8WFRyLssE2qSHN0
X-Gm-Gg: AZFdTZd86/R0zn/kGRzfY2adHdN8LLVOD79cq7jDlN3WdK7A+J/m0mLgaYSJjMGsVO3
	CviFcxVxA7Xko6MxcNs2fb/pSFD+ZnF4DM+o3BKfa9zWbpZUzwAtIP6eKl+3eYDzJ5Lg8uvWN7P
	u5SKekjyh1cgptv6Zo2Lf6KfHnwmXqzi4Vtq7Whorudzxy7QzhxIoiUhpWlWMZo/aWq4DZH1c99
	A3mTNehB6CjEasRxCmAB92wldSWNFb98n5Rmj6TDngIocGWSXgwbdeaSaD0xnUk9Rzx7rby4ioU
	tEudV2RVp6NW84yUg7rJTUhzqn0Qnln7XC+SzqlM8pUfQ/e9MSAL6U9iOH2/CnnU677vAkicaB5
	IA3jSU90a1+XE7+xF74didhVzRNf2CyW6o8715NtQDwbQ/ED1HcpoE3J3R7PDBTP0q9tjNTEkNI
	nlVzwrX7iVJHjulhj5EfwrC2CafMihZn0e+dIMXTDsn9m4KvI02YQxs7Tx4vfgnZCXodVjN5Tdu
	Q/+D8oV5vJ/7Xh+Sni73/KvNQ6dxNvf72r/L+h8RmegiXZNKB1uEx/PJ9aJKhbnqJEnv4Ls8cWP
	eaQ4cm8LY0KYcVuvqCG9SpsuMtmk7kfIxqTQLKAYUWVBAdih2Esdkx6LcnhjGpnOLPBsBt0=
X-Received: by 2002:a05:7022:b19b:20b0:1c5:d0d1:4e41 with SMTP id a92af1059eb24-1c9b96d2a87mr25029057c88.20.1798670243809;
        Wed, 30 Dec 2026 14:37:23 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm101640173c88.7.2026.12.30.14.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:37:23 -0800 (PST)
Date: Wed, 30 Dec 2026 14:37:22 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 17/17] nvme: Add support for CQT to nvme host
Message-ID: <20261230223722.GN1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-18-mkhalfella@purestorage.com>
 <sashiko-outbox-286869@kernel.org>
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
In-Reply-To: <sashiko-outbox-286869@kernel.org>

On Thu 2026-12-24 04:39:41 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvme: flush_delayed_work() in stop_ctrl() bypasses CQT recovery
>   delay
> - [High] nvme-fc: missing fencing_work/fenced_work cancel on delete
>   causes UAF
> - [Medium] nvme: nvme_fence_timeout_ms() returns CQT timeout when kato
>   is zero
> - [Medium] nvme: 32-bit overflow in nvme_fence_timeout_ms() and
>   msecs_to_jiffies()
> --
> 
> commit 0549793f8a0aee2f2723001c7dd9ed10216a9d7a
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme: Add support for CQT to nvme host
> 
> This commit reads CQT (Command Quiesce Time) from the Identify Controller
> response, exposes it via sysfs, and includes it in nvme_fence_timeout_ms().
> It also adds a fenced_work delayed work item to the fc, rdma, and tcp
> transports to perform time-based recovery when CCR fails and CQT is
> supported.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index e2174eb45607b..67ab33cbdb327 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> 
> [ ... ]
> 
> > @@ -1884,6 +1885,19 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
> >  	return ret;
> >  }
> >  
> > +static void nvme_fc_fenced_work(struct work_struct *work)
> > +{
> > +	struct nvme_fc_ctrl *fc_ctrl = container_of(to_delayed_work(work),
> > +					struct nvme_fc_ctrl, fenced_work);
> > +	struct nvme_ctrl *ctrl = &fc_ctrl->ctrl;
> > +
> > +	dev_info(ctrl->device, "Time-based recovery finished\n");
> > +	nvme_fc_flush_held_requests(fc_ctrl);
> > +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> > +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> > +		queue_work(nvme_reset_wq, &fc_ctrl->ioerr_work);
> > +}
> > +
> >  static void nvme_fc_fencing_work(struct work_struct *work)
> >  {
> >  	struct nvme_fc_ctrl *fc_ctrl =
> > @@ -1904,9 +1918,22 @@ static void nvme_fc_fencing_work(struct work_struct *work)
> >  		__nvme_fc_teardown_association(fc_ctrl);
> >  
> >  	rem = nvme_fence_ctrl(ctrl);
> > -	if (rem)
> > -		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> > +	if (!rem)
> > +		goto done;
> >  
> > +	if (!ctrl->cqt) {
> > +		dev_info(ctrl->device,
> > +			 "CCR failed, CQT not supported, skip time-based recovery\n");
> > +		goto done;
> > +	}
> > +
> > +	dev_info(ctrl->device,
> > +		 "CCR failed, switch to time-based recovery, timeout = %ums\n",
> > +		 jiffies_to_msecs(rem));
> > +	queue_delayed_work(nvme_wq, &fc_ctrl->fenced_work, rem);
> > +	return;
> > +
> > +done:
> >  	nvme_fc_flush_held_requests(fc_ctrl);
> >  	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> >  	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> 
> [Severity: High]
> Can nvme_fc_fencing_work() and the newly added fenced_work cause a
> use-after-free of fc_ctrl and its tagsets if controller deletion races with
> nvme_fc_start_ioerr_recovery()?
> 
> Unlike nvme_rdma_delete_ctrl() and nvme_tcp_delete_ctrl(),
> nvme_fc_delete_ctrl() does not cancel fencing_work or fenced_work before
> removing the tagsets and dropping the controller reference.
> nvme_fc_fencing_work() also does not check for NVME_CTRL_FENCING on entry:
> 
> CPU0                                CPU1
> nvme_fc_ls_disconnect_assoc()
>   nvme_fc_start_ioerr_recovery()
>     nvme_change_ctrl_state(FENCING)
>                                     nvme_delete_ctrl()
>                                       nvme_change_ctrl_state(DELETING)
>                                       nvme_do_delete_ctrl()
>                                         nvme_fc_stop_ctrl()
>                                           flush_work(&fencing_work)
>                                           flush_delayed_work(&fenced_work)
>     queue_work(&fencing_work)
>   nvme_fc_ctrl_put()
>                                         nvme_fc_delete_ctrl()
>                                           nvme_remove_io_tag_set()
>                                           nvme_remove_admin_tag_set()
>                                         nvme_uninit_ctrl()
>                                           ...
>                                             kfree(ctrl)
> nvme_fc_fencing_work()
>   queue_delayed_work(&fenced_work)  <-- use-after-free
> 
> Because neither work item holds a kref on fc_ctrl, arming fenced_work leaves
> an active timer in freed slab memory, and nvme_fc_flush_held_requests()
> dereferences freed ctrl->tagset, ctrl->admin_tagset, and ctrl->admin_q.
> Cancelling fencing_work and fenced_work in nvme_fc_delete_ctrl(), guarding
> nvme_fc_fencing_work() on NVME_CTRL_FENCING, and synchronizing callers that
> can outlive nvme_fc_delete_ctrl() would close this window.

Same as the comment on patch 14. nvme_fc_delete_ctrl() now calls
disable_work_sync() on fencing_work and then flush_delayed_work() on
fenced_work, before it tears down the association and removes the tagsets.
Only fencing_work queues fenced_work, so it can not be armed again after that.

> 
> [ ... ]
> 
> > @@ -2524,6 +2551,7 @@ static void
> >  nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
> >  {
> >  	flush_work(&to_fc_ctrl(nctrl)->fencing_work);
> > +	flush_delayed_work(&to_fc_ctrl(nctrl)->fenced_work);
> >  	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
> >  	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
> >  }
> 
> [Severity: High]
> Does flush_delayed_work() here (and in nvme_rdma_stop_ctrl() and
> nvme_tcp_stop_ctrl()) bypass the remaining CQT delay during controller
> deletion?
> 
> flush_delayed_work() calls timer_delete_sync() and immediately queues
> fenced_work rather than waiting for rem to elapse.  If deletion runs while a
> controller with CQT support is in NVME_CTRL_FENCING (for example from
> nvme_fc_unregister_remoteport() when dev_loss_tmo == 0 or via
> delete_controller), fenced_work runs immediately and logs "Time-based
> recovery finished" prematurely.
> 
> In addition, if deletion begins while fencing_work is still inside
> nvme_fence_ctrl(), fencing_work does not recheck the controller state before
> queueing fenced_work, which flush_delayed_work() then fires with zero delay.
> Held inflight requests are cancelled before KATO + CQT has elapsed, allowing
> multipath to resubmit writes on another path while the old controller may
> still be executing them.

Right, deleting a controller while it is fencing cuts the time-based wait
short, and its inflight requests can be retried on another path before KATO +
CQT has elapsed. This is a known limitation, mentioned in the commit message
of patch 7. Waiting here would block the delete for the whole time. It will be
addressed separately.

> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> > index b27a099ce1155..6ebd697a8618b 100644
> > --- a/drivers/nvme/host/nvme.h
> > +++ b/drivers/nvme/host/nvme.h
> 
> [ ... ]
> 
> > @@ -1423,8 +1424,8 @@ static inline bool nvme_multi_css(struct nvme_ctrl *ctrl)
> >  static inline unsigned long nvme_fence_timeout_ms(struct nvme_ctrl *ctrl)
> >  {
> >  	if (ctrl->ctratt & NVME_CTRL_ATTR_TBKAS)
> > -		return 3 * ctrl->kato * 1000;
> > -	return 2 * ctrl->kato * 1000;
> > +		return 3 * ctrl->kato * 1000 + ctrl->cqt;
> > +	return 2 * ctrl->kato * 1000 + ctrl->cqt;
> >  }
> >  
> >  #endif /* _NVME_H */
> 
> [Severity: Medium]
> Should nvme_fence_timeout_ms() return 0 when ctrl->kato is 0?
> 
> When Keep Alive is disabled (for example via NVME_FEAT_KATO Set Features
> passthrough with cdw11 == 0 in nvme_update_keep_alive()), adding ctrl->cqt
> unconditionally turns a 0 fence timeout into ctrl->cqt ms.
> nvme_issue_wait_ccr() then computes tmo as min_t(unsigned long,
> secs_to_jiffies(ictrl->kato), deadline - now) == 0, causing every CCR attempt
> to time out immediately with -ETIMEDOUT, after which the transports schedule
> fenced_work for up to 65.5 seconds even though Keep Alive is disabled and
> the target will not detect communication loss via KATO to trigger CQT.

Same as the comment on patch 8. A KATO of 0 disables keep alive and is meant
for debug. In this case recovery is delayed by CQT at most, which is harmless.
I will leave this as is.

> 
> [Severity: Medium]
> Can this arithmetic overflow 32-bit unsigned int when ctrl->kato is large?
> 
> Although nvme_fence_timeout_ms() returns unsigned long, ctrl->kato is
> unsigned int and ctrl->cqt is u16, so 3 * ctrl->kato * 1000 + ctrl->cqt is
> evaluated in 32-bit unsigned int arithmetic.  Since nvmf_parse_options() and
> nvme_update_keep_alive() accept large ctrl->kato values, a large KATO plus
> ctrl->cqt (for instance kato = 1431655 with TBKAS and cqt = 2296) wraps to
> 0 ms and bypasses CCR and time-based recovery.
> 
> Even if widened to unsigned long, nvme_fence_ctrl() passes timeout to
> msecs_to_jiffies(), which narrows to unsigned int and returns
> MAX_JIFFY_OFFSET whenever (int)m < 0 (timeout >= 2^31 ms).  When CCR fails
> to find a source controller, fenced_work is then queued with a
> MAX_JIFFY_OFFSET delay, stalling time-based recovery indefinitely.

This is the same issue reported on patch 8. It takes a KATO of more than
16 days for this to overflow. That is not a realistic value, so I will
leave this as is.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=17
