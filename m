Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.99.148.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741706;
	b=3ZKNf4LYf+raL967TbgKsSmQhanMCDj0xH3sf0rDLQYKDMUZgVqs40GWyCUB3HkdaJRy
	 UKGWmE5kYt4p9CLHouj6vMEg9xigbgcpL3oWA/0VqK4kbLfoo3qwk1YNcjBnfCuyO9CH2
	 hU4smhtdcsAT0zibE/0fkS3qLc8fVTSwvhRrrZY4zXm+hRRd2Ln3YT3syNY6CeSY41jpF
	 ldr7e/KOM1/K02H1Uiq1g45+p8AMa7Ij9vgMGnq1Xk2JoIuRlJ8CIC05oUdlVDKQTz8YU
	 1XwHb+XhseXkuQ7dlsRB6j48dn3EGrV8l866HSAztYoXUO2Zif39cLNBEXCaEs+wjWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741706;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=4fZdBv1XTvyD5wkrzhGRhjT+b7fcytDicR33Z/i4rIA=;
	b=CHRvsB72wClDvm7aDShnT0BOx4i3dSusNRW5lSTE5yEcP//e/2eOZhO/X7X/o33CRtjE
	 ZTN9N96/2HXPdjlyMazK43SqfAD1Zylc15EHAZoMa5RL/6Y3MRPdCBTprKo8Xx695JYsi
	 aFKDfuJ4Jq02SX/4pISZcGZl6Kr1RiuQonrKjlor68r+xGL54Mv6vdh3mW2VUhERmcxru
	 Ljs1I5nSpROfNRvmkGyolkfvwToIn9X4ZoxXiEa8OUgNGZnabm/ZSe46E2pS0mgPpOjVZ
	 IhykBjmCeaIKlaVD58gcmLMEbi/EhC+aR+pVnB9Asp7ZnsukQP+0wQsOXtsmQQ4JDvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thelittleman.net;
	spf=pass smtp.mailfrom=thelittleman.net;
	dkim=pass header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=oue4LQxN;
	arc=none smtp.remote-ip=91.99.148.243
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3620606A695
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 18:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3620606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thelittleman.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=oue4LQxN
Received: from mail.thelittleman.net (localhost [127.0.0.1])
	by mail.thelittleman.net (Postfix) with ESMTPSA id B07085F484;
	Thu, 31 Dec 2026 18:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
	s=20140415-thelittleman; t=1798741703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4fZdBv1XTvyD5wkrzhGRhjT+b7fcytDicR33Z/i4rIA=;
	b=oue4LQxN4wsxEbRTdu7MJVO0Gy9m6VjMN5xE57NE+KkwbMDVsNdDovY3hmHZYAJhZGldHv
	aaR3vPPrCrGJ38k2UZTubCnJRFNSYDd7d0CVwPgkbv+PGYsNutUu0p5i1Q3Beb7E4cXk8t
	eJ6fQIjr3F9Cq4iCa/9Duid15QhjAL0=
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:28:23 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 2/6] drm/nouveau/kms/nv50-: reject DP modesets the link
 can't carry
In-Reply-To: <sashiko-outbox-292085@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-2-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292085@kernel.org>
Message-ID: <02d7a70da3d3924d7afda4afd295d6f2@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-29 08:52 +0000, sashiko-bot@kernel.org wrote:

> Can mode->clock * asyh->or.bpc * 3 overflow 32-bit int and bypass this
> check?

It looks like it can -- for a mode clock above about 70 GHz -- but that
isn't new: the loop this patch changes did the same multiplication,
and nouveau_dp_train(), nv50_sor_dp_watermark_sst() and the head
code have the same 32-bit arithmetic. nouveau has no encoder or CRTC
mode_valid that would bound the clock of a mode userspace supplies,
which seems the better thing to fix, in a patch of its own rather
than in this series.

> Can this reject plain DPMS commits on PIOR DP outputs?

Yes. nv50_outp_atomic_check_view() compares the adjusted mode, whose
clock nv50_pior_atomic_check() doubled, with the mode, and so flags a
mode change on every commit through a PIOR. In v3, I'll set it to decide
whether the commit is a modeset before nv50_outp_atomic_check_view()
runs. That every DPMS on through a PIOR ends up as a full modeset
is older, and I'm leaving it alone.
