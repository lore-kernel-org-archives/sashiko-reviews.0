Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435527;
	b=jX+YLpMbwCdlVHU4txXCA3hkEKeRvxxh2xUf/4sJHmxbw8QqLrXgQo7FXXxMFJnjL0u0
	 6iTsPAkJlbBivkCAWxpRnePCJwLAhq39PIyLmMx4Q0KLhsIHUj4W9dkmUy4q6TXyq5jxI
	 McYaA/aW59CYUSfYtbAJr3trAxJ2rKULvAjHnE+yymflgklSLir2OPIuZwfpJO351+9jy
	 GBwUh8EhArSHdQw5a4vO4/JGOCY2+hkr+9eO6ZP6KKWPio9wzbn6iHkRULwFUXvKGuwxL
	 8zopFQWhkyGTnUyMi32pGQgP683ojcr6UpF/LjgHy8ZpqZCZxUmB+/ZdT5WkfjUEcDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435527;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MCsHTfvwoNP7rhg3sTg9CgEA6wqmwa1FiBvTncCz92M=;
	b=PlILHxnFpJjEvkIdG2ZbbHL2Sq/EguaFCOt56v2fJfZwu3MCZ9S9r5fRSwRpb4HPL9tG
	 B28ErgOGPzh2gSVRVe0vJlvV3us4CSGJDbK7H8WWbfOEpQUNeACZiNedvGUQYEGPwnzcU
	 GYuhiKNyfCOZC8ArMdguYKHpvHXI6/WuMLkqSYEUf2W8O3ysnGJdRLRRcS5zMk0WO9Vc8
	 7IJ8DgiHz9Aoxh5vGkY8MUPp6zigb+bkKrTojY612oRzY/15elcKYvOVnxc0Sgex0Qbam
	 kuPtfIuY+gvNCHnU1Gjdz6VTNn3MUo8bzqqBdYFkhYXZEhcd2ojS/5Y7lzqrz5eHi6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=HvjLavOL;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=qJ3apEeY;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC32606A322
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 01:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC32606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=HvjLavOL;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=qJ3apEeY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435525;
	bh=k5zzONZdxwzeOX8qvHRGMJMdmlsegkS05G67nqdb+jc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=HvjLavOLvWb653JDooHKIkWndzIC9m0ZiZ1nORA++LkbJPoNYNkYl40j4tyuW/ufe
	 xGlw99GBmTnapY3aoCJnuEeJp9qpsN8Vbi31SS4E3ASfQqpZkcpsxRSqbqs3MnqKxZ
	 m8yRyo8YCjKyIe34vUkQShncbdoo43VgmuaYurDIwTukHRD3sMGYzzPFsWy0hSfnat
	 cToimKFRYC/oCxZv8YHu8+H1/RY/ngcs1y8GLPph2MA0V9vKdi4lYZtjcr6TNprIcN
	 juwOipXWqe6z0M9nkJ2t7miJ3F8GVbr3/ZCmSGuz7BElnaJF4UxYtQvXhxK1N3N0A7
	 SKWsl7sTJ2Hvg==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id K+DnQ3tjSY+7tRP8lCs6aA
  for <sashiko-reviews@lists.linux.dev>;
  Sat, 05 Dec 2026 01:52:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435525; bh=k5zzONZdxwzeOX8qvHRGMJMdmlsegkS05G67nqdb+jc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=qJ3apEeYQPVS0cGJqiXfxz9YVLbEspNeAJieOYsoJSoLIaPNQ9zQ4bL0FKw9Muc/P
	 kzyef8QXuHL6zlYMdfvLuBDti/vfWzZNI5shHnmwrCsxp/9TaxCvdR9lDzhBQm72mf
	 HtG79W09mjM28E8+4DEOJRIupwGukPLzH+ougwz1ZdkAe1+3QiD3C4O2rTzyzsfFOC
	 cdWGcetNk8KLrXVax3bejOcxMI9jOgokJmVtXdaR4P5jH62qNJjGa0qHJewOWNq9Tg
	 erOxSfcFedh9lPEronsuB7oUPp2WfnII8zbvg+O5ySShfYl+Uzlq1ifTwciQS3K6bG
	 u53e9c07YO53A==
X-Session-ID: VBlzKcjCRjmBViprLSFV0Q
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: swnmFAMlFqJZ+HmdKouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id VBlzKcjCRjmBViprLSFV0Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:04 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Sat,  5 Dec 2026 10:52:00 +0900
Message-ID: <cover.1796405525.git.kyuwon.cho@skku.edu>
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

The four physical-address DAMOS action walks advance a page-aligned cursor
by PAGE_SIZE or folio_size().  If the physical end of a region is near
PHYS_ADDR_MAX, either addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can affect unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate each converted end once before its loop and saturate every
PAGE_SIZE or folio-size advance at that end.  Keep the fixes split by the
commits that introduced the walks so they can be backported independently.

---
Changes in v3:
- Restore the impact description, including the indefinite repeat, using
  wording suggested by SJ Park.
- Hoist each end calculation before its loop and fold the separately
  posted endpoint optimization into the fixes, as suggested by SJ Park.
- Correct the Fixes tags after SJ Park noted that the pageout tag was too
  new.  Aveline Noir identified the commit that introduced the pageout
  walk.

The separate endpoint optimization can be dropped:
https://lore.kernel.org/all/179636379461.1106205.7227742056101745798@skku.edu/

The v3 plan discussion:
https://lore.kernel.org/all/179640027323.1616253.15840107925779563493@skku.edu/

v2:
https://lore.kernel.org/all/179636379461.1106205.17118044826561378975@skku.edu/

v1:
https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The sysfs test case was posted in the v2 discussion:
https://lore.kernel.org/all/179640027309.1616249.12163670586345074790@skku.edu/

Kyuwon Cho (4):
  mm/damon/paddr: prevent address wrap in pageout walks
  mm/damon/paddr: prevent address wrap in LRU action walks
  mm/damon/paddr: prevent address wrap in migration walks
  mm/damon/paddr: prevent address wrap in stat walks

 mm/damon/paddr.c | 52 +++++++++++++++++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 16 deletions(-)

-- 
2.43.0

