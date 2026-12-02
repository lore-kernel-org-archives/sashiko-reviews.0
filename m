Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232232;
	b=hlnAgZCtHiIURFHBWoP2Gy7igy6mENQ6XflsxR95/RGkv1Bl3eXL2U7W39wd51i8obfA
	 ICYbsbir9B6B/9MAEfX9xonEP4JSNGdF4TQo3pOMV0O3dc1xLyV5d4WmbMGIrOLeqt1GV
	 S7qFlCPLmtXru7tjTDCcZ9fjvSMv2bs/sBPM6oHYdiG0yzjzBDTXjLuG23rd+4TGYfeuv
	 3McSNG7VM3I5prZCHDWhruuBD1uBSEk/eUkX22jZBSGarWagoozo6UEel+rkNONA40NQW
	 QADJTc9NiGenCijEDC4u4yFEHf2yN8n2NnCtrbUn25uUNsgA5HXnIXIypy3uzRTQYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hfMZY6pWU9VuE8rbC+zq4eaIllsn7WtpGri93fUlVrM=;
	b=tvoAS1ecq15LLlCVpjGyH7cHA6qqv9WXQO7r7MuYhACnF/M/KkZS5fz8Sl2lSOqIE2LI
	 6RFN36y6E6EuSQqzCCxQfeUWaBhnAYmoz87RlD6Bis+BKZJshc2sLgh8TDvNm8Ywre6zA
	 nSagE27+zJQChdg9+wrc2bfTfO6+sknogYredSHoiZiY4CfMg5Rp4851nwcSTzhVkhbc5
	 gg8flv6c1xxvLxshb28sBRkUDyEeOE+4T9YFB7/OFvMD+fvdtGaz7otHF2XPB6SCaZ7ah
	 bClt4IkNVIKz2NXzNk5UUIs8E1nBjaRCfe/nhajYdB/y4DYrmqo4T5wFIy7A/Thl7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eb6ngsIM;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08350606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 17:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08350606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eb6ngsIM
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso7943173a12.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 09:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232231; x=1796837031; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hfMZY6pWU9VuE8rbC+zq4eaIllsn7WtpGri93fUlVrM=;
        b=Eb6ngsIMvhTJKlZ1lbOuar5Y9HyQ704EkhloH2ZFzs8AUZyB7Tb2R3pNK4V/n/g81O
         3q8fTrMykU45T1Pvpz8Fw1ME5yGYYj1GQcSzRS9coKPJ9hbbgv/25cuU0d2No75d+Zcs
         ajoz0JgGDF5RzwtG/XiFiUi8hKpg5pDnG4/XDfD1rThS7QTs4rnxqo//ozMdDUoSTnkT
         XQ681e2ZFcxH13WycEL7CVi+KNtAHU1s4ziNl6aRdGKHVzdQjOIl3/lcLfwcWTAbFVQC
         oY+7tLhdzGlnlu07IYyoX5QIRunpkb7hsueYt+KvlCVtEIQOnUDYe2ROeL36Ac96yV6t
         N+XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232231; x=1796837031;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfMZY6pWU9VuE8rbC+zq4eaIllsn7WtpGri93fUlVrM=;
        b=pLSFmkPyi0P3jBomvfs8vdSBRqBkjuATg3TfF4wwYAUa/pvOELSYUED8n1WxLI1keJ
         opIFrNumorDULOlsAdnTHPxfgvEGtxkuekq83UatVXYaHHL5OsAu1d5GEZ7KjkMyTxsX
         x9cqCdfJDrLZauNcTp+/ASeCWXX42uv4Ru8xQbA+lUiTZal6vyztISNHcr9HB4z61ZLF
         oocI133sWqc2MZKeosEXuawPBsJy7ARSSuKZphfCiA/k9DBtehmd/hPM1igZSYsVqDsB
         6g9Cwe7TyZ5Vz3T/1TOFLTn7pjwb9PwoBBNuRxsOqUEH1pEzqpGCkomh4tN8WtwLE/cf
         mMnA==
X-Gm-Message-State: APuU4Z8iCnlkQwIcxUyZfyTFiCS8gF9F3UmkzlXsSwugStoZ1lGmgsW6
	HxskYrL9ZUWIh3x/uRbMQH3fcZNrpmxAH1kHLm/z7HLO+d0SeW8CP358+CcRXEhuaUY=
X-Gm-Gg: AZFdTZc9T12qMurNZ3XYurJJ6SR9KEhvsv4IUP+m3KGKAuQ9l52tqebGy3jrddiTmFy
	ikoWLRgPr+mar9wy3bWuoa9zn9mqv0u9YJJzEkYJfoBF8wqqO6fctVATALMI/RLIHOAQrzsLrB2
	/Bhyzkf0ybyiKhcBmPdeAzXehnw0YVwjXamNmA8seSW5ScIv8dO0FcmHLQUF8qqz4AzqtAC7OF5
	l24gnETOQ89XNpGP+piCZNqvin4XlLsgRJRN9IknRljFOEoG9yH6FKPr6nr7MA1h4qlIbejRUPT
	/1aydsaojQnDd3bbsttGOrYdbNT+RlpBFiyd5oR+mLGILbhbb7tARrr/j+WJR60O/XV0pBKNgO6
	awB9D5dVSliBwpNgdL519X6zmtjLz7H75KHWQK7A5pP3iJ71dvIMt9v5dyf1USOVNiT57PQNzhI
	FCy/H5kEAmy7cKNbJ1Dq8alkzhXCH8UsNpyB3NakxB+gdSI+xCuqn12qTcUaKLfvc3VTNEp0P6B
	B7gZJzhGMzcb5twY16mGTIxb+PP4/pbT6JKgkdiqP0qOl0Y3G3v/jDBtk7g2qHgXU5FatVuZBTA
	rgOG3bgmyV/uI7ie1zMewtMBCN5e7slP7oNeq3bZRfMpFHEO4jcLewHHqeOvJDQH0qhW
X-Received: by 2002:a17:90a:ec86:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b41c9b2ddamr41570028a91.18.1796232231226;
        Wed, 02 Dec 2026 09:23:51 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649efbsm119434a91.3.2026.12.02.09.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:23:50 -0800 (PST)
Date: Thu, 3 Dec 2026 01:23:36 +0800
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
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, damon@lists.linux.dev, 
	Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
Subject: Re: [PATCH v7 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
Message-ID: <axBTxVM89stA4yL9@KASONG-MC4>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261202-mglru-fg-v7-14-5965a96d86d0@tencent.com>
 <sashiko-outbox-244206@kernel.org>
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
In-Reply-To: <sashiko-outbox-244206@kernel.org>

On Tue, Dec 01, 2026 at 08:31:15PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/madvise: open-coded LRU and MGLRU ref manipulation in
>   mm/madvise.c
> --
> 
> commit afb8e93f4729e4e9ddecb1a2901862b67ca1c853
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/madvise: adapt for LRU refs based operations for MGLRU
> 
> This commit introduces madvise_cold_prep_folio() and
> madvise_pageout_prep_folio() in mm/madvise.c so that MADV_COLD and
> MADV_PAGEOUT update folio LRU reference counts and workingset state
> appropriately for both classical LRU and MGLRU.
> 
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index 66600e82605c2..c6c2e8189f4b1 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -359,6 +359,38 @@ static inline int madvise_folio_pte_batch(unsigned long addr, unsigned long end,
> >  				     FPB_MERGE_YOUNG_DIRTY);
> >  }
> >  
> > +static void madvise_cold_prep_folio(struct folio *folio)
> > +{
> > +	/*
> > +	 * For the active/inactive LRU, a folio demoted out of the active
> > +	 * list should have PG_workingset so its refault is still accounted
> > +	 * as a workingset refault, and the referenced bit always needs to
> > +	 * be cleared even for inactive folios. For MGLRU, MADV_COLD clears
> > +	 * refs in folio_deactivate(); MADV_PAGEOUT handles refs after isolation.
> > +	 */
> > +	if (!lru_gen_enabled()) {
> > +		folio_clear_lru_refs(folio);
> > +		if (folio_test_active(folio))
> > +			folio_set_workingset(folio);
> > +	} else {
> > +		folio_test_clear_young(folio);
> > +	}
> > +}
> > +
> > +static void madvise_pageout_prep_folio(struct folio *folio)
> > +{
> > +	unsigned int refs = folio_lru_refs(folio);
> > +
> > +	/*
> > +	 * For MGLRU, clear refs below LRU_REFS_WORKINGSET and cap
> > +	 * the rest at it: MADV suggests the folio is cold, so the eviction shadow
> > +	 * should not record its hotness in the high tier counters, but
> > +	 * the workingset classification is preserved for PSI.
> > +	 */
> > +	if (lru_gen_enabled())
> > +		folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
> > +}
> 
> [Severity: Low]
> As reported by David Hildenbrand (Arm) on v6 [1], can the LRU and MGLRU
> reference, workingset, and young state handling in
> madvise_cold_prep_folio() and madvise_pageout_prep_folio() be moved into
> folio or reclaim helpers so mm/madvise.c does not have to branch on
> lru_gen_enabled() and manipulate LRU internals directly?
> 
> [1] https://lore.kernel.org/r/fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org

This is not really an issue, it's a clean up, we will do later.
A proper cleanup may need more attention and review too since it may
change some more generic helpers.
