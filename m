Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675258;
	b=yW3HX3xkif6vdzPMy4EkxJmDNCnRIVuhGwcc9Ja9J9MZEKBM8TZ+cKrcqW7m9q8KUKu6
	 aNUZ9UfFmq/xZOccVWkRqU7nTV9imzmye4HMRygu79N6MZRZL3F1uwNHbYsxfZ5wyvmAA
	 U+K8ALln2b3/kjvK1uPvcS3h2G00qbdg73plHBlHpdBencGQxsJHmndTujOf79JZmEaBa
	 6c2Xve1lk1bvoYA/p9CTbT58cV8GKeicnwam6SnDfMbtZFcmfk1T2wmyzN9YtNsibvd3Z
	 Iga0apaKuvcn5s/4JtxVtlhPrA+ttPwoOJI67oL0Cm/26R2BC7X42kKkVkHDaU+pFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
	b=YSWw3AHuUeGbRTE7enA0+J5Um5IL0T52g4MYIZXH9uZXmNltHBzki9LS3uIyRze93jGR
	 fKKzrbta622crfIRa5GmRfXOGs49uKZiJAtj6SoieX4M1eOP0Ehd5ETFloFgISlO5WMs+
	 krTSWecJtD+VchGXge94O1nZWxqigtw/eK9OTa/7UdHoTv7WbswRUdRbl0ivaoY+0Q736
	 +WkbrT9rf1bK5GdM57iYWL3R3GGJUz/0sVOOkgdm4ckPyIdrrsNExxfpWyDTdsm1oDk7p
	 Tptea0oVbYMdWnTSOGiPXriljUaFkTBLSGFQtedB/6qAcXqWM6BR9XwFjTwEO7guw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eykHPJV;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4731D606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 10:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4731D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eykHPJV
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so10178515ad.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 02:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675257; x=1798280057; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
        b=0eykHPJVvSM3agsGpAVCgvmGu1D0hgMwOx/ougb0b2OsfvEzZSPeAIsk4uKJV8Xo1P
         XM5/2NRJ2lvrAn4r7ygHBOr2QefX7Fai+ARVtqPJRtnHdXf3dvK7j52uV0dZpASadm0I
         KEJCZukcKThqVoaxcSWQywpLbHWgzQpK9zd3urZ1rk7+OdlAA6MdAMToGZpn24BGc13v
         +aVZNCiko36vQ5kaPuXnlbOYDHfWugnmSwLZA6OvcF3WHLLhDJ64qsslx1XvgLUtBNQB
         7/pmFHiGIPidPXJLaKvjbrMeKkijDGc+G3p7yB7c2lve4MmXWjb0UAyXOjaX4HZdWaJ7
         adSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675257; x=1798280057;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=znCyVS8MVEZJgjM9lnZn6C0aXp8bjO1/QVCq3zGgEGc=;
        b=pz0vq2+YcDNPbGdAw+iHJEy5RHTHcWwSOFBpdG2LEl1amSkn8QSTqN/d5jN5vuZmGF
         X1kEu/tPSkeut9yfRKZX6YEuS/QjFGuJXEg4qIfE2CfOU2ufAW36BIG/Ki2XD3Fa+wx3
         F9U2SrbJKXeNi5zbFN+n3ZrxV6ns2JWOCtp/kbebYx2iJ3yCIauSYj6FiUzBT6NEk8PX
         JUu/pMUyMVP1poXpmeFRXwytKO5KKpk1UbBSuDWkH7TSo8G+PYGkm1t7Zx4aMHj/Fbvm
         yozRjmH85IycKNCIGcyotLgz5rbFM+8uvWUwbSZuyeqcejgYlBwtLe+XoPkzSexLDUHt
         LA6Q==
X-Forwarded-Encrypted: i=1; AL+hErFdR5PgHxJdzNeGU9/gO1tDJAbJisozwY/UYsgIAQRCcNEjoGhVG8cA0JfnASCszXELcQ+D/wJQVNMupgFoT14=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5jGt0eaOHppu3gqTeqwlTm6XKr68qzH0xFcGCMfA2DCl2EUaf
	yPnazqu81Mn8qTRaYur+3HPnN2qIfVvX7K9HJmNgOPWKZeMKJp+MwmmR
X-Gm-Gg: AZFdTZfiQIZr6nc/noHsXERnLGlLC5eUmAT/Nh8PzPSW7WrGBGpa/TL3jPp0SIxBTM+
	0NRyhNLlfUtNSl52YvBa/nHATvPCuIW6cIQy+li/+tG/H5wSzx2NAK4MZe9lID9vOz6H6X8LFgn
	afoDZFKYOVMjmXOXrHRJ78VkdQi8vFMYth73entO8HlMbcHGA3NDga1nNZyV8Z7XKFXIvjzmjEt
	qGQ0uGabvPyVHYFqE9ctev/oVHTSGKGvYedArB/8lLPwiKoEkCziqJPbTzfCBPexID8+4xDXaUR
	5yZtRcuTL7wdjjKD/ef9HQMU1AeCZgB6+64OZR9bwDhjOa9Yb6iAkuYgeLJgl9ZaReUVdjIzsvG
	d5eYkr2soSPBhW2We3DPMt58He3Gj3i+L/wp1Qa7y19hIl15vAKqo4dWZFf4YNfUJ7FHcoXKZtn
	HzYB2Z5GkC5ggEVLsmoF0ac1s5ViBQGcfPXiZbPP1dFIP0C5X4JkZwrqNnO0m2KbVekIz4au+oY
	DZtTKSVe0AjychDHkg0/2JSIwDAUm9parbOfGpba6Faw2alJVPt7kscMAa+dk1gdTtlSc3MaBiU
	u2kzynaXT2JXnt3nR5ba8YZQFBAFlYJZ04BJ42D45jM3o3btNgfnCcrNZ0GISzFDwzUmVOCaRg3
	QXk00hYwXPnzLvIfL0TJPoVqjDCxhNqugyKxjoYKTyttORDrK9aF+PJTuqHxIMdDL1J7AfmIy+h
	JCfKvqkzSyr5wL54XwipS+vHjZoK7UTg==
X-Received: by 2002:a17:902:e5c2:b0:2f5:3332:7bcb with SMTP id d9443c01a7336-2f58cfdadb9mr10819045ad.25.1797675256487;
        Sat, 19 Dec 2026 02:14:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm973849b3a.42.2026.12.19.02.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:14:16 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 19 Dec 2026 21:10:02 +1100
Subject: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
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
Message-Id: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBBFf4V07ShT5OXK/zAs2jJADQXTAtEQ/
 t0W40qXd+bck7syR1aTY5doZZYW7fQ4+MAPEVOdGFoCXfvMeMwz5BiDMWDa3s6gehLWf3sCjud
 GFijKNK+Zbz4sNfq5W2/VJ7tZ3klNQRUIKRyBtGJQXTgZc/qRBiSgnXbTaF/7wgWD8jsG/45ZE
 BDKJC14WieizPJra4Tuj2o0rNq27Q0JIE5/8wAAAA==
X-Change-ID: 20261210-mm-mglru-clear-idle-214fb81a957d
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, 
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
X-Mailer: b4 0.16.0

With MGLRU, folio_mark_accessed() returns right after updating the LRU
refs and never clears the idle flag. A buffered read of an unmapped
file folio leaves no young PTE either, so page idle tracking and DAMON
paddr monitoring miss the access.

The page table walker and look-around also clear the young bit in PTEs
without clearing the idle flag. Clear it in folio_inc_lru_refs() and
folio_inc_lru_refs_walk() to cover them all, and in
folio_mark_accessed() for unevictable folios, which skip the refs update.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Suggested-by: Kairui Song <ryncsn@gmail.com>
Suggested-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Based on mm-stable, which has MGLRU-FG now.

Tests passed in x86_64 and i386 QEMU.

Changes in v2:
- Use folio_inc_lru_refs*() instead to also cover the page table
  walker and look-around, as suggested by Kairui and Lian.
- Update the subject and description to match.

v1:
https://lore.kernel.org/linux-mm/20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com/
---
 mm/folio.c  |  2 ++
 mm/vmscan.c | 13 +++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..38f66f67b2ed 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -396,6 +396,8 @@ void folio_mark_accessed(struct folio *folio)
 	if (lru_gen_enabled()) {
 		if (!folio_test_unevictable(folio))
 			folio_inc_lru_refs(folio, 0);
+		else if (folio_test_idle(folio))
+			folio_clear_idle(folio);
 		return;
 	}
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..b7542c7591aa 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -856,6 +856,17 @@ enum folio_references {
  * LRU_REFS_WORKINGSET independently to make full use of tiering.
  */
 
+static inline void lru_clear_idle_flags(struct folio *folio, unsigned long *flags)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && defined(CONFIG_64BIT)
+	*flags &= ~BIT(PG_idle);
+#else
+	/* On 32-bit, the idle bit is stored in page_ext. */
+	if (folio_test_idle(folio))
+		folio_clear_idle(folio);
+#endif
+}
+
 /**
  * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
  * @folio: The folio being accessed.
@@ -929,6 +940,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 		lru_set_refs_flags(&new_flags, refs);
 		if (gen != old_gen)
 			lru_set_gen_flags(&new_flags, gen);
+		lru_clear_idle_flags(folio, &new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
@@ -1071,6 +1083,7 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 			*new_refs = min(refs, LRU_REFS_MAX);
 			lru_set_refs_flags(&new_flags, *new_refs);
 		}
+		lru_clear_idle_flags(folio, &new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));

---
base-commit: 68d9de88d78d51fdc175aef5cb7b8be61336bc86
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>

