Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181706;
	b=J9Og074TDAJgRlBdd4fn2LTjocPh10esmOSfdch4i6nMaeG/+oZp+V1yW2GB5vhd3qzi
	 vD4gnZyeIrQu1p8ZZyjwBCtprzi+ardXboqfPH13myYmaroyF7fPheOpVG0YtFTrc5m3r
	 xo279oOWd4C0y+VtJzz+MQKSya/VtFO6IdFD2N83MRFwoauFw5h1FS4X8dJzWkMWjOPnA
	 My03GUV+I6an2Mz01xe/tZzUVKvrV7kMlRhfoHxEnOx3Utj2pXIcD7Y2oflGfn8xeV4hL
	 adTksbB4w8oAAyUaNHCgtrV2YLpXHczw5uTFse6WDXZjWx+xT2V7hzF4EL3zx2q1XTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+rpcXSQ+oXNp+22cpvD2yOzNg2xx7Q16Jd9OChgNl6o=;
	b=gvcoYDXtq1lVjzvy73dFFW/V6AxapdguHUOqtShIh05k8+VctvtnF1ePHUpJUtyGXxdW
	 bwfKrKAB2ltDKaLx+0f8pCp9iQGLGm+lXZ7zVuTomfcmt/XZAiPnUyAI1ty0HkgXdd0hs
	 /EoOViiS9O/3eoSWyOuyPsPusTxcMxy9AqzHFZGPiDGdVdKZPNfH22fg9j6oleqAl8lz3
	 8oLRYSWqMyBL1lbNL+CjkCLrW9BywckOIcfoj8OOX/LmIpUhtGnEbBEXKmMCThZVtFPZO
	 jji+3PzVzLQejNj4ZlclpQuybJqwXyWOsBkiYJnhlcg0KBPwSatZHLKZyUJD45OVhWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qh/PXKfl";
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CCD606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 17:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qh/PXKfl
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f04824c47bso8158485ad.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 09:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181706; x=1797786506; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rpcXSQ+oXNp+22cpvD2yOzNg2xx7Q16Jd9OChgNl6o=;
        b=qh/PXKflI0tV7qALR/GU73TWnW4PR5D89iq84P720KbhPOrhlWeUR/FwYBWsAgxgRC
         X3YZxpoJ+/DZFx37L6zc2LM0Jto8NByNFmG3VyXXYxRtwj3oi9J2VStJc51A2wNeaNDa
         z8GL1EwTGYCj3FpnR7omYNAPJIAUuv6iT0RycKqxPUESMmecr/JogUQVLrGGw0DVMAdC
         eo79rB+SCf5sxzoRCUXUSuEBsw8uMKQQlWnfstG5vwx5aHlfYeU1BgJE4p5cIHtMZqLK
         mWLlF8nDw867Nl6k/A313Y3Wci45H396mFGXw/wliAfdAppNfaNIVJWFpqSIT06UkxLk
         gtTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181706; x=1797786506;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+rpcXSQ+oXNp+22cpvD2yOzNg2xx7Q16Jd9OChgNl6o=;
        b=rencmbpUjSzw+RYH+JYZDg3lSWq/Xp+DZ/n9f18zkYHfQHXqOOCyNv8Xn3ZE44BK/H
         R1efydxTVa5CK5P/xKvIt+xXOXMVTo4pZwgRRj/8SUSgMpwM++rUQBlUkLPMDgnFlv3H
         rZBVfxVzmoTfoWVa/5fMXtjwJnH2rAzFV8KqXlUeJ35m9UzNLr7Z/29cJZCaA+AxPueF
         8cIZx7/PWhuAgc5LIbfUFAlkwWGG/j0FFX2u2SIJAhWDhUN+OWTi1Duw5NSSUuJYm3U5
         HpnsdC1FK1dhR6/CbDb0SfzJS9Hwl5uAHmhklRtTunIHSswYt5eefXAXjE/WtxHT2mHj
         WllQ==
X-Forwarded-Encrypted: i=1; AL+hErE6MKHmzxzs2n/DSNqQpfNUxD+77nUvjxFtkqGqon1z0gbeM2vy9HqwM3UqhuTDGwMz3DFi9vWzIvl8GBTYWng=@lists.linux.dev
X-Gm-Message-State: APuU4Z+QE4mqkIgSQQr49W79cmwHAceieuMXBmEWBpKklmr20XmqJd6s
	d9wvm9VTLkOL4vmCBf7vem01uxLdKzU5UQwbUYkuerLRmiaE2aYAAOo2
X-Gm-Gg: AZFdTZdsZAH6GnwsinkTuMXSM0lQeghjHZROzxMfhxtu1uU9MTuwpSqKohntJagCk8+
	NK8no+kmIzOXWeB2gRJ6JCjIep3/0MvFQYEgqhTFEheGZa8+vrKa0U3GV6h8jC9z7pQefDRQxkf
	gezdtmn4aGTIytb91ZDrEemLF+D2yIZfhMU3hlA4yNoU/4Sq7PTshzzmoWyl1YG0J3jHjkYbZBr
	ObPutXMGEcITDw0nCHcV69akhPJ6wAKS82IYzrrIzKbLrzDyH7ITfrBJGMhHjQpDUyi/tbeixeU
	pzGMQZ5ejlgYZiRKP/29BameVzpj+8KiknN04dWa9cL2IBmqmzoAhlNdv2uG5+Yu8tiTT843xT3
	QFFxYrkPnFmXZEJhQl34lybTaDdlkUr9dsIR9qTVE837jBI/zx89WiMAthAF7qsGtn0ALMjhVb4
	aKI+N+VeI8VRGiPt3eZPb1ispc6bQdIyvGvx7Z8pusAEDOxmIzrGPWCg3mZ2cjUrmjtESrm/O/g
	yCibghuEkdpyzoGVeSLK02XKng6cE2n4vVctfz4q9OAOXNG/a02IqKToPq8VoPTVKJcVaoNQA3q
	M2UouSKB4fCLUWnvLtyT8iVaed1ff/FT7em/uzmgbW6jsVcsxS64k9GewgKrqd1tZQ/+6C7r3Wk
	VtSddrKPtc28jPWiFNbjvA5msMopUO/v0CbfsYONNQC2gQ9AZOJd014Hb4an09g==
X-Received: by 2002:a05:6a20:a122:b0:3e2:2234:62a with SMTP id adf61e73a8af0-42341f1c7c5mr3392144637.55.1797181705677;
        Sun, 13 Dec 2026 09:08:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm1166104a12.16.2026.12.13.09.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:08:25 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:05:20 +1100
Subject: [PATCH v3 2/2] mm/hugetlb: fix subpool usage leak on
 alloc_hugetlb_folio() failure
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com>
References: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
In-Reply-To: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Wupeng Ma <mawupeng1@huawei.com>, Lance Yang <lance.yang@linux.dev>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0

A failed hugetlb fault without a reservation permanently consumes part
of the mount's size= limit. Repeated failures make the filesystem look
full: statfs() reports fewer free blocks and later faults get SIGBUS
even though no huge pages are in use. The subpool is never freed on
unmount, so with min_size= its minimum reservations also stay in
HugePages_Rsvd.

When the VMA has no reservation for the page, __alloc_hugetlb_folio()
charges the subpool with hugepage_subpool_get_pages(spool, 1). If no
subpool reservation was available (gbl_chg > 0) and the allocation
fails, out_subpool_put leaves the charge in place, because it only
handles gbl_chg == 0. The charge sits in pending_hpages on mounts with
both size= and min_size=, and in used_hpages on size=-only mounts.

Move the rollback of failed global reservations in
hugetlb_reserve_pages() into hugepage_subpool_unuse_pages() and use it
for this case too. The charge did not consume rsv_hpages, so no global
reservation has to be returned. Zhao Li posted a fix for size=-only
mounts [1]. The min_size= case, which Karl reported [2], is fixed here
as well.

Fixes: a833a693a490 ("mm: hugetlb: fix incorrect fallback for subpool")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-mm/sashiko-outbox-266563@kernel.org/
Link: https://lore.kernel.org/20260428113037.88766-2-enderaoelyther@gmail.com [1]
Link: https://lore.kernel.org/20260923065714.20781-1-kmehltretter@gmail.com [2]
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 mm/hugetlb.c | 36 +++++++++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 2e43cd09be2c..615640c2b7d0 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -296,6 +296,26 @@ static long hugepage_subpool_commit_pages(struct hugepage_subpool *spool,
 	return excess;
 }
 
+/*
+ * Drop a charge that never obtained global backing. It did not consume
+ * rsv_hpages, so there is no global reservation to return.
+ */
+static void hugepage_subpool_unuse_pages(struct hugepage_subpool *spool,
+					 long delta)
+{
+	unsigned long flags;
+
+	if (!spool || !delta)
+		return;
+
+	spin_lock_irqsave(&spool->lock, flags);
+	if (subpool_tracks_pending(spool))
+		spool->pending_hpages -= delta;
+	else if (spool->max_hpages != -1)
+		spool->used_hpages -= delta;
+	unlock_or_release_subpool(spool, flags);
+}
+
 /*
  * Subpool accounting for freeing and unreserving pages.
  * Return the number of global page reservations that must be dropped.
@@ -3384,6 +3404,9 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 	if (map_chg && !gbl_chg) {
 		gbl_reserve = hugepage_subpool_put_pages(spool, 1);
 		hugetlb_acct_memory(h, -gbl_reserve);
+	} else if (map_chg) {
+		/* No subpool reservation was used, drop the charge. */
+		hugepage_subpool_unuse_pages(spool, gbl_chg);
 	}
 
 out_end_reservation:
@@ -7210,17 +7233,8 @@ long hugetlb_reserve_pages(struct inode *inode,
 
 out_put_pages:
 	spool_resv = chg - gbl_reserve;
-	/* Restore used_hpages for pages that failed global reservation */
-	if (gbl_reserve && spool) {
-		unsigned long flags;
-
-		spin_lock_irqsave(&spool->lock, flags);
-		if (subpool_tracks_pending(spool))
-			spool->pending_hpages -= gbl_reserve;
-		else if (spool->max_hpages != -1)
-			spool->used_hpages -= gbl_reserve;
-		unlock_or_release_subpool(spool, flags);
-	}
+	/* Drop the subpool charge for pages that failed global reservation */
+	hugepage_subpool_unuse_pages(spool, gbl_reserve);
 	if (spool_resv) {
 		/* put sub pool's reservation back, chg - gbl_reserve */
 		gbl_resv = hugepage_subpool_put_pages(spool, spool_resv);

-- 
2.56.1

