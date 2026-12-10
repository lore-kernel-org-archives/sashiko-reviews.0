Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916404;
	b=UEnwWszsswJB88Qt9lWT5CSaPaWn5qL6bAJUtexwsa32q61wmyKzWIUi1D7ofu31pxbG
	 ql0dwOV7zf5c0knlJgiGDrBpchpRqeS4bZswva01ay3o9cVGeI2fJhfrnEQaoMDh9EIXq
	 XDAAgRg3OI2HXjWT/2OzAz0MCwt9WXsTlrTu0CYAxtWVOhnkM131nlytzwMMOvQCUUaWh
	 Eph76qkrjsa/5NyxIzlYk5ENa4C8h0SKg8gP8mGIESapMYBJC8wJlv9lvHulunDG+3JoW
	 izfvbCuI+XiRumKnJ43JXIhHL5s/vKEAAAlvO7z7JeUSozvWjMUsEkis86029DXPE7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CqYJORQj7xevT2MZxyt7R2wdtmALBZE2/fRWurCI8ss=;
	b=5senAgD2jhwNwBLTdOfsagjpaRdkiQYJOIhiFyNdjwAfUXkf6+rgh9WLapmWlI7w6l1n
	 cItLGK3AQJZGMesyjBqoDh5IiGVAPkvelocoKbG1ZRpQoCGkoQVAxQXpd/s4vBwpSZh+h
	 RUIcSXYqq7FAQYwnyhcdo98D/kaaPbEbBbBgIiC5xpdOX0+reQUNJC12Rnq4UFq2TAnw+
	 ARrdlBk+ciEOFSTMR6RBu8iPa4rSoj3yk2Ena2puEbzZt75TC918WMfosN/nooAHpYcxG
	 ue0fykVMjTsntwbt2Uvegx/XoTZdr+qq0XFDIfmHXDyhRDvfZK4z0DKkNlOEkMa9pWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5L0dQ6b;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC2D606A330
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 15:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC2D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5L0dQ6b
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ad047710aso1359914eaf.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 07:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916403; x=1797521203; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CqYJORQj7xevT2MZxyt7R2wdtmALBZE2/fRWurCI8ss=;
        b=b5L0dQ6bGiO6/qBb56bDkh6KO2AEIXR4GohOx1JiSVmAzJ0Stkaa4e5K4GBcQeUAS7
         qrGfRwQfg/hRmwmMLBpA0upzuYuUANGq9LpIwgclrTw7333+k+jpG2yIJlVA1ntieU55
         pr8QIu5cHCtFAH7vaJYgq+RygVDUspdAyNPROYZZVudT2PR2VTG9XQHdJPfUNTIDhBmy
         r/CuybVjOZTsaew9Kpjm8Wad7nabsOfIA8tVIE5uwnCkxVbaW03cdqZHbsoBNmGrRMGz
         ZDPDq06YgjmM+IDbm3WfEdCHzfc+11Dp0xOx/fy6TsFZvEzCv/Wk0NzOSGgv6O9UAEg3
         qF+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916403; x=1797521203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CqYJORQj7xevT2MZxyt7R2wdtmALBZE2/fRWurCI8ss=;
        b=nGlQdjv+DMcQmOc55ST6VbF4mVdXfQu1hSUSAgOY/Ul/QP4m7NIe51h56Y3Pki+RR/
         H+b7ucUMZp0Mr6Tr+IEA8A2+x3Hk6A00YLblWUZ5DJzaaOPr2rl6KgWMQD0U125ZsWzL
         VLjJmnZfor2tU2LZgs1wBZtMdL0NkqyaziukmWszcGhBBxDvnuuTebaYIOH75+cwNpGs
         ptdPlz4VHmNlcQkZjHjFDkhX1g9KQNlQnBSv9HZAoKYC9aT9QTUQo+60BOdqSu1RjlzE
         2P01wPAZKJ9QlbNmx3f2Unuz+v1ELt/uie9B+LV+tPLMz7YQg9WbPKYPXNz/6oWyKGvE
         AJtQ==
X-Gm-Message-State: APuU4Z9HRq4DW38+RI4ZjpLwtP1JqXPkFlyjwtlaxUbi8ILuwIXAarKJ
	ZyOfCoEMoAY9AnuXU09m4lrOAAEyA2SQohFnJWpsWp1ujxPnQFJ/WQc6TKs7bg9G
X-Gm-Gg: AZFdTZdSE2ZMF8SvjoFjOvpl7ENjABmAPYInTahxj20QmS1mGWMmlJ4MYoEOXMDkfmv
	vuirrsbsqfaeOooSxArr581ewrTrGrR9B+pDXdqoNoVbygYjv22eArI1GM/YQU9nIeoadykzW7r
	V4dgcZoJywgnTvRlA6yQzjgI/uzxagGJmUf1TmQp91orQHv5oBAF+W9YID5BFlJvaFn3/TrMMcY
	kGbFmsSpu/9F18OkoTmMwL76/Y1ashVJI6AnuQl0wknejuexGBARIfr5zm2lFVafMuTDYHQQI7q
	hfm5LhKd6e//akPhc5Mo3FFjeN8sK4IQUH7jLhdh1VPKNckRJPWYRe5AL2Epea73F3K82NUDofd
	e3OOzud1O6NNKAj1G8L7792r5lDnFBZ5Ssuv5DRd9+B8drN/rfwAWWAzilg3e+rMJi1KVa+g8BM
	+RyEAR7/IhmWZ1jynxgw8Td7Mz5PmCMFShlz07ACvhHczkNif3RUDwGzsy7iXUj/lyGonWSLiML
	B49aNS5HwAkSndjtK/o8iU7+c15X/NwDJ0OyiqpNPq5ZTw6m5m0BAcxcencvR3rHW9iklWZRRtP
	UZ/BWjIb8VTwIRIifHO8IVnZ5GXU31ASHfsRAgZyULL9HjP9BpmTIEfUXKeXP9KfSkXW6fU5pBh
	6Yzpq4vg=
X-Received: by 2002:a05:6820:3384:20b0:71a:e7ba:8ae8 with SMTP id 006d021491bc7-71c2964d658mr3788185eaf.1.1796916402567;
        Thu, 10 Dec 2026 07:26:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5a::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm5331574eaf.8.2026.12.10.07.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:26:42 -0800 (PST)
Date: Thu, 10 Dec 2026 07:26:41 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261210152612.3155944-15-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-258715@kernel.org>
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
In-Reply-To: <sashiko-outbox-258715@kernel.org>

On Wed, Dec 09, 2026 at 12:14:58PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: swap-margin mismatch in prefer_swap_to_demotion() and
>   get_swappiness()
> --
> 
> commit 342369b54749f69e6b880ac45ce077ea64b4ede3
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/vmscan: don't demote in memcg limit reclaim while the node has room
> 
> This commit adds prefer_swap_to_demotion() to can_demote() so non-proactive
> memcg limit reclaim skips demotion in favor of swap when a toptier node has
> free pages above WMARK_PROMO plus one watermark step and the memcg has swap
> space available.
> 
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index 3db55735b8628..ddaca0d4806f0 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -235,6 +235,37 @@ static void flush_reclaim_state(struct scan_control *sc)
> >  	}
> >  }
> >  
> > +/*
> > + * Demoted folios stay charged, so demotion for a memcg at its memory limit does
> > + * not reduce the memcg's usage. Prefer swap over demotions when the node has
> > + * more free pages than the promotion watermark, plus one extra step. The extra
> > + * step keeps a node that kswapd just balanced from counting as having room.
> > + * Proactive reclaim and memcgs that cannot swap still demote.
> > + */
> > +static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_control *sc,
> > +				    struct mem_cgroup *memcg)
> > +{
> > +	struct zone *zone;
> > +	int z;
> > +
> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> > +		return false;
> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
> > +		return false;
> 
> [Severity: Medium]
> Can this threshold mismatch with MGLRU's get_swappiness() leave a memcg
> unable to either swap or demote anonymous folios?
> 
> When a memcg approaching memory.swap.max has between 1 and MIN_LRU_BATCH - 1
> remaining swap pages on a node with room, prefer_swap_to_demotion() returns
> true and causes can_demote() to return false.  Under MGLRU, get_swappiness()
> then disables anonymous scanning:
> 
> mm/vmscan.c:get_swappiness() {
>     ...
> 	if (!can_demote(pgdat->node_id, sc, memcg) &&
> 	    mem_cgroup_get_nr_swap_pages(memcg) < MIN_LRU_BATCH)
> 		return 0;
>     ...
> }
> 
> With swappiness at 0, try_to_shrink_lruvec() skips LRU_GEN_ANON and forces
> all cgroup limit reclaim onto LRU_GEN_FILE, risking file cache thrashing on
> mixed workloads.  Because anonymous pages stop swapping out, those remaining
> swap pages are never consumed and demotion stays disabled.

Ah yes, that's right. I'll address this in the next version.
Thanks Sashiko!
