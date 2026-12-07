Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641510;
	b=5bhYgqAF73/LbfFC82DIxe+aqAFV4s6r6GwgARXP+kWDUXvzdayannj1YNdJaWIYJLDG
	 jczokrGYO4RFmlU8IVy75OIU8UJm6klqkJmmj+iyVyMFlsI1PEH8VGbLhbO2JVCaCLCr9
	 DD9yW/BxgdyTguIiscR23safRx8h7CdSUY6j4z07k1/sNzd8kPLo5f/8/yOOQnGxu1ibP
	 gMGyS67TRCn/5MDVBDfxQR/VdLUYdWOMM5fpT6NZiBXN5TYpqZcDGgAWgYYsL2WFNxvRK
	 1zR0k6AlOZecVCFTYSwEYNpGkjgbfxMEyC++ca7x1YNSaqjRLopMZl6PoY5FWJMPVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641510;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jxZiaAPzDW9ijiRIuggOC1S3g26anka0UrAUpdOVmR0=;
	b=j6SPhMZ1jA5RRkLn4mySFN8jww8Z8JOxzJcbf5rHhG2YsX3H4azWExpFRqU0+7Q6HeJJ
	 OpAhvGuGSb/OEitS0Ew61OIg5X281CHzGaGeUoPDJibHQxynanoOxAeGpz9jx3/A8yXtR
	 IXMs6oLBTW+5GGttrsGoIZNklfFxBraCkeGp9yBxps+yiX+Q1rK0XcNeFJxnSAz+bTnmS
	 WmtLxM9iNDPiA5ohzkKKYcJsgGxI7kbR52I4vlAw3yf4f9gy6av8ePijmSOOTK2GjtisA
	 7GWKLw7wCcFXe+0/0duJrw4kq/68vx7z12LI1RCfvRWqkzkgyCN6TWN0BRiNWMEpGKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qG8e0gcz;
	arc=none smtp.remote-ip=95.215.58.125
Received: from mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE58606A321
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 11:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE58606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qG8e0gcz
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=vsOh6u3th+qVENlQ9MGuihp8Z+3ymZiJTF5hUm1N+g4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796641506; v=1; x=1797246306;
 b=qG8e0gcz2Ms7hfgYFCQvIgnCepsDj0l4jDAcvz/X4ApXfomwKKg6YOEjDEtE2OwkXXsUHpFk
 2DHUqGXfYEmuX0/Ihg7tnwdAQzF0TZEeM7+vrgPN2TmSANvYLTEuVatdmKkWXuOrg6daUVGQRXe
 IbzTGIuErMExP0kWK7H91fVk=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id bc07938439ac2b7a;
	Mon, 07 Dec 2026 11:05:06 +0000
X-Mizu-Trace-ID: bc07938439ac2b7a
X-Migadu-Flow: FLOW_OUT
Message-ID: <41999c26-ccec-49c3-84e9-004bdc7332bd@linux.dev>
Date: Mon, 7 Dec 2026 19:04:56 +0800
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
Subject: Re: [PATCH v7 11/13] cpuset: introduce local_partition_update()
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 ridong.chen@linux.dev
References: <20261207030509.3673785-1-ridong.chen@linux.dev>
 <20261207030509.3673785-12-ridong.chen@linux.dev>
 <sashiko-outbox-253250@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-253250@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/2026 11:57 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] cpuset: partition_disable() propagates to parent when no CPUs
>    return
> - [Medium] cpuset: incomplete child invalidation in
>    __local_partition_update()
> - [Medium] cpuset: stale child effective_xcpus after parent hotplug
>    disable
> - [Low] cpuset: duplicate validate_partition() in
>    __local_partition_update()
> --
> 
> commit 74197449cea60d0150aa7c3f33a250fee1d13fda
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: introduce local_partition_update()
> 
> This commit adds __local_partition_update() and local_partition_update()
> to validate and update, revive, or invalidate local partitions in place
> of the partcmd_update path in update_parent_effective_cpumask().
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index a9a8a953172b2..0c18e5cab8130 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -2106,6 +2106,86 @@ static int local_partition_enable(struct cpuset *cs,
>>   	return 0;
>>   }
> 
> [ ... ]
> 
>> +static int __local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
>> +				    struct cpumask *excpus, struct tmpmasks *tmp,
>> +				    bool excl_check)
>> +{
> 
> [ ... ]
> 
>> +	/* An invalid partition owns no CPU to give back */
>> +	if (is_partition_valid(cs))
>> +		cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
>> +	else
>> +		cpumask_clear(tmp->delmask);
>> +	part_error = validate_local_partition(cs, new_prs, excpus,
>> +					      excl_check, tmp->delmask);
> 
> [Severity: Low]
> Once commit "cpuset: use local_partition_update() to update local partition"
> wires partition_cpus_change() into __local_partition_update(), doesn't this
> run validate_partition() twice with the same masks?
> 
> partition_cpus_change() already computes tmp->delmask and calls
> validate_partition() before dispatching here.  Re-running
> validate_local_partition() repeats prstate_housekeeping_conflict() (including
> its cpumask allocation) and tasks_nocpu_error(), reversing commit
> 63572eb9ab96 ("cgroup/cpuset: Drop redundant no-cpu check in partcmd_update
> with newmask").
> 

Right, the check is done twice for a local partition, with the same
result. The pre-validation in partition_cpus_change() is still needed
for a remote partition, as remote_cpus_update() doesn't do the full
validation yet. In a follow-up series, the patch "cpuset: remove
unnecessary validation in partition_cpus_change()" drops it for both
after adding validate_remote_partition().

https://lore.kernel.org/cgroups/20261101114206.2434398-23-ridong.chen@linux.dev/

>> +	if (part_error) {
>> +		/*
>> +		 * An invalid partition only updates its error code, and
>> +		 * keeps it if the parent is not a valid partition root.
>> +		 */
>> +		if (is_partition_valid(cs)) {
>> +			partition_disable(cs, -new_prs, part_error, tmp);
>> +			update_partition_sd_lb(cs, old_prs);
> 
> [Severity: Medium]
> Does calling partition_disable() here cause unnecessary task and sibling
> updates on the parent when no CPUs are actually returned?
> 
> When a parent partition is invalidated during CPU hotplug or shrunk so its
> effective_xcpus no longer overlaps its N child partitions,
> partition_disable() skips partition_xcpus_del() or removes an empty mask,
> leaving parent->effective_cpus unchanged:
> 
> kernel/cgroup/cpuset.c:partition_disable() {
> 	...
> 	/* A member or an invalid partition owns no CPU, nothing to propagate */
> 	if (old_prs <= 0)
> 		return;
> 
> 	/* Propagate changes in the parent's effective_cpus down the hierarchy */
> 	if (!parent)
> 		parent = &top_cpuset;
> 	cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
> 	update_sibling_cpumasks(parent, cs, tmp);
> }
> 
> Because partition_disable() only checks old_prs <= 0, every invalidated
> child still triggers cpuset_update_tasks_cpumask() and
> update_sibling_cpumasks() under cpuset_mutex, turning this into O(N * M)
> task updates and O(N^2) sibling scans compared to update_parent_effective_cpumask()
> which guarded propagation on adding || deleting.  Gating propagation on
> whether CPUs were actually returned to the parent would avoid this
> regression.
> 

Right, this is the same issue as the first one in patch 2. Will fix it
in partition_disable() (patch 2) in v8 by only propagating the change
when CPUs are given back to the parent, as the old code did with
"adding || deleting":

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
         if (changed) {
                 ...
         }

So invalidating the child partitions under an invalid or shrunk parent
no longer re-affines the tasks of the parent or walks its siblings.

>> +		} else if (is_partition_valid(parent)) {
>> +			WRITE_ONCE(cs->prs_err, part_error);
>> +		}
>> +		return part_error;
>> +	}
> 
> [Severity: Medium]
> Can disabling a local parent partition during CPU hotplug leave a child's
> effective_xcpus stale?
> 
> When a valid parent partition with empty exclusive_cpus loses all its CPUs
> on hotplug, partition_disable() clears parent->effective_xcpus via
> reset_partition_data() and only propagates to parent's siblings, not its
> children.  When the hotplug walk then visits a child with explicit
> exclusive_cpus, a member child skips local_partition_update() and an
> already-invalid child returns early here on PERR_INVPARENT without
> recomputing effective_xcpus.
> 
> That leaves child->effective_xcpus non-empty while parent->effective_xcpus
> is empty, exposing stale cpuset.cpus.exclusive.effective and allowing a
> grandchild to enable a remote partition from that stale mask once the CPU
> comes back online.
> 

Right. The hotplug path doesn't recompute effective_xcpus for a member
or an invalid child after the parent clears its effective_xcpus. Will
recompute it in cpuset_hotplug_update_tasks() (patch 12) in v8 for a
cpuset with cpuset.cpus.exclusive set that is not a valid partition,
the same as update_cpumasks_hier() does:

update_tasks:
         /*
          * The parent may have cleared its effective_xcpus or invalidated cs
          * in place, update it as update_cpumasks_hier() does.
          */
         if (cpuset_v2() && !is_partition_valid(cs)) {
                 spin_lock_irq(&callback_lock);
                 if (!cpumask_empty(cs->exclusive_cpus))
                         compute_excpus(cs, cs->effective_xcpus);
                 else
                         cpumask_clear(cs->effective_xcpus);
                 spin_unlock_irq(&callback_lock);
         }

As the hotplug walk is top down, the parent is handled first, so the
child follows the parent's effective_xcpus while the CPUs are offline.

> 
>> +static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
>> +{
>> +	/* Only an invalid partition without exclusive_cpus needs the check */
>> +	bool excl_check = is_partition_invalid(cs) &&
>> +			  cpumask_empty(cs->exclusive_cpus);
>> +
>> +	compute_excpus(cs, tmp->new_cpus);
>> +	return __local_partition_update(cs, NULL, tmp->new_cpus, tmp,
>> +					excl_check);
>> +}
> 
> [Severity: Medium]
> How does this interact with a child partition that
> compute_partition_effective_cpumask() already invalidated in place?
> 
> When a populated parent shrinks or loses a CPU on hotplug,
> compute_partition_effective_cpumask() sets child->prs_err = PERR_NOCPUS and
> negates child->partition_root_state without calling reset_partition_data()
> or update_partition_sd_lb().  When the walk then calls
> local_partition_update() on that child with empty exclusive_cpus,
> is_partition_invalid(cs) is already true so excl_check is set, and
> validate_local_partition() checks is_user_xcpus_exclusive() before
> validate_partition().  If a member sibling overlaps cpus_allowed,
> __local_partition_update() overwrites prs_err from PERR_NOCPUS to
> PERR_NOTEXCL.
> 

As Waiman suggested in v6, excl_check will be dropped from
validate_local_partition() and __local_partition_update() in v8, and
the check is open coded in local_partition_update(), which reports
PERR_NOTEXCL before the other checks.

When both PERR_NOCPUS and PERR_NOTEXCL apply, the partition can't be
revived until both are resolved, so reporting either of them is
acceptable. PERR_NOTEXCL also stays after the CPUs come back online,
while PERR_NOCPUS goes away.

> Additionally, during CPU hotplug, seeing is_partition_valid(cs) == false
> causes __local_partition_update() to skip partition_disable() and
> update_partition_sd_lb(), leaving stale non-empty effective_xcpus (which
> blocks sibling exclusive_cpus claims) and stale CS_SCHED_LOAD_BALANCE if
> the child was an isolated partition.
> 

Right. Will update effective_xcpus in cpuset_hotplug_update_tasks()
(patch 12) in v8 for any cpuset that is not a valid partition, the same
as update_cpumasks_hier() does:

update_tasks:
         /*
          * The parent may have cleared its effective_xcpus or invalidated cs
          * in place, update it as update_cpumasks_hier() does.
          */
         if (cpuset_v2() && !is_partition_valid(cs)) {
                 spin_lock_irq(&callback_lock);
                 if (!cpumask_empty(cs->exclusive_cpus))
                         compute_excpus(cs, cs->effective_xcpus);
                 else
                         cpumask_clear(cs->effective_xcpus);
                 spin_unlock_irq(&callback_lock);
         }

So a child invalidated in place no longer keeps its CPUs from the
siblings, which also covers the stale child effective_xcpus case above.
The load balance flag doesn't affect the sched domains of an invalid
partition on cgroup v2, and is set again when the partition is revived.

-- 
Best regards
Ridong

