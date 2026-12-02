Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252020;
	b=JhvilR1bbZ74mzrTqdyGAsoE4TwV8OPh90uebPQ8zW5GF4yloXydGfrRC4ACfkE1XPTM
	 GanoLUNkmXxZ4LayoM7UWoSTlu3QWYHG3bB8FbxgCLMfXjDGy+1w3/kDBYGO6FrhUsEPX
	 llVojGNM0uqSVZE6e1bevGo1sZu4LateEAPHdINJPIK3fNgJtJU1YF1CpzEtqA276O6kk
	 rjsca+xLh6XM1P9QwmTdFZD4UFXG0k4P4igsfgldYsnrG4GxzfGMqCmxDY1JDkAttaiyO
	 KPz0vk3rH8xQH7yqCZ9ZVP9mrXD+NmVHiC/QJlpwoQMHRKRfeL1I1pLPoeVBxabXRLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
	b=10ch60ybrBA+0BljnSJG2W+9ZjYhEHNs0ngepYv+EPShnWsW8vqdjJbakfI3o0SiZhfS
	 HQbNZH3kHLYbzFlxC7xW+VsK11F4Qg2RwPUymjBlQRPdXy4Yr9SBGuxFJcxXT2VvPZUTH
	 JqBKJGhQFDqRsbsnmoL6AZzY8zcAKaSH46XRH1I4/3MRPPFy6yzzcAPFn/lpAZBrhGOLX
	 XpxtqBYMph7gxbu++RSBVLM3Lu4Jt0DkegK5r7BL1vCxvyX4IRGa9OL3tVIH9zcc+dzK+
	 +BaxvfSLuiOVkE7gljz0bX7aSmNzXfhmtSQLeInOYs65RYKWjZ1DcNwj7ZBRRnwLHQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghD87KRx;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FB8606A32C
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 22:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FB8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghD87KRx
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so2920085a91.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 14:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252019; x=1796856819; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
        b=ghD87KRxOeBEqrqVD5kWQ+TIe1myZo4ihHLNLE4ci7HkhMcgzZq+3ck+AI+KpMTEH6
         B/jNsLhs/PXfWPdLhvGFN5bIgaEUBHie4shcGVcm/e52DZtd1eEjD6Zkr4Aq7iV24MIq
         390ZSG7uU51e/VMR28MS3rDTJkbePBpoM+O7Ik7z0JadjoUr2C8eIgo9pJISYTnzErsn
         RmExS5U5rRc/2syuJT/ia8jM1cUtpbjTtmieTQ24W/jtGaQev3tu03l5AGkwKtNCjlR9
         4RSUWCuxOIaMTCZtJAq+X9KzRmecVMA9yLINrd2aftLeT/1J0TodUnt6jgIn496TD1AT
         pzdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252019; x=1796856819;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
        b=iT22MeDWh0xHkB7EcuqimAlv92DxDY6wCxYEYrTwZUtFRAu87M9b7FqK7B2NHQ5+Q2
         gCrxIx1swMtSOssAdmumxjUCMoODthUF3Fky0ql8d0s6XvKl51W5SfAj8oP8h3afBJpv
         9E0p089RQQMKqZ7UUkikBIUAf2YdqpywcEFrAB7fIdYSTTfScql3Cf4IjougF8YgqNGV
         NAKBDCcswTkwomTtgjzjb5vXu6gcnLjkUN86FJORmF8cF7yNNt6eJe2bYC/4nIDKqToC
         xtpHglg9W99GB3O1DF5nf1bPcd4S5HJreXsmBxLEc+JOZn5GfdREQsbe2CmYrtRzbXHg
         kWng==
X-Gm-Message-State: APuU4Z/3FqLO3+BmXipLOk82I/xpD7XqVQbZzOmOh4nqDNlZXNza+yKr
	lLcE90lXfiDDhjuO9m3Kim71/5x1ERWcLIBUCyqHDOnO5IxPTci4YkkuulDfCc2Fc5g=
X-Gm-Gg: AZFdTZcvsxhutMyDREHtWCHCIF7u8xYJQGMD5WdA7x0Gf1kEH/36ym0brGzkeeZcJna
	sP6bMkNcgz82P4KSzCM4PZrYtwwRFnM8hfMQWnwe11cHKilQXXZMNGyr+IHgo2VHfA6E2LxG046
	z/FK7t3HaKhO6Ca1S3xT8PXeBWehjZKtzsP/HCUD3Q+/Ny+GWMB+O0vQXrj/FWTs2Mmq69T3f96
	ewog+521Cy3/us8msJcMyLJki+jS/RadDV5Ntbckavc9EiDLD7UijG5l8U6SOrfPgISEme4ANz6
	ueYHA4GSKi1t9JxSw44pDeCQDN1OrBcMMpaf3M7kXt3I6HdGeDhRXyMoyFj7P/dTC2QzsJhJUYY
	gtJFUMgujA2dXLcbNxmWMcuVulFxYBDu4/oRFynC/pw8YtpBW1cA1bQlJfTItAZcvP3qTlHwCev
	tCie4u2x2/+2YwiOn6QDEt+kbkA3pVFRRPrQeiBZkMy5h7ZjYfed44CdYLJR8aNCY4n9PJEuQ/h
	BznFNyhWkV+JR/aiuJ1/AjsfRT2WAD8Vzj4K9eC03838GyiuC739TQXYufUbWCcJlUuzBM58S/G
	d/sbyB0h0RmEp7rdP1b590kv8XTvomxVwsI=
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b5728d2f1amr12451554a91.31.1796252019076;
        Wed, 02 Dec 2026 14:53:39 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm1163158a91.14.2026.12.02.14.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:53:38 -0800 (PST)
Date: Thu, 03 Dec 2026 06:53:35 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 08/16] drm/spacemit: add Saturn DPU hardware backend
Message-ID: <71cab97c-36c9-436d-9de3-7d4c39b611e5@gmail.com>
In-Reply-To: <sashiko-outbox-239607@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-8-ce6cf7988202@gmail.com>
 <sashiko-outbox-239607@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sun, 29 Nov 2026 12:49:11 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	irq_bit = saturn_hee_get_irq_bit(INT_CFG_RDY);
> > +	if (irq_raw & irq_bit) {
> > +		saturn_hee_clr_int_sts(a_crtc, irq_bit);
> > +		timer_delete(&a_crtc->cfg_rdy_timer);
> > +		a_crtc->ur_reported = false;
> > +		saturn_hee_enable_irq(a_crtc, INT_CFG_RDY, false);
> > +		handled |= irq_bit;
> > +
> > +		/* The lists are taken: the next vblank completes the commit. */

Will fix this comment in v5. CFG_RDY and VSYNC normally come in the
same interrupt, so the event is sent in this pass, not at the next
vblank.

[...]
> [Severity: High]
> Can spacemit_dpu_online_isr() complete a_crtc->event one frame early and
> dispatch masked interrupts?

Not a bug: the status register shows only unmasked sources, and the
frame that starts at that vsync already shows the new buffer (both
checked on the board).

[...]
> [Severity: Medium]
> Can an in-flight spacemit_cfg_rdy_timer_handler() or a late INT_CFG_RDY
> from a timed-out commit race with spacemit_dpu_run()?

Will fix in v5.

[...]
> [Severity: Medium]
> Does saturn_hee_cfg_ready() immediately fire on a stale underrun bit and
> race on a_crtc->ur_mask_armed?

Will fix in v5.

Cody
