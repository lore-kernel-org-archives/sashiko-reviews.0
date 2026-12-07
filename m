Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639050;
	b=dM2H3J/ynMN+/dhgiVzZCeZ/Eznvvm7oubOw+zH/rj2MFCIcIt+uMu8SF4Dz3Oa6PJCg
	 BfmaRh21ldx1G6hHHZjyMPmJecRd+TCyZN+uBJdnMUWz1qtrDoqBO/pj0CaN82MDcAP4H
	 1TPhrxzIkfDELN6Ls7gIjzO0/z/A3PnPIqDMVYXqiJDrP0//ZlNC8kaRZQim0S46TMHGk
	 NGJ99upZjjX18L6ekkrW/8jjvixeG7KPA2MZzKCS/aryN8SDGGJr6gtD0954u0rtDRPpG
	 R5nzX5B2FzVs57x7vXDtU302RxTbYqXeNvgmY7sMWpXRSYxO2yyB9F2eopf3z9Yv31g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oBojrBtG9osmHTv/5HZEu/dHtS4bZK6jC00S5dpjvdE=;
	b=yx5J/kMdF1+nuz9F2wSu7apQeEHMzpsoYv8+R96FlawKqDCs9urjk5+tnD+A5z04DOmS
	 r+AcckAIg3uvXxIbW0pcZZNIQ6bOtPBAKIIKrBqQaxRYilAEBd1SYpkCvG6RqHUPVyyOw
	 veMNOITu/iP/WG+f7inGFIwLnaZwWgA7u2cCfwO0MDM2TV2/LFv8CRgvBeHC8qygVk1FO
	 vpRGASApqx11P2bpSdOABDkofgRkfPbECnfVKY19SFRh/CGQbFNUY1sBWix3u7CptvOwl
	 MRpSbqnKDfMK6EfZl5LExPFFK0axnPx0uIwHNYccvtN9OWr1ZazxseR5eD6hnSttjTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ePtcUDos;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44446606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 10:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44446606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ePtcUDos
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3869f03af6aso3876500eec.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 02:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796639049; x=1797243849; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oBojrBtG9osmHTv/5HZEu/dHtS4bZK6jC00S5dpjvdE=;
        b=ePtcUDosScCnYCFVd2F2v8f1qD3JClruxXbyZJrirZEXC8h8h2gp5iMuv6nPY2cVOk
         QlvtzR7RRSlr9o0KKLOzfQ8kAaFiQSyrHF1U2hCNbisD6u4h5shju0hJIuOP9dMWvKB9
         M9XA7C1IaMjqhnJW7PMOvZospZiV0oUQ3h6UU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639049; x=1797243849;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oBojrBtG9osmHTv/5HZEu/dHtS4bZK6jC00S5dpjvdE=;
        b=1nCy3z2T+tBvvSj4GwjP86t+mp8n+QEqoRCG8zPlMsH4oT5TR5ao/cPjdyFHRH66aZ
         5lCw9KhBmBW526Fe8K8rNuzO0+0vXXQtsscpCXLC84vzmAlpVPHE48zO24z2uzxPKXkJ
         87MTJ9Bzk1Vgkv1J9WR35Rw9a0zeB346Xp7rs+hAN2DdyE/nYZHSV+ubcibMWwIQ8+3y
         SUBg/XMAl8faJYceMPGh1DzSdH5Vn/SrUOoMnMsVryUfYdUiKo7F/OB9GuwRVExu4GzR
         9WxAzaQSqodTk34X6p2fH6vZ5T5qKL+nYfvQVLSTShpoN2NXHzHdis39O/xXmlTjlci2
         RaWw==
X-Gm-Message-State: AB4q+uG3W3P12Y/K5W8f3bhDqJLED053NIi6xH3uVPT/HAJ8lqmLUM+K
	hS55/OHS2Zy3sqGuqKbtCkHcy0TCaNf9wqlHD5wXyDNg0OCqliO7r6ef7JukdAEwLsuA0W+fRyo
	btxU=
X-Gm-Gg: AZFdTZev6htB13KM+s7jjh4iL6JY9xXLhbbkG5K+vMkmb2AxPloRqvqCX/78DDJn3Ru
	An8o1A5sOYInTvMIdJmGrw2BeiixJTSUWlXLLTRkefudiIiiRYssCZQ+T7hcOQZoRbzKyAfKwQ5
	FaXKyKUkTP5Xmh7MVf4B+uINlybw3oAFN3mK7CqefbcTO1hv9F/q15cb3Dd6q1umBvv+xNTglvr
	YGJLkGzkoqOnZVrR+01SIGxPJKKj0QPxEgEAfCGm113TlCOhppCOJqqn2KKE5rlSyGZlfaQ+cAa
	0ARINGibC9jv6qXWISkjkI1+kvL0L9e7dGb/GDVvMWP1/ousuv0fOJcr9xQ59DNwpFDoEjsvgiI
	jFCMS5pkc3c42FeTWU1X6dTa9K9Fq4gWWbgn9WoEVTz1PGifdrQLWmYyJ364rTuq+5BWQ0t4s2d
	EoltmAILEwMLRKNMg/UyNUj7jhsSrdgAoTcVRlcsjrF/5V5gxtBx8LajaiuXwHOWXT7Mta76C4k
	U27YD9qtIj5vTixA4jGtHuQDUBX6MjftzfrkJnGTHZAydvBpx8fxKZHAAN/2123TvmmVLHCX3OP
	MeJyasIqNabNKgGBy0lRWxB5oNCOGgNge5cmY9POgECQaAtzXeIL4BZ3xIJnnlz+VLyF
X-Received: by 2002:a05:7301:78c:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38752091afemr9467447eec.3.1796639049276;
        Mon, 07 Dec 2026 02:24:09 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm67752573eec.18.2026.12.07.02.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:24:08 -0800 (PST)
Date: Mon, 7 Dec 2026 19:24:03 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axaInsqZ0t2MQzYC@google.com>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
 <20261206084905.2849666-6-senozhatsky@chromium.org>
 <sashiko-outbox-253627@kernel.org>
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
In-Reply-To: <sashiko-outbox-253627@kernel.org>

On (26/12/07 08:49), sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can concurrent zs_free() calls arm compact_work with a stale backed-off
> delay while async_compact_pool() is running?

Ack.

> [Severity: Medium]
> Can this backoff write clobber a concurrent compact_defer_shift reset
> from zs_set_compact_threshold()?

Ack.

> [Severity: Low]
> Can a race between the threshold check and queue_delayed_work() leave
> pool->compact_work armed after zs_set_compact_threshold(pool, 0)
> returns?

Ack.

> Should zs_set_compact_threshold() also shorten an already-pending
> pool->compact_work timer on non-zero threshold changes?

Not exactly, but I'll address this in the next version.
