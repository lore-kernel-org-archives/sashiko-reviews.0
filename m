Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049878;
	b=i/sWRJj76AUs0CCZq2/3N9VBv84etcT3jMSrlTVepjv7nCWsfcpZTKXCJQrXhXJLN/C7
	 qjkPWgW3PEP9X24Da/tMEtwCa24OGhq7CtGsWpWaKXTCl9NFeBQTiPJ30AHbzDqml/sCf
	 KR6Fw+lFOSvlsVq0X8cPB0llSKLqVlx/CseoFG7KK9pulu7G8yCL2GLDBqTOrWwIroH7O
	 P52f9FwMdveMDEZuF1Gsw7UMkNJyk437JKnBvEgSaTH/Fb0ERP/yR8SnxKOHp/Atz1Psi
	 kA216JBgK5Usgy6vC0M53Ohe8m7rwhPIRmPGomB7wiwWepy1FFfya4j6BSkSeXEnRUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049878;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QC8/yQwYqNEyI1vpOWnPFdcfS5mtKSb8bGyCAW4CZg=;
	b=QGChLvS9AoVp6C3cURcgG4NmwjpSwdWSS87n5CLV75tKIoMiAVVjdZ/t9ok4PaqFLYeH
	 hyRNdzlluTqzk9DrHdRXOMESau50FZtzR5Gp7Ss37iBWsAZ2Ln4Qgc0pTi0KyekOrgJKg
	 eVlBd+UkILFtAFPTQr2xLvu9qPWj9H3MtbBZS12F21IHsv4f4vJax08kBE9YsavzZMjXQ
	 ++WSdX6qsHeCYh1uQqWYmsaqdRx9OfK5IcF6mfOhnp/Jp3/KfNtfGfQJZ/nTMIZSoqAS6
	 L88E3rfNn1tIL5SF1btPGSmeD0IzFmgVUteYDUbcLU5v4RjZUXS3aCKXG5HKQr/pr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rja3wnyV;
	arc=none smtp.remote-ip=91.218.175.225
Received: from mta0.migadu.com (out-225.mta0.migadu.com [91.218.175.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDD5606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 04:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rja3wnyV
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=wDphdW3UI0GJDmC3+/p4q0CX8QPzWDJKQXtfLHwGahA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797049875; v=1; x=1797654675;
 b=rja3wnyVYc5hX7cZeAzUpX2YU8yaZIdfOwLCegEKNrRWl1nlzvdzT6aCUYk/7QZ27sZP6N/9
 AUCt9rCzHbXvd3eZyM6CiwNDMCEQQHXJ/8Sw/dLUtaftxaSQkIJJQ0bnHjdEAY+6xMuxroJhUW5
 b3746UvXOP95f6VoeN3+K2BU=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0e991ddb56b9f798;
	Sat, 12 Dec 2026 04:31:11 +0000
X-Mizu-Trace-ID: 0e991ddb56b9f798
X-Migadu-Flow: FLOW_OUT
Message-ID: <129a7afb-d768-4208-829e-3bcbead886d5@linux.dev>
Date: Sat, 12 Dec 2026 12:31:07 +0800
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
Subject: Re: [PATCH v9 05/13] cpuset: use partition_disable() for remote
 partition disablement
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212035435.3880502-1-ridong.chen@linux.dev>
 <20261212035435.3880502-6-ridong.chen@linux.dev>
 <sashiko-outbox-264989@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-264989@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

This was reported on v8 as well, see my reply there [1].

On 12/12/2026 12:13 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] cpuset: transient prs_err clobber in partition_disable() visible
>    locklessly
> - [Low] cpuset: duplicate and early notify_partition_change() in
>    partition_disable()
> --
> 
> commit 2a0bf803723fddab68cd92a3a5fd03c85975e1dc
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use partition_disable() for remote partition disablement
> 
> This commit removes remote_partition_disable() and converts its callers
> to use partition_disable() directly.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 5fc666dcd5539..2bed7500aebd0 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -2073,7 +2030,7 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
>>   	return;
>>   
>>   invalidate:
>> -	remote_partition_disable(cs, tmp);
>> +	partition_disable(cs, -prs, cs->prs_err, tmp);
>>   }
> 
> [Severity: Low]
> Does calling partition_disable() here emit an early and duplicate
> partition notification?
> 
> partition_disable() calls notify_partition_change(), whereas
> remote_partition_disable() did not.  When update_cpumasks_hier()
> invalidates a remote partition via remote_cpus_update() (or when
> update_prstate() disables one), notify_partition_change() now runs
> inside partition_disable() and then a second time in the caller.
> 
> The immediate second cgroup_file_notify() call is not dropped: because it
> falls within the rate-limit window, it arms cfile->notify_timer via
> timer_reduce() and delivers a spurious second kernfs_notify() wakeup
> about 10ms later.
> 
> Notifying inside partition_disable() also wakes userspace pollers before
> callers finish updating cs->effective_cpus, cs->prs_err, or load-balance
> state (and before update_cpumask() or update_exclusive_cpumask() copies
> trialcs masks into cs after partition_cpus_change()), allowing concurrent
> readers to see stale masks or error codes.
> 
> Note that commit "cpuset: use partition_enable() for remote partition
> enablement" mentioned removing the redundant notification in
> update_prstate() later, but both trailing notify_partition_change() calls
> remain at the end of the series.
> 
> [ ... ]
> 

Yes, the remote partition is notified once more in partition_disable(),
the same as a local partition, whose old partcmd_disable and
partcmd_invalidate paths also notify inside
update_parent_effective_cpumask() before the caller notifies again.
cgroup_file_notify() is rate limited, so the second call is delayed by
the timer but not lost, and the last notification is always sent after
the final state is written.

The duplicate notification in update_prstate() will be removed in the
follow-up series that simplifies update_prstate().


>> @@ -3238,7 +3196,8 @@ static int update_prstate(struct cpuset *cs, int new_prs)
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
> Can concurrent readers of cpuset.cpus.partition observe a transiently
> clobbered cs->prs_err during partition_disable()?
> 
> CPU0                                  CPU1
> update_prstate()
>    partition_disable(cs, -new_prs, err, ...)
>      spin_lock_irq(&callback_lock)
>      cs->remote_partition = false
>      partition_state_update(cs, -new_prs, err)
>      spin_unlock_irq(&callback_lock)
>      update_sibling_cpumasks(&top_cpuset, cs, ...)
>        update_cpumasks_hier()
>          WRITE_ONCE(cs->prs_err, PERR_NOTPART)
>                                        cpuset_partition_show()
>                                          READ_ONCE(cs->prs_err)
>                                            <-- reads wrong error
>          ... (sleeping task updates)
>      WRITE_ONCE(cs->prs_err, err)
> 
> Passing a negative new_prs publishes the invalid partition state and
> clears cs->remote_partition before update_sibling_cpumasks() walks down
> from top_cpuset.  When update_cpumasks_hier() reaches cs, it overwrites
> cs->prs_err with PERR_NOTPART or PERR_INVPARENT until partition_disable()
> restores err after the sleeping task updates complete.
> 
> Because cpuset_partition_show() reads cs->partition_root_state and
> cs->prs_err without cpuset_mutex or callback_lock, userspace can see the
> invalid partition paired with the wrong error string instead of the real
> error (such as PERR_HKEEPING).  Previously, remote_partition_disable()
> saw cs->prs_err == 0 here and set PRS_MEMBER, so update_cpumasks_hier()
> skipped that overwrite.
> 

This is the same issue as the one reported on patch 2. It is an existing
issue, the baseline remote_partition_disable() does the same walk from
top_cpuset, and the final value is correct. It will go away in the
follow-up series, where update_sibling_cpumasks() will no longer be used
to update sibling partitions.

[1] 
https://lore.kernel.org/cgroups/20261208112928.753766-1-ridong.chen@linux.dev/T/#m4594491364b12f15c6459d1d8f3fa8a54901a9ef

-- 
Best regards
Ridong

