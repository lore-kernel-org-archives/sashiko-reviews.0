Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252493;
	b=R6M4FV5Nt9pE16EP80XVdH3F2xZDN7HbcC1InvETzYr1bgsRb61vL972kbzrH0ARRUX+
	 p7ItgexwHzjkWyGR02ClmAkad8TrSv94eTsVxaYAMNDgo9fFQThCsgChZCFY41Ib3XXcH
	 gwhMBBAT7t+H+lAb9bRBE+0pyYzO0fUzT7NMmnKQB3dKlKrhRMWN6rB+89BMQ3lI7NIOS
	 rkbOJWH8JKF40f08+IM2SYe1BfeiFEyA93z6m6b3FAwFFLiCkba2QGZ8O8PHmlisiohPM
	 KVFdvSZjX3tgpg7vHxGutdcVh/2C8GOtdzQfEiAbQ30V6+SgKtaYQly1zJLU5ImsdeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BUO6OhCunXc7Ptnx5tqN8AOtl0361xB+DwM4LOfrQDI=;
	b=T2VpvzFL3TmwXHuFa6x0t0gqvOa7vFF8X+ji240uMEfnfkMAP5S2y7FowICAYIT0GCRF
	 TgVLzCKciA3s4yPwm0URrAbvHdIKU1/jn4P+4ANJo4fzDkE/iFtsfzdim9y1lV6KV3XtX
	 o2CTeqGOTwNImQch5dR0k4+v+Xez8KLCgAslzl1QZnwv/3alL1dKcWW+R36NuHoxJfyeE
	 GDvMjR1+H9dzSkiYilWV/aIKuN6cfIdiCC3jfJg2MWs/7EvspVwoGEtRePrguYFb8gtf0
	 Pc6mf6+3xN0fi3nt6AdIrjlWAu998YHetaCAr8/x1VyYvzaFjqDYbrRei1JfCkYuM1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=By41IFjX;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61046606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 23:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61046606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=By41IFjX
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so3885081a91.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 15:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252492; x=1796857292; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUO6OhCunXc7Ptnx5tqN8AOtl0361xB+DwM4LOfrQDI=;
        b=By41IFjXckCQPOZD9fTYUrt8V2l8kkB3EAC0s+weSUUptwJqE0a0zTf+Rb3s0gvk53
         2N2mIEQHad4Xs8k8m88yNaxxOjBUJgqPvA1knm3PgiEXNubH0jbPKeNg4cbe+0B9k00W
         zIQjzUlR7LllNbDaZR+FoxA2IJEgtgXx6kHEkvpXGBpSRtXfRcelJR2uOE8jPM9o4AsJ
         cjErM1X+aKk0BzQ0ZU7aENiqNE38FT/CshLd/JuxmEbL6o/rWC3zOi84LtGLBj1qFMH9
         zceBGJxRqJ069pyQwZUd0Nf7gGInkA8warO1FAtWXHGe0QWnFjGEEfGGl2r21P46Ge6K
         TxXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252492; x=1796857292;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUO6OhCunXc7Ptnx5tqN8AOtl0361xB+DwM4LOfrQDI=;
        b=i9gg9XEfpV+hBGKCrvpyeBRFylTuVDQ9pBfXs2qTh740Z1O/mBw9crZXEt4ffXmIIw
         aAI6Df+WrBJ5o0de8LkvsdhbshXfjqCiOdEd7ZnbO9HYJCSWQ+VqLD9MN7j9ph3BcpwV
         3NrM/ai2VzO46911WmwpEQh2AJQihytHoWREzAKZ5bQw8A+WVmdgUmlrehbAMBrJcg5h
         bJfHQ20jfg5ZaoodAV2xSQZHMX4rHBmA4wCa6GE/1p6B7VzbLfDS8Dciv57aTh6H47W5
         ZWrw+u1doQjcU/XhWi1NoOll2Dw2f/AItpJR3apgrzFGOXK0/a1m+m2QbuzccVNakOs0
         FfLA==
X-Gm-Message-State: APuU4Z/E4k0u8VsSoWzYx4KqV5Tz74iJhKRqvpo1WbHO8/AJHbgQlmLi
	BMw75vnL+nAXiMpGjfor8+B51o2Mu7021FwECEGBAECD4hkKw5bqZMH8C4G17ETttun0YNX3
X-Gm-Gg: AZFdTZcZ++8HNHzhbIojnBA+lKQXSr3kD47ySB4aZypBM75yP8kUapZS85EYGSLxxfw
	r45xbisH7VsxL8cdRPEk5ec/BnqvQlJv8weYmb910oYdmGrF6p3l+x2aLr/eA9+UG6f6r54UvFB
	gDwatUQP0QM7Ki2uS0VdfMkWuxOWxPULBkobCSyAsX3h4GkIQSNpJLebYswnDTlvxYjRSiW5XqV
	K//I/iqEI/SpW5WTLA27ULi3n2AZ9Fdegsg4sHbpoZsN82as+tIvEoYFIvCQXSIJWLNWdynl2QM
	iVTk1Lm5ldBkQVjPwEWUAv+8o+CXL3YY5sRnKPIOjwQ1bpBOeMD19/6yu4uLdd0vm9EL50OThbV
	nvBffGQSqXqZCZ0nEWA1aCWitA3pIsQHtIU9BAjVKqqrT2NVRS4a2iQWFDRz0HhezbYelri7FtJ
	f2Uzij+gCcVcNh6tNf7ZkzwTKOcUvpgUHIXdzeddRzo8EdfYKYetnjlivf7ELluS5eE3OiPOOvs
	qiA9pon8cH/s8KKD92zVkFrQXI+zEQNoHU+nP+hj6HxsEuK918gffoiOgqXS9S7xBIxHfFwjkit
	uq3GxRnPPIn/ZvNssIIW33JcJoRwzTJT7bc=
X-Received: by 2002:a17:90b:5109:b0:3ac:97bc:4c98 with SMTP id 98e67ed59e1d1-3b41c9bc501mr40098841a91.64.1796252492440;
        Wed, 02 Dec 2026 15:01:32 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c79a37b1sm1192782a91.16.2026.12.02.15.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:01:31 -0800 (PST)
Date: Thu, 03 Dec 2026 07:01:27 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 11/16] drm/spacemit: add Innosilicon DP/eDP controller
 bridge driver
Message-ID: <57710dec-1ecf-4bb0-a2c0-b7a5488738bd@gmail.com>
In-Reply-To: <sashiko-outbox-239616@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-11-ce6cf7988202@gmail.com>
 <sashiko-outbox-239616@kernel.org>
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

On Sun, 29 Nov 2026 13:01:44 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Medium]
> Should spacemit_dp_link_priority_table[] also include
> {SPACEMIT_DP_LINK_RATE_5_40, SPACEMIT_DP_LANE_1}?

Will fix in v5: mode_valid() will take its limit from the table. I'd
rather not add a 1-lane HBR2 entry without a sink to test it.

[...]
> In addition, when dp->link.use_rate_select is true on eDP 1.4, neither
> spacemit_dp_bridge_atomic_check() nor the loop filter in
> spacemit_dp_bridge_atomic_enable() verifies that cfg->rate is listed in
> dp->link.sink_rates[].  If a panel lists 2.70 Gbps in
> DP_SUPPORTED_LINK_RATES without 1.62 Gbps, atomic_check() picks 1.62 Gbps
> and atomic_enable() power-cycles the link, programs the PLLs, powers on
> the PHY, and writes DP_EDP_CONFIGURATION_SET before
> spacemit_dp_link_train() rejects the rate with -EINVAL.

Won't fix for now: it costs one failed bring-up, only on a panel whose
rate table lacks 1.62 or 2.7 Gbit/s, and I have no such panel.

[...]
> [Severity: Medium]
> Does a single timed-out DPCD access stall for 6.5 seconds, and does
> spacemit_dp_link_train() double that stall by ignoring -ETIMEDOUT from
> drm_dp_link_power_up()?

Will fix the second part in v5: the training stops when the D0 request
times out. The AUX timeout itself stays.

[...]
> [Severity: Medium]
> Does !drm_dp_read_sink_count(&dp->aux) treat negative error returns as a
> connected sink?

Will fix in v5.

[...]
> Also, if spacemit_dp_hw_read_sink_caps() fails (or if
> spacemit_dp_bridge_atomic_enable() clears dp->link.max_rate and
> dp->link.max_num_lanes after sink_lost), dp->dpcd is zeroed while
> dp->connector_status is still latched to connector_status_connected.
> Later detect polls while HPD stays high see dp->connector_status ==
> connector_status_connected and never retry spacemit_dp_hw_read_sink_caps()
> even though dp->link.max_rate is 0.

Won't fix: the capabilities are read again at the next enable, where
they are needed.

[...]
> [Severity: Medium]
> Does returning MODE_OK when !max_link_rate || !max_lanes bypass the
> clk_round_rate(dp->pll_clk, ...) check, and does the else branch fall back
> to un-narrowed dp->dpcd values?

Will fix in v5.

[...]
> Also, when spacemit_dp_bridge_atomic_enable() zeroes dp->link.max_rate and
> dp->link.max_num_lanes after link narrowing is exhausted or the sink is
> lost, dp->dpcd is not cleared, so the else branch here reverts to the
> full un-narrowed capabilities from dp->dpcd.

Won't fix: it shows only after every training failed or the sink went
away, and the next enable reads the capabilities and narrows again.

[...]
> [Severity: Medium]
> Can spacemit_dp_bridge_atomic_check() and spacemit_dp_bridge_mode_valid()
> race with concurrent updates to dp->link and dp->dpcd because neither
> acquires dp->mode_lock?

Not a bug: the DRM core holds the encoder's bridge_chain_mutex across
these callbacks, and detect runs under connection_mutex. v5 takes
mode_lock in the two callbacks anyway.

[...]
> [Severity: High]
> Does pulsing DP_PHY_RESET in spacemit_dp_dev_init() wipe the PHY PREPLL
> registers while the clock framework still caches 148500000 Hz?

Not a bug: DP_PHY_RESET does not touch the pixel PLL registers. They
read the same before, during and after the pulse on the board.

[...]
> [Severity: Medium]
> Does registering dp->aux before spacemit_dp_dev_init() expose the AUX
> device and I2C adapter while the controller and MPLL are uninitialized or
> being reset without dp->aux.hw_mutex?

Will fix in v5.

[...]
> [Severity: Medium]
> Should spacemit_dp_bind() skip spacemit_dp_hw_detect_hpd() and the second
> spacemit_dp_dev_init() on eDP?

Won't fix: the second init is what brings the controller up again when
the DPU binds again without a new probe. It costs about 150 ms per
bind.

[...]
> [Severity: Medium]
> During driver unbind on eDP, does spacemit_dp_remove() ->
> spacemit_dp_unregister() tear down the component and PHY before devres
> depopulates the DP AUX bus?

Will fix in v5.

[...]
> Even without a racing deferred panel probe, spacemit_dp_hw_disable() exits
> the PHY and stops the MPLL AUX clock while the AUX child panel device is
> still bound.

Not a bug: the master unbind has disabled the panel by then.

[...]
> [Severity: High]
> Does clk_set_parent(dp->pxclk, dp->pll_clk) always fail with -EINVAL on
> K3?

Not a bug: the names match the clock patch that Jerome Brunet applied
to clk-spacemit (see the cover letter). drm-misc-next does not have it
yet.

[...]
> [Severity: Medium]
> Can calling spacemit_dp_hw_disable() in spacemit_dp_shutdown() run
> phy_exit() before the DPU master device shuts down its KMS pipeline?

Will fix in v5.

Cody
