Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440967;
	b=OAEtWgLQlf3qH6L65yzAIEE8PWiPjk/8Hj4EceMUQAVhmfOGgDYxZiuxUdp9GdTQ8DXP
	 Ey8YzZ4juWr8+TcVmUegLgNJP0iybbtC2Xw5XYDaOhv9tlXHMizAByoB3IXfB2mri2UCB
	 AcM3P/K+mDFFEaxpGs6pInvFDX03jTLkFHBZ/k+Jd0eZPb6NCOF7OPvY5inrjmXjZoiyE
	 tgAHApbEbPwivnyUooGgVQM2hYD6o3GF5B0Fc1/9c+0yUKrGZrJCB2/qhizWQfF4h4WNw
	 pPh7nf4oCZBJMZTvA/l+59bvOYN/p3P7OQJeoKNbdCWCWSWkvUBjtTeDf7T3tPPXguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440967;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xaL013uZko51gRkD5wimocn2ZnA5QmXSLuMYnIxLLq8=;
	b=tJpOetdYEJcwultjDHc13Q0MOU2fW2pLpNv2+KSEfLfBUJGFNjQ452Xje6IpUiqyF/Kg
	 kQxWRBUvnJr7/pVAW6wI5kAifgFLGfZPNecJiaTzxg7SMgP1tZirRiL7nydvQ9pO9GW24
	 /4DJbN39WJToGfqiKXxs7AsQv8NAIQ0DkGniLUYMp6AbkaBax8+7N98T52msuOsS9Y+JY
	 95l/bpvFUvogKicoR9c94qR9zvmi/yCExwYFblAVAgxzJzCDGd93r53KR0ua4vGiX7cFo
	 wgl0gnXUbz8u1WspwmfwbPyq4hXx80cclMg2fETt0cpYlIrEfxXti7PCPWROBpVjY1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="VaT3pu/2";
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D76606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 06:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VaT3pu/2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798440956; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=xaL013uZko51gRkD5wimocn2ZnA5QmXSLuMYnIxLLq8=;
	b=VaT3pu/2+JuCBTS3uR4qWKZ8NtlTDOCGaoCC6u1Sr4dECfMxPLAtYOg4dzNrNPFUBxBQJCMRc2sop/NrwzNkvxToy+bhBM77YDZ3YnB+K+F8myFymApqd+rKLKTSjgaY9jNf+XuKbC+VnXO81GVqXHgyLuH4kEZKViuJgXg4VNE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XIqV5fu_1798440955;
Received: from 30.178.69.107(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIqV5fu_1798440955 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 14:55:56 +0800
Message-ID: <86453f82-d706-4aff-807d-6bbe88bc76f9@linux.alibaba.com>
Date: Mon, 28 Dec 2026 14:55:55 +0800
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
Subject: Re: [PATCH v6] nvme: multipath: serialize the ANA state update of a
 namespace path
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261228061405.3494058-1-kanie@linux.alibaba.com>
 <sashiko-outbox-290064@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-290064@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/28 14:30, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme: multipath: race re-caching pending path in
>   head->current_path[]
The window is real, but it is the same one nvme_failover_req() has
today: it also clears the cached path and sets NVME_NS_ANA_PENDING
without holding off concurrent path lookups.

This patch follows that pattern and narrows the case it applies to.

Closing it needs a change to the path selection itself, which I'd
like to keep out of this fix.

Best Regards,
Guixin Liu
> --
>
> commit 6199e4b30dcf36d72524a74a7db74a8e8efea54f
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: multipath: serialize the ANA state update of a namespace path
>
> This commit moves the ANA state update in nvme_mpath_add_disk() under
> ctrl->ana_lock so it does not overwrite a state assigned by a concurrent
> ANA log update, preserves NVME_NS_ANA_PENDING when set, and drops the
> path from head->current_path[] while pending.
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index e2ded689323e4..10bd51fdc4b5f 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
> [ ... ]
>
>> @@ -1512,34 +1528,68 @@ void nvme_mpath_remove_sysfs_link(struct nvme_ns *ns)
>>  
>>  void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  {
> [ ... ]
>
>> +		/*
>> +		 * The group of the namespace is not in the ANA log, or the log
>> +		 * and Identify name different groups: the namespace has moved
>> +		 * and the state is not known to be current, so re-read the log.
>> +		 */
>> +		if (!desc.state || ns->ana_grpid != le32_to_cpu(anagrpid))
>> +			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +	}
>> +	pending = test_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +	/*
>> +	 * A log update may have cached the path for a node while its state
>> +	 * still was optimized.  The cached path is used without looking at
>> +	 * the flag, so drop it here, where no log update can cache the path
>> +	 * again in between.
>> +	 */
>> +	if (pending)
>> +		nvme_mpath_clear_current_path(ns);
>> +	ana_state = ns->ana_state;
>> +	mutex_unlock(&ns->ctrl->ana_lock);
> [Severity: Medium]
> Can a concurrent __nvme_find_path() re-cache a pending path in
> head->current_path[] right after nvme_mpath_clear_current_path() clears
> it?
>
> ctrl->ana_lock serializes against ANA log updates, but __nvme_find_path()
> runs under head->srcu without ctrl->ana_lock (for example from
> nvme_numa_path() during I/O submission).  If ns->ana_state is already
> NVME_ANA_OPTIMIZED from an earlier ANA log update whose group differs
> from Identify:
>
> CPU0                              CPU1
> nvme_mpath_add_disk()             __nvme_find_path()  [under head->srcu]
>                                     nvme_path_is_disabled(ns) == false
>                                     found = ns
>   mutex_lock(&ctrl->ana_lock)
>   set_bit(NVME_NS_ANA_PENDING,
>           &ns->flags)
>   nvme_mpath_clear_current_path(ns)
>   mutex_unlock(&ctrl->ana_lock)
>                                     rcu_assign_pointer(
>                                       head->current_path[node], found)
>                                       <-- re-caches pending path
>
> Because nvme_numa_path() only checks nvme_path_is_optimized(ns) without
> testing NVME_NS_ANA_PENDING, subsequent I/O on that node keeps going to
> the pending path until ana_work updates ns->ana_state or I/O fails over
> on an ANA error.
>
> Waiting for synchronize_srcu(&ns->head->srcu) between setting
> NVME_NS_ANA_PENDING and clearing head->current_path[] (outside
> ctrl->ana_lock), or checking NVME_NS_ANA_PENDING in
> nvme_path_is_optimized(), would close this window.
>

