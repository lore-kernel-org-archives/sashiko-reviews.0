Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352178;
	b=2X/sNVucODPv3ssMXGs4v3Rt55kG2ce90F9cVUCSwnpuWi0CeICHjQFLiT808FCfJ3GB
	 XyKIj10Z3F1knTZZIekRM+Gc4RQDn0KZyRAzMBSbJJhtgn48qgzlC6B9ZK4I/GWTG/uHV
	 QTxY+fU1QPTm986JleMGgDQOZ3sCMbeFB6YgEIqdAvEUlVI6/yeNwP1jnM/9hCcbhRPRn
	 48xjg9h3ITzmHineKvmTQf3rsXU+HhYEgl+KsRqOvJi/MjhzBgG0Tb8A2wF16JoOTuN2K
	 wg42AH29+TtGiFxO1fIMsG+6L6PZb3if6TjWOs2fokLiSvaxIZgQvWd4S5MCEJTQqUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MnPuS4v45rtiXNsonuP97G/1UlnPTFvNgGvgsyUSlHc=;
	b=rLAcQWIThVTU62WaQB8Upy5UfN0+C918cJBur7W3IFvnMWO2tFzeqxtm1QIYDz1+/J33
	 XcCjzEnbILO9qlpXZ9lau8jFlx8JsC3bIM3xhP6NA6UrfrjQnO/kfjHeWR1kNbxuwhvVS
	 oHbYt4S/nnXOlKZHii2ibIvcDjDgGmJRHOJUXmR+Ux79A6QFl6sDlAr9xI73yQ+PNcgqg
	 oEmjKreWVWT944yWNvCPvEWjVclNPVALUUmkKozgEdZ74pgKlOprlTSVYUitUvcy77tn7
	 fcquEuPghH4/ZnLG/OHKtlj2V8sOMO+0gjvZIXiD5BzYoww3418EGmrMVIP6YdGIKxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=LDxY1YsX;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980DD606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 02:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 980DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=LDxY1YsX
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-53ec2cc397aso311917b6e.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 18:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796352176; x=1796956976; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MnPuS4v45rtiXNsonuP97G/1UlnPTFvNgGvgsyUSlHc=;
        b=LDxY1YsXSv4mOc56xF588rMNe+LNrNiWJrB5zDKV8Kf1qkZEdr6p+izjnD7uKCTx9h
         X/OfaeISVIbup5gPtGeE+fpysWHjlWGeeEPimB+t6LRbUoMt5Toasmt360TSxSzCv222
         +imZnxsJWEOtTxIq6u+g3tefQIK1FvYFUI66y5+CTVFDMu5JpkXKjlij/nXTm0Gg7LCz
         ritYowhsEHi768vWD03+GgGePvehfdUepUC2EvsdF80euLgCJEG/w7iVCYTAyVSDKwf8
         pNhmdcmyvyYqlpTuPF5WzHam6FZ5PjBUyt5McuPO5BNHSaKyHMf/4Yu64AjBSkPKju7k
         pdNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352176; x=1796956976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnPuS4v45rtiXNsonuP97G/1UlnPTFvNgGvgsyUSlHc=;
        b=FWMWyBVs2ZY4Jif/Am3fkC5yLeQIB/OuTPDeteJu81Hj6UEtECoAm3YGYf3zRCdUaJ
         ai47H6l73kBS4ifBsoeIlHPK+n77tzVZbuqXFysIxESVIGvK+KMFNbgWTcoB/p33ZK67
         /WPol9a29+t5dpZoAXZs8mWCgY02WMwwCG/o+ypSjrb2zAaEhR94KX1QS//q12ICNXly
         GsSRP3UGsmHTpB4A6Qj5z90YQcysJF2ZvaGOcU3yrVGv08Y5jS4k/AV0XqviZabHig6Z
         AB5XZnfE1VBLpeGI16F7YdgW8vaIdm42N28ffKocpn7M3Bxlm1ib9as55qpa/YSlj6Pp
         Q5Dw==
X-Gm-Message-State: APuU4Z8CoXUUt2+lz2WeUJbnLQUJz32Uv8GRKMCNVb4DSKJfAZGIUUru
	/X6BLBtJcMcs8GS/ff3VWenb7Z+i2e6LTcLwcIv7CVtTmUhCoCT5ci9fyUnYL2NWuiX418PeliX
	g7HisWsRV9g==
X-Gm-Gg: AZFdTZfn88GGsH2+6A3fQyjy8uRB/scag6udFqfC3q7lBUwrfWP2cG13NK/978y6i93
	gOwrXhFm2RBHIuY3pZjyCoV64zr2jsLABgcmCfX2nm/cLJ+uDjva4dg2TGgsvGnkxqo2Dt8Az82
	LdLdBsmZ7r+ne3YLAfl2Wy9g8gp3rLQStQ00UcWTzKFecIY8yzkXETdTV4c13ozBOCL+YOmshu0
	SlfLpJK4k93dXsVFRxE9cuNXannspgA2sMdZe9CMflMdt0pKD6zV5sIjNGvEh6p4V3VSsVS89sF
	+bj3UR/GgZ/hLqF9qkjsRxNck6O998rn2JMXxA7QZgR91ILbS0Z8Wj5ugvq9FgpHjtNIQsdFzlo
	7XcZPXojYYzrbBcgxrXIvwv3PRGcTC9tuQ4u+ZGzO7vcPhXlK9w5ebrciX7TJnkocwGkgOcaOy4
	Dd6kAbIEjWnwk/+yLlGRCI66p6lMINk1pnbGwBWswKW48xL9d80yp7x3o0TlpO8Dqle1DUeNDaO
	SdAoye9zh1I/yNyMqQsqMcsrd41ApWBVc1HdAm07UijLAymaSJvYvfJpv1cI0owQNZSzTD8GKbc
	g3QTI3oU93xBTovp7ge+lguOirsieXE=
X-Received: by 2002:a05:6808:3199:b0:53b:87e5:8c9a with SMTP id 5614622812f47-57f2075368amr700823b6e.17.1796352176595;
        Thu, 03 Dec 2026 18:42:56 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm572711b6e.7.2026.12.03.18.42.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:42:56 -0800 (PST)
Message-ID: <00279b9d-8e3b-41c2-a1b7-7a73bd7b3092@riscstar.com>
Date: Thu, 3 Dec 2026 20:42:55 -0600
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
Subject: Re: [PATCH v5 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-2-elder@riscstar.com>
 <sashiko-outbox-248615@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-248615@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 2:18 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: clock: stale critical clock claim in
>    toshiba,tc9564-clock.yaml
> --
> 
> commit 4d0e4fae8599dbb4b32f9fb34cb179cf3508509a
> Author: Alex Elder <elder@kernel.org>
> 
> dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
> 
> This commit adds the Device Tree binding schema, clock and reset ID
> headers, and MAINTAINERS entries for the Toshiba TC9564 clock and reset
> controller.
> 
>> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> new file mode 100644
>> index 0000000000000..2217eaea05e21
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> 
> [ ... ]
> 
>> +  The clock controller exposes a set of simple gated clocks, which are
>> +  controlled by two registers.  Each is derived from one of the internal
>> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
>> +  the chip, but support for enabling and disabling only a subset of them
>> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
>> +  to make it clear that they should never be disabled.
> 
> [Severity: Low]
> Should this last sentence about the I2C and PCIE clocks be removed or
> reworded?  After the v5 update, neither this schema nor
> include/dt-bindings/clock/toshiba,tc9564.h marks TC9564_CLK_I2C or
> TC9564_CLK_PCIE that way anymore, leaving the description stale.

Yes, this sentence should have been removed when the comments
in the header file about these clocks being "critical" was
removed.  Easy fix.

					-Alex



