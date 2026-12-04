Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400968;
	b=3MnzE8sKic0kywbOaBQ21/KDFKFeWDmoZup4uCuVwTIyAfULVQGiWAtAtbkWaKPvNrBi
	 vbAznBnyogWMiBTLwt23aYZgupSk1CBgdMhpZ6zlXXhpQ5H2BBtMSo7VoVQsTnUtaF3/k
	 Hi5I5Ox6uyiVeuFckK/Um4w79a8WX8m9ngx9G5CbkQLIko2VVI0a1/eFPINL8pDmN8O8N
	 lFRGWoVRSTrioz84ixXCsRdRlRpqVXOkJ4eZtiW5NTmLHh7Z4SDlOFTW/zhMxehtVWz9Q
	 KYFjQ7zZnKYJLASLIfzU9YXPq0hFzv9kAxpt8HhpKDkxIcouL3dDRmqC1Vh2yFUwO1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kYnwTnzqCNGUpSC93ZsXPiMmrFIXNdLlvNjXB4qV1MM=;
	b=TICLs/LjoP1qVbahZGXEZShudfCUzbZZ8EbTc5Ad+YNcInCz9gHOYcXaz9xBjzM/Ht27
	 xxCGJ2hvDergjXg8FQxfo88D0yq46L0WDj6L/X2Lyp/lEvI6R6j7RNPaoJrsU2+vyyij9
	 M6oSHs81imJwuQUTsyFYBJvO++cjQnSH2SIj/IQkibXTjL6axTgKiZ9grzvQ4PWW9zifM
	 WtMW6YpHza1tx9t9rnqGx3bPJCReUFvv+E/9HF7XU5C9QPRficS6UR8SMMewXt6qSjfw3
	 LUM0kIfGso+/uLYoKEZK0mO5x/jZ1320l56d+HEOtmlfVnK9GnAppRNWoXgd85FFfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNYobYDQ;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181D260A2600
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 181D260A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNYobYDQ
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so579229a91.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 08:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400967; x=1797005767; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kYnwTnzqCNGUpSC93ZsXPiMmrFIXNdLlvNjXB4qV1MM=;
        b=VNYobYDQGeGCTyq+H3n1Sibap+1U8405zg1HonraxdbYBio678HDkakFdj/0twKiqG
         R4q0YoiX7Jsk4MrK0UT/CEcWD8HNaOOH3u7YJiezTwZUi8eueeZHpV9vDrudL8G2Ff6h
         Y+ka3yEp6ffBv3shlTpBqywGuWujgGPLlaJh3Q73aWUPS08IiS4edY2R/wNDKGZF8zlq
         jBBR+HxQNluh2to7zQM92zbEFU2iWZ4eOh3OmoM6U4bbuULlba8jOJAPQvICmJCi9Y4m
         nYbD3IuYn269V5OJsfOFnUK4G2s0B8tymyQBQ0Inm3zV5kO1JfbCx8IX/ESIzoc0nRWl
         yPQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400967; x=1797005767;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYnwTnzqCNGUpSC93ZsXPiMmrFIXNdLlvNjXB4qV1MM=;
        b=sW1TOU98TRbTkqEdthMpngjt56hSY0B+SBQAWwkYzvx+LfMM9n4DBhM3Izr7I48rv+
         mcHJNIrxZ1Vib6lEFm/N1yJbxQa9tJDpBNskec7Y2X4+SHvyTWu5M9JAHqNviprQJXoH
         KAb6662FRs5YPPx1m/C3xABmgSuBtrC063ICi9zQSyCKH8MtgTAeLNgO4wMphNfeQXuW
         VlmcM0Y8pA780o/q9InEdmiA5BpRXsD5E7jOSuIA9+HmuS2ca61kVIEprJwB63ium3n0
         eoQC5HsEL23iLYZyyDrP6Lv0d8H1EwvllCL54at7akdXX1qbAtb83NVF3m/V3lNPx/HJ
         2RUQ==
X-Gm-Message-State: AB4q+uHuv4U8KBOcu7z4fl1L0V1Zo8suR1rqO489cASnVZYQtLPkPcfx
	bZwE5G4NPRfCTrR4G0TNu87atWi+8LhBoxqtdhLoKXVS1uxsgEHH2xoU1BUr/1sXZp8=
X-Gm-Gg: AZFdTZdP6pnRG+7bSovXRMuaWVC9OK3pdgOk3g97609Df12FulPLF64XofqWXi4JLPE
	V82A9TJMGiLxKPyi72j6/iFOnAv9DFN0FZy4DMOhVEs31tlLDD9cs86ofdjqNqWrvN1nryc7Wka
	IBs/mhUw/mBcgE7gNs/0xUl5Ko9UQWouSYWm/lavIrYbJlnDnzxuPv85cBAKjTFz4qKP57c8Fhr
	CDEZ+v78KAlnVVYR+3P8Hqtb+kNmsz60Oc4adkih2Ue3IjbvqJCF1sogb5mVhvqLg+at6pcjtxQ
	ZOM+hQsV81Rpl1hN4KKicS2zEyJ4niDXhwjBsHFg4Wc4+bfqWf97mC17vTw14kyFTSH5KZhrMOL
	53tpxlwuha+RbOdffi561Sxfng4UlxIWlO43+I4PdPX0MEIzGSn6v0vx/B46NOVHo0jvJqyaWH0
	l+z2NQNrM9uOchi3PY4n7zLOx+1zI/1rMMKJczlW5UP6e6cxacXboNWSpO3tTK9LHpJZgehJwhS
	qwxYE1Iuvj38zSFZ+3kDJjJIbP2hoq+uVXHsbVEXeEI4GRJLmmx1Fg9y2adu6cW+ibkj9hzbdto
	geZWLBb62mm1NFKvCXjetEtibSysihizvTqMivFlk7NnHXtTNXkKdXsuEMagKytld6Q0
X-Received: by 2002:a17:90b:4d09:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b5e0537631mr2148688a91.6.1796400967217;
        Fri, 04 Dec 2026 08:16:07 -0800 (PST)
Received: from KASONG-MC4 ([115.171.41.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm10575433a91.8.2026.12.04.08.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:16:04 -0800 (PST)
Date: Sat, 5 Dec 2026 00:15:43 +0800
From: Kairui Song <ryncsn@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v8 09/19] mm/mglru: move add/del LRU size accounting out
 of lru_gen_update_size()
Message-ID: <axLmuOpz0tq3eZHP@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-9-64f81c876c15@tencent.com>
 <sashiko-outbox-248630@kernel.org>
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
In-Reply-To: <sashiko-outbox-248630@kernel.org>

On Thu, Dec 03, 2026 at 08:26:34PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/mglru: commit message omits motivation for
>   lru_gen_update_size() split
> --
> 
> commit da4881038784ea625ea8045aa76a7eaaebdc650b
> Author: Kairui Song <kasong@tencent.com>
> 
> > mm/mglru: move add/del LRU size accounting out of lru_gen_update_size()
> >
> > Pure code shuffle, no behavior change.  lru_gen_update_size() now only
> > updates the per-generation counters plus the promotion move; the
> > addition and deletion active/inactive accounting move to
> > lru_gen_add_folio() and lru_gen_del_folio(), which know the generation
> > and can apply the active-window test directly.
> >
> > The unevictable case is untouched: unevictable folios never enter
> > lru_gen_add_folio() and keep being accounted by lruvec_add_folio() as
> > before.
> >
> > Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> > Tested-by: Tianyi Chen <hi@tychen.cc>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
> 
> [Severity: Low]
> Could the commit message explain why this split is needed?
> 
> On its own, moving the active/inactive accounting out of
> lru_gen_update_size() duplicates the delta, lru, lru_gen_is_active(), and
> __update_lru_size() logic across lru_gen_add_folio() and
> lru_gen_del_folio() while still passing -1 to lru_gen_update_size().
> 
> Adding a sentence noting that this prepares for folio LRU refs based
> active/inactive accounting and making folio_inc_lru_refs() lockless would
> give reviewers and git-blame readers the missing rationale.

Hmm, OK, I can mention it's preparing commit, but really, I don't think
this should be reported as an issue at all :/
