Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702610;
	b=BiMpmCwOH79IvT8WtqHtEUAtPEjt7JssFQA8hfdcEXo5hycg3Yvbi+mR7fHaXgWY35qu
	 I485ZbGrXsXIAyAWXIFoBSgxyG9lRifvD0BsflUaM0b76pVkk4arf75ZbJG5GT+BtCfNr
	 3WOGoz2UUMG9eb3/Y0OBIgHdaR6i79CVt6jPbZbOYyr0Lp4bzvJiuucnkbDTnHTOpt+vc
	 PtRiGtvTHBYNdgJHep8udTkOrE90KEz+UC9MIaXKOHkj3t2uTWdE+NeTlfDqVeH+5cBy/
	 HOLFcDvadEGlHq6F3nSO2rDbVQ3YCazbJpRRsr+Oz8as4oZ4bEeTwRJXa8NSc5GO9mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5DQBDvtxVCTE3Qoerrbim/Z9KQv37gg3RS5B+E59kpA=;
	b=FehIW5b3N9TTUL/a/jtDXiz8nY9GLilaXZo0qYsEDLov9C2gN8VyPpnA4bNYAaDgeWFE
	 P7oeJKEtJ6GMCbCFeMU4wGR50va98alSBLHkVDRaCj05jGPA15jhYmJekqVzhLBa+NXvb
	 myky9uwruJpzmM5Uz5h7f8OuMDC3tRoTaiOqOi2x+03ArNsXGqBgVHWxyXH86aytZxAFM
	 Fk3ske1Nnsbs/q2bfNFQviQ9xD9cXPdb5qx92eJ+Rl8rN45a7lcNYlGQB+h06dIki0byj
	 hu1itcmrZgUWNGyjzAQqOC/zP9MzuAHLZIIvSj4dpkq4j/tetKROuRLBoNqBIj01pIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECRXYKKZ;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AA2606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 07:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AA2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECRXYKKZ
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so4170931a12.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 23:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702609; x=1799307409; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5DQBDvtxVCTE3Qoerrbim/Z9KQv37gg3RS5B+E59kpA=;
        b=ECRXYKKZZ2fHN/+EEEXDReXBUg4KC3eT69OXr1FSuVcbEJih2Mys2cp69fI302F9rg
         pl0dGu22fOLmVwdmsK9XkCqLWgElOgCG8mHdp/Het1QUWi5IZTTy4fH70CcTl+Rszh+/
         Vy3zBacG2cnRcEtrRUxqR/8KlOJ94bSfwLxlLYvDVv9Uldg6vn3kuoVbkgUWHH1UOsrs
         VBLo3sy1C00FzqLSUvycd8mHDllxmJBrQ4sGfo2uGrcGDB1nDw47vUANGqJmLGreRYSj
         Gw1CczzgFmnCGE99eP+uVo9P5gW/hXzQ6Qrn8OxwG+68pL8XDmbTFT0e/60CYmhOba6O
         QDsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702609; x=1799307409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5DQBDvtxVCTE3Qoerrbim/Z9KQv37gg3RS5B+E59kpA=;
        b=CyfESQXiOa87gCLRmv1OiiBtGaJoXb1VSP/A6TZg7LD34xPDXHmYR6eo161DkTLSpg
         MGFJQ+3rVCDSHgkJBpqtxFkfpUztsSvIulqWi+e/MQiI8m2Oa6PytN+YgCJ+4BkqWQy0
         iR5iB6TqWOymviMcsQAcEd/0bI7ZNyjkTdcyx3O/P4jbs/lZqjzoezCo0O3gD3ny5k2E
         misfflBj6S+xdLolNifgFVdo9N2rE/E7PckySjfuNZyVn79JxzLGmVkawAx4DxUzTwXV
         v6vZFA5hHQYcJ6B1Hkf/ecnayTlbkAgNq+rDnX+h5c0CpEFOGGRHWVxhvdGYQYRgEWpI
         aRQA==
X-Gm-Message-State: AB4q+uF+NENpsNqFpO0xTr53h1T/ksOyUix51pJYcoCSYartB0gdUVfC
	VUNMqj7m5gH0U+OfdMpxiyppMMRTIjX8BpSyMijZdt6GZIGUgOrGRtem63adBgz3lfg=
X-Gm-Gg: AZFdTZcTJ0j7DSvhcKeVizVXoD1KzzMzckFQPjxT10+oNVL5KoTlMdU8fRRJheSiGAd
	7ziQ8lZ9mYdAsumdYgQDOcvSykbm1YkfL84MsQYsUZb6gEgpBV671R+J4YHLJnvtiA6xywsEoIN
	4polHe8BhuASgQn81njyjIugfipO+SgBHbYfFRexlpjMEL6GUPdzruaJufGtH4t6DeFMSJJEb2Q
	elVIggPUKa3WVCj911/k67a2G93UFJYe429D6OGzbODCPPjspWYqSdJCPR8dB6Nkg6NrQP9OVcD
	B1An2Ybin7dtnt4g4U2lKzfPXu2qRE3A6Y9z/NjFqqyECe8scRs7FdnM3hPLmCsuCli0q9zGTCi
	TAdKCqt2D/DxasXz97CZQNa48S+5/aPIX0/uF0nuQRHQ5GferetjgBaWVMAEdY0TAppCuxn94t9
	dFuxk5+Z/j7kdwnaIW3uqQB7kHDFLgzEJk5Y1pC/d6XZhrDefSyrh7/6/aHbSb0vFMF7brRj1lP
	bIzqtRgw+DCx8ZPSnpv7M7jY0m2LISBDVQsBp3rv80VY2yiUXPdAIzKu4UcIbWRiBpsGi96Ekn7
	R/jziO0c/Th7zVFnNY0LXyIUOSUXbItXpV0=
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr20841395a91.10.1798702608959;
        Wed, 30 Dec 2026 23:36:48 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25885463a91.1.2026.12.30.23.36.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:36:48 -0800 (PST)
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
Subject: Re: [PATCH v2] crypto: atmel - quiesce hardware and free IRQ on remove and probe error
Date: Thu, 31 Dec 2026 15:36:42 +0800
Message-ID: <20261231073642.2235982-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293623@kernel.org>
References: <20261231055319.2177693-1-0xbeac@gmail.com> <sashiko-outbox-293623@kernel.org>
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

Thanks for the detailed review. All 11 findings are valid and point to
real problems with v2's late stopping and forced timeout-abort design:

- [High] crypto: atmel-sha - -ESHUTDOWN on stopping wedges atmel-aes
  authenc
- [Medium] crypto: atmel: authenc_schedule() ignores -ESHUTDOWN and
  wedges AES

Agreed. In v3, __atmel_sha_handle_queue() reports pre-enqueue rejection
(-ESHUTDOWN / -ENOSPC) via an explicit rejected flag so
atmel_sha_authenc_schedule() invokes cb(aes_dev, err, false), letting
atmel_aes_authenc_init() clean up AES_FLAGS_BUSY and aes_dd->iclk via
atmel_aes_complete() without double-calling the callback on synchronous
paths.

- [Medium] crypto: atmel: quiesce() polling loop and late stopping
  starve remove
- [Medium] crypto: atmel: early -ESHUTDOWN in dma_start() bypasses
  complete()
- [Medium] crypto: atmel: lockless stopping check races with
  terminate_sync()
- [Medium] crypto: atmel: quiesce() timeout abandons requests and DMA
  maps
- [Medium] crypto: atmel - missing stopping guards in SHA/TDES DMA and
  PDC paths

Agreed. Rather than polling with msleep(20) while open tfms can keep
enqueuing and then forcibly aborting mid-transfer on timeout, v3 sets
dd->stopping = true immediately under dd->lock to reject new external
submissions while allowing active and already-queued requests to drain
through their normal completion paths, waiting on a completion. Because
in-flight transfers complete normally, the early -ESHUTDOWN returns in
atmel_{aes,sha}_dma_start(), scattered mid-transfer stopping checks,
and mid-transfer dmaengine_terminate_sync() are dropped, avoiding
leaked DMA mappings, unrestored sg->length values, abandoned requests,
and TOCTOU races on multi-fragment transfers.

- [Medium] crypto: atmel: post-unlock tasklet_schedule() races with
  quiesce()
- [Medium] crypto: atmel: quiesce() misses in-flight handle_queue()
  callers
- [Medium] crypto: atmel: dmaengine_terminate_sync() is unsynced on
  at_xdmac/hdmac

Agreed. Verified that neither at_xdmac nor at_hdmac implements
.device_synchronize. In v3:
1. atmel_aes_complete(), atmel_sha_complete(), and
   atmel_tdes_finish_req() move tasklet_schedule(&dd->queue_task) under
   dd->lock and only schedule it when dd->queue is non-empty.
2. dd->active tracks in-flight handle_queue() callers across
   ctx->start(), async completion callbacks, and submitted DMA
   callbacks (incremented before dmaengine_submit() and decremented at
   the end of atmel_{aes,sha,tdes}_dma_callback() and
   atmel_sha_dma_callback2()). quiesce() waits until stopping is set,
   *_FLAGS_BUSY is clear, dd->queue is empty, and dd->active reaches 0
   (with complete(&dd->quiesce_done) called outside dd->lock), so DMA
   callbacks and process callers are fully synchronized without relying
   on dmaengine_synchronize().

- [Medium] crypto: atmel: quiesce() *_FLAGS_BUSY check can underflow
  iclk

Agreed. v3 drops the *_FLAGS_BUSY-based clock disable in quiesce(),
tracks the active request's clock enable state explicitly with
dd->clk_enabled, and releases SHA_FLAGS_BUSY via atmel_sha_complete()
if atmel_sha_hw_init() fails in atmel_sha_authenc_start().

I will send v3 with these changes shortly.

Thanks,
Yuansheng
