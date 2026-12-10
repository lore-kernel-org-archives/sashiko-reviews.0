Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938522;
	b=P6XdIlp66NwIQfUcUT70XBfqPWcd+XgewugdGyWlnbaNeztpQwt8yCnd0p4aPMj0uKCH
	 FIZakXQYUoJRZY3sg1Orm6XNxFDQT80G9jON6LEqFMIjHn8Mv2kWl+pE9uHiTaqGt/eQr
	 WQvEqlmREft8ki21CP1HdTFHjsYKvE6c452OcCpghucuDnhW0PJbygg+URYpjUuZv6E0m
	 wpIQHt2OQYnI4FB2R5GcYcwoQVdVDxo0C5wJryme0tzZrQDHd79lbXMDOuN780QcPmAgG
	 1pVOWQQG4nbcWo4lcQin31aaFH/nhCZrKudkqxcjz0kNup6+bgJSPBW7REN08UqllMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=slQuC3Cd3rRLcyUU3sPimJv2tBJWRpse2d2SbfucTx4=;
	b=o4X5xd4e+Z8JatJ1gEzDxgc4frRHoTanR04URMSK1Qr8i4Q0YsZPe/YAzRlcXRw/lB7W
	 FRHVDOxYsFxkiddwD0G0PNaM8K+nzb541CNZdKuOXkksC5kiyy7YtbM5Ao7rWQYaflcpl
	 D90RVDkDhBlw7EqDGkPtewfZkCog6PqtwKjxYI0R3rc1oKvwZWcVMSIB00YjOUminEbGa
	 USSH2Ts0JvQLASLdTvIFT+W0PCFp0APpGxL+vuaC2NTmwaA+EzHRpe6H2yB47C0mG/iSV
	 zh+KJLeXujXMFTWgHDFFI5atHGhI0VJXDNf4Rj5HjMYMOxnfH8Wf5ayXgoIy3yiXOVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TVzeNsgB;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46C7606A327
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 21:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46C7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TVzeNsgB
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e09aa5264so122009f8f.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 13:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796938520; x=1797543320; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=slQuC3Cd3rRLcyUU3sPimJv2tBJWRpse2d2SbfucTx4=;
        b=TVzeNsgBj0qppL6/fRWNWZsBuwCGTXESwcv8Kx1tag31Zrf5hkBwYCRPdnGAGeMIys
         5H/iKQHm3tTFi/+GcWCtantzvhmXPD9CSGlVV1cghoaxBB0i/7n9XNAr/qoPRPk7KPub
         mFWq2l5vfK203H6mGkHAFEkdXuau4UnOnQT8kibNoPfupOoalUDlTMVcBXqYyhqXC4vU
         FW2VQj/R2XkLMOYO9/CjbXYRsd2NSQhw+dktoMiBZDNgVAyEunW287VBpYiRrHFR7b/c
         tkxXrVIckTKlZ4O0g34eZp5VlXZZijeiGSCJkz/0Jfp+DPymTT2L3wEBJCNsijo8Q3CG
         qWFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938520; x=1797543320;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=slQuC3Cd3rRLcyUU3sPimJv2tBJWRpse2d2SbfucTx4=;
        b=DdrURUtnBy1hz+Toy8RsXqnNoAu2rmgPLQa3KyvBSJy/FN3SxNTyQIYEmWMAyIW5cu
         r6oCje5cIDrKlYKHac5ZcoNq5BP/6qpp2YKBlhHT607XRrfTckBYBb5BIk0I7TCsN/ul
         Cf7DPQ2eZVIPcwJLaulTN3foig1eBT96E2y7CSfNbsCXwtGauQ0gKrOAuZEIzFcyZp5N
         GlAQe7ZuXkgZ36QQdyFGXR+UpofoP0+5i9U3jx4czYBU2ruFDGvqoFQ0REjUn0GX1qe/
         LY7+7CRKOSa2y7SPDy66bG1XU7BqII04IT5ylOpByXmBUzKfRCpAK+1ijkcmSI8IwuQ1
         O82g==
X-Gm-Message-State: APuU4Z+wPTcf4t+iyNjpeTDFOhjkdM5r6UGJmR1JaKg/VHrf9BuBxi3S
	x0EI4QbsPNNCuUjGP7O2s+r320IlmeDL6Ak24EkXcWaxO7bh5mkw+kju3TSuBPHySXYknEtFud9
	9kKxeqK4=
X-Gm-Gg: AZFdTZfd/IljS7A5Lk5uKbDWZ9Uses4I56pcHNN744CMCfdzOs+lvXL0KmqEj5aX1Fw
	dzUrmwTxMzbRVVIdAodEgNGK6jKSlbbYH/xnkk/5gifOYjKWz8YvrsUxQmfFuLSGQdJ6d9mnNJ3
	XB/5vLji1+aV87Ig+G1D9ci9TtuNe1JSOU0nOigqIDcYJCMC6hAIk505OBKk0IFpu98BBDoitOH
	T2nQwR2N2OmlkG5XqqRgAPsExr7gANvrriI5YqvtR8JYkdBTKPrQlKc5MASECNHYOtxTxQFCdKU
	UFwUHAJCdqKEb4ADjgVCbib8G8Jdj/f1hifwFfQYHsROfP2i7aVaEt7y3H+D7OtyUeEkbwWDlNN
	XI+YfSsffdktMu8pWtPRAVu4UrUUJmjyeAS4NMSu/ab5DuDaxxiWjxMnt2kodliO4jvoSxuVo6Y
	DsCKmuxAo4Tv+9YbVvFIYm9zfQ0mhYrb1nmDjRL468oewuaORwxDiBKwhuE+9VTtANswzSX7qfr
	u6KcDjvtEf1aIMJtGZWhjnScNWkQRyZgmRqg4g7OqKlOKZwMvrkmAKi5K0PnEmCrYg222FQmENX
	0ksE644b9eypZ5a8SOlRi4rhNoCs0X7ydfRw7WMO+swD3jx0xwt46Mmsv3asGFlyh/dNvbe35oG
	tOxpwv4kgM5qGn6arpE7F4dSmkDFb9a0Qt+/p
X-Received: by 2002:a05:600c:c173:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc27b8fcb2mr10198225e9.20.1796938520058;
        Thu, 10 Dec 2026 13:35:20 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm1169185f8f.39.2026.12.10.13.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:35:19 -0800 (PST)
Date: Thu, 10 Dec 2026 22:35:18 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v2 1/3] arm64: dts: amlogic: s7: add the SCMI firmware
 node
Message-ID: <axsaSV8hdzM9GJ9Z@macbook.tail959722.ts.net>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
 <sashiko-outbox-261409@kernel.org>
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
In-Reply-To: <sashiko-outbox-261409@kernel.org>

On Thu, Dec 10, 2026 at 15:11:50 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: amlogic: s7: sram@50f6000 omits no-memory-wc in
>   secmon region
> --
> 
> commit 33cdd9c318a380e85f7da9f51a1cacb6be520d2a
> Author: Carlo Caione <ccaione@baylibre.com>
> 
> arm64: dts: amlogic: s7: add the SCMI firmware node
> 
> This commit adds the SCMI firmware node, its mmio-sram shared memory
> region, and the SCMI clock ID header for the Amlogic S7 SoC family.
> 
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > index 64440df4f5426..69dec312e7d6e 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> 
> [ ... ]
> 
> > @@ -109,6 +110,34 @@ xtal: xtal-clk {
> >  		#clock-cells = <0>;
> >  	};
> >  
> > +	sram@50f6000 {
> > +		compatible = "mmio-sram";
> > +		reg = <0x0 0x050f6000 0x0 0x100>;
> > +		#address-cells = <1>;
> > +		#size-cells = <1>;
> > +		ranges = <0 0x0 0x050f6000 0x100>;
> > +
> > +		scmi_shmem: sram@0 {
> > +			compatible = "arm,scmi-shmem";
> > +			reg = <0x0 0x100>;
> > +		};
> > +	};
> 
> [Severity: Low]
> Should sram@50f6000 set no-memory-wc?

As long as Neil doesn't really want this I'm going to keep it as is:
this follows the existing Amlogic SCMI shmem nodes (C3, T7) and the
region is only accessed through the SCMI mapping.

Cheers,

--
Carlo Caione
