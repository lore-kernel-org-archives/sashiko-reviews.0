Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327472;
	b=k5w2Wqz9oXV8QiNnMxn0+imewEs8uNaq8qe05AnpcqelFgM+fzD+KzY8MSq1lcoXJZrV
	 2EnRBtA909IXNW4cQkokfEdh1GEJ4rQbKZoeJjvhyox+oNDDTcEzrz2JZL01JO6P9xGeI
	 fKenTuCL/+gb9Dlg/m1JIOY8tc6wlQTqEOWG7oIzxNdUuIuVAw+Aflb86SK++r0wl81Lv
	 PS/lVrfn2JKsslCXwb6L9/+x9USNjIdRW990ranblJG5Rkd+te5U01Y+TnF5hxoWgZS37
	 AXJwljRgGOqJ16R20XeLvdtxf4r1WxqQEG3AkvQUR0TG3chNrRBStymR1EuCdhUGVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327472;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EMqdzzjL8Bb5KVMTYZzdy2EEL07mDhFV2upb0gW59qM=;
	b=gLKkRS0oIrznJPQ4IFyn0QszvjiMY9TvP0wB6IgKRUKkVCovJ6F8Q6pIY+jCzlqAoCrH
	 jpAhiHaKB/Ycrj0ZT3/07hHtjLewYmuogB0SKUxTUfFF7jiBobJQLLJZxCrRtSstKiw9t
	 HE8R0tr8skjJU6AVYGPCo4CkO2ZNqIdlIIHL21v0PfKNO7EPWTd/HSSZBwXWgoJldZYdy
	 lqEXLWY89HpS73Pn5dg0e+DCtGkinDW9slGqCtQcwug00GTRVief3VgjATqHkbmKB1aig
	 VhzpUmPhTA1UuwhVk/nXylAR5rRAK4cxq5ag4qYn+LaR/l9yAZIalrYKspSY75FxNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="pRm/Xqmj";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=vp0d4JkX;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6144D606A32F
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 19:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6144D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=pRm/Xqmj;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=vp0d4JkX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796327469;
	bh=0UuAbmt+bUbdojnyJygWeSD2HRjx4XLRkUkA1CiEZwU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=pRm/XqmjhTJvHx09xo40o6ujm4LOBFOcfw3bRwRCd/G65XOFQLiKmMb44f1VsAZ8D
	 ANCJDuvsCYcli9d36eKGu8NAqw2xlZoZPDtjY7CrpTZvElUO+0PZ08wwPRXW5ftbeO
	 GH3bYxRx8bDkaqyKSdhRvCsPxOqi0tfsmZPzKsJiCUXx7+vpteiWCAAt5v53vfD2s6
	 +aGoiB+Fw53lBqva4ocQ8iXNGvgUF7shd3+misju6DCbd/JTrBwJmpEqvCx3alvGjz
	 LvYp26p556nti4kPmpOLA3KlNnFjkYPfnGDxneBr8DyMsPEYXe9ikzZlh7iZF6S2gD
	 9QBgXsE2sDdBA==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id 2yLFxfrVSiiPIEI5-nvttw
  for <sashiko-reviews@lists.linux.dev>;
  Thu, 03 Dec 2026 19:51:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796327469; bh=0UuAbmt+bUbdojnyJygWeSD2HRjx4XLRkUkA1CiEZwU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=vp0d4JkX8SaCGYTYDfztvWo4NSmNoEipZOg1f5l+DNJzh4ZlgWBg/hc8e5rXeaT+n
	 uMHURQ/9Dz/WXFHyTytPg882/x7Ntsz+dyOD+q+n5v3oorXIm+/ZjoJo6+CZpZwu7n
	 KvRfnExuGdNpfTSsqt2yJLs+luLqSxtAq+ZWGLrxmwMe0LE4x/p3PUwK9IrCE5wu+N
	 xzfrw6fcjHyREhzwoV8d1YpIGa2egXny5X9R5PCWy1jzeSukm9tsgwf8gz0bxwTovC
	 ky8brlxJ3ktyUM4/xohucU1hAgGm4uxTEq8lfW1vKO38cuB5udmqRRP0ojikRyRDa1
	 zbFYNoH6tEB0w==
X-Session-ID: nYsU8sPlTpePsL8Hd9q-hA
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: VdKlKoMlFqJZ+HmlFog9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id nYsU8sPlTpePsL8Hd9q-hA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 19:51:09 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	sashiko-reviews@lists.linux.dev,
	selinux@vger.kernel.org
Subject: [PATCH v2] selinux: validate primary symbol count when loading policy
Date: Fri,  4 Dec 2026 04:51:09 +0900
Message-ID: <179632334562.3849443.7476539692307740906@skku.edu>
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

policydb_index() sizes multiple arrays from each symbol table primary
count. A malformed policy can provide a count large enough to trigger an
allocator warning while containing almost no symbol data.

The primary count can legitimately exceed the serialized entry count,
particularly for type attributes in policy versions before 24. Bound the
count by the remaining policy image instead of assuming a dense symbol
table. This rejects the malformed input without excluding valid legacy
policies.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Bound nprim by the remaining policy image instead of comparing it with
  nel, as suggested by the Sashiko review.
- Loaded versions 15, 20, 23, 24, 30, and 35 generated by both checkpolicy
  and secilc, as requested by Stephen Smalley.

v1: https://lore.kernel.org/all/179621430413.2669974.16944159499886043558@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 security/selinux/ss/policydb.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policydb.c
index fe0c0792583f..9e96d8e69474 100644
--- a/security/selinux/ss/policydb.c
+++ b/security/selinux/ss/policydb.c
@@ -3015,6 +3015,12 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 			goto bad;
 		nprim = le32_to_cpu(buf[0]);
 		nel = le32_to_cpu(buf[1]);
+		rc = size_check(sizeof(u32), nprim, fp);
+		if (rc) {
+			pr_err("SELinux:  symbol table %u has an invalid primary symbol count %u\n",
+			       i, nprim);
+			goto bad;
+		}
 
 		/* every read_f() implementation reads at least 128 bytes
 		 * for any valid entry
-- 
2.43.0

