Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309408;
	b=Q+ipNEN9dJ+xUC9Tiw/bDryO0CduXlar9+1TbMkiTJ8tdQ6jAai59mayzpxZNk792sd7
	 GOaadB7yo7++NHcD4Q1REw7DSuX62EPw8sdaPggQDQDCNkW1GrL3VyI2gkhR+6kNVTD1w
	 /LfmI0z2SxTKBVvLr2P+aDsocNi0NKpJE0JQAHh/MLtMzGrGDKqyDiWCyzZH0lh4rOj2E
	 8PzQ5EDKX5q+aJDu7/W9EocCa6gy5aboU1u7hEpci348jk0rmBfDf3CINaw5ctpRlwa1t
	 UbBMaj2IwUY2FGvag0U4+/Oj0fU5K0mEo6vaJRH4pZArAfQsCznXU07YlDjBpodUTDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309408;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+OzkXRt10j1DUqVgJhVHdQ/NlRfy6JPmmarXye9gMIk=;
	b=oDRyYUFHW5YYI75dooJq5/fJ0v7ZUCQX1HZ3M1sGivQ9n/elZp4a+7tuxIpCh2KTOWpU
	 j8WT7NMD4yNUcx1WfF/+QsIfrX2ixMxr/bF+/QH2hceSWa8lKIfwMzFxnm7Wyxb4+90iL
	 8lRNnHDZ3DMojvJkOjWQXk04hCQQFsGqf5Jyc//UmEq6K5Q1UF5tzJcJSYMC435SjJd2F
	 5kluWpeqcgxA2gablW7JLtvuFxDNcmQtHBiyBT9+dAJjf3c48aho5VwVOE8kgDz54z1jp
	 DprRzQuZFFkL7LwFZTOliH2ReYPYZUbr3lCxyykFfhoI5NRqcjjDuAVK1sezn5SD8Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=iN+QCFwK;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D5E606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 04:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=iN+QCFwK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797309403; x=1797568603;
	bh=+OzkXRt10j1DUqVgJhVHdQ/NlRfy6JPmmarXye9gMIk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=iN+QCFwKyYyk3R0571AFhsO9W6OEvUQ5oTfC+eJcvHyL35o0SrooarraDr9NdX0S2
	 hjddz5UMzSkwiFZLEITRl5t3eV9G4OQZUefZ3s9r7TeW0/MJOOpcDJ+2xY2tyba9Ak
	 XTw2AQu0Wkegj7RC2xxi4rxxwFFmrgxGlIcIsVgbcDzBrI97nyjkib/NYnbCLpFaIV
	 BA3s4dMtyKEuYNKE8taFeSqFSp5is02fK5s0i/5fRDPlVeEyvE4oGazoDb118BKlE4
	 7u/zXatteEhJyM+Hcsbqb7ObF1f5Z1SVo9vXDsKBkLlwhb5iNTbBHMBFZhyypJ6lgQ
	 TAK9TBsVhhONw==
Date: Tue, 15 Dec 2026 04:36:39 +0000
To: dri-devel@lists.freedesktop.org
From: K Frank <og_kbot@proton.me>
Cc: Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>, sashiko-reviews@lists.linux.dev
Subject: [PATCH v2] Documentation: accel/amdxdna: document tracepoints
Message-ID: <20261215043624.704575-1-og_kbot@proton.me>
In-Reply-To: <20261212095841.719085-1-og_kbot@proton.me>
References: <20261212095841.719085-1-og_kbot@proton.me>
Feedback-ID: 163388990:user:proton
X-Pm-Message-ID: 5fcf031bacd0381c3afb071b220b2d4f8f3183b8
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

I wrote a tracing tool for the amdxdna driver (ftrace/tracefs
capture of the amdxdna event set, rendered into Perfetto UI) and
found that the six tracepoints it exports are documented nowhere:
include/trace/events/amdxdna.h carries no comments and
Documentation/accel/amdxdna/ does not mention tracing. Using them
required reading the semantics out of the driver and the DRM GPU
scheduler: the hardware-context naming scheme, the job lifecycle
phase order, and the fact that the fence=3D(context, seqno) pair in
xdna_job events is the job's fence identity and the intended key
for pairing a job's events.

This patch documents all three in Documentation/accel/amdxdna/:

- the hardware-context naming scheme (hwctx.<pid>.<fw_ctx_id>),
  which provides process attribution in shared-NPU use;
- the job lifecycle phases in emission order, with the emitting
  source location for each, including the phases that do not
  occur on AIE2 hardware (aie2_ops has no cmd_wait) and the
  error-path asymmetry between "job run" and "sent to device";
- the pairing contract: xdna_job events carry the fence identity
  of the DRM scheduler's finished fence (s_fence->finished, per
  include/trace/events/amdxdna.h); the driver's hardware fence
  (job->fence) is signaled underneath it and is not traced.
  Grouping xdna_job events
  on the pair reconstructs the device-side lifecycle; the
  amdxdna_debug_point phases carry no fence identity and are
  joined via the hwctx name and job sequence number (join keys
  documented per event). The 32-bit per-entity seqno wraps only
  after 2^32 jobs on a single entity, and the fence context does
  not disambiguate a wrapped seqno, since all jobs of an entity
  share one context.
- the mailbox tracepoints (IRQ, rx worker, ring-buffer head/tail).

Every statement is derived from the source at the base commit;
nothing is based on observed behavior that the source does not
show. Tooling I built against these tracepoints was used to
validate the documented behavior on real hardware, but no claim
in the document rests on it.

No functional changes: no TP_printk format changes, no new
tracepoints, no driver code changes. Documentation only.

Based on v7.4-rc6.

Signed-off-by: K Frank <og_kbot@proton.me>
---

Changes in v2 (addressing the sashiko review of v1; all six points
confirmed against source and captured device traces):

- correct the job lifecycle order: "job run" is emitted at the
  entry of the run callback, before "sent to device"; document the
  error-path asymmetry and that "job run" can precede "job pushed"
  (the scheduler worker is not ordered against the submit ioctl);
- "signaling fence" precedes signaling the driver's hardware
  fence (job->fence); clarify that the fence identity the
  tracepoint carries is the scheduler's finished fence;
- correct the release order: "job free" precedes "job release";
  "job free" always records DEFAULT_IO;
- drop the even/odd fence-context parity claim: the allocator
  guarantees only finished.context =3D=3D scheduled.context + 1, and
  other callers allocate single contexts from the same counter;
- correct the seqno wraparound: unsigned 32-bit (2^32), and the
  fence context cannot disambiguate same-entity seqno reuse;
- document that "job returned to user" does not occur on AIE2
  hardware (no ops->cmd_wait), fix the per-event debug_point join
  keys, and fix the example (request type 0, not 6; lifecycle
  order; release event included).

Verified against source (aie2_ctx.c, amdxdna_ctx.c,
sched_fence.c, dma-fence.c at the base commit) and against a
captured device trace (302 jobs, Ryzen AI 7 350): phase order,
op=3D0 for all execbuf jobs, absence of "job returned to user"
events, and the per-event debug_point keys.
---
 Documentation/accel/amdxdna/index.rst       |   1 +
 Documentation/accel/amdxdna/tracepoints.rst | 174 ++++++++++++++++++++
 2 files changed, 175 insertions(+)
 create mode 100644 Documentation/accel/amdxdna/tracepoints.rst

diff --git a/Documentation/accel/amdxdna/index.rst b/Documentation/accel/am=
dxdna/index.rst
index 38c16939f..b1922b71e 100644
--- a/Documentation/accel/amdxdna/index.rst
+++ b/Documentation/accel/amdxdna/index.rst
@@ -9,3 +9,4 @@ The accel/amdxdna driver supports the AMD NPU (Neural Proce=
ssing Unit).
 .. toctree::
=20
    amdnpu
+   tracepoints
diff --git a/Documentation/accel/amdxdna/tracepoints.rst b/Documentation/ac=
cel/amdxdna/tracepoints.rst
new file mode 100644
index 000000000..2321a48be
--- /dev/null
+++ b/Documentation/accel/amdxdna/tracepoints.rst
@@ -0,0 +1,174 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
+ amdxdna Tracepoints
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
+
+The amdxdna driver exports tracepoints via the common ftrace
+infrastructure. They are the driver's instrumentation for the NPU
+command path: hardware-context (hwctx) job lifecycle and firmware
+mailbox traffic. The events appear under
+``/sys/kernel/tracing/events/amdxdna/`` and can be consumed with the
+standard ftrace tooling (tracing_on, perf, trace-cmd).
+
+Three families of events exist:
+
+- ``amdxdna_debug_point`` - a generic string-valued marker
+  (name, number, message).
+- ``xdna_job`` - a structured per-job event carrying the fence
+  identity of the job's driver hardware fence.
+- ``mbox_irq_handle``, ``mbox_rx_worker``, ``mbox_set_head``,
+  ``mbox_set_tail`` - firmware mailbox activity.
+
+Hardware context naming
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+The driver names each hardware context ``hwctx.<pid>.<fw_ctx_id>``,
+where ``<pid>`` is the client process's PID and ``<fw_ctx_id>`` is
+the firmware-assigned context id
+(``amdxdna_ctx.c``, hwctx->name allocation). Job events therefore
+carry process attribution in the event name itself, which allows
+per-process analysis when several clients share the NPU.
+
+Job lifecycle
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+The phases are emitted in the following order under normal
+operation. Note two non-obvious details: ``job run`` is emitted at
+the entry of the scheduler run callback, before the command is
+submitted to firmware, and early error returns in that callback
+emit ``job run`` without ever emitting ``sent to device``.
+
+- ``job received`` - ioctl entry (``amdxdna_debug_point``;
+  ``amdxdna_ctx.c``). The event *name* is the submitting task's
+  ``comm`` and the number is the ioctl request type
+  (``args->type``; e.g. 0 for AMDXDNA_CMD_SUBMIT_EXEC_BUF).
+- ``job pushed`` - emitted after the job has been handed to the DRM
+  scheduler, at the end of the submit ioctl
+  (``amdxdna_debug_point``; ``amdxdna_ctx.c``). Because the
+  scheduler worker can start the job before the submit ioctl
+  returns, ``job run`` may be traced before ``job pushed``.
+- ``job run`` - entry of the driver's ``run_job`` callback
+  (``xdna_job``; ``aie2_ctx.c``).
+- ``sent to device`` - at the end of the run callback, after the
+  submission attempt (``xdna_job``; ``aie2_ctx.c``). The event is
+  emitted even when the submission failed; only the two early
+  error returns at the top of the callback (no mailbox channel,
+  dead ``mm``) skip it.
+- ``signaling fence`` - job completion, immediately before the
+  driver's hardware fence is signaled (``xdna_job``;
+  ``aie2_ctx.c``). Note the distinction: the fence that gets
+  signaled here is the driver's own ``job->fence``; the fence
+  identity carried by ``xdna_job`` events is the DRM scheduler's
+  ``finished`` fence (see "Job pairing contract" below). The
+  scheduler signals its ``finished`` fence separately via its own
+  completion path.
+- ``job free`` - start of the scheduler ``free_job`` callback
+  (``xdna_job``; ``aie2_ctx.c``).
+- ``job release`` - final release of the job object, when its last
+  reference drops (``amdxdna_debug_point``; ``amdxdna_ctx.c``).
+
+One phase does not occur on AIE2 hardware and is listed for
+completeness:
+
+- ``job returned to user`` - emitted only in the wait-command ioctl
+  path, and only when ``ops->cmd_wait`` is implemented
+  (``amdxdna_ctx.c``). ``aie2_ops`` implements ``cmd_submit`` but
+  leaves ``cmd_wait`` unset, so this event does not occur on
+  current NPU devices.
+
+In ``xdna_job`` events, ``op`` is ``DEFAULT_IO`` for normal
+userspace execbuf jobs (their ``drv_cmd`` is NULL); it carries a
+driver command opcode only for driver-internal commands such as
+debug-BO sync. ``job free`` always records ``DEFAULT_IO`` because
+the command object may already have been freed at that point
+(``aie2_ctx.c``). Specific opcode values are driver-private and
+not documented here.
+
+Job pairing contract
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+``xdna_job`` events carry ``fence=3D(context:%llu, seqno:%llu)``. This
+pair is the identity of the job and is the intended key for
+reconstructing a job's lifecycle from a trace. The traced fence is
+the DRM scheduler's ``finished`` fence for the job
+(``s_fence->finished``; ``include/trace/events/amdxdna.h``). The
+driver's hardware fence (``job->fence``) is signaled underneath it
+by ``aie2_sched_notify`` and is not traced.
+
+For reference, the DRM GPU scheduler allocates a context pair per
+entity via ``dma_fence_context_alloc(2)`` and guarantees only that
+``finished.context =3D=3D scheduled.context + 1``
+(``drivers/gpu/drm/scheduler/sched_fence.c``). No even/odd parity
+is guaranteed by the allocator, and other kernel callers allocate
+single contexts from the same global counter, so tools must not
+classify events by context parity.
+
+Consequently:
+
+- ``(fence_context, fence_seqno)`` identifies a job among the jobs
+  of its hardware context. Contexts are globally unique and never
+  reused, but they do not disambiguate seqno reuse: all jobs of one
+  entity share the entity's context, so a wrapped seqno collides
+  with an old job of the same context (the scheduler's own live-
+  fence comparison uses the signed half of the seqno space, which
+  is a different mechanism from what a passive tracer sees).
+- The seqno is an unsigned 32-bit counter scoped to one scheduler
+  entity; exact reuse requires 2^32 jobs on a single hardware
+  context. This is theoretical - it requires an extraordinary job
+  volume on one context.
+- Grouping ``xdna_job`` events on the pair and ordering by
+  timestamp reconstructs the device-side lifecycle (``job run``
+  through ``job free``). The ``amdxdna_debug_point`` phases carry
+  no fence identity; their keys are:
+
+  - ``job received``: name =3D submitting task's ``comm``, number =3D
+    ioctl request type. Not joinable to a job by itself.
+  - ``job pushed``: name =3D hwctx name, number =3D job seqno.
+    Joinable.
+  - ``job release``: name =3D hwctx name, number =3D job seqno.
+    Joinable.
+  - ``job returned to user``: name =3D submitting task's ``comm``,
+    number =3D seqno. Does not occur on AIE2 hardware.
+
+  The ``signaling fence`` event marks completion; its trace
+  timestamp is the job's completion time.
+
+Mailbox tracepoints
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+Firmware commands travel a mailbox channel managed by the driver:
+
+- ``mbox_irq_handle`` - mailbox IRQ received.
+- ``mbox_rx_worker`` - receive worker processing messages.
+- ``mbox_set_head`` / ``mbox_set_tail`` - ring-buffer head/tail
+  updates on a channel.
+
+The ``mbox_set_head``/``mbox_set_tail`` events carry the channel
+name/id, message id, and firmware opcode. These events are useful
+for correlating command submission with firmware activity, e.g.
+when a job stays unusually long between ``job run`` and
+``signaling fence``.
+
+Example
+=3D=3D=3D=3D=3D=3D=3D
+
+The following is a synthetic, abbreviated example - a job of a
+client with PID 1234 (first hwctx of that client), request type 0
+(AMDXDNA_CMD_SUBMIT_EXEC_BUF). ``job returned to user`` never
+occurs on AIE2 hardware and is omitted::
+
+        amdxdna_debug_point:    lemond:0 job received
+        amdxdna_debug_point:    hwctx.1234.0:42 job pushed
+        xdna_job: fence=3D(context:101, seqno:1), hwctx.1234.0 seq#:42 job=
 run, op=3D0
+        xdna_job: fence=3D(context:101, seqno:1), hwctx.1234.0 seq#:42 sen=
t to device, op=3D0
+        xdna_job: fence=3D(context:101, seqno:1), hwctx.1234.0 seq#:42 sig=
naling fence, op=3D0
+        xdna_job: fence=3D(context:101, seqno:1), hwctx.1234.0 seq#:42 job=
 free, op=3D0
+        amdxdna_debug_point:    hwctx.1234.0:42 job release
+
+Note the ``job received`` marker is attributed to the submitting
+task's ``comm`` (here ``lemond``) and carries the ioctl request
+type, while all later events carry the hardware-context name. The
+traced context is the scheduler's ``finished`` fence context for
+the job; the driver's hardware fence and the scheduler's
+``scheduled`` fence are not traced.
--=20
2.56.1


