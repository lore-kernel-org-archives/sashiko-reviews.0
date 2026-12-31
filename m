Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.99.148.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744487;
	b=yHX4Gzm9JoV8DGz8zmsX0OnuK1fc76+m8ItffM53y+gN3G1EMr1iDk3FoBgdi8RjCOjU
	 Rk6m46eYQI1i2Doaeq/na4RHaGhDoA7bPGlEYNjtO4QCgSvGaxyekAeQqoP5jROLIBAHd
	 9QJsaktUYtU3Ly3fNY6YMhLBqbBOLXgP/494exypURpuIcuxsho0zc0uQy30Q1leCnW4h
	 mUAHcsVpBj1H4k1KtMoi/6HtlMiN91QxU/k/a387a3CxGcZtU70JG4bcEAxH+r/QsCoEP
	 01LtA9XJU3/6VEXbVLcFyLiF9h1oPDCwNt8yrkoARerxWODVvLDsu9xg7R8thaUicHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744487;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=IwL4vsRjrmSu604lTjxfNfmP00L+R/yhUqoo88O9Wxk=;
	b=tOTAJDRvpE6nqFd54wUai78esSfm8WEUM/9hCzZYugKDZwrjr/nQVng02dBknjTviv5T
	 raI+y+ZnnRyTo3WdAMxmi1JPA8WN1mwVt7obrS1NrEYGN/vn3DjE0tqp/QBbd1XHwoCGn
	 stjcFwYnB+9pWwrXOPrv3WhrsYFkMW8NNd5vTC7+kpr7tsBpndmeZ98OmP6jSN9x3XCAm
	 riDbDpOfONAChISJ3ceDOi/IynOuAjayOA6JI94ZOLmE/yxtoNUwynXDLrS8XGj6a/zwm
	 WFO3q+EWveRU+KeiOWwOTFOH1JLSnKccLCRM9pwMMepsT6K0gJeGnVyCx5NRbHEgs3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thelittleman.net;
	spf=pass smtp.mailfrom=thelittleman.net;
	dkim=pass header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=mC8ygeZt;
	arc=none smtp.remote-ip=91.99.148.243
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D061606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 19:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D061606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=mC8ygeZt
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id A81A15F484;
	Thu, 31 Dec 2026 19:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798744483;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IwL4vsRjrmSu604lTjxfNfmP00L+R/yhUqoo88O9Wxk=;
	b=mC8ygeZtUrZCyorKTpz57Eu9rtR0rHjKiLZMSn9ERvb/fpZ0r/JwpIHYq4LxoPdSTiaYYB
	jAwPp9v/5ns7SQo1LS5Jfyi/3xhOKzR7yKIImE94IYQ61B9K2EuazZ0zYNV38dP7TFzdpm
	l4Lgf20JoWk+anEB4bjCbwHB23a97Dg=
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:14:43 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 3/6] drm/nouveau/kms/nv50-: don't enable a DP output
 with no trained link
In-Reply-To: <sashiko-outbox-292084@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-3-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292084@kernel.org>
Message-ID: <54c5f0da67637735f81a71e8413d1597@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-29 08:52 +0000, sashiko-bot@kernel.org wrote:

> Can leaving the SOR detached here turn every commit to that head into a
> 2-second-per-plane polling stall?

Yes, the commit message and the cover letter say so, and the cover
letter asks whether there's a better way to park the head. The
alternative, attaching the SOR to a link with nothing trained,
hung the display engine here, so I'd rather have the stalls until
the sink is back. Resume only gets here when the link can't carry
the restored mode at all, and the modeset that restarts the link is
what ends the stalls. I have no changes planned on this, unless I
hear otherwise from the maintainers.

> Does returning early after nvif_outp_acquire_sor() leave an acquired
> SOR unarmed and break later teardown in nvif_outp_release()?

Without GSP-RM, the SOR's control word is still 0 when it's released,
which gf119_sor_state() and friends decode as link A, so
nvkm_dp_disable() runs the DisableLT script for link A of a SOR whose
DP output may be on link B. It's the SOR this output owns and nothing
has been driven on either link, so I don't expect that to matter. The
GSP-RM WARN isn't new: an output whose sink never answered AUX, such
as a forced-on connector, got there with lt.bw still 0 before this
series too, since nothing was trained then either. As above, I'm not
planning any changes unless I get other feedback.

> Should cancel_work() run only when nouveau_dp_train() returns 0?

The comment was misleading, and I'm rewording it in v3. The work
reports that there was nothing to train. An enable that finds a
link to train makes that out of date whether or not the training
succeeds, and a failed training is handled as before this series:
the output is enabled, and userspace isn't told. The worker now
checks the same thing under the lock, as below.

> Can cancel_work() race with an already-running
> nouveau_connector_link_bad() worker and mark a newly trained link bad?

Yes; will fix. In v3, I'm having the worker take the connection mutex
itself and only set link-status if the connector is still on a CRTC
and its DP encoder's dp.lt.nr is still 0. nouveau_dp_train() sets
that once it has a link to train, and nouveau_dp_power_down() clears
it, so a later enable or disable that got the mutex first leaves the
worker with nothing to do.  A non-blocking commit's 'enable' runs
without the mutex, so one that is still pending when the worker runs
can still be overtaken; the cost is a hotplug event and a modeset
that userspace didn't need.

> Does nv50_sor_atomic_disable() need to cancel link_bad_work, or should
> nouveau_connector_link_bad() check whether the connector is still
> enabled?

The latter, with the same check: a disabled connector has no CRTC, so
the worker leaves it alone and sends no hotplug event, which also
means it can't wake the GPU.

> Can stale dp.link_nr and dp.rate_nr after a NOT_PRESENT detect bypass
> the new -EINVAL and dp.lt.nr guards?

That's the resume case I described in the cover letter from testing:
with HPD already low, training failed and the SOR was attached as it
was before this series, without a hang. This patch only changes what
happens when there's nothing to train at all, which is what hung the
display engine; a failed training goes the old way, audio included.
Clearing the cached capabilities on NOT_PRESENT would change what
happens to every commit made while HPD is low, including during the
brief drop this monitor makes on every wake, which is more than I
want to change here.

> Should nv50_pior_atomic_enable() also handle the -EINVAL return from
> nouveau_dp_train()?

I've left the PIOR as it was. DP on a PIOR means the ANX9805 on
some boards from before GSP-RM, which nvkm drives itself. The hang
this patch avoids was on a SOR, and I have no PIOR board to check
whether leaving one detached is safe. (The PIOR also trains with
the doubled clock at 6 bpc, so its rate doesn't match the one atomic
check uses anyway.)
