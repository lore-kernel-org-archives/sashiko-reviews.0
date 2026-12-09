Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781444;
	b=vJ8ispMKx50SF0gB26YCX/G4knz5GCO6PDjdIkG5wABB/fxF2PpsizKFEJEukCmF5KNu
	 ZnIx0mlZXxhhMFZPv1WopxJOVnYFu2oXvCvkIpUrSzOPqoQV4SdR0oO5p7W0pm5bLk+7X
	 gGUjO9/5zBhM3WK9BahZyXmYUFcT0AI//abPxFHOeK/lK9QiBb3SFn9MG2nxdVHLG3VVx
	 rMUBziUi+PTM3L7pHDQH9wcD2wK0bxKjPRWrKb97ri88PGOC0WYAH+Q/VsAa0hy5k0Jfy
	 kGEieEN8O0OuxxjDTEQVKBUCYQH+dTZ0rebJpU9qvDl6eYkosAZhB7Q2zTSGTkcEx0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781444;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SPU0p2CoDzVMZiIU2vDwHmdvFUIWBqTwF9+GEDP7muY=;
	b=DeEnpQsqca26/GA4buWBOhlJg9kXaHMtcH1+Nql3VPfek/yOw53Kf73TRxRt7xWD2tZw
	 BlzJ4uEk6Se3txcH+JHO+sdqXdEIVXLzbuFOwX0V1rW3gZdK+5C8h7ayUg5jRj5gO15Wv
	 Yv9dxaP0I37a6DNmN/Wyt+uw+QG3B3dIKVrvD3z0Iq4H7m54jAl0dHPrqxQELBvIjyY8Q
	 9yhz+IvZ2EPtHaH12wYOkpnSOnuhDx9OshcKfTfCk1M00blee/OLnkNa5NEVrrQdWhiJU
	 n2qeXMhMv6qExlCmhmHmtv99q057tPGDnOplFshp9GVDs5giN4c+r3mWX5+TWAa5wCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="v4ZeH/EQ";
	arc=none smtp.remote-ip=91.218.175.221
Received: from mta0.migadu.com (out-221.mta0.migadu.com [91.218.175.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB05B606A320
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 01:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB05B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v4ZeH/EQ
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=uVRMpaueod6wBXN2RvoP6y6vWJ9eO6/1LA8eKPx+wn8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796781440; v=1; x=1797386240;
 b=v4ZeH/EQDgAthn6Y0A/RCLImdZFdcAXqNo5GnSOuj98hzoNGUTCdl8S2W9WVjmEEhYskqOb5
 whU4iUGkkxB2szaUcmB7z+dTTGnaVkT0D+9ATB+W0rnXKsF1zIkdocds55gNGR+US1OA7ugOCLn
 rlAlxOHgi9TGERxR9/KxFpJU=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1facc6255e90d88b;
	Wed, 09 Dec 2026 01:57:20 +0000
X-Mizu-Trace-ID: 1facc6255e90d88b
X-Migadu-Flow: FLOW_OUT
Message-ID: <86aca336-0d10-4b46-8ce9-56888eb224e4@linux.dev>
Date: Wed, 9 Dec 2026 09:57:12 +0800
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
Subject: Re: [PATCH v8 02/14] cpuset: introduce partition_disable()
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-3-ridong.chen@linux.dev>
 <sashiko-outbox-256387@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-256387@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/2026 8:08 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpuset: partition_disable() transiently exposes clobbered
>    prs_err
> --
> 
> commit 3dbc6a51fb7c4ff96eaa92ed14fb93b679407dbc
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: introduce partition_disable()
> 
> This commit introduces partition_disable() to consolidate the state
> updates, CPU reclamation, and hierarchy propagation performed when
> disabling a local or remote cpuset partition.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 503a8fdb32f50..c217520c0a903 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -1775,6 +1775,71 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
> 
> [ ... ]
> 
>> +	spin_lock_irq(&callback_lock);
>> +	cs->remote_partition = false;
> 
> [ ... ]
> 
>> +	partition_state_update(cs, new_prs, prs_err);
>> +	spin_unlock_irq(&callback_lock);
>> +	/* Only a valid partition has a sched domain to remove */
>> +	if (old_prs > 0)
>> +		cpuset_force_rebuild();
>> +
>> +	/* Propagate changes in the parent's effective_cpus down the hierarchy */
>> +	if (changed) {
>> +		if (!parent)
>> +			parent = &top_cpuset;
>> +		cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
>> +		update_sibling_cpumasks(parent, cs, tmp);
>> +		/* The walk from top_cpuset may reach a remote cs and reset prs_err */
>> +		WRITE_ONCE(cs->prs_err, prs_err);
>> +	}
>> +	notify_partition_change(cs, old_prs);
>> +}
> 
> [Severity: Low]
> Can concurrent readers of cpuset.cpus.partition observe a transiently
> clobbered cs->prs_err during update_sibling_cpumasks()?
> 
> For a remote partition, parent is set to &top_cpuset and cs sits at
> depth >= 2, so update_sibling_cpumasks() does not skip its ancestor.
> When update_cpumasks_hier() descends to cs with cs->remote_partition
> cleared, it overwrites cs->prs_err with PERR_NOTPART or PERR_INVPARENT.
> 
> CPU0                                    CPU1
> partition_disable(cs, ...)
>    cs->remote_partition = false
>    partition_state_update(cs, ...)
>    spin_unlock_irq(&callback_lock)
>    update_sibling_cpumasks(&top_cpuset, ...)
>      update_cpumasks_hier(...)
>        WRITE_ONCE(cs->prs_err,
>                   PERR_NOTPART)
>        ... (sleepable task updates) ...  cpuset_partition_show(cs)
>                                            READ_ONCE(cs->prs_err)
>                                              <-- sees wrong error reason
>    WRITE_ONCE(cs->prs_err, prs_err)
> 
> cpuset_partition_show() reads cs->partition_root_state and cs->prs_err
> without cpuset_mutex or callback_lock.  During the sleepable walk, or
> when a child partition notification wakes userspace, a reader can see
> the wrong error reason before the final WRITE_ONCE() restores it.
> 
> Skipping the prs_err overwrite for cs in update_cpumasks_hier() would
> avoid exposing the clobbered value.
> 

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

-- 
Best regards
Ridong

