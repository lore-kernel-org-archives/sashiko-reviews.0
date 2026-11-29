Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923469;
	b=c5bOjVyIAFgM1fEAdgl9T/W0mhGYSInh254/Hjob4OcdSVt1HuTH0s0pKLQjNxBPzpay
	 uK9NrxEUxmtN7efJIaD0t9f8IV0/gk3PexA9Wa2fuAdnqCMb98so/94+0Nhxi5IOG+kxZ
	 OyDTZlxi9ApxQzfdJjBYPr+P2Jf2WSWTqplGqrdzLEtyIvl3pN26yUSgsKd+Z7FOnU4MW
	 0WzuVCPe8lZuIs8NVvGkeeVxRufy9n3dPxcBRog3R1yTAngpSGujg5ioifPQMGmaH2TMZ
	 MYUExINBQnjxbfrREXc0eDI7CmjJ3THYkP9y9i35GAvCmPVdRovkKXb19FJ7NVfuguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923469;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zt/BSBuc1VfqpAkh8uyBtAez6mLiYmHzw++YmQ/JRWc=;
	b=xNfN/qnvhCS35bdNvYJNfCm1KIBMjgRDQgf7blrK69yxhQeFXV7JfUzwCUUrabIBKHc7
	 vMI57hBnyN9e2Tz63h8yShhRUqWgm4NmfJXLdaDeg1TpgqbKOwumFHLOTbB/t8I8NnJpB
	 9viCbSP8pLBSzwnMdtVXTUg8qFHsCns3oj+OzWTZTR7NknQs/hvuzcMC1Pj7Cxqu0TDk3
	 j2myOcOYBJS5jbz3ut+tDLKiGJOBK0h8k42KvI7o3APF7JyDL23CUz2sWublOPjzZ9p9E
	 DUFzQa+ZGJfujDpfLTbEJm172N4tnZYbJDSWJcD8nOvGgAYPW76PUPYPGz92TVzEszg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oFEeBqFv;
	arc=none smtp.remote-ip=95.215.58.123
Received: from mta1.migadu.com (out-123.mta1.migadu.com [95.215.58.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA925606A31C
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 03:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA925606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oFEeBqFv
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=K1IVIKn1e53iBmr/NdhAOttrK3evyvMaAlnie/SHYxA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795923465; v=1; x=1796528265;
 b=oFEeBqFv6h0PZlc4ehFAvyG4H/aT2+ODaq+nlbxDOhEHLsaipBt8kEjKIgqwCksktLNyVRTA
 tmKo5jZIeNzdx3I0qwam/0uLYQBmrm2woFOy6OefobFlIJTO20ehiqmiI6vWvpnHibw5pfohrFW
 ahsAHs5mkUBJl5HTaflXTRbE=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 10237c493b00c137;
	Sun, 29 Nov 2026 03:37:45 +0000
X-Mizu-Trace-ID: 10237c493b00c137
X-Migadu-Flow: FLOW_OUT
Message-ID: <a4463d50-b723-4c3e-9eb4-8d9400617bfe@linux.dev>
Date: Sun, 29 Nov 2026 11:37:41 +0800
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
Subject: Re: [PATCH v6 05/12] cpuset: use partition_disable() for remote
 partition disablement
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-6-ridong.chen@linux.dev>
 <sashiko-outbox-239291@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-239291@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/29/2026 11:06 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] cpuset: wrong target state passed to partition_disable() in
>    update_prstate()
> --
> 
> commit 578bb8b426aece09d5b9dfc73a46c2732744949f
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: use partition_disable() for remote partition disablement
> 
> This commit removes remote_partition_disable() and replaces its callers
> with partition_disable(), passing the target partition root state directly.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 895e8aa455c14..f31512de96672 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> [ ... ]
>> @@ -3210,7 +3168,7 @@ static int update_prstate(struct cpuset *cs, int new_prs)
>>   
>>   	if (disable_partition) {
>>   		if (is_remote_partition(cs))
>> -			remote_partition_disable(cs, &tmpmask);
>> +			partition_disable(cs, PRS_MEMBER, PERR_NONE, &tmpmask);
>>   		else
>>   			update_parent_effective_cpumask(cs, partcmd_disable,
>>   							NULL, &tmpmask);
> 
> [Severity: Medium]
> Does passing PRS_MEMBER and PERR_NONE to partition_disable() set the wrong
> partition state and fire a premature notification when switching a remote
> partition between PRS_ROOT and PRS_ISOLATED fails?
> 
> disable_partition is also set when prstate_housekeeping_conflict() fails in
> the old_prs && new_prs branch, where the target state is -new_prs with
> error err rather than PRS_MEMBER.  Unlike remote_partition_disable(),
> partition_disable() updates cs->partition_root_state to new_prs and
> immediately calls notify_partition_change(cs, old_prs) before propagating
> top_cpuset cpumask changes:
> 
> kernel/cgroup/cpuset.c:partition_disable() {
> 	...
> 	partition_state_update(cs, new_prs, prs_err);
> 	spin_unlock_irq(&callback_lock);
> 	cpuset_force_rebuild();
> 	notify_partition_change(cs, old_prs);
> 	...
> }
> 
> Because cs->partition_root_state is only overwritten with -new_prs at the
> out: label later in update_prstate(), a reader woken by that notification
> can observe PRS_MEMBER instead of the invalid state, and the second
> notify_partition_change() at the end of update_prstate() can be suppressed
> by CGROUP_FILE_NOTIFY_MIN_INTV rate limiting.
> 

Right, the remote partition is now notified with an intermediate
PRS_MEMBER state when switching between root and isolated fails. I'll
pass the final state and error code to partition_disable() in the next
version, i.e. -new_prs and err on failure.

-- 
Best regards
Ridong

