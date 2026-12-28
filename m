Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500775;
	b=BoDnMVtOAJC4gIddnZwB+k3pizcjUwU8okizWPkYXviyZPlP6HZE3/O5c2vzLfI9kjSQ
	 OZ4KqK7qHx+oJ/kypeXwSDFcZzZ5PvrUE7y7fS6aAcpAl9rr/GRymdR9S7we0ytajMW61
	 DsJuOoPdCBrhup/2Ynx9qU/VTaRje7LcXGwoCa3zQlSGzgZTOfSKvZ4QUxGCDfVeVx/9v
	 dO10duQS9PSt5ItGLF96mUWo8+8FIMl7GigpKUywTJmTcy6ndM1KcinwUi+Wd9BKSzVrp
	 SLb/dSzmhDnoqjd/wjnSH6nsWFHCWz7s4G6IJ+Vnu8E6eOXE67t/S7DRQnaIbq/NwOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=Ti9VQdxr/BfOSQiWcwBzsDVvlHmng1co0/tYFnAcv3A=;
	b=KsVMv9lHjp2FVJbdWXZvpHQR40xq6CYDay13tDjKVmz0bfeKLbg1ODLCA5E9YhzGOQmE
	 4a11h5Xf1ataF5j4lVhOlYxzZmgske5Hd1FUIY7YtQrqg1zT04S0LvSH9Ka0/6y8VdhVQ
	 X9OKfFM93e4482G1AH6G16Lz4c687akNShPsGuDqFmdTzi3CjgCWZacEV0MBVIM+D2sNF
	 yCY6KpRCEmswMa3sRLzG1GEGrrhA1ZR/YIV2nN0ndBR+Z1XpGbdtPDySFKsbRHEG+VsVS
	 gsqDFrHwcdQoEzZFNqXFDH7fA9MSunF+fRCDD1yECjVGtQihT4yEbitePVUeTm3pFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEncaUbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640D4606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 23:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEncaUbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134931F000D9;
	Mon, 28 Dec 2026 23:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500775;
	bh=Ti9VQdxr/BfOSQiWcwBzsDVvlHmng1co0/tYFnAcv3A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=UEncaUbd+LyVU39+xJ0CiMc5DOeL3ibwbw8ynmPAlrbky+wgvfbvST8rACPHcfeoc
	 59MC1Vi0XOPxFrc9PrZ0ebmKqUTihJI0x8/ebfJSmRDnGAgWie8ofmzr2TMaOuNZUQ
	 QgMhY2iZky1B4+CknZmG2sws4xlZq5aKXn+5HZtu93vz6P/s87Dy5x8e1+vixYSpTv
	 bfCAB8ZdIxP9yHG5Pkyiw0sF44fSmY5iLDvWu1UHT2HN+K3kjTN36LGsbZWtFLhMpa
	 kMSsYwmw64bxoa/xaLm5Wd9EtqRXkwSgBRqZqG3/R6E2MzyFQs4aUCAqTVbfo8nEcq
	 xCJmYTZs7YHFg==
From: Roman Gushchin <roman@kernel.org>
To: sashiko-bot@kernel.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>,  "Michal Hocko"
 <mhocko@suse.com>,  sashiko-reviews@lists.linux.dev,  "David Hildenbrand"
 <david@kernel.org>,  "David Rientjes" <rientjes@google.com>,  "Shakeel
 Butt" <shakeel.butt@linux.dev>,  linux-mm@kvack.org
Subject: Re: [PATCH] mm/oom_kill: avoid truncating oom_score_adj to zero in
 small memcgs
In-Reply-To: <sashiko-outbox-290723@kernel.org> (sashiko-bot@kernel.org's
	message of "Mon, 28 Dec 2026 18:59:40 +0000")
References: <20261227185917.2872668-1-roman@kernel.org>
	<sashiko-outbox-290723@kernel.org>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Mon, 28 Dec 2026 23:32:54 +0000
Message-ID: <7ia45wwd3rrt.fsf@castle.c.googlers.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: signed wrap and overflow for large totalpages in
>   oom_badness()
> --
>
> commit 607cda0760ddbbdfd49bc5a6cfcdad6bccd6d7a6
> Author: Roman Gushchin <roman@kernel.org>
>
> mm/oom_kill: avoid truncating oom_score_adj to zero in small memcgs
>
> This commit switches oom_badness() from dividing totalpages by
> OOM_SCORE_ADJ_MAX before multiplying by adj to using mult_frac(),
> preserving oom_score_adj precision when totalpages is small.
>
>> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
>> index e025efb35e5f8..0f17153a5b1f2 100644
>> --- a/mm/oom_kill.c
>> +++ b/mm/oom_kill.c
>> @@ -246,7 +246,7 @@ long oom_badness(struct task_struct *p, unsigned long totalpages)
>>  	task_unlock(p);
>>  
>>  	/* Normalize to oom_score_adj units */
>> -	adj *= totalpages / OOM_SCORE_ADJ_MAX;
>> +	adj = mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX);
>>  	points += adj;
>>  
>>  	return points;
>
> [Severity: Medium]
> Can casting totalpages to signed long wrap negative here and invert
> oom_score_adj?
>
> On 32-bit kernels, PAGE_COUNTER_MAX is LONG_MAX, and mem_cgroup_get_max()
> adds swap capacity to memcg->memory.max without clamping to LONG_MAX.
> Because memory_max_write() updates memory.max without oom_lock, a
> concurrent write during a memcg OOM can pass totalpages > LONG_MAX:
>
> CPU0                                CPU1
> mem_cgroup_out_of_memory()
>   mem_cgroup_margin()
>                                     memory_max_write()
>                                       xchg(&memcg->memory.max,
>                                            PAGE_COUNTER_MAX)
>   constrained_alloc()
>     oc->totalpages =
>       mem_cgroup_get_max(oc->memcg)
>   oom_badness(..., oc->totalpages)  <-- (long)totalpages < 0
>
> When (long)totalpages wraps negative, mult_frac() flips the sign of adj
> for every non-zero oom_score_adj.  Protected tasks with negative
> oom_score_adj get large positive scores and are killed first, while
> preferred victims with positive oom_score_adj are protected.
>
> Even when totalpages equals LONG_MAX with no swap, mult_frac() with
> adj == OOM_SCORE_ADJ_MAX returns LONG_MAX, so points += adj overflows
> signed long for any task with points >= 1.  When points is 1, wrapping
> to LONG_MIN makes oom_evaluate_task() skip the task as unkillable.

Sashiko is right, but it's a tiny race on 32 bit systems. Anyway, I just
sent a standalone patch closing this race.

Thanks
