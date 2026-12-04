Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366223;
	b=0FjbaUQ2eJOgBg/ej1Rnj2yjyM+R2YAmOCrlucjlgMvw+RnTcaA3JVZRHkIDkIgSryN2
	 6uKesED1QQVD/Q/KcVz1Fpq0tjWjFdfRhYS869lDA1lvIcwyRKoadIkPEswIfXGIyD9QP
	 AH2AnnYt7ftcKVdtEiro5yq4LZUQxYLM4Xvgf9ouYcb4/WxWfFz2s6frHZc6InqkkGyoa
	 2FVJXliaBLaLVM6VL9hSXcyYPn3CICl1Xy+jJwfezdI+UO/sJtJsHJaSZaFg3Q06r697F
	 IEKPhLAjg8Ro1yG/ZbpEo+IojQjXfLgUxmyymRbSW/OeekBJEqwtCxsjAX/PjxYA10g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366223;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MSUYmBTM1/MyG9jel6XBz0X/UdOAsxVPsl314O1f1ac=;
	b=412KLdo3IJ/ab5dXabRSCed8apexdrlPx0P1C3RdZLcBqh/vhUnG5PjlW848zGsSW833
	 HFLg3obQI1H8ylm3c/kJY44kUeBFQCoDVmLvAwaHxU6VKXUOUjZBEioihMnK/Zy57XTIL
	 SwTa7+LNEi3qVDYDXlSUnllQL+Obao7lKgRg26uA28aNr+r4pzPIhHykQwlfKiC02J3Ar
	 38ExE3bKDp2xxld8ST66Tjq+bgBC9O0H/S6e1EIH5iEJ7jihBu5/3oodPNmUR5C2ooPfE
	 96LBTXE8vpJFKRYTdhJTbj0mpKfwApAV7UvUhC5iJCmHpqcoA9L2iuWG5HlCmCUnzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Vev3yglT;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=xiJUYrYu;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95654606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 06:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95654606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Vev3yglT;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=xiJUYrYu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366220;
	bh=Bda2OCIDNpIzRKMHUOGrVlA8Pb4nb1YKgs6tjYMoKx0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Vev3yglTHLuTaN+BW+MDOnTIdqHzi1I6SyPxl8ja6iusvsJIYj042Y8fII6ks/Edn
	 JvizG6WTViwk+tCv6GpPN1I95fjbKfOqRbw5svKkq14G4itJq/AB6SoBJBuFZJ3G7G
	 actCQkESH9C3QfUuETVWGwZLaZsKNojnXhwAZWmX3DXP49WUFadhgSMv9ZXajt7d6M
	 bxUuy6/S/tAZCNp0h2P66Lksz5yP8w1RTP19j+BSiLka26CfT8Xa15R31m9kHiuZO2
	 XYPPXJwBM2+ElfQSaHJ05XVyKog7CSNdffWqSgaENbjKIgZzXS2sQ8ytuWwwueK7du
	 jnk+OgW/AA+og==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id 1tJ380aISRWq2H8l6BgjIA
  for <sashiko-reviews@lists.linux.dev>;
  Fri, 04 Dec 2026 06:37:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366220; bh=Bda2OCIDNpIzRKMHUOGrVlA8Pb4nb1YKgs6tjYMoKx0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=xiJUYrYurqQQpntTlSgU/nbMbD5ACpslX8X/wUyocE+e32PcntCAQXuscjnI6lwFy
	 T075LH1pAEvkP0MQhnmWgUaohOJyZWU8ZlR0iH1XHPMNNTAyDOXhKDi8uexJcKfY6P
	 fAS6Nan1tAaZqT/TtqwrFIWGjpnCkXgQZMDdBfdmaxLUz1PsGxxu6Wnu/YscoTiluT
	 SudwMQDD8m0tjcd2fHATyyPMwZuXNZddEUolkakax11Scos1zOjYXwnm1CUVPgbG+k
	 ILDlZIPoTjgd2O4Lec6gkg7ZU0Q7+oF4/qi0iKA0VJB5ZrFSDxDv+oBbePMMuo//ZJ
	 5QXz2Tr4QSGSw==
X-Session-ID: AWxq18BuQIKtK+SPe0-L0Q
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZbqKqMlFqJZ+HmmKo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id AWxq18BuQIKtK+SPe0-L0Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:37:00 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Fri,  4 Dec 2026 15:36:56 +0900
Message-ID: <179636379461.1106205.2801729183986757789@skku.edu>
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
References: <179636379461.1106205.17118044826561378975@skku.edu>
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
size. If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero and make the action walk almost the
entire physical address space.

Saturate each advance at the converted region end. Calculate the end in
the loop for now so this stable fix does not depend on the separate change
that hoists the conversion out of the loop.

Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index d7e01f3fdcdb..a0a310e7bd80 100644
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
@@ -342,11 +343,13 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
 	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+		end = damon_pa_phys_addr(r->ar.end, addr_unit);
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

