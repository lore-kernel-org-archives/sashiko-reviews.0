Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037559;
	b=XfmYtWGNB9ZVhvLJrbExFUb/dQJftJigh2lcXYC++gckZziG+C++AbMNORnlxaQlP1+j
	 vkNzICVXopDBPhrftd3y97xWfXuZD1HNE2TS6iWuDMXJSxm72KVOeXwGCKEY5HaqzCo8i
	 0EnT+CrrRGl2Rtsg7l6ECTd3UdVZh6bNvM4mlsFfMhzOi5V+SVuWUeS0OCkth4obTnx9t
	 g3S5bj0AFWetjEEDsGW/MI6TjvgV8ZRXXdwaqx8bKbYxuqVtCmhKRMP7hZ36bbVnljeta
	 +GeheO4dZPTVxB0KsUw9zpDdwFBRMh9cNlqp1lBjhMPlnAFRuialcVOn0LohCpX4ZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nqgwZWKZlnBr2WbGbARsDyMPMSCSYTM2NwGv2CIC1sc=;
	b=envjfvod/6IlOyf/kn+Kcc5iCDqW9YyIrcfOnCVAX9WYO7uDcVm0O8y63OcmYnY820oF
	 VC3+eZsPKfuNCCDRVt5ihyl5LtkS7kttG9ezje+QqSoMGCnDIfe+h5Y9VK7Xs5Y8McOeU
	 6nAFfB8uAqNzeaabDzW5ydwqDxhqhZM0RUB6vujCylZ5TpqD+6TRkNI7aeYcr5Oakfgje
	 2xuPXLCZuiw0TaCT+zKzzS40c4CzsgmgLZ0B2p1ShxIb+KG/OZ6lYpn4X1pValILI1zsJ
	 VtxOdvlsUutgoR2YqA4XpFtmh6pE1G2yndeg5f+iItYyVTbtDaUk4g3J9FaPxsVCVxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=obxArDEq;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0AD606A6A3
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 11:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0AD606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=obxArDEq
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso74898795e9.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 03:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796037558; x=1796642358; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqgwZWKZlnBr2WbGbARsDyMPMSCSYTM2NwGv2CIC1sc=;
        b=obxArDEqbFNQGTllC3g7iTu5U3jkBa4SBq9iY6UsOnxZpAJhSHVeu3lniRwn66mbsa
         GfyBW6R4x6R3OHnXvLtp93xTsdSaqQsx8ISA4DcyR8Y5Tp1M53Gz1ESxZDCkss5YeGtc
         SxMF8dv/ZfjlcSzloT9F0wyOwdcObCcXQkpqCaN2ov9XRTlKKMpGRNLOw+iwi1IRn/L+
         tDfacfS5Yng8oVhNtPW6SIg1pMC1TQt/MqAZW29oSQ1JlElj7EW/mn/4v1eXlf35XZPv
         W8tv21YuaMXScuPn1BJi3V5Zy2+cLNksvsbR5jJ35k+Mu8KlFNKCXPKuQF0dPyJPfD+0
         eHkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037558; x=1796642358;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqgwZWKZlnBr2WbGbARsDyMPMSCSYTM2NwGv2CIC1sc=;
        b=sWF3xR6hCyyECf+OHSURVagPqWgjgn1d2lGM/gqzQNd8YpSrtyZHEmbWISoc4D3YPQ
         kr3+1B87N0HQb5ecGlu5WNTVrlK/7cBbuE99tFD/++N8zQwdD8DikDfIo27z4pU5kZEO
         pcK/rY2Y8RPk4yKgN3Yr7SpwyjJ+05tfGWc/aXePrpOUQuLImvaFRhg07uF0zKTSKFbg
         /ikxWQPOx+jgICZ6mwcKu/iALPmAgHoRu2H873GUV37K+2wgkRPZkjBHCOZyVBQIN0R3
         pmlNlAD25yUWDMo1+eXNnoZKXScpB2yww5a2zXclBSDYTLjMY8wYIn4i77LcMbniMAg1
         L8hg==
X-Gm-Message-State: APuU4Z+fQWMB3gQ53myi/A71cQuykjOgvsxRf8AMm2JWGWpxit+KqOfW
	WOe45JZaZO9IqgjOQm+Qn0hsBJRX31zQVjy6lRjCq85GGLP1WhYxEPiKxuqpJB3uqVWbZ4+R1ud
	lebl0xO9VZ4g2Zg/eEyicyCxpGaXh3v3i8mKLXT1/NRz3GWM5c8h0/rGRuIK+S+WFoldI+tGTUt
	JDBZoZkz2puJ+rf+0xivq06v/aaiZE35KRelguqwqf+qekSd1zscncdq5dlDQ=
X-Received: from wmcn6.prod.google.com ([2002:a05:600c:c0c6:b0:4a2:853:1e95])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:5395:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bb8880e599mr658151065e9.8.1796037557342;
 Mon, 30 Nov 2026 03:19:17 -0800 (PST)
Date: Mon, 30 Nov 2026 11:19:15 +0000
In-Reply-To: <sashiko-outbox-233340@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261125114932.3198836-1-jpiecuch@google.com> <20261125114932.3198836-2-jpiecuch@google.com>
 <sashiko-outbox-233340@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130111711.2673199-2-jpiecuch@google.com>
Subject: Re: [RFC PATCH 1/2] sched_ext: Reenqueue IMMED tasks when a higher
 class wins the pick
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 12:16, sashiko-bot@kernel.org wrote:
> With CONFIG_SCHED_CORE, can a sibling CPU miss scx_settle_pick() and leave
> SCX_ENQ_IMMED tasks stranded on its local DSQ when cookie matching falls
> back to its currently running higher-class task?

[...]

> Because rq_i never enters __schedule(), rq_i->next_class is not restored to
> rq_i->curr->sched_class and scx_settle_pick(rq_i) never runs, leaving the
> IMMED task on rq_i->scx.local_dsq while the higher-class task continues
> running and causing subsequent rq_is_open(rq_i, ...) checks to see
> rq_i->next_class == &ext_sched_class.

This looks real, although narrow. With a higher class task current on
rq_i, the core-wide pick only gets to do_pick_task_scx() on rq_i through
the ext dl_server, so the IMMED task competes with deadline priority.
Another sibling's task only wins max if it's a stop or deadline task, or
a dl_server pick with an earlier deadline.

It also predates this patch, since nothing reenqueued the task before
either. Still, the patch says core-sched siblings are covered, and they
aren't when the core pick for the sibling is its current task and it never
goes through __schedule(). The stale next_class is a problem on its own
too: rq_is_open() would accept a PREEMPT|IMMED insertion on rq_i while
the RT task keeps running.

One way to fix it is to have pick_next_task() restore rq_i->next_class
from the core pick when it skips resched_curr() for rq_i because
rq_i->curr == rq_i->core_pick, and run the same check as
scx_settle_pick() there. I'll look into it for v2.
