Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624663;
	b=cAB1wnXDrrP2TNnzGyAkcjFkYN0CF4ONQIjrwz8h6QNH7A+CkQsEUZB2Fz4uNE3jvUy5
	 itOGBhHhfQTLtFKCc6hb6K9qzDh8CCsujpl+wmJaGj9d6xj/wUfbqj/AlHfuOCKLvkJMp
	 Z9STXymMtqaSnhL+MMhB8wVmjurE0nq4Kt0Jfv2mL/NynnqqFOMbr1cE6405e9kznjdgm
	 Yvgcif6f12mpGQp5IqXxmR0Qlt56RRRlpJqv8N8wBUy3XTdAAEYL4cWuTUXUrhaLQL7W4
	 8USdDJgdGZpjVyUlMBdLrl7vqd89aYjvq2veG/56gOjidIn8l1ox6HepNRSFbGjidlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624663;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YZOWa+Wv+ZtE6BAttC7DSf161jwBh6OsqAXrvHBeLLw=;
	b=rs3/uDL6cUT2Hq09blHatS5rH1GG5q17md/83TRLcf4oXu6fY+5WhDvC269pTWdbIKKc
	 mcL0/0J7ibvKrqSN8FIViSLn9m3fbBrIyFWsJGlSUjpCNLWOo3AohYUCRQui/x+1MhN+g
	 kf3JVvjXc+L7Tx29AZI4a4ErHFezKBt0KBsKLPu+ab9u6MgYMkp6Q3xsqFcvtLekTzawj
	 9MeyAmXtqyynccd5J4zPK6f+yYSQWfAqNtBYd4n6fdetovYgc9+m36F+riSklaKBmME8i
	 l8s2d06q0/xZmBA8eKO6LwTgDacIVmdH8nOuwPXbHFN5YbCzf4fq5+IfaYIxHUgifuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO0huJWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19EE606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 20:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO0huJWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47BC11F000DD;
	Fri, 18 Dec 2026 20:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624663;
	bh=YZOWa+Wv+ZtE6BAttC7DSf161jwBh6OsqAXrvHBeLLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TO0huJWRi1eq9g/Fp8KHO2sZ79IFsfjtCiujBvSvAkztPtrGbU8Ai3B+RjPSHssNj
	 T5d/2EPuonwtYW3HKp0fdoUQykjUrOAM0v4TwnyV59Br+DPRvH2hLRlDjGF2voHrlq
	 64yNeszAhKrY0J5N7NNUapYOUb46NV0cZTs5ft4Ud8r0nq70VWnFcfNdtPHYhjqEb+
	 8npTONQsEX/liFBx6dCH4BMptZPUYs0LSFf3lcv80fAS2fTBqV7IackaAe+AwYmsMH
	 Rh/nzgJz1EzaGLM0gcMnDoxViV16oS66UHf5znX4RvDCADywO2Zy04AM72YRT6Jll/
	 WDsnBcWaBW64Q==
Date: Fri, 18 Dec 2026 13:11:01 -0700
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH v2 06/11] block: remove blk_rq_count_integrity_sg
Message-ID: <ayWTVXLnAnoLlcC7@kbusch-mbp>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-7-kbusch@meta.com>
 <sashiko-outbox-275707@kernel.org>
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
In-Reply-To: <sashiko-outbox-275707@kernel.org>

On Thu, Dec 17, 2026 at 04:55:15PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] block: blk_insert_cloned_request() drops cross-bio integrity
>   coalescing
> --
> 
> commit ee75bdf3d8f22b9d59b9fa1266c902f6ba73528d
> Author: Keith Busch <kbusch@kernel.org>
> 
> block: remove blk_rq_count_integrity_sg
> 
> This commit removes blk_rq_count_integrity_sg() and replaces its callers
> in blk_rq_integrity_map_user() and blk_insert_cloned_request() with a
> per-bio helper, bio_integrity_nr_segs(), backed by bip_count_segs().
> 
> > diff --git a/block/blk-mq.c b/block/blk-mq.c
> > index 51eb684a1d176..1d31b52c21196 100644
> > --- a/block/blk-mq.c
> > +++ b/block/blk-mq.c
> > @@ -3356,9 +3356,12 @@ blk_status_t blk_insert_cloned_request(struct request *rq)
> >  	 */
> >  	if (blk_integrity_rq(rq) && rq->bio) {
> >  		unsigned short max_int_segs = queue_max_integrity_segments(q);
> > +		struct bio *bio;
> >  
> > -		rq->nr_integrity_segments =
> > -			blk_rq_count_integrity_sg(rq->q, rq->bio);
> > +		rq->nr_integrity_segments = 0;
> > +		__rq_for_each_bio(bio, rq)
> > +			rq->nr_integrity_segments +=
> > +				bio_integrity_nr_segs(rq->q, bio);
> 
> [Severity: Medium]
> Does summing bio_integrity_nr_segs() per bio regress multi-bio cloned
> requests by dropping cross-bio integrity coalescing?
> 
> blk_rq_count_integrity_sg() coalesced physically contiguous integrity
> vectors across adjacent bios, whereas summing per bio guarantees
> rq->nr_integrity_segments >= 2 on every multi-bio cloned request even
> when blk_map_iter_next() still merges them into one segment.

Everywhere else sums segment counts per bio: bio and request merges add
each bio's segments without coalescing across bios, same as data
segments since eded341c085b. The clone recount was the only place that
coalesced, so the clone now gets the same treatment as the I/O issued
directly.

> On dm-multipath requests with contiguous integrity buffers across bios
> (such as slices of a split user metadata buffer), inflating the count
> above 1 forces per-I/O allocations on drivers whose fast path checks for
> 1 segment, such as nvme_pci_setup_meta_iter() and scsi_alloc_sgtables().

Per the reasoning in eded341c085b, coalescing adjacent bios' integrity
isn't worth the extra tracking.
