Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400740;
	b=XwGEYJvT0HgNyxFZeHyRtrexdn+x5fT61tLvZJNfwdi45pWdX6pa5ly3vLy+1JUsqUVa
	 mkEDHwV5W+yiOEzNhVl5+RbckO6UZPMWkZ7zKo8g0fATf8JterbNcVwo5g9qp+uob3uU8
	 XVzimej2ZfzIj1omNyNY3ia9lSCtbRZOUgZPvEq8pNkjKZPo8hoU38yWEwkZSsiP9DRvP
	 /MaSHUjL9bTHkvtuOypLmY+nVeiGWZUcleI647c5ytmqeVfthD7CKC2qPf6t1ktRIya4G
	 p7CY4nNHK0fNfKBBR3x5uBTJbp4pvdomQpNuj9/4G3q2wCzHgVBpK3WquhtzJOKc1FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400740;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wNpWbLim65ynZP5m24kMIewBcR/DS6OG1Nr8yjNC16I=;
	b=r+ZGUmi2oc/wqYiT1g8vZQnos6wLKt0bWd3Wtp4ldICHUfzx2eNmuoR86S6rQO3J3CCN
	 ZbUNIi5UVhzIGhtNjRBDTEEP1BnfSgwwO+FSiMJj7x+92CLNBPXY04qQOJp4KH8JyDyIn
	 GSILvG0AhlozoR21FqU6GNyCm2O0ufdZ9hctD5UfalDR3fzAmityKYSH53a8AJSEEAeJo
	 Bfvd8pW8H5GzHMK5Sd8qoehXVFQguHy//Bo8hTrh7fhMMX8P4l9IQgnypfvYctum7jbbe
	 sv4c5K265Vl5O0Op2jdjys16EruKw9Wj3idTdk1+dcpu6rI+1xuD87c29LAqEZRlCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=fdyPNgTQ;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C48B606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 05:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C48B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=fdyPNgTQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797400735; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=wNpWbLim65ynZP5m24kMIewBcR/DS6OG1Nr8yjNC16I=;
	b=fdyPNgTQ1wjWbX7lAsGpfoS1S3AbVVuuF8jFPEkX4gCFW59BSEHQ39lXbMdHHDcHIKQ6F24kyJM8+pix2ziLBY4Mzaihzrc0eLJM/U7yz43sFN6hYLJP7aPCNyi/ij6y67qHTYj+zFACt0C5YTQqYma8DVjECvr3/uCJPBGm7kg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XHWudw6_1797400733;
Received: from 30.178.68.239(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHWudw6_1797400733 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 13:58:55 +0800
Message-ID: <74870af1-825d-42f1-bcc5-2c9a3645034f@linux.alibaba.com>
Date: Wed, 16 Dec 2026 13:58:52 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/5] nvme: multipath: update the ANA state of a
 namespace path under ana_lock
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261216035925.3972285-1-kanie@linux.alibaba.com>
 <20261216035925.3972285-5-kanie@linux.alibaba.com>
 <sashiko-outbox-272053@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-272053@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/16 12:11, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] nvme: unlocked clear_bit(NVME_NS_ANA_PENDING) in
>   nvme_finish_ns_ana_state()
Fixed in v4.
> - [Low] nvme: Fixes tag cites 0d0b660f214d instead of 489dd102a2c7
Changed in v4.
> - [Low] nvme: Cc stable fix ordered after and dependent on tracepoint
>   commit
I will change this patch to unmber 3 in v4.
> --
>
> commit 8b9b6289ba33bde74a55d1a3e61d5855ae90dca2
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
>> nvme: multipath: update the ANA state of a namespace path under ana_lock
>>
>> The ANA state of a namespace path is written from two places: by the
>> ANA log update, which runs with ctrl->ana_lock held, and by
>> nvme_mpath_add_disk(), which looks the state up under the lock but
>> applies it after releasing the lock.  When a namespace is added while
>> an ANA log update is in flight, nvme_mpath_add_disk() can overwrite
>> the newer state with the one from its earlier lookup, and the
>> nvme_ana_state event then reports the state from before that update as
>> the old state.
>>
>> Apply the state under ctrl->ana_lock in nvme_mpath_add_disk() too.
>> Only the state itself is written there: nvme_mpath_set_live() can
>> issue I/O to the namespace, so the path is activated for the new state
>> after the lock is released.
>>
>> Fixes: 0d0b660f214d ("nvme: add ANA support")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
> [Severity: Low]
> In 0d0b660f214d ("nvme: add ANA support"), nvme_mpath_add_disk() still
> updated the ANA state while holding ctrl->ana_lock.  The unlocked update
> was introduced later when nvme_lookup_ana_group_desc() was split out.
> Should this trailer instead be:
>
>   Fixes: 489dd102a2c7 ("nvme-multipath: fix deadlock between ana_work and scan_work")
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index 29b659177c251..a907036610b3c 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
>> @@ -905,7 +905,11 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
>>  	return 0;
>>  }
>>  
>> -static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>> +/*
>> + * Must be called with ctrl->ana_lock held: the old state read here has to be
>> + * the one this update replaces, even when another ANA log update is in flight.
>> + */
>> +static void nvme_set_ns_ana_state(struct nvme_ana_group_desc *desc,
>>  		struct nvme_ns *ns)
>>  {
>>  	enum nvme_ana_state old_state = ns->ana_state;
>> @@ -916,6 +920,10 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>>  	ns->ana_state = new_state;
>>  	if (old_state && old_state != new_state)
>>  		trace_nvme_ana_state(ns, grpid, old_state, new_state);
>> +}
> [Severity: Low]
> This patch carries Cc: stable@vger.kernel.org, but this hunk depends on
> the trace_nvme_ana_state() and old_state context added by commit
> "nvme: add a tracepoint for ANA state changes" earlier in the series,
> which is not marked for stable.  Ordering this fix before the tracepoint
> patches would let it backport cleanly without conflicts on stable trees.
>
>> +
>> +static void nvme_finish_ns_ana_state(struct nvme_ns *ns)
>> +{
>>  	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
> [ ... ]
>
>> @@ -1490,10 +1500,12 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  		mutex_lock(&ns->ctrl->ana_lock);
>>  		ns->ana_grpid = le32_to_cpu(anagrpid);
>>  		nvme_parse_ana_log(ns->ctrl, &desc, nvme_lookup_ana_group_desc);
>> +		if (desc.state)
>> +			/* found the group desc: update */
>> +			nvme_set_ns_ana_state(&desc, ns);
>>  		mutex_unlock(&ns->ctrl->ana_lock);
>>  		if (desc.state) {
>> -			/* found the group desc: update */
>> -			nvme_update_ns_ana_state(&desc, ns);
>> +			nvme_finish_ns_ana_state(ns);
>>  		} else {
>>  			/* group desc not found: trigger a re-read */
>>  			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
> [Severity: Medium]
> Can nvme_finish_ns_ana_state() clear a NVME_NS_ANA_PENDING flag set by
> nvme_failover_req() before ana_work has fetched a fresh ANA log?
>
> By the time nvme_alloc_ns() calls nvme_mpath_add_disk(), ns is already on
> head->list and has NVME_NS_READY set.  Publishing a live ns->ana_state
> before dropping ctrl->ana_lock makes ns selectable for multipath I/O on an
> already-live head->disk right away:
>
> CPU0                                CPU1
> nvme_mpath_add_disk()
>   mutex_lock(&ctrl->ana_lock)
>   nvme_set_ns_ana_state(&desc, ns)
>     ns->ana_state = OPTIMIZED
>   mutex_unlock(&ctrl->ana_lock)
>                                     nvme_ns_head_submit_bio()
>                                       selects ns, I/O gets ANA error
>                                     nvme_failover_req()
>                                       set_bit(NVME_NS_ANA_PENDING, ...)
>                                       queue_work(nvme_wq, &ctrl->ana_work)
>   nvme_finish_ns_ana_state(ns)
>     clear_bit(NVME_NS_ANA_PENDING)  <-- clears pending refresh
>     nvme_mpath_set_live(ns)         <-- re-enables failing path
>
> Clearing NVME_NS_ANA_PENDING and calling nvme_mpath_set_live() with the
> stale live state re-selects the failing path and dispatches requeued I/O
> back onto it until ana_work completes.  Since nvme_mpath_add_disk() only
> reads the cached ctrl->ana_log_buf, should clear_bit(NVME_NS_ANA_PENDING,
> &ns->flags) stay in nvme_update_ana_state() under ctrl->ana_lock instead?
>

