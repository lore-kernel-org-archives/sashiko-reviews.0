Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696332;
	b=cGBzNA3oLUjoMgZl/ONvuuRs/TxwWn/5I6yylQBV+BBZU9WXG8MPNjFLXWmBxWOAa05V
	 0f26EpSj2tRJlwtJFbXxaoZ76RW/le7XU2dSTlF669Y6rXf7N8TXBwUuL0qtvJ0As8KBt
	 Q4xJB3Z8mkKsKS95yDxBuO1Q2cftCFQW0GwnPOcFP1BtuJCQOYQYvqwa9dX93lo8eiufk
	 M98SqH39R4r9xeb37inmjN0XE2juwk0cC5KumR0umDVRSF0oQbgYsrqqNh3XpHN3mAAcU
	 UAzE+EmMmk37JLH98niXtWvOS+KEw4iAyu3su7/loMwJ34QWfLBSRmqiELldCrri8/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E9zdtEtEVWw2v3oRtX3qK+RhGuLJTKbwmEXag3vfeTM=;
	b=i7winnf0DR1MfdgcQ9Ksaw/54mKlwurnBy4xSCwHOmhOvnC0UzT1HMOwn8bG1/PxOSTi
	 Ix4NI4DcISF/aHyiOsNz0oii51J1PR07/ucc74Qj5BzGNx70XAJQ3R3bh2+INLPQrJ7wB
	 ji+o1YuawMe1vmyyMevRtrqsWaCE8QeMy2TeSWXjncPx69YrVRsQoi3BqCx5b92QLFSn6
	 Y5Lax6yfBoPRRejdM3FLmcZZ+S+J6pdDgO0dE4g27FRR5qsJhwPi8eGIqBou/Yew2ppT3
	 1kgN8neCN3LhQgjGv9vQ/cpltBsifoD/6cy7liA7AEARnZgXc9b1QZd+IVAx2ZasRsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i76zk/AU";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFC4606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 05:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BFC4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i76zk/AU
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso3504693a91.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 21:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696332; x=1799301132; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9zdtEtEVWw2v3oRtX3qK+RhGuLJTKbwmEXag3vfeTM=;
        b=i76zk/AU+YmeYj8H7zMvj9fgbCsqjDMtH/hVqJ4851lo7+Ktb/wVhDgv9SM2NMCedX
         zWodtHOK064QUUzMrttTj2QNrCK04faMn+2id2rEC2IQB/2kKQ8XWaL6vkU2afA0hgS/
         KoQatiEP3sxD64siRHGWheN+gZTi4GRS/9ZrKvctJw8VhqHPxCMhO95d9FHkwWGXzNkR
         AjFxZf0t9jTqxmg96vDQ44PkO1EH3Q3Caav8m9uSY/mxXN8OKJrXx/PFqxsRvDFz3Rzt
         NbjnwTCOuZRWqbRzaUqNzQC89/2mcbacKvpa+clWKc17TKmrnxwDmW+2txs3dJhxg43E
         xmuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696332; x=1799301132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E9zdtEtEVWw2v3oRtX3qK+RhGuLJTKbwmEXag3vfeTM=;
        b=qNhgEGKxWhyfnNcu+nv6o1bk/oHbsVDkq8FRVKtfTWkk4z16GvkAUsUF0s/1DrNOZ4
         7wxrAtwY2zryic79ksRZ+2FVKHvgPeUwdbveh4rAkbG2+IipI+WW+yXC+DIjghMt2/R7
         7rTjlcpYmXuD1xTi88DdKOqmReBK3eV/FIZ7BkZ6agRl+3a6ZYul/rv+i6qvYJVi3jgD
         IGPPYoKamUfFz3BWC4HT6fo7sYmJpJ/L/y/SW4qcHb2y3PzEbLH9Kok9Evf+uvLwiAVc
         XfL18HPmjX8edezgj0ms44FyTlRurNMLZpS22kJ+k5ipNYSM2hPNILvymaXVy1pEem4K
         CANA==
X-Gm-Message-State: AB4q+uGsoNnd/i2CENgdna/SLfFaXRUgcni0QOyphTCDGCb7o8hKao3/
	bkZ6/LjXG3e3BsXXC4yaqWuEPuFiCq79bGITtEos2rQIkHi7UA0ZOr5zbW14fw==
X-Gm-Gg: AZFdTZcKBIxVlyDp0RXhJ/LoUn9htD4NehAaR5Mms/T3+Bybkdp58WVQqJRspkIh1ex
	TeUyboM1tSUO+jGBNnwHUMwgK4t0PedEfyGf18DC4jI7i39jVJlTyZXokodAHq0kwosH+AfrUIC
	KjAOGwb0pUEvAXIlIMM4q0WmcuCeG9ccA1pNoN03/CSCKkqpymRxswMKRP1MmAf0YcYb0TnTV+2
	KvmxqRKfZXk1q3eOKOu6X8Mb+a6O+mrdJQAwVgeHtl3LZ9Onoq2jgrSnPxDntS6lecERDh0j4w2
	MiUok3bv9nleShFMqmUPGnnVBTHmODrHlqohLif5I3reRH3xokfeXF0eNg4YRmAcHSYop56MlAz
	YsAodIiWJwtkf9P7bk0prs1RT4vsqXmAU/TZk9NwMQoX2sJmVKL761N2DzHpiSZPPngVMYEabYp
	xza1O/TLRkr+e22DL/mOfeJPpQMFHZ3jGsITCtv1JStkfDv2Rzhy45zkPb/Iy5/IpIsRqIYyRSQ
	zA/rRaBpdFqQ6+bbt1HnUPob1s6T18/OYsLKepgR5dUr+DEgzXGQuSGtIvwVipdR7hO1Cvg7SWv
	UxnqDuqzo76fZGCkRinTbtNjv5kJKAGfbwI=
X-Received: by 2002:a17:90b:3b52:b0:3b9:ba67:f476 with SMTP id 98e67ed59e1d1-3bbbb7d39ecmr20553832a91.37.1798696331642;
        Wed, 30 Dec 2026 21:52:11 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm60088254a91.10.2026.12.30.21.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:10 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] usb: gadget: aspeed-vhub: free IRQ and disable clock outside spinlock on remove
Date: Thu, 31 Dec 2026 13:52:04 +0800
Message-ID: <20261231055204.2176875-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293162@kernel.org>
References: <20261230175210.1827302-1-0xbeac@gmail.com> <sashiko-outbox-293162@kernel.org>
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

Hi,

Thanks for the review. The finding is valid:

> - [Medium] usb: aspeed-vhub: unclocked MMIO writes in ast_vhub_remove()
>   on probe rollback

Agreed. Calling ast_vhub_remove() when devm_clk_get(),
clk_prepare_enable(), devm_reset_control_get_optional_shared(), or
reset_control_deassert() fails would access vHub MMIO registers while
the clock is gated or the block is held in reset (and could also pass an
ERR_PTR or an unbalanced clock/reset handle into clk_disable_unprepare()
or reset_control_assert()).

In v2, I will handle those early clock, reset, IRQ, and EP0 DMA setup
failures directly in ast_vhub_probe() without calling ast_vhub_remove(),
and also switch devm_request_irq()/devm_free_irq() to plain
request_irq()/free_irq() since every subsequent exit path frees the IRQ
explicitly.

Thanks,
Yuansheng
