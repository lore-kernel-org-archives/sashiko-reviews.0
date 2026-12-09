Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783213;
	b=NktxTV3mUhdyz1MPFAfgleT7HWIeMd9oup2XFFxJkdSQgdPpWtKNRGifhTgPOPkNtT2G
	 pGRFztxd29UuTfkHSDSDZDXq91G2kxOa5QwnALXe5wnGbuEDcMKVMQk8KMPnXRw17PHtI
	 2udXEJH5afGwYmBygm6N+f83ZmiRf+lZixsOT7AzaHtgjenY9uN3uPpUv1vSbC1gtIv+X
	 nSsCZ7MfKtIm7w+VQYTWRGnumNhW6BsHB0AdQMXKgC9zzhC4h0GVr89WbJBOecl2Vvk1r
	 C7zbl1yc8t9BC8TtYS/CCjpAUqSYbgxEK5YucIwexDfwxUqKA8s14IpCvraDpT86oTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783213;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Z9W0njNhFXEqp2nTiyH+4SZNz3tpkcUk8O7NE8bhi44=;
	b=HvGFli1NSZlYVia7Hoqn1Zp3fUbb3VzPDxGlgGvFd+hSk4hszxF4G++75PHlcmDyRuba
	 lsnXwFSbVc8vmuxYR0lMYINjTO61OM64QgfzBy6gTVVDFoqO3bKRE5g9l7qsoNVTgPtXA
	 T+sQvXJSusjztNN/HPWV767P7vtn+JoU+c+5uszWvPA22C21DlW3LZ0f0oqqfzpsyZCUV
	 A98FePLspxiVPTdJrXC3qEjehEvBxbZPkIKbr/bIdUpKmIaUNHu1ZhYEU3hbU49H2kwip
	 yOsqLjfV4Ma3DHGZucy9EnLulF6CQ7GIN6nEV3W9doH0Hg20+TOT+tNGe7ZAY3ZgO/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=m91lfodk;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E00606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 02:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=m91lfodk
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796783209; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Z9W0njNhFXEqp2nTiyH+4SZNz3tpkcUk8O7NE8bhi44=;
	b=m91lfodkZZ3fWUa5BSl5kSFpeBMwBTlpprxnaQtnTdDzLDEmxLmlyHNaJqgVJ/yi3m5PhYEuBdR8mLIB787V5ki8V2u2sFyjntRx7kcDKYRgHHLvP/sphbKEz/JOSaCDHkhLbeqYCIjNzVLCDQWQ35FvDq+LTVu0UM5nuWSlQ4k=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XGpyu-i_1796783208;
Received: from 30.178.68.142(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGpyu-i_1796783208 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 10:26:49 +0800
Message-ID: <ca3192d3-f6c9-4453-8180-9316d3fb9b1d@linux.alibaba.com>
Date: Wed, 9 Dec 2026 10:26:48 +0800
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
Subject: Re: [PATCH 2/3] nvme: add a tracepoint for path failover
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
 <20261208125053.1211945-3-kanie@linux.alibaba.com>
 <sashiko-outbox-256567@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-256567@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/8 21:04, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme: trace_nvme_failover() reads stale or zeroed cmd on host
>   path errors
> - [Low] nvme: nvme_failover tracepoint defined unconditionally without
>   MULTIPATH
Fixed in v2.

Best Regards,
Guixin Liu
> --
>
> commit 4bb734802d75a0306f6944a834d9c16dbf8a8ad7
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for path failover
>
> This commit adds the nvme_failover tracepoint and emits it from
> nvme_failover_req() before the request status is cleared.
>
>> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
>> index 3679140392c07..e4f2620808a8f 100644
>> --- a/drivers/nvme/host/trace.h
>> +++ b/drivers/nvme/host/trace.h
>> @@ -177,6 +177,40 @@ TRACE_EVENT(nvme_ctrl_state,
>>  
>>  #undef ctrl_state_name
>>  
>> +TRACE_EVENT(nvme_failover,
> [Severity: Low]
> Should this tracepoint be guarded by #ifdef CONFIG_NVME_MULTIPATH?
>
> multipath.o is only built when CONFIG_NVME_MULTIPATH is enabled, while
> core.c always defines CREATE_TRACE_POINTS.  With CONFIG_NVME_MULTIPATH=n
> and CONFIG_TRACING=y, nvme_failover has no callers, triggering a
> WARN_ON_UNUSED_TRACEPOINTS build warning and leaving a dead tracefs event.
>
> [ ... ]
>
>> +		__entry->nsid = le32_to_cpu(nvme_req(req)->cmd->common.nsid);
>> +		__entry->cid = nvme_req(req)->cmd->common.command_id;
>> +		__entry->opcode = nvme_req(req)->cmd->common.opcode;
> [Severity: Medium]
> Can this read zeroed or stale data from nvme_req(req)->cmd when failover
> is triggered by a host path error?
>
> When a controller or queue is not ready, transport ->queue_rq() callbacks
> call nvme_fail_nonready_command() before nvme_setup_cmd() formats cmd.
> For multipath requests, nvme_clear_nvme_request() leaves cmd untouched and
> nvme_host_path_error() -> __nvme_complete_rq() reaches nvme_failover_req().
>
> As noted in commit bddb911d28d4 ("nvme: skip trace completion for host
> path errors"), cmd was never initialized on this path, so nvme_failover
> logs zeros or the nsid, cmdid, and opcode left behind by an earlier
> request on the same tag.
>

