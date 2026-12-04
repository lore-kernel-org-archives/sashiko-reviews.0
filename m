Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366225;
	b=tLNYZaaksXAJ/C4y+UoOOx8ai9cUM68r7wcagB2knbVtoKnM83/vv7UkWPBVhZdfqe1M
	 4dF10cZP+DcBLkv9XvL1qR8B/T36Dqs/qMhwoVcWpiik1xBd/FsM499eB+X1DFdOvjbmd
	 My6NPPcihsRIHSazO63buo71QKT2u25SoW+LnS4LhXarVne0Up21hnpAzEDpNAGN8tcuX
	 AyXzlipU1eeWrF2zpHmouKbepOEK9cOttErUYKgIoTyD/Iynh76AIR5Qez1Z8N/zeYLRA
	 0oJz7Q5NSc8bB+8tswffVAbb1Pb8T/onU9GD8uboyiNJTD0BqRERn/H9i6ooRK6znZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366225;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4AxOzfL0mbcBG8wvLAuyah5PVJouqvvLyJIV4jeFqaM=;
	b=RQEzv6Pwinl7PLQbRkBonkNyAIMqBA62LEgdpqma5xBt6KJkCngca/ZTeQwYQR0TqWKD
	 6mq9kvoCyXLc6r/lN8NdHNK0kRRJzvx9B7ClEGQQrLzDqRUqeVOyU7SIQkqlYNLT05X13
	 AEFXDmAjADanYvJX3APcyPLg7nJiAzlG4VXSsZiBKG8bh45/HE+JxJ4nkfvTAF3/OI9fY
	 mZGXjoKYTeraKpUYoTKT4l/EaxYyigvZgylLnkizRZmCGcKSjZoxcIjcYWV2umkU6CF00
	 OZm+KGh28GJLQl4v+QfTTWoDOE3CVYCNHG4JoMWG3Gi5xmR5FKwibd4huJrHh5y4++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dzHDxrwo;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=pwAtRgfC;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52103606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 06:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52103606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dzHDxrwo;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=pwAtRgfC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366222;
	bh=ZJUID7jOeQinFbFdArnGcH299MpoaN/Rc7tapQqnLJ8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dzHDxrwoL43nVNG0oND3hQraQMHRZoPWVc+J7Q/Wy27ZiZ/2KgL/N7Z7ywNY4r/c0
	 ua9OtYQrmeZ/LmHGLkpg3O5KcyedgPiZBAgG+EHQfRhABXzFx1iF8QoHPvnW5VO7CP
	 Mjscaud0lesfeazNBzepUxP0SuMcUGDMGxg/RpV4mfyrBYuHCi3+XPDqtX/PtQah82
	 BYqsdY/6Pa5KqJNXGMreejuB45Y4MluK3ee0X7NxIanpwHPzlZAgYeew9TRyoqdF9M
	 gqHV5qu+MM99kYRQJud/X39G0zM74h82EGu6uvTgwmDRBZmbp2ffCnT71RCge3a104
	 v5Lhp3UgEHQtw==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id nX0nofHHSoeCj37DvBttSg
  for <sashiko-reviews@lists.linux.dev>;
  Fri, 04 Dec 2026 06:37:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366222; bh=ZJUID7jOeQinFbFdArnGcH299MpoaN/Rc7tapQqnLJ8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=pwAtRgfCpT0toZGJlFhFqHR/LbmVHMlbpQeMlbedEqgrEhO+gyeT4mMohCpCSV9JQ
	 1rVaB7T5FJzbC1EMardYVuuumjqos/ocJpeqXf/DY8PA2/w0NTFu2EbsYqbMJHdxcS
	 8BdVvyl2io+6M+QZMeXCKhtD4G3/BvrCbFQU62Cun3K/vmJFF4KygVx+2KihedNRrb
	 f3cORssbxon88T8qyp1SoEaTV62kK0/gx7lCvhA3WFNLwxnONW9Nrb4FwPXbhThxkK
	 4YJIGecCORiRo0ZNmackJeSIAu0ZAL6kwClEbIbVISg4OPdK7sg0sCdAVnkkOhtG+J
	 HqNUqxHckdN9w==
X-Session-ID: Khe2i94RQf+3ddz3h+e3TQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZnqKqMlFqJZ+HmwKo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id Khe2i94RQf+3ddz3h+e3TQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:37:01 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 4/4] mm/damon/paddr: prevent address wrap in stat walks
Date: Fri,  4 Dec 2026 15:36:59 +0900
Message-ID: <179636379461.1106205.5105347826756235614@skku.edu>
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

damon_pa_stat() advances its cursor by PAGE_SIZE or the current folio
size. If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero and make the stat action walk almost
the entire physical address space.

Saturate each advance at the converted region end. Calculate the end in
the loop for now so this stable fix does not depend on the separate change
that hoists the conversion out of the loop.

Fixes: 01e7ee33a0ca ("mm/damon/paddr: support addr_unit for DAMOS_STAT")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 9b57f5e9cf63..23a8315532b7 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -480,7 +480,8 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr;
+	phys_addr_t addr, end;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	if (!damos_ops_has_filter(s))
@@ -488,15 +489,19 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 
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
 
 		if (!damos_pa_filter_out(s, folio))
 			*sz_filter_passed += folio_size(folio) / addr_unit;
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.43.0

