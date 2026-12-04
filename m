Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404259;
	b=wf5cqueSSdWvyVYFDgmo7UnDcTEkHGMUI09kTAh2lZacNdkITmNoyspHhH+34Rk0A0sv
	 rslTSSGUE9KhxvdFHdTkriWizNfnPfGs+WCTN0jrigTq6cT9tbHfQul2Tnn1kPGoRDbaE
	 gvOzt4NfKJyHxVI0Bqh3uwrPyewiJ0sxSNe685X3fmqEKQyUfvx3q+CmUdiPjHbMnUrr0
	 82fQIlgGwbpBF9ezeElEJsQhoe3sZ5FunT+8nEA+tbkszThBAX2aFsXdKNXqoeXLZyOBg
	 mOUT89+FQf7WjCruQqZUaUN/UXi+KORkhHxVdJlmBVDRQj1iZJC/885Bd1M8YRKYpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IlCzhrtA/6cAK+QyFKjDBcXpOoqznDWejXQH4pKKVQQ=;
	b=U3ckwwYutxoMNFcy+82aGUV3fNgtuG+aywtkCkER3AO2dmnG2M1JKVFyK8ito5tjJQO5
	 BHkMl09NfwvJPq+/wHoUls59GJsBj8z0ivZlowkBYktKA6Q/CM8/63B83nhF/4eyqjngx
	 dQA7dk8b754SlXptsotVWsxILtxvsbwchS3D1GOltjiu5q8DGG0E3IvtTFMN/IXdOaVPc
	 tU0ZvhMWq55R2103AjzGvAlQyJ/VjdEcD4oUMXXoQ45Vj2TdjriNITvV/W0LwCFKpSUWW
	 4VyzOzkqQzzxBng7ObAl47w/Df2gtdzRuSwJdm98j/gI0W0dFrRIrhktoHUxhJfvUHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzebKOEI;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140CB606A697
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 17:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140CB606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzebKOEI
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso506397b3a.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 09:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404253; x=1797009053; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IlCzhrtA/6cAK+QyFKjDBcXpOoqznDWejXQH4pKKVQQ=;
        b=HzebKOEIivQyR1hBWbPDGU9aoPrfsRN5CU0ssM6JDxD48O0H6Ya4iIVr21ZZAFMo1+
         crDfwAgfwBbCxXptprjq6czCLoqKV4djy+4ltMM6/K3aux9LbpHcrT49VevXqWgtDFsG
         eJOJbDWKG58sUHBk2qbcGfiuRzwXv1GaLItDCfZavXeWDaGeOGvJ1MgtDpcGiN2M9cR3
         3uvPNUj43ris1LEdpllSUbLaSiRizNsxbp5T2jPzy09rtBjU7R1mtLcTo92rK74tlMPb
         Shb4+oV6ITG8egtcG4/BuRX2zR5ZzqMBoDWzd47KmaCXENrW5+1j8Nb4dj7wqodSQ6Yr
         o8YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404253; x=1797009053;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IlCzhrtA/6cAK+QyFKjDBcXpOoqznDWejXQH4pKKVQQ=;
        b=hwudh8AaP6a3ekjUEd+H+BDXVuQqDyXYhq7jOjD4sAGN1Nntfv6PNJFuh9x8X0GU+Q
         yZBP1TCdX6TemwUr6QlsszW1cZrW2M4xRa2QZii61AFAWlpHDomlK1MSFPpAat8Yhkrk
         SrAMT9sQ8aWWokCkVqZdiNyLVXBL/K+skkzysGyAsKnDD+YgnStOmnsS1G/y8Yo3RVZQ
         uF0DD1ygwd88Ym2ncqvJ27cREHI3U+qv/GW9ojWlV6mAzKy6bjPzopq0C0QhZ1pZSul5
         PDieBp8p2rkMpVDPQKwZzYNt9TCEV47sJBSfYYcY4jDRvu8U2SWg5XMLWrscMPdlHXka
         sC9g==
X-Gm-Message-State: APuU4Z8j+rxOCH8pFa2Ws1TwUFzncmcnz2Y0JvGtKCgFFEFMO9CmE2vY
	5z97pAUqamozIYQlUkZZrFDX2Qrs4yn9qgZonU/I+9wxvWUioCr+ocFtnFGp1bWouGQ=
X-Gm-Gg: AZFdTZdF13vDEYs+z0KJvrF2SaW1kS2/zqNhcT23usKK50E5Vv8CcRbiMcAb7l9EPLM
	jRyp5oxSY9aVxINmtyDsDHg0H7w3b3dx9g0Vmm9ORqoUGHb8VCi5CyeMvBB6SZhB/qCEyGtW3rI
	bNg6/2ERqkAVA+F40sl4bOeklfXaKlLi02fzlSTmNJfzawT8XWLy4d6UdSlZOR/eu7ZrYxpd1vM
	ilOIIWwTOkeGXOnYh1IOYbPuags8guFMIhWwqX25cn3neSubjiGmGUXc1AxuCpRWwGN+J6jFMCs
	uNxlcq0KRuqY7AVG2wTfV6/ja8ZWOoksh2Mks9cjoBWqec8+QeY62KRciBiOtNgIx0KoaKdhn7F
	Q+S8iKkn0oukU9keboqtzdE/vxL/A1Cv36cSNew/uSvvVSzxSHLGPW1t1h1ySvBZPFrr7DG51Ee
	mn9ljLh7hIDZxofF8/ay1vM2bAyZoKJJ3Fd+kooAUU7QXY9QYQ8YA4b/Xen/H5cP30bgzlJaL8L
	n05q2JDP8xER19ItPG50NcQmmWL391QAnpiQmuzXJ7s8ZgXoqUQxIJJJSdA4JdPuYiXLgN2vUnD
	JxQZsuUDHJNqGF5lNWshnQuRbpD9Rk5fe7hpP1v7onEHT3VbAoeMV09UGCShxJbaKVcC
X-Received: by 2002:a05:6a00:2906:b0:89e:9560:fc7a with SMTP id d2e1a72fcca58-8de2db0b726mr2333630b3a.29.1796404253192;
        Fri, 04 Dec 2026 09:10:53 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de130a27a6sm1944846b3a.41.2026.12.04.09.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:10:52 -0800 (PST)
Date: Sat, 5 Dec 2026 01:10:39 +0800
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
Subject: Re: [PATCH v8 19/19] mm/mglru: make folio_inc_lru_refs lruvec
 lockless
Message-ID: <axLzTReLpTjotNb5@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-19-64f81c876c15@tencent.com>
 <sashiko-outbox-248752@kernel.org>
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
In-Reply-To: <sashiko-outbox-248752@kernel.org>

On Thu, Dec 03, 2026 at 10:39:12PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/mglru: unnecessary lruvec/RCU work on first read in
>   folio_inc_lru_refs()
> --
> 
> commit 7de20732c529ae133ce4e3d556fee78af099121c
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/mglru: make folio_inc_lru_refs lruvec lockless
> 
> This commit drops lruvec->lru_lock from folio_inc_lru_refs(), using RCU
> via folio_lruvec_live_get()/folio_lruvec_live_put() and lockless LRU
> size updates, and retries with LRU_REF_FORCE if concurrent aging moves
> max_seq.
> 
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index f30c80c738ca3..8d365f80f43ea 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -876,38 +876,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> >  	long nr_pages = folio_nr_pages(folio);
> >  	struct lru_gen_folio *lrugen;
> >  	struct lruvec *lruvec = NULL;
> > +	bool aged = false;
> >  
> > +retry:
> >  	old_flags = READ_ONCE(*folio_flags(folio, 0));
> >  	do {
> >  		new_flags = old_flags;
> >  		old_gen = lru_get_gen_flags(old_flags);
> >  		old_refs = lru_get_refs_flags(old_flags);
> > -		file = folio_flags_is_file_lru(&old_flags);
> >  		refs = old_refs + 1;
> >  		gen = old_gen;
> > +		file = folio_flags_is_file_lru(&old_flags);
> >  		if (old_gen < 0)
> >  			goto out;
> > -		/*
> > -		 * Lock the lruvec if the folio is on-list. We are already
> > -		 * doing lazy promotion so in theory we don't need this,
> > -		 * but for now, concurrent aging would still corrupt the
> > -		 * size counters.  This is a temporary limitation and
> > -		 * will be lifted very soon, so the lock here is not a
> > -		 * performance concern.
> > -		 */
> >  		if (!lruvec) {
> >  			lruvec = folio_lruvec_live_get(folio);
> > -			spin_lock_irq(&lruvec->lru_lock);
> >  			lrugen = &lruvec->lrugen;
> >  		}
> > +		/*
> > +		 * Read the flags before max_seq, paired with the store of a
> > +		 * gen, which samples max_seq first.
> > +		 */
> > +		smp_rmb();
> >  		max_seq = READ_ONCE(lrugen->max_seq);
> 
> [Severity: Medium]
> Can folio_inc_lru_refs() skip the lruvec lookup, smp_rmb(), and max_seq
> read when !flags && !old_refs?
> 
> On every first-access streaming read, filemap_read() ->
> folio_mark_accessed() calls folio_inc_lru_refs(folio, 0) with
> old_refs == 0.  Since refs becomes 1, neither gen nor active/inactive
> accounting can change, regressing the old lru_gen_inc_refs() fast path.
> 
> In the else-if branch below, lru_gen_is_old(lruvec, file, old_gen) is
> also evaluated before lru_refs_is_workingset(refs), forcing a
> READ_ONCE(lruvec->lrugen.min_seq[file]) load even when refs == 1.
> 
> Jumping to out when old_gen < 0 || (!flags && !old_refs) and checking
> lru_refs_is_workingset(refs) before lru_gen_is_old() avoids this
> hot-path overhead while remaining safe if try_cmpxchg() retries with a
> newer old_refs.

OK, this seems a pretty nice mirco optimization indeed, can include it.
