Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181681;
	b=vxGVV/YYf330dNWLf2HiuxTTrLQ70rwgIMwI50PaO6mGINESOpVBaDo9/yJUhetvCy78
	 aZ+IyUBdBsvFVvild6f2Yska9ZkX4vJRZshosi9epqD+hElQwwikPj+o2Hujo5GKQkx2g
	 CPpdPdmZpddPJgAcZ/JosjmJJx4CMU5rTTU+2WZju5WJJtyfkVlfTIv8u/HTzuMgQOAU3
	 f+gAwg7HNE7PYn5307/hSLRE9Z8nVpIRakMmFDeNYAZr/SklSb3NRF1augcy6hcSXobRV
	 9KS9bNx+W3UA4UAUoCA3ntgt3DRa9Os6FBMYXtQfeygA3sAmAJ4MzzcH2SYaBMh7PpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zXlphSeiqS7xLeDu04nl4nAq+ghpQa8hd09rSROrg90=;
	b=tKBYzosGzcsN6lQlFFOBhj6RfgG2yBGcylCgDIdFtYVn+UL1GrLI9Os1my0nCCTqL+o4
	 zT1HV2X5KongrHiDMJTpyhLquEHgIhD0NJ7u4+CK/yBXaowlgu8V4MH2jwQRtuGG3Nl+Q
	 iohPMo5KaF0RsjqbCaQhp9xa/UrBPnQwK2Ait37THgWyMix0fccq6mkgftcDrupzpg5Rx
	 00QkIoc/4oAZ1UtncWdM1Xz4wbWBZ7QOZr34tJZtkQBCqsJEeXHWq3F/UlYVi3QMLYgVO
	 qAcrSGT7yDhw7uwubV5MnClMX5Jubeo6HWIb3IEXFaHwH6zBQbLF+7h0VxyODeLgTtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CqAKGtiH;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D43606A327
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 17:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D43606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CqAKGtiH
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so1101276a91.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 09:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181680; x=1797786480; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXlphSeiqS7xLeDu04nl4nAq+ghpQa8hd09rSROrg90=;
        b=CqAKGtiHHeGBvi2X751rhiMY3feFg1T+2rc0PRgPIVjz2jXSFLmmLp8Wa2surHbQUB
         RnRKxfjBYDa8Qa0hajGGbrjddDUt/KZDG5sUWttQF+lMPGI5+C2rOP1+ymLr//IAoxlJ
         LA4Mn9vArLvb+c03Kw8qr4j7EJoWDLcHllXZbthtFwqp5tw+nQAP3cl1EjN14whKAf5P
         c3swe25zwvSNkSeX6p/MsMPSKWF6mgFiUujzX7VwMF5cWuoTtwYlr43mo5scHQ/rwbq6
         kzf/GnzKAP7Czj829DrYG9snD1t+XfnEnwiBM0d8nbfJfrqzXbRNX1j25knHsseedJYO
         CKMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181680; x=1797786480;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXlphSeiqS7xLeDu04nl4nAq+ghpQa8hd09rSROrg90=;
        b=Hiw/SofYTwtPtOyQYdGERxzjRQq2euzOq6xm9OdQLv8nTg/BQE2r6EnCDZAPKK908c
         M5e1CZe7yV2dW3RHge63wnUx2K4wSvCyuNUobcf5hsVxTsR4CH75Ck3OEQx5VCc49k8S
         cbKKa9P1j+sZ/mQaWf+AXhXZI2LCvlVrozsSMAWOFgaEOZwG8kmeOFw30zST846xYsff
         XkdrWnXciN4djVFyfGA/7rw7oLHi5gALrU6KjjGhszWpuIn7gdC+EEizXNdJGY3gqOx6
         W3kFxzQrU8HGMx7BraWK/4nqEwQ0qwklXjIjH9bXMY41GOLtWZqhHiE1H5NYcp9HbawJ
         wkuw==
X-Forwarded-Encrypted: i=1; AL+hErEsOcsJhcAm5opdW2fW/Tv+pQQJEwjUsmflD512ZHVVHItcNrXWAQSguSROnE3ZUqJxSC1nqBGnhGvAeimzluk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFPqR8fhKZ2Fg6J0EwclkHuugsyH2er/mAw35mXaU0QyB+AQ8HT
	2+74kWeNy9jmMhrxWZ2+elVg2OUbEPASmCtYmu+6pdXMmQnZ+TzspZ33
X-Gm-Gg: AZFdTZdlb8PWdIqU4U1lA//XVwXX1dgif+Jdb3bve0f00fz34IlgDBrTiNoDgEqCC57
	cqKrprQ8rVQyqbJalKKL2tL3dW3wycnNggTxpdTyjT4XLE2g6EZOuE2U8Y8p4WsXhQlJnfRjIgu
	TbgcXv15GBo1ivttntS5NP8nxqIrt9BTtr0jsFT4/2WuVmcGyQQmR3mjqr2846p5/sWueP/Yjhl
	u+7i7yPdzWg3Z6By48KKtJgPUm3uSmxScKkrTmzRialXdByVkstMgH7TWyGSYkTr2HRWLKzrwzG
	PLnWdkXhaSii4jL1nmCe6ogOSUQ5GadyNwYL+l2V/UdOUPx33pFrvG2BsWpLaaoRjL5SJZUC1Si
	okaBCpv5j65rPIkwgZgt1cnLpaGPV93YtO6e8l0g/sZtH8N0/exgntuMx+3fd2q/mlnL/mN3QPc
	yL/9GgFwPPWL7k1ZUCjCcAIzuyxkSpfAVcLtbf+2XEqgJaQGWkH286Sa3Voym5XHJFV6MLvureE
	FwwZn+KB5bwirRLXas05Qu8+Qb1bdh76LLMBRQPAxb57fVo+DM7j1eoJvSeezfxLWVuufAECAkq
	KDpYnq2B4gI8/1sOcK73F2SK4FX13PjkUjPGLAGOZjh8gyJMS3swqg1ykT3Tx+/PS11pnvQaZza
	y6WbSmy6V0Smi1+24d5AN5kBYc/OFrsMZBknsiUMI5VzqVroxh5i+ng9XSEpsbi8=
X-Received: by 2002:a17:90b:1d47:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b8e067b0b3mr3423072a91.40.1797181679632;
        Sun, 13 Dec 2026 09:07:59 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fef60sm1617391b3a.7.2026.12.13.09.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:59 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:05:19 +1100
Subject: [PATCH v3 1/2] mm/hugetlb: exclude pending charges from the
 subpool minimum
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
Message-Id: <20261214-mm-hugetlb-subpool-pending-v3-1-a44500af0852@gmail.com>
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

On a hugetlbfs mount with size= and a positive min_size=, a reservation
that fails global accounting while another task releases pages on the
same mount can leave the subpool short of its minimum reservations. On
unmount the subpool then drops all min_hpages global reservations, more
than it still holds, so HugePages_Rsvd underflows or another mapping
silently loses its reservation.

This happens because hugepage_subpool_get_pages() counts the request
against the size limit before the caller obtains global backing. A
concurrent put that counts this unbacked charge toward the minimum can
release a global reservation that the mount still needs if the request
fails, and reacquiring that reservation during rollback can itself fail.

Keep the portion still waiting for global backing in pending_hpages when
both max_hpages and a positive min_hpages are set, as Karl suggested [1].
It still counts against the size limit and is visible to statfs, while a
put uses only used_hpages to refill the minimum. A request that overlaps
such a release now fails with -ENOMEM if the global pool has no free
page, as if it had run before the release.

Once backing is available, hugepage_subpool_commit_pages() moves the
charge from pending_hpages to used_hpages and returns any refill above
the minimum for the caller to drop globally. In hugetlb_reserve_pages(),
commit before publishing reserve map entries and clear gbl_reserve so a
later region_add_limited() failure returns fully backed pages through
the normal put path. If hugetlb_fix_reserve_counts() cannot get a global
reservation, it uses one of the refilled reservations instead.

Fixes: 1d3f9bb4c8af ("mm/hugetlb: restore failed global reservations to subpool")
Link: https://lore.kernel.org/20260927170103.2381-1-kmehltretter@gmail.com [1]
Suggested-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 fs/hugetlbfs/inode.c    |  3 ++-
 include/linux/hugetlb.h |  1 +
 mm/hugetlb.c            | 62 +++++++++++++++++++++++++++++++++++++++++++++----
 3 files changed, 61 insertions(+), 5 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 1c61fe65e121..e971edad2b8b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1142,7 +1142,8 @@ static int hugetlbfs_statfs(struct dentry *dentry, struct kstatfs *buf)
 			spin_lock_irq(&sbinfo->spool->lock);
 			buf->f_blocks = sbinfo->spool->max_hpages;
 			free_pages = sbinfo->spool->max_hpages
-				- sbinfo->spool->used_hpages;
+				- sbinfo->spool->used_hpages
+				- sbinfo->spool->pending_hpages;
 			buf->f_bavail = buf->f_bfree = free_pages;
 			spin_unlock_irq(&sbinfo->spool->lock);
 		}
diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 2d06d648b2f6..683bafdb7f15 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -41,6 +41,7 @@ struct hugepage_subpool {
 	long max_hpages;	/* Maximum huge pages or -1 if no maximum. */
 	long used_hpages;	/* Used count against maximum, includes */
 				/* both allocated and reserved pages. */
+	long pending_hpages;	/* Unbacked charges (size= + min_size > 0). */
 	struct hstate *hstate;
 	long min_hpages;	/* Minimum huge pages or -1 if no minimum. */
 	long rsv_hpages;	/* Pages reserved against global pool to */
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 0c9e6a255ae4..2e43cd09be2c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -153,7 +153,7 @@ static inline bool subpool_is_free(struct hugepage_subpool *spool)
 	if (spool->count)
 		return false;
 	if (spool->max_hpages != -1)
-		return spool->used_hpages == 0;
+		return !spool->used_hpages && !spool->pending_hpages;
 	if (spool->min_hpages != -1)
 		return spool->rsv_hpages == spool->min_hpages;
 
@@ -215,6 +215,11 @@ void hugepage_put_subpool(struct hugepage_subpool *spool)
 	unlock_or_release_subpool(spool, flags);
 }
 
+static bool subpool_tracks_pending(struct hugepage_subpool *spool)
+{
+	return spool && spool->min_hpages > 0 && spool->max_hpages != -1;
+}
+
 /*
  * Subpool accounting for allocating and reserving pages.
  * Return -ENOMEM if there are not enough resources to satisfy the
@@ -234,7 +239,8 @@ static long hugepage_subpool_get_pages(struct hugepage_subpool *spool,
 	spin_lock_irq(&spool->lock);
 
 	if (spool->max_hpages != -1) {		/* maximum size accounting */
-		if ((spool->used_hpages + delta) <= spool->max_hpages)
+		if (delta <= spool->max_hpages - spool->used_hpages -
+		    spool->pending_hpages)
 			spool->used_hpages += delta;
 		else {
 			ret = -ENOMEM;
@@ -257,11 +263,39 @@ static long hugepage_subpool_get_pages(struct hugepage_subpool *spool,
 		}
 	}
 
+	/* Keep unbacked charges out of minimum-size accounting. */
+	if (subpool_tracks_pending(spool)) {
+		spool->used_hpages -= ret;
+		spool->pending_hpages += ret;
+	}
+
 unlock_ret:
 	spin_unlock_irq(&spool->lock);
 	return ret;
 }
 
+/*
+ * A put may have refilled the minimum while the caller obtained backing.
+ * Use those reservations first and return the redundant global charge.
+ */
+static long hugepage_subpool_commit_pages(struct hugepage_subpool *spool,
+					  long delta)
+{
+	long needed, excess;
+
+	if (!delta || !subpool_tracks_pending(spool))
+		return 0;
+
+	spin_lock_irq(&spool->lock);
+	spool->pending_hpages -= delta;
+	spool->used_hpages += delta;
+	needed = max(0L, spool->min_hpages - spool->used_hpages);
+	excess = max(0L, spool->rsv_hpages - needed);
+	spool->rsv_hpages -= excess;
+	spin_unlock_irq(&spool->lock);
+	return excess;
+}
+
 /*
  * Subpool accounting for freeing and unreserving pages.
  * Return the number of global page reservations that must be dropped.
@@ -1040,8 +1074,15 @@ void hugetlb_fix_reserve_counts(struct inode *inode)
 	if (rsv_adjust > 0) {
 		struct hstate *h = hstate_inode(inode);
 
-		if (!hugetlb_acct_memory(h, 1))
+		reserved = !hugetlb_acct_memory(h, 1);
+		rsv_adjust = hugepage_subpool_commit_pages(spool, 1);
+		if (!reserved && rsv_adjust) {
+			/* A refilled reservation can back the map entry. */
+			rsv_adjust--;
 			reserved = true;
+		}
+		if (rsv_adjust)
+			hugetlb_acct_memory(h, -rsv_adjust);
 	} else if (!rsv_adjust) {
 		reserved = true;
 	}
@@ -3285,6 +3326,10 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 		goto out_subpool_put;
 	}
 
+	gbl_reserve = hugepage_subpool_commit_pages(spool, gbl_chg);
+	if (gbl_reserve)
+		hugetlb_acct_memory(h, -gbl_reserve);
+
 	hugetlb_set_folio_subpool(folio, spool);
 
 	/*
@@ -7098,6 +7143,13 @@ long hugetlb_reserve_pages(struct inode *inode,
 	err = hugetlb_acct_memory(h, gbl_reserve);
 	if (err < 0)
 		goto out_put_pages;
+	if (gbl_reserve && subpool_tracks_pending(spool)) {
+		gbl_resv = hugepage_subpool_commit_pages(spool, gbl_reserve);
+		if (gbl_resv)
+			hugetlb_acct_memory(h, -gbl_resv);
+		/* A later region_add failure returns fully backed pages. */
+		gbl_reserve = 0;
+	}
 
 	/*
 	 * Account for the reservations made. Shared mappings record regions
@@ -7163,7 +7215,9 @@ long hugetlb_reserve_pages(struct inode *inode,
 		unsigned long flags;
 
 		spin_lock_irqsave(&spool->lock, flags);
-		if (spool->max_hpages != -1)
+		if (subpool_tracks_pending(spool))
+			spool->pending_hpages -= gbl_reserve;
+		else if (spool->max_hpages != -1)
 			spool->used_hpages -= gbl_reserve;
 		unlock_or_release_subpool(spool, flags);
 	}

-- 
2.56.1

