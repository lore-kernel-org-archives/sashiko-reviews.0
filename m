Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744638;
	b=cV63Ud1xkQ6S0SPeRNgGhuC5P2UfVAgg0r/Yb49bDciIilSYHhewhatd6wOM3/UcQnBA
	 C3mAXjTuU+m6w/rZfHrTOV+vYxjcicT0Fh9e7rDiixItHSNV9BNsqozSXifrsdiVN+/kZ
	 JXmJVccRLAB50yOTm0fmTUGx7Ubgmr5o/HzbZJq636M44d566lLtCKPkRTKSb2U6Kp4mP
	 o7wJgpabAgiCMme2LnH4zPYMYxx/nbJj6rctG9mWJZUAXxTPD/+2+564YWO3366BoYrAD
	 iK32nBDFaFfrkooJGTtpQrWi1cj4qbDzF5C33t+lg3MlIAREa6GiIP7dBXGWlMcpxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jOrTS5nLAuWiq2uBYJJVtbQT+H0nmZEu8vrwJyPV6HE=;
	b=gkSZH0gafjYKJnR2fqbbW0frGGD6rJZbW7qkTpbSyKk4Vsf3EvtdK1B7tdLnRaMA/YsG
	 zOo1qW4BbRuGGi6eeiNOdhIydT30unc68oERevVL/OxjshitBRNnA1bQbW87ottyBmU5g
	 mK+xc20EAtO/NWbzWh38ALDD9KRCZ8J0ALgVpIznkpWAjmk5TMMCSG12h2mtX8s5JiBNR
	 JrF0ExtZy9ezlByONDQZvToyu9ZtuPxq2i9Gdonj9O6nz2/WF/Ngfj7cp7uaLuK2pCxCU
	 LoI37lUOV2X05b4iiZKNS4b72IgewbGdVsSUvDNpbNgxRTbINXwDQnHm+oJw6Ejrmpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="gWK/jbYs";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302DF606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 15:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gWK/jbYs
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so7710f8f.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 07:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796744636; x=1797349436; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jOrTS5nLAuWiq2uBYJJVtbQT+H0nmZEu8vrwJyPV6HE=;
        b=gWK/jbYspl5QoyhQqj1SpischYqZ6xdGIsZo2HMFucMwAAQcM5vzAIySfp6SawHRl0
         OSMK2/rVuCiQk/AxTRc+CFGeL1nqEJpo5KBoMfUFwxbdLw+I9/F62uNU62mW9mN7RgFY
         d4FVL7ldsR74knruyJbNp9S4Zk+CQNw464GeWYZf1AY/rDUOn0CiN/imckpwflnEMOFO
         44fs7vZtnhXEc5uCwesG0VDH79tZzKU+gu/e5WFYiUR1/9qvxOc7ZUGTePMh05qWYeug
         9FqUUBllOmPpAibFwXw859UkJYS7dnbxIfyydf8PiiRDVLkVhiWjdzZvuKsk+UMWaJpc
         9QDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744636; x=1797349436;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jOrTS5nLAuWiq2uBYJJVtbQT+H0nmZEu8vrwJyPV6HE=;
        b=Xai9CxrY7OjcqtgxRO1/b2XkLNZ9p5ckVH77aMv0pvHWxGdGgHsbAfG9bfrlExg5AS
         6ZOPYqDRP4CO45XIC9LWhBQswgGmvx4+Bb93OfF6pax6MY3n2KzWPrPvRcKYkdoNKMBR
         K+8dmvyrkQ7KEutVcQI98IVLGJBxgXb0KB4TueJwAmTS6hwJWqft98dGjT5LBvxPpSN0
         CVDFzeK25PWr+dkUhFzsL+/ENR3qTTkQ08cWRCt+WtRDZpeb/U0p6Xwksvy0h+NWtzH7
         VhGS7n5PJD5DWq6NHa4W4ny1MvrC18sImCerR7Nac3opZ7h+uwWgEuHfpNKpII72QU/n
         BRPw==
X-Gm-Message-State: AB4q+uF9yNsF/5uIRWMt+uwWgYYDkkyd+PxG3r0SCe+mMdZTMdnOX8l1
	7qzXDbwxHzeOdalqRGkAvOFaG8TvvDIe2diH4udNIhhqkIUwEX9tDSOgXh5VsQ7p1xozJmIv4Vu
	lmitvsPvSIQ==
X-Gm-Gg: AZFdTZfNAdiUhfETQ9JmsJyBbDjq6HsiMF2lR4tm1GOTmypvPaAWJVl6kabJ3BbkKNb
	JdF9SqhetQtRGgNyRFG+ZNDcpVGwFh3aPYGq9ou05Vitv6ClwBlo6lkr8Wpck2GQA1p+suvAQiX
	mlcrjRLbFpEOQlNIDTMod9onPGcjp+1e8doVgRQ5yhnOnn9cFn1YVYoPiDWnTOIjm+pfepouDZc
	LFvykpAZpU7AXqO7jPpc7I5R2u/PcFrv0S1XI/3/GefhcP+aV7sv+sL88naF2cTzaT/3NgCIzzY
	idtglej2tsCB/bPdVvxMVe6XJPYYARJDtxQB0Hr72IW14dRndBt4arh6+eyt7lrwsizZd0QW+QP
	PL3x45etKxxijHV7RsjUHQDK6Rf4vRtSJnJKAt8Fs9SVhC7Qn+ElFy4VwAbVHwLHJee4K4VcNiJ
	BlaLOSwFVAdTqzqVUMBsm4Szs+gmEbvtgozCKF7uIoal82d91T1wKMe8fljZgwTbvYJEEFTTH08
	P9N2/ZAVCHzMaeC+3RyiFRzvhA1Z5rYpgXfs+tQxhmufH4rWrkokHQSS/s/3WVWvbbWN/ha433Q
	xQaJifbdXTnSGIGGV02XWo1Sa7t9R05pGA==
X-Received: by 2002:adf:e012:0:10b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4d1e974d949mr21732288f8f.21.1796744636521;
        Tue, 08 Dec 2026 07:43:56 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm25690229f8f.1.2026.12.08.07.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:43:56 -0800 (PST)
Message-ID: <6b3a1c3ec0663092c800111d8eeb95385a70a147.camel@linaro.org>
Subject: Re: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Date: Tue, 08 Dec 2026 15:44:22 +0000
In-Reply-To: <sashiko-outbox-254815@kernel.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
	 <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
	 <sashiko-outbox-254815@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

The main point about omitting THERMAL_TREND_STABLE is valid: in v4
acpm_tmu_get_trend() returns THERMAL_TREND_STABLE when
sensor->temp =3D=3D trip->temperature so step_wise can hold its cooling
state at the trip temperature.

One factual note on the lock contention claim in the review:

On Mon, 2026-12-07 at 19:03 +0000, sashiko-bot@kernel.org wrote:
> With polling-delay-passive =3D <10> on the GS101 CPU zones, this drives u=
p
> to 100 OPP transitions per second per throttled cluster via
> cpufreq_set_cur_state() -> acpm_dvfs_set_rate() -> acpm_do_xfer(),
> contending on achan->tx_lock with udelay(20) polling each time.

Neither the lock scope nor the channel matches the code in
drivers/firmware/samsung/exynos-acpm.c:

1. acpm_do_xfer() holds achan->tx_lock only while enqueuing the TX
   message and ringing the doorbell; tx_lock is released before
   acpm_wait_for_message_response() calls acpm_dequeue_by_polling().
   Inside that loop, achan->rx_lock is only taken inside acpm_get_rx()
   to drain the RX ring, and released before udelay(20). Neither lock
   is held across udelay(20).

2. DVFS and TMU use separate ACPM mailbox channels, each with its own
   struct acpm_chan and mutexes: acpm_clk_gs101 uses mbox_chan_id =3D 0
   (drivers/clk/samsung/clk-acpm.c), while acpm-tmu uses
   mbox_chan_id =3D 9 (drivers/thermal/samsung/acpm-tmu.c). DVFS calls
   cannot contend with TMU IPCs on tx_lock.

3. All callers of ops->dvfs go through drivers/clk/samsung/clk-acpm.c
   (via CCF's clk_set_rate() / clk_recalc_rate()), which already
   serialise on the global clock prepare_lock mutex before reaching
   acpm_do_xfer(). That is the lock held across acpm_dvfs_set_rate()
   and its udelay(20) polling loop, not achan->tx_lock.

4. With arm64 defconfig's default CONFIG_HZ=3D250 (4 ms tick),
   polling-delay-passive =3D <10> rounds via msecs_to_jiffies(10) to 3
   jiffies (12 ms, ~83 Hz ceiling; measured 57-62 Hz under step_wise in
   the v3 debug-kernel trace because delayed work runs past the tick
   and re-arms after the update finishes), rather than 100 Hz (which
   needs CONFIG_HZ=3D1000).

Still, avoiding unnecessary OPP flips when sensor->temp equals
trip->temperature cuts those DVFS transfers (in the v3 KASAN+lockdep
trace, cpucl2 updated on 483/495 polls in 8 s dual-X1 and 3414/3417 in
60 s all-core). v4 will return THERMAL_TREND_STABLE for that case,
together with a fix ahead of it for an unsigned cur_state - 1
underflow exposed in drivers/thermal/gov_step_wise.c.

(For completeness on the other two v3 automated reviews:
- v3 5/7 <sashiko-outbox-254710@kernel.org>: all three items are
  addressed in v4 (reordered .get_trend() before fix IRQ storm with
  Cc: stable; added rollback of cached hw state on set_hysteresis() /
  set_interrupt_enable() failure; added a post-clear read_temp() check
  on unpolled zones). Minor hardware note on item 2: the RISE/FALL
  comparators are edge-triggered rather than level-triggered, so
  underflowing FALL[0] to the high clamp leaves the comparator
  mismatched and fires at most once per probe rather than causing a
  continuous storm, though rolling back is still worthwhile.
- v3 6/7 <sashiko-outbox-254757@kernel.org>: both items are addressed
  in v4 (same hw-state rollback keeps fall_low in sync with the
  hardware comparator; clear_pending_irq() and the post-clear
  read_temp() check are unified under one sensor->lock acquisition in
  acpm_tmu_handle_irq(), checking both rise_high and fall_low).)


Cheers,
Andre'
