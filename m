Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258760;
	b=0wH73N/HJYSeACiUPJUbABZWBAMe87wKypNz1aN4bWQQyNbC3glvkzD1JqRc9LWIBiwc
	 bDp3JSRKYsOvZl92WBJyWktund+lM5AcuHOyN9vkOPIr5PQrxHW064WWCeR1S8iaCeYNQ
	 CucZSKw6by3Oyh6VrBM1dXIOkLMUohMJ8BcXykfZkYpVJnEoGl4sSFblhGd5COu7vXa8v
	 7F7r+CPB4c0j7bgzUyCXrFWH1P4J2C4I+Jd3WP6aNyvzjguEWyIlTJ7bBfWM2B0KplpQE
	 ISb2cX5rWh/uT1oY7th0qKUW3MTMRwXNDh7/YQQ79E8nkK4FcLpPuE4RzQYhnr8QRnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OC1VyFCDgtGXEOwLHtDGJiVlEcWq9gtLRY8D+yxERuQ=;
	b=VJ8yzKNxmosUUxxFIOFYYWGi/nZ8XMrvLYMLe5Ejy1eLQy1Cd+M1jZRIXJHhj6eiQTa5
	 q9p9GBt0aEJd5A3BR/lZ2uNSyclOX3cizYX+VAOQymeZ5OQxeZooPmCz/t5YIPlSKS6nx
	 NeXLIQ2EzxuBZt/2raxl3inG6IRR/IC1/GUdkZyHqBbEAFx0/dmZovL3f4js/IfsvCvZf
	 tXYB6eJnArYphLyOAFmOvaQTduWeZDvN3KPPVr53qngVoQtCYChuK5xsENB1C6nox1ARy
	 ZicaA6o11Hr+2pzHYZh5Mw4acculH+oBcItFp1buTeYcHAz2YRfrPlBFQmB82OPMVkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="DfpvQ/7s";
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2E3606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 14:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B2E3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DfpvQ/7s
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc2ca01c9dso21203755e9.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 06:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258759; x=1797863559; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OC1VyFCDgtGXEOwLHtDGJiVlEcWq9gtLRY8D+yxERuQ=;
        b=DfpvQ/7sGMGXvcUnjppg6LnlOygfwNMF5AVZ4Dq3z3VkSGgl+x1tr2k7b1D34Tmwg9
         NU+6hEbR08RsTfs1hgaShi+orIzUYeQ5Lks+UpE4XRaQGtLwmNG3rwZl4kY0XJlXl8en
         MMAnawSy7l5CT96K+TC7q0b3CLPo+Y/Of3ZE39bX0BIJEDfCmR/42UaMiwCliO9rME8u
         XYFXPejaEuUnJvrQ6is37ZSr2maw9BaATMzsIzpR3ao4iTMgsim4AI/O8CvY/S9cLR2M
         VOQS4/As7m/I+6o6YXsofdIYyq1aRX2EVrQmcz8NL5aqsx1kWiX/ZhYvOhtGivac5DO/
         EmGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258759; x=1797863559;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OC1VyFCDgtGXEOwLHtDGJiVlEcWq9gtLRY8D+yxERuQ=;
        b=eODndzqCyVUqY0k7u0hzFZgniyzfDNA+Q3ArrX9BteNdHBKOgcgRTo9pXcvqY4V6Et
         igoLGcmIVS62drqs2rdlmHI2uxW/dxV6B5dc7mDcAhwobpw9p0YCVXd1ENDRMBOeXz2C
         YL+eemm3brUJe0IJZff2pviapAwJj5QJfWVSseYHE1WucnFMUiNCun25x0iRr/c2J538
         Ekrrrj0VcW3Bs0YO4YfGYbALm0oV46ZM7H5Uk1irQg9/8GwYaZ+yF5z07Nd4gAcjWuud
         8j0gSg7WQ2MmOP2rVfqr2fEeFz+Lq31Ei7oL1xBdoMUUp9Ypks5T0dHkBu5ZHS0d1yKZ
         f0pA==
X-Gm-Message-State: APuU4Z8yuFuVqimNdB8OCKgwqueRsUZuoqGa0VYBKvZyFRxtqjvWrnOc
	KKivWORzy/CNMbWooSZilnHAEeeBasAkREhqWwd01jybClNtp2u6jZG2+2ATC5BXO54/3NT0fzH
	bHh3BERuFt9nVlRShfKu3X/1jlXU+0N6cWAUecPtLuzFdsxrH/YvYxJ71eMt9IBQV4iHjnq094Q
	cHnz2QMMToP2I8NmG+cX39B82E7D6bpwlVgt5nZLwOH6ksEkyHPpS7l/+gUB0=
X-Received: from wmbgx22.prod.google.com ([2002:a05:600c:8596:b0:4bc:38fc:8147])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4f83:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc368962famr104292265e9.16.1797258758561;
 Mon, 14 Dec 2026 06:32:38 -0800 (PST)
Date: Mon, 14 Dec 2026 14:32:37 +0000
In-Reply-To: <sashiko-outbox-268682@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214141447.2096622-1-jpiecuch@google.com> <sashiko-outbox-268682@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214143219.1422831-1-jpiecuch@google.com>
Subject: Re: [PATCH 6.18.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST
 warning under core scheduling
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 14:22, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] sched_ext: put_prev_task_scx() comment cites non-existent
>   do_pick_task_scx()

This was intentional to keep potential future backports touching this
area conflict-free. I can update the comment if needed.
