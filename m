Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847761;
	b=Z3gDh2cnjjSICQG+v8Jh2lElq/4XlvhQN2oXu8qNyF0eu+1zZT/cr/1qrTtpXuMctDwy
	 cxKGclzJ9r7/5k8uHlZs8/e4sl82AAegQIx+8FJXbu6/wez4pCf9yl3TLUst+MNp262Gj
	 fp7C7mO8icii+adPl3kJo0hKTxQHMdd9Woa4ooEzkQpXAWHuslbkOG28MI/AEqTqFme7o
	 Ja3FTJGGtNqpqFlrRcT+2VtNsyrCDHYNfDFDMkjwj9A5bQt3ScxBigWDFpLZp/8UtjxMf
	 dPXYPXTG88bp9zEUyuwxGK0lxMbJN3h8JJ/ZilKJq1k8Mfcgy0OdanrfVZ7iYwIguhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847761;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IkGthXWcqmEhm0W5I9uH6Yr20c1Xwi7Uw2nKDS+qcVE=;
	b=xKJLvXOfFaq2TM9TtjojdyfncRkh7JeQD18y63rYag5Tpn9I1zRV/8pPtqxHF5lArKtQ
	 9pjCIerjiP+bCZcrkX46XMmCTs7aW1vGNhcPr7J4lfOYITtKWofcv3PtCJzu89BhIF+4m
	 Q5w+6f/GkQql9Gsibqa/Mv0rltgaXqmyBme6k92lXfgNOtqSqTK7kSrGUG+BmNV2rcdWI
	 v4HbbrC3fBnbBqk1ywSXY4oUXhoCqem2cC5QnRYxp5BTYQlFAG88szGt8ls9aCLD2Vshx
	 hD0eSznRWR6yer690bkB3tLeqNawC5ozHIF9Ci79E0jkqOS5oRWUIqb6J01He6mtOjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=CBwIGmQJ;
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED74606A686
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 10:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED74606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=CBwIGmQJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797847755; x=1798106955;
	bh=IkGthXWcqmEhm0W5I9uH6Yr20c1Xwi7Uw2nKDS+qcVE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CBwIGmQJgpjVxE+7DzkXjDq9GIalC865n4M4Rz+hrKWKOgqmj6EY7IALZMKA1Bb71
	 hzoMZlpmEZSZpAcFuR8V28FbmozjCjmBYZKRkJo3gBP7tIYf1FCeDgta1S/uQb35+/
	 Gr67q8hxTiNeHhJDENm8BYP3Bggfsgn5i71RKSXFzyC5wvxvXn3L0ZuZlALvEJpkEF
	 Q1p0keKKRicUrmAgoIh34Sn++mwqr6s3TWnzXGSivJBBkNMfyqJiR7hP+bsPvO9e6S
	 lL2Rz7lZmPOsplFvub/rccdacgHdb+3rfH6kfhRFjrG7sYiEFr7e9t4Sm+NCQtXx5f
	 wOrWkwDHWIDoQ==
Date: Mon, 21 Dec 2026 10:09:07 +0000
To: sashiko-bot@kernel.org
From: K Frank <og_kbot@proton.me>
Cc: dri-devel@lists.freedesktop.org, og_kbot@proton.me, sashiko-reviews@lists.linux.dev
Subject: [PATCH v4] Documentation: accel/amdxdna: correct tracepoint lifecycle contexts
Message-ID: <XtnCZWFld2JKfr9A1iMvlQ97rlArfAnxrxpEz48M_7ar-FShxkDRAYBOingDr06H8XCeAbNUJRt_VyOhGvWVohhzo3YonJ2WBL2FtaO8spY=@proton.me>
In-Reply-To: <sashiko-outbox-273738@kernel.org>
References: <20261216071254.1221368-1-og_kbot@proton.me> <20261216191044.1439104-1-og_kbot@proton.me> <sashiko-outbox-273738@kernel.org>
Feedback-ID: 163388990:user:proton
X-Pm-Message-ID: 8d1027f693d5c6d2ba6d4e94f56d17d1dd75386e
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

Address Sashiko AI review (2026-12-16, Low): job release runs
wherever the last job reference drops, which can be the submitting
task synchronously (aie2_sched_notify + aie2_sched_job_free first),
so all phases through job release can precede job pushed. Channel
stop drains via mailbox_msg_done on the teardown thread, emitting
signaling fence there instead of the rx workqueue. Killed queued
jobs get job free/job release via drm_sched_entity_kill_jobs_work
with no run/sent/signaling phases. Also note job pushed is emitted
by the debug-BO paths calling amdxdna_cmd_submit directly, with no
preceding job received.
---
 Documentation/accel/amdxdna/tracepoints.rst | 41 ++++++++++++++++-----
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/Documentation/accel/amdxdna/tracepoints.rst b/Documentation/ac=
cel/amdxdna/tracepoints.rst
index 6ef59de55..82257248c 100644
--- a/Documentation/accel/amdxdna/tracepoints.rst
+++ b/Documentation/accel/amdxdna/tracepoints.rst
@@ -38,14 +38,32 @@ operation. Note three non-obvious details:
=20
 - ``job run`` is emitted at the entry of the scheduler run
   callback, before the command is submitted to firmware.
-- The phases run in different execution contexts: the submit-side
-  phases (``job received``, ``job pushed``, ``job run``, ``sent to
-  device``) on the submitting task and the scheduler worker, and
-  the completion phases (``signaling fence``, ``job free``, ``job
-  release``) in the mailbox receive and scheduler free-job
-  workqueues. Events from
-  different CPUs are not globally ordered against each other; a
-  fast completion can trace ``signaling fence`` before ``sent to
+- The phases normally run in different execution contexts: the
+  submit-side phases (``job received``, ``job pushed``, ``job run``,
+  ``sent to device``) on the submitting task and the scheduler
+  worker, and the completion phases (``signaling fence``,
+  ``job free``) in the mailbox receive and scheduler free-job
+  workqueues. Three exceptions apply:
+
+  * ``job release`` runs wherever the job's last reference drops
+    (``aie2_job_put()``). If ``aie2_sched_notify()`` and
+    ``aie2_sched_job_free()`` drop their references first, release
+    runs synchronously on the submitting task, so every phase
+    through ``job release`` can be traced before ``job pushed``
+    (which is emitted only after ``amdxdna_cmd_submit()`` returns).
+  * On timeout, suspend, or context teardown,
+    ``xdna_mailbox_stop_channel()`` drains in-flight messages via
+    ``mailbox_msg_done()`` on the teardown thread, so
+    ``signaling fence`` is emitted there instead of the mailbox
+    receive workqueue.
+  * For jobs killed while queued, the DRM scheduler
+    (``drm_sched_entity_kill_jobs_work()``) calls ``free_job``
+    directly, emitting ``job free`` and ``job release`` with no
+    ``job run``, ``sent to device``, or ``signaling fence``.
+
+  Events from different CPUs are not globally ordered against each
+  other; a fast completion can trace ``signaling fence`` before
+  ``sent to
   device`` of the same job.
 - Early error returns at the top of the run callback emit ``job
   run`` without ``sent to device``; a failed submission emits
@@ -58,10 +76,13 @@ The phases themselves:
   ``comm`` and the number is the ioctl request type
   (``args->type``; e.g. 0 for AMDXDNA_CMD_SUBMIT_EXEC_BUF).
 - ``job pushed`` - emitted after the job has been handed to the DRM
-  scheduler, at the end of the submit ioctl
+  scheduler, at the end of ``amdxdna_cmd_submit()``
   (``amdxdna_debug_point``; ``amdxdna_ctx.c``). Because the
   scheduler worker can start the job before the submit ioctl
-  returns, ``job run`` may be traced before ``job pushed``.
+  returns, ``job run`` may be traced before ``job pushed``. The
+  debug-BO config/sync paths call ``amdxdna_cmd_submit()``
+  directly (``aie2_ctx.c``), emitting ``job pushed`` without a
+  preceding ``job received``.
 - ``job run`` - entry of the driver's ``run_job`` callback
   (``xdna_job``; ``aie2_ctx.c``).
 - ``sent to device`` - at the end of the run callback, after the
--=20
2.56.1

