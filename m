Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696321;
	b=tKuF/hJf8TwMiFIow2zonTaPBshO0WArluncGZ9jqtajIN4xO81dxqKqWzrj6ZkALV/V
	 ag6fFDAhLKCRqxYtLJq9z7fDE/FGg1MpjLBaD9FWXNpUwkeJCdm4CCHwXr92TIuJix+gg
	 9sbLLPdW2as0nrYHhFwIb9oFItCXEySC/3SaWoQgG5DLu4JI2/tXf8McJot0OFv0iGCve
	 6aYCwViRSpKhdxnXPQg0C0PJxYAccHRfasdyjMcp3soRFn7TbJNRI06Evhkrs1VxFIWx9
	 4Q57oz49P5LiAglr0cYP3OGVdDZbWANmvFxRWnRxOSHtZQdkHDwwcSK/RbL0EmUfDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aBIO8XP8xmdkvivVJcAOW0ku6mN6eMEKNTcSuaO5LAY=;
	b=bZ738qagFbrsukfaN3k3KSAaj738JxQwxfC5B9QwLv2OlWak76Sik38kIOmgSf5s8rWz
	 AdwJX9wxHLAnpe4iIaBD7mUQ3dCBz7yJ6zAvQn0dtM9t5HRRyorZc7gkqBnBdC0sM1pRJ
	 3BJBHMo3B7Q+rcYvDX9ESTD1Jg4MhycqHcoNpcOCO7ss/EKyiNjMXZsTYgL/LtgE/CaV7
	 Pork42vysFV4zh2t6F3asPhXQ4koOnqPSpQioELx7tRW8g8EJ3BANrdmRF+5IPlFVheUl
	 h86QhaBBfxxYTqYMAnXaL/0odoIsgVwz2yE2p138r66pDN1YlpJfs2hrR3ckvVvk0ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFuFvJDA;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF44606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 05:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF44606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFuFvJDA
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1ded16011so4042291a12.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 21:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696321; x=1799301121; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBIO8XP8xmdkvivVJcAOW0ku6mN6eMEKNTcSuaO5LAY=;
        b=ZFuFvJDA65HHMveAoK9CxI76MYVwakK5omsboA6F24zqN3Vyl186UEK29uo0CIO18/
         IqPuxm9znLfkEOmq5rXhC8xo3kjbxku+wSmArSpoUmWS/YaAz6QZcFjHLY+AtLOiVSGA
         lbRoWZKngan5yHfoiMD7qH9msin4pbnlMymvpCuzZ0KyIC6R2FbFcAY9k+BpKArKGpLs
         l+EVjrLS5mOyXbmnfJyQSHk3QGY4DrdIjHbiaEtZO4PfxARcXzlEWhCebWOSi8R69hRT
         zyZNbj3Bksg8+CJf6DTVkSxEAx7sLNrkyCE0UW3KtrDg99+cWvbZISyDlfkzU2x0Y5YA
         PSOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696321; x=1799301121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aBIO8XP8xmdkvivVJcAOW0ku6mN6eMEKNTcSuaO5LAY=;
        b=tYlgrjvkb+9bIKXXQKTw4iihzOo/n2egMSSkovYAogtuOrtg0aOtrmzF8VudI89it+
         pDRk1ATn0ql64w1AO6nf6lhgSmrhjaeEHmeOWCElg79X0RzmC9kCPeOrejzF4IM17mJB
         eNLFEjrnUfYD7PVbVmziT29Fs2u3Q6ajaI7a5hxonfBqJ4qnafhvFT9rtdEpk61DEPji
         VWIvrfGC1Gd+bVeb5YR4VoKrUQmSbmh5XBQFKZ3mRKu4E5NbSh0KFJTHQ8O6bPJfR/iu
         QEfB6Iu9BY90n3W/ocM6if/flpwz7chmBUWs8SAc7HTQGBKdZdGN6DwBCrBGOqiyZWM8
         MQWA==
X-Gm-Message-State: AB4q+uElDs+m4RGbaAU89wdvhVIPam/Cx6w5jH2SiDIXboCAmf19Gvzj
	Ii7PCqIDim0Mp0PsAZIculzOY1sgpXTN1bJTjyZd7DP8UiXqe5eeXZuWnco/B6K4VJk=
X-Gm-Gg: AZFdTZcEfgG3HsjaBGUSI92z3WqbjNuGHJ5b3R2UqJKJXcbOpsJ22b29pUAd9yN5nw6
	/Zm7WVoFUc3e87D2YO3uFDCLf6VI6k0URGxaTf8avSCiUmyQ5/tIfq+AxbC9NKtNrb0tZzjJT24
	kMOc4dN/s+pM1SdDsMDjfx17nZkTgO+FggjvbkVP3pqMjT+AN9hcJpX4mbjFZVxFeNItdNDV7rT
	xdYsWb/M/36f4D1tsdJQ853Bi0ozKIZfajWQ7v5elmYchBHsgDxx4+K/zxhqAHKT4OkUEhm3NmN
	BetXhtKQ2WHg7+4Yu/8KqTepE4E3WUztmL5Nld3mEKX3MZ2ox/YrJz/2Z5y9K2Hz6K2PAe5jpai
	L55cgDSJ1rMJ6ZO7CBm5p9zFj4qN05RGXwhEbRdNNudh9XMgvBOUqENABkFlW/pa7Spbo7RK4mb
	p8lxSuUMTuarTuifuqVSRx2L2EUvnVGgVotuis4i4TsXqcwOZp+iHMIJj0xvQz6C6GEFMtOubVE
	IWRsIQnPmLavXqaTRQeIGNhWY0KJ7Uq24lQp313iJpaK2WKhywVejGGz11GJkuQ4JF3HwejbSuu
	YtAXhDlgBswt8QQRuXoPc5GUt3k5dFwsET4=
X-Received: by 2002:a17:90a:d2ce:b0:3bb:758c:9d51 with SMTP id 98e67ed59e1d1-3bbbae9fa73mr21119327a91.6.1798696320639;
        Wed, 30 Dec 2026 21:52:00 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm62095671a91.12.2026.12.30.21.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] crypto: atmel - free IRQ before tasklet_kill() on remove and probe error
Date: Thu, 31 Dec 2026 13:51:54 +0800
Message-ID: <20261231055154.2176781-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293019@kernel.org>
References: <20261230153518.1757883-1-0xbeac@gmail.com> <sashiko-outbox-293019@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the review. The finding is valid:

> - [Medium] crypto: atmel: devm_free_irq() before masking HW IRQs and
>   quiescing tasks

Agreed. Unregistering the algorithms does not drain active or queued
requests in aes_dd/sha_dd/tdes_dd->queue, so detaching the shared
level-high IRQ before quiescing tasklets, DMA callbacks (such as
atmel_sha_dma_callback() unmasking SHA_INT_DATARDY), and hardware
interrupt masks can leave an unmasked interrupt asserted with no handler
and leave iclk enabled across devres clk_unprepare() (or leaked in
atmel-tdes).

In v2, I will switch all three drivers to plain request_irq()/free_irq(),
serialize clearing AES_FLAGS_BUSY/SHA_FLAGS_BUSY under dd->lock after
clk_disable() (matching atmel-tdes), and add a shared
atmel_{aes,sha,tdes}_quiesce() helper used by both remove() and err_algs
that:
1. Drains in-flight and queued requests while the IRQ, DMA, and tasklets
   are still active, then marks stopping under dd->lock so handle_queue()
   rejects any further starts and the ISR/tasklets/DMA callbacks do not
   re-arm work, start new DMA, or unmask interrupts.
2. Runs synchronize_irq(), kills both done_task and queue_task (fixing
   the inverted kill order in atmel-sha), terminates DMA channels with
   dmaengine_terminate_sync(), and kills any tasklet that a pre-stopping
   DMA callback may have scheduled (queue_task in AES/SHA, done_task in
   TDES).
3. With iclk enabled, masks all hardware interrupts (*_IDR = ~0U),
   disables PDC when !has_dma, resets the block (*_CR_SWRST), flushes
   the posted writel_relaxed() via an *_IMR readback, and only then
   calls free_irq() before disabling iclk.
4. Balances iclk disable if a timeout still left *_FLAGS_BUSY set.

Thanks,
Yuansheng
