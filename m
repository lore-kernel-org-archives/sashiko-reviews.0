Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327429;
	b=uOsil3VVEaQxnt93HZVBcp52BBDH/lYBiMLJ59KsguE9GYxpckzrRhTaXFAa2plCUwke
	 HNfxE7h8IWsbVsuJlDYN6K+lNwB7pttS1LfaEx072VqPrtb/oTDcXACC5GqjYXR6X6gF5
	 3K0QKOtmrjshzMZPHOJHq5c6akWP3HkwYMBpOKaHoh32TdZtzS6cEEeg96EUhfSzgPAu7
	 +6cN840Py6u9XThwZYa4ij4dNzkEGTHhG7DFNpIdNPP6hDxuSEHer1dLhE2xuAM3wL5F5
	 Oq82QQH7X9HWrUip21rsogTjhjjH9tN4mBTHVFuI5AKwVmbGE/x+sLJfVQqGvZsMFCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327429;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pTpQ97e7yEt4CjtOetMYR+RQ333EIVghDrr7lGOpHjo=;
	b=qb25J2mWNuLEQ5aPJkK0WJV1ikx0BmyCsLeqHIQHe6+R80H+JSsl0gVaJftL0Bz1Lj3I
	 PqY+w1T/nGA9yk3IDeSTRCty3k6SVjNWfDpsvrwsEeq93w+EGncMrJdo79WLxz83sa36O
	 Va4X6XkQz6Vkubis7XZZL7BICn0N14rC6ay8abiTtbdSC73NUdFq9+x2dxJN3LaWVjDNX
	 beKC+vMLCZiAeNlC8yKc2WQqAJbI+JzHbgkORUt8LOjncXSn45IziltL6eq7o+lGxE3U+
	 osYqnsKyRH6ZqLb1UNzcPB344DN5UtQODk80FceU8jjHHQw45yrVUY59n8nshumW2jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=cJqE5xg9;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=MkPMzEKz;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DC4606A330
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 19:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DC4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=cJqE5xg9;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=MkPMzEKz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796327427;
	bh=22AQvFvq8yUb+v19xiWnZen005JzgYUQj7Ub0eVDJGE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=cJqE5xg9GQQwyBaqGujzlo16mWc3OlPlISsETQikhvekASGf5HKQD4PH0Jjmcdyg3
	 I1ueBQDJHnmI3te+Zfg+QdB06biberSdtWoapkOIPHXjjgRT6uvOQQnmiZfDrPsW9K
	 2XOF5J+JQM7cIc8djTA4oIQlSCLjQMbiJR8EqDuM5E3lRplqN/YZpvQy+i2XuxblWj
	 UpIk8x7eObzLVCzez+A181NW/mU9vfqNtM6yFRS5flTfIQT2CWqqhkU07RoYvW+89N
	 NkZIVK9LZsneKRT1cmmLx/15ncWjq3DngYyJuNV5PaclhriEVCL9923C0OIWCehZBN
	 LDzb5/fmIf6Bg==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id U8iAF+S0SD2tm1v8v2Ip+A
  for <sashiko-reviews@lists.linux.dev>;
  Thu, 03 Dec 2026 19:50:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796327427; bh=22AQvFvq8yUb+v19xiWnZen005JzgYUQj7Ub0eVDJGE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=MkPMzEKzBGFwCBcfwSRCta4RrWWJyhKWtjRcNn6+U8KkLSiGnakK1qn0FNENfx6Za
	 WOYiq/El1nEglPCKc95wThLWq1LPlJxXk/ubB8f9sogzwahxB4bGuhDr1TlZ0EnlN/
	 U9AYhu9IpV43bdIHmMx/xhZ0Qgfccez49gJ0ZGJ/hq/DoVHD4ngeX/JJWk5AvP6Eew
	 ywQNJThP+G0jbYo1wVvPWQLWNDjmQV7e5uBPfKIqE5NtsBNKQYubxhZKdsSnXTiJjT
	 Y5s68d/fYblXbFkkssRjNo2GfsNYpJIr7VswlE4gaN1eqwFm6Iy9yPapX2UPxClDj3
	 T1PsPV0WR35pw==
X-Session-ID: 048kmF3PTcatRietRvzBOg
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: VZblKoMlFqJZ+HmrKog9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 048kmF3PTcatRietRvzBOg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 19:50:26 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Song Liu <song@kernel.org>
Cc: Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] md: validate v1 dev_number while loading superblock
Date: Fri,  4 Dec 2026 04:50:26 +0900
Message-ID: <179632352675.3850376.17102584105921885328@skku.edu>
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

super_1_load() copies the v1 dev_number into rdev->desc_nr without checking
that the descriptor exists in dev_roles. A sysfs-configured array can reach
super_1_sync() without super_1_validate() and index beyond the role array.

Reject an out-of-range descriptor before publishing it in the rdev. This
also avoids treating a normalized negative descriptor as a spare and later
indexing dev_roles[-1].

Fixes: 31b65a0d3894 ("[PATCH] md: set desc_nr correctly for version-1 superblocks")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Reject an invalid dev_number before assigning rdev->desc_nr instead of
  normalizing it after publication, as suggested by the Sashiko review.
- Correct the Fixes tag to the commit that moved desc_nr assignment into
  super_1_load().

v1: https://lore.kernel.org/all/179621082761.2397410.3913367575512805215@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 drivers/md/md.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..fe97ae811bc8 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1902,8 +1902,10 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 	    && rdev->new_data_offset < sb_start + (rdev->sb_size/512))
 		return -EINVAL;
 
-	rdev->desc_nr = le32_to_cpu(sb->dev_number);
+	if (le32_to_cpu(sb->dev_number) >= le32_to_cpu(sb->max_dev))
+		return -EINVAL;
 
+	rdev->desc_nr = le32_to_cpu(sb->dev_number);
 	if (!rdev->bb_page) {
 		rdev->bb_page = alloc_page(GFP_KERNEL);
 		if (!rdev->bb_page)
-- 
2.43.0

