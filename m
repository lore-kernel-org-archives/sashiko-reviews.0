Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796772820;
	b=m/mUF0dUb4hhRas30ATei5yGhFE1VHWk90ZoXVJOTca7CQaGYHjFVFpPGxSttRUaBS2k
	 S1gwRjarHT2iw4Gboy2ouU8WZeWul8kIBUH/0WUJc6c7QGZ9CkaC0KFK0eW/gT5hv3MRk
	 jaiesG2ZCE562+mNcLqAAdBZuXSXQXYjRpGOwjg5I3BmLSGbr/H8yjWZwClRwh3vtolR1
	 tZoZeOPx3VdgJvz4BYbZcvOwn8HriUw4OyrcFtSVkcbNCKSNFvP80gb0YW1vN1bAPnTDj
	 dliCOO5zKrKZEsBEvQn+wARNHgXVsdi9pgUawHVQS9RH/8410u/whJkwq8g4Z5uWLXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Z1o1/xsTaT0vNq5FyuibgUelx4Ii9dcSj4uTn/57Hao=;
	b=ZdVimdiCBhejJPBs6wuFOrrJwVTLXRzQ7Xa9vieIAiHd/XwBLTXe5TEUqreOjQHg/htv
	 nOU1ME1mQpoe6eymenQs3TNMbSHKxCKLHC5DdBtxl49sq51KM9mHcNrpUsUT9bSgvOlQs
	 snZJLc0vMd+nS8CJ2/Ikcjicx6TEPRDAuz+ki6cILXvpCf1IF4G6j6nbc/uR+4HKgcGwZ
	 e3zdsGLMrLo3jfS75CZJtvtbLlphVLA6q+QIW4teu16GSZaLk+ytJUkU+Ad3wnq6JquAI
	 mArRTHaSKBPFyKENit3nNOBWVGNm3R0e6Xf6VI/aJ7+uEcWQ8Dt/MqBkWjEdGAsitJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jXhX5BbR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E0A606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 23:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E0A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jXhX5BbR
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-46556b9e02cso263696fac.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 15:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796772819; cv=none;
        d=google.com; s=arc-20260327;
        b=Yb6Tywkw1INU4kRfM3zLVcnbGFZHnYotAzVQpNP8rv1fG0KUrGdGS2EplYzm6QrnQo
         jkdWzz7dd1ADPc0kXk6hEyYIvV+w5WFJBHtX5CEHXhkC8XV+/wOMmGQpt0/qFUH3aB6K
         ZoF2mHrw64gt+d8nyNlMsJM4Z7jSmUjrARqPUo/lr+YsvkgL/y6eABuJAFNKHq9hN/Ei
         VRnKJlPrDwkbhZ7uCDrInlEBdS/RkYK3Zoe52HZ4oWQr3blxW0mw25GWg+LowjDWbvcG
         FoV0CSFoFsrRIxmoIl2fwaVgaCAcx6CZeoebys47W59ss2lDv8OakbUX832iQ53KymF6
         L4oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z1o1/xsTaT0vNq5FyuibgUelx4Ii9dcSj4uTn/57Hao=;
        fh=mU/BYiNptujA/27ja3e5J3fs/Ojf1mTGhQixJilK2WU=;
        b=eZjp9sIAWGg+o3PKvs0eCCbN8XC/NotWyJ/gtUcVLnGyUi5xm9LkbvF+39mpwkmWBd
         qIcaLcArOA4lqFym2dTVM2PN9xuAlJr8CyMf1nVBhzJwLVOc7s6Pj7paDBO6/uz19Pkc
         0T6XkFC4YAi5gtWAwxYji65FuSPgRTXxSptG5CB3+27gXWAy4YQH2rJCZinkA0GeV1sQ
         xzDPoT9lmjafiOaWpDYwKpmszKvgBdb4XeUSNuEYRX8tjcLjTLQMJi3ymEzn/sWSiaef
         WE2RLhyRfx7X/NZEEf4mv2+uUBLP4A0mBYueszywYasgqsxrXr1/zxXr/UjCBaS7b7ZU
         Iz/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772819; x=1797377619; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1o1/xsTaT0vNq5FyuibgUelx4Ii9dcSj4uTn/57Hao=;
        b=jXhX5BbRtQj/W0HUTT+63BKfyMe8k5+KCWBi0MFBRfY1Y5NAS/7jOTxXtd/YHvrPe7
         UCZCJutIlrkTn4Hw87wvawe7MslsecEJpS5bQRVhIQN4XmJeiIbta7obGRROVIyWQ64M
         dBecgETlkbl8lP5ViNEiXUT0/7676c8l6UR1WZ1nY5R5GIHhKpUOOtqXMwCPLFC+qoVh
         tC6umtHlwxROM6E7NpJ7bcXzntauAMN1wLpVR17DeTJsYbPeBP6DQh2/zg8fTyI+Xim9
         ITTPzsLZrLMACph2ivy4uiHRKI+VJyQDhee7GErGNP0Rn43By8YWWb+iQq3poOWJh4IC
         nJqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772819; x=1797377619;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z1o1/xsTaT0vNq5FyuibgUelx4Ii9dcSj4uTn/57Hao=;
        b=WUMyEy09B2zvauZIhkgse+koYXpUqez6/gSuJhtb1Wko+5WZbcFKzaLXokwK7K7PN5
         BDobw1zvDwu3FXmnEIBkK6GaqLzkNJH6C+4wLZOAuFaxJJPDP0mw/k7p2/2A8A1BBtBl
         xnKR46iUa8jXEUV4TAljVNF2oAFhDeBX8GD3L/mdVyxalggTkPPEjgAfDolPJleNiE7F
         NjEGZcE+nJEK3ZjxEU4XOt3lFn9g//pUdrlApRtKAGRLnxm1kdIrlE1i46ZOuBTbCI3y
         2MSUwswdCwhoynjYJZfEiZ5JC8XJrqZmtd5UPpRaGiFGOIBVAVGd4y7bk8lQILtBTzSH
         hmug==
X-Gm-Message-State: AB4q+uFc7QYxM1mJjVqpUU7Mr5RSk0TGEw68muO9GSs3XRuFIHIyfwyN
	CX/nYZ+g8ZWGSmkK2Yw6CSX0dV3vTxjLmY7vce3r3YO5V44U3ZF938oXUTexXs7Y5Jn+RW6hXZj
	AN9duU2vOAfFwK2+gL6BIGkEg0UFOx50cAWyH2z44v2KWh07SAT0lm0RS
X-Gm-Gg: AZFdTZcPwGFt6CSrStYygDGAuUB5Wp3edWsyqdMQjHrRw2nk203sZs1WVGzv046CWwJ
	07Y/S6/GHwp4kznoKnq7KsthyvqSFHNbL25tzgy1gaz4oAP6jXrN+Vo5jH67kVhasqELeoh0OHt
	U/on+T/SwH13PziEWEwV7O6IrTwVzExYSB0ZIcUcmou4jKZtJyz0UCjzla0cXfechz/nfgEGxg7
	dybPHW9AslkthjOD/oVybJME+7s4dC41QzsHO5xP1KqxprWlj7AoMXJCLcGBbjpa6hGNMVAMVzk
	slLW0uBdOTiZAAvpnIRB7hxEdtPZbe+0Ngv3jf+ZPhY0m1s3Wmku6ZKOFYKVzhbCjwilbXJnbdX
	O+4oemwT7SkuCK7DFv2J9WaBYBSw98MzHiR3JUYZc5zrJwpQJF3jE+0SzF3X+UAT37jmuotGxBk
	RteFOw0GTZQWKud61IgCbN7eSQfQuf
X-Received: by 2002:a05:6870:9a1f:b0:4ca:4564:35f with SMTP id
 586e51a60fabf-4f1eccb144fmr3007913fac.40.1796772818774; Tue, 08 Dec 2026
 15:33:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208015538.1050656-1-jmoroni@google.com> <20261208015538.1050656-2-jmoroni@google.com>
 <sashiko-outbox-255599@kernel.org>
In-Reply-To: <sashiko-outbox-255599@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 8 Dec 2026 18:33:27 -0500
X-Gm-Features: Aa3M54oKN9bTMIqAK1YatdGnxnuRJOsNpB585LBcow-SK1KB89Sw3oDrMLqEdKg
Message-ID: <CAHYDg1RWEUaEMByb+hLOWX-3gytN4N=1mfJXEqMHMQfeYMOu4A@mail.gmail.com>
Subject: Re: [PATCH rdma-next 2/2] RDMA/irdma: Generate IB_EVENT_QP_LAST_WQE_REACHED
 on error transition
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org, Kang Pu <kpu@google.com>
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can concurrent writes to sibling bitfields in struct irdma_qp_uk clobber
> destroy_pending back to false during irdma_flush_wqes()?

True, but the shared bitfield and the unlocked write of destroy_pending
predate this patch. irdma_cm_disconn_true() already delivers the QP
error event after irdma_modify_qp_roce() without rechecking
destroy_pending.

I can move destroy_pending out of the bitfield in a follow up if
that's okay?

> [Severity: Medium]
> Does emitting IB_EVENT_QP_LAST_WQE_REACHED inside irdma_modify_qp_roce()
> invert event ordering on AEQ-triggered QP errors?

The order is as described, and for IB_EVENT_QP_FATAL it has to be
in this order based on my interpretation of the spec which says that
the last WQE reached AE shall not be generated on a QP after a
catastrophic error AE has been surfaced on it.

> [Severity: Medium]
> Should IB_EVENT_QP_LAST_WQE_REACHED be suppressed when the hardware WQE
> flush fails to submit or complete?

The QP is already in error at this point. Suppressing the event would
only bring back the 60 second timeout in __ib_drain_srq() that this
patch fixes.

Thanks,
Jake
