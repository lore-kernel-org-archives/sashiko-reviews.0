Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971183;
	b=b5Z3hAOtFqwTNEyH831nTOacYxIUs/6ILxPII1j/rmJ8jfd72hdhUe/MRy++fBFib8kV
	 GJ42OTu07qnYRA4mxB2HxMhmKpNB2a0QflUsoTlT8kIkxwxzSRmi9vPHsA84TBp7xEdpi
	 E5dvYltzDMXuqzVlkk/4dT0xBxou4XJT8cD5rmbXPl7szaAILIqXBdXszjkpPriT/ffXX
	 L4GFsCRWjfDbRrD3nQQTPWuD+xfRcuBe+w0dzS36yDFpF+qdeA6c5ERQVSButSSsvADYl
	 3egJlUX1i+mb0p5XBY+Lj9hqwp+Kc+DsGGU+MQSBC1ZWs1cXWO9ypgjgIAb8MOppjjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=9etZeqr8NxdeNoLzbnwupPGVYmd/P0+owDy3FsTb2eE=;
	b=D6nJrNEykhsXKipLqr/2MfxYJKRsYgiQ87lvIkkHDeH5YX6Xt0MGz6mnZcKaH/E8x+7M
	 qaUUV8fiqLLGulQwzrI26JZc5pUJ9v0lAnXRy2qX6FAiG0FnlsqHTi8kmXOo3121kAX3B
	 hr1wg66p+0qnq8X5G6DcaKnv8AGm6Wg4N4N/+Ocp92xet5f7xRdBls0EdeSb3cDHEbQHP
	 pO4qzvUSgt+QqCfQU9QL76nr3zIKBBtA37V7gY3Wq3GTzqddQRiqzJOrR3K5gjTFcU7UB
	 HYKbu3WlimmO0NjKHiihWtT7caiUf1mBmL0kXw/Y0PUOnFbmNxvfMo4wasZpCCc4oeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ImKFCrWV;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559C6606A337
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 20:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559C6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ImKFCrWV
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so1165101c88.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 12:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797971181; x=1798575981; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9etZeqr8NxdeNoLzbnwupPGVYmd/P0+owDy3FsTb2eE=;
        b=ImKFCrWV8nwH23IpIUkQV4LeSAlMSvg4h7WNpiI7nPc1/wfdjCcwvYQu16d5PTzenc
         92Xgao2veSZ+tCI9NR19gkIiqymD4Kp31l5enXRA9X+e9Cdxb+FQM7eZmKnBR2Vt7Uf3
         9ja8QrQ03GlqWGFvKNXdnvwcp2MX/Cmm6jpGYDz3rxkJo8vxq6BXTQ7JacbFzUQ2rJh+
         jgvGlmBXIdfKt0MTcmrTqBHEwDFrVSnLe8wlvH7BUGLtx0aUOAgMMZPLAg/jjCSneuKJ
         r0gxXQLLW6Pi6Mel7034KEuQxT532olry34GD3PV9DEz4EHTX1EY+1K3/n50BCNg+8yg
         8dEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971181; x=1798575981;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9etZeqr8NxdeNoLzbnwupPGVYmd/P0+owDy3FsTb2eE=;
        b=Zhukrv7laGKD65G8PjwZnJqd/Pg+yHbr27yxNaZdmbdaw8gqINg5JSaNdV8PdRU7BP
         6nMFvdUYgF+w07flPGGU6oct05t5FSCO02L4aH9lV3vyeh0myNmserO40Tor7eWdrrif
         aWRiZ6FNxhHKckzo5not5Ih6ENnfjf1bR8lCFNgH+Sb8dEHty9n/JrmiYBPgMOVdVeXL
         n5HcBDVS4JYe7lxlluTANVD4QGMjouuVylbrQWrN+UtvZyx6pIr6K/5QxQSAiudmdNfk
         diHzUARaJnAENlh2X5Nl5Mw3qOKzdz8CQ+PrSWaj31T1goqv4yxMT/sxZ8tZNdtyfBCJ
         v/ZQ==
X-Gm-Message-State: AB4q+uG0L/NiAqZM9OtVR0juCC405viQ6uH3vF4TquX2v0S9e/0VEYY+
	I2PzfJ7GIX8lctSDF7NqzeFCTUAI6a3SQLabuFEpiUnSAzRgaLJjAU5pBV9RqPjRKuHsQQBLGCc
	VAkndss/PNIiAmy8gMGbRvrbUysCkv2bRhVb11dzjVA6ZPwxWjV83w237NgrutaTo6w9+/zSc2V
	gU7cawPiyEP94xtdGueSrqAsKyS3cqLGNifyIlMMJO2f0W+8OLEeMWf1LNMsN+
X-Gm-Gg: AZFdTZda+Y6uvjJgKG4XpuWdVXSTF5FXwXlVPROAfo/CZqHuC7PKvmo1n2vp/Siu3Zf
	vnHI6E/zgN+Bq4GII53YpSvRTc3c7m14T0RPyXf3913GskCUam2CyeDNzeVWP7gB9jKeS0cyWRe
	GGcR2z6J5FGtb9O3bmnW7oxYi2uSZ3U8L7ZafmAzpSBI+8yCWR0AYBXiD3HaivITah4Guyz1eTA
	gW68EKz3R24cPSkMeo0ROXKfOrWNqpoKijiQO4vvw5iFeFnVne9Wgy8E3Ni8hhFm0Y3K+Dscyk2
	cwFWG7csf8e4gwI+7uwRDcjPSiOKWDSNJHqpJpKyZoN7MZTDMImCgptqE8KuKu2LVAUXqGGMozT
	+Fd9H4t+GpQ5LCxjRjGBE9Z7mZ6qmsfou1rc2/IoxxqbrWhX3jRNA3u1H6xyrx0Qn0OraEFQnHV
	ACSyNWnSqcZ1QSqGcucNWHle+YL6ovXwgHaQu8n7ZgghLIM1O5EVAHaAzKJ0k9OkObVT/MUN0NP
	KscA3ei5boLyXszS8eH9+NsEtVjKMEQ8Ytj6PFUqwJRcgnMQE3OGLJbFWmVBvTIeh85bl9PuHJ0
	WeoyWXNGjo3aggRIpa0tXgf2q4bti7DeRb0XkRuOGM8hyMvQynQOxVShBUpSMohCmXBdE3vCcgG
	uADaVOVhA0IdYVq1w
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr2871590c88.13.1797971180737;
        Tue, 22 Dec 2026 12:26:20 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c16074af22sm35026949c88.14.2026.12.22.12.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:19 -0800 (PST)
Date: Tue, 22 Dec 2026 12:26:18 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v7 13/17] nvme-fc: perform error recovery directly from
 ioerr_work
Message-ID: <20261222202618.GD724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-14-mkhalfella@purestorage.com>
 <sashiko-outbox-214114@kernel.org>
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
In-Reply-To: <sashiko-outbox-214114@kernel.org>

On Sat 2026-11-14 03:31:04 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme-fc: race between nvme_fc_ctrl_ioerr_work() and controller
>   deletion
> - [Low] nvme-fc: unused forward declaration of
>   __nvme_fc_abort_outstanding_ios()
> --
> 
> commit f47f39335cf25a25520dc165768b29ed4e1e01c4
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: perform error recovery directly from ioerr_work
> 
> This commit replaces nvme_fc_error_recovery() with direct association
> teardown, controller stop, and reconnect scheduling inside
> nvme_fc_ctrl_ioerr_work().
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index c4603be381445..0ba621649afed 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> > @@ -229,6 +229,8 @@ static struct device *fc_udev_device;
> >  static void nvme_fc_complete_rq(struct request *rq);
> >  static void nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl,
> >  					 char *errmsg);
> > +static void __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctrl *ctrl,
> > +					    bool start_queues);
> 
> [Severity: Low]
> This isn't a bug, but nothing calls __nvme_fc_abort_outstanding_ios()
> before its definition now that nvme_fc_error_recovery() is removed, so this
> forward declaration is unused.

Deleted the forward declaration.

> 
> [ ... ]
> 
> > @@ -1880,7 +1883,23 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
> >  	struct nvme_fc_ctrl *ctrl =
> >  			container_of(work, struct nvme_fc_ctrl, ioerr_work);
> >  
> > -	nvme_fc_error_recovery(ctrl, "transport detected io error");
> > +	nvme_stop_keep_alive(&ctrl->ctrl);
> > +	flush_work(&ctrl->ctrl.async_event_work);
> > +
> > +	/* will block while waiting for io to terminate */
> > +	nvme_fc_delete_association(ctrl);
> > +	nvme_stop_ctrl(&ctrl->ctrl);
> > +
> > +	/* Do not reconnect if controller is being deleted */
> > +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_CONNECTING))
> > +		return;
> > +
> > +	if (ctrl->rport->remoteport.port_state == FC_OBJSTATE_ONLINE) {
> > +		queue_delayed_work(nvme_wq, &ctrl->connect_work, 0);
> > +		return;
> > +	}
> > +
> > +	nvme_fc_reconnect_or_delete(ctrl, -ENOTCONN);
> >  }
> 
> [Severity: High]
> Can nvme_fc_ctrl_ioerr_work() race with controller deletion and re-arm
> ctrl->connect_work after nvme_fc_delete_ctrl() has already canceled it?
> 
> Previously, error recovery called nvme_reset_ctrl(), and
> nvme_do_delete_ctrl() flushed ctrl->reset_work before calling
> nvme_stop_ctrl(), nvme_remove_namespaces(), and ctrl->ops->delete_ctrl().
> Unlike rdma and tcp, nvme_fc_ctrl_ops does not implement .stop_ctrl to
> flush ioerr_work, and nvme_fc_delete_ctrl() cancels connect_work before
> canceling ioerr_work:
> 
> drivers/nvme/host/fc.c:nvme_fc_delete_ctrl() {
> 	...
> 	cancel_delayed_work_sync(&ctrl->connect_work);
> 	...
> 	nvme_fc_delete_association(ctrl);
> 	cancel_work_sync(&ctrl->ioerr_work);
> 	...
> }
> 
> If controller deletion starts right after nvme_fc_ctrl_ioerr_work() moves
> the controller to NVME_CTRL_CONNECTING, connect_work can be queued after
> cancel_delayed_work_sync(&ctrl->connect_work) has already completed:
> 
> CPU0                                    CPU1
> nvme_fc_ctrl_ioerr_work()
>   ...
>   nvme_change_ctrl_state(...,
>     NVME_CTRL_CONNECTING)
>                                         nvme_delete_ctrl()
>                                           nvme_change_ctrl_state(...,
>                                             NVME_CTRL_DELETING)
>                                           ...
>                                           nvme_do_delete_ctrl()
>                                             ...
>                                             nvme_fc_delete_ctrl()
>                                               cancel_delayed_work_sync(
>                                                 &ctrl->connect_work)
>                                               ...
>                                               cancel_work_sync(
>                                                 &ctrl->ioerr_work)
>   queue_delayed_work(nvme_wq,
>     &ctrl->connect_work, 0)
>                                               nvme_remove_io_tag_set()
>                                               nvme_remove_admin_tag_set()
>                                             nvme_uninit_ctrl()
>                                         nvme_fc_connect_ctrl_work()
>                                           nvme_fc_create_association()
>                                             <-- use-after-free
> 
> This leaves connect_work running nvme_fc_create_association() while the
> tag sets are torn down and struct nvme_fc_ctrl is freed.
> 
> In addition, because nvme_do_delete_ctrl() does not wait for ioerr_work
> before calling nvme_remove_namespaces(), nvme_fc_delete_association() in
> ioerr_work can run concurrently with nvme_remove_namespaces(), racing on
> quiescing and unquiescing the I/O queues while scan_work is flushed and
> hardware queues are deleted.

Agreed. This is a real race. Other transports like nvme-tcp address this
issue by flushing error work and cancelling connect work in .stop_ctrl()
callback. The next patch in this series implementes .stop_ctrl to flush
fencing work. Pull .stop_ctrl() to this patch, have it flush ioerr_work
and cancel connect_work. This should address this issue.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261114030454.2836543-1-mkhalfella@purestorage.com?part=13
