Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669748;
	b=LKn7NLcKp/hleJbnkmIWlH/klYtJG8ILkIVuOYaAm/F6D9UCpE1pfZmbLtFkL9mDeEyD
	 JEfz9D5mwkobZB1LFPQMNUekGS4CpOvOOERV8618S+Wh1F8boqQC0tacazilEGR81D1x1
	 0tkZYPcZKl8sdTzaGAr/tOWmhGvVsRzZth1U9dvyKBLCaJEnptUyWd01UfgB0JxAJsIw2
	 hXPW2+hYxiFrXj3Z0Xzg2eZfV7J8+I5K5JfQq7XjMuS7Pi7UGmU2FeVbWGXq7oELzdYN4
	 MTdUp0ahRToMcQPjexcC+6eD0CPSx0ewLSwGVE13wdhg+yaVuQsTyja+CDnYOVPL0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=+kOdPHOm8T7MxQpUzznrcGlsXT3pbihvGwZYb3dB44E=;
	b=LMGFPnT+kEsSmB/Jpyh3sKtuiAymyCozsiTcABz22XfuZ50efKXgr02FHc/3VrmtJrGE
	 TnPNCrcncy7QaVS6fSdcZ0uTKmTvOzvKuDhSKNPgYXcKOQIakUmaJr6KcYFHQ+SvfrX2S
	 YxDqGoQaIVWFEoVXmVBTk2hI9hWmowCG0WiEdA2Mmg8nuo33mDncMlLAldYIkGQMGpy75
	 I3p7ytShNXnfR7Uda6woC6hApBfVmAh+Gms89WkB8oZZBaqgLXsWS509KPu7Q68jkKopf
	 RWgNn5uCvM6KsPYVY+yHaJoWQ4ypdo1O9Jw4fvaqu5mtYVxkBn/pEajGswUqqJIB7fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IKpdRPZl;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A2D606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 22:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IKpdRPZl
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso13779788eec.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 14:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798669747; x=1799274547; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+kOdPHOm8T7MxQpUzznrcGlsXT3pbihvGwZYb3dB44E=;
        b=IKpdRPZl0P2E/4LJMW5OyqqwRK4asMxFTL00JzG1FwkqqMsLjVU1MEQUIBq5GLaYS6
         xS1iJRUMcRaPl5rU9pwVXdW7IfKbQYUftiqtIpICSj5Mujgx9QRjeFEcywFxUI0daqVo
         9HGitFg8I6FVMPvcGMsUi4AQKOZt82CB406mj0++JMXHE53h29Nwuiob1qmyO73c/sYj
         uzoRjkru3K45gw+LYRWkm+Pv7nR0XdPuJLckSn5ibOR7ZE7V1GZKKdpk6lupxGDAGN0P
         ZYoAA4bk4Wfy6FwIcc/NdtQy0yVkO4K1BrxhD5D4wEbTMPwMBUH91E7zDP4iO5cJNEVK
         Z19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669747; x=1799274547;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+kOdPHOm8T7MxQpUzznrcGlsXT3pbihvGwZYb3dB44E=;
        b=c2q6XO//94sjehqzh6Lx4AkW/wc/K78X4s4LbJhI5coVH5t36ZdGAJCR1895VAgq9a
         Wc2v13FcKRzedCyNFPk7rVIwUBwzxacWRfOGPguGlDy4WL7QK+oycbyk6xTxtPD7N7Xh
         60ASupC/k+lfNgtYzr6MINsY/5Um5aaoljUCxJqnbm53UQdNm/kZvFFfcwcIyxzYDJpO
         NtoqZ/jo6U/I3Zu/tjLMQuHayX2dsdtXPqUneg20zxnO1c/I3CmFB/67bkrmUXYLNw69
         eawKHD2Kp4ZcLdJAwLT531jwjLapYX2QLR2c/oFgweUrNNVFSI2rvg9wMHUkSSKQPh+b
         rZfA==
X-Gm-Message-State: AB4q+uEDeReQKmeO/72mwExq0JnyRsNbPWa6CjFkyBAv27T/rvmWhg0q
	Hj9TaqtGmoYLsGbAKp9MpzR5YvTJZCQH4eBazuInz2IZpzR4XIFXqv94jbHuHZB1o7s8W0NbtJ5
	I7Tx4HhAsHshTyeFPnDO/CqLCI5c60P60X77H9NRSG2vvqZ9gVRk6P4VoAQSMgRjkOOKwj2emhx
	G1YB9F+5VsGYDKsTgdSrYhdUOUqlxSYXye7gIPKFNMLu9yZQvJGmSky3CF0jFp
X-Gm-Gg: AZFdTZcxdVaXwfZ5UR4kd3o62BBx2kl8yCc5UbPbOn4KUeTUA4ItS6okEcYOtJ4tr97
	W9PK62QW/sbzHp1AtzMJTZLYU7cnzAYcPuJsBxefllHQabN70DZ5R818VUz/7UECBCyNJLtbZW3
	98eXec6+sJ7Vas+Edp5sOWKikFy/pYW9tdV008X9EI+T/NUtQoh6TKDN6nMoOwcpEIdyGErIX10
	emetVi9e6FwI0D43eMXaKJzl1wVMbV0D6y6KiOopwb9DNcIZATYqhrQuw9bBhehF8lCGoRah94f
	Pb8aLKhpX+KcIpu25F/ffh5pbq7gD4SlFh+/iQOh0OzF1gT/xzNITOnkez84hDSWKI3KhrARL/D
	guvp9yg9SsUWMWG3QQK9ZhfcZ9/wHLrNuErK3wrYtyAGCh7/3PvauvbTNenbUs+jMhO8Ob8m1TG
	kfnENll4FQqkC0KELNRXceXWWPG98uNINzXTkpkgtDLfIiygXwPsJIF4ElKhujQwlog5QzXd/ua
	6pF89FZmPf/gfAiPRueJEkLpIrzEyU8GpSRwa7Kl6Lmn2bOkyXHp9TOCe2mkV6ZZK4dIo/zTqzV
	23qGxxLGTiq/DtfXTsxq75x67gJsU2yg00A9/ODAc9HUlt3ZThr8VgF6Sq7t0Wjww4zm6Rw=
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id 5a478bee46e88-38c6400f907mr26642068eec.6.1798669746771;
        Wed, 30 Dec 2026 14:29:06 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm50682353eec.6.2026.12.30.14.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:29:06 -0800 (PST)
Date: Wed, 30 Dec 2026 14:29:05 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 16/17] nvmet: Add support for CQT to nvme target
Message-ID: <20261230222905.GM1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-17-mkhalfella@purestorage.com>
 <sashiko-outbox-286867@kernel.org>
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
In-Reply-To: <sashiko-outbox-286867@kernel.org>

On Thu 2026-12-24 04:36:35 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] nvmet: NULL dereference of delete_ctrl() in
>   nvmet_subsys_attr_cqt_store()
> - [Medium] nvmet: sscanf() in nvmet_subsys_attr_cqt_store() wraps u16
>   and allows garbage
> - [Medium] nvmet: race between nvmet_alloc_ctrl() and
>   nvmet_install_queue() misses cqt
> - [Low] nvmet: data race on subsys->cqt in nvmet_subsys_attr_cqt_show()
> - [Low] nvmet: nvmet_subsys_attr_cqt_store() duplicates
>   nvmet_subsys_del_ctrls()
> - [Low] nvmet: missing configfs ABI documentation for attr_cqt
> - [Low] nvmet: sparse endianness mismatch in
>   nvmet_passthru_override_id_ctrl()
> --
> 
> commit f512deeea60247fbafed0ec025dcd2f10fd431e4
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Add support for CQT to nvme target
> 
> This commit adds Command Quiesce Time (CQT) support to the NVMe target by
> exposing a subsystem configfs attribute attr_cqt, copying it into new
> controllers for Identify Controller responses, and disconnecting existing
> controllers when attr_cqt changes.
> 
> > diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
> > index c60d6c8949d27..8a601858b3ab9 100644
> > --- a/drivers/nvme/target/configfs.c
> > +++ b/drivers/nvme/target/configfs.c
> > @@ -1817,6 +1817,41 @@ static ssize_t nvmet_subsys_attr_pi_enable_store(struct config_item *item,
> >  CONFIGFS_ATTR(nvmet_subsys_, attr_pi_enable);
> >  #endif
> >  
> > +static ssize_t nvmet_subsys_attr_cqt_show(struct config_item *item,
> > +					  char *page)
> > +{
> > +	return snprintf(page, PAGE_SIZE, "%u\n", to_subsys(item)->cqt);
> > +}
> 
> [Severity: Low]
> Can this plain read of subsys->cqt race with the plain store in
> nvmet_subsys_attr_cqt_store()?  Configfs allows concurrent reads and
> writes on separate open descriptors, so this triggers a KCSAN data race
> without READ_ONCE()/WRITE_ONCE() or locking.

This is not a real issue. cqt is a u16, so the read returns either the old or
the new value. Other attributes like attr_qid_max are read the same way. I
will leave this as is.

> 
> > +static ssize_t nvmet_subsys_attr_cqt_store(struct config_item *item,
> > +					   const char *page, size_t cnt)
> > +{
> > +	struct nvmet_subsys *subsys = to_subsys(item);
> > +	struct nvmet_ctrl *ctrl;
> > +	u16 cqt;
> > +
> > +	if (nvmet_is_disc_subsys(subsys))
> > +		return -EINVAL;
> > +
> > +	if (sscanf(page, "%hu\n", &cqt) != 1)
> > +		return -EINVAL;
> 
> [Severity: Medium]
> Can sscanf() with "%hu\n" silently wrap values above U16_MAX and ignore
> trailing characters?  Writing 65536 becomes 0 (disabling CQT), and inputs
> like "100ms" are accepted as 100.  Using kstrtou16(), as in
> nvmet_subsys_attr_vendor_id_store(), validates both range and syntax.
> 
> > +	down_write(&nvmet_config_sem);
> > +	mutex_lock(&subsys->lock);
> > +	if (subsys->cqt == cqt)
> > +		goto out;
> > +
> > +	subsys->cqt = cqt;
> > +	/* Force reconnect */
> > +	list_for_each_entry(ctrl, &subsys->ctrls, subsys_entry)
> > +		ctrl->ops->delete_ctrl(ctrl);
> > +out:
> > +	mutex_unlock(&subsys->lock);
> > +	up_write(&nvmet_config_sem);
> > +	return cnt;
> > +}

Right. nvmet_subsys_attr_cqt_store() now uses kstrtou16(), so values above
65535 and trailing characters are rejected.

> 
> [Severity: High]
> Can ctrl->ops->delete_ctrl(ctrl) trigger a NULL pointer dereference when a
> PCI EPF controller is attached to the subsystem?
> 
> nvmet_pci_epf_fabrics_ops in drivers/nvme/target/pci-epf.c does not set
> .delete_ctrl, yet nvmet_pci_epf_create_ctrl() adds the controller to
> subsys->ctrls via nvmet_alloc_ctrl().
> 
> Merely skipping a NULL delete_ctrl would also leave attached PCI EPF
> controllers reporting a stale ctrl->cqt, since ctrl->cqt is only copied in
> nvmet_alloc_ctrl().

Right, but this is not specific to attr_cqt. nvmet_pci_epf_fabrics_ops does
not set ->delete_ctrl, so writing attr_qid_max or attr_tbkas has the same
problem today. This should be fixed in pci-epf by adding ->delete_ctrl, in a
separate patch.

> 
> [Severity: Medium]
> Can a concurrent Admin Connect miss the delete_ctrl() disconnect and keep a
> stale ctrl->cqt?
> 
> CPU0                                CPU1
> nvmet_execute_admin_connect()
>   nvmet_alloc_ctrl()
>     ctrl->cqt = subsys->cqt
>     list_add_tail(&ctrl->subsys_entry, ...)
>     mutex_unlock(&subsys->lock)
>     up_read(&nvmet_config_sem)
>                                     nvmet_subsys_attr_cqt_store()
>                                       subsys->cqt = cqt
>                                       ctrl->ops->delete_ctrl(ctrl)
>                                         queue->nvme_sq.ctrl == ctrl (false)
>   nvmet_install_queue()
>     cmpxchg(&req->sq->ctrl, NULL, ctrl)  <-- survives with stale ctrl->cqt
> 
> Because nvmet_alloc_ctrl() drops subsys->lock and nvmet_config_sem before
> nvmet_install_queue() sets req->sq->ctrl, transport delete_ctrl() callbacks
> (such as nvmet_tcp_delete_ctrl()) do not find the in-flight controller.
> The controller then finishes connecting and reports the old CQT value.

Right, the window is there, but it is small and attr_qid_max and attr_tbkas
have the same one. The controller reports the old CQT until it reconnects. I
will leave this as is.

> 
> [Severity: Low]
> Could this reuse nvmet_subsys_del_ctrls(subsys) instead of open-coding the
> subsys->ctrls loop?  nvmet_config_sem is already held for write here, which
> excludes nvmet_alloc_ctrl(), so calling nvmet_subsys_del_ctrls() avoids
> duplicating the controller teardown loop.

Right. nvmet_subsys_attr_cqt_store() now uses nvmet_subsys_del_ctrls().

> 
> [ ... ]
> 
> > @@ -1859,6 +1894,7 @@ static struct configfs_attribute *nvmet_subsys_attrs[] = {
> >  	&nvmet_subsys_attr_attr_vendor_id,
> >  	&nvmet_subsys_attr_attr_subsys_vendor_id,
> >  	&nvmet_subsys_attr_attr_model,
> > +	&nvmet_subsys_attr_attr_cqt,
> >  	&nvmet_subsys_attr_attr_qid_max,
> >  	&nvmet_subsys_attr_attr_ieee_oui,
> >  	&nvmet_subsys_attr_attr_firmware,
> 
> [Severity: Low]
> Should /config/nvmet/subsystems/NAME/attr_cqt be documented in
> Documentation/ABI/stable/configfs-nvmet alongside the other subsystem
> attributes (including its millisecond units, default value, and controller
> disconnect behavior)?

Right. attr_cqt is now documented in Documentation/ABI/stable/configfs-nvmet.

> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
> > index 9f5d0e7284122..cfc5a4fc6ac60 100644
> > --- a/drivers/nvme/target/passthru.c
> > +++ b/drivers/nvme/target/passthru.c
> > @@ -106,7 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
> >  		goto out_free;
> >  
> >  	id->cntlid = cpu_to_le16(ctrl->cntlid);
> > -	id->cirn = id->ciu = id->ccrl = 0;
> > +	id->cirn = id->ciu = id->ccrl = id->cqt = 0;
> >  	id->ver = cpu_to_le32(ctrl->subsys->ver);
> 
> [Severity: Low]
> Does chaining this assignment across __le16 (cqt), __u8 (ccrl, ciu), and
> __le64 (cirn) trigger sparse type mismatch warnings under make C=1?
> Evaluating (id->cqt = 0) yields restricted __le16, which is then assigned
> to __u8 id->ccrl; zeroing each field separately avoids the sparse warnings.

Right. Each field is now set to 0 on its own line.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=16
