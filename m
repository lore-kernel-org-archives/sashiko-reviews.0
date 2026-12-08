Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739401;
	b=V44mD7ApCAeoqcZI6UJUiSVm8L8O/iTLgYO/r/Np3LO+DBRA4cx/mOdwuzRyP/U8sZyN
	 pta7lE1ltm8zlbO+gUeIkaeFNsmK2tMPMZ1e7gdIlDU/+M9Xsm26siYpR5ov+9J+CbDU5
	 JnGnmzmKVREwkFC3+no6L8jdaCA/2XW8/pFRN4UR5sdMQq6zwz554Fbs1VTwpL4t0d5Yo
	 1bXmPHOKcSp9amhXZndCKpMKnp2O+19h9G5+5Oyh9kz6EIcN+Ty5NG1LCwEdYx4Tko4Zg
	 DkAs2hHzZHRBoRtjGxWXLXUdpWCgNS8h8qxsHpxNA4i/BauuA9LHnOxe2XiLFCz07pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CueXYePcxSg8WECQSKyZir8SGDEEv8V6h0bY2bm5HDM=;
	b=c4yfpQarYAekWMjf/RzRlTSza6uk5Zg4FQUS7QjFwsdg5CRrg+w5IZOo4vEF1BG4XSFg
	 zhlBJzj9gmfd8olYRYKbzd5q6CuKz/G3iV5Xi0+yTvJvyzW9rfCxVumolCHk+1SaIB4TK
	 qW6qi6d68Xj3vSXCxB6j4qV3o1kiZznuWweiktS5P8BpaJ6GJYFg9vOYfnSX+coZc1mlW
	 cceXfCpSAKXpUXmscmP9X77teMcf8EREXct6nZB+sSPPmjWrmmhXNTbjajYe8m0d7sNCi
	 rAF7rs/jImg+7WDN0h2f1K63saebmmo4OJx/5BOS01B2RDcpJ34ms4UQlaC9biV/3WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sJcD8qpT;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16D6606A686
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 14:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C16D6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sJcD8qpT
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso6921509eec.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 06:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796739400; x=1797344200; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CueXYePcxSg8WECQSKyZir8SGDEEv8V6h0bY2bm5HDM=;
        b=sJcD8qpTJWyKIBD3mrDeZM9atdLVmhj1mIObQRTBYbENMvqc/vGy8MDM66nkHeWXqh
         Ik6OFm5Q+bLZ1IUBIEE6n+PeZljRHKNk1NAA7dJQMApW7Esxrea0iWI4EXgZ/DXYmAYi
         8NUVpTRsOO0f0j30fQdvs2cVWsqn0YZBhftStE62hp4mLtrIECv779S10EoTTXc4IuSX
         kpLMz0ysTxTX1Xkdv8y6/Rn6T5kCxvtC8ZoOLw94oknHYt8FcmCh8h32MSOnD+vJ2t6k
         7Ar6RE7nYPywNrHT2247xrHlEsMJ89p6+SxX7f+KASGcycYwfRKAVxbb+j1c2M9ipuW+
         0Vug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739400; x=1797344200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CueXYePcxSg8WECQSKyZir8SGDEEv8V6h0bY2bm5HDM=;
        b=BtjVL4O8grUUnDwvHS+ggGDxJ2N6KW9+uaVyBUHTcR+SBfEjKVGBivOjHEcQy2bQIV
         vxVyxl6mrPM0M9rdeiX7Cc9p2wbGebeN8Uaq+8LrNP3Q1I9/TxA/1TJmoICJ2S158XAJ
         7LONdYsVXNR0xFDi3iKCBrfIcnuImLCvJGXuVPkK+/xrURsJd3Xylve9QNVsTS5FfNwh
         tO364BnxjP6Vdj2d1GQN6ZVVqT3kp+kj/g/T2OKrri9UvuXirZ9WTu9RBNBSlW1mBfRB
         W9QKTVkJtaU441+bkAGn8pUcpy6minBtCbRqjTqiGpsL13h6wgwcSEQRcmnyn6DkwyMl
         z12g==
X-Gm-Message-State: AB4q+uED0G/3Lipps6EyL9UxK5326TYJiZfaLFMslshJweETYcS1Cd2K
	bVOU3nYfeeNxngN0y6mUYcpAmZYTG+lq0uQnimoqFWMJFMkucXpvAbqoZ677P9eYnglukTV+7f5
	ZhcqhkSE=
X-Gm-Gg: AZFdTZcXgU/Kdrqh1nPHajZpMvnKKEqPoDtCnxjBDoqt9P7VT11l/4chjfbDF/0k0UD
	Qvnx8GMjSJaIgaDRtYyrlqkfPaweKQ60if/plQpsjMxebFzLhwJEupTDJ9HKQdG+RmxvFx3MSuF
	9lpTkS4yFkc+Tv+SFqseHze9hHzMZBZl7fiLA2hX4L2T6rsB3pcmKqwRRxbRmo7PIRCacJG7GmO
	E3noVk1YJsqyZe3hnSgt4tJ1og8uBRb7yfn21anSNl8SUo41jNzovLaOvVKJrXCJJENISe3I3PK
	D32g0WDTJN9sAepc93NqxbLy2HxtFsMjqfn/SEEhcw/X1Acdpwb4io+Kr+Fg7bp7UMWrzEAR5AE
	96S9kcCzV/W4jysSbUS8nDlhS4aqaV2YBsfe0MjKm6oEeZanfAFL01I61uirn6bLppQ0KlU5iST
	o1bHclChJKg/NGmVhov3BJt8zuBRt87S/FjO5P1CW1Z2SsFce0OaBd5Gkqx1aKHE6yYcVRTV6/m
	FxoDxwfbWJCcZbOejOOp1I/EM4l/J2H3zMocugxHIkItPpF4bb9XWfQ6FVNGuHzZ0mvH+0wVXHE
	1aAiHVnntRu3yVg2aCbPONGlKFRzcXWWigXHu9IJULeJN6ELbgedElSxUXI1qG8nH3Nzle9iQJS
	9+yeKvKMLu2xu4IX1whCPd4hRmVQ08LvjNYh4I1MHJ7bfgTE=
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr12901955eec.36.1796739399646;
        Tue, 08 Dec 2026 06:16:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm51191888eec.9.2026.12.08.06.16.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:16:39 -0800 (PST)
Message-ID: <4ac52a09-55f6-4029-96b8-9093d8385d71@kernel.dk>
Date: Tue, 8 Dec 2026 07:16:38 -0700
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] selftests/tty: test that io_uring doesn't sleep on a
 pty
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-6-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255844@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255844@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should CFLAGS append $(KHDR_INCLUDES) here?

Added for v2.

> [Severity: Low]
> Should FIXTURE_SETUP(pty) also skip on -EACCES?

Yep, added as well.

> [Severity: Low]
> Can write_without_room() race with flush_to_ldisc() and fail flakily?

It can, if the flip work is delayed for longer than the sleep. Polling
the master doesn't help with that though, n_tty_poll() only flushes the
pending work if there's no input available, and there is. For v2 I'll
have it fill the pty and submit the write, and if the write completes
because room showed up, do that again. Once the master is full the room
doesn't come back, so that ends without relying on a sleep.

-- 
Jens Axboe
