Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795424;
	b=Ibsfpj6t3RHxn3ID78AtFwzJJHCkfK08mMmbb/bmBo7OOI/ZE8/2nGqZPB9BY9mE7i8p
	 kcmS7lED8AE2a/nk3b0Bn1+wCNR1y2A+YwBmdJR5hHp3/fjcLYYSBLG5Pi1F2H6o+lBV1
	 1wZ0J68hekutllZBSzcj/+IjWhZM6okARPGc5C/XLI54VKbxLUXUdJv78hCFpuGcMLrDs
	 Y96e/pwIOCXXd2L2Cd+85vT7cvYbG/XcUQ0vVXPJiJYQYxCf1CVNiXAIiXzg/gKaq35K8
	 NGSb3OMFrYzXfc1OdTPiACSEmvUjOqUl8cnDC1ERizob2g8eK8jgwhFPw554lvKK28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hfMjCzf26tmXruW1V8+BwgR3m9vYLVTT76tX5Jh+cgI=;
	b=RaSkkE/YNQBb6W1AT7omAW6y9dMi5f2vEuAgHunMirYccyYz7ebmAvGwTw2n3q+HCY9y
	 qXs/vGB9kopJJK2fjV0yuVzUGLdQXvRUqYHfAfr5JBoow8gFUXqzU2fUwi/cV99AvVr9G
	 LyDCwuES5AUmXbK0LCEf2YJq/xzyIWZceXpOUrOqia3ObE8vQJkxnWSBazRj5nJwHSQ1F
	 Dt01JZ07YFO9tvNZCTqntv90DXpPyZl6OGmBayStCrwOd3mkMmBypnX5JeqK74+U9P+Xn
	 V06isZcacGq4E6kB7gIJfxKhKh5XQPbQ17TSv9ZcPMhEXOIYqbxY+Ih0B2H+aRWkP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mARBNNa3;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B870606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 05:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B870606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mARBNNa3
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04ad2c46dso3862955ad.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 21:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796795423; x=1797400223; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hfMjCzf26tmXruW1V8+BwgR3m9vYLVTT76tX5Jh+cgI=;
        b=mARBNNa3Pg3TOlBbCKqoMfE2JSFY5zBPC3BnwNaRq+kN66LF3mMimhO7zN6IUTjZgb
         DRbvpe7nvx9dAQG/QYib/AvbzFcsmbn9N4MotocZ99OEFlSqQHAsS0fmJOe+foOre5sf
         fM/vduKdW6TkbPb/kjV1g6O9ZC/yc04u4iNtY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795423; x=1797400223;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfMjCzf26tmXruW1V8+BwgR3m9vYLVTT76tX5Jh+cgI=;
        b=R3sm7OqAw5VaHIIYI0J2QmsCXl515N41TahFXP/b/9Y9wcKe8NZzdGHLW0YPWyOwdf
         KyTHOLkMN0utb6Rq2WEfsmxZnXu4yKpmW/x9v0D6b23itb2tzDduqF9ZbMdgenI6k5w4
         jzR1jzr4NlstB6e4s6C4ODowj/WXlzL5TJ+Mv1RlNDh68hHgLaEzC8L+iqjvcqifytwZ
         uv5/tXHO5ViQe41Q43/uMzXE2Un/zAsssLMMAFOYuzbl+CmK3jTNer8T0mn/3C0dJiJB
         b/SiJQTeoZJ5NHWRlXTZpOzReVpWC9dGR3VnbgKPuk/JyREOh1thXQVlDlq8GhzKQYgq
         F7Qw==
X-Gm-Message-State: AB4q+uHonD9luZLTaB7EUyj9qy58ARqfnpFD/SRRDTLQdT/DiLcSFl0Z
	hbb44GYu+KszkA5iuByVQPME05s1dsQ8w+wMd5dG5QwnGMBM412yS63NK7ql08zyDPbm6dMXppv
	IjMY=
X-Gm-Gg: AZFdTZeowL8bgInoYpacuWkYMdmzZ4nOWjoIB8QZFDKayVagnfYgNQ/Mfs+VzJcnYqC
	Lgd8q/XsmBkEKfNS04J01unwyyOdO/VMB9k1q9O5XglVs6M8NdRY+7RhwB3Vkbw6/ofcSaOpt1D
	ECdYXk+VY1fQoTKIwM6Nfk4wEMo4cRXk0JRU3q8436jXgH0Oq64RJ3NJ9HvtUugqEMzZ1qBhLsE
	bV/oZnkkKWduZciHg900PoPWvEeYDGH1hqLnYuS9iz0WCjOSnnNOYU5uJPA/6H81Sccxy9Kkduw
	C/DTuKhzUBtCpdCO1R3DjItGPq/YMDtuUjHoLBjHJdn/Ck3YxL955pz+JkiN/XH0jFPokQ5l23t
	7W7KuGEHZke8wG7PoxDnsBVSnGS15Ur0CjUD6mAzSNNjcWoeO2ixcZ+ng6r8CtMmVgOC4hc8Zm5
	aFt6jBSjQf4pD6nnT0iwrHClAfIQJsp+x9kGdvBhdtvaKjVAqVnE09+JNXlL2UoJQPq6hdOPSdQ
	418ID69HpiBC9q1kZMVm+D+rUZg1gvcLEdSJZyPfT/TcXgepgm43OuBMjKkfCo5GXUr/zYYqWYt
	VX12qUSiGcJoNoc+9uypoW8nM+Ez/j4PF/1Zqx0bExVY0llgjpTOormwtqdHFJDkXmm1CKF9bm9
	FGvtz7esWH8rh
X-Received: by 2002:a17:90b:4acb:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b86f311d49mr2003855a91.29.1796795423399;
        Tue, 08 Dec 2026 21:50:23 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbcf9asm445377a91.14.2026.12.08.21.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:50:22 -0800 (PST)
Date: Wed, 9 Dec 2026 14:50:18 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axjrqH3NBLyZMY9p@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <20261207115852.49249-6-senozhatsky@chromium.org>
 <sashiko-outbox-256376@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256376@kernel.org>

On (26/12/08 11:59), sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can routing the non-compacting paths to the out label drop a deferred
> compaction wakeup for a concurrent zs_free() burst?
[..]
> Because subsequent frees in the burst return early once
> delayed_work_pending() is true, cancelling pool->compact_work at out
> leaves the newly fragmented pool uncompacted until an unrelated future
> zs_free() hits a compactable class.  The same loss occurs on the
> !total_pages path and when a contended zs_compact() returns 0.

Not critical.  But I'll try to see what I can do in v4.

> [Severity: Low]
> Can maybe_schedule_compact() still arm pool->compact_work with stale
> parameters after zs_set_compact_threshold() returns?
[..]
> This leaves pool->compact_work armed for up to 80 seconds after
> zs_set_compact_threshold(pool, 0) returns, violating its documented
> guarantee that pending work is cancelled and causing a stray wakeup.

Likewise.
