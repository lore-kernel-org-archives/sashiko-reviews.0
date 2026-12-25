Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209959;
	b=P2epu7McI6PZoJVgnvZawF03zFoGXn4bRXZuYVcNC8OtMMfUFmFaszlzfXWsSp3xBBMR
	 hD51csevUpZJI9j8/nKqZiD9JW8o4nkmVOp23Tvb/eq7sb+4mOW7zpkAVe4x/oCDovlnF
	 VpjsMj1Oe2je0sDP9kbj4JAw7vED0H0xOSch6x158+n9MCBSor+V9BSTO89X5uQsi+XRL
	 sczN2AYewlGp3xfjb8HPOR/V9cw3hq91NwrFJ/oks1SjsrWcgNcX9/U+6GmodNkkEqJG/
	 KFSdOUxDeKJyfsZxr7Osa5fPDcAejjoEiBL9l38qq+2pFT4iB4JOwLq4J19QkihCa9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yO/FUjiXHw9rwI2VRT3u3hc5aBsdo7HuaOQ7fAlSb2o=;
	b=UuwUslMwxeg5TydpaYFIbAKQAiIkCG9jDCzZ5enacSEGJliEzME/Q01boyhmw8jZ2SbG
	 NbujsU6KP9ALp4TWf/u0hxTZvKGmo2+bdJHN2MIgROqNvdEATfTZRywG4/GDy6FeabBJv
	 BWogKQBx/M6npoVzTdT5k9yo3gaL7ZTBDLRvSRyltdAFDKP1ACxIMqXMqcfWLF679jxGm
	 N49z2YOxZMos6wu58BG/TTPZCBuc6zUQL21xKb0dkk52Xal1gaW5aWj/nGkZY76vDKRJS
	 g9JqiUdwTJG9Vq4C4c73cY7YCI3ilC4RLaCnOqLL8kfFpm7BJjKKXVcOoEnTgWiXlAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b="BYmNI/q7";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811CE606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 14:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=BYmNI/q7
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso25850355e9.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 06:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209958; x=1798814758; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yO/FUjiXHw9rwI2VRT3u3hc5aBsdo7HuaOQ7fAlSb2o=;
        b=BYmNI/q70yqxwtcK+8J7mlPyDBuz7JkTubfwtWTsu1ZbMZ52vmBlm3vc42V+x+1Ygk
         uWP4xkBvqjg5I07jBTbBsB9UcguQSBMD6P+odjT6jgnHsUxIcf7g/K+54GRnxZSdmmPK
         /HFrHRRSA0mUxHhNlG2HhVE08aewzQzH2S5lMGgr7/OO7OyTA47q0HWEhk9Qc2Z21bS2
         8ij1tz2a/vYeVxyfHCffIWTHbGqmZxeBxxAwuSS6iHXelq9SdGDMM1Zx2MDjCx5y5KGD
         GjbIrMRdUWGEEqh1Rcwz8mTPLYFLr9hvsj1S4XHyPmTCEz6B8Wnq7bI4744Ala0bpMNZ
         HYYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209958; x=1798814758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yO/FUjiXHw9rwI2VRT3u3hc5aBsdo7HuaOQ7fAlSb2o=;
        b=H7OMcAtANP0yo4WaARAbnGP+tPHRBuUJf923I3nmwnuqtVOe7Sq+/c3mO0C5I9LLZX
         aLssDmrtqItU9CYDv0qXLWzwcGjNDG2brJiPFBrLt4xw5XOhHaJTLR1iBCcYxIgf3vuF
         I4KkRwHnEB8iEGX9Z7KEpt3rG0/fSnqQi6i4faFnCOTzi/+PQEtbscOgV+MP2U/TXNdN
         vvfUrUIDB02Q7KkC7H8jAeWPeLljHrZmKJoI5wdoeJ8IYmZNLLMFaU0I9gYnbnS9w4dV
         xcj/EWSj796QGZFvHBXd5wrAjhBcvyo9gPPP+KqnacbLdqtV/MMU6DvgHS31kJgzoL3k
         VSjg==
X-Gm-Message-State: AB4q+uEan74/aFGLWrLLU6shtY5GKT7rOZXzcX7vyDlWhZDYkfLm0EKb
	htua2h2hJLTfkRwioDISH6G1A8DTd4VBITteFqdHkz4dmFlgNj3ohuQclDDW7AmOBkjPjCEeMF+
	82lXefP/piVY=
X-Gm-Gg: AZFdTZfCw67jidxnR+fiG4IPddxNzWbYev29JOZw250C3+JWpesppprr2BkgOsIs7P7
	03bPkGPrb2qQ13XvD110yA576Tzx1od7b4P+WSL8/8MxxaQ6wLICpkCIfO6oUtam/uu8pprr8VR
	oOYXrkIqJGc7Idh/TC6YAuqeQsds57DILr2yf7KVihg16ckFLLf0/THAmwIPnR0aJ/pqJzCOggL
	9Pqo6gBEeFiMuYy0mrf5x2+4lANDXQr8uaduJKCDyuHyugsBi6ClJOQ+MXnMxtpOxsKA9F1Y+oI
	IEzWSmDJXX8VX5BfsU6sDrokmUVLKoOo/J/gDFIOfQeizgMIa3rOKyeeGUXbN/3kQGMq2IF1E+u
	SXv3mDi3GoaRt5+UMIKkSdEBKXozW59Pj6rHGu6JWJdv7b/SLLB5VU9tl8OhsefXhhQb9vBs8+m
	+O5GAJexnuPmBNY6AoFuYgTrDffNo2+inrdrhDUY4Zvis1z0snL1prxN6OokDUIVgymK1bi45Wu
	XMffn7JYtpybvJN+k5OWftIc0WBP5GzwyTzyH1576+8aymPefl2ZWqYbhmUrN+fPz9D4SwynKo8
	aC79NwiAxyPUkCNsQ6PGwKSTZJHWLwpqZMw720f2t2R96tzVZZpHbQKHleLY9Zz9n8lEElNShu/
	c7oH+0xQNPcfD8khJ7Mx6Vcy0W7VkCgfRH70RsED17+PAhhUEFkfpVXxs7gVmo3ZTpt2p4eXNfP
	CAMVm34x15F4vnQwtPV0q7u4qn93qJ1S4KiqX/7pEmpOgEdT4T8PxK+pgqNg==
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bdcf8e56famr214638745e9.34.1798209957996;
        Fri, 25 Dec 2026 06:45:57 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm417806735e9.6.2026.12.25.06.45.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:45:57 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 11/15] bpf: Track the length of the packet in the equations
Date: Fri, 25 Dec 2026 15:45:56 +0100
Message-ID: <20261225144556.26657-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288285@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-12-sebastian@sebastiandrazsky.com> <sashiko-outbox-288285@kernel.org>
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

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Can a KFENCE-allocated packet buffer still wrap past 2^64 within
> MAX_PACKET_OFF on 64-bit LoongArch?

With 253 objects I get the same address as you, 24 KB below the end. That
needs 4K pages and one of 1280 of the 65535 values that
CONFIG_KFENCE_NUM_OBJECTS can have. With the default of 255 the last object
is 2 MB below the end.

On LoongArch the series keeps the limit that the verifier has today for a
packet pointer that cannot wrap, MAX_PACKET_OFF, and relies on nothing
beyond it. A gap at the end of the address space for such a config would be
a change to the memory layout of LoongArch, so it is not in this series.

> Does nesting for_each_sum() inside for_each_xreg_equation() cause
> quadratic scanning and cost billing here?

Yes. v2 goes through the sums once, and looks at the registers only for a
sum that has the length of the packet.

> Should this check the evaluated packet length rather than raw sym bounds?

Yes, v2 does. It cost time only.

> Will this BUILD_BUG_ON() break builds with a custom
> CONFIG_ARCH_FORCE_MAX_ORDER?

Yes. v2 does not have it. If KMALLOC_MAX_SIZE allows packets that are
longer than MAX_PKT_LEN, the verifier does not track the length there, and
programs load as they do without this patch.
