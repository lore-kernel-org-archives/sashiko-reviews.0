Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235249;
	b=Nfpu/FCBGZudvuoRz65uCQBBwZUVYCWhonjNdVu8hqopabchgxSkvoHBVS1H5gTae+nP
	 M1/uwuc5FM5kfxFxAdQnRakVlPmfpVjanC9gOK1TQbsVvPxfX5LrnIwTdcknsLvgewDYr
	 KM5xGYs3bM6bhOaVypIq3xzKuhSVSUEyAFIFi/3crx5q/F0yEedX0PdnJ3a5x9VsvDawz
	 JC8Y1AcWND28oLWrWmlZrdrIvJUjlq56A2ClPeZIoz+wask0UUy6DQkvtj3GXDZVz74sF
	 UzqhbBuPpiW+Y6E+BoySUg8NX59NBJc8VkqksOrvf8a0o6K5w2LhWSGVlJGj1En47aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NorFQgkTV5u7CXrdpBQ/58KLJzh+XTgDBs7pawBMabQ=;
	b=hHC0OzdGN6KnKu/OUMtz/kOg70lCp+PY4FTz9bGE6yMuZ6qnWQQ988ORsV8ED9z9NCts
	 gx0gmC5h/JHP4GeNodFmV72jo8dvgEoBLMLSC5DoBzBx6XRmg/YfcnQmetxNnlT4Wrv8W
	 yHoCmb6v3WRuSINaJubD1W2z8O0brF7ZPTvy5Y6is+RRnglUcCPxTlJ1H/7axWv8VW1Ca
	 0KCCk/FeILANYSqVEO3pCpoRcOkBPrTajd5RYS+3m6kND9019lkBFvz+K3HTUkbOm90eN
	 tNhh33uqOk543KavSAt0vRkc8c6yHisR8ITwL9+J5Vs9YIKOvSBLxLQ+ljd23WlQUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmVuPBLk;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34A5606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 18:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A34A5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmVuPBLk
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so68995b3a.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 10:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235248; x=1796840048; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NorFQgkTV5u7CXrdpBQ/58KLJzh+XTgDBs7pawBMabQ=;
        b=NmVuPBLkIA7QJDnA/bvADQT9QMvNqQ4SHpg0LbZlWZmcWFNHOtpTY8aOu4rQYJMoz0
         SdjNkdB2paWHpjsgQjNWWAL24iRwIsZzDCRraJZ7VlPvTM+O95CR/oeuUCNId2hMQbeV
         jDsGRksanH/ff8N+cYJFeopfpTESO+BV26BLrmN0hhdFY2LVvojQc+rJtyhOycaXhNaK
         CyTlg5iddFiyueZRY7eFcigZuX1HA6vtQbL1pxidWpuYkCeYrRYSlQ8JaYjTsHpVNnpN
         a9OnOqaOEH6cvoY5MiS9kC4QGpm3h1SWdIf7N2PwuBqnYrBrfn9ZmSJlDl6GAAe2Rga7
         sNNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235248; x=1796840048;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NorFQgkTV5u7CXrdpBQ/58KLJzh+XTgDBs7pawBMabQ=;
        b=pfr7D9ilARNedFUQhljqQ+rIQcGhciE1uzC1kHS+ZCXLvLT2OyuUrsUKEQrC3Y+M3w
         ua3C2zLuHL8aXQyn+h2M8hEGyBhr0if5MJFCDbsdaTXYJJLSY+9HZh2mW0qCNh9ztaqy
         6jJPlqpDYMnMYsI9bnU1mI4GMJB9M9bHcoJ42YK0LxOECuiuxlBC0pAPz8VY49gcox3i
         yBOLZzmkkD4e8V9x1XCKCON5+MbACbe5T3XhoGTvriChpioCR9BPYO5Qxmw5A0xrf4zq
         gU+LIFHXU5Th1Hh0BrloojGwQtE/uUUOWm7E9cnEsfcJBy1Fkwrtye4C0cV9W21sp41l
         1gPw==
X-Gm-Message-State: APuU4Z+mgIki/sI/J3Mw/wjpZPQDRr2aUgaWf4aBrtD9WDodi6h2Jphn
	PKTBKH5+jQaCfthBAKxDhzOp3mY1K2j2OPk+GFmL01DpNq/aKqTC5H82S/WRmFwU1f8=
X-Gm-Gg: AZFdTZdD5qMNa4Ked+I3g9Ln56nDXHgKlifP1V7IKY5a7BF/nQ6acFjxbVK8BVPOBRq
	l1zSiSH7nvCPkPVTimmDcsCU5F8SWKYp27zJ3pxcKjpD3BxTmNl1onh2HV2Iq6WctNg1DcNeP5B
	oRQiqQ2c6ECEYUtn6RnXNYUWd4DQWD7NWffepObUJLv9Ap08isU4Z0mEhky9U8tUAtjjP6REQPQ
	WBiO+JS47de4xy9sWY2/QMdSCQK6JHNd9yIrri0aXUetUc8XwAQqM6TJSedzCq7/sNTutVvJaF7
	0V8s6TXrAlJr6NoNKw4zGuziglO4HHarj32ro7uSK31RZv/z0VkqJeTHfOaA55YEV8r74DmMkoe
	ddH0Xra+PJb8PZAnpxvt909iIqxRG9/SPceWsOJ+lmjEG3Kd3WhnXhzgXJDJqe3gzTNRX3BwMlX
	h5v+HjGYblZGDB9vc61pkMn0tXjhqUHcXcCnIouf56xqYraWD8CbuiU42K1FaZZz+T8itwHyU24
	2skZtB5/+84mXQnXYYFTJtdZ/KnVbPuvgyynV8I2ywXHBx6n79PQnfETQoKnA6ZNhxjvAm5KOa+
	nq0gqeqjEKV4pyWI/SkVUV+J1gsrgZVNzfdv3fM0OohapU+SfWLFpF8UWCO2bzZ6iKrp
X-Received: by 2002:a05:6a00:3d04:b0:8a0:adf:cc11 with SMTP id d2e1a72fcca58-8c7de586f85mr30589899b3a.41.1796235247748;
        Wed, 02 Dec 2026 10:14:07 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm22490336b3a.27.2026.12.02.10.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:14:07 -0800 (PST)
Date: Thu, 3 Dec 2026 02:13:51 +0800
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
Subject: Re: [PATCH v7 17/19] mm/mglru: make PG_workingset helpers work based
 on folio LRU refs
Message-ID: <axBUhDdR2T99ILo5@KASONG-MC4>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261202-mglru-fg-v7-17-5965a96d86d0@tencent.com>
 <sashiko-outbox-244214@kernel.org>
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
In-Reply-To: <sashiko-outbox-244214@kernel.org>

On Tue, Dec 01, 2026 at 08:35:26PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/mglru: race in madvise_cold_prep_folio() calling
>   folio_set_workingset()
> --
> 
> commit e2fb2c7a825775390cc63d4b84ea016b798c9ab7
> Author: Kairui Song <kasong@tencent.com>
> 
> mm/mglru: make PG_workingset helpers work based on folio LRU refs
> 
> This commit replaces the page-flag generated workingset helpers with inline
> helpers in mm_inline.h so folio_test_workingset() checks the folio LRU refs
> count and folio_set_workingset() warns if called on a folio on an MGLRU
> generation list.
> 
> > diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> > index 65bf16503b8bd..4dac237f5f57a 100644
> > --- a/include/linux/mm_inline.h
> > +++ b/include/linux/mm_inline.h
> [ ... ]
> > @@ -559,6 +574,21 @@ static inline void folio_clear_lru_refs(struct folio *folio)
> >  		folio_clear_referenced(folio);
> >  }
> >  
> > +/*
> > + * For the classical LRU or isolated folios only: with MGLRU the PG_workingset
> > + * bit is part of the folio refs count maintained by folio_inc_lru_refs(),
> > + * a raw set would corrupt it.  The warning below catches folios still on a
> > + * gen list, the classical paths in the switching window only see off-list ones.
> > + */
> > +static __always_inline void folio_set_workingset(struct folio *folio)
> > +{
> > +	unsigned long flags;
> > +
> > +	flags = set_mask_bits(folio_flags(folio, 0), BIT(PG_workingset),
> > +			      BIT(PG_workingset));
> > +	VM_WARN_ON_ONCE(lru_get_gen_flags(flags) != -1);
> > +}
> > +
> >  static __always_inline
> >  void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
> >  {
> 
> [Severity: Medium]
> Can folio_set_workingset() race with lru_gen_change_state(true) when called
> from madvise_cold_prep_folio(), corrupting the MGLRU refs count and
> triggering this warning?
> 
> Unlike shrink_active_list() and workingset_refault(), which operate on
> isolated folios, madvise_cold_or_pageout_pte_range() calls
> madvise_cold_prep_folio() on a mapped on-LRU folio while holding only the
> page table lock:
> 
> mm/madvise.c:madvise_cold_prep_folio() {
> 	if (!lru_gen_enabled()) {
> 		folio_clear_lru_refs(folio);
> 		if (folio_test_active(folio))
> 			folio_set_workingset(folio);
> 	} else {
> ...
> }
> 
> If MGLRU is enabled concurrently via /sys/kernel/mm/lru_gen/enabled,
> fill_evictable() can move the folio onto a generation list between
> folio_test_active() and folio_set_workingset():
> 
> CPU0                                  CPU1
> madvise_cold_prep_folio(folio)
>   !lru_gen_enabled() -> true
>   folio_clear_lru_refs(folio)
>   folio_test_active(folio) -> true
>                                       lru_gen_change_state(true)
>                                         static_branch_enable(&lru_gen_caps[...])
>                                         fill_evictable(lruvec)
>                                           lru_gen_add_folio(lruvec, folio, ...)
>                                             /* clears PG_active, sets gen */
>   folio_set_workingset(folio)
>     set_mask_bits(..., BIT(PG_workingset))
>     VM_WARN_ON_ONCE(gen != -1)  <-- warns and mutates MGLRU refs on-list
> 
> Because set_mask_bits() unconditionally sets BIT(PG_workingset), it
> modifies bit 1 of the MGLRU refs encoding while the folio is on a
> generation list.  With the per-folio active/inactive accounting in commit
> "mm/mglru: folio LRU refs based active/inactive number accounting", if the
> folio reached refs == 1 before folio_set_workingset() ran, setting
> BIT(PG_workingset) bumps refs to 3 (LRU_REFS_ACTIVATED) without updating
> the active/inactive LRU size counters, causing permanent NR_ACTIVE and
> NR_INACTIVE counter drift.

My bad, sorry about this. I got it right from v1 - v6, but while doing
rebase in v7 I missed it. We just need to squash this here:

diff --git a/mm/madvise.c b/mm/madvise.c
index c6c2e8189f4b..7603d56a94fc 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -371,7 +371,7 @@ static void madvise_cold_prep_folio(struct folio *folio)
        if (!lru_gen_enabled()) {
                folio_clear_lru_refs(folio);
                if (folio_test_active(folio))
-                       folio_set_workingset(folio);
+                       folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
        } else {
                folio_test_clear_young(folio);
        }

> 
> -- 

In the next commit there will be a conflict, isn't hard to solve, the
diff in next commit for this part will be (just rename folio_set_lru_refs
to __folio_set_lru_refs):

diff --git a/mm/madvise.c b/mm/madvise.c
index 7603d56a94fc..a4a4df9f627c 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -371,7 +371,7 @@ static void madvise_cold_prep_folio(struct folio *folio)
        if (!lru_gen_enabled()) {
                folio_clear_lru_refs(folio);
                if (folio_test_active(folio))
-                       folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
+                       __folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
        } else {
                folio_test_clear_young(folio);
        }

---

Hi Andrew, do you think you can help update this part? Or I can send a v8
later to cover this.
