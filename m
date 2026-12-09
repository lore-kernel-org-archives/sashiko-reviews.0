Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839940;
	b=KIs6/zDwXoxUumGTyl8FVOxVpZpiUT5zY7bul2pazgJKozRAGoCNqhn7EHlQcmHhfPMb
	 KyZlj8CIGkY+V2lS6WJUPJiRCbDWVmV7jJJqVPcCB5sA8zmOZemRr2F3WIP++WIyoqEbF
	 PqM5yoV1mNvbdezF8wMbIkxBoFtkUCNYEIk65OyY/xtCpCgDUgNZU4ZuscD5gadF/etOi
	 Za8RMRdYFrdAuGuNiSG4n6EF3t0WS/X9TSA1bII4V/yeM4VkycLlUxqPxX4K+nASFFrYp
	 RIGtc72CfL6HX+/Qd41mm9fXyzPvVW280UWyUExRJhH+wyMBK7jxCFebtWtJ+gyy8wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
	b=qc+kZzwDoJa3+wMHKrjWQbGXKGiyGzK24wzBhoZ9AtfWtkkVqLiw+gSh2K0HOIrN8lVu
	 pJz6ptR/lvgteEC16/eURCJzM7gjOKINJMnSHFX+GF2E8URfevf6IaHj0jhPGOd13Kj+c
	 SELYo757QMdG/J+KhO454yNuTEiN2M5Cgz8S6DxhEV3N3PVX7kUkcGchVAU62E7/rGRXl
	 T85pqIcLiKzVfzD4cnsB4OAth1L0K0Juu8+Xtv/sYqxu/1ejdRU6LUUsnV/SOC67ba+Ly
	 8D6wqFqMjzkuPV9JaNbrIu71C9WWzW8ec7HaNyadK8jtUEYQTJTsbcMdbuQF2ztflwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dD1OaRcB;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D161C606A325
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 18:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D161C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dD1OaRcB
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso8703235ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 10:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839939; x=1797444739; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=dD1OaRcBUsP8HTUmwEeAT5gI/7egUBx9pzbF1WkNhQYqme7ZJVQn4preKkkJ8zUhII
         xWsr8cpovV/yO8JfwZY4elASZ8HOviXaMTODWNB7yS2+2FLeCYPD6qffJjhanOWgLCw+
         uVTxfy7xse1o//V+eXMRowkswSoSk5Lh66CaVJ02pVsTV3gVamXhLBsQOW7pUdKIQGz/
         m54xRKuotCKS2U5UZB9blE3T2KJw20na8gVrYhAJfd51duEUmBKs/JuPEJDrgv3NFl34
         u4pdqNb8EZwQH9PgtnkJ/WMvOlQbTtWyMPKuUicArDFfaNsX+/VVUnOIUzeuy1o4okcx
         evNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839939; x=1797444739;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=RStQXloyxcj4FNfwZ68Pie6WNd8gmiXSNV+zJCZM04n2bfHVLmMVgtIbaIgqZBS42K
         38jwjdRhmkdJ6JPRvoPMATx7eYxi7jw4X9agak2SrPgfr0kJVXcF8b5sFCiMZ4b5aL/u
         IbHOXxi0PO+wbHyRAvX4xlMi28jmxDkeR7Yw1Y/I6N72zCD9k629cpBknu1YI7t7vE63
         F6r1bNByejSVKakMs57E26wC75IGBHmnqj/NS93Ov91TAj/cWOxFFAVaxLZwnh3mDr1+
         I53XC5Zyh1VGrMSKSVKgItH3alWj0vnK6+Z81z0me7+B+neqn8UkFVi8UBTfC2v9r+KT
         cclg==
X-Forwarded-Encrypted: i=1; AL+hErE+EwWo3oUbnBHVvzg73QVt+wlbP7//ZMYypBduds4fVyfYOsmGneZXP063/7JAJgIUhNHOaSr/SYjs6lJYTn0=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5GTvZBxytBgg8HRKXY3VPL1iM1gOprZdqEaP4C38uD4yJjPo2
	To0WWwaoiToDRA5nslL3+BzuVylAKyEmhoyJqWv3eCgToR8GsysYAOqz
X-Gm-Gg: AZFdTZcGy5MKQGy4zBdidlXjC7S4It2geu5+xW3LBba+DHuEqAnxcjfcueH0vDi6Smx
	XwE6cUndlEPepXxme3TC7TDneAnpJMlkE095jTw2VHGunhHl30OXNcdasfR+cbBy1t476vDFeLD
	ZEjSdncnCGbecJJAIBVT94bHKGaaU3WiXfKzthHJIhW1W2lQZNSaDkcq578eoGojOe3ii1kuEz4
	zv4T2drzGJRRI84+Ag4SMd6WCGpbTKmFB7zSSovYMd3a2FoZD6yH1vhatfSavz/114QoC7mrZMZ
	CIZi5PKFKd04l/0OA9+Iv9ZpWEIi3dV5inBH6YAHpvUs0JBAZ6rjQ+XFj0ljTz4PmTY/5roghHr
	Vfnr4tIDkp7GRd+kI1yYX4v2tl90GDOvVuXG0gKLR7HQfRJn5cuuwhP3R4NicsS2ZAb8M/8JjPp
	weA8RgAJQs6mB/OtYdjjvbU3BcY7X22QpEcYmGw8xlYiCMcakDuP0fZbhClFkNtjojG2G6v2RBO
	XzEgHI5zkCm0Q58X+6podsP9JnNecOH1NT8Ul0sLG1imiQD/1Ek0mBeLJ/qLarnyGTrlPCEKG2J
	/6MT7yiSwl867rWuWzL3P0kwM1oMUPnfPoW9TdVcFEa4lqOCDYjAtJwxCDQvsFCDJkfpagY09F0
	5wv+rZscMsLZZl0HFZ5wWCXF1PrF91aGEXqis750vGfjzzHi5mDKVKlC7W57YzHM=
X-Received: by 2002:a17:903:15c7:b0:2ef:e25e:e13c with SMTP id d9443c01a7336-2f42c34a4ccmr38929285ad.5.1796839938939;
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58fdsm22260785ad.27.2026.12.09.10.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 05:05:44 +1100
Subject: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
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
Message-Id: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6DIBCF4Vcxs+6kXlJa+ypNF4ADTiNoQEkT4
 7sX6vI/Ofl2iBSYIjyrHQIljjz7HM2lAj1Kbwl5yA1t3YqmbWp0DgfpZo9Sr5wIDU8rBXR2Chv
 2qhN1d+u1uD8gE0sgw98//3qfHTf1Ib0WszyUjIQqSK/HMjl3PSVjMfVwHD9ZmztqoQAAAA==
X-Change-ID: 20261210-mm-damon-active-filter-mglru-9b360359c678
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Enze Li <lienze@kylinos.cn>, sashiko-reviews@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Kairui Song <kasong@tencent.com>, sashiko-bot@kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, Yu Zhao <yuzhao@google.com>, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org
X-Mailer: b4 0.16.0

Both the active probe filter and the DAMOS active filter test PG_active.
MGLRU clears that bit when it adds a folio to a generation, so both
filters miss folios that MGLRU counts as active.

Use the same reference count test as MGLRU's active page accounting for
folios on a generation list and use PG_active for folios on the classic
LRU. Test list membership, generation and references in one flags
snapshot so a runtime LRU switch cannot mix the two representations.
Skip isolated folios, which can retain PG_active for putback.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Reported for the active probe series:
Link: https://lore.kernel.org/r/179649087812.104716.470941636811035781.b4-reply@b4

Depends on MGLRU-FG v9 in mm-unstable.
---
 mm/damon/ops-common.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..da63f23ad1e1 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -5,6 +5,7 @@
 
 #include <linux/hugetlb.h>
 #include <linux/migrate.h>
+#include <linux/mm_inline.h>
 #include <linux/mmu_notifier.h>
 #include <linux/page_idle.h>
 #include <linux/pagemap.h>
@@ -373,6 +374,20 @@ bool damon_folio_young(struct folio *folio)
 	return accessed;
 }
 
+static bool damon_folio_active(const struct folio *folio)
+{
+	unsigned long flags = READ_ONCE(*const_folio_flags(folio, 0));
+
+	/* An isolated folio can retain PG_active for putback. */
+	if (!(flags & BIT(PG_lru)))
+		return false;
+#ifdef CONFIG_LRU_GEN
+	if (lru_get_gen_flags(flags) >= 0)
+		return lru_refs_is_active(lru_get_refs_flags(flags));
+#endif
+	return flags & BIT(PG_active);
+}
+
 bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 {
 	bool matched = false;
@@ -384,7 +399,7 @@ bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 		matched = folio_test_anon(folio);
 		break;
 	case DAMOS_FILTER_TYPE_ACTIVE:
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	case DAMOS_FILTER_TYPE_MEMCG:
 		rcu_read_lock();
@@ -596,7 +611,7 @@ bool damon_ops_filter_match(struct damon_filter *filter, struct folio *folio)
 			matched = false;
 			break;
 		}
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	default:
 		break;

---
base-commit: adde64498788d76116b75a020aa7c0f8a58327f6
change-id: 20261210-mm-damon-active-filter-mglru-9b360359c678

-- 
Aveline Noir <jm5905938@gmail.com>

