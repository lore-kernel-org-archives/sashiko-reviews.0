Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557682;
	b=322NliniES0jepVWgWEdyg89c9bHma3iDsxI9fNYW2deZl1uFGS9chi9bhfUhewA5jLt
	 EhURefJWw5/jt4yy9DoVNsqUoF+oqFz+5lKlYDqNHFpCH3/hY9vt7yqjpL6jfHX9HIGTG
	 hrIsWl2ZUGFY99/YDBc42rpIWk+A1CNYbAuaAHAkeoiwqcOCV0dUHehWwsD5qsr/D0lyv
	 w4UeY9EK3wZfVi5Yi4vE7dFT6frXR1h7icdlccd59cxzybNzt20Qq5IsbJytPPw1Nzhwq
	 h1CT6cJotznKCU7glt1YzZk+ughNJzagIQsEf3ooMWhStAmTMqlFXdMl+++7p1WwOGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557682;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=96PH38aXvmR7HRq+IW3SmyKvbnmbsl/JUuI467d3SR8=;
	b=D5V03Z4TLOtOcfdgMzn/UHShp3phP6UwV5+b3IyAmucrGOvsjzp6R7bCoqnrQYVZdBVM
	 0TEnEWCj+nnM0Ho9/ely2ecXA0VTMFIbgu64qDC2eOUBTQnNcUru1XNyWw/wSDJEpTuSz
	 /IPKc/3vCu+QJ+7/hHlsY9v34Pb/uR+YX5l8KZC1HaAC3r0n7PUY8ATibqTfDepy5+qSp
	 Fxh4OpThJp3nLFAIkrzG6mBbTzxwV41y95WnY4TkCqYywCOkYqSDx/F+WngbN5t64iDt0
	 i5YrVMTpkSkRBVWknGF36PTOprfmDr+wQkubS1p2a9dEfKRzPj8V7XycpttdsbPJvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pzTLNrBV;
	arc=none smtp.remote-ip=95.215.58.101
Received: from mta1.migadu.com (out-101.mta1.migadu.com [95.215.58.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743B6606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pzTLNrBV
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=pNRRfCd5G4qD3XCuvKtem8mBP7KDdLFHh/5DPfW8xSA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797557679; v=1; x=1798162479;
 b=pzTLNrBVwyHLuXkGLDM8L6g1O/FYENREeOA9s9VOb4gkkeIIBLs6FXghFqfqixJgx86n5nuC
 pWFZZquvXPy3JoB5QnmKgVbx3uh1ZAbiWOFrhDrYcDuaiMAkww0BQKruVM7dEwNwzBVsnWq4fZQ
 JGtemH8Tc9n9cNa9NbsIVB+o=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0e754d56bd88c6fc;
	Fri, 18 Dec 2026 01:34:39 +0000
X-Mizu-Trace-ID: 0e754d56bd88c6fc
X-Migadu-Flow: FLOW_OUT
Message-ID: <b499f0a4-d515-438c-a965-7e54335576ae@linux.dev>
Date: Fri, 18 Dec 2026 09:34:33 +0800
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
Subject: Re: [PATCH v10 11/14] cpuset: track subpartitions_cpus clearing in
 hotplug
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-12-ridong.chen@linux.dev>
 <sashiko-outbox-265549@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-265549@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 8:48 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] cpuset: inaccurate revival comment in
>    cpuset_hotplug_update_tasks()
> - [Low] cpuset: missing Fixes trailer for commit aa7d3a56a20f
> --
> 
> commit 228be24dcdc4323d59e84e6b8552ad807baa8d10
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
>> cpuset: track subpartitions_cpus clearing in hotplug
>>
>> When top_cpuset runs out of CPUs on hotplug, cpuset_handle_hotplug()
>> clears subpartitions_cpus, and the partitions under top_cpuset are
>> invalidated as cpuset_hotplug_update_tasks() finds subpartitions_cpus
>> empty. partition_disable() also skips its warning for a remote
>> partition in this case.
>>
>> subpartitions_cpus may not stay empty during the walk, as a partition
>> revived in the walk puts its CPUs back. Add a subpartitions_cleared
>> flag, set when subpartitions_cpus is cleared and reset after all the
>> descendants are updated, and check it instead of an empty
>> subpartitions_cpus. While it is set, an invalid partition is not
>> revived.
>>
>> The warning in partition_disable() is also only skipped while the flag
>> is set, instead of whenever subpartitions_cpus is empty.
>>
>> Suggested-by: Waiman Long <longman@redhat.com>
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> 

Thanks for the review.

> [Severity: Low]
> This fixes the cpumask_empty(subpartitions_cpus) invalidation checks and
> warning bypass introduced by commit aa7d3a56a20f ("cpuset: fix warning
> when disabling remote partition").  Should this include:
> 
>    Fixes: aa7d3a56a20f ("cpuset: fix warning when disabling remote partition")
> 

No. In the base, when top_cpuset runs out of CPUs, all the active CPUs
belong to valid partitions, so an invalid partition with an active CPU
overlaps a sibling and cannot be revived for the exclusivity check.
subpartitions_cpus stays empty in the walk, and the checks added by
aa7d3a56a20f work. The revival becomes possible only with the changes in
this series, so the flag is needed by the series itself.

>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index a319977002363..6b7adf4e73641 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -4170,18 +4176,21 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>>   	 * 1) empty effective cpus but not valid empty partition.
>>   	 * 2) parent is invalid or doesn't grant any cpus to child
>>   	 *    partitions.
>> -	 * 3) subpartitions_cpus is empty.
>> +	 * 3) subpartitions_cpus has been cleared.
>>   	 */
>>   	if (is_local_partition(cs) &&
>>   	    (!is_partition_valid(parent) ||
>>   	     tasks_nocpu_error(parent, cs, &new_cpus) ||
>> -	     cpumask_empty(subpartitions_cpus)))
>> +	     subpartitions_cleared))
>>   		partcmd = partcmd_invalidate;
>>   	/*
>>   	 * On the other hand, an invalid partition root may be transitioned
>>   	 * back to a regular one if its effective xcpus has an active CPU.
>> +	 * No partition is revived after subpartitions_cpus is cleared, or
>> +	 * the partitions visited later would not be invalidated.
>>   	 */
>>   	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
>> +		 !subpartitions_cleared &&
>>   		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
>>   		partcmd = partcmd_update;
> 
> [Severity: Low]
> Is this comment accurate now that the invalidation checks use
> subpartitions_cleared?
> 
> subpartitions_cleared stays true for the entire descendant walk in
> cpuset_handle_hotplug(), so later partitions would still be invalidated
> even if a revived partition put CPUs back into subpartitions_cpus.
> 
> Skipping revival here prevents CPUs from being reclaimed into
> subpartitions_cpus and removed from top_cpuset.effective_cpus during
> teardown instead.
> 

You are right, the invalidation no longer depends on an empty
subpartitions_cpus, and a partition is not revived as it would take
CPUs from top_cpuset, which has just run out of CPUs. This comment is
replaced in patch 13, and the new one gives the same reason, so I will
fix it there in the next version.

-- 
Best regards
Ridong

