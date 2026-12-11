Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968974;
	b=4RRMRQMXCO22GmEWLovLVeGpDMTV0Fb9MaoWRtvOHnTioxzhRwQ/tt76Kv/zmSWjKfhX
	 yriYfEEuz3J4MecW8FfW/v9ZQnd239+gg/XzBJoQVeOAWxvKgZn6U6eMiFIX5LUxrJnv4
	 H+ht9bCWt4oOtdCQv9THj5HmSyGnnRrnE/sDBpW2OLv8hYAWbLcRpHRy7HbCozeQ6BVNd
	 VtLJG7TwPKH6DyLuFeWtZZvVrQVTcozeS4dC4HgzPvTnwaJG+SFd4PP31qMu1KRnrl126
	 culAyc6qN4QMy1kS0VGBPGO7mVNvKRlfzBrw1NnQukgcmIulVKt85nYdanEN4luJHGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
	b=jSxqqiC7+MKAViPgAuCNPE4MGmMXXZftuI2n/fTb7rvGwkfLy6JJoHI+/MPd7SnexHcd
	 QO2dx5TjhHZOCnPEkPR+xtqzwERxp/PsKFqAuZ0A3kr0vhzCWeD5gvGEfChddlf4PjRz5
	 aHw5TVU75igQmIItVIY/PooUIGQ1g0/ayL7defBrTPTZ+UAlMjNmOYtHCUV4iG5LYxsnH
	 MX+6vqmkIEK2K3KN159NYGXHCIGc6XrwAwq8JPVco+6NlLfsYQ1NSTqSNeLSmF7oNk/oN
	 tquw+a0O+DYINfQ7s2Z1+SmKK9xGawGTUAR+z3lvs1WDGqWmbUd1iVXg1leGUf0zyyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=osandov.com;
	spf=none smtp.mailfrom=osandov.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eTDgesbZ;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEA0606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 06:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=osandov.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=osandov.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eTDgesbZ
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so48430a91.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 22:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=osandov-com.20260707.gappssmtp.com; s=20260707; t=1796968973; x=1797573773; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
        b=eTDgesbZdLmYOhj7NI+oTpl756fENRLd4tbmUqP+Y/doTKbDWfoe3yxMCUD0Agex8v
         rI6rGvT2/QBhUpBYKJksMIKmvogGq30puKDWlBgloKVxZhmhloosK8YV/P3H34DrZ9Mq
         8ajy8SpDEkyLf4YIu3T6W7SeoBtZ6eXOjeqWhyb+UStOemrkR6I7jPP324VOoSurKHFx
         IXBSebf3t6KU+3aNCVoZJnHhWJn5moPbYt5H3YX2G0mKAf8qUorAatl5poFQNyUHzE7r
         1YUbfwx4WpN7CRhKJUbPvU0a59VR2bElIY2yzUHfxiH4OTibvImv4biW0KLwJ2e9CpKL
         tp+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968973; x=1797573773;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
        b=rbsPYWvliLSf2Uo+NhqQZmFThUFTQLTcwkRfrGbTDLkWzTXA4rDhK14/4RWAAfQZzi
         R6RPnjWN9zITr+vlwxE6eMbkcs4MKSi7E2qtNNKZr5q93xkul9hG35qSmtfHNVIN8L+Q
         W9yTcnfXxuGfJ5qfvEocoQDq2Rj9pAawXkdMyh6709YXVYSrWDX8/lzb5ketRNuY3vIz
         2reIdNJv6ctZxOI8t2zWvjNaJZnGZdXMq3ASfR9hxiqbeVRHC/zXDrTT2tlO3o20Cn2N
         lUjAhxtxS5I58678jzObWU+VWYyayzwHQ8GKzPOmIuxf6WbQ1LxWy6Snc9vneBNQHCTQ
         Zhow==
X-Forwarded-Encrypted: i=1; AL+hErHcwFGBdzuLJtIp9l4yZZWgW5TKFm0VTxOP1pBZbNpO+9HC/6nt/tOP48CG1U3Xc3jANFfomPjeyaBDB2Sm/eg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGHR9HbGd/r4aFtur0T7wamT0WU9NiPDG6qRz7OI0bjTePnM371
	CqmYn2ZROUqpID+RqtTNzUAQC9FwesQlSmAS2i0uMdMf7UfRVTfw7gYIfXE0sCGTaUA=
X-Gm-Gg: AZFdTZfE8Uy92eG9ki00Y4OKdUCAlCN78Vzz9ctiDY0ftRL9C2XDP6d8AgOxcNOEW1D
	ZGJe+e9Gss//rg+jP1kGH/Hyd378DgKyVjyRYgu6ep06ofWbJTyQ7vJzqP50nmwI2L22P+EJ3Xh
	wN2obx1BwZJIobEAgTSx596a9qSBFHSPdm1nirxaZSfj2r0lywtxpTtmP6GwnggGU8VJ9Dbsyc/
	xNos4qG4ROG7kICyNMsiPv5DUJsTR3HOxq2mGVcYs2ZuEAUXrfGQMfTKQ8yqqvBZ10xUfsu5dbb
	sIxXrfBQH1mWbmG1Lctrh15YFE8BjKVpyiXA/TF9ALS0+ww3R6xlQT9OktFYMbQUO6fUVH05aN3
	1vaDPmMRdrlCD5I1V9xXLb9FRmMWL3aZgWTL8q5X7o49DpwEjvX1/vzYUTsd2DdFGWrpkScftCM
	cF4Pu+azwbGtniw+GVZpmC4jumm37Fv8RyyMd64ZHtXKoGFGhr0NyUFVgvjIG0tOeQwfxVUoKFx
	vWGVHiHfREkTu3+kPkn8se+BD1QphiDKrrgP1pINqfun+x+M5s9zZuE31hk8OcygRae3Xp9HYyS
	i9gNz40eXvlO7NLMo3IzHC9kpV8IXCY3wszNOngxaYypOwQiqVYxzXdgmUJzuscwMUKHKP2nKr3
	7GTiqimzrV1A/86BvnyN23O759hLkRzeR6Yz5oT/vVm9+eb1cdVfcyrKSFFAvQw==
X-Received: by 2002:a17:90b:1c02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b8ba9b66b2mr2177250a91.5.1796968973126;
        Thu, 10 Dec 2026 22:02:53 -0800 (PST)
Received: from os-N5J97HY9XQ.tail2dda0.ts.net (c-67-185-21-237.hsd1.wa.comcast.net. [67.185.21.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f04asm1659513a91.12.2026.12.10.22.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:02:52 -0800 (PST)
Date: Thu, 10 Dec 2026 22:02:51 -0800
From: Omar Sandoval <osandov@osandov.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Ackerley Tng <ackerleytng@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zhao Li <enderaoelyther@gmail.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-debuggers@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>,
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
	Usama Arif <usama.arif@linux.dev>, ye.liu@linux.dev,
	Jinmeng Zhou <zhoujinmeng@bytedance.com>
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
Message-ID: <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
 <179687823067.2.17019287329055344427.b4-reply@b4>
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
In-Reply-To: <179687823067.2.17019287329055344427.b4-reply@b4>

On Thu, Dec 10, 2026 at 03:50:30PM +1100, Aveline Noir wrote:
> Hi Vlastimil,
> 
> On Wed, 09 Dec 2026 20:10:28 +0100 Vlastimil Babka (SUSE) wrote:
> 
> > The "below its minimum" part was a kernel bug, not a normal state, right?
> 
> Right.
> 
> > Will it be still useful in practice now that the bug has been fixed?
> 
> I think so. Even when the count is right, it might be still handy to be
> able to tell which file or private mapping is holding the reservation.
> 
> > Which I'd say makes it a better fit for drng contrib directory, as we
> > discussed on v1?
> 
> That's the part I'm still unsure about... If only a handful of HugeTLB
> developers would use it, IMHO maybe it won't be a good fit for drgn too.

The bar for drgn's contrib directory is "it is relevant to drgn" and "it
has a short comment describing what it is, plus the mandatory
copyright/license stuff". So the considerations about how widely
applicable a script is aren't necessary there.

Thanks,
Omar
