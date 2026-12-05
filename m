Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435530;
	b=Ot9MdaSuOMF6hZxidhMDSfj+xIVVimXJtYOHwxo4x2ETJ/cVqCFrTWbyrTxOTSxrInfn
	 Fy3wK9wXr5CTpk/qdc/DV/RjQGUq/sE/EWhnrcSdzCGYEEQ4fSHUoP4KZOVu079/L07VM
	 CFYbwWdOKitI3NuZUHo8wWlW9dtYTgpCThVZwQpmxHg0uei8z8k9aFCOJND5oCQdXbj7l
	 +IGEdmGei2oXEcgjthUSRg0stfiMoYFZHYceM+XD6RuoM92z2V64JQzOU0darYKI3S7pU
	 X/8mCcj6Ok1C+F5YECCQuW0SQcABbqdeITPHo1uriJinx3OyKcOi7Gc6bfZEZL4QD3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435530;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Af78uOdRu38Q/IwFXPPNuSq+YrUkpRH6S+Fs/+6ivKY=;
	b=ooiY7FAJ8gavCH9O41Ly8wxkTlHfmqH2qGqBMpZDzH2teYwhjnrJ8zwvhoTF60IEzyeZ
	 54kFEeyhqHV3Wu+tUwOjDrdv3BPvvle13seWx3xUiVEaRpttpvOUr2Iv6diAUT3MrV0oG
	 kPU7Di+EBUDTldlUbWWy/4/+1jWpIT5+P/xplgfOSGvWXG3ov7UJYebWj7E91yh4OHtHL
	 ObaxF2slwVteQz1S7WY30JgiRhssEQPzUPOhN3rIz4RY26oSBAd/IeRffBbnTIQ3Em6Tm
	 pJKQyZh/QUfEIKqHr/zhCDyHDeUOrpUbsjQZRS2bneCx0NijGt/SA85gg2KZpujOJEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ogab0qnr;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=A9449PyH;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3862B606A322
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 01:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3862B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ogab0qnr;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=A9449PyH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435527;
	bh=Hr9iS68xs+9CQBWpifkljL7PGMk+4jKjEL0vZSEAptU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ogab0qnrt2AnPArpFjxPnnK87T/xc54GI08MyuMNeoHe615wg4hnx+FmFrV27zb7B
	 3RKYBMWCnQaGGxEOXNjIpogZhrGHkhYiYCwcubEmfd73nk5jJO/2HKxhgRhYMnOa7i
	 v+wBQqnXoFWL1HNStu2zJWU4C5pUJpzPT/tb/IZcGhHUs32gK3IuvivOzEXOTVPMyG
	 WQi43wJ4fOhnsNHWYHXHp4wHTJnTkYzbP05vpKQnqN9XpuecI1AiUvCWH+tYWzG7qo
	 aLKKMPfo3u2lFVDpoxgj/8+4pPgAk1hg5hd3wFS8GKfVTauc0CuhwJFZEz/O94iwI3
	 REEVRnJGw/0Hg==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id 2s0X3wTPQV2jTycc0iJVfg
  for <sashiko-reviews@lists.linux.dev>;
  Sat, 05 Dec 2026 01:52:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435527; bh=Hr9iS68xs+9CQBWpifkljL7PGMk+4jKjEL0vZSEAptU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=A9449PyHKaNMenubYEUZfLxYVTb0UEZTxZY8sJdnuU7THThndpUgfc/QmDhUnqttL
	 V6SiM4gjBAURKBKDw+4WoBlAuoJu8UPi+UkR3CqIG2l72RTAcrS0eV0FBJuHZxsMEs
	 ygELFryP5oTTIkBDX4NRKZpL76kLuGY4ZJ7nXoxwejm7CxUGErdBEKlLjpnz7fLIR6
	 Q1w3AJtoDYNcqxn6fQbMAjVDtJdRIvIutXJfcPRWVSNLM8RzO7f1Cb4R0sx7yD6T1O
	 LUQwAFGKOWYlNrVG8txOMsYtaAGnGz7F6UOwn1aoRPVf3RpMnKfU7ojk8SG2L3ZWnJ
	 Usvt143xenY1Q==
X-Session-ID: 9ZOaqG8cTraW7u7xFKBF+A
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: sZbmFAMlFqJZ+HmXKouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 9ZOaqG8cTraW7u7xFKBF+A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:07 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 4/4] mm/damon/paddr: prevent address wrap in stat walks
Date: Sat,  5 Dec 2026 10:52:04 +0900
Message-ID: <3136b9259f618e1ac55385342ec076b39b0f67f9.1796405525.git.kyuwon.cho@skku.edu>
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

damon_pa_stat() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can consume CPU and system resources indefinitely
while accounting filter statistics.  Users cannot stop it because the
busy kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: c0cb9d91bf29 ("mm/damon/paddr: report filter-passed bytes back for DAMOS_STAT action")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 0962a246cc2d..f18bbb808f3c 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -480,23 +480,28 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr;
+	phys_addr_t addr, end;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	if (!damos_ops_has_filter(s))
 		return 0;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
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

