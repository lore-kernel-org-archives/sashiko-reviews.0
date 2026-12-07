Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638629;
	b=1xgC8mbAbE6uHLEw2U+D0sVpdCFhE+WL21RlUHT3S5JZ+AsQL8tszQBT/+YzS6h0t2L1
	 iaV48kmUztrl4xsL3kwE2Lt4DGCO4tB9+Sy3wurvD0Kyi8waP9LPWHAZ437QmtCjlPKkJ
	 54gy3FYW0sG4HIoWjjciUSr+b5NrSXotlrVr4f+2YorxXQu1XcAiPJvT0pclysE6/VMqi
	 2hTpuFsD8b0S1nd1/K113nsbTqv9a+ppUzid1yrpXoqsU+xTuuC18lsfMoQA8Yq1ueE0M
	 tibdy3HdX9W9idnNe/qVpYFS7g2/digi8sGGRSY6RzSCZ/GasI/tyYtRm3vJ5/EmUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iw+75pZgRraV43KGyiKRsPwd6jvw9VWDffnqOhvCa3A=;
	b=VKFaKaVucP3bzRlwI6A1iUtkudURc5m9n64dc0bG89gcIQsq1XwQ+8dgu89LZAXUlgky
	 icnxqnXIn0kc027fF/pIlp5bEZcSsbxtka1F0bIY8Lq+HmPHRMZB4H+sgyUG9z0F0G8WF
	 yxvBtvEz9NFuyL4KBxRaYQz5DChf3ETjb/UKcFOf1JV1CasRTudKQdvqDPWV1gLGJz2Of
	 nnOCOpZHRPVNF+QDSrUD663WIZqwwz5h1HCxQxuhUu+QZEd9Kfv1m3d32K7U4c76D2MF7
	 MIzhFKMJvdyoaS2y0lcBYLNSWeneUNEisSDZdFIt2PFqomLIV4KSDb7/vcuLN7C7meQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C7/sdoLY";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F4A606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 10:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7/sdoLY
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so23049735ad.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 02:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638628; x=1797243428; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iw+75pZgRraV43KGyiKRsPwd6jvw9VWDffnqOhvCa3A=;
        b=C7/sdoLYn4cKkYlJfMQkI1bWHZC+TE4wvIpq9IT4IJORZKThE4DK1FoVWivRdPggI7
         qmUg7R4yEuH1GWYovxW3UBX1f/lXAslKjOnH/tsXarA5g8TrNUisRhV5VhNmEh/tGV3b
         CshrsOJyKIYut+4Tz0JYjHX+dUHUhlD1VyaSNkD1RGnNIbB9Q4vyFuP5EaejopAVWAgN
         kU4y2gP5zZ+VBYtEyRRqa36Cp4kIFolNNG60E06l5bSdVoVb3KwCOVvqkluHiDQ8F/ea
         f12hbkMZNyJmadj+PxGeB4HxTkaOkAD2h3WCBfQAwqsc8+1FWutmtAG0yRq9IaZnyIqp
         AK+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638628; x=1797243428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iw+75pZgRraV43KGyiKRsPwd6jvw9VWDffnqOhvCa3A=;
        b=wUgxmJPt7GkN/sKRdCGVmd/KO9QiTI5tLP6XzQ6jl4FXoLUzIsFwo1ovZp08DN5L5K
         zq+KE9jhoMWjwforHd7Rk0Blq9UHXCkdpxq5vJtebjE06g4CYbVIsaOlfBaKXWiqP4BR
         gPA9zOXctbp4OBSjRm7vVN3lKTAulVaZmR547dW61uUnzNRKSBI34M/Lb9bpiP/HbyQY
         GIMiTjRlvClfQXNy3vuWaauXchjL6RMe9Ra3hprUDZIRdJPtCVxZcq9X7uwJ0YSb/00p
         479yKI/VtVaoPPOBRg5KlgMOkqtRFvBR1gdQiQjpUjhSWQ/Xmf6HiKOH7m+xYST2IjzD
         ypSg==
X-Gm-Message-State: AB4q+uFE/emYQU27nPfebBvHnRVf5Vkw1RQqsGhgVuyFm0eMd/H7yW+z
	+Hvs7eX5EPMVjASMf6rZ8I6ZzI27lFEqk1R1n5ZU88SimxaidHADC5nd
X-Gm-Gg: AZFdTZe1SIXWAZAQmv92rmmGesWbybIVkgkpLWgYw+X7K39oSDi926rRe0nj5u7EtyU
	QbGd2IDB/8yrsnnZp42Jl/ZPXX9wZPEbshVNMFSy5H26A6Ic3u90Tk5HaEc9A26B3h8wDs8SCKT
	+PSYHLuN7GGV6yTZfIO57d1aGEOyvP1D9biYwom2raWaSmIYhSCqnB/AaSrbG/RRXRC2csJdOxg
	AAXMinW4yCkc9LmOHO3Krpay+uFrgQWw00LcfJ/utixx5ve9bqSPCfpWK/oOqzRosn0iISETnvB
	7KraAuXqJkOcpgBFqTrNKuRp6Xmzh04mvrrYQMNmPVSaVI2KQSfWZciOd59WiQmu1WYVQn1UbLF
	12hz/od5/onesdQ62sYGHSvfrOTik4SVkwTyhlaYNugv3cUi91TZIOpYMjNivs5iLaiLM+F9E2d
	OqQAJqlLk79b8ZoVLFV78Kf50ERfwIZh/jyjjXbCOkD8MWf92iZrkKUpgq+CSUXoO7uYadLFOCw
	hsCAsJp1cD6hcc1Uai0X7XZmYviySTp/QHjw0CaHUGv4PUgOv81IbIu77yhWSn/eEE1oyw1bjpb
	DO1I2ht5xQApEpTbQsckuOLwzPZI8oIo0Ol1B70zPG/N9kU=
X-Received: by 2002:a17:903:178e:b0:2f1:aae1:6e15 with SMTP id d9443c01a7336-2f1ba232233mr89695635ad.60.1796638628539;
        Mon, 07 Dec 2026 02:17:08 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa28sm46593155ad.19.2026.12.07.02.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:17:08 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: zhaonanzhe@xiaomi.com
Cc: sashiko-reviews@lists.linux.dev,
	akpm@linux-foundation.org,
	axboe@kernel.dk,
	senozhatsky@chromium.org,
	minchan@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	usama.arif@linux.dev,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	ying.huang@intel.com,
	surenb@google.com,
	ryan.roberts@arm.com,
	kanchana.p.sridhar@intel.com,
	wajdi.k.feghali@intel.com,
	bala.seshasayee@linux.intel.com,
	terrelln@fb.com,
	baohua@kernel.org,
	zhengtangquan@oppo.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RESEND RFC PATCH v5 4/4] mm: swap: allow direct reclaim for synchronous multi-page swapin
Date: Mon,  7 Dec 2026 18:17:00 +0800
Message-Id: <20261207101700.2842745-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-252069@kernel.org>
References: <sashiko-outbox-252069@kernel.org>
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

> Does setting __GFP_RECLAIM here override the THP defrag policy?
> With defrag=never or default defrag=madvise on non-MADV_HUGEPAGE VMAs,
> vma_thp_gfp_mask() returns GFP_TRANSHUGE_LIGHT to avoid stalling.  Adding
> __GFP_RECLAIM enables both direct reclaim and kswapd wakeups, running
> synchronous reclaim and direct compaction in the fault path.
[ ... ]
> Can unconditionally ORing __GFP_NORETRY regress order-2 swap-in for
> MADV_HUGEPAGE VMAs?
[ ... ]

Yes, this overrides the THP defrag policy, and that is intended. When a
large folio swap-in falls back to smaller folios, the data compressed as one
multi-page object can only be read or written partially, which is costly in
zram. So for these orders we want the allocation to succeed, and that needs
both direct reclaim and kswapd, hence __GFP_RECLAIM.

__GFP_NORETRY is not needed, so Nanzhe, I suggest dropping it. This also
avoids the regression for MADV_HUGEPAGE VMAs that the review points out.

> Should generic swap cache code hardcode order == 2 for zsmalloc multi-page
> compression?
[ ... ]

The swap layer cannot see the zram/zsmalloc macro. Nanzhe, I suggest using
"order <= PAGE_ALLOC_COSTLY_ORDER" instead of "order == 2", which matches
the maximum order zsmalloc supports.

> Why is the order-2 adjustment inside the else branch of if (mpol || !vmf)?
[ ... ]

This is only meant for anonymous memory. Nanzhe, I suggest stating that
explicitly in the comment and commit message. shmem is left unchanged, so
the NUMA=y / NUMA=n difference does not matter.
