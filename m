Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626252;
	b=akdUhcQPbyRwZjotq7mlRI273uvBbNYUlHKqUA6DgEGa71x4OFpQ/ZzLU6EC9GjRNND7
	 0WR7ZTFIH9pcgF+QOrPL7fF8Vt79m7inPbqZ3tX5tZP+1pYMSK89kxlo+vEmz4o6rdL4e
	 RwXLLb1//ROSfeFDJhEXFwaj9CID+8JR243rzEgxy7+KoKEvDLizvHXxoVlya0CA02eOw
	 1As5fAmXelrdTDQ/aC9a1iAYS5ZbkOOZ4fxO/aI1QZZnd8G6TCwij825l2reQiMqznivg
	 O2UAC1VndHMJkZJQhl9hu4Wi/XIaH6onpLxdLAHOIlxTWLp3+2DNO+XLeiEuttf6mzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626252;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nMXEk+0BxivTNHeKEP8ncdXCJNN/gV7h22vKAuP7REg=;
	b=JgmtlNQHukA15FKh4b37Whc5Okv9+7CjvqgPbOO0Sj7OjoRsz7FIPKDWGGRSVK/t4+Ub
	 JPpONRZCHUtjvGe8gj+vSmmiJOMLfytZJe+Th3BSkjtNo2C0R4I2r6ORTjD2hcZJrMwtf
	 yCxFqJRSgsmVNAEoZ4/kTj9iDfIqSkv/eZBI3eA7HbZQXuR+JCHUZMiwY8gnKBvx6if9P
	 vq+ykg1RBE28UMfF8nQCdXPzvhTGN9YgXE3D8XA8DzI7HEdqLKN7K3yXVjpHNDEpGxs6n
	 7B7TPN2e+k2VKESns4iaF4S1YXM85G+qh1YcL/dYToE3K2rpNLzYmXDKSmrhGaGVlEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AQ757LEf;
	arc=none smtp.remote-ip=95.215.58.45
Received: from mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFAB606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 06:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AQ757LEf
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=0BUjqPhF5OoiIQEQx8eqvAoAbir2sjWbk3DQoy8fzIM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796626249; v=1; x=1797231049;
 b=AQ757LEfOqqCQpZjynr1L9KSrAli02wPmsnqI0ShV0nOWHO/3MpgUHUiPZRhkydW/ExBwg9h
 mZ9P4qN69abG5JXSsF/r5P98OZjTqaY/jbAeC7T/0xPDuyMZGSBts4eh7U8S5x0Hd5vEi0ZcA/R
 W3O2JgkBoeKb0H0o1tghWyWI=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 72d9b0eda43e8469;
	Mon, 07 Dec 2026 06:50:49 +0000
X-Mizu-Trace-ID: 72d9b0eda43e8469
X-Migadu-Flow: FLOW_OUT
Message-ID: <387574c5-8e02-49c8-a636-d4ef623fce09@linux.dev>
Date: Mon, 7 Dec 2026 14:50:41 +0800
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
Subject: Re: [PATCH v7 02/13] cpuset: introduce partition_disable()
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>
References: <20261207030509.3673785-1-ridong.chen@linux.dev>
 <20261207030509.3673785-3-ridong.chen@linux.dev>
 <sashiko-outbox-253214@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-253214@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/2026 11:28 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] cgroup/cpuset: partition_disable() propagates when no CPUs
>    are returned
> - [Medium] cgroup/cpuset: partition_disable() clobbers prs_err for
>    remote partitions
> --
> 
> commit 96ff42e540cbde01e8b8d2bf389d3010ee7500c7
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: introduce partition_disable()
> 
> This commit introduces partition_disable() to consolidate the cleanup,
> state updates, and parent effective_cpus propagation performed when
> disabling a cpuset partition.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 09b32569f41ca..683cee16e8317 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -1775,6 +1775,67 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
> 
> [ ... ]
> 
>> +static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
>> +					     enum prs_errcode prs_err,
>> +					     struct tmpmasks *tmp)
>> +{
>> +	struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
>> +	int old_prs = cs->partition_root_state;
> 
> [ ... ]
> 
>> +	spin_lock_irq(&callback_lock);
>> +	cs->remote_partition = false;
>> +	/* Only give back the CPUs granted by a valid parent, it may have shrunk */
>> +	if (is_partition_valid(cs) && (!parent || is_partition_valid(parent))) {
>> +		if (parent)
>> +			cpumask_and(cs->effective_xcpus, cs->effective_xcpus,
>> +				    parent->effective_xcpus);
>> +		partition_xcpus_del(old_prs, parent, cs->effective_xcpus);
>> +	}
>> +	/*
>> +	 * effective_xcpus may need to be changed. Skip it if exclusive_cpus is
>> +	 * empty, as reset_partition_data() clears it below.
>> +	 */
>> +	if (!cpumask_empty(cs->exclusive_cpus))
>> +		compute_excpus(cs, cs->effective_xcpus);
>> +	partition_state_update(cs, new_prs, prs_err);
>> +	spin_unlock_irq(&callback_lock);
>> +	cpuset_force_rebuild();
>> +	notify_partition_change(cs, old_prs);
>> +
>> +	/* A member or an invalid partition owns no CPU, nothing to propagate */
>> +	if (old_prs <= 0)
>> +		return;
> 
> [Severity: Medium]
> Can this propagate to parent tasks and siblings even when
> parent->effective_cpus did not change?
> 
> When a valid local partition is disabled under an invalid parent (such as
> during CPU hotplug) or after the parent shrank away all overlapping
> effective_xcpus, partition_xcpus_del() is skipped or returns early without
> modifying parent->effective_cpus.
> 
> Checking only old_prs <= 0 still clobbers tmp->new_cpus, walks siblings, and
> calls set_cpus_allowed_ptr() on every task in parent.  Tracking whether any
> CPUs were actually returned and returning early otherwise would avoid this.
> 

Right, the propagation is not needed when no CPU is given back to the
parent. Will skip it in v8, the same as the old local partition path
which only propagated when CPUs were added back to the parent:

	bool changed = false;
	...
	if (is_partition_valid(cs) && (!parent || is_partition_valid(parent))) {
		if (parent)
			cpumask_and(cs->effective_xcpus, cs->effective_xcpus,
				    parent->effective_xcpus);
		changed = !cpumask_empty(cs->effective_xcpus);
		partition_xcpus_del(old_prs, parent, cs->effective_xcpus);
	}
	...
	/* Nothing to propagate if the parent's effective_cpus is unchanged */
	if (!changed)
		return;

The old "old_prs <= 0" check is dropped, as changed can only be set
for a valid partition.

>> +
>> +	/* Propagate changes in the parent's effective_cpus down the hierarchy */
>> +	if (!parent)
>> +		parent = &top_cpuset;
>> +	cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
>> +	update_sibling_cpumasks(parent, cs, tmp);
>> +}
> 
> [Severity: Medium]
> Will update_sibling_cpumasks() overwrite cs->prs_err when disabling a remote
> partition on error?
> 
> Because a remote partition is never a direct child of top_cpuset,
> sibling == cs is false when update_sibling_cpumasks(&top_cpuset, cs, tmp)
> iterates top_cpuset's children.  Returning CPUs to top_cpuset changes the
> effective_cpus of cs's top-level ancestor, triggering update_cpumasks_hier().
> 
> Since cs->remote_partition was already cleared and cs->partition_root_state is
> now negative, update_cpumasks_hier() descends to cs as a non-remote partition
> under a non-partition parent and overwrites cs->prs_err:
> 
> kernel/cgroup/cpuset.c:update_cpumasks_hier() {
>      ...
> 		if ((cp != cs) && old_prs) {
> 			...
> 			default:
> 				if (is_partition_valid(cp))
> 					new_prs = -old_prs;
> 
> 				WRITE_ONCE(cp->prs_err,
> 					   is_partition_invalid(parent)
> 					   ? PERR_INVPARENT : PERR_NOTPART);
> 				break;
> 			}
> 		}
>      ...
> }
> 
> This replaces the actual failure reason (such as PERR_CPUSEMPTY or
> PERR_NOCPUS) exposed via cpuset.cpus.partition with PERR_NOTPART or
> PERR_INVPARENT.
> 

This is the same as the existing remote_partition_disable(), which also
clears remote_partition and sets the invalid state before calling
update_sibling_cpumasks(&top_cpuset, NULL, tmp). This series keeps that
behavior unchanged. I have a follow-up series that will stop
update_sibling_cpumasks() from touching the partition fields of an
already handled partition, which will address this.

-- 
Best regards
Ridong

