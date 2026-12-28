Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497698;
	b=1a39qqWzWKViBmCPRoY8zNpaJj65fIeTnRXJnWX6JSEX6fSkIyeyO7OYcYg/on/Gh5IR
	 C5WJEAhTjNy+E0dQZfbwJXRCy0mH1Oj8axdx1f0iSml8/AVdqGpOIVCjE63HhZ91Vq9J7
	 RvVlG3iXxtVq5FvmMsZwR+zf858t456fmNhJT4x1g8MgV3fJK20cHd8nYpf0RQNvhFWSz
	 YWiyI+vbvH1MxIJc3nj51xTEBWL6dHXmzpkzrUzwKj/8BwYLHqsNIe6qgvZTJHnIriGEz
	 zsqPhlsgSSBM/7soh35IyCG/5WuV7Xrf5DxjdnouCsy0eu7dtfNoa3A0kPOg6IvYrnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=K2sGoSgPiQ4QVIblzRQwvinNO1rKXgTPf85XdrfkGSA=;
	b=n0D2bpy+ZBMcfmxRcQpeLwd7Ng3iSgf3RiU9VWF0YYk8cCFuSBRvz2HqDeOzyTRFnQ5R
	 vvBpjnisN4NnQBac8rnvvdEYGIR3rzW4qnEcJT55oceV2Hgwz2/fp7QNfw0rItxrQJCmV
	 Fqvv2kr+pR+of6B7XbpU3aI9IIGq/NdQ+ukM2z023T0TdpUq7KFGKRl0rkenqaKjQp3bo
	 QxTx1FqXlIJCI8IaeZ7TyNYy70rDPyApg4eTtFIDvoHi4ZGhS5qzCAOt8E1U5UGXXatYl
	 dbBP7TICaZ/+SeAavu//khViQikCAwpQKRzwueotT7KMZn++VbQnGvWU4mA+J4y4eRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=E504n6Bs;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA1F606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 22:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=E504n6Bs
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so8831289eec.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 14:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798497697; x=1799102497; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2sGoSgPiQ4QVIblzRQwvinNO1rKXgTPf85XdrfkGSA=;
        b=E504n6BsP6/Xd2txMUuLBCdc0TVTTqEHgfZEIuX8KilJDs2IsQAg0YpqsCodzO//gI
         89sfcRslxA8O4Hc7y1EX3upKqe+HhrR+Yx9+uUND3DumcLySY+pIR+8x08G1Ee/BZqWu
         FDkuMcSytqPE57VE79DYyjIM3KvMDBAp+gNaqrIIjTvNk60MX2gJWvfL9MxrAGalz6hq
         PRPULUkQGGb3ZC/PoqH7y0NS4o0B6Jvm3DgVmOmJwT7WVIyyHiObEDYU6+6q8QVdmfnV
         BuF0vZLCKOCkvWIHjuTyOPIZiY+LXMtDAFC8DfAhL8kK1BH1QP6EqhfaNfbyDxmMKx6f
         lHOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497697; x=1799102497;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K2sGoSgPiQ4QVIblzRQwvinNO1rKXgTPf85XdrfkGSA=;
        b=A31ZRzsN5Iq/SdGvhWTjiMTTd3qxWenBaWAsQMI6vGgepH4WixehFhksE601FGV3We
         pl57+V4oF+clUWp3RSxhSBPcnWcXflIbRzMoAwnqpEc7AkCPuHM6qn60EsQpHrEzl9x4
         zTOmEWXE43ViWk12bLVfibWltmZN6d01rJJmto0w45eDd2q0E0ar6KMbnx2OA1clW+bT
         Y4/6VqKklWNO8+DUcvdHbo+STWl7ir2AMDc/5Sof5FNaRWmnSVTXG8QMuAHQUoMu7qI4
         ftec+tPpu+W6SA+tBAwbTq5NGuj9ViMo6GeE/xJiziMQYK6Z6xfl+ZcV6LSXewPV0eel
         KwZA==
X-Gm-Message-State: AB4q+uHIFkDH4CjY80q/zjT5W6MymE2kXC4M9qrTM9W+rLIbdCHBuvDG
	5oRs+JW0FAcXa4r0UsRgxGxjh7vOsuKY62WObej0Z8t02Kle25wMbeEIzYmyCCeWSvgk0tD+ghN
	R/CT+14bCeub0ftUmrg5U20eKSg5nQgGfnrOIaLD6xRycfYmDFgvYFKtJS9OtOigpnriL9eIoCi
	7+Clu0aZoCJMQymeINHE4z2ItFDz6HURwISw5zUuVgNYi7oD9FpgW+RZa+pvBh
X-Gm-Gg: AZFdTZfkfhQ78RpCligrOwEg15aKIA5rSECIdIVA0GU3AvZetMNUYeK7arPa4RA4bPi
	MvF8sq+PlONWoGZT43kdi/DrnoSuZgSS4ToB8fRQD2d8Jj89+3xeAkVNzybiLY/+yIOhC95Kdhn
	fUgpBFMSwc1aK33U8gXREDotWzoeZUb+bBD7i+BMjynlqg6d/6LvBLeOGkB4PiEeD36UyiFFtsc
	XnD6OIgTR2sViXC8SZh+4GzvyYwX0VxiMUSZhORF06fG6nPLbpdAdAo0M0vUu4b6QyiE7370m4V
	n3TSDGOa19cKfWTjFtp/29ueIwIuY/Q+nBCOMwsL8HY6o0JCw+r7ggS5ZgC72eOnwJ5ES1zV1Ox
	D3eQNwvfl+eLUT6ogRTsYEcr6LiEVIwaRnpKuqhrVAJNEHV+11RwTrnDZWs5+7B3WK684uf9UsB
	fdBVt7DtYBvSKDDNz0hCGzAx7LanevoIZBnj/px0RMBPISdUNJLs/o08MrtVOSka1S8a1baZrXp
	7gLEn3b8FnRdmUqE0hwDfMdyIEyn/WSlGdaih5h9Q1FzQBcZpAG/PnJ8nuyBCdCugXi9AaZBQFi
	yM18ph9yyAnUtnt1uQ1LqFd14b1MKLKikdwf3LmTneOJCyR2yT7ozgKwdexN3PUC0DANZejL5nD
	GjoZFo1nQCRwEFgwq
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr29930966eec.11.1798497696254;
        Mon, 28 Dec 2026 14:41:36 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm66850911eec.0.2026.12.28.14.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:41:35 -0800 (PST)
Date: Mon, 28 Dec 2026 14:41:34 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 05/17] nvmet: Send an AEN on CCR completion
Message-ID: <20261228224134.GE1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-6-mkhalfella@purestorage.com>
 <sashiko-outbox-286858@kernel.org>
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
In-Reply-To: <sashiko-outbox-286858@kernel.org>

On Thu 2026-12-24 04:28:08 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvmet: unbounded ctrl->async_events growth via repeated CCR
>   completions
> - [Medium] nvmet: stuck CCR AEN mask bit on
>   nvmet_add_async_event_locked() OOM
> - [Low] nvmet: missing NVME_AER_NOTICE_CCR_COMPLETED in
>   nvmet_async_event tracepoint
> - [Low] nvmet: passthru controllers do not mask CCR AEN in oaes or AEN
>   features
> --
> 
> commit ce66398147e7dcc4cef135f7fff8d100573b6363
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Send an AEN on CCR completion
> 
> This commit splits nvmet_add_async_event() into a locked helper and queues a
> CCR completion AEN to source controllers when a targeted controller is torn
> down.  It also enables NVME_AEN_CFG_CCR_COMPLETE in NVMET_AEN_CFG_OPTIONAL
> and clears the CCR AEN mask bit when the CCR log page is read.
> 
> > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > index b18a49a962b45..1917e93d1726a 100644
> > --- a/drivers/nvme/target/admin-cmd.c
> > +++ b/drivers/nvme/target/admin-cmd.c
> > @@ -654,6 +654,7 @@ static void nvmet_execute_get_log_page_ccr(struct nvmet_req *req)
> >  	/* Cleanup completed CCRs if requested */
> >  	if (req->cmd->get_log_page.lsp & 0x1)
> >  		nvmet_ctrl_cleanup_ccrs(ctrl, false);
> > +	nvmet_clear_aen_bit(req, NVME_AEN_BIT_CCR_COMPLETE);
> >  	mutex_unlock(&ctrl->lock);
> 
> [Severity: High]
> Can repeated CCR completions cause unbounded growth of ctrl->async_events?
> 
> If a remote host connects a source controller without submitting any
> Asynchronous Event Request commands, each CCR completion allocates a
> struct nvmet_async_event in nvmet_add_async_event_locked() and leaves it
> queued on ctrl->async_events.  Issuing Get Log Page for NVME_LOG_CCR with
> lsp bit 0 set and RAE=0 cleans up completed CCRs and clears
> NVME_AEN_BIT_CCR_COMPLETE in ctrl->aen_masked without removing or
> deduplicating the already-queued CCR AEN.
> 
> Repeating controller connect, CCR, and Get Log Page cycles lets a remote
> NVMe-oF peer accumulate an unbounded number of struct nvmet_async_event
> allocations on ctrl->async_events for the lifetime of the source controller,
> eventually exhausting target memory.

A CCR completion AEN is only queued when an impacted controller is
freed, and NVME_AEN_BIT_CCR_COMPLETE suppresses further ones until the
host reads the CCR log page with RAE=0. Each additional queued AEN
therefore costs the host a connect of a new controller, a CCR that
tears it down, and a Get Log Page. That is far more work for the host
than the small event it leaves behind on the target, and the events
are freed when the source controller goes away.

> 
> > diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> > index dff94e625597e..b313009182bb1 100644
> > --- a/drivers/nvme/target/core.c
> > +++ b/drivers/nvme/target/core.c
> 
> [ ... ]
> 
> > @@ -2034,6 +2042,18 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
> >  }
> >  EXPORT_SYMBOL_GPL(nvmet_alloc_ctrl);
> >  
> > +static void nvmet_ctrl_notify_ccr(struct nvmet_ctrl *ctrl)
> > +{
> > +	lockdep_assert_held(&ctrl->lock);
> > +
> > +	if (nvmet_aen_bit_disabled(ctrl, NVME_AEN_BIT_CCR_COMPLETE))
> > +		return;
> > +
> > +	nvmet_add_async_event_locked(ctrl, NVME_AER_NOTICE,
> > +				     NVME_AER_NOTICE_CCR_COMPLETED,
> > +				     NVME_LOG_CCR);
> > +}
> 
> [Severity: Medium]
> Does this leave NVME_AEN_BIT_CCR_COMPLETE stuck in ctrl->aen_masked if
> nvmet_add_async_event_locked() fails to allocate?
> 
> nvmet_aen_bit_disabled() sets NVME_AEN_BIT_CCR_COMPLETE in ctrl->aen_masked
> via test_and_set_bit() before nvmet_add_async_event_locked() runs.  If
> kmalloc_obj(*aen) fails, nvmet_add_async_event_locked() silently returns
> void, so no AEN is delivered and all future CCR completion AENs on that
> controller are suppressed until the host independently reads NVME_LOG_CCR
> with RAE=0.

This is the same as the namespace attribute and ANA change AENs.
nvmet_ns_changed() and nvmet_send_ana_event() also set the mask bit
with nvmet_aen_bit_disabled() before nvmet_add_async_event(), which
does not report an allocation failure. If nvmet should unmask the event
on allocation failure, that should be done for all AEN types.

> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
> > index 46e88811e0d57..108bf65860c81 100644
> > --- a/drivers/nvme/target/nvmet.h
> > +++ b/drivers/nvme/target/nvmet.h
> > @@ -45,7 +45,8 @@
> >   * Supported optional AENs:
> >   */
> >  #define NVMET_AEN_CFG_OPTIONAL \
> > -	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE)
> > +	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE | \
> > +	 NVME_AEN_CFG_CCR_COMPLETE)
> 
> [Severity: Low]
> Should passthru controllers mask NVME_AEN_CFG_CCR_COMPLETE in AEN features
> and id->oaes?
> 
> Passthru controllers do not support CCR: nvmet_passthru_override_id_ctrl()
> zeroes id->cirn, id->ciu, and id->ccrl, and nvmet_parse_passthru_admin_cmd()
> rejects nvme_admin_cross_ctrl_reset.  Because nvmet_alloc_ctrl() initializes
> ctrl->aen_enabled from NVMET_AEN_CFG_OPTIONAL and passthru handles
> NVME_FEAT_ASYNC_EVENT Get/Set Features locally via NVMET_AEN_CFG_ALL,
> passthru controllers now report NVME_AEN_CFG_CCR_COMPLETE enabled by default
> and accept setting it.
> 
> nvmet_passthru_override_id_ctrl() also does not clear
> NVME_AEN_CFG_CCR_COMPLETE from id->oaes when the underlying controller
> supports CCR, exposing contradictory capability reporting to hosts.

Agreed, I will clear NVME_AEN_CFG_CCR_COMPLETE in
nvmet_passthru_override_id_ctrl(), like CIU, CIRN, and CCRL.

> 
> > diff --git a/include/linux/nvme.h b/include/linux/nvme.h
> > index 898d7464e8538..d1736668c5f4f 100644
> > --- a/include/linux/nvme.h
> > +++ b/include/linux/nvme.h
> > @@ -873,12 +873,14 @@ enum {
> >  	NVME_AER_NOTICE_FW_ACT_STARTING = 0x01,
> >  	NVME_AER_NOTICE_ANA		= 0x03,
> >  	NVME_AER_NOTICE_DISC_CHANGED	= 0xf0,
> > +	NVME_AER_NOTICE_CCR_COMPLETED	= 0xf4,
> >  };
> 
> [Severity: Low]
> Should aer_name(NVME_AER_NOTICE_CCR_COMPLETED) also be added to
> TRACE_EVENT(nvmet_async_event) in drivers/nvme/target/trace.h?
> 
> nvmet_async_events_process() logs delivered AENs through
> trace_nvmet_async_event(), where __print_symbolic() maps every other
> NVME_AER_NOTICE_* value; without this entry it prints the raw 0xf4 hex value
> instead.

Good point. I will add NVME_AER_NOTICE_CCR_COMPLETED to the tracepoint.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=5
