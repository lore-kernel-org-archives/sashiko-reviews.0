Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326442;
	b=tLuPMUEUEHQs7EeabmqGcDJR2xy3Phs5Xth52CaKsInt4zcBive+ENWeHGuMiFNaPU61
	 7CSRINH6GAZlAxAaGJ+MmtpYpWJFrOnm6lWL0cR5Fn2143CyibszwG06sckMHyMjjSFWL
	 yS27yqvWFlFWejUTMvRFfTwz5+fMxygYSkj0457iZCuhlemFjms4yPfBjiodoEws3hFyI
	 Zi8bMYmLU+gVvOIdmLqRt3stWlW+sn5BkbtIJRwq73Q4NGRxGWjMkujEKOHfBwh33vwBn
	 3LW7LpAe5YFbQkakbaLVyVfYfNELUkEkk+YfA9ePKfpKzqGxAynBbFBgPHDQ7aC8NVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TIxvS4ngk+HNlK9IgiB4RM1+PfR1D6B+sCMi2mq9CzU=;
	b=shM+pyAfvBemyWAyqg5qekwsfW8CAlSrKFsGV/TFtegee7O3u39uXOBeK6KSnKXJ9EEk
	 e2lWE100Zh0hetEQfdgNw6q/s+aVsi3o8jwissjrFXyBtZv2HdEzsUzxcTG0e6NldYXsI
	 2dwi3sCPqQ/3A3zTtpB0ukzi/8ENisxTzJF1fPm9xTBsY40eoz2OAfOPyFczGgWJryN75
	 XtEda9j9/rTGSdzNG78HggoxjnUUwC9Lu5H9LcMHIHetWrpevTXeEXr2PXcWMIDNEGgAj
	 m+GFISlM0k+MDhO1FVlpGjXBU4o0AcraeDYJfn/icl+kcXijHf+tK5+WHGQyAihkZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=df4EsfKK;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE89606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 23:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=df4EsfKK
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1579078b9so1135155f8f.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 15:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326441; x=1798931241; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIxvS4ngk+HNlK9IgiB4RM1+PfR1D6B+sCMi2mq9CzU=;
        b=df4EsfKKaTudkCpdtCUyKzeifeOe50/fa0aEzKtrjdKodEOJEP6LqAx3juJe+CkqDX
         epS6Y9JL6mJbWeWIhz8BD/6UwpLnehfvl5MoLn0m370r69Mf3dxWvZdfvQSQdw4niX4T
         i27fVD/+bcLz15C+7X2uFgjvteA4s69zaHfNi+P+Za4xJxpgGlW3i5BnGN5xx1tSrzrm
         F6D+aK4xGHPyOn97jRaolUYku7aggtGx5gd9PnQAr7xPBbWRjQW/KL4aEntQAfjH3PVY
         qTIzkKmr5BiIMSk9+gxGYQSm3PACWfsn0eV2bDDf9tYMULX8WDwTMCD/+zwzxCELJzQQ
         tFSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326441; x=1798931241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIxvS4ngk+HNlK9IgiB4RM1+PfR1D6B+sCMi2mq9CzU=;
        b=Ny65GRD45qObimS77Ov4Pda8ziAhFK5ZDMNCMyHUnj/si7mGxN+lWGehXwE8mMf0XP
         QioEguI12T/j/YIn/2eMxvmuXxpcP/V5bqIZJhZBZ3cIs82Bag/JCm9jXJabhI1P6GR4
         LZIuEhdxWt4FdaOqiJE7FJq5ffqy8V2GeyML/VGYbat2i4Xt6APtpLN3sOwy3kzndaP2
         QvYAuzr/Z9/Q72siMBRrO97t6mCGDPluLsUkvI5LdHSGNu8owqokUGGQhPH7niBb/L7L
         6BnOhjEHUlZwqqUZ+Ek1WJY/DEp8FcWmgcj13uj0Fuh16Fc6er72wnDExJo2BleLtFz+
         XXJA==
X-Gm-Message-State: AB4q+uEOgGJWyAfO1pSHcfx6wAhF105D+Z+Ydv99Ew+aoR+yqtVj9oji
	D6NqmaAiZ3T77lM0ka38lyngHLSbjrJ0IabMS80cpge79EvRyFYz8VkkWA4+p0UT4mF0CeM4Ax6
	2N7CAYNfZOLw=
X-Gm-Gg: AZFdTZfhLMUQsm4SgDzww1cBl1XmbA1u21WcstEddin9it26ym0yFqe49wm0lp4LXag
	OBJalXAKlmgxvN+cYMW2Ekzil24ZEmnx+MBMTuNKAYEHIDfy603i5LG74L0AdzWIoxKP34HduQx
	ya+QJ84ASQNo5DXAqk2gXozzMA70a53pyZpDxCwBXnVkoTCQxDh/TtK7I1RFr8MYi4Blwx14M63
	u7DHjorwj/o/NmIQEeFxblpUzEhczKohZFCBcnJAtu5Uk8saJl6eyqH2rKUKTbAMVxqednR+0RD
	GXYImcpC+JecV8a5VSRl1UhVyGlrkLi3608dW/CRJprZPxpRWX/3zKHRwCuhJMDzLrQb3pB+1kZ
	r5SVUPej6/kE+cMYPt56axIpkoJJfxHyvcGCBHUD0OH2+jC/xLIaWJoX64cB8oAug9czoyLd5e/
	o9yWLbKXKFQk15NwVhE6RkI2bIbg79KU//RLckmyavKNTIrBW6bx0OaZLffdGc/ea5qBuDER/Q4
	Cz2+Br+mJVgI6DsmSUm/tx+JVEgufFk69UMpwQM9rmr7VxMBbl8NXeHWlXY4rlvs7R3zXIOrvtM
	9gsigICrrP9bT0pttTIqbQzFb9W4KBIQcJeK+mfU8JxMVd/m8kgju8g0jtBxe6IzchDrViXevax
	DMRy3tG4LK/tCdmNvAToO7smxfjnP7N7fLq8cvAd1M2X0t+b/wgDmzTT6+qiWHELj9Zn/qO+tR7
	V8tItc/OZfkyipGUOBW/d0ANvkmGJ1en6lCH718zcbZgdKOB2B9yi3Rcn6JELFds/gWeTmGSYzK
	eZN2H2XmxCxAwSRzm08g4aKsKeCuLL2dOMTZ5sQ7vedeIZq
X-Received: by 2002:a05:6000:2381:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4f00dc014d8mr24725848f8f.21.1798326440641;
        Sat, 26 Dec 2026 15:07:20 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm31792301f8f.13.2026.12.26.15.07.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:19 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 11/15] bpf: Track the length of the packet in the equations
Date: Sun, 27 Dec 2026 00:07:17 +0100
Message-ID: <20261226230717.41959-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288985@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-12-sebastian@sebastiandrazsky.com> <sashiko-outbox-288985@kernel.org>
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

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Can a packet pointer on 64-bit LoongArch still wrap 2^64 within
> MAX_PKT_PTR_OFF (MAX_PACKET_OFF = 64 KB)?

Yes, with 4K pages, KFENCE, no KASAN and 1536 of the 65535 values that
CONFIG_KFENCE_NUM_OBJECTS can have. In my answer to the review of v1 I had
counted 1280, only for data at the start of a page. With the default of 255
the last object is 2 MB below the end, and with larger pages 64K cannot
wrap.

I also wrote there that the series relies on nothing beyond the limit that
the verifier has today. That was wrong. The limit is the same, but the
series takes more from such a jump: bounds of numbers, such as
data_end - data, or x after a jump on data + x.

So in v3 the limit for these bounds will be 8K on LoongArch with KFENCE and
4K pages. At least 12 KB are behind the last object there. With this limit
on x86, 819 of the small selftests pass and 67 are skipped, most of them
loops that only data_end stops. LoongArch skips the same ones. The code
compiles for LoongArch, but I did not run anything there.

> Can pkt_len_has_number() and forget_pkt_len_after_trip() cause quadratic
> scans and inflate env->cost on peeled loop backedges?

In the worst case yes, but the tables have a limit, and the functions mostly
return before the scan. They cost nothing in 4136 loads of bcc, cilium,
sched_ext and tetragon, and 0.0004% of the cost in the tests of the series.
I tried one pass with marks, and only packet pointers in the second
function. That costs a little more in the tests, because it always goes
through all registers. A program made to hit this, with 45 packet pointers,
is refused anyway and pays 4.1% of its cost for it. With the marks its cost
is 2.2% lower, but the kernel runs 558.0 million instructions instead of
553.8 million. So I leave it.
