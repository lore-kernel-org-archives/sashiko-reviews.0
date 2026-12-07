Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685640;
	b=fvXMns1cmuux6VtwcDWsA+OJOhZdvTvHOPVe0Sq+LvzUqlpAIgcGQcNaic9kw1e1kXN5
	 o6+pLYmFpueHQ/EZHSMk+0Ts7SBYeNm9VUTsqAnieUtLHELYB61Z6xCOXoq2SdYMhh86y
	 AC+K/P7mRNkzcPlwjX8lLtVCYbAneeME9nWY6YM3V7FYrZccrzwLcmILNc8jn4FDTgfjC
	 xtDpkwo2BQOQc338bT2/w6wUoh/wmsk2wTfTZKvv6nREuF9yEOQNslcPfxJPPVgBmUQNq
	 pFL/aMuHqfFgi7r45YChjBzfd+0fjwhivjrvKXb9ReNtlks/T4J4oNDQXrL/GUqj7hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685640;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IiXB4XruSmL8peOazEJqFStB45u4g2NlmYjlj1c43l8=;
	b=31VJYuxYr8NIzSEtF35LfbTEaO0WsP+CYSOcEopg9/eEQ13xT1lyrX2Sfp40/mvk8IU+
	 kmTPgN2QAF1ygP+xDz6PhnF7HDLMAVY5TfHo7Tp9JvPadIUXz53U0YoPuYJbjTYuDrF8k
	 Luj8TdDOayRU5audEiUUlLQixn06FUQYqneeNhikccfjA4j6xaJIh+mlHw1IE29KzzSIV
	 TXl07ACfWyA9hCfLEYik+gdCodtT01GzizJEsJ5wVKuf1Zr5BCU0vmSfqYyLjKzbvwV4F
	 7vOZbvVobwtr1lZuC+saJzEaqNpBPXslAtQ5AgxFvLrCLccd0tz0WtpxOwySsXHeouw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obwnb4EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144F8606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 23:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obwnb4EK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C664A1F00936;
	Mon,  7 Dec 2026 23:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685639;
	bh=IiXB4XruSmL8peOazEJqFStB45u4g2NlmYjlj1c43l8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Obwnb4EKRixnhxyt0jnzQ01Baid0cq2QtewMk+/AoFyyeWn4RR0WwAtiJt2jr0v8B
	 o1xv+TVarDCrMEFA39E3JtB3pcG0ATBngNNibBIPjryRWOyd0yn6M6bhHQhOgGRdNf
	 TtdVPZfGS1qSdQAhP+6Y6NhWL1zyoHUud2xUmadKt0obD20nNBPSx0AVEbcxdYqfeY
	 gWIVR/ElpJ2iy4ik9lXhAL5LP8HWk92volt8KD+JqcfbbKTY/J04XUkKJSTF0F8J1l
	 PDYqChFOTnI+8rkhfmUx8OXvhfPAy4DLhUbUsiwcxWnSCpvsRw/RbbRQcQ6ywLs+7C
	 3sMknsQHcA8RQ==
Date: Mon, 7 Dec 2026 16:20:38 -0700
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH 2/4] lib/irq_poll: add timer driven interrupt polling
Message-ID: <axc_Rj44jI-dHpUH@kbusch-mbp>
References: <20261207215220.2842115-1-kbusch@meta.com>
 <20261207215220.2842115-3-kbusch@meta.com>
 <sashiko-outbox-255301@kernel.org>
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
In-Reply-To: <sashiko-outbox-255301@kernel.org>

On Mon, Dec 07, 2026 at 10:35:00PM +0000, sashiko-bot@kernel.org wrote:
> > +void irq_poll_timer_start(struct irq_poll_timer *ipt, u32 period_ns)
> > +{
> > +	if (test_and_set_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags))
> > +		return;
> > +	ipt->period_ns = period_ns;
> > +	disable_irq_noflush(ipt->irq);
> 
> [Severity: High]
> Should this call disable_irq_nosync() instead of disable_irq_noflush()?
> disable_irq_noflush() does not exist in the tree, which breaks builds
> whenever CONFIG_IRQ_POLL is enabled.

The build failure is a false positive: disable_irq_noflush() comes from
the tip tree's irq/msi branch, which this series depends on. I listed
those commits as prerequisite-patch-id's in the cover letter, but that
may not be the best way to communicate it.

I think we need a formal way to tell you which branch a series applies
to. Is there a trailer or convention you'd like submitters to use?
