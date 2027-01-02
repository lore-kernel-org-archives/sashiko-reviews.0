Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856156;
	b=K+mnJz7NgCy3/gMHgGdfew7ZP1NY/DWi57yANg/GODA3kAkX8P84toO41cRqqNUzTcVD
	 3/j/TNOudkqQon4VF4Hq4xU5wttU1WOZ7e946JZcf7nkX4LV6ivuA3R1JhV+rsFtqfihw
	 /Wn2ndH/vCw3cAZSUJ9FAfAy4tjBZPO3aLwsuL7glsPhhOZb5tD10mkqY3O24SLNhdPuL
	 zmmDHv4ijnClmvZxuxGPTslDOUk+OFXcujCNkFSTIqZOhXzb2m/kWN+p6xpPhJIGeAh//
	 FlAHBStS0vICleym54VcYp6vR90OB4h4WIfvGnZnLMCbDSJlCRL65Zusf1b8pohG+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kUxvvbpC7Rmm/tLHiYk2tXYSb3qB/IaJl96yLfako7M=;
	b=rEa9HhomvzqyYhXpzsNSlDfAnva/KPsgrGjN5Ag/QRdUWt+PW5pqAJq+FDXYzDUDLxzV
	 TBuAFYCxrHnIsp3Bfl7MOMn9X0LxTqYA5pAln2p4RJ40+qnQUvVLUet7qQTLi9JwPvwlX
	 n2qklc07Ckh3CX28kcJlZ4cOZsSHF7tB4+kRRrs7vRq4ScEDN6YbXN8YzRLCMe4EyzGOX
	 0O6vVE1hPp/HhE5WtA7jSZxmHbt9u5TxL98OnkWf0RljpWjlLBBQAXpCQP2/NeSxqixg7
	 jeDqTlHn5fRf7PcWF8+NmofdRn7LKcXqvdMahkn4GAbQmU9MWvVfAjPFUN4PNe1eWIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOrlbunr;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC411606A686
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 02:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC411606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOrlbunr
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-926a49d1ac6so16601646d6.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 01 Jan 2027 18:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798856155; x=1799460955; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kUxvvbpC7Rmm/tLHiYk2tXYSb3qB/IaJl96yLfako7M=;
        b=lOrlbunrqulYuKv7CQd6I8B4tDorM1cctMxCVgXxryIttwar4UZAt4/gbEz1b+pRGR
         rLotKgl817dCAabqV/6LEdCFA/ult3YrLsdIOyZ7HpdyHWrW0YKRhN22eDOjSAG6yU9j
         y0GxKK1yi2xa3bmFpful2J1rKl2XIP3r0fQTN5crr4P6lxsb3WQe3UliU0YHqnmuVqOB
         JKD0fEl2ruixl9jdhyenGb+XxgHTlxNJYPSywR6V1RvbsSh6OXp63o392i+phBsfklFz
         +GM49ygGf2kgwwebtIDuq7DojnNafONLHqpYjpSABnbAWYx/ro56ceaitz5lob69sFwH
         3vvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798856155; x=1799460955;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kUxvvbpC7Rmm/tLHiYk2tXYSb3qB/IaJl96yLfako7M=;
        b=lm0jDqqesn8jzEWG/YUntDoMjyt5bwwJ5LJPGoodLVR6T65ri0DKRE6TxNNRzwUlj2
         TLAUF2ISCJkorM3SeGTmqrAVg5/XK1a27+P3xdACtYnV8zykuPzmou78o2B+BRJqCykq
         T9mCkWzTKsG8kBApibSTOQrBYUnd2q4/bA0zc54aTLayR76aecwyQVQXzzFSa23OJVCN
         8wZswGdn8OcBVGjWwnn8VbMkAd5HSYxAX/A3XpDL6Mwkp1P+LLhJ0h8KA+xQycGHwpXk
         tOX4ah3TKGPhy3H4aqOC8HqS2TvqOpqtRBK0vtMwi3CqvJoV3QcnR9j1WUsX5GLGHmBD
         qx5g==
X-Gm-Message-State: AB4q+uG++V551WzaYDPr1kD9TvXiHon6lNLLqba4IxKjjuUdCV7IQI10
	WgkgyQQ+5Y4odHA0+ingIELXmIJ7pAwlnP5SD6qw9t2D/J+2QxpzAuOq4t9I2LPyWUM=
X-Gm-Gg: AZFdTZeQT+dbvdeQh7QGOK6Cf6o8Az2qOFq3rGIsfFOzdM+VGTgz+85fW0OgRF4GNaj
	5OqL7DLq9FlXCiWnJo78h4EHpUg+kqMKGHRqYZhTS5/ZJyU2PPVbLhUbwQeKKK4MqbNzu22Kg8z
	Vn01C+Y6KUO+AZk1Ssw5lo+juY+WVEOOhswkgTlMoLR36f1/G9RzA1LRBye3L7pQBvnTE6DqRj5
	PwGrKTeXXrxUEeSXCCftgMkFMohestMKyWmuzSMAtXNJzq/ISVXmUJnbDWvyW+WohM9448rlk+G
	1/Y5yTztc47fZvnY2FfUcr4rQLGG0vICuM/QlPMR/Yqqm5T+XQxp2iBe6Biu0v00bMz2zUPDB9X
	dRKt1jpGB02lQzz1Pn4cNBTCZ7Os7TZIYuI9mitS1d15s8vstkyDhbUPU3mN2NKvJcFrPufQiqq
	qq0JgPbFh83YAjEsOSY+hcNC3fRYxAv6MDbgeEswSSpG+HfHLtY/5/CmFgprBY/98pSp4e+Offr
	6O4MpHvnKWmC2OO1iyY2rwLqld2daeZAv1zhvWhG02uMdaNNop3pAkIA9yUojGgLieJb8dF2ffK
	WbGfuBY9rIrQ/LUjivtf1gxarGtsV7wGbh8odOAaS3Y=
X-Received: by 2002:a05:6214:1bca:b0:926:a73b:e885 with SMTP id 6a1803df08f44-926a73becc8mr158869186d6.48.1798856154620;
        Fri, 01 Jan 2027 18:15:54 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm285001246d6.1.2027.01.01.18.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 18:15:54 -0800 (PST)
Message-ID: <6b385dda.b315ee9e.286b9a.3065@mx.google.com>
Date: Fri, 01 Jan 2027 21:15:40 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] ALSA: docs: Fix the resolution formula for snd-aloop utimers
In-Reply-To: <sashiko-outbox-295131@kernel.org>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com> <20270101205639-aloop-period-9a6685ce811f-1@mail.gmail.com> <sashiko-outbox-295131@kernel.org>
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

> Does this formula match runtime->timer_resolution on 32-bit kernels?

Not always. I ran the arithmetic of snd_pcm_timer_resolution_change() with
32-bit and 64-bit longs (a calculation, not a test on a 32-bit kernel),
for periods of 16 to 8192 frames:

- 64-bit: the same as the formula at every rate I tried.
- 32-bit: the same at 8, 16, 32, 48, 96 and 192 kHz. At 11.025 kHz and
  its multiples up to 176.4 kHz many periods come out too low, by up to
  127 ns. 512 frames at 44100 Hz give 11609976, as you say.

> Should this note the 32-bit divergence, or should
> snd_pcm_timer_resolution_change() be changed to 64-bit arithmetic?

I would change the arithmetic. The low value is a rounding error in the
kernel, and user space should not have to reproduce it.

It matters for patch 2 as well. For a few odd periods, such as the one
below, the 32-bit value falls into the microsecond below the true period
time. A program on a 32-bit kernel that passes exactly that value works
today, and patch 2 would refuse its period:

  3565 frames at 44100 Hz: 80838992 ns on 32-bit, 80839002 ns exact

With 64-bit arithmetic both sides agree and that case is gone.

Takashi, Jaroslav, unless you prefer otherwise I will put a patch for
snd_pcm_timer_resolution_change() in front of these two in a v2, and wait
for your comments on the rest before I send it.

Chase
