Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578213;
	b=v4gT3Qh/C6UVfn29a69MqHsycyjzRpsCvvEKDhO+jT37QoXsVZamUTStwV9BJ+epjeMk
	 l0VQHZz/+KluEkbW3oqdPzK0HCMtEyDjWr1XsvwZzXp52L0VwkmoxGKFUar+0vqQpe0XK
	 DH/zlcj0AEjatHPwYSWNV3gZL492iD1s+vKWbJA5dMEqgThYmkK/FnBnDUBWwtYR8xyf3
	 IYTbEYdJ1Uf36wi6TvivPwD7Hxggu+OixO60wJH2sH3wOE6YkaEkpJz2rNBX6xfjYoK2E
	 T97qq2YC4Mk2Do3v7xCO8UUpT6f33WKSVOO2108br8idFnt/vfj2a74lBFxuyGgEpFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578213;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OVCBEUgJfyvk6nmoTpO9psOYl6wlUVyp3hNk1dNZKqM=;
	b=1mRXSIDrIN/TLrpOdxTVLU2OjY5q/bRlWZ/Qr8b64YZlAKxsxLl4kGgCrXau+pmyc8V8
	 vydkEf3G53tjnJLie61aM4KajBy9+j+kKsCF47Hf5qRBZto9na6IfDMPOmeHrEDGwlMr6
	 3jXf/jiCg9T3X2wdz2QSnhKMM3w7OF+ToRIex3KM3LA1rGZPCSRQ9Gpudpd4s7Ixry+mF
	 N+j3fqnm8PZczBUnyPCK5hwBwEuvY1aU2MBGkXqPfMdUDPA5go59+2GsqY7GMWCicZKoi
	 gFiE6IXAWrgKT5p0c4FVJzdpAchSiMvhZmzCQ4nLMCCxeOeXNTAqTnGZUxD9+KDZnMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=teVteHrE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406BA606A322
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 17:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=teVteHrE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3A71F0092B;
	Sun,  6 Dec 2026 17:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796578212;
	bh=OVCBEUgJfyvk6nmoTpO9psOYl6wlUVyp3hNk1dNZKqM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=teVteHrEaJ2tBrFeNlFQQRfQi51mfexa2ltx9TjuOqp+j7gBtsdgibUtxkeAMji00
	 4yBqETZwuLmAYSO/usE6/ZVkrUTyRl2S4x+nH98FFJ0sz9ywsEykgdVMZgvdr1zbiK
	 eEFSkL88+PuJrIFAYDh4VsflTjwGG7wRfNbiIZpo=
Date: Sun, 6 Dec 2026 09:30:11 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Miaohe
 Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org, Huacai Chen <chenhuacai@kernel.org>
Subject: Re: [PATCH v2 2/3] mm/vmemmap-optimization: track optimization
 state in shared vmemmap pages
Message-Id: <20261206093011.44538dcacf32b99293eb6630@linux-foundation.org>
In-Reply-To: <15E72DA7-F9BB-4A23-BB73-C8E4D799AB43@linux.dev>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
	<20261206081324.8274-3-songmuchun@bytedance.com>
	<sashiko-outbox-252287@kernel.org>
	<15E72DA7-F9BB-4A23-BB73-C8E4D799AB43@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 6 Dec 2026 17:17:09 +0800 Muchun Song <muchun.song@linux.dev> wrote:

> > [Severity: Low]
> > Should PAGEFLAG() be avoided here so folio_test_vmemmap_optimized(),
> > folio_set_vmemmap_optimized(), and folio_clear_vmemmap_optimized() are not
> > exposed?
> 
> I had considered this as well. Initially, I looked for a macro that could define
> only the page helpers, but all the available macros also generate folio helpers,
> so I ended up using PAGEFLAG(). Nevertheless, I agree that PAGEFLAG() should be
> avoided here to prevent the automatically generated folio_* helpers from being
> misused in the future. I will replace it with page-only accessors in the next
> revision.

yup, my testing ended up in the same place: for an optimized folio,
folio_vmemmap_optimized() returned 1 and the generated
folio_test_vmemmap_optimized() returned 0.

Otherwise v2 tested OK here.  HugeTLB boot, mapping, pool growth and
shrink, demotion, vmemmap restoration (also with injected allocation
failures), memory-failure and the deferred free path all passed with
and without the series.
