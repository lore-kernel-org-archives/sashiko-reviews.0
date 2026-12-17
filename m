Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509274;
	b=FvAkqmQlPFBJbPh83yl2Xonzey6hzyOTucQ8Q2zCQkYgVd7QId4jIdHYzqzybuRfBP2I
	 LW/UGREbRp4IkEapxy7MxxvX4wM9MFlc/Bt849w5XA/O7SifKdnJFKt/ztEgwMoTmxps1
	 4Y7a+GgGINCJLLhmHqrga+T0Qo/Tqit4KDF+xDePm2Q6veDH/b+VFwnZCC9y7v0/EmLYk
	 7h7wh6Obrksmjqxy3LiM1glB1qSy90kw2ZLP5IcOwwZbvHEcCfVk6StJz8C1+DIK63K0v
	 WUa8K/xpq7Htnyec6fWQP2fldq7EXiQDbM4DNbiM6HdPFUDQ3EyN4Raw2dmJ+Pc68kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CGwbBER2EzLy53EErOrzHefLUymU5dAOhcBfKdxh3hU=;
	b=Ic4bmwzCy+fbYeyaU+mH9uNWALzGeerl3U4Mik22Wuug6JU2vvRchxX27bgE0sYaFozY
	 nlgY9Oy+22Wl/GsVojS+kKTYLwzyUR62Eda6UxEwmbZ32ywwLnyFIK7YRibuMKDO6qAyk
	 7YB5RSvNDVmgSw8Q85q8PjzmSSx9h82qKvbgmSHOgbwFrYLIa4Bb8x73s1d1EAScNlmPQ
	 9sS+AeG3JlXsMuQ1DjbMwLf7AHQyRvw/EUxUpotBKaUdT8E8jPrYYAyB8MUN9Y/FQb9LD
	 UV1XhRM2Sy0YCjbHPT3nWYOiGUwll6bvSQpMXtUnE1WADqT0xciknyBp+rgDn1Niozw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RzHtOOHo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14BD606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 12:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14BD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RzHtOOHo
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c35e4760b6so12309a12.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 04:07:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797509272; cv=none;
        d=google.com; s=arc-20260327;
        b=IvCDaMCYD7+wEwJW+ols5obdBiJW3cV93lGePqVYZ0343RLmH+MyxebAFIkRU+8HaA
         dB8l0Ed4uiTOnskE2lW81aoGNpFE7bQnQNmIW6jBPtRL9KRKiyFKf/D28XqB/FJeoh6q
         REAWydyY6SwJiiY7mc8tz13y9UzjgJf2cSp2Y51PRVu/6yS3BCYCCvow6fUy69mVP/+h
         YYzPLqd+r2T2c3Hx1WU1WrIQ7qwnD51MyY4ZVjAe8/Y97kGCTdO5LTbta7+0eQFOlVgY
         al8+786T5IF0FdXts7xxA4MsuWCxwfzxyIJCF3cgBKk1rTu32XzYRBquc0KeZ1iL0IXE
         G4Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CGwbBER2EzLy53EErOrzHefLUymU5dAOhcBfKdxh3hU=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=htPpidhLNmtC0VP2iTOM/HfDj39duVoMVBWFvUWpnfVibxn5LKgn9zjZemmhq0Mvn+
         n+1Ai2PN4FiqY+gLfGeYMlWLuD/ga+36UPt2nMVZebRUGAXY9+WojZZsobXsFcv6M32U
         8E//uwgSDuhf+X0U63k4DXUlASdaDGEQvhtko+P1Adua0ifKIyu3+r1zI4ke6x5VHH50
         awZGaoUUb5FyV46sDvfJI6vN4I9YhV7AEBbjDf7OWINAcJL1dFRrA3HWeNKat9Gue15y
         TkYbIFg0XnXtFxB8l/8NoJwZOEy+SHl1qT4/DVNsoJoLMzcXXZVBkeCPHIKSY2yz71xT
         g+0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797509272; x=1798114072; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGwbBER2EzLy53EErOrzHefLUymU5dAOhcBfKdxh3hU=;
        b=RzHtOOHohL0b6RoalaQ3YB23y5T/2p9rKD2EuABM0LFaBQ8gN+YMzw9/tTZKEHdoky
         kXhxonuhPNJ9LuzhBwIXGrMDQaODMAQkdSD8YYC8zBVnfKehMDyXsZktp8MX1yHzL0fC
         vRiiyPrzfVKRx6ORDPoIrSGUT5lKCaucrtw9bpPFX7jlQWW8aG993UhFxMK3Z1SsXtk7
         UGy2S4YrsUVL4ny2yLZjAWuTEDWuSR+Mz1wDbxhrI5PsuiSPUNCOu/Vn7LpaOQidXeH9
         KyLRf/N6pc5cpDmWInQTpFzVr9WbAe2ZEw3yeJQvfpCx9RTPiv6A1/DE7PhHwrIKubVK
         lohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509272; x=1798114072;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CGwbBER2EzLy53EErOrzHefLUymU5dAOhcBfKdxh3hU=;
        b=hmExhAKacDDaHl3zL0s4MIL60h3GrS3DJ7P7aKtOTL168syTkktm78HR89Pv+h6ORR
         HpuQw5lNGaJHc/akQwYXzUkHLq8PAdkwQ96Ji9fkg0CQrcMc0EqV3c9/yiv4dEL7ZW7k
         uVLoefQUOUwhac1q+SoD8Ky/pq9qjXQxJ03TwOM2Fw1jr9ctnk+7T19AMa9ig0tGWqqX
         8md+rTWv3ZFBOS0snC/fBF1s4cwYI21UgvOnX1TZvAkUL73/bggIKiIhe30d7Bm1HKp+
         F9Q+GX8ahdgmL5hoGBVDs/6N0nBESlG06ouP7k4OrC8KC2DK4CHvAWud/ggbFN6C4cur
         J9Qg==
X-Gm-Message-State: AB4q+uENZuXbXv/TVlLUk36UYiby/0OmT+SuLgFVDHoenqRqcf7iopD5
	VCjqr36EBTTyDy3cccs6DRGGocT4RV8VxqDQW7YIAKI5AT0xznGm7XeSey/6AWddMYcwypUI7bi
	4+y89Ue8GdisjQeR+MZbEPu9JodUaX1E64PrF2lP0dtRcWCQ8zoRCyqMK
X-Gm-Gg: AZFdTZcGSyE917vG7hRDRET8neHOAA5RCXL35Gf5DbWLAmAn1bgVqC7GxcmRFOYE3eH
	chg3d2rl59DODIXqUQoRZmGEHJCTsTLyhBQiwEZCma/eCbedt4GIsp8wQaT9sJ8hLm5M4kt1rxi
	MwDB9a+zZcQ2nuzrPPWeUsWcvvJjquiwVDGxc+B18Jzb0fI0VFJlWSkAiR+dSz3fcy6yOHyEaTN
	kSw/Vcc8v6nHNK5ytJLkaPQGcMZ7ce4x13SqHj2WFN5lgvdca2A1To/r/PKAMo91lRAyU8KFPx/
	4cDK5K09yB9PttWErP9Yq4HV4di3schyXhM1jD+c52cwuTyxh242+JyhRslGA/0ucX9LnF9kObh
	VUBQ+Bn7Et6k5cFlNRPkYqKrd5BJwXvkG6s0s5LBIGH8WUkyB+8+n/mpuIg==
X-Received: by 2002:a05:6402:249a:b0:6bc:c273:dbf7 with SMTP id
 4fb4d7f45d1cf-6cae5a51804mr61361a12.33.1797509271503; Thu, 17 Dec 2026
 04:07:51 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com> <1a9a5c3e1601decaab5c8d9e30fa823f98fae8ae.1797408126.git.powenkao@google.com>
 <sashiko-outbox-274846@kernel.org>
In-Reply-To: <sashiko-outbox-274846@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Thu, 17 Dec 2026 20:07:39 +0800
X-Gm-Features: Aa3M54pnJ04q90hVpEmjdoVS5A85eJ9IbYcrkRVfcTd6TrjPmWa9Gr-vk_z8wwI
Message-ID: <CA+=0d2YZPauCuZ0LLRMFH_kksWYYzZXQ9YkKu31m0Kn0EmzmCg@mail.gmail.com>
Subject: Re: [PATCH 2/5] scsi: ufs: core: Skip MCQ CQ polling in EH when HBA
 is disabled
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 2026-12-17 at 17:01 +0800, sashiko-bot@kernel.org wrote:
> - [Medium] ufs: ufshcd_mcq_compl_pending_transfer() misses disabled MCQ
>   queues

That HCE == 1 gap after a failed link startup is pre-existing. I wanted
to keep this patch focused on the HCE == 0 case; checking whether MCQ
queues are actually enabled can be a separate patch if reviewers want
it.
