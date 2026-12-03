Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337167;
	b=W/0+d4MWTVgSc37ztZ6XBx4ytzpMqYsBnNxjn8eEaYEp5Ak7ykCm19yuTmzhZ9R8p4B4
	 VXifBN1YI4XMJFUi2EuC1V3+7hZf1hcRx6ptDwdyjSOgyqZ7kGIxEe0SFvwtRhSyZkoCB
	 7GY0GCHd+O2LUWger9hLjD/Ug0n3D6hq3NqzkgKBIonDqCChTWkIRhyLTTBt8/CM9OJ6W
	 m1J20diSiCTEb9BsElPNLB5FFHQ/Dtss1k+GoNg2O6LIjCy9oWI4mMKkO3//ZyzjyDw/e
	 sqSlS8IAv+awsrF6PqN8k0HtAivJMaxD2vMhhf0TKFkRkk+8VxWj2jhaAeqjw+x8+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337167;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oPEEO2SMmxgc4ejiQS6wgqo/fKd1s5wCsl1sa0A8kio=;
	b=wP7FlxpZNT+/sYluodCki9CyxNgc5K9cFs4721Fy30Xc8wHX89dX2wWFfBX2OTJSF6W3
	 5mTgjkSiXxzWBLbOStTG27PGBrH7XGiHMqZ4PNZPRz/QLKLz56zw9S9njiKhTcHre/sFF
	 6g7JDrH5ymxJQ3/I7O93iduDmbFOnsR3sW0H0PWsSv9X62QdE4QrrxnpgVTVqkpTmHmcy
	 V7RC5wQJKlwtQy0mQECjT3YKWyf8Nxw9ynm9E3tp54obVe2m3DFEswOdJAYtjdNjtPhlK
	 4q8g5ahBmcEgOFCeMh1nj/BgcQvCZpKnaJ8krv2F7vv1BIkiyZgkY2UcwtcXvfejxQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApDuXruU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAF5606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 22:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApDuXruU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8DB01F0092B;
	Thu,  3 Dec 2026 22:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796337167;
	bh=oPEEO2SMmxgc4ejiQS6wgqo/fKd1s5wCsl1sa0A8kio=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ApDuXruUVkBFaar1yhR/4PRP2r8Ens1cScxWgLZqobDwanrhzH21HgUzwBqrTwPiD
	 KMnW+zNWVHCdaYFL0P2IxL3aIL1FxCd8/xTr8ZuOextf/CvDgM57O0tkYKhofYS5Wk
	 6c4hq+z7Es1akfJp5hcocjYEX0g0CR4Cd8HoGh47bUggJD3bqA/fxhsHshkYMks84v
	 Mqs+4nyd6/mZ9ePEHWWY0+mv6C8xrec+NpTjiF5SKOKc1HreykUam460oF5XZSr2vB
	 fpuygN6jWBKCPqMFa8xjpbCONiE+iOuCn5QUkYPzrElf1s1SBV711qQkv75wVNwHt9
	 uK3nDhyLC3FDw==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id EB36C198003A;
	Thu,  3 Dec 2026 17:32:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 17:32:43 -0500
X-ME-Sender: <xms:Bu4RayVPn_H3mJj1lrZxOlaORRYjMZUUZlFRkcUEQSZJCQI0TXOCNw>
    <xme:Bu4Ra9ABfWDzIrsdrmjBu49_uaDJ9_Ud_0nRXbtgiUJwprZJhrJAuXBenLYRbflj9
    08FfEoNuXUXyNYlCGReApgwTC03id_5VB5S1KmV7dsCsRp1Nnd-nzY3>
X-ME-Received: <xmr:Bu4Ra9gsB3DqnvjQKlwgAXmn9qWdHfLw1BRsX_h8wDUMo8T53XnLPki3BxQ>
X-ME-Proxy-Cause: dmFkZTGqLs8mAEv0xxh1mx8rgqxF7XxYxBEDrAei/x5K+DoyDTCXl2LazGw/aE0cZIBDxh
    igD57H/rcwQ66cRjkrVB9Tq3jOZSjjvYR4TTEDE6BP1v+LWGOL2H8HkIZLZWrhOeFxt2ia
    mDjO8u6NntnlKGza7Ku5GwCFK5bfm+qoO3ijaCCIE51A4Y6yIofGlkz7nZOVq7Z1wX+YgT
    Y1ZpfI2fq0IUx/NdIoAcbTaZWeSm2qAzZ0crcsAH+fVhQrbYfNhPWbQ/04rxPcO70S2xLj
    8Lqt12dg2PxfcCT8A3PKCaAzNzeQSOMbIBVOflMwsrma2kfDTHQVs3ONpbu84degiYhpGC
    1LTISGxer1z18+j6KYJ0poWJA2NnDw4osTAS1TwBFsYzWz73DGJiO8s8qAgKcr1e6w58do
    YVvXLTHcA8lYTRKZUMsveCltbWoDKDX43TGszXWJCQLhm59+p+cbSvNi+gZh3CUP6zh9wx
    mBFG2D7SAmbbMgVRWbEq2rJtgt15to9USHcpx80toGdXFFmtLmw0ABxkFU+ve8tGjSMEBd
    GZ0j0xzsLSdKzk71d9qWWdCUL69PWev6+AalZ3svycL/y2bwj/05jvQt8bbbZkgzvI7w8F
    t93QhoOTJJa0cESm5CydllK/zVsZ80wX+cOoVihRY7sa/kpObJN+dpHUKusw
X-ME-Proxy: <xmx:Bu4Ra87csn5iW-rfefKxnJRj_Tj9wxp_7cFi-LukAmXhByoarv3Fjg>
    <xmx:Bu4Ra_8zVfh_jnRypbRB1aLyewWc2g25V6icUMDL8w3GGZBW_zbHFA>
    <xmx:Bu4Ra7_ysySCw31d6MGC2VAUkG4koM4aHKrFB0RdeGd1kjEycBImbw>
    <xmx:Bu4Ra16o-DCMrKxNNSmb25LWjafvVcubjp_C-qeUUnFhKtrvC4MwMg>
    <xmx:Bu4Ra_UIOi6lqc3jUKov5_H8DiGF7azP28HXbCB1EJ4tFfrhi5Inl5FD>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 17:32:36 -0500 (EST)
Date: Thu, 3 Dec 2026 14:32:35 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Dev Jain <dev.jain@arm.com>, Usama Arif <usama.arif@linux.dev>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v3 2/3] mm: page_alloc: make the high-order watermark
 check honour ALLOC_NOFRAGMENT
Message-ID: <axHtJTlj0WDyXYf_@shutemov.name>
References: <20261116125103.2894162-1-kas@kernel.org>
 <20261116125103.2894162-3-kas@kernel.org>
 <sashiko-outbox-218808@kernel.org>
 <av8GvDahjRIKXUIa@shutemov.name>
 <awh3A3CIwxL5v-1K@thinkstation>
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
In-Reply-To: <awh3A3CIwxL5v-1K@thinkstation>

On Thu, Nov 26, 2026 at 06:39:42PM +0000, Harry Yoo wrote:
> On Thu, Nov 19, 2026 at 02:25:10PM +0000, Kiryl Shutsemau (Meta) wrote:
> > On Tue, Nov 17, 2026 at 12:51:34PM +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Medium] mm: page_alloc: should_reclaim_retry() counts unusable
> > >   migratetype pages
> > 
> > Not a regression. should_reclaim_retry() never filtered by migratetype.
> 
> ... actually I had the same question as Sashiko. It's not a regression
> introduced by this patch, but we might still need to fix it?
> 
> Looking at the hunk I was going to ask "what guarantees that
> should_reclaim_retry() doesn't keep returning true when it should not",
> otherwise seems like a similiar issue fixed by commit 4cd78a2dcfb ("mm:
> page_alloc: make defrag_mode retries follow the promoted order")?

It keeps returning true only while reclaim frees something, as for any
non-costly request.

At order 1-3 that is real progress: reclaim backs off for
compaction_ready() only above PAGE_ALLOC_COSTLY_ORDER, and that back-off
is what reported progress with nothing freed before 4cd78a2dcfb. These
requests are movable, so what reclaim frees is in blocks they can use.

What they miss is compaction priority escalation: should_compact_retry()
is not reached while should_reclaim_retry() says yes. That is the same
without defrag_mode.

Filtering by migratetype there would make them fall back while reclaim
still makes progress. defrag_mode is meant to run reclaim and compaction
in full before falling back, and to fall back only to avoid OOM.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
