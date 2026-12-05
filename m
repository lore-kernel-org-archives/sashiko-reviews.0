Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435528;
	b=PBblNxIJZnQnVdbN7rTHJC8PfsmxfYNzhwsckyE+XckqVQNNVOoNWKQ8gLQ+Us4rhJDK
	 QTp0YCRF41M/fTa5+xFUQIeR8xauEw17apvuGCk8H8mGJjGpjgTxfGZoe11BeiIYydPrI
	 eLL/+MVZ2kLhiq000NEVTVsnYQmU49GvLzSusEjwQ8GQd2qBoEPuAPXmVQbPgUFsNnn5N
	 vnAWKkYN7BVhgRlydnL3awpTTPtgKLs/VAYdEUkjLTUrJ4n8XMFqNg7i5LKXgqpjoZsNs
	 mbJ8y+QZ5rvP/pUVGuwhd8/DgJN/n3jaSRkizq/idgAFAmCmaq3R5ddrb9POfd1TFig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435528;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C7lEixnazriH8mU4s/4bQagJnfTGihmHoXhvNJJyOio=;
	b=ZGbgM3Opxco+j1OMx/2ZYawfwFAxjZZIt+IGwl/+mMmKJn/8wVYSM8dD2Ix2UmlMwK2b
	 FuS43n5cJN6EQhDjDFjlh61afESyvDX5UyFiPRBOwxl4ItKUmJ29mm3xVF3lzY+6lFNVU
	 gMsq1l1Oi+Us7NkFyk/DAraJ5dwUI3bbaiUxSp6s29t+DYsrZMmn/0YcEFrq2vX8dQjvJ
	 r0zoJqXoU0WnJhUwRJmcbmd1ArdrfrZuWVukae1Eo64NMJgpaTG7WBbJ8/6OYzFBM+7w1
	 36xehotzSoj0l3Q5z6mCJmC7oit/Fiwg6ExDQ+W7kQ/Wk/O/U7EYyGqu4mthifYY+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=SDKdjnIj;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=QlizgycZ;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDF9606A322
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 01:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FDF9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=SDKdjnIj;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=QlizgycZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435526;
	bh=N6p//4tJbsayUcWf4A8UDQCA8h04UOPAW2GfvsgsCqQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=SDKdjnIjjtE2r0jbrGlDVpqXzlRcKj2AqNc2jS1NTlNgSPirw5pdQpIgpBXe/leA0
	 ujIe0rHYSJTBbvaUZk5bg+HsViaIwKx2ZiJrY6bFJBP6nXWlpqf2DwweUE75EUXa83
	 /zO7lPO7HEgwN2vUpqWGEdhCGMWA1uO6VDxocYJH4RtViKVNv3CJ/D0CdgyfDLrHF1
	 Pov4u89WP1ktBLmVxIQds+68z9yr2V8uRT8ks9bOUcjCmra2raWNDph8mFodIHhJkP
	 XYC2R5CwFTzoYlVSQYvvHhCer7xpzvg0ZJw+WHJH2KSRqf6PCrKYHt1W3m8W5yzsU7
	 UJw9l7eKz2Rwg==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id 7oz6ZqbVSVKAe-tkLZFDog
  for <sashiko-reviews@lists.linux.dev>;
  Sat, 05 Dec 2026 01:52:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435526; bh=N6p//4tJbsayUcWf4A8UDQCA8h04UOPAW2GfvsgsCqQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=QlizgycZ7w/yIw8THMvNFByYIMHu8hp/XiIEPUA0y22EodsKZNguowGLQqDQE9I6N
	 8Qd6fkdGbzntF1aLTSDshPb+WajwRJFLEbg/URHlnZK4ut0WwfmKr8i0EMe0O0ojq5
	 8QpiUkFtHJDLBK6/q6qJxQAA346ao7Ld3FJ0O4odKgipE9RlK1yaK7zK4UoSmKlzVb
	 4s1W5afAYZg8EaTjHdeu/tkIBNr0mm5XkQ8+4YWVZUJHgzxbzzQFenNoEjXWy3Nbr1
	 LvCdQAUDw8uhX9DM3AJv/+hF3MduxOxzfwxPq/LkSrI51V0KYfleUInOfkGu0JZSA0
	 qvHXHqJcwI/zQ==
X-Session-ID: AeLbBq8OQi+UqbtF-ZN6SQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: swYmFAMlFqJZ+Hm9Kouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id AeLbBq8OQi+UqbtF-ZN6SQ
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
Subject: [PATCH v3 2/4] mm/damon/paddr: prevent address wrap in LRU action walks
Date: Sat,  5 Dec 2026 10:52:02 +0900
Message-ID: <e5dc269f05dd1190d519ce7045963dae83438b03.1796405525.git.kyuwon.cho@skku.edu>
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

damon_pa_de_activate() advances its cursor by PAGE_SIZE or the current
folio size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can activate or deactivate unexpectedly many folios
and consume system resources.  Users cannot stop it because the busy
kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: 8cdcc532268d ("mm/damon/schemes: add 'LRU_PRIO' DAMOS action")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index dc7618faec43..a90ac8ad9043 100644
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

