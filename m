Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233554;
	b=yLKKguk06pCOWGv8x/IEXWNIEXshdpshON9dH//AE1MeHMh2+aCXfLBquCQdw40vJiuz
	 UpZLgxQ2dryPLZmM2Hm93k2nAlPkROfoOAq92ZueFztnPyE+z1JkREIp6GD0Jlx/Vcrd3
	 OebsHsAcATg2J2byDDPasqFDOP1BE9knF6Ow1rMQI5JuCv96ZFyi9Ul5C+BaqRX0IwZtL
	 vfGfKUiiTMUcqw2L3bXizR+dTUbX3eHknPcz6eqqBsywAxGmryAZJj3qdrpnoB6Zjdds0
	 tzt8+QGGbPxD2g0XJV8a9jkMcf+422TTfaJ45mknNrHkFrSc8q5kY48ejHkOFDjWYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=La2nXZ2mhOcN2NHazrgpRhzMIsEbaiCcZX2raJL3vhk=;
	b=eMWgBbOInc6Wfuw4nPKj4Bv+gODPv4k6J9zTOiNzBsAkEbJdSWmgINb+uejoD+GiYoGu
	 50Ovf5dMtIJJ9/Tl0regglbMRgPYtv71PQceq4fUi7hLBCuWeW+f2ry6Edq273wYyAHRv
	 7p8WeSm8sI7dVLt9/xGAhBqmIsFflOZDSDvM7vHx0OWjGiuz4wnfAaHahpSbTBNqMbuWb
	 JuHckJ5o4d67i/JCNW5ASOCI1b5ebSRDxrcQjXe/2SnieopJrpPUTyGlzCxUataao65Vm
	 zTDZpfzGBGfYr196RAsww5YoawUud9FHjsfzZyK+dqTJIWFr2OFhnWO0TqVRUCGRMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Loob1E5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021FE606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 07:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Loob1E5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3971E1F01563;
	Mon, 14 Dec 2026 07:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233553;
	bh=La2nXZ2mhOcN2NHazrgpRhzMIsEbaiCcZX2raJL3vhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Loob1E5mAr8PcVfCkfurAmXBBM706CYuopMIcdeDiSYXCg72KLBlRxMW9O5GF9QLa
	 RHar7SjnSkuZ2PlONF7148Fiwkm3MvF2LUipx1xPccsOhiM7N3V++/ISi2En/umPIO
	 8ssQBsDlQ37Ix5kvAN+DLMc54SDOkMQIDN5dDOzCH14bElU0VJb2fGyGMIz7uHhIXx
	 N1qHrz1P7YsqqNKFvqG1Cd0E9hJWkrVtEZKpdnXxPWbJDXPXaX/NO830dQxkseUJ6V
	 S96sE5XgPNraF2jvrRJ4/LELY7bvwQE3gzxR9J1pGhQ71bZaplI3cFrE7mBGYnHK1V
	 hqtkvyoWosueA==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: sashiko-bot@kernel.org
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	harry@kernel.org,
	kasong@tencent.com,
	kunwu.chan@gmail.com,
	liam@infradead.org,
	linux-mm@kvack.org,
	mason@kernel.org,
	mhocko@suse.com,
	mkoutny@suse.com,
	muchun.song@linux.dev,
	qi.zheng@linux.dev,
	ridong.chen@linux.dev,
	roman.gushchin@linux.dev,
	rppt@kernel.org,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	tj@kernel.org,
	vbabka@kernel.org,
	weixugc@google.com,
	yuanchu@google.com
Subject: Re: [PATCH v2] mm/mglru: reparent without aging the parent memcg
Date: Mon, 14 Dec 2026 15:32:23 +0800
Message-Id: <20261214073223.78788-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <sashiko-outbox-267925@kernel.org>
References: <sashiko-outbox-267925@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 2:44 PM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mm: lru_gen_imbalanced() misses reparented folios at extreme
>   swappiness
> - [Medium] mm/mglru: reparented file folios beyond max_seq stranded in
>   GFP_NOIO reclaim

These two are rather extreme corner cases. I think we can address both
by squashing in the following change.
Andrew, could you please squash this in?

From 8b93f4a477c131bf1d8e768e1154aef4ed8fdf6a Mon Sep 17 00:00:00 2001
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Date: Mon, 14 Dec 2026 14:35:48 +0800
Subject: [PATCH] mm/mglru: allow drained aging at extreme swappiness under
 higher pressure

Drained aging is currently disabled at extreme swappiness values to
avoid aging the unpreferred type unnecessarily. However, this can
prevent aging in some corner cases:

- At swappiness=0, a parent memcg with no file folios may receive file
  folios through reparenting.
- At swappiness=200, GFP_NOIO reclaim may still have a scan budget for
  file folios, but drained aging remains disabled.

Allow drained aging at extreme swappiness once reclaim priority drops
below AGING_PRIORITY. This preserves the existing behavior under low
reclaim pressure while allowing aging to make progress under higher
pressure.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 78495ace6d74..cef6db0e3642 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5507,12 +5507,12 @@ static bool try_to_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 	bool need_rotate = false, should_age = false, retried = false;
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
-	/*
-	 * Avoid aging the lagging, unpreferred type at extreme swappiness;
-	 * rely on imbalanced aging once priority reaches AGING_PRIORITY
-	 */
+	bool extreme_swappiness = swappiness <= MIN_SWAPPINESS + 1 ||
+				  swappiness >= MAX_SWAPPINESS;
+
+	/* Defer drained aging at extreme swappiness until pressure increases */
 	bool allow_drained_age = sc->priority < DEF_PRIORITY &&
-		swappiness > MIN_SWAPPINESS + 1 && swappiness < MAX_SWAPPINESS;
+		(!extreme_swappiness || sc->priority <= AGING_PRIORITY);
 
 	/*
 	 * Proactive reclaim initiated by userspace for anonymous memory only.
-- 
2.39.3 (Apple Git-146)

> - [Medium] mm/mglru: inc_max_seq() resets reparented gen timestamps,
>   risking min_ttl OOM
> --

As explained in v1, there is no straightforward way to preserve the
child's timestamps during reparenting without resorting to some rather
ugly hacks.
Moreover, the current min_ttl implementation does not provide such
strong guarantees, as it does not check each memcg's timestamps during
reclaim.

Thanks,
Barry
