Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796504648;
	b=pMR4mKN2SA/V4eU8UbP4y6CAEmhCCGbC4dxQ/F+9amUozY+AoHNLu3J2XnKfHegXejHg
	 Q7z8e9h6siBfjXx0qZ7gjJbQdoJ+NjW/aPXnQOmv0DS34fAplcgzfpqcasOUlUIc3X9EC
	 ZNpvo8kT/Sz931Qlatznx0jLsFbQ+FeX+mNwXodZf1+mXhsYUB+4L0jB0V4GR/l3P1i5f
	 2L8KA77ITtShZZKAwayeluPBWoaZXCirRfLEDQWUGFSPsi+imVOerbp/woyQSCwI5tVZ8
	 m2PVIlyGwPxkuaLCFqvF56ZdaMNGnv//mk21uPF+4+TTrqeeLTHHoSwpWAwlEjektMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796504648;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pAO6JIhHzSStBUCaMlKpWw5r4EaqYMK8sRJMFZxU1OU=;
	b=Y/W4oyDw9KOhx2wCVbwYPs7xI55BKTkw+xkbRYjbvAcHCw/wxfNZZ0jtdYJuie3eFrkm
	 UC/FhPo4VnX3RIKe5Ni8unFPz+kN3xr6cISHion4WhdRHPJrf9TMjWYd3pWJ+1cQbBS4c
	 +5CtbSFpaxMdGzJPDeMEvR7qmgQE45CqpjJK71HqEuFnuE6NLNDno5JF/FWFOCY9bAu91
	 qvw8FewP7JkvA8pc/Miv9GYpqgQ81VcnOpe6IHmOausZf71peGpjZQDDnPjBvLnVYNoaA
	 axeNnKT9S0Hn0LpQgDdjt+QN3qw0hzk3X9LsT8ebVdSvrmlnpqpEBaM8To2UF6ClMlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L2UZlx67;
	arc=none smtp.remote-ip=95.215.58.183
Received: from mta1.migadu.com (out-183.mta1.migadu.com [95.215.58.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85174606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 21:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85174606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L2UZlx67
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=pAO6JIhHzSStBUCaMlKpWw5r4EaqYMK8sRJMFZxU1OU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796504645; v=1; x=1797109445;
 b=L2UZlx67g5Kjuj2VX/h8LoSHKWrfSPjcS3/pN0boMZBbnZ9GDR/qTipgMvG4JFEbofRQo1Vg
 0SaXXjLY7lOqR1GtoD5uNtoipDW0EzjPgqMiqQlpRA7q7MGeyOmfkd2Q6oSr14n0mjwQ6Uv/fSN
 Wjo97YKOoWBCutmtOG0j1FqU=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 05b36ef1c67d3266;
	Sat, 05 Dec 2026 21:04:05 +0000
X-Mizu-Trace-ID: 05b36ef1c67d3266
X-Migadu-Flow: FLOW_OUT
Date: Sat, 5 Dec 2026 13:04:01 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, Espen Tveit <espen.tveit@outlook.com>
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Message-ID: <axR6pslefJKZYSE7@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-13-shakeel.butt@linux.dev>
 <sashiko-outbox-251809@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-251809@kernel.org>

On Sat, Dec 05, 2026 at 06:42:26PM +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: High]
> Can skipping !cgroup_is_populated() here leave CGRP_FROZEN permanently
> stale if a cgroup becomes unpopulated between pass 1 and pass 2?
[...]

Espen reported this race as well and also found a thaw race: the first
pass clears CGRP_FREEZE, but CGRP_FROZEN is only cleared when the second
pass gets to the cgroup, so a task that moves in between runs in a
cgroup that still reports frozen.

> [Severity: High]
> Can an exiting task finishing in a dying child also depopulate a parent
> between pass 1 and pass 2 and leave its CGRP_FROZEN permanently stale?

This one is new and the fix I am working on will handle all three cases.
More specifically the first pass updates the frozen state of every cgroup
it changes, in the css_set_lock section that changes CGRP_FREEZE. The
first pass also emits the trace event, so the duplicate event is gone
too. Marking only the populated cgroups would fix the two races above,
but not the thaw race.

> Does holding global css_set_lock across cgroup_freeze_task() create heavy
> lock contention when freezing or thawing a populated cgroup?

It costs some speed, but the lock keeps the task's cgroup from changing
while its state is set. I plan to read the cgroup under siglock instead,
in a follow-up: a migration sets the task's state under siglock after it
changes the task's css_set.

> Can 32-bit cgroup_freeze_seq wrap around to 0 and collide with walk_seq?

Yes, after 2^32 writes. With the change above, a stray visit only sets
each task to the state of its own cgroup again, but I plan to make both
64-bit anyway.

> Should pass 1 check cgroup_is_dead(dsct) before acquiring css_set_lock?

Yes.

> Can this unbroken rcu_read_lock() stall RCU grace periods or trigger
> softlockups on large or deep hierarchies?

On kernels without preemptible RCU, yes. We can pin the current cgroup and
calls cond_resched() when needed.

> Does pass 2 still perform an O(N) walk of all immediate children when the
> entire subtree is empty?

Yes, we can skip the second pass when the cgroup has no tasks.
