Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423586;
	b=SnGfi0LZiO5/bGxTw4e/GnLl9ZC/WPhzN/Hh2v/20sDSbwGRW76bPlRQhfnnq3IelYlp
	 H+/XSTc85J4oyjo0UkkWHFI9YqzFaflEzcjcwJZyHxLJ/mbJ/u0v0mZgLLGmdxUnfAD6L
	 9JBDEY3ykigunYRhYc07oWIo3qFk7F0GJP+cMVc6Rd8OKWbyZTTfLT2M7NJua3bIHaDew
	 zPToUR20HFtmsZUbmz9zFcVjIzxWVHJR4/tnYZ9OCvHRlxLCCb9uaMP5EUInTyAiL1mR1
	 HVSu+CKeFbYWr0fsd7iKaZJWGzgIa6Bu8dbdydQ9SUmyfVwcWH4YvMURFNaRpEiMK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423586;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WAr3Xl45bgy8HfaH00DjKXt4jT9ltx5FJPS1lySNTHQ=;
	b=iO7NIdQE+++hVkmHPxEmHiuNV3yIkYAOX6otv6CWKUM/daS+sKiMdGL7UYpcGs01JeqI
	 l6nnmXs9TFOEmLCcplCmIjd7hJxVPQvtfgrfOE7IpQhyIF/rQHBEKlQHgeTJ50NLihHOG
	 GRF6Y5Yu3RTQWuRJad0nfFRfNfkaVVeMkLhmZg80X3/M297wsD/APw+Z1lJLBJ4oRH2v8
	 IetuNxS6SU4DoiWcmL4j3nbW/tqiSet2XN0BIk6bQrmCJ26328bDzWgfarM9aIM1UmTMf
	 tHubIaoyHTvntFOeEZ7smTSvJWLSzIPNazrG4Z0a2G3J5odW0IofBnRI2/aflMazGtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QryU41o2;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B964606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 02:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B964606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QryU41o2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798423577; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=WAr3Xl45bgy8HfaH00DjKXt4jT9ltx5FJPS1lySNTHQ=;
	b=QryU41o2BxAGGViT54AchwKgqAFsHYJnUt9rAjBjrLaakLDw/YT0e5axJN1SHj4LrxP839RdgMtfePtHjJv/Uo29670KvR698WHixXg6T+jqZnFX5Pn3KA41BW9y7EGHHEYFcoLRkxcyt6eoOYKSQj1x4gEGSi9Oo+zYBk6siR8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R381e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XIoAGqH_1798423574;
Received: from 30.178.69.107(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIoAGqH_1798423574 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 10:06:15 +0800
Message-ID: <1e87fb7b-a069-47ea-a339-eedb6d888235@linux.alibaba.com>
Date: Mon, 28 Dec 2026 10:06:12 +0800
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
Subject: Re: [PATCH v5] nvme: multipath: serialize the ANA state update of a
 namespace path
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261225082807.1413615-1-kanie@linux.alibaba.com>
 <sashiko-outbox-288080@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-288080@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/25 16:44, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme: nvme_mpath_add_disk() sets ANA_PENDING without clearing
>   current_path
Fixed in v6.
> --
>
> commit d66bd17b9ee896c3a4f11e931a1a36c535d52e99
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: multipath: serialize the ANA state update of a namespace path
>
> This patch updates nvme_mpath_add_disk() to store the namespace ANA state
> under ctrl->ana_lock when it has not been set yet, preserving any state
> and NVME_NS_ANA_PENDING flag set by a concurrent ANA log update while
> keeping nvme_finish_ns_ana_state() outside the lock.
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index e2ded689323e4..2f7ba0b04f5d9 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
> [ ... ]
>
>> @@ -1512,34 +1528,60 @@ void nvme_mpath_remove_sysfs_link(struct nvme_ns *ns)
>>  
>>  void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  {
> [ ... ]
>
>> +	} else {
>> +		if (!ns->ana_state) {
>> +			/*
>> +			 * The path is linked into the controller before we get
>> +			 * here, so an ANA log update may have assigned its state
>> +			 * already.  Keep that state and the NVME_NS_ANA_PENDING
>> +			 * flag; only the log update clears it.
>> +			 */
>> +			ns->ana_grpid = le32_to_cpu(anagrpid);
>> +			if (desc.state)
>> +				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
>> +		}
>> +		/*
>> +		 * The group of the namespace is not in the ANA log, or the log
>> +		 * and Identify name different groups: the namespace has moved
>> +		 * and the state is not known to be current, so re-read the log.
>> +		 */
>> +		if (!desc.state || ns->ana_grpid != le32_to_cpu(anagrpid))
>> +			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +	}
>> +	ana_state = ns->ana_state;
>> +	pending = test_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +	mutex_unlock(&ns->ctrl->ana_lock);
>> +
>> +	/* anything that can issue I/O must run without ana_lock */
>> +	if (ret == -ENOENT) {
>>  		nvme_mpath_set_live(ns);
>> +	} else if (pending) {
>> +		/* the log update clears the flag and sets up the path */
>> +		queue_work(nvme_wq, &ns->ctrl->ana_work);
>> +	} else if (ana_state) {
>> +		nvme_finish_ns_ana_state(ns, ana_state);
>>  	}
>>  }
> [Severity: Medium]
> Should this also call nvme_mpath_clear_current_path(ns) when setting
> NVME_NS_ANA_PENDING?
>
> Because nvme_alloc_ns() links ns into ctrl->namespaces before calling
> nvme_mpath_add_disk(), a concurrent ANA log update can set ns->ana_state
> to NVME_ANA_OPTIMIZED and cache ns in head->current_path[node] via
> nvme_mpath_set_live() before nvme_mpath_add_disk() acquires ana_lock:
>
> CPU0                                CPU1
> nvme_alloc_ns()
>   nvme_ns_add_to_ctrl_list(ns)
>                                     nvme_update_ana_state()
>                                       nvme_set_ns_ana_state(..., ns)
>                                       nvme_mpath_set_live(ns)
>                                         __nvme_find_path()
>                                         /* caches ns in current_path */
>   nvme_mpath_add_disk(ns, anagrpid)
>     set_bit(NVME_NS_ANA_PENDING, ...)
>                                     nvme_numa_path()
>                                       nvme_path_is_optimized(ns) -> true
>                                       /* still routes I/O to ns */
>
> When nvme_mpath_add_disk() then sees a missing descriptor or group
> mismatch, it keeps NVME_ANA_OPTIMIZED and sets NVME_NS_ANA_PENDING.
> Under the default NUMA iopolicy, nvme_numa_path() returns the cached
> current_path whenever nvme_path_is_optimized(ns) holds, ignoring the flag.
>
> I/O then keeps going to the stale path, causing avoidable ANA command
> failures and failovers until an I/O fails or ana_work re-reads the log.
> Calling nvme_mpath_clear_current_path(ns) evicts the cached path so
> nvme_numa_path() falls back to __nvme_find_path().
>

