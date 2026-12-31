Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.99.148.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740314;
	b=xUMCCPzJEzRfW8jFMi1dijg1J/t7PnELFq2d2Ovg86rrPu1S9tFqEA3mpPygNvH2HDv7
	 RMLcpkVEFywrGQiKC4rD+n6g+pGmQpgMvf9XsW+kGQXq/K5vd6QC202Xa6AScEW2wNIK8
	 c43JDuCZ/P9jjgtL3Ct9xaIhppk1vOR+uy6Lrbcd7zt+ofN8diIXHzrAVEY2SyVtGzaF5
	 zOA3lYRFnAT1l2iZs1iHcDv6YO3yBPC8qVwKNT3sj3nQBpQ+TUndI7o+ETykVR8OEwSVp
	 mNOC+xGxfZMebOUlf7Jy3H7er3/JIYPRRxqCvgROHVjeKwRsZsDvO5navKnc6i2qh8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740314;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=qT1NmHXEK9VET2m49Op9WsChOdb6ZN876vlDMSi0hYc=;
	b=Ffz6dIpszONLwAP8IBJTtQMz5dU+WtXybAo4PfVZr3WRduJ+rQj8qTMrLua2u/WYKw/z
	 2P2uvJH3FwB0DwCtHEWN4H7ZFLrTa2SLydy+KSsJQ7KatRfzh6nWa7t6Y8kHUw5J7A7IX
	 VUHUXVW/iAELIADiw1vaEAo0YQ1WTorRLkzaJuZSdV1d4Yp5UtRoZjIoLX2PSWSjBWSxu
	 6dNtwx1e6IdL2YnNgwEjzNyQt7ekxD94EdOhhEK4c2gLXhrt4aRHFZajy2F84foPTFNhA
	 9GMgO0UqKWUstapxPFxpu7SJmBXNzfRs8qSGZGmUwiVyPV2cctTYGHziCd3U1zKTBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thelittleman.net;
	spf=pass smtp.mailfrom=thelittleman.net;
	dkim=pass header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=TzckgRbn;
	arc=none smtp.remote-ip=91.99.148.243
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81513606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 18:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81513606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=TzckgRbn
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id 47D395F541;
	Thu, 31 Dec 2026 18:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798740311;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qT1NmHXEK9VET2m49Op9WsChOdb6ZN876vlDMSi0hYc=;
	b=TzckgRbnhd8pGsx1kolEg71gYUnRp7IZGMKIhWHr7bbqyiOyyNPImhBnqWPVyN/q3koZ43
	ryPeyKjQtT/p/SI3w7D7TBlTv/L/oIixcumeiwf83P1C9H/3HkQzquuo53L56pU1iI2ImS
	NyLDfC0AZxnb4TwLaVGil/9bd3KZi6Y=
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:05:11 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 5/6] drm/nouveau: don't drop HPD events while the HPD
 worker is pending
In-Reply-To: <sashiko-outbox-292057@kernel.org>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
 <20261229-nouveau-dp-fixes-v2-5-bd8c7074ad9e@thelittleman.net>
 <sashiko-outbox-292057@kernel.org>
Message-ID: <c8caacc0871bc7680aab20d213a2279d@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-29 08:31 +0000, sashiko-bot@kernel.org wrote:

> Can an IRQ_HPD arriving behind a pending plug or unplug event now drop
> hotplug detection at this commit?

Yes. At this commit, a plug followed by an IRQ_HPD leaves both bits
pending and the worker takes the link check shortcut, where before the
IRQ_HPD was dropped and the plug detected. Patch 6 doesn't depend on
this one, as nouveau_dp_irq() already reports a sink count change as
IRQ plus PLUG, so I'll swap the two in v3.

> Can an IRQ_HPD after resume now cancel the full connector reprobe
> requested by nouveau_display_hpd_resume()?

Yes, and part of it is older than this patch. The connector events
are allowed again in nouveau_display_init(), before
drm_atomic_helper_resume() trains the links, so an IRQ_HPD raised
during the resume modeset already turned the reprobe into a link
check. This patch extends that to anything that arrives before the
worker runs.

I'm adding a patch in v3, ahead of this one, in which
nouveau_display_hpd_resume() sets a flag that the worker takes along
with drm->hpd_pending. On that run, the worker runs connector
detection for every connector, after the link check, if an IRQ_HPD is
pending. I didn't use the plug or unplug bits for this: the
follow-up series [1] restarts an active DP link on those, which would
add a restart to every resume.

[1] 
https://lore.kernel.org/r/20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net
