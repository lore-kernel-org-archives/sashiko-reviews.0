Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241208;
	b=az+CD36NeNM/cpsMebaiomnGw+J6hrF7d59QLbGa+EIpxMVwp6Clsb0NY61clFD8t8Vk
	 sH366Yvj/E7E+qXSqI6IPDoOEEazn+8KzGVJP1GxGSMiSkZOHvoeBWzGaMEDw5+7blYYl
	 YEa0pULBA7p49o5YUnYwwJj75OQztzkIovCEMOTSEg7Cstp407TL8hk7siT3zwZgaGqIW
	 ZNpvgpX/ZDWZK9+Y+H/Sd34Dr7DSgFFwRv6fAFfQEWcJZI7sbjhtl+BChsW6h83nDsLN9
	 h1DR49oAt+leSwQoJT7YpY5ZlwkgD6ZjxUDSAiIoVUyaBN8Lc6SbUD5+4sR6fLd3rdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PgGpEl50xqKVFFgEBNzC6+onsxL4SAv0T11x9VsS2C4=;
	b=u4kqMTVFeerHa++w3GRboBPC6D2qRhweWg2SEiPN3R6AOX4A1UtPq22Rj71mJtPsrZLg
	 ewoOJgkfkuU/aiISgBFnAc4O75/SmIxnJxo7I4jYbbQixqM9Q+RBW4Y540dP/x9dHA3PT
	 /KGf9XQW2olwNZlyoi0G7JdR/LYeOkkywyKSdhTaEvhofLibRleXVrH1uDKM1IJtjaVBW
	 aGBBp54ZfX4HlQkIaiHvteIiC7x+HJmmGAnoQAFHhkLQQcPfiZX6nqU3ebYfjMzcH9J1q
	 WOE1MqB5zahtRjq7OcH1PwuCpELB/aSrE5lrEi6KOppri58dc/lt5XUlHf8PLqcvJDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="FOKKUQ/F";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF7E606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 19:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF7E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FOKKUQ/F
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso137412495e9.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 11:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796241206; x=1796846006; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PgGpEl50xqKVFFgEBNzC6+onsxL4SAv0T11x9VsS2C4=;
        b=FOKKUQ/FcdcPlnDvS3NErOCbOF1M5f+hno4XESIngZBH3MQdgsN00AG/awGyqWMYtq
         Xa3tArrxGFVFeC/R48f7bD/Fj/+yamX3z1EsAU162DGe0vKe+unuvh7mlRjcnxie6CvY
         d8raVq2gyT5PyH3j29Bg+yOQPerbvvLjZf9Sti3CdQ28P57tOrpRrEl9No3mumY8Vfio
         sWJaayHqgnflFEZTDoPt+q/f0zmuRwkLzy4FxTUd953wvS5YyP+eba8N0ECUDcBqfoN2
         /8102lGPATqQZIcGDePlhUXP2s/7/yZ3R/LTMb8mAL9/W8HjZYh7ffFqXQXbH9PjR6Af
         EoPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241206; x=1796846006;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PgGpEl50xqKVFFgEBNzC6+onsxL4SAv0T11x9VsS2C4=;
        b=w/h+yreAHKfitKRLnLOwz8NqvroXNG28KUrGdtwjqNAXNmI1+/VhHf9OH5Q/gIb8De
         t1C1x8Et8Lw5lWVql+XNJ+zi4QJfnY4h4bJTdrVopDEmJCMkaj0hXWhSA5N3bEL8ECPg
         HXORm3BAwB0qTZM5FHz8cpfyKkkmOm2bO8fmjdmtJVpkonY8gtEdZsvkaxrt898moxIO
         iW5Kj/zwiyWpiflD/zBR8p7Oso0S0w/qZnbvP0kF6H1y6LpmlfL1wOqhaI2IV/MTSLeU
         LXfwpm/MZMVXqkQffZ5UicA1PuqpeyntKaydaKAiHcRKiquu2RX+z2UXgtBqFz6xP7PJ
         Sv0g==
X-Gm-Message-State: APuU4Z8j946SQ5Buz4b0SRsX9ojFL+W/IJMjOFuG9nCJD/iIpcmgDFoB
	pRGQpx+tUUXLMbZ7F+x6OmX3iu75dWs4oUdQiq5WPCikzoE9UiexmICxOqbEXfXrtY/fFAny68e
	eyimxAp0=
X-Gm-Gg: AZFdTZcqM4kg3ZdB41lBJJuOoL+EheEnSv2Zp9ZGVdGXbSJRGWE5AGkrLC/yQ1/Vg3Y
	B2HdcVncbj3N8c/dp2hebB01em7TQeF+M6bwL7ExXks3TX2200o+8JBjbggX39z3kTguYg7VJ4G
	ZrnjRo6pr9tfo1IAR1krCJgNMqNzRjEeDHpLj4yY2qSAG0kxl1zq3yEH2JSh3Wzi2o0DmmOOuzQ
	FOGhKZSjvbufNdb3FuO38/rxLSMREnCC5ybipstga9OJ2zTfdwKORg2D4ABa4sK81DFCFsqdXrq
	t7oTIqfZFPVjIs5Qb9fRVfxefnX7ilM7yFLc5cKlAfLH1/r4+jxn3dHgkEF9PpgmzXd98YzU88c
	hArRIYrPZeDlaCk+DBuok8auoRbA7IdyCLxpbnjqIklNORV203emHhjVXcUS/Y1poW4APoN4AP3
	fbdSQ85EICZhPfu4DaOhuZDNTUj2cfXznGr7x0wzo82GrVR/AI9iAhvVOu2MrhluUUe4RZDoenm
	9NV8SqJBGUQMP+krcToPsEcaCa60X0mXJkP8LKV5JHHVrgHulObvdfSsKSqXDC2xcgsnxOd6K3P
	hyVXw+bwphJ0DNxWR72gZcSNtdr6VPv+xg1IHm6qMNMKOWcszoL4AV2RbvD9
X-Received: by 2002:a05:600c:3f07:b0:4bb:d92a:6db6 with SMTP id 5b1f17b1804b1-4bbd92a6fc3mr47119295e9.8.1796241205886;
        Wed, 02 Dec 2026 11:53:25 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm11534345e9.9.2026.12.02.11.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:53:25 -0800 (PST)
Date: Wed, 2 Dec 2026 20:53:24 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: Re: [PATCH 09/10] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <axB3NJ9PXVomY081@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-10-mhocko@kernel.org>
 <sashiko-outbox-246219@kernel.org>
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
In-Reply-To: <sashiko-outbox-246219@kernel.org>

Forgot to CC Lorenzo, sorry about that.

On Wed 02-12-26 16:31:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: exit_mmap() delays tlb flush and MMF_OOM_SKIP across
>   free_pgtables()
> --
> 
> commit 1c8250a513b4c920254c3d354feba98a795ac23c
> Author: Michal Hocko <mhocko@suse.com>
> 
> mm, oom: add rcu_barrier before hiding victim from the oom killer
> 
> This commit adds rcu_barrier() before setting MMF_OOM_SKIP in
> oom_reap_task() and exit_mmap(), and moves the MMF_OOM_SKIP update in
> exit_mmap() after free_pgtables() and tlb_finish_mmu().
> 
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index ec55ccbb88055..8974405faf490 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1317,20 +1317,8 @@ void exit_mmap(struct mm_struct *mm)
> >  	/* update_hiwater_rss(mm) here? but nobody should be looking */
> >  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
> >  	unmap_vmas(&tlb, &unmap);
> > -
> > -	/*
> > -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > -	 * killer will only skip this mm if it's already freed all it can.
> > -	 */
> > -	if (mm_is_oom_victim(mm))
> > -		tlb_flush_mmu(&tlb);
> >  	mmap_read_unlock(mm);
> >  
> > -	/*
> > -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> > -	 * because the memory has been already unmapped.
> > -	 */
> > -	mm_flags_set(MMF_OOM_SKIP, mm);
> >  	mmap_write_lock(mm);
> >  	unmap.mm_wr_locked = true;
> >  	mt_clear_in_rcu(&mm->mm_mt);
> > @@ -1338,6 +1326,15 @@ void exit_mmap(struct mm_struct *mm)
> >  	free_pgtables(&tlb, &unmap);
> >  	tlb_finish_mmu(&tlb);
> >  
> > +	/*
> > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > +	 * killer will only skip this mm if it's already freed all it can.
> > +	 */
> > +	if (mm_is_oom_victim(mm)) {
> > +		rcu_barrier();
> > +		mm_flags_set(MMF_OOM_SKIP, mm);
> > +	}
> 
> [Severity: High]
> Does removing tlb_flush_mmu(&tlb) after unmap_vmas() and delaying
> MMF_OOM_SKIP across free_pgtables() leave gathered data folios unfreed
> while blocking the OOM reaper on mmap_write_lock(mm)?
> 
> unmap_vmas() clears the PTEs and leaves up to MAX_GATHER_BATCH_COUNT
> batches of unmapped data pages queued in exit_mmap()'s on-stack
> struct mmu_gather tlb until tlb_finish_mmu().  Once the PTEs are cleared,
> a concurrent oom_reap_task_mm() cannot reclaim those pages from the page
> tables either.
> 
> free_pgtables() then runs under mmap_write_lock(mm) and takes sleeping VMA
> and rmap locks (vma_start_write(), anon_vma->root->rwsem in
> unlink_anon_vmas(), and mapping->i_mmap_rwsem in
> unlink_file_vma_batch_final()), followed by rcu_barrier() still under
> mmap_write_lock(mm).
> 
> While exit_mmap() is blocked in free_pgtables() or rcu_barrier() holding
> mmap_write_lock(mm), oom_reap_task_mm() fails mmap_read_trylock(mm).  After
> MAX_OOM_REAP_RETRIES, oom_reap_task() sees MMF_OOM_SKIP still clear, emits
> false "oom_reaper: unable to reap pid" warnings and lock dumps (regressing
> 97b1255cb27c ("mm,oom_reaper: check for MMF_OOM_SKIP before complaining")),
> and sets MMF_OOM_SKIP while the gathered data pages in tlb are still
> unfreed (regressing a35b6312255d ("mm/mmap: free gathered pages before
> MMF_OOM_SKIP")).

OK, my primary intention was to delay MMF_OOM_SKIP primarily. But
dropping tlb_flush_mmu seems just pointless (well, just to save one
branch in the exit hot path) and it can actually do more bad than good.
I will fold this in

diff --git a/mm/mmap.c b/mm/mmap.c
index 87b081f85370..0b19c720473a 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1313,6 +1313,10 @@ void exit_mmap(struct mm_struct *mm)
 	/* update_hiwater_rss(mm) here? but nobody should be looking */
 	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
 	unmap_vmas(&tlb, &unmap);
+
+	/* Free batched pages during unmap_vmas ASAP for oom victims */
+	if (mm_is_oom_victim(mm))
+		tlb_flush_mmu(&tlb);
 	mmap_read_unlock(mm);
 
 	mmap_write_lock(mm);
-- 
Michal Hocko
SUSE Labs
