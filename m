Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979928;
	b=BsI45ZT15FgVGmEj/kYmHm24kEYfArE0t/aoDsyJfW4GZMfvgmjTHeCvXO5jKIntJE6l
	 SBCSdDyEmHtrD/s9/V6N2erk29wm3+O94SJ9uAPIiN+xuUwr8IggVvcOM68Pe9tkpyHId
	 3CfZ9qfVXmMr/qq13MQxRdLjDEpwt1z8BRKmWz8N6HTA2e5tHmvUgbXFdfgu5ifGpC3ZB
	 r3x4DYLnkCMJatsh+tM1s3HG7gEgje/hCLmqt6/f1HdbKMQJlRbNNBTRr9/4m3jkgKqBQ
	 Y6giHn8y/dhOlY4cjNb76fSsNbPGCu2d1k2JGFzpX1HZUK3+K+Uizk2jm5jLj4nVAiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DNgtnjp8B38Quun28G5wvJlkasJwsMYLgs77DU2bRHI=;
	b=a3kdlP5DF46HoCaP3goZ23NSSLLwwYILtE5i/uR5cBovnlWdK9ntsmHv7rdkXbt/fYwh
	 Y9QpS6CWtTqLyHhpvkAQlhY+ZcrYIvWYnNmNoSCLv4wWSU+T5ew6XpWXnt1PSwKIXNqYR
	 Ku3LUMa6QpRi65L1PPAS7slby2h+8eywHS8kf98dA8UbSHxyP+z5P9Bs6mPfj/9AZidnw
	 +U9y7PXuFlugJbbrBr0m6g1L24IvtyP2NVnW0S89OJfxvu4AjSZplQ849vRcB/EBcv2Da
	 DwgtmtO7tFL0wIBLsSOZ3bwFYfHiPMMTwEJmOuBsU4lD+QpHmMzy81rIHmjkhUtEvFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to0Qklch;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE81606A682
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 09:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE81606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to0Qklch
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f3d84bf925so394385ad.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 01:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979927; x=1797584727; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNgtnjp8B38Quun28G5wvJlkasJwsMYLgs77DU2bRHI=;
        b=to0QklchRzWzNZIBkCWnRmgs2x4rAA92ZUV+OQ4NP7ffUCKX8Gba8t9Jt41Bp41s3a
         ELbo5B0NI+DMJqrvVSMNcze0sKJLNuv4R3FxkK9DqKWIH/219rmwShffvKUMUaxdytmu
         iclOHxn4+cf4SwNirloHd7WLUfGI92p9NvkJjA6qNYyLw6MEwPcX0sceG7u/JpSiMmlR
         PltX3OfQysprgaEhA/2d50FVJiy8lVQWllWoPpQjmMf/uonSLrxHBndxj4kVFAphzpuW
         T2fZvGoNHiTqnU7SRKm+VxfveJW4rZTNbTvJDC/Y5uag/xmqCVIY622Uv54agJTqpY6k
         sCFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979927; x=1797584727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DNgtnjp8B38Quun28G5wvJlkasJwsMYLgs77DU2bRHI=;
        b=wvmda2kgsOTRHF+bJOzYXxx5GOboAVw7scwe5VTaMvJJDcvesa8geHFVU3uQqvCI5Z
         +aBS08RQ4uqsEp2CHjojOEot95Kh8javqRAsLh6iimKpQUzxWdFiuUEVXOmbiDHpeM22
         YDzY7wDvLXpwOjMhElxmEBOS+dAcUR3u4bd/frP2mWQR+ygPREUf4AbQYOjYMBvOiEEZ
         kQz3lXSZXAixRyH1Pc/0Al298d1ggHs/k4z7XFSaEabGwMyy737MV90I8M7EIauRjuDb
         Hp5qeUdq4qPg7QIlxoTC5UtoCC6mOfQTlmW0N6c26WW/EqvJusxpe5KjBK87zO4C4FXf
         tXiA==
X-Forwarded-Encrypted: i=1; AL+hErHHlivCszWMDGETRRrBuajhjBKc05YjinX4wiDnvaIBCxj3LIljHLsn21dAsrvhiJsmxOeTd/DgnbAhjcQlEBU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHT7s8B3uNWNrgbYasMK8nFcDBeV89LZTYR/Pl15YqhzLTSsI9h
	y7a7VVsCbaslgKcheAKSfBNeQBnUbZsVcVQJOMgDAacC92H6nHYe3Xqs
X-Gm-Gg: AZFdTZcGofDPdbskn6w+ngYGrmoQIZzjw8MZBIQW0/SIifw0JvlHDDT0WGPwJ0i0uX3
	6qJgzQMYSmQCqXO7TTVLB9v+cAc+/zLYCsV33K/R8qCbjeeyscHo7UhpfCv+qX1bZVSbz8xgLJT
	rxh/F1C5WyV17+hL9zGdkNBiGHCgvexaNsWidG8rqYXQPMs3FBXlKxYbU/ssTn8cfkP6SDZsZlb
	gXGPJWSVwovCTW5K4h/BYzcd+dYPTJSb5/m7mZ29TCXjAyYh7mDf4V30ov2rUf2WBB7VNCG19JN
	yg4ATTxmwooUvzuZ5rkc6cFOUJXkXXz31LaEm6FYc9mxntU5CWVq3Vaqgfe0vOmgMknqRNgTySf
	vs0LVYdrs5cjpq6q2ba3+X84AQk8sh/KBbVZEi1Qu2Dk47BRV+8S3RUYA6L5bO/KQr5oDpHYFdO
	4HhXZUHvcZLbN2drFM1PQNOa4p6xZ5cQlhZNG/Vuk1RS1RwsRbyAI/152NQ+Vp93Ih1A92QCzgt
	/487pq7VFUl+3B6BFpCUb+gyfNgzAza3EeeaMaTqdwr3TJHLCSaq7vRFYGT8kvP8ZBolrebs5px
	AgVROwATNsInTwXXh6RPniNrnFcl+4m5HnYjMHKUREUcchvWojjT+MkI8mrJeGfkmMA=
X-Received: by 2002:a17:90a:74f:b0:3b8:b72a:f171 with SMTP id 98e67ed59e1d1-3b8c2f673ddmr405698a91.16.1796979926787;
        Fri, 11 Dec 2026 01:05:26 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm2600469a91.15.2026.12.11.01.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:05:26 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
X-Google-Original-From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Ying Huang <ying.huang@intel.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: Re: [RESEND RFC PATCH v5 2/4] zram: support compression at the granularity of multi-pages
Date: Fri, 11 Dec 2026 17:05:13 +0800
Message-ID: <20261211090515.771622-1-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com> <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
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

Replying to the Sashiko review of this patch, which did not reach the
list.  The quoted text below is from that review.

> Can zram_bio_discard() free slots without holding their lock or destroy
> live slots preceding the discard range?
> 
> In the prologue, if index is unaligned and the window upgrades from
> single-page to multi-page before slot_lock(zram, head), head remains equal
> to index while page_size becomes ZCOMP_MULTI_PAGES_SIZE, computing a wrong
> offset and advancing index across the next window.  In the main while loop,
> head is computed locklessly and never revalidated after slot_lock(zram,
> head):
> 
> CPU0 (discard at index=2)         CPU1
> head = zram_slot_head_index(2)
>   /* multi-page -> head = 0 */
>                                   slot_free(0)
>                                   zram_write_page(2, PAGE_SIZE)
> slot_lock(0)
> page_size = PAGE_SIZE
> slot_free(2)                      zram_read_page(2)  <-- unlocked free
> index = 0 + 1  /* moves back */
> 
> If the window instead upgrades from single-page to multi-page before
> slot_lock(2), slot_free(2) frees table[0].handle without holding
> slot_lock(0) and destroys live slots 0..1 before the discard start.

In the next version, I will change the locking scheme so that all slot
operations unconditionally serialize on the naturally aligned head index:
index & ~(ZCOMP_MULTI_PAGES_NR - 1).

But I want to clarify the scenario described above cannot occur under the
swap subsystem.

First, a swap discard is only scheduled when a cluster becomes completely
empty, and setting CLUSTER_FLAG_DISCARD happens atomically under ci->lock:

mm/swapfile.c:
free_cluster(si, ci) {
    VM_BUG_ON(ci->count != 0);
    ...
    swap_cluster_schedule_discard(si, ci);
}

While discard is scheduled or running, any allocation in this cluster
must also acquire ci->lock and is strictly rejected:

static inline bool cluster_is_usable(struct swap_cluster_info *ci, int order)
{
    if (unlikely(ci->flags > CLUSTER_FLAG_USABLE))
        return false;
    ...
}

Under ci->lock, if allocation runs first, ci->count > 0 prevents
free_cluster() from being called (moving the cluster to nonfull instead).
If free_cluster() runs first, the cluster is marked DISCARD and cannot be
allocated.  Therefore, a zram write (which requires an allocated slot)
and a discard on the same cluster can never run concurrently.

Moreover, swap discards are issued by discard_swap_cluster() in
SWAPFILE_CLUSTER units.  The start offset is always aligned to
SWAPFILE_CLUSTER, which is a multiple of ZCOMP_MULTI_PAGES_NR.  A
swap-driven discard never starts at an unaligned tail slot like index=2.

I understand this race sequence was constructed by treating zram as an
arbitrary raw block device.  However, the call stacks provided were
incomplete, and the prerequisites were omitted.  Please provide complete
concurrent call stacks in future reviews, as kernel developers always do.

Furthermore, zram is almost exclusively used as a swap backend.  In the
next revision, we will also explicitly guard multi-page writes with
REQ_SWAP.  Please consider the swap subsystem framework comprehensively
when providing review comments, rather than analyzing zram in isolation as
a generic block device or a filesystem mount target, which is rarely done
in real-world scenarios.

Thanks,
Nanzhe
