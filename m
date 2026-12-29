Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582152;
	b=MiOLgpfNa3x5cfGdWiCkYqoDaXic8aaX5rOuzwxLE5FIr70vvq9jH+wn7PBLDKJdtH9L
	 Mi/rcVBe3m9tq7ZT0X89luB0sMXZ1OuFhNjt0gGRi/GxjuLySIba0rjRK8KNJD5o6bg9U
	 BlxBmrpBt1CORyrr56S9lqFo4X1nHnHmHgtqZ6X+3b6QpzRJYqXIFfC6MAAhSFEt4ls1Z
	 qZaJpHOuxiwM8LfeRv+0BxBXUmM+7WY5VTCrHxMvcIdqHdUc+mCkULEdakwRmgVoPvJtJ
	 Yxc+mOTai2mOnksqpp+1nuGIxQafLFMlBGe9NoaUmMZuSGN9kGdx1vahn73lZUnFr/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=ekSLeWnGfkg1u4zZNcj2Rplhy3PIrox+l4a6wxpCoag=;
	b=5R+x/VE/a0YJ+ukFBYWUyzJfRcQiZ0MSoFdR9S3ejP4nlZ2PmSletO5kx6oY52T36mcZ
	 aTnUoW2C1UWFr9GWW192SKS9YpWrs0ywA4e7jLEJ3qxhQty/nEvC9UnO7BhbdLTPkn38q
	 TclflVDqhAxJw0KasGyrHwMOh7TdJjAsbogP0bJLbIvQbNhDC+7hi0EGzQ39w3Z55NQut
	 wcQOskic1FgjE9+8uGc390a1iNk2PglhtpZ1pF8Tv7bmwTAkQ/ebASoBXT4AeU/2vuMN9
	 gnJ5OfBLewQJ8cFH7TdxeoPGI6pwR89St9Bb/ODm82ADEJNz1SYEZfNAYDj1GAEn8qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="VS/AIAtj";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119D5606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 22:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VS/AIAtj
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso12625880eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 14:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798582151; x=1799186951; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekSLeWnGfkg1u4zZNcj2Rplhy3PIrox+l4a6wxpCoag=;
        b=VS/AIAtjhHv2Sd90xLwEO7thPARDhk6FUMSq/TI+S65I3h2DWFfbaVjHdv/N8aNus4
         fkU17sFDH8aUwZ1w/UjlxC2bz3YDIRRlYstPnSs33keICGD+8jNvlNqbvVZJVmylzIGm
         Rqwp/U+TpAQ2MYpo7uC31Hj3awsu1tIHP9O2IW6ZPY+Ul0a60+Y0dFIhpaPFzNqq5/tP
         r8noo3q3gu2pTyCM/fNENoKKktyxqKCkiX8Hwzc+3p8TzRGrc7NK3gu0dFfrP0g8OGYT
         0tTSC/Yb7GggUBY6LYOKJ9GbKq8BsK5iieScSXgx+UMcQw/9znGZJ/26Qu9i1wcOXyEq
         68QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582151; x=1799186951;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ekSLeWnGfkg1u4zZNcj2Rplhy3PIrox+l4a6wxpCoag=;
        b=FkgoOnwCafkm2cP8A5cqVBrveYap4hByKXONL0XJd+qsWL2dWrPVIaWeXwUFDvrvWE
         vdM8tCTkqN9j6o1Rp+vsZ7BEzrX1gLtyXFvs7NOQYVyCS3qGS5qiWvQuQskZBItnVFgG
         F+6d8EObNc+5QlHAUhn1fC+7YEnELhQ5FSV7iJHiJFr0Had2jJ0ds8CeA5cmDcled+k7
         4HvUr32lydE5ieRYfGGIbEiBdipYlUc/XQMih219iXoQvlGFz/4Br49PX8K/rFvEf3vn
         bF6a4/LlauP8eMGZ0rhZ1SC2K9pzqaYVtjfejMxuDQWFLTX96MkZoKNt8wv9lAnO2LX/
         AwWA==
X-Gm-Message-State: AB4q+uETBhNsvIVLKYPVQrSerYsQjGWh7ueef5Qe7xqnH/j5tBQt3xDj
	8211tvi80OBiIPbd6E2NxDwWpRCbtlZDmzuMN//LV/26/dXF1Z+Wylq8LguKn7CQiv6jykehxiP
	mzs28iqDCQl2Lrq1igsZhBDSHDlptpzFtfL3Iuan1I7xxKfeeYjrxt/bBaa/YhnqE8oXFVu3B6y
	ehY7R+vVxbHEIFtspb2kiOZqES4xX6H+zsvQeztyc90TdW4b7G3rjniP4ezOaW
X-Gm-Gg: AZFdTZdPYqKQAXtf5cDwFd3h3rsV1b/MqS7NUv7Gaa6MD0qj56CYZITU8lo5eQJrGpw
	/69JoU6amFOzq/c9yz0FpRYtK5wTcE5AirlgnWJKtzabUAhDu5IobC+8PyfW7AtQt1jhp0ao/31
	Cdkz1HWjN9oHHX+F3iIz6mFXxok9iXuLyrJJr/QD0L73Bak6twhmyj+xGm3eeKSWj7CzXtHs+r9
	hWcMj+5sVkvjQubOY8kVxHksOm20lb2kPpp5tQxAsKRryhazN9HUed7zYfE/j1/iRlZUf79k5bJ
	gcL2mJbPMD3PL7JUmllSko9oLz9LI3GFpB2gtbbYDX1HlhadJGVAnyw4MRDShzcMkEJeoMPzgdt
	qc7JzxZJaycUsI7luVC6YCtsHoz6u3jzt00Z8NsE7bdibeh8Ru1VhYUF764GGPaObZ0/a/6DCcN
	y+6zj/4oUeo1SmS0FBYj1VavuR+UnGTe2+BIYYqvbXnF+0gbDyoxU7VU7j+Ne7RwemVa6VDFXiL
	WpljcdZBu1GFxe82ksNuLU8FWcmHkXOuoyQkznJgA8dJcLrfbeV+idt8eNSfl1NzY6HY3wEkGCQ
	2RdjJ4XodTWHfJ8JNnmjpphptOwfkb63FNwvx26Kiud2/Kl0MEWdY0SZtoiYwmML0y6E+z3y9W9
	IbpxJiSVgBx6LWNoTog==
X-Received: by 2002:a05:693c:8844:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38b1834595emr25662313eec.9.1798582150441;
        Tue, 29 Dec 2026 14:09:10 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm83509623c88.4.2026.12.29.14.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:09:10 -0800 (PST)
Date: Tue, 29 Dec 2026 14:09:07 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 09/17] nvme: Implement cross-controller reset
 completion
Message-ID: <20261229220907.GF1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-10-mkhalfella@purestorage.com>
 <sashiko-outbox-286860@kernel.org>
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
In-Reply-To: <sashiko-outbox-286860@kernel.org>

On Thu 2026-12-24 04:30:12 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] nvme: stopping or resetting source ctrl strands waiters on
>   ctrl->ccr_list
> - [Medium] nvme: nvme_ccr_work() error exits leave CCR completion AEN
>   masked
> - [Low] nvme: nvme_ccr_work() clears completed CCR entries beyond first
>   log page
> - [Low] nvme: nvme_ccr_work() allocates uninitialized log buffer via
>   kmalloc_obj()
> - [Low] nvme: missing break in nvme_ccr_work() inner ccr_list loop under
>   spinlock
> --
> 
> commit 0a610b12be4899cb4c7ce1591ec3097e05f81edb
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme: Implement cross-controller reset completion
> 
> This commit enables the CCR completion AEN and adds ctrl->ccr_work to read
> the NVME_LOG_CCR log page and complete matching entries on ctrl->ccr_list.
> 
> > diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> > index f6fa30c696f11..4cfb95922d8cb 100644
> > --- a/drivers/nvme/host/core.c
> > +++ b/drivers/nvme/host/core.c
> 
> [ ... ]
> 
> > @@ -5111,6 +5112,51 @@ static void nvme_get_fw_slot_info(struct nvme_ctrl *ctrl)
> >  	kfree(log);
> >  }
> >  
> > +static void nvme_ccr_work(struct work_struct *work)
> > +{
> > +	struct nvme_ctrl *ctrl = container_of(work, struct nvme_ctrl, ccr_work);
> > +	struct nvme_ccr_entry *ccr;
> > +	struct nvme_ccr_log_entry *entry;
> > +	struct nvme_ccr_log *log;
> > +	int num_entries, ret, i;
> > +	unsigned long flags;
> > +
> > +	if (nvme_ctrl_state(ctrl) != NVME_CTRL_LIVE)
> > +		return;
> > +
> > +	log = kmalloc_obj(*log);
> 
> [Severity: Low]
> Should this use kzalloc_obj(*log) instead of kmalloc_obj(*log)?
> 
> nvme_get_log() submits a REQ_OP_DRV_IN command, which nvme_tcp_data_in_short()
> and RDMA nvme_rdma_process_nvme_rsp() do not validate for short transfers.  If
> a target returns NVME_SC_SUCCESS with fewer than sizeof(*log) bytes, log->ne
> and log->entries[] are read from uninitialized heap memory.

Yes, I changed it to kzalloc_obj().

> 
> > +	if (!log)
> > +		return;
> > +
> > +	ret = nvme_get_log(ctrl, 0, NVME_LOG_CCR, 0x01,
> > +			   0x00, log, sizeof(*log), 0);
> > +	if (ret)
> > +		goto out;
> 
> [Severity: Medium]
> Does returning silently on allocation or nvme_get_log() failure leave the CCR
> completion AEN permanently masked on this controller?
> 
> Once the target sends NVME_AER_NOTICE_CCR_COMPLETED, nvmet_aen_bit_disabled()
> masks NVME_AEN_BIT_CCR_COMPLETE until a successful NVME_LOG_CCR read with
> RAE=0 clears it.
> 
> Because nvme_handle_aen_notice() is the only place that queues ctrl->ccr_work,
> a single transient kmalloc_obj() or nvme_get_log() failure stops all future
> CCR completion AENs until reset, stalling later CCRs for ictrl->kato and
> letting completed entries accumulate on the target.

Yes, but this is not specific to CCR. ANA change AEN works the same way,
if reading the log page fails the AEN stays masked until the controller
is reset. If this happens, a CCR that uses this controller times out and
we try another path. I will leave this as is.

> 
> > +
> > +	spin_lock_irqsave(&ctrl->lock, flags);
> > +	num_entries = min(le16_to_cpu(log->ne), NVMF_CCR_PER_PAGE);
> 
> [Severity: Low]
> Can passing lsp=0x01 in a single-page read clear completed CCR entries beyond
> NVMF_CCR_PER_PAGE before the host reads them?
> 
> If a target holds more than 511 entries in NVME_LOG_CCR, lsp=0x01 clears
> completed entries at index 511 and above while clamping num_entries to
> NVMF_CCR_PER_PAGE discards them unread, leaving matching waiters on
> ctrl->ccr_list to time out after ictrl->kato.

This can not happen in practice. CCRL is 8 bits, so a controller can not
have more than 255 CCRs in progress, and completed entries are cleared
every time the log page is read.

> 
> > +	for (i = 0; i < num_entries; i++) {
> > +		entry = &log->entries[i];
> > +		if (entry->ccrs == NVME_CCR_STATUS_IN_PROGRESS)
> > +			continue;
> > +
> > +		list_for_each_entry(ccr, &ctrl->ccr_list, list) {
> > +			struct nvme_ctrl *ictrl = ccr->ictrl;
> > +
> > +			if (ictrl->cntlid != le16_to_cpu(entry->icid) ||
> > +			    ictrl->ciu != entry->ciu)
> > +				continue;
> > +
> > +			/* Complete matching entry */
> > +			ccr->ccrs = entry->ccrs;
> > +			complete(&ccr->complete);
> > +		}
> > +	}
> 
> [Severity: Low]
> Can this loop break after calling complete(&ccr->complete)?
> 
> nvme_validate_cntlid() enforces unique cntlid values per subsystem and each
> ictrl runs one nvme_issue_wait_ccr() at a time, so at most one entry on
> ctrl->ccr_list matches (icid, ciu).  Breaking on match avoids scanning the
> rest of the list under the IRQ-disabled ctrl->lock.

Yes, I added the break.

> 
> [ ... ]
> 
> > @@ -5381,6 +5430,7 @@ void nvme_stop_ctrl(struct nvme_ctrl *ctrl)
> >  	nvme_stop_failfast_work(ctrl);
> >  	flush_work(&ctrl->async_event_work);
> >  	cancel_work_sync(&ctrl->fw_act_work);
> > +	cancel_work_sync(&ctrl->ccr_work);
> >  	if (ctrl->ops->stop_ctrl)
> >  		ctrl->ops->stop_ctrl(ctrl);
> >  }
> 
> [Severity: Medium]
> As reported by Daniel Wagner on v6 [1], does cancelling ctrl->ccr_work here
> without waking pending entries on ctrl->ccr_list strand waiters in
> nvme_issue_wait_ccr()?
> 
> When a source controller leaves NVME_CTRL_LIVE due to reset, deletion, or
> transport error recovery (which tears down the admin queue without calling
> nvme_stop_ctrl()), the target discards its pending CCRs so no completion AEN
> will ever arrive.
> 
> Because neither nvme_stop_ctrl(), nvme_uninit_ctrl(), nor nvme_ccr_work()
> fails and completes ctrl->ccr_list entries, waiters block for up to
> min(ictrl->kato, deadline - now) while pinning sctrl and sctrl->admin_q
> instead of immediately failing over to another source controller.
> 
> [1] https://lore.kernel.org/r/207f5a00-7fee-4ea5-b541-38424d4766bd@flourine.local
> 

This was discussed on v6 [1]. The wait is bounded, so this only delays
trying another path. Failing pending CCRs when the source controller
leaves LIVE is an optimization that can come in a later patchset.

[1] https://lore.kernel.org/all/20261021181656.GV2931-mkhalfella@purestorage.com/

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=9
