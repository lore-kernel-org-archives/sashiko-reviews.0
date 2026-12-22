Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924194;
	b=I4zkRsCSaKbJWK1gOh6MS4ZyUggodSJbjI7yJXt9m55lMyxCghispkTtqDbW+BMgvwDP
	 ENR8BJLx938r2XDvQ9Y+ndzPLU7/qOMkx3yf6wHIEBg+5QCXVIQLeDeV4kisKFNjxmo1X
	 LUkAH0XhWzECEjXPquKil3D+pT4Me7celLUc7Uk+gJN4NcebxcSVtcYUBbCXnEnTfjnUP
	 gYV5MmVt6bq1WL4ArPDM/LQ8LMKdvNrFkSWvCfHYMPgvl9UlszvgfJMl0ANry8Z63PFzt
	 DtZXDa8Ll8l38dJfEUoV8VngamGWN/8/ZaEmZ0DdfuTaNavxqcJibREuuUAqkT9np9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924194;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=v3tMPjnXifMK2uWNGOTdpzEJVDpWtyJVoIM3D2nQAHE=;
	b=VjFlETmijJiDRenadsQDHA6ksKJKDJRchKi+5/jmWPbqG2z39IiNj5nPSJiM1Od6CNIa
	 r2hVEwM6YD2P3PZ9zBIAgLOysbS8imD0UZBCvFeCBDMA5Lt4gXxSZ4P6Zp4xTcqsBaaO0
	 UeU325wqab7T6sTg7/RFpcHrVv0a3OZFDTipz44f0WOHVu/htjbqJvOjgIPtCxMfvxKdQ
	 MoUZ3WzbnZCvOlQDkJwI6Xq5lP1vMnUX2+Zd1qaN861MdwWNV6dQh6DZgQd0JopLDJjzx
	 EcZ/XEVvMZbizfP7MXmJZ31Ip4lY8pXoF+wViGqe5KCxy6vKkbuM/laA7Oz8kC+cR0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="t7E1Mfh/";
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C96606A687
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 07:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C96606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=t7E1Mfh/
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797924189; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=v3tMPjnXifMK2uWNGOTdpzEJVDpWtyJVoIM3D2nQAHE=;
	b=t7E1Mfh/gVX7glv8Ib7cxrbLE3S6ukPsHNBBUS8VVolrMgN+JMNgSLmmL8ET2FAuC3qeKZubKy6y2XwJIJzWiMYCfyag67SzHeCD4dtacYQUTKU/iPOLI+14JqGrMY+kfTCVbR+lB8EglJsWR+oqvlmqp2IvokVg1CrDKo4GecI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R611e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XI2t.8y_1797924186;
Received: from 30.178.69.119(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XI2t.8y_1797924186 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 15:23:07 +0800
Message-ID: <b124285f-6bc7-4dbd-b9f1-fc970d8f5668@linux.alibaba.com>
Date: Tue, 22 Dec 2026 15:23:04 +0800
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
Subject: Re: [PATCH v2] nvme: multipath: serialize the ANA state update of a
 namespace path
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261222055026.2888214-1-kanie@linux.alibaba.com>
 <sashiko-outbox-283824@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-283824@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/22 14:05, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme: nvme_mpath_add_disk() skips non-ANA fallback when
>   ana_state is set
> - [Medium] nvme: nvme_mpath_add_disk() skips nvme_mpath_set_live() on
>   -ENOENT fallback
Fixed in v3...
> --
>
> commit ed2e279c876c11fb02b6177f56f3fd2366be7dbb
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: multipath: serialize the ANA state update of a namespace path
>
> This commit splits nvme_update_ns_ana_state() so that nvme_mpath_add_disk()
> stores the path's ANA state under ctrl->ana_lock only when no state has been
> assigned yet, while keeping nvme_mpath_set_live() outside the lock.
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index e2ded689323e4..db57ba35b586a 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
> [ ... ]
>> @@ -1517,24 +1532,38 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  			.grpid = anagrpid,
>>  			.state = 0,
>>  		};
>> -		int ret;
>> +		int ret = 0;
>> +		bool assigned;
>>  
>>  		mutex_lock(&ns->ctrl->ana_lock);
>> -		ns->ana_grpid = le32_to_cpu(anagrpid);
>> -		ret = nvme_parse_ana_log(ns->ctrl, &desc,
>> -					 nvme_lookup_ana_group_desc);
>> -		mutex_unlock(&ns->ctrl->ana_lock);
>> +		/*
>> +		 * The path is linked into the controller before we get here,
>> +		 * so an ANA log update may have assigned its state already,
>> +		 * from a log newer than anagrpid.  Keep that state and the
>> +		 * NVME_NS_ANA_PENDING flag; only the log update clears it.
>> +		 */
>> +		if (!ns->ana_state) {
>> +			ns->ana_grpid = le32_to_cpu(anagrpid);
>> +			ret = nvme_parse_ana_log(ns->ctrl, &desc,
>> +						 nvme_lookup_ana_group_desc);
>> +			if (desc.state)
>> +				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
>> +		}
>>  		if (ret == -ENOENT) {
>>  			/* ANA log buffer gone: fall back to non-ANA */
>>  			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>>  			ns->ana_state = NVME_ANA_OPTIMIZED;
>> -			nvme_mpath_set_live(ns);
>> -		} else if (desc.state) {
>> -			/* found the group desc: update */
>> -			nvme_update_ns_ana_state(&desc, ns);
>> -		} else {
>> +		}
> [Severity: Medium]
> Can this skip the non-ANA fallback when ctrl->ana_log_buf is cleared while
> ns->ana_state is already non-zero?
>
> Because nvme_parse_ana_log() is only called when !ns->ana_state, ret stays 0
> if an earlier ANA log update already assigned a non-live state before a
> concurrent reset disables ANA in nvme_mpath_init_identify() (when
> ana_log_size exceeds max_transfer_size):
>
> CPU0 (scan_work)                  CPU1 (reset)
> nvme_mpath_add_disk()
>   nvme_ctrl_use_ana() -> true
>   [earlier ANA update set
>    ns->ana_state = NVME_ANA_INACCESSIBLE]
>                                   nvme_mpath_init_identify()
>                                     nvme_mpath_uninit()
>                                       ctrl->ana_log_buf = NULL
>   mutex_lock(&ctrl->ana_lock)
>   if (!ns->ana_state)  <-- skipped, ret stays 0
>   if (ret == -ENOENT)  <-- fallback bypassed
>
> Once ctrl->ana_log_buf is NULL, nvme_mpath_update() and nvme_read_ana_log()
> return immediately, leaving the path permanently unusable.  Checking
> !ns->ctrl->ana_log_buf under ctrl->ana_lock before checking !ns->ana_state
> avoids bypassing the fallback.
>
>> +		assigned = ns->ana_state != 0;
>> +		if (!assigned) {
>>  			/* group desc not found: trigger a re-read */
>>  			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +		}
>> +		mutex_unlock(&ns->ctrl->ana_lock);
>> +		if (assigned) {
>> +			/* state assigned: finish setting up the path */
>> +			nvme_finish_ns_ana_state(ns);
> [Severity: Medium]
> Does routing the -ENOENT fallback through nvme_finish_ns_ana_state() skip
> nvme_mpath_set_live() during controller reconnect?
>
> The -ENOENT fallback is hit when nvme_mpath_init_identify() disables ANA
> during reset/reconnect while ctrl->state is NVME_CTRL_CONNECTING.  Unlike
> the non-ANA else branch, nvme_finish_ns_ana_state() skips
> nvme_mpath_set_live() unless ctrl->state is NVME_CTRL_LIVE.
>
> When the controller later reaches NVME_CTRL_LIVE in nvme_start_ctrl(),
> nvme_mpath_update() returns immediately because ctrl->ana_log_buf is NULL,
> and nvme_queue_scan() only validates the already-linked ns.  A new namespace
> head is never registered and stays invisible.
>
> Calling nvme_mpath_set_live() directly after releasing ctrl->ana_lock on the
> -ENOENT fallback avoids this regression.
>

