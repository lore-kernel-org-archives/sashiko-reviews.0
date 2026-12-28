Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494828;
	b=Q03tilmN/ar8Sk8LWR8jcBQCXVzDdsl8FXJTsGLxo1eu7fvx0wpiCqKyb2Cs0cer/fL3
	 dAngtOewPvjiHiIOiKdaeZcUJolsvHAvrwGMbICdxsgyrkv39hx6y86NjnV1rv4DyUZLO
	 D4IiLYSUewLW5YiXcQ/sI1IKgsIJrk2NR2iXkc9HJxaNi8in4nQ8j44zXamM4+iTRScyZ
	 aLd1AnUtzTHfSD3Lewel0uA6v4y6MVH9tod3kgVSdFzYNdYMrGu7KXsUXmAbbs0bPjhR6
	 LHck2AVL91cCf7uirTT4+GCSxflh5wYBp+EVRtwDxoXGJlEOijLDhZpHRyE1nLcPCQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=/DJaPtUn05tNsrKkRXog0H4Xco5D90VG6pp4BYq6BGk=;
	b=lQulgnF+z8dWxmFWMDwNTrKxpx7gH8LHmVcPTjVp4KEnfJrg7yobLNbExa/fnDV4vjZf
	 C5yXI3glaF0K3IqDbFXOsSpe5ez2hVIWZh9WFrlCTVqnJNhaFKcmPiqUTlxmlCZ+yZIXN
	 ZOZx9M9g4KSgLi1odRkiJM1YaFqIv2YlPztoUpHXXzk2ncVopuXQp9bt0V6DOq5nt2j3F
	 Tl2CWu1hMlqlBXxp5rqfo1rJj2KclylNcjZ/MPcT85budRnkH5aHO8/B6aSze40p51/n0
	 hylAnycU6se4VWt0/LwYuncNYnM9zUuBVj9xEVaFBmxKJR7dPxjiyM38W87KepqMbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=FrcqECXG;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD169606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 21:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD169606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=FrcqECXG
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1dc305320baso721409c88.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 13:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798494827; x=1799099627; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DJaPtUn05tNsrKkRXog0H4Xco5D90VG6pp4BYq6BGk=;
        b=FrcqECXGYwrAAbxN97gnddMFiV70XjGUJIGHJHJ+4RE3ih7qgx+UFf1MDpuZmbhYga
         BY1aTVxtNN/R+ApM4OzsHh6dkpDWcTssQJheZMCJEdgHkdTc78AQ4iaAwbOPI3SVcQQ8
         0PVDg1DEE/10cdVD7rbO3D/76QI9fCT+Mk+OvATzrXcDuOGiThQq8tU9HmwXqYrDd2wZ
         uhnYBrRJnJLR5zA24YHj+LrFHl6yAESMZeFOCet0Avv1vsn6IeBXPPsLQx2/PrcuL37G
         p3CY06kg+iYJoiE8iWAAirLEOeietKqEV9JXdaLqzFiOo9FMeVCIIyyBRYZnskFyix//
         ymEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798494827; x=1799099627;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/DJaPtUn05tNsrKkRXog0H4Xco5D90VG6pp4BYq6BGk=;
        b=z30vGhn/U/arlvfSp0qd1ENY40hcux9vOJfJyVMSsqQ7UDgM1jPMzdbasBL1m95kN/
         Cy+buSE18CKDF3Rvaagp1lpVxn8592sSe/v8zJFjNy2tjlpMchpzFpqJj5K2T6nHJTqM
         E60I4nZqcLyti14qjV+xtMx143rFPx+RUrOWHZXtVnmbk/ahJUZ76VyOMuT+RoUpEmw5
         ecJwdnkPe2/w9hSYUBhYYWtIzCx5yKKkHH2jFb6ObUB8bxyW6DfdClFO8pCkf4lcmxch
         HLkHJUO7933P5YPEQSK9MX1Z9RovMR2fAdN+mKgmDCola555Wqqk+Pm1DLoX8jYKd3mi
         gMqQ==
X-Gm-Message-State: AB4q+uF5PYbgT5R/8rF22wxeb0p8yulcslZ3H3+fPCCE/2mhmUtma51Z
	fFAL1Ecdi28qpBtJyX/FmtJfgdDUgyfqQdiB0kL+mOTHMdj6u93zlEREgzb+xo8hLV3oPg9SKnz
	x5HAsm5EI7JCHXPbYhtCYskueDothnIYK0ovRFX3uQtSF3whUdMuY1hsr9T9EpH6Jl+XRTjBF1A
	NJUVClwtt8l9wIPnhdx/IGogVI320yDZq6Tu0QzD7/eZU/COLX+m5NjpnwjR22
X-Gm-Gg: AZFdTZdPfNR3NbwMu8zNNtuR/x2wdlf6OundDxlYTK8su4RnpHAU2Q1/gbnIlHPCVus
	qExd+9ncmshfiTcOZQEKg0j6LZ/bhyiJy1eqawgI/44WG8phE75k+472GiJS/pb14ecbHjFE5cY
	m680v5LrvmCCdxaf+FhGDRqZ204JyOiiMQiHyoiA5kIK84/Sc+vzvxqhGrPLLhTdNkj6D97bX/D
	D92+6PjVmptMncRtv1SDQrmqzW5GW8bmyxESxgc99uH7+2Qxh8zpfpwIE/4JwSYYkGaH23LzPgR
	X8oM7kVVrZPEWRvIeae5jrCuwlLDQk6+dKY10fgPwa2w8pWNP8B2gtDZ8Q2Ox7nmLJ3LT3x3SdP
	4TBSEqOIpaWLMBG9aXCBGzJ+W6R6XFIVyZYV+ytia5WHRwIWGgJv47pk0TW01+OGEvM2cVJWIK+
	sgPSEsb256+kqf1IqBK6dVmNvbNWzkfq7grOJEHQEclydr+ZO3pB6tuipAWMc7p+RpgcFwHBbO5
	FYnKq60hc919DxhLi+KpJB+xe7bTByq/df3K8oN6jsunsxSgqMraKg2WlWeBCfNrDIb1Y6C4Y6X
	hu29lGFpMLa61qyMgQETWK0F0K+0mlH1ofiElH2S4D5D5NQA683d04+cJQ9+4XU1q0PNHhU=
X-Received: by 2002:a05:7023:a8e:b0:185:b157:f271 with SMTP id a92af1059eb24-1c9b78e3c24mr32334136c88.23.1798494826167;
        Mon, 28 Dec 2026 13:53:46 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c160189a4csm83961011c88.13.2026.12.28.13.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:53:45 -0800 (PST)
Date: Mon, 28 Dec 2026 13:53:44 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 03/17] nvmet: Implement CCR nvme command
Message-ID: <20261228215344.GC1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-4-mkhalfella@purestorage.com>
 <sashiko-outbox-286865@kernel.org>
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
In-Reply-To: <sashiko-outbox-286865@kernel.org>

On Thu 2026-12-24 04:33:29 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] nvmet: CCR rejects live controllers via mutable
>   cntlid_min/cntlid_max
> - [Medium] nvmet: CCR on PCI EPF target crashes on NULL
>   ops->delete_ctrl()
> - [Medium] nvmet: CCR hangs when NVME_CSTS_CFS was set by failed
>   nvmet_start_ctrl()
> - [Medium] nvmet: unlocked reads of ctrl->ciu and ctrl->cirn race with
>   nvmet_start_ctrl()
> - [Medium] nvmet: CCR entries remain stuck in-progress when teardown is
>   skipped or missed
> - [Medium] nvmet: O(N^2) controller scan under subsys->lock in
>   nvmet_ctrl_free()
> - [Medium] nvmet: TOCTOU race between nvmet_ctrl_find_get_ccr() and
>   nvmet_start_ctrl()
> - [Low] nvmet: unlocked read of cntlid_min/cntlid_max in CCR command
>   handler
> --
> 
> commit 55fc345bb08173ab92bddc7fcd6a58c56f2a8dbd
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Implement CCR nvme command
> 
> This commit implements the TP8028 Cross-Controller Reset (CCR) admin
> command for the NVMe target, tracking active resets on the source
> controller and triggering a fatal error on the matched impacted
> controller.
> 
> > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > index 5710ae53eb83a..e383fc63ece64 100644
> > --- a/drivers/nvme/target/admin-cmd.c
> > +++ b/drivers/nvme/target/admin-cmd.c
> 
> [ ... ]
> 
> > @@ -1629,6 +1630,80 @@ void nvmet_execute_keep_alive(struct nvmet_req *req)
> >  	nvmet_req_complete(req, status);
> >  }
> >  
> > +void nvmet_execute_cross_ctrl_reset(struct nvmet_req *req)
> > +{
> 
> [ ... ]
> 
> > +	cntlid = le16_to_cpu(cmd->ccr.icid);
> > +	if (sctrl->cntlid == cntlid ||
> > +	    cntlid < sctrl->subsys->cntlid_min ||
> > +	    cntlid > sctrl->subsys->cntlid_max) {
> > +		req->error_loc =
> > +			offsetof(struct nvme_cross_ctrl_reset_cmd, icid);
> > +		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
> > +		goto out;
> > +	}
> 
> [Severity: Medium]
> Can checking sctrl->subsys->cntlid_min and cntlid_max here reject valid
> live controllers?
> 
> nvmet_subsys_attr_cntlid_min_store() and
> nvmet_subsys_attr_cntlid_max_store() allow narrowing the allocation range
> via configfs while controllers from the previous range remain connected.
> Those controllers would then fail CCR with NVME_SC_INVALID_FIELD instead
> of being reset (or returning immediate reset successful).  Conversely,
> since cntlid_max is not capped at NVME_CNTLID_MAX, raising it above 0xffef
> lets reserved IDs such as NVME_CNTLID_DYNAMIC bypass this check.

Changing the range on a live subsystem isn't supported, and the result
is conservative. The CCR fails and the host tries another controller or
falls back to time-based recovery.

> 
> [Severity: Low]
> Is reading sctrl->subsys->cntlid_min and cntlid_max without
> nvmet_config_sem a data race?
> 
> The configfs store handlers update both fields under
> down_write(&nvmet_config_sem), and nvmet_alloc_ctrl() takes
> down_read(&nvmet_config_sem) when reading them.  Without locking (or
> dropping the range check), concurrent configfs updates can race with this
> check and expose an inconsistent min/max pair.

A racing configfs write can only produce the same failure above.

> 
> [ ... ]
> 
> > +	new_ccr->ciu = cmd->ccr.ciu;
> > +	new_ccr->icid = cntlid;
> > +	new_ccr->ctrl = ictrl;
> > +	list_add_tail(&new_ccr->entry, &sctrl->ccr_list);
> > +
> > +out_unlock:
> > +	mutex_unlock(&sctrl->lock);
> > +	if (status == NVME_SC_SUCCESS)
> > +		nvmet_ctrl_fatal_error(ictrl);
> > +	nvmet_ctrl_put(ictrl);
> > +out:
> > +	nvmet_req_complete(req, status);
> > +}
> 
> [Severity: Medium]
> Can nvmet_ctrl_fatal_error(ictrl) trigger a NULL pointer dereference when
> ictrl is a PCI EPF target controller?
> 
> nvmet_pci_epf_fabrics_ops leaves .delete_ctrl unset, and
> nvmet_ctrl_find_get_ccr() does not exclude PCI EPF controllers on
> subsys->ctrls.  When nvmet_fatal_error_handler() runs, it unconditionally
> calls ctrl->ops->delete_ctrl(ctrl) and crashes.
> 
> In addition, nvmet_get_cmd_effects_admin() advertises CCR on PCI EPF
> controllers even though PCI EPF reflects its own shadow ctrl->csts in the
> BAR and keeps ctrl->tctrl alive across CC.EN resets, so pending CCRs would
> never complete.  Should PCI EPF controllers be excluded from CCR?

A PCIe EPF controller cannot be matched as the impacted controller.
nvmet_pci_epf_create_ctrl() gives each controller a freshly generated
host NQN (a random UUID), and nvmet_ctrl_find_get_ccr() only matches
controllers with the source controller's host NQN. No other controller,
fabrics or EPF, shares it, so the fatal error path never sees an EPF
controller.

> 
> [Severity: Medium]
> Can CCR hang indefinitely if ictrl already has NVME_CSTS_CFS set from a
> failed nvmet_start_ctrl()?
> 
> When a host disables ictrl (preserving ciu/cirn) and re-enables it with
> invalid CC fields, nvmet_start_ctrl() sets ctrl->csts = NVME_CSTS_CFS and
> returns without queuing fatal_err_work.  A subsequent CCR matches ictrl,
> adds new_ccr to sctrl->ccr_list, and calls nvmet_ctrl_fatal_error(ictrl),
> which skips queuing fatal_err_work because NVME_CSTS_CFS is already set.
> 
> As a result, CCR succeeds without tearing down ictrl (and keep-alive
> expiry is likewise a no-op), leaving new_ccr permanently in-progress on
> sctrl->ccr_list, consuming one of the NVMF_CCR_LIMIT slots, and causing
> retries to fail with NVME_SC_CCR_IN_PROGRESS.

A host only fences a controller that was LIVE and hit an error. A
controller whose re-enable failed with CFS is not LIVE from the host's
point of view, so recovery never sends a CCR for it. The entry is not
stuck indefinitely. It stays until ictrl is freed, when the host
disconnects or the connection goes away, and nvmet_ctrl_free() completes
it. Until then the host falls back to time-based recovery.


> 
> > diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> > index 3365735508d96..dff94e625597e 100644
> > --- a/drivers/nvme/target/core.c
> > +++ b/drivers/nvme/target/core.c
> 
> [ ... ]
> 
> > @@ -1623,6 +1637,7 @@ static void nvmet_start_ctrl(struct nvmet_ctrl *ctrl)
> >  	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
> >  		ctrl->ciu = ((u8)(ctrl->ciu + 1)) ? : 1;
> >  		ctrl->cirn = get_random_u64() ? : 1;
> > +		nvmet_ctrl_cleanup_ccrs(ctrl, false);
> >  	}
> >  	ctrl->csts = NVME_CSTS_RDY;
> 
> [Severity: Medium]
> Do the readers of ctrl->ciu and ctrl->cirn race with nvmet_start_ctrl()
> regenerating them under ctrl->lock?
> 
> nvmet_execute_identify_ctrl() reads both fields without ctrl->lock, so a
> concurrent CC.EN 0->1 transition can expose a torn 64-bit cirn on 32-bit
> architectures or a mismatched (ciu, cirn) pair.  A later CCR using that
> pair will fail to match ictrl and falsely report immediate reset
> successful.  nvmet_ctrl_instance_ciu_show() and
> nvmet_ctrl_instance_cirn_show() in debugfs.c likewise read these fields
> without ctrl->lock.

Same race as on patch 1, see my reply there. A host only ends up with
a stale (ciu, cirn) pair if it relies on Identify Controller data that
was read while it was resetting the controller, which a host must not
do and the Linux host does not do.

> 
> [ ... ]
> 
> > @@ -1728,6 +1743,42 @@ struct nvmet_ctrl *nvmet_ctrl_find_get(const char *subsysnqn,
> >  	return ctrl;
> >  }
> >  
> > +struct nvmet_ctrl *nvmet_ctrl_find_get_ccr(struct nvmet_subsys *subsys,
> > +					   const char *hostnqn, u8 ciu,
> > +					   u16 cntlid, u64 cirn)
> > +{
> 
> [ ... ]
> 
> > +		mutex_lock(&ctrl->lock);
> > +		if (ctrl->ciu == ciu && ctrl->cirn == cirn)
> > +			found = true;
> > +		mutex_unlock(&ctrl->lock);
> 
> [Severity: Medium]
> Is there a TOCTOU race between matching (ciu, cirn) here and calling
> nvmet_ctrl_fatal_error(ictrl) in nvmet_execute_cross_ctrl_reset()?
> 
> CPU0 (CCR)                        CPU1 (CC.EN 0->1)
> nvmet_ctrl_find_get_ccr()
>   mutex_lock(&ictrl->lock)
>   match old (ciu, cirn)
>   mutex_unlock(&ictrl->lock)
>                                   nvmet_update_cc()
>                                     mutex_lock(&ictrl->lock)
>                                     nvmet_start_ctrl()
>                                       increment ciu, new cirn
>                                       ictrl->csts = NVME_CSTS_RDY
>                                     mutex_unlock(&ictrl->lock)
> nvmet_execute_cross_ctrl_reset()
>   add new_ccr (old ciu)
>   nvmet_ctrl_fatal_error(ictrl)   <-- kills new controller instance
> 
> Because ictrl->lock is released before fatal error handling, a CCR aimed
> at an old instance can tear down a concurrently re-enabled instance
> instead of returning immediate reset successful.  In the reverse order,
> nvmet_start_ctrl() does not check NVME_CSTS_CFS and overwrites it with
> NVME_CSTS_RDY, allowing a controller with fatal_err_work already queued to
> report ready and accept commands until teardown runs.

The CCR can only match the instance that is current at lookup time, so
for this to happen the host has to set CC.EN 0->1 on the impacted
controller in the window between the match and the fatal error. If the
host does that then they deserve what they get.

> 
> [ ... ]
> 
> > @@ -1982,12 +2034,43 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
> >  }
> >  EXPORT_SYMBOL_GPL(nvmet_alloc_ctrl);
> >  
> > +static void nvmet_ctrl_complete_pending_ccr(struct nvmet_ctrl *ctrl)
> > +{
> 
> [ ... ]
> 
> > +	list_for_each_entry(sctrl, &subsys->ctrls, subsys_entry) {
> > +		mutex_lock(&sctrl->lock);
> > +		list_for_each_entry(ccr, &sctrl->ccr_list, entry) {
> > +			if (ccr->ctrl == ctrl) {
> > +				ccr->ctrl = NULL;
> > +				break;
> > +			}
> > +		}
> > +		mutex_unlock(&sctrl->lock);
> > +	}
> > +}
> 
> [Severity: Medium]
> Does this unconditional scan turn N-controller teardown into O(N^2) lock
> acquisitions under subsys->lock?
> 
> Every nvmet_ctrl_free() walks all controllers on subsys->ctrls and
> acquires each sctrl->lock while holding subsys->lock, even when no CCRs
> are active or on discovery subsystems (and locks ctrl->lock a second time
> because list_del(&ctrl->subsys_entry) happens afterward).  During bulk
> teardown such as nvmet_subsys_del_ctrls(), this scales quadratically with
> the controller count.

I do not think this needs to change.

Each iteration takes sctrl->lock and walks sctrl->ccr_list, which is empty
unless a CCR is in flight and holds at most NVMF_CCR_PER_PAGE entries.
Even tearing down every controller of a subsystem at once, this is a small
amount of work compared to everything else nvmet_ctrl_free() does under
subsys->lock today. Avoiding the scan would need extra state, either a
count of active CCRs per subsystem or a back reference from the
impacted controller to the CCR entries that point at it. That state
would have to be kept consistent across two lists protected by
different locks. I do not think the added complexity is justified for
the controller counts nvmet supports.

> 
> In addition, nvmet_execute_cross_ctrl_reset() calls kmalloc_obj() with
> GFP_KERNEL while holding sctrl->lock, so direct reclaim on one controller
> can stall subsys->lock for an unrelated controller's teardown.

Yeah, allocation under ctrl->lock does not sound like good idea. I will
move kmalloc_obj() before taking sctrl->lock.

> 
> >  static void nvmet_ctrl_free(struct kref *ref)
> >  {
> >  	struct nvmet_ctrl *ctrl = container_of(ref, struct nvmet_ctrl, ref);
> >  	struct nvmet_subsys *subsys = ctrl->subsys;
> >  
> >  	mutex_lock(&subsys->lock);
> > +	nvmet_ctrl_complete_pending_ccr(ctrl);
> >  	nvmet_ctrl_destroy_pr(ctrl);
> >  	nvmet_release_p2p_ns_map(ctrl);
> >  	list_del(&ctrl->subsys_entry);
> 
> [Severity: Medium]
> Can pending CCR entries stay permanently stuck in-progress because
> nvmet_ctrl_complete_pending_ccr() only runs in nvmet_ctrl_free()?
> 
> nvmet_alloc_ctrl() publishes ctrl on subsys->ctrls before
> nvmet_execute_admin_connect() calls nvmet_install_queue() to attach
> req->sq->ctrl:
> 
> CPU0 (admin connect)              CPU1 (CCR)
> nvmet_alloc_ctrl()
>   list_add_tail(&ctrl->subsys_entry, ...)
>                                   nvmet_ctrl_find_get_ccr()
>                                   add new_ccr (ctrl = ictrl)
>                                   nvmet_ctrl_fatal_error(ictrl)
>                                     ... -> delete_ctrl(ictrl) (no queues)
> nvmet_install_queue()
>   req->sq->ctrl = ctrl            <-- queue attached after delete_ctrl()
> nvmet_start_ctrl()
>   ctrl->csts = NVME_CSTS_RDY      <-- clears CFS; new_ccr stays stuck

For this to happen the host sending CCR needs to know CIU and CIRN of a
controller before its adminq is installed. How is this possible?

> 
> Because nvmet_install_queue() does not check NVME_CSTS_CFS and
> nvmet_start_ctrl() overwrites it with NVME_CSTS_RDY, ctrl stays alive and
> new_ccr remains active on sctrl->ccr_list until ctrl is eventually freed,
> leaking an NVMF_CCR_LIMIT slot and blocking future CCRs for ictrl.  The
> same permanent leak happens if ictrl recovers via a valid CC.EN 0->1 after
> a failed nvmet_start_ctrl() caused nvmet_ctrl_fatal_error() to skip
> teardown.

For the CFS case, the host would need to:

- Disable the impacted controller (CC.EN 1 -> 0)
- Enable it with invalid CC fields
- Send a CCR for it to another controller
- Disable it and enable it again with valid CC fields

A host only sends a CCR for a controller it considers unreachable, so it
does not also write CC on that controller. Even if this happens, the CCR
stays in progress only until the impacted controller is freed, it is not
stuck forever.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=3
