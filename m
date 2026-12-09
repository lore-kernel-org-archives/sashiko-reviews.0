Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858191;
	b=lI56304y/+e5TS5xRusL+71T8U4817UvHzlEGXRJuXi5bJnLZTG/jADi6WeYNlFjt/je
	 g7w44sVfRE9wz8RE6fZdJXC5/o//pwL05BwZwLXuuM0FSyqBWP34EsE0k25jHINFK7rn9
	 kyTfOn1x3szrF2fO4zFmomfdQVwCPo7ynS0h8dttIX91vIdKRq5OGSGJIHV2A1yw4QDRg
	 0g5akV2Nd2zOKcZIZnwMBx5bbbCvJ6juyJoe7q+/LyDq65pezoQ9MmT86H3mcnbo6YQKj
	 sYPI+6bFSEESMqciU6CTJA9lP6IOgFcPtagk/Z211jcSqQhL5+HOduMrylPJiW8Y0CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LB48goObxcPO5SDz3ucVcvtfu/Roixg+Fk1TjCDWwao=;
	b=zqDOXXCkGFK4QMv5qZuQavtmlxfIbDc14xa0JGaC8B9KOYJustbhnVSga7cNp57PARWY
	 JCQnvmQ+TAyI0P3GezDjTRXOmmqYUBLTNRITuZoAbNcZZj6Cmx8oBltX78139d/td5ssL
	 1n8uuB5GmtSwOI9aqsnxOnyEEBgunF3qYROZTWyA6FVFHDGkXZTlg3H0EtprwENNzLk4o
	 A2u/559kKdc+N061oJJSD8BvOllF4887GnkUAmYGAUw/iB1q1NuQof67byIvSNMLVE85g
	 ZX6l8ldIfn1bBm/g+uNujGVIeoKOp5dXTnab9A+xHL4BBRDWL9ZhbJquJGwZgsRIjUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ynGCezfV;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F75606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 23:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ynGCezfV
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3866a784546so2171632eec.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 15:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796858190; x=1797462990; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LB48goObxcPO5SDz3ucVcvtfu/Roixg+Fk1TjCDWwao=;
        b=ynGCezfVtNMcIeG9kUdDSKmIg4n7Tao9mYqZ0o4UmQyLt/prZIPI/hZ6ERY8fEp5zk
         s67ui39x6fYq1dhvByCVfy3sqcITZoc7QHWRSo95xDcG4S+UJFTPF0Prg5v5jy1AUanH
         nPAe5zQe6tWFGznZdEubUJ0nmI+KQLSw/iCuCntPnZtFz89FiPs8iZbtGG6bws6W/GSj
         PalLu7ssZJ/ku9mxxPw2KRvNhr/fGxYH3E5sNW3OilohdWIOK7pGf65Z5ChLEckUXqub
         N7J01iIyV7/iidXkQLKTkZnS5O8GWUaA+1iOvvM7wEjETJsBVq6UgHLS4Hiq+rWnQNVl
         nh3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858190; x=1797462990;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LB48goObxcPO5SDz3ucVcvtfu/Roixg+Fk1TjCDWwao=;
        b=vdK9JEDPKt9JBHffDnqn7KnJLDA/CwBFeE92+8RuZzK3HlQI0C7ho4D99uSdoQ/HPN
         vH29Cs5X+sS7TDJ91czrIV220X1fscwNkz5nUHTxHgn9N/9BYAFeq+BSskDuaYIEw6U0
         PraMtbwjgIuBM6z+bm6+h1cgl1CGgIcvyyoD/W7TIli9y56Ra65klP8M/hjWcIIldFhp
         8SpNcRWo4qK5AILTGPBzbtb8EIYSuUs1t0w8MIHAg3s85H5OF8DVAFL4oHf1NVHxOBtA
         +qzqFlKigkHNGfcv8S1IUXa9moyK2m2JRxoI8V5nlMBGWKqkPkfKLIczfLKXc4wY/5lC
         pP1w==
X-Gm-Message-State: AB4q+uHdNyoC+Y2CKGKb++uBy4a1hpgphVbnW+hJfnxzNMiV0S9+1Y78
	Riujl90z0NRSctv/e9AnqTRHnXO/2dsPKXEh5BjPuiYkYJ+5auRoKnCSzr8hi7CqpwFe9W8e8Vl
	VS/CdHsw=
X-Gm-Gg: AZFdTZdc1dG2BnIrpVyXgIhrfQoxIl0XFv4wzFYnNv5QDKQ7W8hQpY8FaBP2KOaBbPR
	sWXFzWMHQVL6+aKNwhoOH8bhauk5ytwYAAFTEc1ap655ONFfQfZWRnELmsFahwFphcDHMIGCN/D
	6tFNOzsKQ4j3E0dibwlVzX3sF/kXUpsvdgtfM46+Kkb6yjsCSmn41eMu90juXEKexvVHb7sl+Py
	zwQboiKrBHGyN5ubFtsKDs94PxGTQPvFw1VVMOflMxufQIVdfJwgkA12vvUWT4U14HRLm5TT2OJ
	GMDKUFg0tQUvByW6hS9AGTAA7YD+Ag/8BoH66mUOf6rUmKS/upH/sQudtDy4JqoCS1DK8Hs+h38
	mq+GYbm2tUvqdHD8KwauFZJFN5Jzcny/MqWv/Z6Kulk+LveHA9P95NGvAVVhJ2RuFTm28sqHMBa
	5Rrx4g2e0G+XDizL9gkh/uK9uz48cP5nJvFgVYtSLW9Q8SvyCl7Vld58YVS4AgJaOf/yanPx/m3
	WmbQ/2lSz3t4NpnwXggrCkh7vpiHenfCwUp9jVSaa/ClmxfBA5KxOSRyyybdeyRTGOx2hPIr4Cw
	Ro7xZJztoumF251zze4GyyHZRCg6sbSkM/28E3rna/g3XshtRd7dZvPvCm9z21dMSZGxjpsppEj
	zAz2Uq//vBwMXBfN9WsyVFFMSJJzUdPG6+kkEaC6I/vEpEvQ=
X-Received: by 2002:a05:7300:d20f:b0:387:217d:98d with SMTP id 5a478bee46e88-389bc39e93fmr3479347eec.32.1796858190374;
        Wed, 09 Dec 2026 15:16:30 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm11114978eec.24.2026.12.09.15.16.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:16:29 -0800 (PST)
Message-ID: <e7ab3b2d-0091-46f4-8d31-6540d079dd8a@kernel.dk>
Date: Wed, 9 Dec 2026 16:16:29 -0700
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
Subject: Re: [PATCH v2 2/2] HID: hidraw: convert read to read_iter
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
 <20261209-nowait-hid-v2-2-6e2d6e83abfb@kernel.dk>
 <sashiko-outbox-259396@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259396@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 11:55 AM, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can iov_iter_single_seg_count() split an ITER_BVEC read across physical
> page boundaries and truncate the HID report?

Yep same as the uhid one, same fix for this one.

> [Severity: Medium]
> Can a zero-length read discard queued HID reports and loop until the
> buffer is empty?

Sure, but it does that on the current kernel as well. I can add a prep
patch for v3 that returns 0 for an empty read.

> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally break RWF_NOWAIT write
> semantics for io_uring?

Yes, that's what the other posted io_uring patch is for:

https://lore.kernel.org/r/20261207-nowait-io_uring-v1-1-b5c04815fcf0@kernel.dk

and not really anything related to his particular conversion.

-- 
Jens Axboe
