Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629003;
	b=o5TQBUkqjILPtDedBawhP9AgMOqOqJU2prsLp/Bnf6KvRNX6NOmptoOZ/f1FjlsfIgYE
	 qP4Wj2jXiZjiRiRNeleLV7WNsBK3EXSaOwyDGIO3r3BgbxSkpohfCbChcQd1ujbHFrl+E
	 pga0mpDK6oIZenDTRi+FM7bbaD0HRIE7R1b+aVL5lbXkgwObrIUhC220yCmG4XP+D1pdt
	 6t5et2ofWYqiK/MFUNQmhvW4Hk7UwW2gmU6J/tiP44bWoVnYPOPNhbSwnet9tc/KS2non
	 vS6tBiJsuN/oTHQiqYd+FdKUaEPIsuLtvLG7trXEc1a9LI+KHJU0PJdjC3XrYj0hmxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629003;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8UXPvPq4VlLWqnj0QVJce2dBa8FicMojiDl5pbgB4kE=;
	b=B6GFtiEZ2+Ps62KzgTkxIN1/UEofR47FgXwnIV3AcEJ2+yLoEpN1+lSkMFZfo01c0kOj
	 kfSnrMnnUNDwQ//l/IyM/F4iYVGkaoEJCuaW5LMiHPo0N9e17nR64cCfbWiqUJ2v1fRca
	 c+v8UHmnI9vx0jyUtsKmxeyETGFplNxooIEh9RU9H7BIOQ0LnNmX2lRTt2jgde1GtOsOW
	 MWsQnT28TwsvZaoVT8pUvdul71mMXkL/Jyw/v7tZ6VdKOAO+off652qf9RvcwG2P4yhzq
	 Z6Fip9tN2Hw2TcV1vtg/TdCdj70GE1TcUNmiQzZtGFC7g/a9BFKOo7avdkPHPkv0H/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ClVk4lTG;
	arc=none smtp.remote-ip=95.215.58.19
Received: from mta1.migadu.com (out-19.mta1.migadu.com [95.215.58.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368D4606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 07:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ClVk4lTG
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=htz6Y1aXVhpa0oaP3p1t2xG5ImgjKaXXBp44LNGNHok=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796629000; v=1; x=1797233800;
 b=ClVk4lTG4eutaimFXkFu5VYUXZX9LFTILgo/wOf+pCBTpfrCc3Xj60s5vBI+/mFVo3VhZ7Dy
 dGpF8bTyIL5ama+Yr9t8xBurIlWnIYrD07sJvuhdo2wVBBmpbY2xDfVgFmaRjV+4C1cwUescyKG
 o3CkBBrlEciV+boXqOqQ6sOE=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 9f42b398c935b850;
	Mon, 07 Dec 2026 07:36:40 +0000
X-Mizu-Trace-ID: 9f42b398c935b850
X-Migadu-Flow: FLOW_OUT
Message-ID: <bc38e8f3-c40c-4f06-9425-b26a82b51d25@linux.dev>
Date: Mon, 7 Dec 2026 15:36:32 +0800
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
Subject: Re: [PATCH v7 05/13] cpuset: use partition_disable() for remote
 partition disablement
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>
References: <20261207030509.3673785-1-ridong.chen@linux.dev>
 <20261207030509.3673785-6-ridong.chen@linux.dev>
 <sashiko-outbox-253217@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-253217@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/2026 11:31 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] cpuset: partition_disable() prematurely notifies and clobbers
>    prs_err
> - [Low] cpuset: partition_state_update() races with
>    cpuset_partition_show()
> - [Low] cpuset: duplicate notify_partition_change() on remote partition
>    disablement
> --
> 
> commit b7f71cdd2a741414c7cab80aa77e393c9412d4a8
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use partition_disable() for remote partition disablement
> 
> This commit removes remote_partition_disable() and updates its callers to
> use the centralized partition_disable() helper, passing the target
> partition root state and error code explicitly.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 86ca5961c1141..cf4716cd2779c 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -2059,7 +2016,7 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
>>   	return;
>>   
>>   invalidate:
>> -	remote_partition_disable(cs, tmp);
>> +	partition_disable(cs, -prs, cs->prs_err, tmp);
>>   }
> 
> [Severity: Low]
> Does replacing remote_partition_disable() with partition_disable() emit a
> duplicate notify_partition_change() for a single state transition?
> 
> partition_disable() calls notify_partition_change(cs, old_prs) itself,
> while both update_cpumasks_hier() (which calls remote_cpus_update()) and
> update_prstate() still call notify_partition_change() afterward using their
> saved positive old_prs.  Because the second call arrives within
> CGROUP_FILE_NOTIFY_MIN_INTV, cgroup_file_notify() arms cfile->notify_timer
> instead of dropping it, scheduling a spurious second kernfs_notify() wakeup
> roughly 10ms later.
> 

This is the same as the local partition path today. A second
notification within the interval is deferred by the timer, not lost,
and the reader sees the final state. In a follow-up series, the patch
"cpuset: simplify the update_prstate() function" makes update_prstate()
rely on partition_enable() and partition_disable() only, which removes
the extra notification in update_prstate().

https://lore.kernel.org/cgroups/20261101114206.2434398-21-ridong.chen@linux.dev/

> [ ... ]
> 
>> @@ -3224,7 +3182,8 @@ static int update_prstate(struct cpuset *cs, int new_prs)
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
> [Severity: Medium]
> Can passing negative -new_prs and non-zero err into partition_disable()
> wake pollers early and transiently expose a clobbered cs->prs_err?
> 
> When a valid remote partition fails a root/isolated transition (for
> example, prstate_housekeeping_conflict() returning PERR_HKEEPING),
> partition_disable() clears cs->remote_partition, sets
> cs->partition_root_state to -new_prs, and calls notify_partition_change().
> It then calls update_sibling_cpumasks(&top_cpuset, cs, tmp), which descends
> through cs's non-partition ancestor when that ancestor's effective_cpus
> expands.  Because cs now has a non-zero partition_root_state and
> remote_partition is false, update_cpumasks_hier() overwrites cs->prs_err
> with PERR_NOTPART (or PERR_INVPARENT).
> 
> CPU0                                    CPU1
> update_prstate()
>    partition_disable(cs, -new_prs, err)
>      cs->remote_partition = false
>      partition_state_update(...)
>      notify_partition_change(...)
>      update_sibling_cpumasks(...)
>        update_cpumasks_hier()
>          WRITE_ONCE(cs->prs_err,
>                     PERR_NOTPART)
>                                          cpuset_partition_show()
>                                            READ_ONCE(cs->prs_err)
>                                            <-- sees PERR_NOTPART
>    WRITE_ONCE(cs->prs_err, err)
> 
> Since cpuset_partition_show() reads cs->partition_root_state and
> cs->prs_err without cpuset_mutex or callback_lock, a reader woken by the
> early notification can observe the wrong invalidation reason until
> update_prstate() restores err at out:.
> 

Right. The walk from top_cpuset can reach the remote partition being
disabled and reset its prs_err before update_prstate() writes it back.
Will fix it in partition_disable() (patch 2) in v8: set prs_err again
after the propagation and notify the change at the end, so the reader
is only woken up with the final state and error code:

	if (changed) {
		...
		update_sibling_cpumasks(parent, cs, tmp);
		WRITE_ONCE(cs->prs_err, prs_err);
	}
	notify_partition_change(cs, old_prs);

> 
>> @@ -4165,8 +4124,8 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>>   	if (is_remote_partition(cs) && (cpumask_empty(subpartitions_cpus) ||
>>   				       (cpumask_empty(&new_cpus) &&
>>   					partition_is_populated(cs, NULL)))) {
>> -		WRITE_ONCE(cs->prs_err, PERR_HOTPLUG);
>> -		remote_partition_disable(cs, tmp);
>> +		partition_disable(cs, -cs->partition_root_state, PERR_HOTPLUG,
>> +				  tmp);
>>   		compute_effective_cpumask(&new_cpus, cs, parent);
>>   	}
> 
> [Severity: Low]
> Does moving the cs->prs_err update into partition_state_update() open a
> store-order race with cpuset_partition_show()?
> 
> Previously, cpuset_hotplug_update_tasks() wrote PERR_HOTPLUG to cs->prs_err
> before remote_partition_disable() negated cs->partition_root_state.  Now
> partition_state_update() writes cs->partition_root_state before
> cs->prs_err.
> 
> CPU0                                    CPU1
> cpuset_hotplug_update_tasks()
>    partition_disable(..., PERR_HOTPLUG)
>      partition_state_update()
>        cs->partition_root_state = new_prs
>                                          cpuset_partition_show()
>                                            read cs->partition_root_state
>                                            READ_ONCE(cs->prs_err)
>                                            <-- sees PERR_NONE
>        WRITE_ONCE(cs->prs_err, prs_err)
> 
> Because cpuset_partition_show() reads both fields without callback_lock or
> cpuset_mutex, a concurrent reader can observe an invalid partition state
> paired with PERR_NONE and transiently omit the hotplug error reason.
> 

Will write prs_err before partition_root_state in
partition_state_update() (patch 1) in v8, as the old code did.

-- 
Best regards
Ridong

