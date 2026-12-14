Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283609;
	b=xYzuBMgkjDVfDWbd3S/Wp96O4qb+fEdEqzfmtX8IWpzvmYlZwT/Bg3AQp/CJeH4N3JvI
	 cBs0lloTlHGvB1ITE99lzR1/ThYRWtX2CYlyQXeXg0K2wtsFP4hUgHalaFRDhp3GndaVG
	 nbstyPKHbHVCmYy4TfrJQuV9qqyZnPnC3wj2V4OQ+GgdVuq+WH7e0zDsrOOv/P6n/sdBt
	 NYVqr+S9Xcl4KgvQlwNJZ7e6ZBO4sRPctglU8PtBO2p5wZkTV+6Fh0mW7ulXW1anYtkbc
	 bW7LYRDtdA/F5xnktg9/2/1tH/J87/MY7DPZNPH/gf5ZuobBL6TpN1hfbafl7NQww1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T4HQHMgdeW8wVsDai/FkK4yb+fCxOWxgJXeam0rZzG8=;
	b=ZeceLt79/YPFJbl0XmmbRyGW9YrYUxlGnzK+mTypEUlz42rscpXWXzvyfF8czmZMoGXo
	 BT9oFExBqG4PIS4iviRbS6KARY9vkc5ftwAKa+lLDexZ5SEWYr5zhdWO42jqeI+5pSHB2
	 x1X/bd5FEXOMdn2/2nMSpxlitHm1E0kOg6dQ3Iq1iaCh28Bvrs9QyS0pSNfFRL17GwlX9
	 uj/5a/YMH8O4+Mg76zV0zgIoG0Uqt4wMq7eDQ1NcE9Im0eqDSnbGnmKMy8KYi0HwiVkFU
	 nYfMDJ7xOG1aLGlKCH2bBiyADcDCja2akeX7nAknLeKmVPMwNhRPabpz/MkOxIDl9yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8mxVVoG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641CE606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 21:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8mxVVoG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso843385e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 13:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283608; x=1797888408; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T4HQHMgdeW8wVsDai/FkK4yb+fCxOWxgJXeam0rZzG8=;
        b=v8mxVVoG5z3yR5vytcEnuotwAL4Dm1H/ZMgExWSUukSeS3iAfah1zKZklbYGZpLosf
         kYj6tuXMGaofw4JGmro8WeHuKrCjJzfjS9Jo5txj+tbiuFxd9EFo3a5lRFf27JBiO8Qr
         E252PJU8JglIpKrhOQqQcfBUKmbEUkfY0MUvEV1vrN4YhqMUQsBklqzYSmueJzKHd8GB
         kx+APqZ3L5uXpCoE7sbtkAS8bZw1TPklCLa+oq3uL/XLJrnhd1CkY1+wq+PjBnnlKtP1
         XRBA+86bKVhl+frlye3X/i27v7pAEEy2nf6snlljZf3V4lJEZK5hjF7Om59zfW6Sh+F/
         QbPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283608; x=1797888408;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T4HQHMgdeW8wVsDai/FkK4yb+fCxOWxgJXeam0rZzG8=;
        b=AJVSfG/6ip85eONAsxQV6Ic4UUBLwYzfTmahH+JC5dfKiX2KPRljCg/aD4mq9/h6b6
         f3XIglK578/stbhduvvrND1bAucPrv/Inmbg720OROf5xJgxhHIczeE0wwRfQuv5l5Mr
         AyDtxCHyn5KS1x0+gwv4MEkgs2MT37hCooGtLCDkYMd3teaWgz8mb5Q0OcsMjqFR1BcT
         378hIU+pzlF58D5K++wKQC6b221paiPqfnJQtq3IL9Uv8VwfGVsIgXlyg6VnViZm/QX4
         Q3iPRIHeAtRXZEUzw/0R3FmGbjdkU2tjE+/tOxpJ//3dccZMoh11BeA1TihpwMoUVHOY
         rkkA==
X-Forwarded-Encrypted: i=1; AL+hErEoj32/YmTVHiNrclV0eERUpVrKDyyuwffsDUsrIxbF56eQWa7hbWbep2zAXXr0mfkBLuAHhfbX4KZQVEf9kmE=@lists.linux.dev
X-Gm-Message-State: APuU4Z+YTD9OaVoFnR7/EE5zTAmBp9oR7pv5XdFcJSTfupXHg5/UXrhD
	WZ9rmmdIWOJVIzDsYDODctpyPdQLywpEALnCci5BHyI9G53Y208sCuk=
X-Gm-Gg: AZFdTZfNEQS6Isa5hzlElzMBw83C6h/i390XRU281AmocwYgyUwGwtophCbmhNnLHr6
	zvq37/mkoeuUB0vgol3qVN7LyVp4IWtSffRZ4UETIFLrUlt1zgsJKMLJK4HxBkdRY07eEGac+Rt
	oPEJn82bgfTfZnMy0bXkE1qVLNy9KHJmWz03c9pqxOWpN/44UVnDZSt56q1y15BYDISj/0Zq6T/
	hJieIGBuiYS6cXexj8epXX2cDT5IZcLOVSkvNEjJgpQGnn08LYjYm2DFF+BOXV07ZbyGRtyd09H
	tFZzsb9pbfOrnXfHzwGiCYK7B2gkNMprlqXWXDnI+/f2H1bWlEQ8QDpvrLFgOtoqpJbhlqyfzbS
	2c7HjFjMd+IFR97MBJ9k69CEIt9gkpwwNhkSBmxxrfjNmPRDXHfcMR4MI1aj0HTPF10EF8KaLC2
	zSXYwvSS6vCE7hJjaKw9uFQYMZPfKmTgjUHg9cat8M9yqf+FRVQOlzsPsyPZitEgJBWesY7xBUZ
	+vRX3a6KmzpF21drj8myz4YpCoj8wXSzv/VokMLk7hkMF5S3PpFpfGVJITd/ZWUS3upFWXXRuT3
	N162K6GMZsYuLye06lifnu2o+3JcdaR3F3L5S0VsJgmq3tahhJ5l33+5wF8VQm0taKFGlQ==
X-Received: by 2002:a05:600c:8b55:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bd81fab14cmr79466555e9.20.1797283607825;
        Mon, 14 Dec 2026 13:26:47 -0800 (PST)
Received: from gm-5411 ([94.32.51.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm906045e9.14.2026.12.14.13.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:26:47 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: sashiko-bot@kernel.org
Cc: conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	robh@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Mon, 14 Dec 2026 22:26:35 +0100
Message-ID: <20261214212635.149556-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-269313@kernel.org>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com> <20261214183334.133780-3-gianfranco.mariotti94@gmail.com> <sashiko-outbox-269313@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 06:54:48PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Is it safe to power down and reprogram CPLL while CLK_CPLL_MODE in
> CRU_MODE_CON00 is still in normal PLL mode?
>
> On RK628F, CLK_CPLL_MODE resets to 1 and rk628_cru_init() leaves it in
> normal mode, so powering down CPLL here can glitch or halt CPLL-sourced
> clocks (and stall I2C/APB access if pclk_logic runs on CPLL).  For the
> same Rockchip PLL layout, rockchip_rk3036_pll_set_params() switches the
> PLL to slow mode before changing parameters and restores normal mode only
> after PLL_LOCK asserts.
>
> In addition, regmap_write() to the non-hiword-masked CRU_CPLL_CON2
> overwrites bits 31:24 instead of updating only PLL_FRAC_MASK with
> regmap_update_bits().  Also, PLL_PD(1) is written before the divider
> search loop, so if no divider matches, the function still programs
> fbdiv = 0 and clears PLL_PD instead of aborting before touching hardware.

pclk_logic is clocked from GPLL, not CPLL, and Rockchip's rk628_cru.c
reprograms CPLL without touching CRU_MODE_CON00. Moving PLL_PD(1) after
the divider loop and masking CRU_CPLL_CON2 with PLL_FRAC_MASK makes
sense though.

> [Severity: Medium]
> Does rk628f_hdmirx_phy_write() need to wait for the internal I2CM transfer
> to complete before returning?
>
> Writing 1 to HDMI_RX_I2CM_PHYG3_OPERATION starts an asynchronous I2C
> master transaction to the Gen3 PHY.  Without polling for completion (as
> dw_hdmi_phy_i2c_write() does), back-to-back calls or the immediate
> GRF_SW_HDMIRXPHY_CRTL write in rk628f_hdmirx_phy_power_on() can overtake
> an in-flight transfer on a fast host I2C bus and leave the HDMI RX PHY
> misconfigured.

This is the same sequence as hdmirx_phy_write() in Rockchip's driver,
which doesn't poll either. Each register write already goes over the
external 400 kHz I2C bus (~300 us for the three writes), so the internal
PHYG3 access finishes long before the next I2C transaction arrives.

> [Severity: Medium]
> Should the RK628F YCbCr path also set SW_Y2R_EN(1) and clear SW_R2Y_EN(0)
> in GRF_CSC_CTRL_CON?
>
> GRF_CSC_CTRL_CON is hiword-masked, and the RGB path in this function
> explicitly clears SW_R2Y_EN(0), SW_Y2R_EN(0), and SW_FROM_CSC_MATRIX_EN(0).
> Because this write omits bits 0 and 4, SW_Y2R_EN remains 0 after reset or
> after an RGB mode, which can leave YCbCr-to-RGB conversion bypassed and
> produce wrong colors on LVDS output.

SW_Y2R_EN and SW_R2Y_EN are only used for the fixed CSC on RK628D. On
RK628F, SW_FROM_CSC_MATRIX_EN(1) enables the programmable 13-bit matrix
instead (see rk628_post_process.c in Rockchip's 6.12 tree).

> [Severity: High]
> Can unbinding the I2C device while the bridge is attached cause a
> use-after-free of regmap and the other devm-managed resources?
>
> struct rk628 is allocated via devm_drm_bridge_alloc(), so it stays alive
> while attached to an encoder after I2C unbind.  However, regmap, supplies,
> ref_clk, reset_gpio, and rk628_power_off_action() are tied to the I2C
> device devres.  devm_drm_bridge_add() only calls drm_bridge_remove() on
> unbind rather than drm_bridge_unplug(), and the atomic bridge callbacks do
> not guard hardware access with drm_bridge_enter()/drm_bridge_exit():

Most I2C bridge drivers currently just use devm_drm_bridge_add(),
though I can switch to drm_bridge_add() + drm_bridge_unplug() on remove
and guard the hardware callbacks with drm_bridge_enter()/exit() if
preferred by the maintainers.

I'll address the remaining findings in v3.

Best regards,
Gianfranco
