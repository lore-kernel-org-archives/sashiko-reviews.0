Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350409;
	b=N6Q4EBDvC/QVC/9VGOLhHZMZeWUelrUQsisf5an/MNGHTKxQtwNXVJsxMkqkbJeGO8U0
	 75HByXMNWKJXeJZ25mNp44Lp1jacr/3C11PthWLoD8rqMTomjjBUO8N6VlSfgiyF1mJi9
	 D9vo7b0DnMu06bX/H/w5Rs173ELBkHoLrhyV+ol9H4Gl2JK/EejBn5mbV7BNiDm/rOETM
	 rZJi9fUmtFNETFuoRK92rn4V0d0OYmYcMFDGPmfAzPZ2bdZP4sfjt5tXYGwRHkkFhkBED
	 vg+wnDwLgIrZAFvEMDenLciir5a74xc61hcR+bFYTPK8DaPeMUaTS4Q1eqgTGi1GdNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350409;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LWHFbyPX8WdhXL5HqFy7LiIxNiBUvHdFIvjD7D08IOk=;
	b=hhGonbO+202UX+XVhRThuN4xaMUesaqI5pu8kizBkKY1u27852/jUx3O7vBZfHjn1CPU
	 5Ux/BejuOe/twY2kyNg3xY2J7gEE7noxD1JhsOI/dR+gOlhyBuOpA/oMWUneNVDFJumnM
	 7G/41TOtjwjKDhdfsipLadjX6Y9i6igorKB3iejyAFtphnzj66iXv6/2xJvQVfBQ88z+j
	 aLp0YNO5Wx9TozPmqS9SXy38k2w4Xs1K/w7OEW9LnzdjjHIqXVXcvTE/W+XIHUiYd3gXE
	 oS0c5iNawBXq/vHJM+WBOc67OaN1fae5xMnAK9Kngumk1Z813FhuFhAhfWrH+44AoUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6GroxeB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8723606A699
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6GroxeB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F111F01807;
	Tue, 15 Dec 2026 16:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350408;
	bh=LWHFbyPX8WdhXL5HqFy7LiIxNiBUvHdFIvjD7D08IOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l6GroxeB41f5mRrOEG4ESOXdxNZLpCactA1fNcHKM87KDAmFU9zj4uK71R0PwOSYg
	 11sRqzlDv6q3B9N+Hmi1RVc+lWkml5nFJxySMnNRGSY+THJuEeFHdJW6GajqjqDz/0
	 E8aS9XxScFs5na2Ln0gS4M5pYROUoE0+Ya0rSEWvsxbDnhdXGTgouv40MZAlXX+0QY
	 uOSkLd8CzpmvWg/8J3rrOdWVKDADEkX0sToNpmmikGz4ThYIflWy+MQtLKB/scfhwa
	 77OfrmjbIjUoDhnNdkMLjR1C/vJuU1F6jcWOmC1i3db8M0s/m9kSqWqmnjvLU+VEUY
	 se8JtBfL69CVw==
Date: Tue, 15 Dec 2026 08:00:06 -0800
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH 01/11] block: stop integrity walks at the end of the
 payload
Message-ID: <ayFkBs9ByWbVkROH@kbusch-mbp>
References: <20261214175152.2978421-1-kbusch@meta.com>
 <20261214175152.2978421-2-kbusch@meta.com>
 <sashiko-outbox-269255@kernel.org>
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
In-Reply-To: <sashiko-outbox-269255@kernel.org>

On Mon, Dec 14, 2026 at 06:34:37PM +0000, sashiko-bot@kernel.org wrote:
> > Passthrough attaches the integrity payload to the first bio only, but
> > counting the integrity segments and mapping them for DMA walk the whole
> > bio chain and would dereference a NULL payload on a second bio. Current
> > drivers can't build such a request, since it would exceed the segment
> > limits currently used, but stop the walks at the first bio without a
> > payload anyway.
> 
> [Severity: Low]
> Is it accurate that current drivers cannot build a multi-bio passthrough
> request with integrity metadata?
> 
> In nvme_map_user_request(), blk_rq_map_user_iov() maps the user data before
> blk_rq_integrity_map_user() attaches metadata.  When a user buffer spans a
> normal RAM page and a ZONE_DEVICE page, iov_iter_extract_bvecs() stops at
> !zone_device_pages_have_same_pgmap() after the first page.
> 
> blk_rq_map_user_iov() then allocates a second bio and appends it via
> blk_rq_append_bio() -> ll_back_merge_fn(), well within NVMe segment
> limits.  blk_rq_integrity_map_user() attaches bi_integrity only to rq->bio
> and calls blk_rq_count_integrity_sg(), hitting a NULL pointer dereference.
> 
> Describing a reachable NULL pointer dereference fix as unreachable could
> cause stable backport triage to skip it.

Hey, you're right! I wrote a reproducer, and yes, it's definitely
possible to hit the NULL. User space would have to supply a very unusual
vector, but nothing stops you from doing that. I'll send a blktests
patch for it, and rewrite this commit message for stable.
