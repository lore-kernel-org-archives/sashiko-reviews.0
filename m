Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.21.217.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376483;
	b=Oodb5+K59UCaDhncKdSfmJRJVMP/4BUzkagLX+bHfgqHzG0Ra9qtgoBXTR0vEhIgi9mb
	 pub1FwSPNn4uwiFhNcp/hJ5GntLpzPAWdwMxNDwfYHoVYDbYtkISs8FtAe9Fd/O8sbY+Q
	 GbjTiVw89OAsilGSIRkAemsDHxWtju1/0m3C3/sfvZfzmw6AN6atd69OFT61K2pTjmIie
	 YVdwPOHK+4f/jdN1o3x9hX2c2XwvrFtQ58JeP4AJ9FZ4OyUpBOpyMUAvqO7ZaUtaiI8EE
	 s6csQo19qkkjyc6+GHUoIf7cwBxPpNbj1UCu8EXzM3R3QgLNe9utiZXlLMutd8fl5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376483;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Sender;
	bh=dZasEoHayMRyCBZYcC9yY6llyxVT64QwjDFobgor810=;
	b=x44XbhuZEL9HEvjWTekOi9SBkUBW1WEoJRbLMBcvdK5bXjQxBONWODq0UAMP7OTT553v
	 3qe/7t4J6iirqBDyFi4yHphuwQ64j/OOmjXqzBDy3TBMBqQy+r0jSQtkq1u8/IYFmMK/G
	 Ui96436hUHY23LD9Fvp45dqy5DZ0hxn+VZZ/lQnbx9clC411RXGjaQg7T8o5alj07D0FS
	 I3zvFsKM1TdulVPcruSj0zfMGQ7c5HQ/8YpqnfywFPorTPL8UyhgwZ643OIrJqhZIK0ST
	 fSQ5zmRDXMR39w29nlwXBMkDsOPq8zqJj/uD0HB1Noq2O4HStw0o3de7uPyiBp9NQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hosting.lv;
	spf=fail smtp.mailfrom=mail.hosting.lv;
	dkim=pass header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=A03qzCfb;
	arc=none smtp.remote-ip=213.21.217.86
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93072606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 13:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93072606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hosting.lv
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=mail.hosting.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=A03qzCfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv;
	 s=mail; h=Sender:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=dZasEoHayMRyCBZYcC9yY6llyxVT64QwjDFobgor810=; b=A03qzCfb9DiZan5NyeyVqhGjeW
	ve5wvmGXhBT3JFh4dp06GpI3Penw+30RmSWi4sZiw38lbpAQAbOrS84kKnpB4s91rHJDCdskyKKuM
	mYPiHQbKZUBCoDrcbZFaQFKTOlfY6mTfq/Rt7zyKyWwQOwRsip53VHkQ5Tyv6mmW/IIc=;
Received: from arkadi by mail.hosting.lv with local id 1xhnrd-0008d2-PQ; Sun, 27 Dec 2026 15:00:41 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: sashiko-bot@kernel.org
Cc: arkadi@hosting.lv,
	dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] drm/ttm: flush highmem pages before write-combined or uncached use
Date: Sun, 27 Dec 2026 15:00:42 +0200
Message-ID: <20261227130042.1395991-1-arkadi@hosting.lv>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-289231@kernel.org>
References: <sashiko-outbox-289231@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Sender: User Arkadi <arkadi@mail.hosting.lv>

> Does passing the full tt->pages array to drm_clflush_pages() over-flush
> lowmem pages on CPUs with X86_FEATURE_CLFLUSH?

Yes.  It costs time but is not incorrect.  It is deliberate because of
CPUs without CLFLUSH, where drm_clflush_pages() is a wbinvd, so calling
it once per highmem page or chunk would be much worse.  The wbinvd can
also repeat one already done by cpa_flush() when lowmem pages changed
caching.

> Will calling ttm_pool_flush_highmem() unconditionally here defeat
> write-combined and uncached page pooling for highmem allocations?

Pool hits with highmem pages do pay for a flush now.  Zeroing those pages
through a mapping with the pool's caching attributes could avoid it.  I
would rather do that separately and keep this fix small.

> Can swapin end up flushing the entire buffer twice?

Yes.  The flush in __ttm_pool_alloc() is wasted when swapin follows.  It
could be skipped for TTM_TT_FLAG_SWAPPED.  Swapin is a slow path, so I
would change that only if the maintainers prefer it.
