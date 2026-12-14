Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219478;
	b=rUGndDXyX71os63Nm8n3kf8qvD/oBEt9/O8hz9wyPYCiOkNccgnnlt40VnoSvhYQBYw2
	 QnNwyBlnsquyt6CYni68gzARVEJnd5EIWUTD7SNJjaEiP17oc2THVPtQ2Vi6kTrfZ1KHz
	 yMKYQGbFegqk6RYfTISvy/FlOFWovn6aIx+5b1UPPKYmQUaWNf+4WdqqiMpIy8GnbQUdM
	 wtv/YqLLOIaixnSpeppCM2FXQuRFvSfBPMxyuLzMBPG9tSTMNPe5oQTnLjX/sntdRBNmF
	 lOML7QtVF8aJshN51BM6oXPVG8LrdxK/cUErOMG4WAKRc46kRneFnP5AFKmJmZ5eQbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219478;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7ZvnGzp8OCiZ+JLrhqiwnbX8N+2D8k1mAy3cMZG/wPI=;
	b=NGgd4gaUuPtak7SIAD8qRYJuSyEo5XIw3jyx0QE/ny8rl/6TnCil4G2YWn9G+pKTDiPl
	 hhCP6kABuMISFQT2RWktYsnfutCTP3u7qNOoZ7EunVYNYv1/gaSL+nhz/BW0UJgvHzb/Z
	 SUsN3igadx4rHqEN16K29tL7QFH29G6j8NvS+6V0ojAeStbgwBAlaN3f8eXOhCgdEKX+l
	 GnsCtpzV6H4RDuH0eWqcivcTW8EPqb1jqjy1SyfIjfSXXI8V89ZtAC/3d1Xa8SBMbG4pK
	 hzFZ+yQ/ZATceEJ/W5F0S81oEgnjBcnXDjFaRZWNho2UMj92ituBmjOusiZRaTTZFQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MKYDDUll;
	arc=none smtp.remote-ip=91.218.175.174
Received: from mta0.migadu.com (out-174.mta0.migadu.com [91.218.175.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88759606A32C
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 03:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88759606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MKYDDUll
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=nDcKsKNicSsttMpwUNtx5YQyguLo5GWAek/cXIc/EsA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797219475; v=1; x=1797824275;
 b=MKYDDUllLRaKmke1CaNeqCZsyAA5cCQ9Ne/3yRsVgGA4wP5eFn+Ps4fmujtpc1TsXkSvS2Gh
 /E2xlMrR69wdBU8oRfhTE0wNgdlBhTIprEY5G+FVgaCaXt1/pEkjoDbmSWBSXT39Dv1tE5mLW2+
 hcyLAm8YEzQOBDR9HDTqcu9c=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 243fe28b1c0713ab;
	Mon, 14 Dec 2026 03:37:55 +0000
X-Mizu-Trace-ID: 243fe28b1c0713ab
X-Migadu-Flow: FLOW_OUT
Message-ID: <a0bcb212-514f-4ff2-9d37-031b5083424d@linux.dev>
Date: Mon, 14 Dec 2026 11:37:49 +0800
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
Subject: Re: [PATCH v10 02/14] cpuset: introduce partition_disable()
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-3-ridong.chen@linux.dev>
 <sashiko-outbox-265445@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-265445@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 6:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpuset: partition_disable() transiently exposes clobbered
>    prs_err
> --
> 
> commit 0537f78b26fdb41c928744ffb35a521eeb88d077
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: introduce partition_disable()
> 
> This commit adds partition_disable() to consolidate the state updates, CPU
> mask changes, scheduler domain rebuilds, and notifications performed when
> disabling a local or remote cpuset partition.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 55d797d8977bf..cee437506e5c4 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -1783,6 +1783,71 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
> [ ... ]
>> +	spin_lock_irq(&callback_lock);
>> +	cs->remote_partition = false;
> [ ... ]
>> +	partition_state_update(cs, new_prs, prs_err);
>> +	spin_unlock_irq(&callback_lock);
>> +	/* Only a valid partition has a sched domain to remove */
>> +	if (old_prs > 0)
>> +		cpuset_force_rebuild();
>> +
>> +	/* Propagate changes in the parent's effective_cpus down the hierarchy */
>> +	if (parent_changed) {
>> +		if (!parent)
>> +			parent = &top_cpuset;
>> +		cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
>> +		update_sibling_cpumasks(parent, cs, tmp);
>> +		/* The walk from top_cpuset may reach a remote cs and reset prs_err */
>> +		WRITE_ONCE(cs->prs_err, prs_err);
>> +	}
>> +	notify_partition_change(cs, old_prs);
> 
> [Severity: Low]
> Can this transiently expose a clobbered cs->prs_err to concurrent readers of
> cpuset.cpus.partition?
> 
> When a remote partition is disabled with a non-parent error such as
> PERR_HOTPLUG, partition_state_update() publishes PRS_INVALID_ROOT or
> PRS_INVALID_ISOLATED before update_sibling_cpumasks() walks from top_cpuset.
> If a depth-1 ancestor's effective_cpus expands, that walk descends to cs.
> 
> In update_cpumasks_hier(), cs->partition_root_state is already non-zero and
> its parent is not a valid partition root, so it overwrites cs->prs_err with
> PERR_NOTPART or PERR_INVPARENT.  cpuset_partition_show() reads both fields
> without cpuset_mutex or callback_lock:
> 
> CPU0                                      CPU1
> partition_disable(cs, new_prs, prs_err)
>    cs->remote_partition = false
>    partition_state_update(cs, new_prs, prs_err)
>    update_sibling_cpumasks(&top_cpuset, ...)
>      update_cpumasks_hier(ancestor, ...)
>        WRITE_ONCE(cs->prs_err, PERR_NOTPART)
>                                            cpuset_partition_show(cs)
>                                              READ_ONCE(cs->prs_err)
>                                                <-- wrong error string
>        cpuset_update_tasks_cpumask(...)
>    WRITE_ONCE(cs->prs_err, prs_err)
> 
> While the sleepable walk runs (and even after notify_partition_change()
> wakes monitors on any invalidated child partitions mid-walk), concurrent
> readers of cs's cpuset.cpus.partition observe the invalid state paired with
> the wrong error reason until WRITE_ONCE(cs->prs_err, prs_err) restores it.
> 

This was reported on v8 as well, see my reply there [1].

This is an existing issue, not introduced by this patch. For a remote
partition, update_sibling_cpumasks() walks the children of top_cpuset
to update the siblings. It only skips cs when cs is a direct child of
top_cpuset, so for a deeper remote partition the walk descends through
its ancestor and reaches cs, whose remote_partition flag has already
been cleared. update_cpumasks_hier() then overwrites cs->prs_err with
PERR_NOTPART or PERR_INVPARENT. The baseline remote_partition_disable()
does the same walk, and update_prstate() restores prs_err afterwards,
so the same window exists there.

The final value is correct, and only the error reason shown in the
window may be stale. I don't see a clean way to avoid it in this
series, as update_cpumasks_hier() does not know which cpuset started
the disablement.

In a follow-up series, which will be sent after this series is merged,
I plan to stop using update_sibling_cpumasks() to update sibling
partitions. The walk will then no longer reach cs, and this issue
will go away.

[1] 
https://lore.kernel.org/cgroups/20261208112928.753766-1-ridong.chen@linux.dev/T/#ma3c28bab394fd73c106525c5bf69dd1761e88d66

-- 
Best regards
Ridong

