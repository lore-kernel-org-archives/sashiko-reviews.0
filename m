Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552030;
	b=psqRGa7zBQ4QWOPr3sW51ONl8ktV0txAxVVzTayThr9vgRINg1vRCA5UEpj/f8n5ORve
	 e058A6zO7z++MGl4KYe3D1yvRHYlS2xkJP25kwA4BHp8WRxpVbqMH3f2ImHDvDqheo3w0
	 Fv+9L++Jx8O5FPSigBCqoMxEKl2PnSms0OZDt+7E7ZpFnFdmbAHWyAnCdRIPbFS+Ky/oI
	 UaxSmOJARAF8IOLAsfcumVCvResS82hiRB50MNLb/P5AFz/iZpv29yB6Zp2znhWUySFD8
	 oK9v5rZZSOxJvoBHzmNo1vwTVmAErpfkf7kUnuJlG+lNV88aMe7DR+XxAmUdlW9R7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
	b=OrDBfBOZLTNqwkvjcj3N45ZHsTpF0JFDhppCS+iOtNdsAnM+1oFxsyh+ymS38FfQAwSs
	 dFuI6WvOv8VhjoxgH9kfm7KE3gtqTLN6na7F+HtYIS/kVslNl+TG/RYENbvzWvysT9NXd
	 TLSNG1jMmZfpyWpvRS0pvYKfwguQxNS86jkn+PDlkLfgywLf7KF6uyiYyKqG2fRPNOjzD
	 ZszSO0lXGkbn6pooDvffJuk9i3DaRgZ4D7M4nATJKNRURfBNf/6zU/NlK4ToVWRCgQeJU
	 1bJ16Bpek+ub8YIXLfX0chzYa96S2L3Xg4WYUA9gniRexsvjmxlm2n5kag4a35vJDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="i/I+EPCW";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30C7606A682
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 13:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30C7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i/I+EPCW
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso55223275e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798552028; x=1799156828; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
        b=i/I+EPCWjjS6aYUPWOWIRrKTlIt0bEHP7TFtb5fscnFi0ASv4X8MuIW/B2NgqcN3HN
         1xD17D+F4QdEs++25gdyUVtU0vXkavBWp3Gt4ZBKFx1fnv2HUH3fO/xSDuddf9hLodZe
         LCAHCPMgVDX5beSZZxl3zTYtj458qj+6P5RP8Q2oYFN7Dv6fEmhe0CP+2PD5w970oN/Q
         EpctzGjXMrc160cflbLyOEXsvoeeKZ8dv/Q/5IZuqKtfuusHuckIcT2yJPrk8gk5LP7E
         8CB/MnIEOQEa2Fc5pezM996Zwlol3sjPkgEY2h2tv08q4H1TjFpxQpr0baZBBZyLcXcB
         I9Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552028; x=1799156828;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
        b=XcnWpJJhSVUWlfxpyEmmjPGJj4cH1fe8uDHe3hVil5mQ7GXhCSF4KEQwNwVKtANUe4
         gAKISjORX+IYUrOTDRcXF0HjJHzdnqVa2Hx1aOH/EjPqt3T0QCqBW6a30PxE2T8hJhXj
         wWW2pA8mdmUgc3ECmanwdxHTQ0Hqp02e5T6qu9Qh2PQiDoQtu8EPThmM0kgfRiiWIHWm
         XA2VGk6B21g4rgVwVadR3gyHsdSc6y6lDW9hQBLVu7TSG4/8iUvpmAuv9DUkEA+CtsmS
         CNg7djuAxJnH+KDpMbrHxv0jGboPoY6At6wHyeBHhISqoqKq2mYRspKxu4LMjtlZg245
         DdxA==
X-Gm-Message-State: AB4q+uEvZRj2eBroj6bENr4HpOJdMSMA5VCR6hfvQYvQUIUsVaGEZKrH
	56Ul0g/LM3guG+lxSJafISN5xOSQjqSaWyJSQoc32WDncGMpub3j3OZho28MVgzVIH084FxAhAQ
	mrcPVLFY=
X-Gm-Gg: AZFdTZdc4skgZ6IKNn0+So/PT1fPdDKtGcyDnRji1d79SE+YkcKnsCbkrp+mbsbG4UF
	TGBcesWCyffDWmoyDRvP2rvRb+FCA+CemxNHtOCvKxX1XkwdPRYMm6L8zIYZCuQF8+BsDpGhcJv
	fETNGJBI/os85ye/G2PbiWDk5IpcweLJmaClBXMZzV4pcDE5Lo5b7Py7Bsy2AE6x50utZ2IuizI
	H2tyjSYf6DwR6uJWU9MYcbmwuMQRYMIDywlPxp/+ThcLV/9rNSkzH+ZSCAqwAdsUA9JfznmgJPG
	iGy7+jd9H80KmgjbOoIs6PM6/cCfcCugp8mumT7vPHJV7JN+bM3P7v96+nXLe6dfD3lfkcTijR4
	I7UJa4ppkDEA8GNlT4+5XG7gdpZGaYJ3R4RWFLFaap/SDeUSZEivPzx35oImmBW1R1Gpg4YvQc+
	k5Wj/iHQML8GMBLc2m5kPdv392scFmFTRBEoJJWtj9+WXp4FL6UHBWVyVSHJvlsKqID1iYDU02S
	V1WR3AV/OXKZAuA90RxnZn9EDh1LurJX1IVJdIrT9oZgnpUK+OozZYZcsYQm66TQH3HmP1vdy0X
	PtLR9KQ+9Kww+5o80ljLZKPBQHr1DCNhm4d9R1IwMj9d5jpYIi1kkRF+Q5Wranc6oBZ4mLKauCF
	4kh6KWlLjxGim4wT329qjpA0FDJImvLlB4vZjq6pcEdMnpbvyoG+0tz/yrQ==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr151253445e9.11.1798552028111;
        Tue, 29 Dec 2026 05:47:08 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm40809904f8f.39.2026.12.29.05.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:47:07 -0800 (PST)
Date: Tue, 29 Dec 2026 14:47:01 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
	Jerome Brunet <jbrunet@baylibre.com>
Subject: Re: [PATCH 2/2] clk: amlogic: axg-audio: Add S7 support
Message-ID: <azO3Mem_b1PxagZb@macbook.tail959722.ts.net>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
 <20261229-s7-audio-clk-v1-2-3e46e97f5e82@baylibre.com>
 <sashiko-outbox-291466@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-291466@kernel.org>

On Tue, Dec 29, 2026 at 11:54:04 +0100, sashiko-bot@kernel.org wrote:

...

> [Severity: Medium]
> Should s7_audio_hw_clks[] omit the SCLK and LRCLK clocks for TDMIN_B,
> TDMIN_C, and TDMIN_LB, or restore their missing pclk gates?
> 
> AUD_CLKID_TDMIN_B, AUD_CLKID_TDMIN_C, and AUD_CLKID_TDMIN_LB are omitted
> above, while all 15 of their SCLK_SEL, SCLK_PRE_EN, SCLK_POST_EN, SCLK,
> and LRCLK entries remain registered.
> 
> If those blocks do not exist on S7, these entries expose nonexistent clocks
> backed by reserved registers (AUDIO_CLK_TDMIN_B_CTRL,
> AUDIO_CLK_TDMIN_C_CTRL, and AUDIO_CLK_TDMIN_LB_CTRL), which CCF reads during
> registration and may write in clk_disable_unused().
> 
> If any of those blocks do exist on S7, the omitted gate slots stay NULL in
> s7_audio_hw_clks[].  meson_clk_hw_get() returns NULL for sparse entries and
> clk_hw_create_clk() passes NULL through, so axg_tdm_formatter_probe() would
> accept a NULL pclk past its IS_ERR() check and leave the gate disabled.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com?part=2

Nope, those registers are not reserved: the TDMIN B, C and LB clock
registers are there on S7 and the clocks do work, I measured the three
SCLKs on the board. Only the pclk gate bits are reserved and that's why
the gates are not in the table.

Also nothing is going to request the missing gates because the TDMIN B,
C and LB blocks themselves don't work on S7 so they won't be in the DT.

As long as maintainers don't really want them gone I'm going to keep the
clocks as they are.

Cheers,

--
Carlo Caione
