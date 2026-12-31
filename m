Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714292;
	b=Ar4pZnnbLpPQQLN0jL9lasW/mnrQPZvAc1cIrL9IzPoDLK4m9hJzuGRcd4LHSS7j1mCA
	 38A4BG3jK8SmYup46DKNU3154CajH9eh1xJdI49Axu9a7+vSgKoYTcc/R5r6fU7HTd5Co
	 eEJq6po7qaFt25K9d/WsjDpwiyzVc+waKmJ2uf4AfgcZrWd6Ev4Q8+imRA3VgcJxEHOLi
	 5IZLvaiLLBtNOsiLZVHfXFistuPWw8qxdp//9FW6EbbxdOnZdjoVKqNVKnC2KTcS0luoi
	 xh9ecEMPvxZ/XLtC5+Ix6+fgR44I688LvzNwEgzfhJtEGtrwHGKlrMsHuaJIK+otOGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Y09JbKvfMO9UPdVenUJB22n+aeeL4ge33yWMMRFJEiA=;
	b=2ZOt16LGdSiE52i0epu9w5q1FqfvxEvJDhRpnBXx4oWVgS1jbQWbswX0uFkScCSg8zQt
	 LDkImVKk3CPPa08qFQGH3P//I+37XQpYMtaYMantDZEodMgiUhEy6GhY+w8oUSL1yehhH
	 5os81lpcei15qhQJ+56F+XduYYzgdqPaKc/wrd02Z425S0Y6A+5c2iMBZgGCqZy8/sZPP
	 LyJDNt9y32ZsWDWlqOYx+i4z89cFoBzkA4ZnrNaw0q3n4bTs2sciV8LRgamROhMN5qBU6
	 gcuNAZh17TxJ9Zq52wdjbBgMordoHXCxVoB/M2WYwK/DK9WevEmXsqq1FB0bAmIR+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VyEI5VJf;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6AE606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 10:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A6AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VyEI5VJf
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so5197533f8f.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 02:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798714290; x=1799319090; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y09JbKvfMO9UPdVenUJB22n+aeeL4ge33yWMMRFJEiA=;
        b=VyEI5VJfAbIfH8ue2WOXpaEwUE00MSzCFQ3nDoZnSEbuDSIrwxcSislW3EDkaFxxRc
         0HyQyuiPRYvvCEAWbmD+34/4vdIy/s/0GiNrAoY/tbfRG9Q67O/+RZUUqBYc3dcpfocu
         UwYWbqTouRnDQrUeOtHKfRsVX16Gn22J4d81AdZEgL7acBGII6iClu7Gb5G28sOQQxQp
         bMYzSuTV//x/9jsaMXrwy5ErD8GBZxooyy0axHuZwWuU65v7zdTLtPDWx21b06J9Yb4D
         HY4R+J723xoIYPAVzyHIgfLCfzvLmAylPsMvqp8qnK+hkctTFTlmce0L1bAeHJ8H/xLT
         Mr3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714290; x=1799319090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y09JbKvfMO9UPdVenUJB22n+aeeL4ge33yWMMRFJEiA=;
        b=Z874UPPwCGeIL7EHMQ0+km/bQ88KA3eKibtDd3NZhntmwOuia9odcjNLsfmBu1FuHn
         qAazW2XDAds6AQOsnT0H4fppvvUV3Da1Q+WNo0g0ocAYG8gjIDnarB6uNfReGXtcmDK/
         LmLgnIEM5McuYv3tILE8zykyv/7ZDuOgULrwyjbkFsMsoTqVNXMiwmS2MjAQ9Yuyd0/K
         PP0dLDSYtIonIlxwzBi3ZmHSq193CbeqKaWop/eAInRVylcfJ0N8ZdMuZ5OpO1CuyrkN
         k9j9Bei95QBt/aZC27Xqd1Em/bh1opQ44TyUvmj3I2jDOWF1yRXoXxlTkbxZRnvPICGZ
         L5TA==
X-Gm-Message-State: AB4q+uHZqhLnVJlUORWOsxRNKBAe9rg+PRbaSeUbDE9Sac/N4Jq1dpA3
	Gkg75QGaPnQtupxQS7iXwKB3DwYAuktYrfpx2A1KGZq4A8VZN5Ukm1/RTJqBprqACiKfdpjBuOh
	SQse30GQ=
X-Gm-Gg: AZFdTZfBZIORVb5o3LTi1WD7Tfl7aeexjXCZr7FwfWQORCldAQitrXkZeI/htfiMM06
	qOQb1gVVkhtCXl37eTxtT+8gVvEtyarQf7eNUC2Wqj9YfGGCVZZOJSniRBy8ZewVgIrCFj5dM3+
	ny2zdzo/bulZ17cPunolB7vqF2Td9bdG+stEdyIZvogfpln2CuBpTdACIskZT2+nasHUN1aZOXc
	/6c/bW0y+kcK1TKB6TxTjVW3cvFDErQu8az22DZ1ovDqMUJIyNhH6BTa6w12+hAYJC2yY2iu6yG
	8AxwSW9XQuyBVIXTdNoIeSNtHeQGSMBMAnuCixnOockZPMHUxwmH3CmXvSqEHKqJoewfXCxdtMl
	N7gjxTZ1oo2TQCEfvxy0eOEfgCgLntzQfUfijqLNAXIkzE1DDVy1UGAxFz+pqxSOkKyv6HgadTO
	lSTOJbLXjE24spYZj2Ljo9ojJh4/PGTd6O1qtnI1G3Bi8PlTkPIkOV2GTPHyg/A9iMDZLrB5TjF
	oLZoGc6mJW604HEkLgHj3/b/NChZen/k4/p+ym4hBrYadfGatkrj+89HJjHunpq+X1ucGG/mLlN
	SXzAj8jfL54+a4oYvhobQqvIfyvWK4ejYT7mLAybN03OH9BEqm/FAKLkAKr3mQ==
X-Received: by 2002:a05:6000:2011:b0:4e3:a4e:4370 with SMTP id ffacd0b85a97d-4f00deea025mr43971076f8f.34.1798714290449;
        Thu, 31 Dec 2026 02:51:30 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm74671273f8f.50.2026.12.31.02.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:51:30 -0800 (PST)
Date: Thu, 31 Dec 2026 11:51:28 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azYzsGozPa-4Mr_l@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <sashiko-outbox-293833@kernel.org>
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
In-Reply-To: <sashiko-outbox-293833@kernel.org>

On Thu 31-12-26 10:00:02, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> The "Cc: stable" trailer is missing an email address, which
> scripts/checkpatch.pl rejects and automated stable pickup can miss.
> Should this be "Cc: stable@vger.kernel.org"?

Fixed

> > diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> > index 886ca2fe62106..a2703af7b71e8 100644
> > --- a/include/linux/memcontrol.h
> > +++ b/include/linux/memcontrol.h
> > @@ -360,7 +360,7 @@ struct mem_cgroup {
> >   * TODO: maybe necessary to use big numbers in big irons or dynamic based of the
> >   * workload.
> >   */
> > -#define MEMCG_CHARGE_BATCH 64U
> > +#define MEMCG_CHARGE_BATCH (SZ_256K >> PAGE_SHIFT)
> >  
> >  extern struct mem_cgroup *root_mem_cgroup;
> 
> [Severity: Medium]
> Can this leak offlined memcgs on CONFIG_PAGE_SIZE_256KB kernels?

Is this a real thing?
Hmm
arch/hexagon/Kconfig:   select HAVE_PAGE_SIZE_256KB
arch/powerpc/Kconfig:   select HAVE_PAGE_SIZE_256KB

> With PAGE_SHIFT == 18, MEMCG_CHARGE_BATCH becomes 1 and MEMCG_STOCK_LOW
> (MEMCG_CHARGE_BATCH / 2) truncates to 0.  On a second 1-page uncharge for
> the same non-root memcg on the same CPU, refill_stock() sees
> stock_pages > MEMCG_STOCK_HIGH and writes 0 to stock->nr_pages[i].
> 
> It then uncharges the pages without clearing stock->cached[i] or calling
> css_put(&memcg->css).  When that memcg is offlined,
> mem_cgroup_css_offline() -> drain_all_stock() checks
> is_memcg_drain_needed(), which skips slots with stock->nr_pages[i] == 0.
> 
> The dead memcg CSS reference then stays pinned indefinitely until other
> memcgs evict the slot or the CPU goes offline.

yes, all correct. I will fold the following in
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 56bfb621034a..e9e9bef6520c 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2327,6 +2327,17 @@ static void refill_stock(struct mem_cgroup *memcg, unsigned int nr_pages)
 		if (unlikely(stock_pages > MEMCG_STOCK_HIGH)) {
 			WRITE_ONCE(stock->nr_pages[i], MEMCG_STOCK_LOW);
 			stock_pages -= MEMCG_STOCK_LOW;
+
+			/*
+			 * Odd page size configurations when MEMCG_STOCK_LOW
+			 * is 0 need to clean up the slot to not leak the slot
+			 * memcg ref. count. This should be compiled out by
+			 * default
+			 */
+			if (MEMCG_STOCK_LOW == 0) {
+				css_put(&cached->css);
+				WRITE_ONCE(stock->cached[i], NULL);
+			}
 		} else {
 			WRITE_ONCE(stock->nr_pages[i], stock_pages);
 			stock_pages = 0;
 
> [Severity: Medium]
> Will reducing MEMCG_CHARGE_BATCH to 4 pages on 64KB kernels cause an
> atomic contention regression on many-CPU systems?
> 
> On 64KB kernels, per-page workloads such as socket accounting
> (mem_cgroup_sk_charge() via sk_mem_pages(), which rounds small buffers to
> 1 page) hit hierarchical page_counter_try_charge() atomics up to 16x more
> often and trim refill_stock() down to 2 every 3 uncharges.

Yes, this is a price to pay for a smaller caching. Long run we will need
to make this more dynamic and adaptive to the workload.
 
> Commit 1813e51eece0 ("memcg: increase MEMCG_CHARGE_BATCH to 64") already
> measured a 38.5% netperf throughput drop on 72 CPUs just going from 64 to
> 32.
> 
> Folios larger than 256KB on 64KB pages also bypass consume_stock() and
> refill_stock() unconditionally, and on 256KB kernels (batch of 1)
> try_charge_memcg() never prefetches stock at all.
> 
> [Severity: Medium]
> Should the rstat update-count thresholds in memcg_rstat_updated() and
> memcg_vmstats_needs_flush() be decoupled from MEMCG_CHARGE_BATCH?

Maybe yes, but that should happen outside of this simple fix IMHO and
with some solid data to back that additional complexity.
 
> [Severity: Low]
> Should the userspace MEMCG_CHARGE_BATCH mirror in
> tools/testing/selftests/cgroup/lib/include/cgroup_util.h be updated to
> match?

Yes, it should. Is the following sufficient? I do not see a consistent
use of PAGE_SIZE in selftests

diff --git a/tools/testing/selftests/cgroup/lib/include/cgroup_util.h b/tools/testing/selftests/cgroup/lib/include/cgroup_util.h
index 5307f3bf32a0..5248f9dda8bb 100644
--- a/tools/testing/selftests/cgroup/lib/include/cgroup_util.h
+++ b/tools/testing/selftests/cgroup/lib/include/cgroup_util.h
@@ -22,7 +22,7 @@
 #define DEFAULT_WAIT_INTERVAL_US (100 * 1000) /* 100 ms */
 
 /* from include/linux/memcontrol.h, which userspace cannot include */
-#define MEMCG_CHARGE_BATCH	64
+#define MEMCG_CHARGE_BATCH ((256 * 1024U) >> PAGE_SHIFT)
 
 /*
  * Checks if two given values differ by less than err% of their sum.
-- 
Michal Hocko
SUSE Labs
