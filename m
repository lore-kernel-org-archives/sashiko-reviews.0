Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251228;
	b=ssqNIr5R6vNB+hq77pzBWc2wcMK3gnIWLlg5SSWJelBbz9/Md4TTn4rMRT2dUu0pVdCp
	 D4dJgG+FPQgqkKHX1Z7SxOoGIBmAy1gOI5vMKqf7Vr65bI9+8cKWpGSHO1LyUooEIx9aN
	 RgvOmnrFWkYB/MNMBjuF6laAa3IJqrIu0v/5VcwDyY1x/WXyuklSVr5SVA7HsIG9LRBa1
	 rBh5LipQvyU6T37iJP8Hkpl3uQXVhCsyPpJTVzSXrO+qHfBmN/0k0ninVejtEpkfjVjlv
	 HuyEsXnVw+uvIN+aGp19vgp7EP2m6YCTp0qVCeWtLV2OF41xmbzk6mT1DZAuNdMyd8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
	b=21aw2zPJKT5xvNdlJYRG9j2DslCCV5myYNHP7W2d3oQ4QdW67pdSTGathw/hlzZ1n2pX
	 0MJlMQ+1l6dhFbt07elSmQgcZsXO+MauxDZCHYK2S/KyGPstJyJSaHkN1ldISDew8nf/v
	 hv+mUqpH1u1Eo/xLBE5Lazpp7H/WoUeO0WVYIsf1Ae8dhfJvgCATOEYajxhRWpO+4jEke
	 Bj9MjKrdouW0Fxh+LZYU7Az0fuHqFowmqBUDEWe3MaMlQ7LZZCGXUurPWXF+Ls9G0cUbU
	 acS8Hr5azGKgNQzQ3q8N8KzimBgcnNQhbGcJZ9Ix0rVub+YJkbsrUAhMUMrn7ABKwxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddjIjMjq;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E302606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 22:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E302606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddjIjMjq
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso127160755e9.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 14:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251227; x=1796856027; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=ddjIjMjqw0SXPDQkjpqNrp2r61B3l/Yz7Fe8H1t8+FYySrak1VutuphM0JynuR63B6
         BRrhnan68EfUKf8PMR/4YuZjLQ2vb1nK2NQuikRRn1Uwh011rCwme/tvuvBekcIAFvXr
         d3czNsdvKSErFvSV21qpHeF59tkE3eeA3cRomi3krNJz/qXaA+vgRzKo0o72q6VpvmV4
         gPSif3PBKiZd/KEbwM5frPEw2pQUbpHVkAEw/gl/er8GZI3Z56od+ZDW5dAqoaeSvdMc
         aZbsdTfba9z+HhgyLJxf2G9eSYG+O2sPYueHWUyHXVkCgSrNHzs7KK4QQuuMy5KsLNlk
         GQ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251227; x=1796856027;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=2xoC39VhkugHDmhqka8+gpqwUmHI/GwpNGfty45a2qyynsb3YhFu+18K7W3grhZTrN
         TqpS2eY5Z/cz+i2IjlXktELST7LmDSBgKwCreF1//v/awg/mdMdWKGa5ubL1jIZBNtCM
         OfiPjW9rph0mTnhNPdpuEEy1vuF5UT3kf1yaIuDBvXmltoHoJ6+5128TVCbpu7RiCCgj
         cbJ1UBU+vHWO4UwLYgVirNYm/bC8oIC2MMbKggrydOjm5Am/84MVHkLF6Mb2cuCVQYuy
         i6obkXdwGxELOxR5dhJYS0RoZkeAsis3VD8RCKwzh9pD7R2nbH+elHdYJHfxxEijJq79
         SFGA==
X-Forwarded-Encrypted: i=1; AL+hErEinDN6QxIlPkxt/wp+knYPagJXTGav9zES8pxGAzVfZoXgc/53nlemHm4JxtUC+GMjKpHGrKRRZ+RwTaoX4mo=@lists.linux.dev
X-Gm-Message-State: APuU4Z/9vzWQLzOwVDkouQ49UMJT5ThBoIUZrkTWtT2Q6ezOZHRAr/5r
	Wl0Yjz9peHm8v3337xt0kXvCAlpVn+OjMMoEUwCM7h0MS+i13jqBznPK
X-Gm-Gg: AZFdTZdw5mVdCqKXclpInDkrCDW6wW5PhlEKgk2vJjizcm9uxoXgQ8PXCBc9QrPuCVX
	AbKkZXamO4xJpx4rUHlMQY/rLTn4UjjhIGodbxrkKSDS2Jm2dfj3fM19gmcB5Ki2rIg47sVVoGN
	ixdJ+YWGYeajkqj51fc5fZ9REZnLO0tVi1YzShL6Ac7mqW9D0Cd9PMlrFyNVpS1xX0eimNeilv3
	f4MATVPHuv187vrJXL62Lbw7eIfGRhhEqgTzd6ubTskKx4Q9ONHAy4KwACjC1Gw+iEebw1r+bdD
	MEPJJACW1BMhVrvhEYyyT399makCBktNlorBH4CbNpt3d0y1pySo+Ty/4TFrH9pBsE2W4IvVftd
	WW/hK5QTtc/5ye/0x0/hmCAq4MiEUtuPpEiZLa7i7t+yN5lgxbdKTeJdEaxI9w+6opgjYZSo7ZR
	TUZnEWRduGG/v4vkkNH8wAjul6BJRFq3pgggsurJTPxD/vLfIHlTCimHSWFXvTUQHdHYnVElysh
	CtvRIXmyf52GyQLpy4GUeoYbR+xBGz9U/MUHuvtw72OFCaBLo6C5rf2QCNvPQ0EMYxWOa83Zzx4
	ttwuLRiRKZtj+aU/6/K7A0Q5lx77DXGhoWZRDS8AuVPNaqGzliU3HguOyRXbeguv
X-Received: by 2002:a05:600c:3509:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bb88814d16mr852652075e9.21.1796251226530;
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm23486525e9.0.2026.12.02.14.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Date: Wed, 2 Dec 2026 22:40:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, Maxime Ripard <mripard@kernel.org>,
 Frank Oltmanns <frank@oltmanns.dev>, linux-clk@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate
 divisions
Message-ID: <20261202224025.07df2dd1@pumpkin>
In-Reply-To: <20261118162237.1664352-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 18 Nov 2026 17:22:37 +0100
Romain TISSERAND <romain.tisserand@gmail.com> wrote:

> ccu_nkm_calc_rate() and ccu_nkm_calc_parent_rate() divide their 64-bit
> products by an unsigned long (m, n * k) with do_div(), whose divisor is
> 32 bits: on 64-bit it would be truncated. The N, K and M factors keep
> it far below 2^32, so the results do not change, but use div64_ul(),
> which takes an unsigned long divisor, as coccinelle suggests. On 32-bit
> it is the same do_div() as before.

Exactly when does the truncation happen?
That is what actual values cause a truncation?
And if there is one, why does it only happen on 64bit.

David

> 
> Fixes: e9d9dae0d248 ("clk: sunxi-ng: nkm: avoid 32-bit overflow in rate calculations")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202611151822.QXTOs54d-lkp@intel.com/
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
> Notes:
> - Follow-up to e9d9dae0d248 in sunxi/clk-for-7.5, for the coccinelle
>   report of the kernel test robot (do_div() with an unsigned long
>   divisor); squash it into that commit if you prefer.
> - No functional change: m and n * k stay far below 2^32 for every NKM
>   clock, so do_div() never saw a truncated divisor.
> - Testing: built with W=1 for arm (multi_v7_defconfig with the A31 and
>   A33 CCUs) and arm64 (defconfig), no warnings; on arm the divisions
>   still go through __do_div64 (no __aeabi_uldivmod). Not run on
>   hardware: the generated code for the rates the hardware uses is the
>   same division as before.
> - Tool disclosure: prepared with Claude Opus 5.5 (Anthropic) as a coding
>   assistant, from the robot report; I reviewed and understand the change.
> 
>  drivers/clk/sunxi-ng/ccu_nkm.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/clk/sunxi-ng/ccu_nkm.c b/drivers/clk/sunxi-ng/ccu_nkm.c
> index e5a8f22d50f5..a11d51dd0f2a 100644
> --- a/drivers/clk/sunxi-ng/ccu_nkm.c
> +++ b/drivers/clk/sunxi-ng/ccu_nkm.c
> @@ -35,9 +35,8 @@ static unsigned long ccu_nkm_calc_rate(unsigned long parent,
>  				       unsigned long n, unsigned long k,
>  				       unsigned long m)
>  {
> -	u64 rate = (u64)parent * n * k;
> +	u64 rate = div64_ul((u64)parent * n * k, m);
>  
> -	do_div(rate, m);
>  	return min_t(u64, rate, ULONG_MAX);
>  }
>  
> @@ -45,9 +44,8 @@ static unsigned long ccu_nkm_calc_parent_rate(unsigned long rate,
>  					      unsigned long n, unsigned long k,
>  					      unsigned long m)
>  {
> -	u64 parent = (u64)rate * m;
> +	u64 parent = div64_ul((u64)rate * m, n * k);
>  
> -	do_div(parent, n * k);
>  	return min_t(u64, parent, ULONG_MAX);
>  }
>  
> 
> base-commit: 3f8438336a3b340ffbda9e89480630436423782d

