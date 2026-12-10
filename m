Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938310;
	b=AW1WffcZRdddJ+pkcORgoOxsaZDE72XQoMaJlG098gMegEfemzpFloR8YPo5kFBBaG2a
	 LOAi9CSQC7o7b3m6HMZJhIlPYc6jC2+6RNnd5Yh3WoybtIQATg9iEDwVtTtjtU/Sbf8ep
	 85D8vsatRDnCKk1ebhogsAjx4AFTNfgYHSAH9aOEZRSruCAZCNFa2PWdsmGGlyw7AclVQ
	 OnP7RbROPXh4bXnFRVLIY34XTQdEaWrhulusWSWVrv/buGMTlUg8qECYy2+/nPP0UZebp
	 Gw8K4+V0u811O/OM578gfWYmZnTdhsutyVxdjupcY2Y7q8XU90ghTQWtGX++re+/hzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+TmENWqo3tVSVLJMG4Rfieo08GMAVSk/jOVjqupyrFA=;
	b=PvA+TqxwixRTI6E6HaiuwIzF/fm3wvPNV2D0JyDhianAePnX0sa+e6LqZqPHVwYkZLIw
	 boSI6zhl34SeoB2OdIkp0SHLknDKivRijlFOByPVxnf9MC6HzaVzVkErd0MhM6D3h+/WC
	 v01NqY4KcPnzubSc9EmUfGr33/pZIrnMIl36B02lZw745Mz5RXv2F5V5PfntaY6nSN2js
	 TnJNtU1PzJo/sRQIs5y6o9VYierQHke5/ZYgB+3Tn3Ma86KX8DBCz0ueCsR3dr3pYIRaE
	 g/Fv3oHxzRM0WkN35KIfcFYZY3BnLItPpAKI/ITtaGDwb5DZRN6Dqvj53MzmD/6E6Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MJwZ09T0;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6C6606A698
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 21:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A6C6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MJwZ09T0
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2948c65dso407625e9.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 13:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796938308; x=1797543108; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+TmENWqo3tVSVLJMG4Rfieo08GMAVSk/jOVjqupyrFA=;
        b=MJwZ09T0JnHWvMAbKC/BfcoPHUrsbzjxOBKRJCJ7hS5CEdPTI5sITeChc/sAGhKdbe
         Uv4HAZyuwMIw/8SWiXullb2sq+xu77KLb9G163Jlq9iRUxYlxZWUjXPuc7Vn5w7ZiM57
         91EvWJuHNUrfVrAvTdM9epFQGe0s6ryP1Fmn6ggqVB6M+nAxb7l3oDqXPBzb2OfeG4eO
         kb0bXFsHPkKFk33RvSpz/ZjLBdJTum9en770TmMe1SwxzeZuPj6lflP+VgDl41+I5/P5
         LUkrdqu6y4jiTAMfcjeiSONiPLWyOrs84D6/lh76zm8UwehabNG9w2J8XEE4NWR17PXQ
         UKrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938308; x=1797543108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+TmENWqo3tVSVLJMG4Rfieo08GMAVSk/jOVjqupyrFA=;
        b=1PVdugKBBXetK2rFKMwrG0fUdTtmaAw+GkiNKOu1vbOxjs0mB+w8dl5eZAyxj9I9Zo
         DzNhRCuAHwdC0n+T4VoUZjUVhGhRb4CEDcmI0z3O/sNXg7f/MupWt1pLxCfvL7PQUIDH
         bAWytMxIhBFKkHKTQkMwjYy0Ijd//XuWKEadugi5PMY1p/05swh38asBloJKTYk0yS6G
         FOXKq8nZEUTM+UBAK6lwF1wic2NGi0/CJsvuQpi8rsdtkAhPWcZS5JG8/5OlN15cXHGX
         p5Tu3VaRltQ/EgyORtAON6GMz5vGt8vn/shkPhJY1CDHexaOxXRdBf/9zN/V5rsRHOjT
         5k+w==
X-Gm-Message-State: APuU4Z8qHrluWxTN1jHweWd0v/x7tomLOhTSiRXPbUMwHzKMJKwRMole
	buAMqxzgE8L88CBb5ETSaUgmVqiFYyIcveQfqR7XtXRrNIFidgIDxle4nSEnsUHum69JSwHfEkp
	yyid6aZw=
X-Gm-Gg: AZFdTZfpl/9kytEpTVl3Z11Rm1bf6/SBCwzzv9roBTQMs9yIc5hFP4mMTHaym9mzWCN
	FjJpw27CehsqGc0manEB5i6b8X2afQu+qQIB5g442U1dUhJCxp2g/17UJenmjRtYME1EUCIjzBg
	r/CSxvcNdh6d/sLLMsrOPLbaLSHM/h9YHuRJ4yyTUI3MLFvtbqijUlO5WNdG/iRtn4k1uWP61/w
	g9TkoboiwXLMYYionItZz97h6BuPklfebJY0GK+vDrfvxXdeBYF0nYNZLdXRCubcyMeo1LpVuTy
	utRNSdjpejGNexL03EBPN7g3X2IE5kcAk4f/UulLYPJAvgJ/Ctq8Aa5mlECd5DpmdwFvHb/bKmE
	+Ze8Xv7GTMSerh75nkLhcqb7OmkNi7P0zfDAqB2+9z2KQlPsk5SmRT3R26ddgcLh8BTdwWNqzBj
	+C52hfe1lOlPA81jKxKnDxZsJZDMCtxMkAU5qtEuSIE/nRo2wK4jO3XIcq7Y1MHQVD7Wr9vdDZL
	ypA/CcZkjx4/6vXyRZGIrZ4g9y6PK4GWkHrZA6X62sBD0gNVxZSVZKcUdBn2NLfBz+aiS6oa8DE
	nMWLsXIj/pVxQrGBiCg3pbxXKAq08lPlsL+/gURJXxEH35OTJb9ubqIRg3bbDrFFkI3iq3HPRJr
	OLqjRdzT00UlRao5rgDBcsKOj98rLDFKwIYjK1v3ktS231eudKsuc+SEIIw==
X-Received: by 2002:a05:600c:4f16:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bc27a40fa6mr11642565e9.30.1796938308335;
        Thu, 10 Dec 2026 13:31:48 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm12359695e9.1.2026.12.10.13.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:31:47 -0800 (PST)
Date: Thu, 10 Dec 2026 22:31:42 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v2 3/3] arm64: dts: amlogic: s7: add the peripherals
 clock controller
Message-ID: <axsXpfD46zosYyKA@macbook.tail959722.ts.net>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
 <sashiko-outbox-261426@kernel.org>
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
In-Reply-To: <sashiko-outbox-261426@kernel.org>

On Thu, Dec 10, 2026 at 15:19:36 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: amlogic: s7: clkc_periphs gates unclaimed uart_b
>   bus clock
> --

[...] 

> [Severity: High]
> Can adding clkc_periphs without updating uart_b's pclk cause
> clk_disable_unused() to gate off the active console UART and hang S7 boards
> at late boot?

Almost. Actually on S7 the console doesn't actually die because the
firmware keeps the bus gates enabled in a way Linux can't override
but agree that the DT should describe the real pclk anyway. I'll add a
separate patch for it in v3.

--
Carlo Caione
