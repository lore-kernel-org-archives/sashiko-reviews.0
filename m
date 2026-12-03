Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314644;
	b=D5XlNX/wc/IoUMsAaEGxYgfrwKENSCcti0y/eZhDSUTW3kfYFuLofDtvQztwy5DT8rs5
	 E2yYjHAvL43wjsz6yt3cZmVZPnxMP/VVatAZ6Bo8AhKnRG2josTbTktpe7igH7jqXkTEm
	 WYwOikLzKeb7sCpz6UY2FBfmbcfqqGGgV6QYWFUzF4Yoz7McAuwseFWOcuqRBwCNvSdGM
	 whK01/4LTBUMp1Qaa4Sk92GYGj9Z6lI9Qb3qycRTIJqqq1hec7LFnUW3hWh1XCdXZXKJN
	 HfEkp5aFj/ZW8redwfuGQPueExv/HBsleBoKu5fnw10CyMDYZQrUBfcAykty+WmNhsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VftzgRBPi0gcY/BCaI7O8Cq5msLjzHMbEMfgi1dwx/M=;
	b=Z2tZLCq1S0vok38ZlGtENb1NDIOJBMDZeKIZEHx8cZ8rIwIih8/qrXNdWt+yBVi5G1Ib
	 se7TxTqT4JmsSSU3Yhx0ZdXMP4wdcL5h+F8trp6xQWINJ0pdmDsHlLibhKSxPTQZi7a4l
	 umD/P4qrOHVAxcjMmZGJV6t2xhctEI1wyoKxuqDdvBcYsbWPJfHYgHSDPZP6kkSmd2Dh4
	 cZYb01VMYbtr6A13AFrn/dTDGzvurzJkUVglVSewm8CRubBG8V5kUzIx/V9oCBXwYJGiI
	 zbvkoATOLPxpRWLis88JlVQJ8Amcuj2BorQVDBs0rMMDwb474fMZhn2hluBG93I1j0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DwNNLDhG;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BEB606A335
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 16:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BEB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DwNNLDhG
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1717150a12.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 08:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796314642; x=1796919442; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VftzgRBPi0gcY/BCaI7O8Cq5msLjzHMbEMfgi1dwx/M=;
        b=DwNNLDhGp9RT+ThaIUm/OUKDPO2c1UokSI7U8wVANucvGSjuCSpL/zB8HnTGXheIJ4
         j6ipnVoK2h6WFzMtwiug/gNXVX+wH589cm0X+ALqkSizrtrD/mco78vMfLKcinp4agSS
         Ep8WYUhZwcrAjsN3xkkHUIgWiuCTCEnCPm+b5AS4XP6/vPaz7V95d4EfFxr+JY8Z0iOf
         2GIjmXdnjaAk+3tFiqHmMPXIlW+naglZixEmR0B58fXZmx7GqZxqinhfxfEVmy+OKUw6
         cAx4r8z7AerfZwjF3axgefl71dDuJh1Pqcoyz/m6R/EXMVLqcL/FKsMb/K7j+oCIID6T
         HAkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314642; x=1796919442;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VftzgRBPi0gcY/BCaI7O8Cq5msLjzHMbEMfgi1dwx/M=;
        b=1ezWXsJYlSuvrIZ3MSbfcWHidZYr0sSKYQKMhcw7Rvb5Va4j6kvla2HE1E5acRiI1Q
         b66xqFU5L3PTXBvJWJ35JVkih3pWuS1ic7NQAMthmUUs06oY4zU3rXITxA8F+u5mguQc
         yoGGZE6gWXSRuqVSDEQMiDtPUR+9hNUUoUlksGmme8qJXgAZiTRx6kUzq+w27E91DGy3
         kjC3YXvclLHAKHYdxhYl7+H9ZoVxRgGUZiTsMir1L5K7UkKYKssjdkHJ59AppMedZtE0
         crT23CMeaUG0nKeGVT9tWI7ixuFkcwiHIHPTeg3Lg+Nu7seVVm7MUVwpChvYa92gu3K9
         Dd4g==
X-Forwarded-Encrypted: i=1; AL+hErHpDY6kad6qNHhOB7sdNsof1ylPaNCAiRIwCTxkjozAqPDnMYr9zAvoIgw2BK9pu8t+owZjanVSnIvPRRGmyVY=@lists.linux.dev
X-Gm-Message-State: APuU4Z9UyKRicKGz79IeTlD8hZVT5IAzfXDn5N8INF/AbG0x6ZxYCMGq
	sh0pcxBAYhZ25FN+dnsQjzx7Lpsb3YmmdS010gLltnHeKxhhuR8+UYqwBT3TvEg1PDo=
X-Gm-Gg: AZFdTZd4j1xRwduYuxGWRivk/YgBvgBBwCS+J5K+o17zH8l6Z2Qsm6BqAAIoX+yNNt2
	sRN1Y9J6n6ZPQ28YSIvMlCpTG7UFEkYL4Uw1WNtQBhbePn6r+ISdz3WtAzOFO63vD0oOx3MvqDt
	j96KI4uZSgR5M+8L9SF4F983KbEj9+3DHbUYDRcdejavlJmWkf/gw1z4+bDIYfhk83z1c09jgB+
	IL02N5qh4fO5V6CmptNvWu08D820twqizIveJcBUDjaA2DobcUr6yfou1b6ICmIFcipOYpv4GBC
	V94148y34rayUtua2gjuQqbr89O7c643ZOu+VCyBkLccLk1CD+PZwQ4FSM9u2qqgl8TyWAdpuKD
	hr5bm1EKAOsXhZQQfS3U3FAOVFWnX8BPqZBziGwUTGXHvrzKOmF1qO1LGeT9CcAv1jG97BX/K3f
	56Ky9RPUYUM67Um59LnCTy8OJaecbuoWSzHRY0Lj5nnmiXMNykrArZgWni4ci0rzyy5oTMfuLjv
	uPSt4qloxZxFb5pvnXR1yFkx8gCzWURIvXt6PQUPyqaqqFx3UvIzKiyjyqJpp0ohtgGM+aP8sCW
	So4K3P/PUMVqc2i56MwVoph3qoptSTRFtkpEkD83iayDCqkb
X-Received: by 2002:aa7:c710:0:b0:6b7:37bf:13bf with SMTP id 4fb4d7f45d1cf-6bc9c4656admr1148186a12.4.1796314642231;
        Thu, 03 Dec 2026 08:17:22 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm17200198a12.25.2026.12.03.08.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:17:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, sashiko-reviews@lists.linux.dev, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
 conor+dt@kernel.org
In-Reply-To: <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
 <179630455194.3767986.11607648073194181268.b4-reply@b4>
 <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
Date: Thu, 03 Dec 2026 17:17:20 +0100
Message-Id: <179631464066.3767986.13287406761565723851.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5357; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=oXid1ja1wCbePz8Bhr/HGDWDuL8wha3QiO67heyYG0I=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC0wSYE6VPv7ofU5wUm/iC9VsP50I5jfvNvKtfLrT3P
 BH4pnR1RykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZyV4yRofXvhLJlSeorZsY/
 Ny4O1Wlf3ezSfthM6dy3VANxsczKa4wMO9lnHhb65xhS8ijry/t5c+8Z9DBfsJLvWxZSkOKU03S
 SEQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 09:59 -0600, Alex Elder wrote:
> On 12/3/26 7:29 AM, Jerome Brunet wrote:
> > On 2026-12-01 12:22:47-06:00, Alex Elder wrote:
> >> On 12/1/26 10:21 AM, sashiko-bot@kernel.org wrote:
> >>
> >>> Thank you for your contribution! Sashiko AI review found 5 potential
> >>> issues to consider:
> >>> - [Medium] clk: tc9564: conflicting OF clock providers registered on
> >>>     same DT node
> >>> - [Medium] clk: tc9564: premature kfree() of reset_aux outside
> >>>     reset_dev_release()
> >>> - [Medium] clk: tc9564: missing select AUXILIARY_BUS in Kconfig for
> >>>     COMMON_CLK_TC9564
> >>> - [Low] clk: tc9564: hardcoded adev->id in devm_reset_setup() breaks
> >>>     multi-instance
> >>> - [Low] clk: tc9564: unused lock field, write-only gate_data, and reset
> >>>     header
> >>> --
> >>
> >> Summary of what's explained further below is that all of
> >> these are legitimate issues that I will address in the
> >> next version of the series.  The first one will take a
> >> little more work to resolve.
> 
> Thanks for your review.  I acknowledge what I'm doing in the
> next version (to be sent most likely today), below.
> 
> >> 					-Alex
> >>
> >>> commit 36b5909afe8d085c12caff8d18e2b1828c4c5a70
> >>> Author: Alex Elder <elder@kernel.org>
> >>>
> >>> clk: toshiba: introduce a TC9564 clock driver
> >>>
> >>> This commit adds a platform driver for the Toshiba TC9564 SoC clock
> >>> controller and registers an auxiliary device for the SoC reset controller.
> >>>
> >>>
> >>> [Severity: Medium]
> >>> Should COMMON_CLK_TC9564 select AUXILIARY_BUS?  devm_reset_setup() calls
> >>> auxiliary_device_init() and auxiliary_device_add(), which are only built
> >>> when CONFIG_AUXILIARY_BUS is enabled, so linking fails with undefined
> >>> references when no other enabled driver selects AUXILIARY_BUS.
> >>
> >> This is correct.  COMMON_CLK_TC9564 needs to select AUXILIARY_BUS
> >> for exactly this reason.
> >>
> >> I ran COMPILE_TEST builds on a bunch of architectures, but never
> >> saw this problem.  It looks like this already gets enabled on all
> >> the architectures that allow this to build (arm64, arm, riscv,
> >> loongarch, arc, mips).
> >>
> >> Anyway, I will add this select statement for version 5.
> >>
> >>>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> >>> [ ... ]
> >>> [ ... ]
> >>>
> >>> [Severity: Low]
> >>> This isn't a bug, but <linux/reset-controller.h> and clock->lock appear to
> >>> be unused leftovers from splitting out the reset driver, and
> >>> clock->gate_data is only written in gate_clock_setup() and never read.
> >>
> >> Yes the lock and reset-controller include were detritus that
> >> should have been removed when the reset driver was separated
> >> into its own file.  I'll fix this.
> >>
> >> It's also true that there's no need to store the gate_data
> >> pointer.  It gets cleaned up by devm_of_clk_release_provider()
> >> and we don't need it once the provider is added.  I will drop
> >> this field from this structure.
> >>
> >>> [ ... ]
> >>>
> >>> [ ... ]
> >>> [ ... ]
> >>>
> >>> [Severity: Medium]
> >>> Should only gate_clock_setup() call devm_of_clk_add_hw_provider()?
> >>>
> >>> Calling devm_of_clk_add_hw_provider() in pll_setup(), fixed_clock_setup(),
> >>> and gate_clock_setup() registers three OF clock providers on the same
> >>> dev->of_node.  Because the PLL and fixed-factor clocks are wired as
> >>> internal parents via clk_hw pointers and the DT binding only exports the
> >>> gate clocks, the extra providers mark the DT node initialized and run
> >>> of_clk_set_defaults() before the gate clocks exist.  Also, in
> >>> of_clk_get_hw_from_clkspec(), any out-of-range clock index falls through
> >>> gate_data and fixed_data to of_clk_hw_simple_get(), returning pll_hw
> >>> instead of -EINVAL.
> >>
> >> OK this was something I obviously didn't understand.  I followed
> >> the suggestion of setting up multiple hardware providers on the
> >> same device, and now Jerome's "That would means have a 2 cells
> >> controller" makes a little more sense to me.
> >>
> >> I'm going to have to look further into this and reconsider how
> >> to implement these different types of clocks.
> > 
> > You've registered 3 providers here on a single node but all you
> > can do in dt is <&clk N> and this will basically return a clock from the
> > first provider that does not error out.
> 
> Sashiko pointed this problem out as well, and I proceeded to
> address it.
> 
> > Even 2 cells is way too complex for the job as I previously pointed out.
> > 1 cell is more that enough. If you don't want the provider to expose
> > all the clocks, you are free do to so (though this is type
> > of filtering is rarely correct in the long run)
> 
> The next version registers a single provider for all clocks.
> That means there's just one clk_hw_onecell_data structure
> with a hws[] array covering all clocks.
> 
> The provider only exposes the gate clocks, and a custom "get"
> function passes back the clk_hw pointer found within a subset
> of the hws[] array that's associated with a (public) gate
> clock ID.
>

Well I think you don't anything "custom". There is nothing fancy about
your device. Just keep it simple

-- 
Jerome

