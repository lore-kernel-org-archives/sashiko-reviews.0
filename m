Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219683;
	b=iWkldaWz5wcwJl7i4ScKjFn2hEdRFCZuNbsSQYsrl6cI2ug2hUgNb4CKVKolq5+AsDZQ
	 JdZmPnOfpUAwQnhi/3tyuQx+yBlbD61POqILfHVmir0+63bBqXrJG8k6WwoOqE8JN4/KZ
	 9N1HypNNI6z7X/Y8sOGUO9TAJ8LfETp8j5ga+JUpenA6w4QacWzeL/5AJkbOFQLcrx6h7
	 F9fmy3wb+5iMODD4xkdUvauQ+8fauSl3Ek5D+8vBhFrbXCQST06rEf3I5t/0PiBhY8Ow7
	 49i2eD5/tzzp+MHFmW+AKD3emnDOOzXZ+zXR37WnX4Cxbczv0p2wbK/R3D/KF82tILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219683;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=t/dwFMxy4SQlPDzGvMbnkDOEZDm0l7wpDLCWQmaMsyo=;
	b=On/N/EOUTWEEBRq4CRH4SYLoxlcGlvuzeKHg2hRj3R9/0thAT5cgtfr+Kraxk9vpkS+z
	 O0nhzc/giDI30UMccP8czJjSH7ikqDvYbEd/xZplFytX+Co1Dws8K2TpzT9QeBAl6zl2+
	 8IDiLD5cwrxH34KnQohiseTlRGUUjYTrQPb2rfqm62+rktRCyZ+OcI10B7EbIDnF4lZLf
	 EA4ZaN2yu4DkzCcxt5dAy/SeZ5L9hXtS6gRbEVYiV504Im8WY2O1QHSj1WdkUrSdsQGkD
	 hyGvaGGCZ9CwtHd/NO1b1eIeWXRvQ9kNKnh798IBx6TWvlDlge2PS7RtbDstDnuJvCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="VmLC/EtQ";
	arc=none smtp.remote-ip=91.218.175.200
Received: from mta0.migadu.com (out-200.mta0.migadu.com [91.218.175.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AD1606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 03:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VmLC/EtQ
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=BBv1q7mGPHQewvzQkkwTKcN1tFJkAUPPblIS/djLPA8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797219681; v=1; x=1797824481;
 b=VmLC/EtQookur1+4GIhiXo6nWs6kdJr3aY7s/KZTXASemTKCbISWxGcLGYetPG1jYyvGj96N
 mruMxwHn1nQVXaKT3utc8aADi8RVjOAIafrGw+bo7SXCU7fI7JnREyxKt/E7hqm8o93yvtvXXB1
 x4ibEwO/RX62e2LHfLiuDETY=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8be86507a2073264;
	Mon, 14 Dec 2026 03:41:21 +0000
X-Mizu-Trace-ID: 8be86507a2073264
X-Migadu-Flow: FLOW_OUT
Message-ID: <d7f22ede-44df-4d10-a726-337cf19b06c4@linux.dev>
Date: Mon, 14 Dec 2026 11:41:19 +0800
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
Subject: Re: [PATCH v10 05/14] cpuset: use partition_disable() for remote
 partition disablement
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-6-ridong.chen@linux.dev>
 <sashiko-outbox-265487@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-265487@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 7:40 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] cpuset: transient prs_err clobber in partition_disable() visible
>    locklessly
> - [Low] cpuset: duplicate and early notify_partition_change() in
>    partition_disable()
> --
> 
> commit fe13c68932299e9a8853e86069fb4daf8267c820
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use partition_disable() for remote partition disablement
> 
> This commit removes remote_partition_disable() and switches its callers
> to call partition_disable() directly, passing the target partition root
> state and error code explicitly.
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
> Unlike remote_partition_disable(), partition_disable() calls
> notify_partition_change() internally.  When update_cpumasks_hier() calls
> remote_cpus_update(), it notifies before cp->effective_cpus and
> cp->prs_err are finalized, and then notifies a second time with old_prs.
> 
> The same early and duplicate notification happens in update_prstate()
> before update_cpumasks_hier() and update_partition_sd_lb(), and
> partition_cpus_change() notifies before callers copy trialcs into cs.
> 
> In cgroup_file_notify(), the immediate second call hits time_in_range()
> and arms cfile->notify_timer via timer_reduce(), delivering a spurious
> second wakeup after CGROUP_FILE_NOTIFY_MIN_INTV while readers woken by
> the first notification can read stale cpumasks or transient prs_err.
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
> Can passing a negative new_prs to partition_disable() expose a transient
> wrong prs_err to concurrent readers of cpuset.cpus.partition?
> 
> Previously remote_partition_disable() saw cs->prs_err == 0 here and set
> PRS_MEMBER, so update_cpumasks_hier() skipped overwriting cs->prs_err.
> Now partition_disable() publishes the negative state with
> remote_partition cleared before calling update_sibling_cpumasks():
> 
> CPU0                                CPU1
> update_prstate()
>    partition_disable(cs, -new_prs, err, ...)
>      cs->remote_partition = false
>      partition_state_update(cs, -new_prs, err)
>      spin_unlock_irq(&callback_lock)
>      update_sibling_cpumasks(&top_cpuset, cs, ...)
>        update_cpumasks_hier()
>          WRITE_ONCE(cs->prs_err, PERR_NOTPART)
>                                      cpuset_partition_show()
>                                        READ_ONCE(cs->prs_err)
>                                        <-- sees wrong error string
>      WRITE_ONCE(cs->prs_err, err)
> 
> Because cs sits under a non-partition ancestor, update_sibling_cpumasks()
> overwrites cs->prs_err with PERR_NOTPART or PERR_INVPARENT until
> partition_disable() restores it.  cpuset_partition_show() reads locklessly,
> so userspace can briefly see the wrong error string during this window.
> 

This is the same issue as the one reported on patch 2. It is an existing
issue, the baseline remote_partition_disable() does the same walk from
top_cpuset, and the final value is correct. It will go away in the
follow-up series, where update_sibling_cpumasks() will no longer be used
to update sibling partitions.

-- 
Best regards
Ridong

