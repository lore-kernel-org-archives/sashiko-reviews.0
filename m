Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775637;
	b=cvS35XqFYBy+sCZArZ19MDbdKlECx7a/UXj6H40OIg6usq1FTVuU7MkLvJM04BoetgfA
	 FwMF4oF9KW0q/bIuJHD49T8Lzn6ZvaoFBb7gPYLveutCJxAN8bEhFBMJhtSOGPeSZMLcO
	 W6pnc+ucyoBqY9qxsfttltHhZUlUXUJ+0QJNwdp2+/nSJzF5YpP3El8Q/ihPIFExHZ/1h
	 20daTG8YpMj3dRbbaoDwd4oZyjSCNH6DJX/hESQjhdbABwlW2qrKfBRAaj6rrPIa4zawf
	 8qmAwxXYbtfUfcfF1rEiSCatDtF3IHeVzHIo8+H0xYMvljiudM7MZ0PEJW6HkA9ZPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775637;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hsrxo0Bp0Q05N0HMwCXZjHtrE3xoob6GODrfEBiQW/o=;
	b=o5sAXTol/JhqrKcSlpACZi8I7fea7rarxQwc2Fd36AwO+Q2EvrPnJaRceNH8/T4otOEk
	 mASXAuhrKZHXYKaHSxjQ8YRsvfyc2v3b5dNfK9JgXg8EoRL2Is4HCTTMAFp4/pDlG6Edy
	 oWUjBx0yKf9qSjoA6H1Ur5/cU48W/fu81g+KDauIOJoVNqxy4tL82VF1rYxPqt08/ZdKq
	 D6rP09r/BXHkKmO7ut1ioJSZZadZ0vkzkV2e766abLoX5Nj2RJZlOlZk9cmA1dZn8a2CX
	 WEAYf4a33AtFe2ahm/QSLHsxen7Vo4iMVdMF2wlM+h+J/Qu+R6KXAQbnhId3EyAy0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVzJYutf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180B6606A333
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 00:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVzJYutf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9871F00A15;
	Wed,  9 Dec 2026 00:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775636;
	bh=hsrxo0Bp0Q05N0HMwCXZjHtrE3xoob6GODrfEBiQW/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QVzJYutfqMXTAzeH1x14f1VpiYQ7oa4MgMRJvvBmqDWibdOksMP1HtPBkPeeSelNB
	 tIABpVHzacNY9dR2LmRtYTLwiiEbmg/ashGxGOYlOLnDOpP6EIkSwdKsOZnLU5GSt5
	 WnLuLZWorAi/a8oeLRXND/0XMWSwB4ZgkaZozPvBPv5pnS2xLp+ORPjIFwCTTPTORW
	 vjSR5v3VLZX7vx6Xa4ROTfUaXS2czY+4aVt5bRrAD4QgMVgAGbge68/jWxLNqsWow5
	 pqxZNjhFvrOR8t0+vcGSduXbNgyDZ5ykDFC7BWT6u4JSbJNb0hBLKS143/1ijweqm2
	 x5ygfLbLdWq1A==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id E3CFC198003A;
	Tue,  8 Dec 2026 19:20:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 19:20:34 -0500
X-ME-Sender: <xms:0J4Yaxj8eCn7D41TXmZ-vgb4vJc4SrCOopU9HFanjM6DAQW6pxhRpg>
    <xme:0J4Yax41JG2AkWUMypV6nDJi1BNhFaGbQmrq3KMufQUmlJV9yQyktLQ3YTICAX532
    M7NiGUBnGTl7HU6t2HlAlw2i8ThOHgVJ5aV0Z-TnVf1vxyaObErjZwY>
X-ME-Received: <xmr:0J4Ya8l43wRK29QKC0RN0T13KiGXZyqqTCDK-Zk4IJd5eYvW9H9VFNpKi0A>
X-ME-Proxy-Cause: dmFkZTFfkZwIue1ui3ncQH8oVquXwOEjDdRVflk8taQI3lKdNHnLKjDywgDJ3TADMy/a/Z
    PtEEvd4kqF1yu6jIrPJG362GSWE6C6E7JSl8UBtD3aEuZrdbKrO0sDG9J2Ew26tVfFYYvK
    ib67dzRlMsgHH1q0HnFOvg1tE8cB83VKLc33lpsqcUy0/gtqB7Bygw/KpQNGtdIo5NV5yv
    X9VwBRso5P7yAfCSRFpxwJATQGZmhsgRC0oe8l/0AbGJqWLOO3jFnPy1RL5H7aYtEbnDkr
    xVrciCzNFkNwAt1SUP5iSbQnVdIwLAFnSLHcSJiYwfsakeRmVBAC9/O7ti+Rt4RY+z9UCF
    UHV/6ZEGJaQ/rl8Nynk7MWD3tIMn0WY85yia3bc37knSni4IQ2fc0sH4hjX8Vtf4PfJveJ
    F+0cuqQw4lNsIELgE80NYlZhCsu8pwWNMJbJGMjX0vn2DwwG8KRESwABsQ0b1N6YVlG7gW
    HhWiFM+0fQqbegfXDb7MfDWY1JEjUkis11Eur8hpGol8N0cRTnTSaoEILiUYCH3t19QFZP
    6tljMd99fHQuQMwEGco466BRcrau1B/FQcaNhJRgcWMKsWHQ1Ml2EvMui+/RQ/MIr3U+g5
    dA9LwPRJs9SZiwZkpcFKh/GIybUzPSW3Lo3EDlFEtT/1GCUBQ190yN7lHn9g
X-ME-Proxy: <xmx:0J4Ya6PtadRUJiVGFyf51cZBs-Uc2GJ1TVSzY6i2ZHu0ejUbt-87Xw>
    <xmx:0J4Ya2pZSoRDNP5o_8hbT7G-WFEhnqdd7yoWG_6Gv4RI2hh6uPbMUw>
    <xmx:0J4Ya7vkEDpb60yaCsCwwj9MaIGwVL0D62QjTCWlJI--MMYH6HCtPw>
    <xmx:0J4Yay6H3_ZmhLhZZxfAgI7Is2ueh3ns-ghx0hndC0Vc4o_6NmQssw>
    <xmx:0J4Ya8SWFj0R4D7-Qyws7CCJX1um9QkgvvqFuP_OqTt9P1cVpxXb1TzN>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:20:31 -0500 (EST)
Date: Tue, 8 Dec 2026 16:20:30 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>, 
	Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/shmem: skip fault-around during hole punch
Message-ID: <axide7USyCbBs4tV@shutemov.name>
References: <20261207230805.3005925-1-kas@kernel.org>
 <sashiko-outbox-257649@kernel.org>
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
In-Reply-To: <sashiko-outbox-257649@kernel.org>

On Tue, Dec 08, 2026 at 11:08:20PM +0000, sashiko-bot@kernel.org wrote:
> Can __shmem_faults_blocked() return a false positive when a sub-page hole
> punch leaves [falloc->start, falloc->next) empty?

Yes. It only costs a skipped fault-around: shmem_fault() finds no hole
and maps the page. The single-page callers are not affected.

David, could you fold the fixup below into the patch?

> Does calling shmem_faults_blocked() in shmem_map_pages() introduce
> inode->i_lock contention on cached read faults during any fallocate()?

shmem_fault() has taken i_lock on every fault during fallocate() since
f00cdc6df7d7 ("shmem: fix faulting into a hole while it's punched"),
against the same truncation batches. Fault-around now does the same,
once per fault-around.

A flag for a punch in progress would take both off i_lock during
preallocation. That is a separate change, but it seems worth doing.

David, do you want that patch now, or should I put it on my backlog?

The fixup:

diff --git a/mm/shmem.c b/mm/shmem.c
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2990,6 +2990,7 @@ static bool __shmem_faults_blocked(struct inode *inode, pgoff_t start,
 
 	lockdep_assert_held(&inode->i_lock);
 	return falloc && falloc->waitq &&
+	       falloc->start < falloc->next &&
 	       end >= falloc->start && start < falloc->next;
 }
 
-- 
  Kiryl Shutsemau / Kirill A. Shutemov
