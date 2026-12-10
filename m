Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904494;
	b=XWkS1OyFG+AdTU1v/xKYy8qO6GcxAm/1j5BdyAjd8vlvlE6xZQSYMcaOmnNVoCGRaBIW
	 9iRvBdFB6rWbX/ggU8zcywlA66zk9p3VOdq3k/khcA1sjYTs+16mrgvgOe1lKikIXzYVX
	 FCFhRfE3/pAiD6MN1mzKwKNtIEghJ4lXUyFPKYrbz4OVugNzy7TBuhbY5UljaX+jwngcN
	 E2bp1rNh69SC6VSk5PUBGp8DFNJZODEZjBfYQ52CRQXrS3Pz25/ZjhcvOc5c97lM2UZn1
	 OTi0pv8Wb3E5OqsTpHyR/iNkNFMrY+5sExvqeI8vas4Y1iJEBM9XiUBoNJHI+ENqomg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=T9h1fPmd8Ztq0TXF7+k7f+IszXQjtD1TvfO9JoBpROY=;
	b=f/++yEZANGfZp/3YBWWG75RidF38Ary4Kc8eZJhy2TU0JqTf6cUSR/amDTHRvRujiGBW
	 F5FL4pGZEgZEuh1mvEIO2A58BK6xj9dQIBllak9L/yrJ1324OIvg8NfAR69bWeTXNsR7K
	 9iOR8h9sOSaw4QnXYMdyaEFys6GnWncbEgBdE2vewhfCVxKkNrQxfv9hCEeQO+zXM+nSG
	 nhxyJtvPaCpiSXJPXLJsjb/GkKn76XX16tXyFHME3yMJJwWQXNp4ASJqPNUdhWabIbpfT
	 TfwewQEO3vJbNnqQSMCHGilsCvaPdMIy+r3SBGRHPpkKRZsOAEMZ5OQC1x33mPT1jOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bkvqgmWq;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39F6606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 12:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E39F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bkvqgmWq
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4cb2e59c263so385281f8f.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796904492; x=1797509292; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9h1fPmd8Ztq0TXF7+k7f+IszXQjtD1TvfO9JoBpROY=;
        b=bkvqgmWqzL0MVOZSJNk1LLv1GqQX+BHJTFTBtiuzjAuFs+5zqI/76u6OFlGSeuKj5j
         2UK7YWdC4DBQ0cBjgGrbhzOi9UhJq7eirne221opRwpYG7S02qDTTZtL9n9N/7aa/t8I
         KCHULO4Q1s48ep71agOnpf6uN3G94zO3/tectF5g9T7Ofohkg6UdWVIArSAFjfqDm7ev
         H3OeiqLTRJvDXLWBk+hCBW2/y3aMyCl274AESVQdVWRiTLnpcV/9EjXnOCCyq/XrtQDy
         JSMZYVFB73tHkOBw8l1UKjokpj5VWeqeZ/OC9DVZ6B42Ls3LrJINGT+c4eTkMTF2/t21
         mLYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904492; x=1797509292;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9h1fPmd8Ztq0TXF7+k7f+IszXQjtD1TvfO9JoBpROY=;
        b=1m6Me7c9yMxlvOXfiMdVLwdX+2cjnj+qEOyu5Ul/VwTccVJ2yDCuMnHVSqF6xT3l5w
         G8fKJ8Ccp11+TfMuSAaWNrN/WkSJvfWPZZ9xfMLvqign09cklS2U5k+0Z+yUfr6JlRdL
         JkQ5YyqUoQFEsZPlfskxw85E3Vm7UxAmIe5RCS5MDOEJNFxUXzH4dMwS22L7KM5X7Qz1
         01m3S9nS1fORBqJxMeSLZQ2vPGIe9lADnf0g9WffUZek7L1p5zX8vogJH2EvFWELilXm
         44nJEi977sf/x6VPAiSaf77sEWYBddD8BlcZrQaqYzuGm3nX6+ohGB4mRaXZ0TqfxHrI
         twvA==
X-Gm-Message-State: AB4q+uFNMDjttJDE0TpO8uF+3AEben7D6gisFBImaS08RHt4JusfyCuw
	eCpuNAc/0qjfhnhO5n8mx/cJTyXiKoSpcy2X/sTmIWAun37MyzicRPjkFr8nfwdmxhM35lJRedV
	cj5BzbOwqPMVUGV6pQB3UOR2ezXI8A3tVDRkzr1YAcUu8Ajhg75QaNIThktZcw5lOxYuZkYy9Ei
	yGFBrwTfjBoKZg0M3a34Vwtxi2SNkwzyGV+NqhoK91QRNHCuky9kpgj4Jj+6Q=
X-Received: from wrpt7.prod.google.com ([2002:adf:f607:0:b0:4de:b7e5:500f])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10840086f8f.31.1796904491952;
 Thu, 10 Dec 2026 04:08:11 -0800 (PST)
Date: Thu, 10 Dec 2026 12:08:11 +0000
In-Reply-To: <sashiko-outbox-259419@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209184735.68735-1-jpiecuch@google.com> <20261209184735.68735-3-jpiecuch@google.com>
 <sashiko-outbox-259419@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210120743.2091197-1-jpiecuch@google.com>
Subject: Re: [PATCH v2 2/2] selftests/sched_ext: Add core_forceidle test for
 voluntary idle picks
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 09 Dec 2026 19:03, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should tools/testing/selftests/sched_ext/config also enable
> CONFIG_SCHED_SMT=y, CONFIG_SCHED_CORE=y, and CONFIG_SCHEDSTATS=y?

Makes sense, will add to tools/testing/selftests/sched_ext/config in v3.

> [Severity: Medium]
> Can core_forceidle_enqueue() park parked_pid and flag a spurious forced
> idle when sib0 is genuinely forced idle by sib1?
>
> Because core_forceidle_ops does not implement core_sched_before(),
> scx_prio_less() orders a waiting task ahead of a running one.  If sib1
> runs pick_next_task() while parked_pid still has a small positive slice
> left on sib0, sib1 picks busy_pid and genuinely forces sib0 idle.  If
> parked_pid's remaining slice drains to 0 during IPI flight,
> put_prev_task_scx() passes SCX_ENQ_LAST to core_forceidle_enqueue():

The race is real. When sib1 forces sib0 idle while parked_pid still has
slice left, dispatch_one() returns SCX_DSP_PREV without calling
ops.dispatch(), whereas a voluntary idle pick always invokes
ops.dispatch() on sib0 once parked_pid's slice has expired.

In v3 I will gate parking parked_pid with SCX_ENQ_LAST on ops.dispatch()
having run on sib0 for parked_pid since its last ops.running() (falling
back to SCX_DSQ_LOCAL otherwise), so a slice that drains during
forced-idle IPI flight is not mistaken for a voluntary idle pick in
either Phase 1 or Phase 2.

> [Severity: Medium]
> Can this strand unrelated SCX_ENQ_LAST tasks in SCX_DSQ_GLOBAL while their
> CPU goes idle?

Yes. With SCX_OPS_ENQ_LAST set globally, put_prev_task_scx() only sets
need_resched when the task is placed on its local DSQ. I will enqueue
unrelated SCX_ENQ_LAST tasks to SCX_DSQ_LOCAL in v3.

> [Severity: Low]
> Can read_schedstats() and write_schedstats() reuse file_read_long() and
> file_write_long() from tools/testing/selftests/sched_ext/util.h instead of
> reimplementing integer file I/O?  util.o is already linked into runner.

Yes, I will switch to file_read_long() and file_write_long() from util.h
in v3.

> [Severity: Medium]
> Does find_smt_pair() pick a sibling on the same physical core as ctrl_cpu
> on SMT-4 or SMT-8 systems?

Yes, stopping the parser at found == 2 only excludes pair[0] and pair[1]
rather than the whole thread_siblings_list. In v3 I will record all CPUs
from thread_siblings_list in a cpu_set_t and require ctrl_cpu to be
outside that mask, skipping if no CPU on another core is available.

> [Severity: Medium]
> Can busy_st set busy_started before Phase 2 and let run() advance to
> PHASE_2_VOLUNTARY_BUSY while sib1 is still idle?

Yes, because worker_fn() writes to ready_pipe before blocking on
wake_pipe and core_forceidle_running() sets busy_started unconditionally.
In v3 I will start busy_st paused before parked_st (so parked_st's cookie
does not delay it entering read()), clear busy_started before waking it,
and gate busy_started = 1 on phase == PHASE_2_WAIT_BUSY in
core_forceidle_running().

> [Severity: Low]
> Does calling write_schedstats(1) before SCX_OPS_OPEN() and SCX_OPS_LOAD()
> leak the host-wide sched_schedstats change on open or load failure?

Yes, both macros exit via SCX_BUG_ON(), leaving the if (!ctx->skel)
cleanup unreachable and sched_schedstats modified on failure. In v3 I
will drop the unreachable cleanup block and enable sched_schedstats only
after SCX_OPS_LOAD() succeeds.
