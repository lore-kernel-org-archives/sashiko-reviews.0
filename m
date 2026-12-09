Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781653;
	b=IfjC83Y20TVbbjfApC6vfk41c+whuJrgQnKU4e/oxr32CjNLrdzTZoLNxmwAuX6765VA
	 NRyYyFNnjNEIqxU1gP7/9AOIJQg5SJbRMbmwab0EqJSIrCmt3K5WL0msO1YKGeGhfkUwT
	 0OPmecXHJkfLrk49fsE3+4lAq1mUBqX5m7vLvZj98rMjuyzyMy0xdrr6sHnl05UOtj8c5
	 ezt6MVzZT9JxCHi3x1NZX/BEnlC4tKMcPFExTD19Bi4fO2nEdkrMol7v0utLRxWLVi8gy
	 OcGSGluisXqHbGwhV5gt60zgQXDhA9Y6dcK3vSWElIJ+jOFPz47NeFZKJnKSTz/VCpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781653;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eM45+jg3KCHjzcomyYkvTw3NnRDMgbNKAe2TAMYfr1k=;
	b=D93nxKviopYqHOh//cITuz8ZNJ8381Ggy0+GXAyt8ZB+U+6SxpdG1NAsL3dOJ3+SIM/b
	 /YRzVk6zJw/O4IiS1rSiGUFw4D/Wf3rrXpUx5MzKREKGeoWzFeQW33S9LLRScq7+xPeB3
	 AFYZW9XdoaYHQD+2rkAEmcbt3p/+IPMN+ZLiTynW1KfRJmnjT38njsNPtb6HsyQneFq5m
	 Z9lmr2AjG9WCMCtrjuXELu7y/x+a+D3MQGy6LOv9MXlnCvvHRr6HirTM5ApIdgP1npZT6
	 9gj7LzNKgNEuTo77MRB6LD2u8D7FOZjtcwf53ofsNimgEwaYFrDMEG1RteFR6LUbPCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=turl1KQu;
	arc=none smtp.remote-ip=91.218.175.2
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97ABF606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 02:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97ABF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=turl1KQu
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=SdMHqBJnys/cGbyWN7VpGfP+qN3WpkYEBu//vVKCpSI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796781650; v=1; x=1797386450;
 b=turl1KQuv322Dr0a075umpYyav2bXbJBFdId+a1talIqV2GCnKZc06nYm3ouHRZLxP+Qd1Za
 BkvcJ2zAqap6TrWiZO+6Xdf/jr3lB+LQ0Xhv4R4zPJqW6JFXOx8TtTr2lgXnYCkSl7bbzSxJcUy
 FgltQ2044tRvfxn7UFGN56wo=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ca2abfaa5aadb970;
	Wed, 09 Dec 2026 02:00:50 +0000
X-Mizu-Trace-ID: ca2abfaa5aadb970
X-Migadu-Flow: FLOW_OUT
Message-ID: <fff22678-635e-4dc6-8b4c-e84df33276c6@linux.dev>
Date: Wed, 9 Dec 2026 10:00:47 +0800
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
Subject: Re: [PATCH v8 05/14] cpuset: use partition_disable() for remote
 partition disablement
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-6-ridong.chen@linux.dev>
 <sashiko-outbox-256544@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-256544@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/2026 8:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpuset: duplicate and early notify_partition_change() in
>    partition_disable()
> --
> 
> commit 39814e1be9e67fc0dcae473a6618885725af7a1a
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use partition_disable() for remote partition disablement
> 
> This commit removes remote_partition_disable() and switches its callers
> to use the unified partition_disable() helper directly.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index e8ce19e401313..dc675b6b1ae0b 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -3228,7 +3186,8 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>>   
>>   	if (disable_partition) {
>>   		if (is_remote_partition(cs))
>> -			remote_partition_disable(cs, &tmpmask);
>> +			partition_disable(cs, err ? -new_prs : new_prs, err,
>> +					  &tmpmask);
>>   		else
>>   			update_parent_effective_cpumask(cs, partcmd_disable,
>>   							NULL, &tmpmask);
> 
> [Severity: Low]
> Does calling partition_disable() here cause duplicate and premature
> notify_partition_change() notifications when disabling a remote partition?
> 
> Unlike remote_partition_disable(), partition_disable() calls
> notify_partition_change(cs, old_prs) before returning, while
> update_prstate() still calls it again at the end of the function (and
> update_cpumasks_hier() does the same via remote_cpus_update()).
> 
> Because the second cgroup_file_notify() arrives within
> CGROUP_FILE_NOTIFY_MIN_INTV, it arms cfile->notify_timer via
> timer_reduce() and delivers a spurious delayed kernfs_notify() wakeup to
> userspace pollers.
> 
> Notifying inside partition_disable() also wakes userspace before
> update_prstate() finishes running update_cpumasks_hier() and
> update_partition_sd_lb(), allowing readers to observe stale masks or
> transient prs_err.
> 

This matches the existing behavior of local partitions. In the
baseline, update_parent_effective_cpumask(partcmd_disable) already
notifies before update_prstate() notifies again at the end. This patch
makes remote partitions behave the same way.

The duplicate notification is harmless. cgroup_file_notify() rate
limits the second event, and the last notification is sent after
update_cpumasks_hier() and update_partition_sd_lb() are done, so
userspace pollers will always read the final state.

If it is preferred, I can drop the redundant notification in a
follow-up series after this series is merged.

-- 
Best regards
Ridong

