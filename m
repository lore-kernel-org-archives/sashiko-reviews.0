Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366222;
	b=qQmLJ2q7eRpbMT8Sin4fkOr3wGOTlykpGjualOhXw92aihDSp4UaZjsoBWrJKSln/Yif
	 /yzEBK2OMEec6wKg03Qqzrr1uqwa2Q3Kt3RHgp/ZNRjfnvhRAV3BfSZ42EQb+Am5L/2g/
	 ODBdzBEixCfXWH8T9P2AOlW+eNlfIx5CvgRquLUCKH4GZYipLn02HjE80AT5eZYZ+Mz59
	 4AVYZRbFLwJfD+bgvZKJPCmAkITQ9utJS1lP097b5Pe0OehkcvL2JWnscSreVZ0y8tvwg
	 w3m5pdkOiXyIUlNHZrtXhp/flgL2oEOOA+gcm3s+oGjrN/zN+71wQLo2lCYU6B6dFIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366222;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UETvF/EXqReABm5WwmMtwO4KVKIakGrN2jO+esD5QFA=;
	b=NIrHyrCcJE0fXLgvaBgZzaz2p9BnmcA3mP6meouRRi5jHVGyUMimccvqCdJlBdHuOtz/
	 gwPiZJCcc8EQi8UT+UNSYeyBuUWp4koOzh+j66pRLzNey01Fy8YTbyRyZZpHpCv4iyfDq
	 j/4EnbcyYjQGAwPb890xGiIpMyPtFE2ASv+mo/7SUSTyfqffAgV/27cbY2pwZ3BP0stNU
	 uEssdBoSx7yLrZV3eAWrMNYTkD2fLLjzsS+06VFcQYjc/+scg1wjEUS+BijCSPblvYtMP
	 mDOLkMKMVuL2LfBGUjFuyC56yZUCFLC3qsQrIRvEdkUFdIeC6pjtNtEWQhLeN7915fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=g0wiIOnJ;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=W4Y1bjP5;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F65606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 06:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F65606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=g0wiIOnJ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=W4Y1bjP5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366220;
	bh=P/LMss2UFjeqTLvT6kwXh3FpJn3t2xNzG0Obr3TPLEs=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=g0wiIOnJoQc96EsnvN3gbjuU+IAcDo6RvpFvSp42a3gyh3Lo4Ismknm+/aHbH8TR7
	 RfdmehxyOy1Wrl1+Wx79EyldsZQ5KZh3llqd8OPxZ0TRrvWOsegI+btS5F+YnyiUqT
	 u69ZjQGBC0UCBFdBOwZGvxPcWNJ9NF6bNA/vbLPoc7u8nVsoipjoFrlfp3zUEJb6hG
	 HW1frphQ4MaMkWHIea1LKc/FgJ+aJH6tAhGYDkTGeE2BymO7HZT50x6+WR76gr7ph8
	 qJ/XHHVnzsacrcWSN3nwizmv9heR9HU5uWxqbKaOmd+Y/rD6tj5aZ0e9tnTkwY2GrG
	 SKUKE2uNy6PRw==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id vq5MgGlVSIWT5zvu+bxsUA
  for <sashiko-reviews@lists.linux.dev>;
  Fri, 04 Dec 2026 06:37:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366220; bh=P/LMss2UFjeqTLvT6kwXh3FpJn3t2xNzG0Obr3TPLEs=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=W4Y1bjP5YTm6F/gEuL8vTwyG8VKX5O76SLkJMqQOCy/d83oK3e5D+xm7ixMtQCEQN
	 4c+zfOpBxM4Mh3QHvOZsao4m3Z3v1gENNML0iW3vmF8fvfogNu9iy9e4fcWBgitwMR
	 Ok/8EDhIGIoWhJSEQ4gIk3RzurgQgLQIo7BvQUC4Gpz4zkkoo10OnOtUbhV/CdauMp
	 fNRSQOt46bsiNHmL76mrRw6zF5sIht3Gw9QWM6rEDa/Oj0dMg2uOrnUb48IMRlKQOx
	 KiJZVc5d9g9+pNPWlMmnhbOwtcR3GOiTifroVNDNZ5eQLSbV7KhWK6chShr6fSfjWp
	 p0xwCtNhOusjA==
X-Session-ID: WNKCiSCuTv2uA5GETc-2iQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: edbqKqMlFqJZ+HmlKx2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id WNKCiSCuTv2uA5GETc-2iQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:36:59 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Fri,  4 Dec 2026 15:36:55 +0900
Message-ID: <179636379461.1106205.17118044826561378975@skku.edu>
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

The four physical-address DAMOS action walks can wrap their cursor near
PHYS_ADDR_MAX and then scan almost the entire physical address space.
Split the fixes by introducing commit so each can be backported
independently. Each patch open-codes the saturating advance requested by
SJ Park and carries its own Fixes and stable tags.

The conversion-hoisting optimization from v1 is posted separately and is
not marked for stable.

---
Changes in v2:
- Split the four wrap sites into one fix per introducing commit, as
  requested by SJ Park.
- Use "size < end - addr ? addr + size : end" at each advance, without a
  helper.
- Move the unrelated endpoint-conversion optimization to a separate
  patch.

v1:
https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

Kyuwon Cho (4):
  mm/damon/paddr: prevent address wrap in pageout walks
  mm/damon/paddr: prevent address wrap in LRU action walks
  mm/damon/paddr: prevent address wrap in migration walks
  mm/damon/paddr: prevent address wrap in stat walks

 mm/damon/paddr.c | 44 ++++++++++++++++++++++++++++++++------------
 1 file changed, 32 insertions(+), 12 deletions(-)

-- 
2.43.0

