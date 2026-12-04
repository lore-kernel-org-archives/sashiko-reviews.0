Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366829;
	b=AcDdXGlIiWAeuKIjR/xeMWpWVmQZulZ8BKFRq1LWIEXuBkPFHX8cnfFoSXWI1lQOiP6W
	 qshleMff0LRZnsY6o6QcfagLZ1ntESU6uGg2sHvHQUh3zadHiHm7MClVzqnC9K1PYwZmO
	 pRkoZBkHidII6+xpv9QKoX1FAFStDtNHD6xe4n9Kn+fX6I3dbI3vCLhuEReWZt0sdTO5c
	 WYDNQIe8Ad09znhc9roziTHtThPk7XotlknDN0q6SiYmfhhxF8DdazmZYrizZJxhwMn4o
	 gK12StbF8Cp8j4uLumHrNnUG3xpsx70I9vFAb1GE71DXx9MHx3AwHs65eEtLDbd72cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366829;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pHvmF+f/YVlbvyQ/sES9NHEJwRgk07HeML5YZpRH9TE=;
	b=lDyNBQi8R4oU9c5tbf7OPh7x0bmdRJRDGyu+6emDSg0KZkThGq/scotHVfm2B263ntwf
	 ecglLZvyXie/g6a/E3hJXdctqMmIQNNNnu4ILClLMAbhBSvpoTgRmd2+cnpZ0+beXXEub
	 uFeShD+DbeT70n0BRAgZ2QrJyMosEbUPAnUroJuW3bHpfvQiFW8EQuEMpRfkjBlRk4JN7
	 CZVVxwD496jUOkn1Z009HggRAiVNPFpQVghFyAYT23m1xBva/GsrwRSPK9t6CKeevFx6O
	 crHqjPwdWLPWtek5YJjf77AWNRV/VHCai8C4x5K615RtMt8vFhBiNxG0+lSlwyJvlKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=k4Oup0kx;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=tYVyZHSi;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B303C606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 06:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B303C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=k4Oup0kx;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=tYVyZHSi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366826;
	bh=Sf7NfO/jpC7izXjp6hdPrJCEiCszP77C3EEW5P5H9QU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=k4Oup0kxIjme5zG8GAB6vpax7j/2+sA0Q5Eu65xz2rIVWLX5eRCMiJw98r2yGod2U
	 5HzFZV1egejEZmh+RwLv9b6s9aL+zdBa4YdUpVVcLe5t9gutOoeU6jMho6Uk0ZzIAJ
	 6bKvMyooXfjID6O5Iuunh/tJwEY6Atuzp+kgiyWMVZaVTkqqJD400xqrzU2LW01mhD
	 tVY9fheoDkuiIfidhL9f+ikGTTdC6QzJlUxXGU9EFquqpq2rf3j/dPfm/J9yOIKUg0
	 vEblnGMlhO90NPCkCQm/IfNaz/hurmu+z9h8MDzpX1nlUtOFA758SefvEmmpABRb+l
	 fLaXNWJ5w+pkA==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id rE7rckoFQxasB620Bk1tZw
  for <sashiko-reviews@lists.linux.dev>;
  Fri, 04 Dec 2026 06:47:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366826; bh=Sf7NfO/jpC7izXjp6hdPrJCEiCszP77C3EEW5P5H9QU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tYVyZHSi1Nh3gOsifnmkn7p8uyTCP1petds8KXOaNK0czGbF/6Kt0UU6FSdIDwZE/
	 O9gPOj2SHwIHbcIUAwsLJep0sYnv/10wa1KXEA3UqALQcPpf021+U46K8W4MREcQpI
	 ycRZ7E1Euk+WBue2p3ZRkiQ5vT0r2ucltiIv6hl1XsLDVc9rnjYJtrE+emM5HaZXbn
	 TxEFLoBTMNVTMq7pimhHX+vOIkesyW0OCVMe6pYbvjApZwQxiSjO+250Q6gHTMm97a
	 qZPTfKTh4HdLpTeNGRI/0SMDXnRadoZvHo/cW2SxpheXSdbhKJm93VyWOBSNaNoND7
	 BX3+EUTYKPTAg==
X-Session-ID: gmDGjhG3TMOjqZn7pTsoZQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqKqKqMlFqJZ+HmrKotd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id gmDGjhG3TMOjqZn7pTsoZQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:47:06 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH] mm/damon/paddr: calculate action walk endpoints once
Date: Fri,  4 Dec 2026 15:47:05 +0900
Message-ID: <179636379461.1106205.7227742056101745798@skku.edu>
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

The physical-address DAMOS action loops convert the same region end on
every iteration. The value cannot change during an action walk.

Move each conversion before its loop and reuse the result for the loop
condition and cursor saturation.

Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This optimization was split from v1 as requested by SJ Park. It applies
on top of the four fixes in the v2 series:
https://lore.kernel.org/all/179636379461.1106205.17118044826561378975@skku.edu/

v1: https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/

 mm/damon/paddr.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 23a8315532b7..f18bbb808f3c 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -342,8 +342,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 	}
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
 		if (folio && !folio_test_lru(folio))
 			goto put_folio;
@@ -390,8 +390,8 @@ static inline unsigned long damon_pa_de_activate(
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
@@ -443,8 +443,8 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
@@ -488,8 +488,8 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		return 0;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
-- 
2.43.0

