Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348344;
	b=oYi3O+/v+ZzXqMuw9OR3oWHtJuXKdZtfBPsbYyra11nVeCkr4SSmXz6TFMFKGQvmG4ZZ
	 BAVvWVTNVDAPRZVCGmOpNYtXfik9JD6x1eKz9xrXbnC5mAhRogkpOkp2YkNQlkMTSnQkO
	 RquAAW+Nm0bi7Qy7UH7TGdyVSfYytUYrlOlM2VQeDDxG+UcRS853ckopVxpTM78r6RLaR
	 QQh28x3XVrAOu46tmpF0mzaNMpEYlkPjYzhW5xEzS7GjRZtR2JoIZDX+6CsDgmiku2Cup
	 OiZ4v7Nj7n+4x1+gSUpL2s9tnYbxAAqC8XkJTTpRYh7QW/KTrFMI3tT0GO3FRsVK8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V9Yg8Nyivsd3hylhW+r1O6DKe6TdswPhxL25P3cc528=;
	b=D3jJuFruv2ygCHdYtFTxdVGo+4PrFGR7mPgQbeFUlzf7tHy9SWTaVsEsDyetCzBb3dqu
	 Qw1PXVOm5QGy73lq/M3/dAZI6cVutF3F4gr1UIsekwzdKAjc8bQhskIWrmZ5z8CDrK1Ht
	 RgPVyV+UEFoQ6ALkfVPuv1acfOyVHLWz5m17sonNYGPiCvoWWHgPCFbK3YVYakpnR5QSI
	 PMpeiXnr5u9mnemxqLmxON+uvmGGoDZwChEkIkMwCZD7quHtPWA14QbAgFXNCg0GfFo9w
	 wFtUdrcza614o2vaCBD0zOwjCUcmoPo8aO/YOlQS8lCx++ffx0DcQm/5RHd0MO3mDXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqlq3OxG;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B6F606A326
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 15:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B6F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqlq3OxG
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c93485068so67547785a.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 07:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348343; x=1797953143; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9Yg8Nyivsd3hylhW+r1O6DKe6TdswPhxL25P3cc528=;
        b=lqlq3OxGzdw9lUdndTeT0caqM9Gg+OwC8+MrSveu1haRXnkFXLnw6j3qvlq6DQQhhf
         /MKf5pLsiZR3EX6JyZCqdPyvBL3L8QetFEDCuEoYoTEEIIwXwWKBAXp+seKyDQQoxWVo
         WxlDe6dezGM5WdYLfXSYkSrkoN9606ZJIzO1CDKS0SmUfI7UR3dhRQVnQu50M+ZU1831
         79lvuKq/pz9UOlosi7fvjbwmdRJoH9/2Zp2GMU4oYelRBpeVYpQlWV6WP/CksSGHh4nP
         GkQlfAsdI/WFxsMflkc9e4tejCzeOAxcNdGmloWIkfuKBKwytrhcF6DkQ4aDCqDEbRWr
         Wfxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348343; x=1797953143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9Yg8Nyivsd3hylhW+r1O6DKe6TdswPhxL25P3cc528=;
        b=sC4QKDZAcWeojZKgQZXVwGxMJuJZEQ9hwfEYbIfnXnDdbamwZuckBAHRmBUfqzs6DR
         w6ih3QZlJkp4YqXHNX1GbDfcQixXDB1pVwtqFiIK+rZhdR/KoKxLCQ/TQicdTX1D/0FH
         UUlQGKQTLdTuY74GHH9XOYER379Nfb3ETXE4LYhjtlGCQEYlQN9TIRDlkIs5WgfkzxI7
         XlcuTrV/DNhlADptNSltedM4d8rfhGkcuT2cnV7bNwzElVgJYourTa4yu3D5u8lkFk7i
         fWdDG1e5ezri17T6dJB3nhx0vpkritDVfyYNArkm2D2KglFJTuC1al9GCrSmwNcB1cZu
         1Q0A==
X-Forwarded-Encrypted: i=1; AL+hErEbWD0nQgkiIqfbcMWljaCPSs+9Xd+Q0MFGZnnDzZEwYyQ+yjY8/7pDSKVuDt9m1TMKjE1r1Dpxzh0yVMQc2sQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGxy6a15rgcDlBbnxXNvZpAUPG5gme7Q97JtQusGaFbykRs5fct
	NriBSlliOGSD+En+OrkjTAfaFKXWPD5rrobFkVlDhDOw0iQRtpiDP8c0
X-Gm-Gg: AZFdTZcQka03b60ttxgBnwtju/hnf4ojseDtPJ1ecUHCBsJ3cuIqbcCN58qWYmw/tQl
	eyW3W0ryGZW9QfS7iZmS0fAbhdN0ihfJmK70Wapf8rdturjcrFVNBRngmpMKD2oso4VIy4JXgTz
	1RXHSr8dmBmtXtVL8lMrXUxCdqSkvi8F1WCsT0dpEivoUe7PqiK+Hz6Ie1t7mr1SLjuBqlFhU70
	j+xVOgjNcUA0WhhrNB5bM13BlIimr1muCw0WVyCFCuapm/a8lgBDB1hcZGIuBIi85r9kOmYBgp9
	7YL7yTomTthUFRBeppzDJ5T4yBgCkTTNB5VRdGfugF2zvN/Sg6L+HNf8zNhgPIAWD1qe53fiIDQ
	zahlGwxWuUXCrrIyPvGOCLqKScW5ntMJ1KS2e8mpYYfn9S1zQe11ETI2i4fdAa73m58bDbEM8dx
	to/ILmoPxGThgPrkyVBMPXm1qTCSE1PBG2lzuPRvVIeEiBcxs/FBh5bgXZEw/ymqDx0JVwneR13
	iJQ3Q8t2xBpDXz16b7HeT76j2DLF2Oax65sg+mVaDJXxdQ+VyuzG3wZpMH0wE/24Fe0FQKA70/F
	8RejSFYXUPVT8hPyDoLfSTErbSecIP5cJkC+xyGOBjONaapt1Byqw6S6TH1IzYtUCJN2TCqmYyn
	jzs/gIcmlsWJQ7PrYLAJ+opGdNYwgYNq2jQZdpWlAIgxRhrp+uOcWqiOspcWKuxU=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr1967977885a.34.1797348342677;
        Tue, 15 Dec 2026 07:25:42 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net. [24.101.237.33])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2efa402sm138746785a.19.2026.12.15.07.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:25:42 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI, SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 10:25:38 -0500
Message-ID: <20261215152539.1736889-2-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-269989@kernel.org>
References: <20261215012727.785000-1-alexandre.bury@gmail.com> <20261215012727.785000-3-alexandre.bury@gmail.com> <sashiko-outbox-269989@kernel.org>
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

> Can updating up to four infoframes sequentially via intel_write_infoframe()
> exceed the 100 us vblank evasion budget in commit_pipe_pre_planes()?

Not on the machine that I tested, an Alder Lake-N mini PC (N100,
display 13) with an HDMI panel at 1024x600.

In practice a fastset writes at most three infoframes: SPD data is
constant, so it only changes on the first commit after boot, and a
fastset can't turn the HDR infoframe on or off. Four would need firmware
that already sends HDR metadata.

To time more than that, I added a test-only module parameter that
rewrites GCP and every enabled infoframe on each fastset, with AVI, SPD,
vendor and HDR all enabled, and measured with
CONFIG_DRM_I915_DEBUG_VBLANK_EVADE. Average and longest update under
vblank evasion, without and with the rewrites (1000 commits each):
- i915, idle: 7.4 and 16.9 us without, 14.7 and 23.9 us with.
- i915, all CPUs busy: 6.5 and 11.6 us without, 14.9 and 41.9 us with.
- xe, idle: 8.3 and 32.6 us without, 15.4 and 25.8 us with.
- xe, all CPUs busy: 6.7 and 31.4 us without, 14.8 and 40.4 us with.

So GCP and the four infoframes take 7 to 8 us, and the longest updates
depend more on the load than on the infoframes. None went over the
budget.

On this machine neither driver takes a lock per MMIO access (display
12+), so this doesn't cover HSW to ICL under i915, which take the mmio
lock on each access, or LNL and later, which take the DMC wakelock (and
on LNL do four dummy writes before each read). I can't measure those.
Batching would need a fastset version of hsw_write_infoframe(), so I'd
rather keep the shared path unless a platform comes close to the budget.
