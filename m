Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435378;
	b=XrmpHlKseXcCm1L9qApR8GT7IHefMvsxSMlK+LHVQm92WB/7F3sy03Mro1BR1BpAXtoz
	 KuKjbk3ahT6ZbVDEEsdTBzaGtXoh6NpHs/q88NyGTom+u4wiQsxLoTzKnoaGbtxpKsnqq
	 YxuXlT5wN4598V8l/Yi0iPXnZxgR7bSgiYuc/FJVb5XLx8qJ4BKP4oLLiAELpHrFB+t2q
	 A2SExoOoKlJGYu27EeOyh68V6mjj6i3684668kienIQ33FfFUiHkK0IhF1JWLBMmK9hm6
	 TQBeeS6bFQPJxQHWtbELFC0VtmEWR1v6/Ilr9jCMBlicuQoF7T7RIjYMcQgAU7d1LaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=aFhchSCTCwYCIvsCN5cJT7u3Bq9Rimi+aguWaNsivmU=;
	b=JSdCW/z5+uS+EbrbBq996SgQu5wVP7MiJ50ekQZMDq+DzB4+mBci9/PpElrlB2bemkS/
	 QVU7tBjsYKXk2ifzgmWSVOsc+xTKywzy7LMlTUfNRJVDSmwVCqXIj5ezFMLlrOrpWbNCU
	 kltVc5fnRHIsTWA6YtiR+xB7jo626dcENTKZMfOK10ijY2IFBsfjdc1/LWZpttNZ4EzoV
	 +6dSZnLfa/n4jnRvw/7rMLd3svvzY/u2y8oRO/dT1dGELLYIY93/q6axLsFY+cfpzTnH4
	 9sacZME5zw+btGz8scnYw5aKmufedhNz5oCeUUxZStV2puUdFKK4QNJtBT/eyqg73tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="WG3/h9dT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8450606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 15:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8450606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WG3/h9dT
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f5298ef30cso5921815ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 07:36:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435377; cv=none;
        d=google.com; s=arc-20260327;
        b=H99J4qGsZtw/2FpS+xVfY78XLGdK1c9sSuHKcwrsBV8LoRaq6lq3lGWuW2j9dL6Uxn
         hx/y8zcDlwgE3je5GbhC+AvtmjIhFHv83LMzQ2XjkywKJI9aZjRv0mAQi/vaqmh3bpL5
         7+S7yA7qLsYxTtankf05z1ZTNuB2OMiP67QdHkJhCcFsYbfYh6ofhu/WnM36LmM7ADOt
         lsh+15OWmHudj9QIiKjzwpkSLbreeQyuQElKanvokl47uxvGHZv0ci/AQHwotgRLKdFQ
         CINOJ/4smhqEyGdURbBkSHB54Q9+d0TjcUPv6DqS7HA8V06KzdSJBAvTjzkuASZP7Inw
         MtWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aFhchSCTCwYCIvsCN5cJT7u3Bq9Rimi+aguWaNsivmU=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=b1tEns0/xhCYX3qdyRAkcVLwVkeXgqBiYhY1iBNOqz5v9K2cFs93hFqIFoMJZdzl0a
         lP+xY287fbgNGSeU+B3OUVCjFF6vYWUSkzPDAAHSJJUeaAKgSIOwSC/l9pJtpN9WcHFg
         6V+40fqwh4VjKBqXmrhf5X4tb50PR5YIfP3IuJxT9c7G+jCLu48GDBssy6Hx4fbtxAFX
         FrAyRktoFWDT5iAKcaqG7WWQVIasVQigmUllEm6qkvqgJmO6FUud3GbeuPKG3hSWniq0
         McZTxqNyS11FNRkAokQVGPQ4Ore/021IghYq9L+LKkT9rnK9w7CzNYOaDKkS8WZkW6Pr
         SnRA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797435377; x=1798040177; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFhchSCTCwYCIvsCN5cJT7u3Bq9Rimi+aguWaNsivmU=;
        b=WG3/h9dTn/s5foiEUtYEYNMFLq+m4vqDQl1HPiqhoPQ2cWoq4LRt4jcxQm1atlUqRQ
         pJVHl73+TX4g4tSQ9uHvxk2LlQEEnCE5bPzgQWj9DIKOCcDD3E8MRRXotyD7IsjOrbfp
         5WNDKEwAUJkeDhCA0kFommQ48SqArUKjJXEsYQ9CuMfAHuZblgOuifLVdJ8HbpFQGvsa
         JFj7T1N56VTg7BMvOhYkdr778zGbjN0ZgaV6nPfNbTxHx+nnpHjPnMSkrjAgiCiVbM79
         rM3hObpUWDyZd16JVOsiIp/7EtWTZtthiqLefRBZv9jWoTa3z6Ba6e7T149jz+LqAvuX
         YPMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435377; x=1798040177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aFhchSCTCwYCIvsCN5cJT7u3Bq9Rimi+aguWaNsivmU=;
        b=H6zo7hOhc+sclsETCi0GtdjX50L9IBNu52ix6hgHBluNW0mJ5Tnt8gHHQSiDa+UyhP
         sK+DaLD8HywJuxlUHflnvPbSIeVoTx0/O3xnPH5PMymTWmNjDZEqj37GNmkFtmQi1W/7
         ekeryvZ0jQKgQyqZlGXL/rWW+GW/3iOzOszib5E58B6ptfggBkFGAuHHxmKB3ug3dFrZ
         nKbLMBHmG/a/Kk55HumRLzUUy8Ep+DARbX4SWUOjgRjhkGxcYqCUMs+OG91ynGNFm4B/
         nMt54kkTGeXWlE6b2EeNpipXWWAZuK6TQptJn+s23snogP4w659foM+VLhlXX0YsH+1m
         iKbA==
X-Gm-Message-State: AB4q+uHcDIcViiRFJw3FvCPoHTqre1OttwVB9qFiY8uw7mdMLvBw2HeJ
	4k45Th8Nqum6hLL2YJdVyXOQWl3fosUyRlKLZGQAE7u768VZyP2aiFV1pfrl/03JMU/EPwQmbP4
	Mc/7P19A7aT7hG7NpPUPe72etBCwNIt/QFHk4Rx0wgl11AvgVIA2wb3s=
X-Gm-Gg: AZFdTZcppHXdKExjEjRNimA2+VQO7YTiB5uHv/8XXEfIW/zvXZm2D8fqHHFKm+oE0ho
	15CrCrGb8iXUBopo90qG6VX+7GuAPDtQ5gbQp9zaP1e+Pq3hFZR/OUZIxmNCDYlsfaEEz8ofa9N
	U9wIFocmyDSA1FBD18aEq/FxVbgn280T6JunGM0jKzstBGVVZmEdmf7u5t8ckvTz+LEXcMSWCj5
	tw5zaX43frp+QToZFF9gfq0+y737IydIfPoSH5dLlS3GICjY304+xeEH1H5kh52aCdqhwRu6vZd
	tQeYl3Y5h+F7opx9ageCENMWBpbSHcf0n019lYTqm9GmpiVA4B3MKyIHfv24Kah2Wp1JimvHl+Q
	wMGC1KgARNSYz926F4l45HbeVRybfC2jy+VHAeb4/EzICqs+o2dG7Twk5
X-Received: by 2002:a17:903:1843:b0:2ed:8bce:aa38 with SMTP id
 d9443c01a7336-2f52112f1e8mr27278855ad.3.1797435377197; Wed, 16 Dec 2026
 07:36:17 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
 <20261207-mtk-mfg-thermal-v2-2-794816882aa8@baylibre.com> <sashiko-outbox-254532@kernel.org>
In-Reply-To: <sashiko-outbox-254532@kernel.org>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 16:36:05 +0100
X-Gm-Features: Aa3M54rCjf9oYMvU-aR58C3cKgvJxbSY1lsfu7OG8YLbcI1UnIGNrvN6BjIdGu0
Message-ID: <CAFGrd9reP43+BMJW4AGumwSmXkXaC19Rw+w+TGmua8Ffc1UOow@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 07 Dec 2026 16:59:18 +0000, sashiko-bot@kernel.org wrote:
[...]
> Tracking the power state in a driver-owned field under a driver lock
> (cleared before powering down in mtk_mfg_power_off(), set after powering up
> in mtk_mfg_power_on(), and held across the check and read here) would avoid
> both the data race and the stale reads.

v3 will use a driver-owned flag, but without the lock. A read that
passes the check just before mtk_mfg_power_off() starts will still be
able to return the last temperature that the GPUEB wrote. On the test
board, such reads returned the same value as the read before the
power-off, so I don't think a lock is worth it.

[...]
> Does devm_auxiliary_device_create() leave the thermal auxiliary device live
> while the GPUEB is already powered off during removal or probe failure?
[...]
> Registering the auxiliary device after of_genpd_add_provider_simple() and
> destroying it before mtk_mfg_power_off() and pm_genpd_remove() would keep
> the teardown order consistent.

It does, but in both paths the GPUEB is powered off through
mtk_mfg_power_off(), which will clear the flag in v3. From there
mtk_mfg_get_temp() will return -ENODATA until devres destroys the
auxiliary device, so no stale temperature will be returned. I will
keep the creation where it is.
