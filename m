Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366224;
	b=OMpbd45AKA8DSatUgoGtFa6LocKFeV7c2gz1gMTBXuMxhC8vE4k6PVsFg1ABf2Hw1gNT
	 mZzEnZoRRuv6JCU91PDx0RfkMqfxQMNFUW0N4Xo4aBPXiPe0svBoiI/x6UQFOFgxvJPVu
	 ZGDvk+WijScm+cZpGErGQFsEzPQX3wMFmcXIjDfc3FUNsa4zN6+UIUVfMCbTyr5l85IKB
	 yFML6CyU+R5YdMflzfamz04Oyh/59oPuc/X4fi95Q+pb4jIftbzaC2EKYqokgYlmxTBmE
	 46sNyuB7vnivGMS/SWfTgCj5PTWL6qrlZ5zX80UjUjYFd2aAUUtz/7+IoKFeRJlVJNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366224;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IF0cHlYEmTDVVwCBy+toLRUaMtF4Ad6uZj5Ug1+LDQI=;
	b=eXYGi07DNM0zIJMrvc5CuPgb1AY+06m/4ADW9qG/AlrRMeRiWz5VsdqnZxxdegQ78bcs
	 53t54w7XTrFn0awYrU6dzP04n5+/Wsm252rEYNuSaylssY3rNnJhc27vjfabrwlt0pTIw
	 iASIlSXjSerQajRbLiNDtBZf7u5AEOUx+TNVvg5mHzD9mHbN6MZW35EUhCI6VaZg8qrSb
	 mz9Fu6g/H11BSj+2WsE3DJ0lVwncf+JdrlAMRE6A1WMjnmFUiT2z4+YZJFCBIlq4J9wf+
	 dAFyc4hXwNQY+s6Vj31Fqbuj7LsbAKDp/0Ok6rojpNWL6v+69akClhHHxJ0LLTjC56Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tWKbKwEN;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=W3QTpc5A;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D28B606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 06:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D28B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tWKbKwEN;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=W3QTpc5A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366221;
	bh=eCZAFsiP+ZIJdPECuzcTIkRRe3qvM6icz3Roi2qRZ8Y=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tWKbKwENluNyJ4HQpt+NwJFi2FY/pyA3uqtW4ot6sqtZaUsXggLhcGg+vydoo6Dv5
	 R4hxUXqf6FZUyFEKjqJ6483JoaoNYT5Dei0Ef+m8cBGL/PlkTaut9tbgxRMMu8l1mG
	 NPg/LTJz+WFCnbexn4qnJYE7Axbq07DQRV6iWUTnbLz+S6AMyVjs0jHqnGUc3r9cXA
	 OGAO5Pn1iu2YVTn4OtakAVrQSCPR+qOgqy/WTJnHWkupLjz+IT2S8F1KZqrVXicj90
	 SAb3lh07VakIQvtqMxPJYSpgD0ckYQcauIg0KgKO6aEF58BHWpBH1U1GKIvQGgV+hy
	 ++M5uBv2jEsZw==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id VMNOYtI6TcG8J20aQtjVrg
  for <sashiko-reviews@lists.linux.dev>;
  Fri, 04 Dec 2026 06:37:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366221; bh=eCZAFsiP+ZIJdPECuzcTIkRRe3qvM6icz3Roi2qRZ8Y=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=W3QTpc5AU+vYxhrEeqksxrx7PMpA8KKi1C4SikG0KhW9MIUazXbe5wjl+RDoVM8SK
	 w33++zNIIaDZdDLkToATsohywAK3bb7B/5qf3z7Xvhn4/GzcCW6zNn7kOknbZ3v7w1
	 QI4fEtf7XF0bEsdAbIn8Ue7jsiLxNcqfp95mtZMLEli22U8z+n2stTGn2oIhyU75kM
	 nRZ0JMmRPdr/Lny1yryay1fjg8L7WUditX4/VBaq2YHiXaEwwlBhuW7C3I46O3N9Bx
	 p3AWYtdgbrqrYVwmkdVwz57rQogTFPRMGI9fSNgy4/XduETWOqxtXcSLkgp8xeUIto
	 QVBkrKGHM7D2g==
X-Session-ID: c7zCryZGSRClVqGIfDKS4g
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZbqKqMlFqJZ+HmmKo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id c7zCryZGSRClVqGIfDKS4g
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
Subject: [PATCH v2 2/4] mm/damon/paddr: prevent address wrap in LRU action walks
Date: Fri,  4 Dec 2026 15:36:57 +0900
Message-ID: <179636379461.1106205.8322493339496450177@skku.edu>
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

damon_pa_de_activate() advances its cursor by PAGE_SIZE or the current
folio size. If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero and make the LRU action walk almost
the entire physical address space.

Saturate each advance at the converted region end. Calculate the end in
the loop for now so this stable fix does not depend on the separate change
that hoists the conversion out of the loop.

Fixes: 51a1ebd3a295 ("mm/damon/paddr: support addr_unit for DAMOS_LRU_[DE]PRIO")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index a0a310e7bd80..ad6a6651ee77 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -385,14 +385,17 @@ static inline unsigned long damon_pa_de_activate(
 		struct damos *s, bool activate,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied = 0;
+	phys_addr_t addr, end, applied = 0;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
 	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+		end = damon_pa_phys_addr(r->ar.end, addr_unit);
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -407,7 +410,9 @@ static inline unsigned long damon_pa_de_activate(
 			folio_deactivate(folio);
 		applied += folio_nr_pages(folio);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.43.0

