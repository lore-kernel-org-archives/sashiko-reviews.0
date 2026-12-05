Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435534;
	b=XCULDiLL+S3j/AG2rvHA6BHHAnJs31Q9Pq77BulDweO58pwajUgWlKouzVpgURPh5CtG
	 6uBNhdf1NuYWxQUlRK54NkHRFUY9UGWbRJJuFwoOf3esx4DyU7MVxaVbsdtKxy7kuhBZ8
	 kO1V3vz42X6XbjiERW0r+JkL4G1IXvgL1DQtKzqER0D2ZDNN+SIWol+TKcc6Gp1H0gAhr
	 9WtkVnJj0KW7jFJ518EckNiNo8d8/1rFRmgLt+mNkWm7A8DoEZhVKuTadjdHdD5wdlh+q
	 YeTOC9wUoD6xda4eYSi/s+ptCXS4LToxOZ5h+VdUs/d7zj3tvfql1IyMyhhrBTE87/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435534;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bJm8e10Kavl92MNbfV+Re6gRjxOAFqxUvbCPY9hDyQ0=;
	b=zzlrFi2PG2/6xwBliocqtOTG3W4L7KRWdda5fvvoWQX+9CQyL/Pv2Qsn17uoC7dbps4W
	 N4eB3wEiQdq5gmT05qEzkmjM2IV2PMqJLWtGP0PXMOlt+GA/aw4C4hLJUX6SXWvouS50H
	 touM+YZ4kIApNErwBvg7XJB9CCF6cWriOBuyTRdOiUamr5bDrOsieMNOQVa/xlPTUL8An
	 hjJDGxMsOVUPviYfqetX5AvFAWy3nPmpWz4a/SqIC/VYmIdnY8agqC5WoCKrzqeacgSvi
	 ztjtE9shunmqLkgKk+7Js5qUeNrv3znG+nCyHa3w5YJZJJNYiwFPlDpAKl68ZaovPMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oBCotdd7;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=CNWK1KHw;
	arc=none smtp.remote-ip=125.209.209.79
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1FA606A322
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 01:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1FA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oBCotdd7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=CNWK1KHw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435525;
	bh=Hvr/Ys4JpZMsL+OoFIHKjcG1kkmdrWVREkujTInAhBA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=oBCotdd7K3wRyQsBD9cpfQ3HoWK+xj4oJZsfGaIRUKljMLtYBoF4Z40VIZ0FFKmYH
	 pP6cDoFdOEk6Uk8sa8yEcOIVyVPf4L5+1baXOtGM6SoxG2ttbavWSm3OjKYD/z+Osl
	 E/amjB1eifymqUQeRyqG/wQyuJLJjYdLWgFD9VEy4h/A2eyyZwe1yeicER8DyBYipA
	 ot2mWvOXglpydauImGymI0k5QS5vTvBxN+3ommC4EvngGzTgOAilGi5rHUnNQlbKfn
	 u2sz7Vnic+rK8gBdsdmVsa5/WtMJbT059LX73tHDN2qO6JrZhbhlns0A+xbWmE+jzZ
	 hwBL8dvEcD4/A==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id M9M6hjI-SRmYNl1zaF8c2Q
  for <sashiko-reviews@lists.linux.dev>;
  Sat, 05 Dec 2026 01:52:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435525; bh=Hvr/Ys4JpZMsL+OoFIHKjcG1kkmdrWVREkujTInAhBA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=CNWK1KHwaeLrU0EgFwwTmqhNI6IJjhUhzWzO3+mSVarLTl2KchICjrP6u4YafRkVS
	 pun0RwkJX6cCTARLJ5/J17KExKTZMnOv+FebrR3PpbIKS+bT7miwzmDTs/Tvqwtkkw
	 3xH/OGof77oTvO5T/5kLuvZFrN94ilehh4hUdX3nf4Z8qXx2O42SF+erQMbsDDyjO1
	 L4RhE5+vN6i50KrtV8EILXk+6hGGaNdWD9CjafXHDCHTUkvoJbUrlH5bPluqUIXaZR
	 nLIG/zC3d7Q+9Ffx8BQ6LYqWrIznTH7+1gqUJhgGv5blHAop9m8sb4hywQswO230VO
	 OeOEoycmRDeAg==
X-Session-ID: zGdNxCvYSHOdIaVYDjOlJg
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: swYmFAMlFqJZ+Hm9Kouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id zGdNxCvYSHOdIaVYDjOlJg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:05 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Sat,  5 Dec 2026 10:52:01 +0900
Message-ID: <275875576e71303210471a0eeb945e9bc0b8e5f5.1796405525.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796405525.git.kyuwon.cho@skku.edu>
References: <cover.1796405525.git.kyuwon.cho@skku.edu>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

damon_pa_pageout() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can page out unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index d7e01f3fdcdb..dc7618faec43 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -319,7 +319,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	bool install_young_filter = true;
 	struct damos_filter *filter;
@@ -341,12 +342,14 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 	}
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
 		if (folio && !folio_test_lru(folio))
 			goto put_folio;
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -364,7 +367,9 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	if (install_young_filter)
-- 
2.43.0

