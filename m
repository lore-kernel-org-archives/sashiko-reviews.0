Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.21.217.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374623;
	b=ZOdR3Ebt77DKCXh852D1ybwUKQFE5sGEGZBV/YblBtYbFnvMsWvLUh7Sz/4Y/HhwqrSL
	 Yl+nkzKG3ceO4EvtCGIqg9/QbLAnP3CsNyMzE6iLTIs3CA7Nha/gR17IJUBLWzMMUaZ0S
	 q8LrZfS94ovKAkLYkQNC19rwtbz/dvhP0NTJGsqcf8x/ro6DJMuGo5+kodYYxC/ZzTQx6
	 NX5n5J6WCfELO6oSUeToEJBfErX1PB6zx9Dht5jSwUUDex62ZSpYyH5nxuZbaCt6TyoH3
	 3of4jjTA12MB2BAvlyHWl3jDVwQ3Lm02T+fCokzx9tDthttzVj0dkm4L2Cp+gv6vzQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374623;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Sender;
	bh=2Onhq/JrbUP4KML+t6EW9NfCMn4a5k7shUyBhBfBeF0=;
	b=Ia13shPnW08ZJU9hVHoS7ycvPCQBBjJ4FLml7+c8Zk6VGIhvQANm5FZ9bsq8LzZpQn/W
	 0nbgf2ZAmSLH+50YBH9zTXxxnVSFwtNQn04jrjMpvxFG9ij9j6uULvAa6cph+kBq0JMqD
	 9L7iL+5sR0I5q9BerZvfhSgQ73wtVxzewPVntxDPzLx/kxslRXt+LkR13JFcmAQO0hlsf
	 /oxgxAQDP2/Yvlgks0u6utKfcs/xFml51UfCrKkGKDdfz7BAT2USxxQ2Sd0Z0c9+LERyW
	 RnMn4WK+sMa0wktK5OANdYulS50z9Ax48rii90XKi4jRYKghzG+S4/9NFpuitpw45Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hosting.lv;
	spf=fail smtp.mailfrom=mail.hosting.lv;
	dkim=pass header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=gh4UyU5S;
	arc=none smtp.remote-ip=213.21.217.86
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0B7606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 12:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hosting.lv
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=mail.hosting.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=gh4UyU5S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv;
	 s=mail; h=Sender:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2Onhq/JrbUP4KML+t6EW9NfCMn4a5k7shUyBhBfBeF0=; b=gh4UyU5SYN1kzvuQdReo+zmkZE
	BWlAotLix80ioNkjzf4RDMsMyQqqpgsxqh5aLwCOK87y8jj7dRCfLgJ/9yZNrKegztGjMQTorTRau
	TCMAxDQvH0Ew+VyEXOlT/d2fsfDzPyStBmFbyKaSe4XWjIpM0GP0graUkL/t7NIgvOgA=;
Received: from arkadi by mail.hosting.lv with local id 1xhnO3-0008FW-AK; Sun, 27 Dec 2026 14:30:07 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: sashiko-bot@kernel.org
Cc: arkadi@hosting.lv,
	dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/ttm: flush highmem pages before write-combined or uncached use
Date: Sun, 27 Dec 2026 14:30:07 +0200
Message-ID: <20261227123007.1384645-1-arkadi@hosting.lv>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-288410@kernel.org>
References: <sashiko-outbox-288410@kernel.org>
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

> Does flushing inside __ttm_pool_alloc() miss highmem pages that
> ttm_tt_swapin() re-dirties right afterward?

Yes.  ttm_tt_swapin() runs after the flush and copies through a cached
kmap.  I reproduced it on a Radeon 9600: with v1 about 21% of the words
were read wrong after swapin.  Fixed in v2, which is clean in the same
test.

> Should ttm_pool_restore_and_alloc() also call ttm_pool_flush_highmem() on
> its resumed completion path?

Yes, also fixed in v2.

> On non-CLFLUSH x86 CPUs, does flushing here on every allocation defeat
> WC/UC page pooling and duplicate cpa_flush_all()?

The flush is needed for pooled pages too, as ttm_pool_type_give() clears
highmem pages through a cached mapping.  Avoiding the cost can be done
separately.

> does passing the full tt->pages array to drm_clflush_pages() flush every
> lowmem page in the buffer unnecessarily?

It does.  It is harmless, and flushing page by page would be much worse
without CLFLUSH, where each call is a wbinvd.

v2: https://lore.kernel.org/all/20261226201247.1225231-1-arkadi@hosting.lv/
