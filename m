Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838292;
	b=nFe98W2qazKbjZeFqKHFcBV+dZvuiRYXDAoDpWYcTX2yNJ0KRg6cC2Epsp7cNwj9G3EZ
	 czSzg5nCUuhowSXlcofDSYhbUfajDYmgg3nz/DZf1nVAJ7wI1dR+5c99ajcmiLNtwkOsl
	 IDO1apbRjpdEOLH/Y+aLBKPo9Bm/vuqqQBmM0MoUnEAF2qWcPBXxcOUiox/h+jRKl/3a2
	 PzUIgaOZp/fCcBawusPXn8Zclcr7ViJZedp1xcD98BEfeHob6MGEf4qHIXWrGWwL1u+6a
	 8JPqL80icMNpF8qze/wjLgFBuqUsTvENX/IKAGOtH1XdDE3ZMdw78Xaxs774FdWTrMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XfusYoIwmqBvA++hDYKEYpT76ZRrtEAzNIrOdXaodh0=;
	b=yaQrY6A8SkNp6dXrBvUECSPB/atQaEOn3xJZePVyX9ScwcNAcQzHKHviyRQEpNBLh6Md
	 jlUY+lfS/w88TlvNsEVtbyfihESZ960eOPIJzyP3UNQTJnvTz/UNPMZQbYcqUk4pTdoCO
	 nGCtoYLsJ0cvLy5Crkv2i5mpMIwwpIOSYlFiJnkp0RZQxnxZm2DdcIxopPdPVtpXIKHdm
	 6MncxXTinFyeAFQSG8u2e85d9BjjzNMJdz6qkHVsms9BwjWfnR17v7ka3i7hw9R2U80w3
	 C7u7PbBFPt5YESLUjv7cS7QHVKx3h5H8S+zGtGK8nCgI+ncJD/3QdGZy7G790t9/g5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MTyZEKGL;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83854606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 17:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83854606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MTyZEKGL
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso6935725e9.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 09:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838291; x=1797443091; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XfusYoIwmqBvA++hDYKEYpT76ZRrtEAzNIrOdXaodh0=;
        b=MTyZEKGLl+qBN2xOER8nyQtYVmmENYsfgeqr/uFEUamVtP6JXpQtZyg66nDakheAKj
         BvD+3KsymJ4x8Drm7sIiqRbZcDQ0G+yuvHXlWoYwIo253t7tI0TVmZQAGmOOvfKRz0ea
         TN+bQKqyJu0jZXXP2nTtWrdaIdjhfnERFB9p0Fmdq+R2IH6vF5uJRu/ivuHzj662Hx7X
         NkPBc2BluQXLPO/9oad8zgJY9PYfPDt9gBZt42IESH6N/aJxva7wxodvLJapP1ia321Y
         N6hxQGeEfe7lyNbMdgaVKjz0Rrkw3MkSC5lTyywdJ1qnvH44c9tHj5Va9YI00SV+VEkG
         1MJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838291; x=1797443091;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfusYoIwmqBvA++hDYKEYpT76ZRrtEAzNIrOdXaodh0=;
        b=V2kXaLQI3zGCtg0Ida18h9DhzFnpKbbSproY1Fr+sBN7TbukrEidDynQ/qhl3KKm3f
         n9k73KoDIMKiCM2I/kN4RKRgEDiug/b2mM57+iu6gbGnqKdGD7OWX1rRfYMmOyisMabP
         ESBRzRS2Rk+9K4TuBvukAU2oO07UW7CmLr2gr2wOrLICozbgGmKfjLCoqy04xRxbtobO
         11LfPcZz3XbgfXW3qs8fgktoyFPQvw8qs1bej2sOuKJcSasBE721EgaN9si3ckGxxo3E
         Pc3pKq5Urb669oJiPXiOLFNDdLy2A3poswb1chxPt1yhJNu3mWhx9M69rriV0iNABSW7
         cO1A==
X-Gm-Message-State: APuU4Z8GoOTdcqlgS2jO/OkfJ1IZvsWDD2UGBLNQGEFmggiJKo3hif49
	Ai8SlC1SIbixnFRyQ5KJtwA9tCILY8R0Ss83pSx+2wu2tFaSXgCHubW2MVQQtyZu/OUqvOYxyAu
	l6nGbXb3gXhM6BWpZvAvdJ/XH+b2sz410/eVBINziQElO1C1nZ8dZSKrAdHimEA4Jv+JPoeYCPe
	WXXCply/EAfkqeG81fxYnD3LLOAkMFB6+Gln54qQdEI8p7pRe//U4Y/reVj7s=
X-Received: from wmsw12-n2.prod.google.com ([2002:a05:600c:c44c:20b0:4b6:fd58:3209])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b0e:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc0ed5d961mr69228435e9.34.1796838290826;
 Wed, 09 Dec 2026 09:44:50 -0800 (PST)
Date: Wed,  9 Dec 2026 17:44:50 +0000
In-Reply-To: <sashiko-outbox-259275@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com> <20261209164840.1867875-3-jpiecuch@google.com>
 <sashiko-outbox-259275@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209174428.2551180-1-jpiecuch@google.com>
Subject: Re: [RFC PATCH v2 2/5] sched_ext: Park running proxy owners instead
 of reenqueueing them
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 09 Dec 2026 17:29, sashiko-bot@kernel.org wrote:
> When reenq_local() runs from deferred_irq_workfn() -> run_deferred() ->
> process_deferred_reenq_locals(), irq_work_single() has already cleared
> IRQ_WORK_PENDING.  irq_work_queue_on() therefore raises a self-IPI even
> though run_deferred() calls scx_reenq_reject(rq) right afterward.
>
> Once IRQs re-enable, deferred_irq_workfn() interrupts the CPU executing
> the proxy owner for an extra rq lock acquisition and a no-op
> scx_reenq_reject() pass.
>
> Since p is already known to be on_cpu and __schedule() calls
> scx_proxy_reenqueue_retry() before context_switch() clears p->on_cpu,
> arming SCX_RQ_PROXY_RETRY directly instead of scheduling deferred work
> would avoid the extra IPI.

The finding is correct, we may have one extra deferred_irq_workfn() pass
on a rare path.

I'd rather keep reusing scx_proxy_reject_task() as-is here instead of
special-casing SCX_DSQ_REJECT in rq_owned_post_enq() for this caller.
process_ddsp_deferred_locals() -> dispatch_to_local_dsq() already has the
same behavior when it parks a task on reject_dsq from inside
run_deferred(), and reenq_local() can also be called outside
run_deferred() (via scx_bpf_reenqueue_local()). If avoiding the extra IPI
matters, suppressing schedule_deferred_locked() while already inside
run_deferred() would be a cleaner separate cleanup covering all reject DSQ
callers.
