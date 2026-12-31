Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732991;
	b=RHXE1ozEojNjAsJp09zJc2TJX6QDEj+Y8Yh8iUf8WIn6lvR+g3YF2+RIWXTu2AjMcUNc
	 6OrsnnnIalxmesKNQWnWvklEYioWKimrO/ztgN3js27YgzDJOptJjg+sRyrb6rBEw7HI4
	 uTgAhxWL4dYhsPbtXhD4wxPAlWPdLeNhZkAQ/QWyb03WLLVVG68b3KbHkRi+dO80zzOS2
	 Gn1zDFTMpfCNfzUvHVkPayf7bzKzXPq2jVgdn46AU7/Jz4ndmEidKT2mSvSliGvxW7Z5K
	 zrn6fEsdptSUEn9qz6FoyJbXxJzNFDL71OG8owUqH6JrgDW8a0mnLlr8OeAG9keYvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732991;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sveh33jyx7FKcAnHk0UH0apdggQ9oZLvCyOPRr259OE=;
	b=N68tFUHx0LSzUjlwSLCzoWs1MkkdGADMU5qkqrnbF0q3wQazCE/RtDxjCvumjgdrDXG3
	 w8EkElSHTAs5fWKXSgAX8PDxocR/ZyuH8miU1j35bVQnojQyg2XyQjmkFiWKr/rJZaRqO
	 Z3tw6ro3Dh+P4dy5o4hkW/4Lkux4ckFp6EcPby9KEcGyZu/S7RnIJmKNmITQZlAV33MYb
	 3milYvpgAezM6YnI6QjUytUfVm4RvMhghUNFQRYQuxPkR3l1f8LyQ7Ju5nJ/DRly77IMN
	 Vi9lHpGaP3zrHiYC1vtRkAL4kIKkuvVfezbP0HmAxAQ1rZ11DboSbIBoi35ho5kUjNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U+gQj3mu;
	arc=none smtp.remote-ip=91.218.175.44
Received: from out-44.mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6906C606A686
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 16:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6906C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U+gQj3mu
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ulm/L6zAIXH2a1LD5Oeg3kbUZ+6nE9e3xXeMqGX4R1s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798732988; v=1; x=1799337788;
 b=U+gQj3muSa3sbdeeBMOeRX5feJ9hH1G4pXWhfUZAQzk84LE9TrQCUzFb2D8yjRNaB9gSPOH1
 bDGv1wOc1ZS8AGbc8iqCKLjtgkMRZaxuoVqdumA8dG23fuFz49yen0uUqGMikT6D1n5NjeBsfR0
 R+9Lf7O4JDvZ+Aw8FZEZ5yCc=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5fe2c9315ce892f9;
	Thu, 31 Dec 2026 16:03:08 +0000
X-Mizu-Trace-ID: 5fe2c9315ce892f9
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	brgl@kernel.org,
	krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] power: sequencing: Add support for the Exynos Modems 5300 and 5400
Date: Thu, 31 Dec 2026 17:03:07 +0100
Message-ID: <20261231160307.127415-1-luka.gejak@linux.dev>
In-Reply-To: <sashiko-outbox-293496@kernel.org>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com> <20261231021553.365721-4-trijalsaha2012@gmail.com> <sashiko-outbox-293496@kernel.org>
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

On December 31, 2026 2:28:14 AM GMT+00:00, <sashiko-bot@kernel.org> wrote:

[ ... ]

> Does struct pwrseq_s5300_ctx need a mutex to serialize the pwrseq, reset,
> and shutdown paths?

The locks are separate, but I don't see how the reset in the example
can run during normal shutdown. The WWAN driver is in a separate
series, so the ordering isn't obvious here. During crash recovery it
issues both resets from boot_work. Its shutdown callback runs before
the PMU's and starts by disabling that work.

	disable_delayed_work_sync(&sm->boot_work);

So by the time we start writing to the clock buffer, any reset from
that work has finished and the work can't be queued again.

[ ... ]

> Should pwrseq_s5300_power_off() also clear ctx->dump_gpio to 0?

After a dump we power cycle the modem and clear AP2CP_DUMP_NOTI
before turning it back on. You're right that we leave it high while
we wait for the modem and PMIC to turn off. Those two sleeps add up
to 80 ms.

I'd like to check how long the bootloader needs the signal. If we
can clear it as soon as we assert reset, we can move that write into
pwrseq_s5300_power_off() before we drop CP_PWR_ON.

[ ... ]

> Can pwrseq_s5300_reset() run either reset sequence while the modem is
> unpowered?

The boards we have all keep VSYS on, but the modem itself can be off
when we request a power cycle. If an earlier attempt left it off, we
need to be able to try again, so checking ctx->powered before the
switch would break recovery.

For a dump the WWAN driver only requests the warm reset once it has
a reference to the link and has read the firmware table. I don't see
a path there that normally asks for a dump with the modem off.

[ ... ]

> Does returning early when !ctx->powered leave the battery-powered clock
> buffer out of low-power mode at shutdown?

Yes, we can skip the writes that put the S5910 into low power mode.
Disabling the PCIe target clears ctx->powered, but the S5910 still
runs off the battery. If the modem stays off until shutdown we return
here without doing those writes.

I think we should track separately whether the S5910 still needs
those writes. If we can still reach it over SPMI with CP_PWR_ON low,
we can keep the one second delay in the shutdown path and avoid
adding it to every power cycle.

Best regards,
Luka Gejak
