Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580499;
	b=a9cgMZVhV68AJNBBirmE807Ea3FnKPvd86JxEagiXA1Og6nvlTCmqKm83fTZMSzM+o07
	 fhHwSD/i9Q/QBrYxNW1q2HHfvfPS3/jX5FedPcV3RvWyQAbgPQiyKfk66lQS/s0KOfupV
	 lDmdSL/6Z0HsYQR1JvPynXT7RhcdAAJav39+CXma1yWWUOHZHLRAA4MlhSDZn1sUImV4s
	 TYbsY9S+EsXRZwJ1fuXrDWwbcu2OB8Cb0VrP7FQDPKnWtabLZCUZ7yJYGUDD9SO0zTtA4
	 cqRFq6d5XpEq2TGNjiRIum4tjsF7ac8DNyusDNRx1sJr6rl2snIu/yGeqcyICVkvqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580499;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=JrtIHpPXbTRLPXiQ3RvZe/rwx9fWiQGXaHNIF+6IKMs=;
	b=m8Rl0rWL+iznkOjkpA/U1fq0r9QUVX1ARb5RSA1lrAKBZv+D7NBwYeBafFqmsePdZnaW
	 YjOPhP04P7m1toEGwrDPn3I8VXqIOJDTxAud9op+qSeCiMnydUncq1PL5/1raOQX6DLXa
	 UYsjHkkrQtbJSIWZjCogcuzrlbv9nv4MBkjhHJNu4Ra5dKP+jTapFUFC3zbiFi70b2vzv
	 2t1mtov7lBrmVHsZ5PUNIcNJFuNeX+VYAB67zC1t+b7g7NZHVpSzGtKwD9VNmG3ffYFdi
	 jpEO9lkJHur1aemzCLlWgSS8+ZlUdWAzKCRnf5n6DuEmRY9kn/jMB4Z4VRytLSfd21Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="Z/njIkjj";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176BD606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 07:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z/njIkjj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=JrtIHpPXbTRLPXiQ3RvZe/rwx9fWiQGXaHNIF+6IKMs=; b=Z/njIkjjWZb23C7/okcIsGYBmt
	frn+VMB02hvTivnKQFtkjJl2E1m6H3WIcSvi3RtApVDgFz6bIGKrrn3Zgn60Hy8mjSH4m9L68/6s/
	hlxW/T4KdTHkyk1wl9H56ippMxNeXN1ecBtyM0M4MWgZOZXrEArDTPGfhH1JAlKUw+kDAVSnhilOv
	8tAxriWqJX1H2I8OnwN1He9vZslIXqF6rtJX7d29QlB3M79xPY5rGUY8nnAOv23lbB/ZIMgNKRr/a
	i0c8Fg5FHHGdic+2YOSI+4AYUmfLJBh3kl8l4gMClf3qmqZ7gIMZuXG2eOYiYlKD/iIhGPLwoBzzw
	z45feFeA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSno-00000001Vd3-1DAF;
	Fri, 18 Dec 2026 07:54:56 +0000
Date: Thu, 17 Dec 2026 23:54:56 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org
Subject: Re: [PATCH v4 3/3] nvmet-rdma: handle commands of established queue
 outside the CM handler
Message-ID: <ayTm0IFBDYF0m1Up@infradead.org>
References: <20261216022639.1927754-1-shinichiro.kawasaki@wdc.com>
 <20261216022639.1927754-4-shinichiro.kawasaki@wdc.com>
 <sashiko-outbox-271896@kernel.org>
 <ayISQB_nkmoNkgNa@shinmob>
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
In-Reply-To: <ayISQB_nkmoNkgNa@shinmob>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 16, 2026 at 01:55:55PM +0900, Shin'ichiro Kawasaki wrote:
> I think the change below will make the suggested improvement [*]. I confirmed
> that this change does not re-introduce the deadlock or the lockdep WARN that
> this patch addresses.
> 
> Said that, I'm not sure if the change should be folded-in. It adds another
> branch, and its performance gain does not look big enough: it is only for queue
> connections. Unless experts recommend it, I would like to keep this patch in the
> current form.

I'd prefer to take this change.  Queue establishment isn't exactly a a
fast path, so we might as well get this 110% correct.

