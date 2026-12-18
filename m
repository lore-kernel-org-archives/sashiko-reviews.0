Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587414;
	b=ebXN7ScUf81GuGFRBU0xkRXNxXsYOyDqhxd7BxL6MAw0TczOOAZE49Ggaden9iaLbReL
	 EW4jbMGSi+QamLDSoX3AiuYPrSa3JgJz1CVMd9GYgc9AGEuZLTM+40cU/16jTtWz9l5BZ
	 2E9W54i4qpsAe1z5AAicUG0tqarUJkuwRWW/Z6UwztjkDYH+FmS5zoc6oBUZXGMydaTHk
	 Stkh3Chm3HIBjcN1L8yw1tOWAseXQ/NaL6Y3lUINWhJvkG34SGtLLXiN9SzGDerTgYBPP
	 aOqVDek8lcUdFOCrvDQFUeeBR1uJmTXLcjwS11xsLx4ybMZXw+LhhABu1SoywmTlZqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587414;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:User-Agent:
	 X-Last-TLS-Session-Version;
	bh=7LWIM0O8k0mV+WhuOOf8LSm2xtJ42YFWTo7/G6VEL/U=;
	b=tRuURYlUEEqvOIVfoW1aKguYQ0afFNSHeGM5iDVM1In/U9vYUwz2QFsFHISHBW+p/ZWf
	 oIVZCh3YyqIFccfWj5vKMdDyngyUUkHntAxOawRH2Oq9wCobXVCfAoIjc7CeL3AcnR8Xd
	 xk6/2pVblnmpZVkXB1t34UizP8j5koifADKSTsjgDcFGV1opSJSzEzhTngdAGLnjJuUy+
	 HhrhaQ1/W5FaS1CLdTzpVk9opw4ad5pWSnDmakY/KcH8d8naHk/Yq2rlwYWKIN/bQBISc
	 5RRb4LDvbOCWxDW2hL298I/9mCJYuLDpC1vrLLKIrarYHXSOlALdqxg+ll8zzNHzRBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b="NUvR/kDH";
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A07606A331
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 09:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A07606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=NUvR/kDH
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F361E148DA27;
	Fri, 18 Dec 2026 10:50:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1797587427; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7LWIM0O8k0mV+WhuOOf8LSm2xtJ42YFWTo7/G6VEL/U=;
	b=NUvR/kDH82S6y6P/ktzGsSONLhRYVNusCJD13E1HV5R5GvtdNC2cRkn85gxXFRrqZxu7wB
	2nwYVZA7Vm/TYgfZAiXBu6Gv4cgNd+UGnHKus8HDOILMKRvyqx3tLnbr9KNqdNHwV2YW+U
	1fguFlnYSxyIFrbCBPzN7OUxkaM6NQGRqfEuJW/n8AXoBAvbw33rKbr/IdhohO46E4jW5N
	qzUimFnBsHSpcPNlZ0bcZaYr5F8xi2JZgVSuJ+AILKSdDu98l7s3ZCIbipm0zz4S6jtBcw
	07C35zzaxxw2c0bnKscKrRV+68oEAaXYeTCjPC0dxmbv5JE1Nx6ap47IOVMwCw==
Date: Fri, 18 Dec 2026 10:49:58 +0100
From: Alexander Dahl <ada@thorsis.com>
To: sashiko-reviews@lists.linux.dev
Cc: Alexander Dahl <ada@thorsis.com>,
	"open list:COMMON CLK FRAMEWORK" <linux-clk@vger.kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	robh@kernel.org, conor+dt@kernel.org,
	claudiu beznea <claudiu.beznea@tuxon.dev>
Subject: Re: [PATCH v5 03/16] dt-bindings: clock: at91: Allow referencing
 main rc oscillator in DT
Message-ID: <20261218-penny-tweed-2dbf1b4990e7@thorsis.com>
Mail-Followup-To: sashiko-reviews@lists.linux.dev,
	"open list:COMMON CLK FRAMEWORK" <linux-clk@vger.kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	robh@kernel.org, conor+dt@kernel.org,
	claudiu beznea <claudiu.beznea@tuxon.dev>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-4-ada@thorsis.com>
 <sashiko-outbox-254054@kernel.org>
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
In-Reply-To: <sashiko-outbox-254054@kernel.org>
User-Agent: Mutt/2.2.13 (2024-03-09)
X-Last-TLS-Session-Version: TLSv1.3

Hello Claudiu,

Am Mon, Dec 07, 2026 at 12:51:25PM +0000 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: clock: at91: SAMA7G5_PMC_MAIN_RC reuses PMC_CPU
>   clock ID 12
> --
> 
> commit 5446a5867e8ff2cc95472bbe66ba5a36dfef8b3d
> Author: Alexander Dahl <ada@thorsis.com>
> 
> dt-bindings: clock: at91: Allow referencing main rc oscillator in DT
> 
> This commit adds DT binding clock IDs for the main RC oscillator on
> SAM9X60, SAM9X7, SAMA7D65, and SAMA7G5.
> 
> Link: https://lore.kernel.org/linux-devicetree/20250207-jailbird-circus-bcc04ee90e05@thorsis.com/T/#u
> 
> [ ... ]
> 
> > diff --git a/include/dt-bindings/clock/microchip,sama7g5-pmc.h b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
> > index 27668634b0a2b..d0cf7d521bf0a 100644
> > --- a/include/dt-bindings/clock/microchip,sama7g5-pmc.h
> > +++ b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
> > @@ -18,6 +18,7 @@
> >  #define SAMA7G5_PMC_AUDIOPMCPLL	9
> >  #define SAMA7G5_PMC_AUDIOIOPLL	10
> >  #define SAMA7G5_PMC_ETHPLL	11
> > +#define SAMA7G5_PMC_MAIN_RC	12
> >  #define SAMA7G5_PMC_MCK1	13
> >  
> >  #endif
> 
> [Severity: Medium]
> Does assigning ID 12 to SAMA7G5_PMC_MAIN_RC break DT ABI by reusing the
> retired PMC_CPU clock ID?
> 
> The commit message states PMC_CPU was never used in code, but commit
> 91f3bf0d5315 ("clk: at91: sama7g5: register cpu clock") defined it as 12
> and exported sama7g5_pmc->chws[PMC_CPU] (cpuck) in sama7g5.c until commit
> facb87ad7560 ("clk: at91: sama7g5: remove prescaler part of master clock").
> 
> Booting a new SAMA7G5 DTB referencing SAMA7G5_PMC_MAIN_RC on a v5.11-v5.15
> kernel resolves index 12 to cpuck instead of failing, and an older DTB
> referencing PMC_CPU on a new kernel resolves it to the 12 MHz main_rc_osc.
> 
> Using an unused index such as 14 (and passing SAMA7G5_PMC_MAIN_RC + 1 to
> pmc_data_allocate() in sama7g5_pmc_setup()) avoids reusing the retired ID.

Despite discussed otherwise on v4 of the series [1], apparently that
value PMC_CPU = 12 was actually used in code, at least between v5.11
and v5.15 of the kernel.  If we re-use it now, we would break dt-ABI,
but given we break it anyway with the new clock requirement later in
the series, what should we do here now?  Use a save value here and
document why 12 should be skipped, or re-use 12 because patch series
breaks dt-ABI for sama7 anyways?

I'm not sure how much sama7g5 based devices using old kernels are out
there at all?  According to [2] the chip series was released to the
general public in May 2022, while kernel v5.16 not containing PMC_CPU
anymore was already released in January 2022.

Greets
Alex

[1] https://lore.kernel.org/linux-devicetree/f73334a2-17e9-4ffb-8f54-e3db224be282@kernel.org/
[2] https://www.microchip.com/en-us/about/news-releases/products/new-1ghz-sama7g54-is-the-first-single-core-mpu-with-mipi-csi-2

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207091603.37152-1-ada@thorsis.com?part=3
