Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636603;
	b=BhjR8v3YPnNTvqSXB0Y3ItBzs6USVferopeMJDtja6tPWBkYcAEdUAEStAyikd8+8vbd
	 UHfYio1n/DjIsrztU9g9KriX5pzHn6IU/mRj8PDWa5GMSTwbLXGvqI8IxvyRUqnxzVSd4
	 HgnZ8BTKpQSw9Xs7cDwpPhhmu8uq/yeCCRutX7Zi48k+BfFk8moVrDZ+PrCB294rcRP5+
	 R3jl2yKDp8Ks7Ca6K4AbCkHB041gqBmmZvLODTlQTF5rVFw/EBazPZeT6FsqmGFMWo+4G
	 AU3Gt9sQDFI6dT+muKkWSO+g8Xp3288voA2hvHj96W+QAfOYqx/Lmw7VvX4g9odTVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636603;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qQmphiXxR+zyHmoGutq7XAek27j/cPfRk3X1SiBed3o=;
	b=zyjViMfCVK8/h/SVq9Q70BadkHfH7YYwx68gIbE2JgFevBAorsjKVa/LT6Pvwoo9ehgf
	 88e/4aIF/ZAK8fVod3NZgZgSZT5drChVGIh8aoP9NTy3eYhwIVNetTmsG2nQUe/jSfIaS
	 L0NYBkvzp03y8Vdbgt4L+7AYiPjKXHshXWWx3oTOqHdLHuxxCtzBj9EeJ4XVLD3B0XfTi
	 d96wPxSs75xdySUZ3lIAbliqjS8HjtykHizKK0ex5AYYLgra7yqcYBu2quFu4a2Zrm8y+
	 IhvWodvix/XQnWH2A1/XSYMQqk1iA9csUhUYvT9lm52EWqDFkvDmE4aR6UAccSupNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiP5Sx0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1ACC606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 23:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiP5Sx0+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8CC1F000DA;
	Fri, 18 Dec 2026 23:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636603;
	bh=qQmphiXxR+zyHmoGutq7XAek27j/cPfRk3X1SiBed3o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YiP5Sx0+78Vn40yrPBP/YTWGrgEuWrkSauGrZ7Ctuu78CPhhtHTQ50w6eMY4Qp35N
	 sGajPf5k6NCLC3r02R/KBhEUkOsH7S0LjOeqpocF9H4icMs+BBT0IoqYBOe47NT0vQ
	 06alX8qXSIYxBGIYD+biDfFtAQc6cly9gOzeuofcp4WU2T/lOD123T34O22rwOkY5Q
	 MsBnXta1E7vl8Z+YeKkb4FPNpP9uXMCEpUxhqQ5J7muD4epyS3y9HqHZYCvp5H1Sg/
	 Qw1TztZ4E4HrYXZUjRDZZvFQSx8lcnYzcD8YpkR1jqHdOafLKnCW8jFxnOazFq7ogI
	 kPqOAzeC160LA==
Date: Fri, 18 Dec 2026 16:30:01 -0700
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH v2 04/11] block: split bios to the integrity segment limit
Message-ID: <ayXB-W6RC2ILUdYN@kbusch-mbp>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-5-kbusch@meta.com>
 <sashiko-outbox-275738@kernel.org>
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
In-Reply-To: <sashiko-outbox-275738@kernel.org>

> > +	if (segs <= max_segs)
> > +		return UINT_MAX;
> > +	return min_t(u64, (u64)(bytes / bi->metadata_size) << bi->interval_exp,
> > +		     UINT_MAX);
> > +}
> 
> [Severity: Medium]
> Can rounding bytes down by bi->metadata_size here cause a torn I/O when a
> segment boundary falls mid-tuple?

Segment boundaries are powers of two, so this needs a metadata size that
isn't one. I don't think we can accomodate one that isn't for a lot
reasons.

> bip_count_segs() splits multi-page integrity bio_vecs at seg_boundary_mask
> and max_segment_size boundaries, which bvec_from_pages() and
> bio_integrity_alloc_buf() do not enforce.  On a queue such as ublk configured
> with max_integrity_segments = 1, seg_boundary_mask = PAGE_SIZE - 1, and
> metadata_size = 24, a multi-page metadata buffer splits at the first page
> boundary: the first pass rounds 4096 down to 4080 bytes (170 sectors) and
> bio_submit_split() submits that prefix to hardware.

That I/O can't be done correctly at all. In this example the tuple at
4080 spans the page boundary, so it needs two segments no matter where
we split, and the queue only allows one.

Before this series the request went out anyway, over the driver's
limit: drivers mapping through blk_rq_map_integrity_sg() hit its
BUG_ON, and nvme-pci mapped only the first vector, so the device
transferred metadata past the end of it. Failing the bio instead
leaves the range undefined, like any multi-bio write that errors
partway.
