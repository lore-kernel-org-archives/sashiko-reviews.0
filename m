Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972322;
	b=IU5UHRCsDc+XpVHecJWsKObYw0kJu1nJEZUjyXPdCXcwlggk55/Liplkc6DlkdMF/P0b
	 I3LKC5UMJs42Vpuo/7oL8l5f/6aP5v2q/ZlZp7b5CO1qaH25HgPBjgBM9olki3RylAmWX
	 ZwZRVWSAv9T2ByyAeVZ5DpoC4N9mAURocTBEAXnpNvLcgiz27aJm0/xnwW3MiSQaic11j
	 p+YXrOMJJxrvn8HZ19I9uFAh1h2WpmKGOUN0WilakkmPqfw8FQS0HnTUg540h+EdNfa9+
	 9M91P/nIbXS8lMlwyu8f7o9wjDZzS8blt9EzMMIw1fj57jN0BHkdb+MvehJw0/Fiq0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=zg02yo+O/PsSHqKtw7wIkX3//9Ce0PDdw4av2Vz+iH0=;
	b=hLmomQP/fsnnL/9OCBfqmlKqgrjDaieEjo1p9pdwHV8h40Da2y3ZYx4Lmygb19LYurBW
	 EkvqqaAR5nqd1BLV7Ni5qHksgF4oXIsMIFyHA7GsicTkEsrjubClfzR9emrhKopbjWBX8
	 EDKbzsrI+GjChe4Jfi+U2Aw4MQT3FZyQq4FAK7e0QaMiJKD65TE7P3NODnBPpIevPobo2
	 KH0uUQGyYKl3L2Btpp/am4LD5hokLZyChHHOrjRR8QkIhT5BQZb35rUbaSc7jin51Misn
	 6n0ogIxNmuz5D/5ki0bAY5Ii+b0fpNyy4PcUHTBCYeSz2zVKRPRRKyD4cEdy/7FXeqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KKOAe0Jh;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5522606A336
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 20:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5522606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KKOAe0Jh
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1438417eec.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 12:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797972321; x=1798577121; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zg02yo+O/PsSHqKtw7wIkX3//9Ce0PDdw4av2Vz+iH0=;
        b=KKOAe0JhGf0+69ZlZOh72vLCv1tCu/sOx0osYKakx8MIp54h6UNsayhZM21XajFrc0
         Hv/6ZBSIfFhQd2D9dgSQGR9Gyud4GtRWkzb9qduzqTvnv2KcsyCwrwMtIWNZfkWLEk0o
         yIT7PZMEF1laW6uecfZTzVN93BHhFWD4QSbqQ3VzVZoUkUWi3C6r1eoozoryAaKcHH1j
         NZZWdbAuqJYbNYaLKNQk5vs9usgA79ehyYYafbb2FwZtX7Xiz1IO1vD0Ggkp5rLOLiqO
         YkYdqkbdW9tosKreQ7bBYcTNDYMnx4zsO8bD/toN3nS9hlCrXcKDJCYr1knHdnWfO66X
         doJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972321; x=1798577121;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zg02yo+O/PsSHqKtw7wIkX3//9Ce0PDdw4av2Vz+iH0=;
        b=zQVWfRW8H34EuAQCcT6Ua3KtkjbURQgW+0w4QUUDWImvJlubvr056mywdZeywuS5F4
         gMc5TNFTU4tIDP9SFGykQVpOHT8PC/Ukuol9rpVimqLk9FraY5GPX0zcYk/80ph6bvWL
         vJHJCjfA7Mp7N/elzVqRWJArLhi4EKZzz4idR05lC2KWBV2xOY1Qpe69xrmYd591uAA5
         +JLMZasmt1C1GCoXp3ImH0JOEGtsHI8Z4kLmWwkY2JNNbeS6TsCQ/sYcuAUycy8Zp476
         bBZuid55xsTJxJP9wi0tS6r1wauU9qQUy59Sp5CwvX4pu8iSqXhzM6PQr5K2aVcXdxr+
         qYjA==
X-Gm-Message-State: AB4q+uE8c0RdfJ7dLE/pTgNiHEY83WOkrG3Ur85QqqxFN49HvJNSCnin
	D0w0l41JL+6oBynV0UmslZlCEGE45BcIgMCYJycWf17O63qb0/bt1ELstfVLkVkY4fY866da0mK
	PhZJJ56AqHfhUTET3Q5B06saOjE8AW9PdoW4sCPx1kPtVtjmD5fC9S5Q6Ge0TwX2q8I269j2yqZ
	nsd3jJO/UybS7j25UsXd+LthlYNrXITTxz6KVhWxzp8I06jtn7QAMIaiMwHiQx
X-Gm-Gg: AZFdTZcfjSrbP0idZSejyquCORqDd2tzicNIt/xmA2+EgU04/APnLrKcZnQtYwDroVT
	MxLrlHSc60w4sQNR8y392789/mrlZQG7HIqXxN4kEfhzyqWXbOjuxAAWCBO280+G71QrnIpRm/B
	tlntzICaPgxamqCRMqS61iblkAFdWaT8GqxyOzc5/ehnVgfIWUhwcrBSGzMk8FymGTL2EnISnie
	C2JxPz1gXa+WXooNaYv7I1ltB744Gud1eV58KXmGWjfZdDg9U2GnOUQ/HBQdAY8lryNvnVtkmdt
	47/DWuxUx+CiW6RKmgdVi2PLn0F8rXWfojDs8bRg08WQ5YlgAEPfwfcV5GD7QF7SneEwzlWe0ov
	bTQSqg18PatjGHjf2T12vJOsRISsiHqCNZbi+xqDvwdsRZM4VOgM1qLPO/2PUvCWcEo7wzfOW3c
	VqzJpJ/A+B8vnILWjrkxym6hw/4xrSE7KLvOJXFEuh/+NImoUf1OIN4qETcywTzoUlG3tEdm/lv
	IHQvqxh0f2DzKV5quhhki9GiMVi8VFaQzSVPDigmwOQGBaL7P3V8eAM+Gv/Va4Ih1uvWtUA33PV
	Dq0DmXkMF7ZDZCWmyPPOCVCNUQwghtugOAnx/OJappZTFZAbEWLeUe1zyfgxrdRRNY014l4=
X-Received: by 2002:a05:7300:6c84:b0:38d:5c0:9b0c with SMTP id 5a478bee46e88-38d05c09ba3mr1702095eec.16.1797972320275;
        Tue, 22 Dec 2026 12:45:20 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm4056673eec.29.2026.12.22.12.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:45:19 -0800 (PST)
Date: Tue, 22 Dec 2026 12:45:19 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v7 14/17] nvme-fc: Use CCR to recover controller that
 hits an error
Message-ID: <20261222204519.GE724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-15-mkhalfella@purestorage.com>
 <sashiko-outbox-214121@kernel.org>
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
In-Reply-To: <sashiko-outbox-214121@kernel.org>

On Sat 2026-11-14 03:38:34 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme-fc: race between nvme_fc_start_ioerr_recovery() and
>   controller delete
> --
> 
> commit f16da5f8edc4e397a5fc84e9cd9ede4c82bfa5d8
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: Use CCR to recover controller that hits an error
> 
> This commit transitions LIVE NVMe/FC controllers to FENCING on I/O errors
> and runs Cross-Controller Reset (CCR) via fencing_work before proceeding to
> RESETTING.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 0ba621649afed..095adc9011ccd 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> [ ... ]
> > @@ -1921,11 +1949,20 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
> >  EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> >  
> >  /*
> > - * Start recovery only if this caller can claim it with a state change.
> > + * Start recovery only if this caller can claim it with a state change:
> > + * FENCING from LIVE, or RESETTING otherwise.
> >   */
> >  static void
> >  nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> >  {
> > +	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING)) {
> > +		dev_warn(ctrl->ctrl.device,
> > +			 "NVME-FC{%d}: starting controller fencing %s\n",
> > +			 ctrl->cnum, errmsg);
> > +		queue_work(nvme_wq, &ctrl->fencing_work);
> > +		return;
> > +	}
> > +
> >  	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> >  		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
> >  			 ctrl->cnum, errmsg);
> > @@ -2439,6 +2476,12 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
> >  	return kref_get_unless_zero(&ctrl->ref);
> >  }
> >  
> > +static void
> > +nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
> > +{
> > +	flush_work(&to_fc_ctrl(nctrl)->fencing_work);
> > +}
> 
> [Severity: Medium]
> Can ctrl->fencing_work be queued after nvme_fc_stop_ctrl() has already
> flushed it if controller deletion races with nvme_fc_start_ioerr_recovery()?
> 
> nvme_change_ctrl_state() allows transitioning from NVME_CTRL_FENCING to
> NVME_CTRL_DELETING, and nvme_fc_start_ioerr_recovery() drops ctrl->ctrl.lock
> before calling dev_warn() and queue_work():
> 
> CPU0                                  CPU1
> nvme_fc_start_ioerr_recovery()
>   nvme_change_ctrl_state(...,
>     NVME_CTRL_FENCING)
>                                       nvme_delete_ctrl()
>                                         nvme_change_ctrl_state(...,
>                                           NVME_CTRL_DELETING)
>                                       nvme_do_delete_ctrl()
>                                         nvme_stop_ctrl()
>                                           nvme_fc_stop_ctrl()
>                                             flush_work(&ctrl->fencing_work)
>   dev_warn(...)
>   queue_work(nvme_wq,
>     &ctrl->fencing_work)
>                                         ...
>                                         nvme_uninit_ctrl()
>                                           nvme_put_ctrl() -> frees ctrl
>                                       nvme_fc_fencing_work() <-- use-after-free
> 
> Because flush_work() returns immediately when fencing_work has not been
> queued yet, nothing in the remainder of nvme_do_delete_ctrl() stops
> nvme_fc_fencing_work() from running concurrently with nvme_fc_delete_ctrl()
> or after struct nvme_fc_ctrl is freed.

I hate to push back against this one because it is a real issue. It is
prevalent in the codebase though. The is the same pattern as in
nvme_reset_ctrl(), which changes the state to RESETTING, queues
reset_work outside ctrl->lock while nvme_do_delete_ctrl() relies on
flush_work(&ctrl->reset_work). Another example is the existing nvme-tcp
and nvme-rdma error recovery which queues ctrl->err_work and the same
way flushes the work on .stop_ctrl(). The window is the gap between the
state change and queue_work() as shown above. Closing this properly
needs a core change that covers all these works. I prefer to keep such
work outside the scope of this change.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261114030454.2836543-1-mkhalfella@purestorage.com?part=14
