Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558476;
	b=Q4LGPkWt739P9aX7OjtX9s/O9YVvYBPsFiltmVELeVXnlYGcO26mdt2zaU/1doKtGGN8
	 u4MGtfopipm4koKoeqG+E9ptpIDoK0PxeedkhdzzWKVAV0xyGdcGwR7gbSTvKtjcD/Wnu
	 TXScVyQj6irhIhrxglhd0rELicpqjwiD3sGypNYjFraPRdAqL9fUR+s0inh4G2+y5L9ti
	 dVjGM9N1gyDPqzK0FA7x3vs2GVMKY2eUh0J6Gb3McG3a9t1aJjSBbcKr7lEJ0AGzrVnhH
	 18hUM1AAKwd9YZ/ZQApk7zAxSxH4+3ZlannOUzzuCpA6m3VeaxIHK9k6DjUFmnBn0RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558476;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CajsTjS8oIU48RP5YPUyXlw3fXdwgW6w06qx5AiqweM=;
	b=p9A97k+PoMSDmrUxBILyS+mfb531XWhaw9v0yN6qPDQNS5WSOa7K2JTyxnl6H9xCF8as
	 YUUWkYEtLFxexKVDXeQQOYHarZBb9P8pR90mdi2uxlwuDvK3RSf2cwmuM6/mg94YgzB2s
	 1SLZaxQKH47xP6h3qKtbnQlw2DuaKaDyJv8w6lS6L7e5zEqcvSS4mGFwNziZI5rKzFyTK
	 xM79ipdjeC8l7/JBaWKxpwmQQfLCz50JsYcK3H4glPg0c9kXGE8e+aLSgFy1c7ry8MNcm
	 qsKzG8LRUOyqqOTbZ8t5WswR6rkiKqSM6zdS+k/vzfpjEWiPR5eBmDcNjvbivFZV4KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hrPzcYoT;
	arc=none smtp.remote-ip=91.218.175.32
Received: from mta0.migadu.com (out-32.mta0.migadu.com [91.218.175.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9C3606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hrPzcYoT
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=umpuv/S1rTlW6IkKyJZMwGJsfzCotpA3VX0BRIQ7p4s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797558473; v=1; x=1798163273;
 b=hrPzcYoToZea2R1K9KLIdPKPQJrO/XZqpXCvljuxziMq9FfZt4OEySW17IvB8wv139kZGWCR
 rNyKFgI92Ey2c4fYUdyQAyR7nB2gDk8NKCawM5YTtvLe8GjLde0sdpDRXca/GGeNyOYlfhO6r/G
 AO+QIoETsErPeWEv0MXtHYDY=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8d5fa422e257d748;
	Fri, 18 Dec 2026 01:47:53 +0000
X-Mizu-Trace-ID: 8d5fa422e257d748
X-Migadu-Flow: FLOW_OUT
Message-ID: <ee76d398-4729-40dc-9946-5074f5d90c72@linux.dev>
Date: Fri, 18 Dec 2026 09:47:46 +0800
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
Subject: Re: [PATCH v10 13/14] cpuset: use local_partition_update() to update
 local partition
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-14-ridong.chen@linux.dev>
 <sashiko-outbox-265587@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-265587@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 9:28 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] cpuset: hotplug OOM in prstate_housekeeping_conflict()
>    disables partition
> --
> 
> commit 1876c60f2bff09a81aca0123d9c771b73a509942
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use local_partition_update() to update local partition
> 
> This commit replaces the partcmd_update handling in
> update_parent_effective_cpumask() with local_partition_update() in
> update_cpumasks_hier(), partition_cpus_change(), and
> cpuset_hotplug_update_tasks(). It also updates cpuset_hotplug_update_tasks()
> to disable valid partitions directly when subpartitions_cleared is set and
> to update effective_xcpus for non-valid partitions.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 5c3e74bd73fae..26946216e1d1d 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -4212,59 +4212,65 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
> 
> [ ... ]
> 
>> +	if (subpartitions_cleared) {
>> +		if (is_partition_valid(cs)) {
>> +			partition_disable(cs, -old_prs, PERR_HOTPLUG, tmp);
>> +			update_partition_sd_lb(cs, old_prs);
>>   		}
>> +	} else {
>> +		compute_excpus(cs, tmp->new_cpus);
>> +		local_partition_update(cs, NULL, tmp->new_cpus, tmp);
>>   	}
> 
> [Severity: Medium]
> Can a transient cpumask allocation failure during hotplug spuriously disable
> a healthy isolated local partition here?
> 
> When subpartitions_cleared is false, cpuset_hotplug_update_tasks() now calls
> local_partition_update() for every local partition on hotplug, even if its
> CPUs did not change. This reaches prstate_housekeeping_conflict() via
> validate_local_partition() -> validate_partition().
> 
> With CONFIG_CPUMASK_OFFSTACK=y and nohz_full (HK_TYPE_KERNEL_NOISE) enabled,
> prstate_housekeeping_conflict() returns PERR_HKEEPING if
> alloc_cpumask_var(&full_hk_cpus, GFP_KERNEL) fails. local_partition_update()
> then calls partition_disable(), tearing down the isolated partition.
> 
> Since callers of prstate_housekeeping_conflict() hold cpuset_mutex, using a
> preallocated scratch cpumask would avoid disabling healthy partitions on
> allocation failure.
> 

Thanks for the review.

This validation is the same as before, this series only reuses it on
hotplug. The mask is a small GFP_KERNEL allocation, which is very
unlikely to fail, and only matters with CONFIG_CPUMASK_OFFSTACK=y,
nohz_full and an isolated partition under a root parent. If it fails,
the partition just becomes invalid with PERR_HKEEPING, and the user can
make it a partition again. I'll leave it as is in this series.

-- 
Best regards
Ridong

