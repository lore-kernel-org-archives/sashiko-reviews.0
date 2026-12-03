Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263666;
	b=Ryc4PyOdwcfZAvCEsLZBRqJCtlR1kkuandlXlxVh73JKtOOlPRW81RsR4OK3aSdsdROy
	 A8w9FOJkVH78chFSyLbo2/uQ/qEmWcaEMGqcCAxz8lyfo9o6RfQnP7Ttz58qVN5cqpkDd
	 Up0LMzyGxickSUTyCsSn0FX7MU77FiPbb1J9VoQvUzNOsjBEEBmsIVm5SK7PYhhY4rKr6
	 n+FMfYgl0MTiUbEgJUJWLKn1qZIvkxzIvttbWALXSfmSGnLl8CqEnyrY79tBPsIGQ2NS+
	 oFrrqdndkJzvdK1aNzoOz2TO8GYW7C/n5PCe94HUoS0suF33UEbLus/5xe+DOStye+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ARBJp4ErneWvzMUB/ML3e2eK+pFcYRZESo8b8DSm1/k=;
	b=3tmCuc7kg3MiTinQG7IxP9PRI4GhNwbhQNySX4ZYK6G9zde6STqMVggV0rl8y5cmI1Xd
	 RQNGidP/B4+/fDcWen4yCL7+eUJeBjD9KycklpyTbcCBBk6nc82mq8O57ZaYKegN5kPZC
	 0iW1/wMiZbWmDh0Q4HqrVYS5AmKH+Pr2aMJhraCusVe+/xo/4ZCXYKyhVabwWVxRDoVXA
	 QcuNiglOLbPgfI2BcFVF1reUVS37LxzH4H4inpwIgMejARZvmkPqlgU2enBI1XxsiN+Rm
	 YeE0o+wg93W4XQJ6vE4J4gDNHvMPDFI1IgO17ZMYOOam/gEyLQeM3C+TxIV5iUK3Hrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgskL+au;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBDB606A330
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 02:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBDB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgskL+au
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso19587645e9.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 18:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796263664; x=1796868464; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ARBJp4ErneWvzMUB/ML3e2eK+pFcYRZESo8b8DSm1/k=;
        b=KgskL+au2jOLVtS1ztlrHQU+bA96jy8m+y8mGSMBYW1MXuyowOnm9d9yk9vhwEvFUc
         rdEYdZ9KHiBW2FZHkNHH5Tm46Ab0A7NfeMkDIaCX1fLfct+03FzX+wP9hE44NVMKKa4a
         OgxQwTYp+zCJTzivct1pWHdcyp+q25UQ6n5MSGW9YRuRBa8FSHj0yC2rtNrzDyajmX+a
         D6XU8DLggbQZnpnOj/GyydznEQHPKtkKYp+lBZmF/cGjDGUixaQfP+ATIMMaIBTaJNXh
         HUzUw7E5caC+diDCGK2cltoLmD//5KJgLR5OiPmbUh6hdijFY7ciifGe3MI50tfw37iK
         f1ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263664; x=1796868464;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARBJp4ErneWvzMUB/ML3e2eK+pFcYRZESo8b8DSm1/k=;
        b=I+hn5j5LI3txjFyqhRGZSvFcOs/LFGW7ktx2THCWc0Z2HIaxW5vUwuWN/QdpYjGkRg
         6O5gJ/o9WU5O0QASwpQwQb64+SbdMWWOMKwmlC9RhLRaD/OPeLzq6FUyoPPvUhm+Nlf1
         DyT4rE61k0W0t/6GWbusutGYB4fvBNrnSC1TWLmRlhUC8jWPwEmKcQkOWUc8ltgDEYgM
         G+Gn7Ky+FOv1pQpl0ioELtXfdyPgzxD4qH0parTed73bP+umKQevLmOD5gaGqPGEI4hC
         6eVtZZfg/XLOMamy4m62du9RB4UcbKnTKiYp7Atkzcoheo1rDzqUkpbiKyP/WDSuQXVT
         l0OQ==
X-Forwarded-Encrypted: i=1; AL+hErH4m0bN8nKJ3phZuy8PiuPOw+URsfBLs90OFvFCEO7EwOMWp7Z/RLbnTSO2HLdnuMTFdkc109/vBCdEz0EY8Gc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+W7XxgjJTS7eCTrVIOIgoAn/6a5eUo1keLhR7u4O5U5omJ8vUF
	2w3bwqhCWqQApxpXEG3dn7VzQRtueY3rG9zx16TGs6oQ6u9+P0UZasI=
X-Gm-Gg: AZFdTZdRtckrG8W4U4qDVf9UeZmVpZ07MvuZf/8+iCJz5WWhGRLpht9kaHIQAucls0p
	/jRjzv1qbqCjM3tbMtnfWQwSpRvflgn9plQZ16eE7BEPAGwl7xDaxA7GZL0J4yV+OZ7J1nP3woI
	1lg8bYopEPvKUI5OfNSvX5en5y+hesCimMsSQMybjZlqkbrIMaVn2RD6sQWJqjmciGuwHQ6ZMY6
	wSmM3a+z84bjJzGM0x2375NT7aiXGf9jFqWgEY96dTOsBCFFIDHLVUSr6YVedI9TWlVIZSVXLX1
	Vgik8OdWNfGH9EINykF/h41sdjRIrJtISz8gUyZ6dgb9fgsFRrXXG1AT1A76oe8F/jMQ7SxZ6PS
	SjJglMkv+SuCmPOFBpzWIcKvPlNl++YBW6Lrq/SlpG/ABh8W1k1ipjlr7HsAnWcyy6H/LBAuQHI
	UDb8q6LEBQ4VeGOAc7tUgO7DSnxVcTnM+WU9sFsQn+MlAIc602r3BtcpBL73vk4QfZJ6kHHsGlF
	Vn3vDPVeRLLBZc3AfiSgERYWu5Gr4tCMoHeZbA7MNJwf0G73cMFTpXSId3bk7ie0xKqN7TCm5wp
	lTxQz/84Ks+uYHEhwcguDM23bk2JUK0uyDkUxPgxVbJVJ++uFtaFwKajSaZy5bEzGBpmHBu/+ca
	2bPmaC1DPRwvF20s=
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr868937715e9.13.1796263664374;
        Wed, 02 Dec 2026 18:07:44 -0800 (PST)
Received: from localhost.localdomain ([193.207.177.62])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm34051245e9.14.2026.12.02.18.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:07:44 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: sashiko-bot@kernel.org
Cc: conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	robh@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Thu,  3 Dec 2026 03:07:39 +0100
Message-Id: <20261203020739.34050-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-246905@kernel.org>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com> <20261203013324.30650-3-gianfranco.mariotti94@gmail.com> <sashiko-outbox-246905@kernel.org>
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

On Thu, Dec 03, 2026 at 01:47:28AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Does rk628_cru_set_cpll_rate() need to set CLK_CPLL_MODE_MASK (bit 0) in
> CRU_MODE_CON00 to switch CPLL from slow mode to normal mode?
>
> On RK628F, rk628_cru_init() returns early after setting bit 4 in
> CRU_MODE_CON00 without setting CLK_CPLL_MODE_MASK.  When
> rk628_hdmirx_enable() calls rk628_cru_set_cpll_rate(), CPLL locks but its
> mode bit in CRU_MODE_CON00 remains 0, so CPLL stays in 24 MHz reference
> clock bypass and rk628_cru_get_pll_rate() returns 24 MHz instead of the
> configured CPLL rate when rk628_cru_set_frac_clk() programs the
> CRU_CLKSEL_CON13 and CRU_CLKSEL_CON14 fractional dividers.

No, this matches the RK628F CRU hardware reset defaults and Rockchip's
reference driver (rk628_cru.c). Unlike RK628D (which resets with CPLL
and GPLL in 24 MHz slow mode and requires the software mode-switch
sequence), RK628F resets with CLK_CPLL_MODE (bit 0) and CLK_GPLL_MODE
(bit 2) already set to normal PLL mode (1), while only the newly added
APLL (bit 4) defaults to slow mode (0).

RK628_HIWORD_UPDATE(1, 4, 4) in rk628_cru_init() uses the high-word
write-enable mask (BIT(20)) to switch bit 4 (APLL) to normal mode
without clearing bits 0 and 2, so CPLL and GPLL remain in normal mode
and rk628_cru_get_pll_rate() reads back the locked PLL rate. (Note that
hardware testing for this series was done on RK628D; the RK628F paths
follow Rockchip's BSP sequence verbatim.)

I will add a comment in rk628_cru_init() in v2 to document this.

> [Severity: High]
> Should rate_khz be halved in dual-link LVDS mode?
>
> In dual-link LVDS mode, odd and even pixels are split across module A and
> module B so each link runs at dst_mode.clock / 2.  Computing rate_khz from
> the full dst_mode.clock doubles the per-link serial bit rate for modes at
> or above 71429 kHz (such as 1920x1080p60 at 148.5 MHz), selecting half the
> required rate_div in COMBTXPHY_CON5.

No, rate_khz intentionally uses the unhalved pixel clock in both single-
and dual-link LVDS modes (tested on RK628D hardware and matching
Rockchip's rk628_lvds.c / rk628_combtxphy.c reference).

In rk628_post_process_enable(), the COMBTXPHY reference clock (sclk_vop,
selected via SW_TXPHY_REFCLK_SEL(1)) is programmed to the full
dst_mode.clock, and COMBTXPHY_CON5 uses fixed SW_REF_DIV(0) (ref_div = 1)
and SW_PLL_FB_DIV(14) (fb_div = 14). Because the COMBTXPHY PLL VCO locks
against the unhalved sclk_vop input before the PHY splits odd/even
pixels across Module A and Module B (SW_LVDS_CON_CHASEL(1)), rate_div
must be selected against dst_mode.clock * 7; halving rate_khz while
sclk_vop is unhalved would double rate_div and push the VCO out of
range.

I will add a clarifying comment in rk628_lvds_enable() in v2 as well.

Best regards,
Gianfranco
