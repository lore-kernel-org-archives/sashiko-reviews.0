Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890604;
	b=Ql2S8G6cZHC+8NNn+CFN5cGEjjk5Yryj1kqkBoan3OkjIvYIl7kuR6a+JPOPrkTYWyNu
	 BB7boSOB1UXXSlqhhDzgvP1NtgCtJSEDXySiIwJPPVxB6cOlzsrFRKvqsTWef81oHV/6f
	 NK4IWYTqFbygAX8VlKDYn4KzhO4Fg5tsFPA2QHwFKtpdDZamhjyBKMR+HxUa9twxfSIRK
	 WNY6CB6FpsS06O3ssqOMix0GoQZlNdS/F4nSQxsRMvtx/X5Lh8rLB3Bv47Ypkq+39OzUX
	 Mybvf9hVByQfZ0+K1IWx7fyne+C5zsrVmF2ETCe2LncYJnDfPSbB/Sejv5eDRk/JpqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Cc:
	 In-Reply-To:References;
	bh=NozbUy2J3Q9ZdUtomiBPs0mAyccCEl9DfHZjyeghYq4=;
	b=ZsP4pgfUI1cx768Xmwy+bj2KE2Z+5m3MLNAoTCeIXfKIK9IQhDZVmue963OZ4exhLxEt
	 Vh+tm2H8bu24AhfRECzKM0VI3aT88BJO62CVCK8ScPFZA0BE4CMdHRvSh3NHPKd1GFt++
	 Mj5850Q+/oew9I3g28N/MEr76nZcie7mEr73fUUxB8MT3JDZV6xNqM4yLt359SDQBV5cX
	 tHG+YLTBEdUO8hxNYjP9+xoFej0T06tNq6J2cW3LQ9qcKkzjdY4VHAQB+tUMOIwVuifxu
	 ofAmIdta2+WM6s7zHOaXs3esEa0H15xRMGzNyXviGKuulJONh2tt7Qq7dWRcavpNgcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IemeogYo;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52ADB606A334
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 08:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52ADB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IemeogYo
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5545be0390so277358466b.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 00:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890603; x=1797495403; darn=lists.linux.dev;
        h=references:in-reply-to:cc:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NozbUy2J3Q9ZdUtomiBPs0mAyccCEl9DfHZjyeghYq4=;
        b=IemeogYoX0Mthw7bPOXkA3pRYQoFjiQkeHd0MTXsTYqaWGcblRh9tr5JnEbgravoIa
         Nj//J+9vOySxaSpp40IBlzEwNxgDGmibSmBCGlfdfNfJ+pyt5ahOSKxNQLI/bm0MJzh+
         61kM7HUena4leM0SrYy2Jw7GcaKpnt3L/2WkoqDVk+Ojs7BzkVVWfDC/djC2AxaGB7Bj
         xQslD+druvJ7zKQskfRA/PcTCwImuo72KG0o78KWCVP70SajTQMSVXPNmSM+CbWl+tpY
         wadoEtvkK5o8ssH2uBr4l7XoiRug15VFUNVasyD+F5Lx7dwmif3c/o2zhxctyzg33W11
         RX7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890603; x=1797495403;
        h=references:in-reply-to:cc:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NozbUy2J3Q9ZdUtomiBPs0mAyccCEl9DfHZjyeghYq4=;
        b=rsXj6wDk3GeRvBVrjX/DVYDX6s4Zo4jmNgR7y7Bm0T2bzE6ziGmLTdOdmd0X4ID0dI
         etuR9BvNtS4M6AGzMTlZqbTcxU/WbB49G0mW+baEz+EjPG3l5CyWaLrG/K1Eky173/YF
         e3I/WjbJ8TjbjhDV6qUKnLxp4OKfz8msO2rdxPv5cdVf83SCR0oaKVMv7BFYky5C+tNJ
         0yamGyYMznJ5Ccrur9POVXC4QdYAy0SZzEavE/xbcCP/APixWVu+Jflsz2xiI2x2Gbr6
         3r6NI8g6ISrScEKSz69882qPlKsAm9H4SlcTiPPlnQW4UcQC9uQl4HWOxvCraloRxJpa
         cFuQ==
X-Gm-Message-State: AB4q+uHQloKt4WP3Wj3Rg27mG4Kdm5fO5ioYTlLpqueYeCVF8d1jXqqW
	hsjUX0Exi9ekU1TNk+OpmiFAhrJr9YYvByKHqGIZZSs3KmGXCWxDaE2ovaW1orW+lBoalA==
X-Gm-Gg: AZFdTZemNWGktV3qUKFqZcG9RMMUqhRrUCtx3PG4NXn3vnIptgH0uJocCLyNKa9KHOd
	Duz7sriwF9bvevOaUfxhsvUL6IfG2TFjgG1lMR1otn6oog2gcWBb1qbPnKiIDvsKnzyMWu8ek+n
	Owo26RV1s+kAJQ/SfAhfmOYA20n69B00txs3uIn8zJw2MhJzvfmnn1n/axs2H9on3e5eoUGlLlI
	jXn8z5ietqcvBoij3Z8EKSK3QoR+jcaSIO3SDGNhtrVj3T6RU095aG4V7LDZ/i2QAWFZZFzSRFt
	cROQy2zhDv3sr3FXjR2A24w421OJniqKxnoR8HPPxpXHJAP1QQYj0JklR2SPh4VmccYUgPf2pbm
	W0+4/Ba9R6ZfNNcFwaWX9TWlzn8WKSHa1SPBl9W0ix+wMxKAFt+g7e5QDITfvb242n8PBy+Mub0
	HrVjTbUYfdJJN/GDMDOqPftdpIWYwUA2Ut2T1AFe4LIPJMDhVd0Di7UiPVElZmjD3BUlbXCYOKs
	xjcjqUa9gPoT1eLVaWfwXGUPUOSvuJgcjAV1EWkqh+1XuQBmIcCIjqXJG+K4Fwd2jayf3gvpg/h
	jgMm6bik2j5Yf2wfwLkLdQ==
X-Received: by 2002:a17:907:2d93:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c5595e00377mr384981666b.0.1796890602329;
        Thu, 10 Dec 2026 00:16:42 -0800 (PST)
Received: from gmail.com ([79.137.174.228])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf823dsm163344666b.37.2026.12.10.00.16.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:16:41 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH net v3] iavf: restore queues after failed VF reset
Date: Thu, 10 Dec 2026 11:16:29 +0300
Message-ID: <179689058943.98344.13727634075299325072.iavf-reply@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <sashiko-outbox-258904@kernel.org>
References: <179673965847.30703.2970703696432316538.iavf-v3@gmail.com> <sashiko-outbox-258904@kernel.org>

Thank you for the review. v4 addresses the three findings.

1. iavf_request_traffic_irqs() now binds each used vector's NAPI to its
   IRQ after request_irq() succeeds. Partial unwind still detaches
   NAPI before free_irq(). A successful retry or close/open restores
   the IRQ affinity notifier.

2. The finish-config worker records a two-second deadline after a
   failed automatic queue start. Both it and the DOWN watchdog check
   that deadline under the netdev lock. Statistics can still wake the
   watchdog and run AQ work. Those wakeups cannot start another queue
   recovery attempt before the deadline. Recovery keeps retrying after
   the deadline, so a persistent failure can still cause periodic work
   under RTNL. The deadline applies to automatic queue starts.

3. If a local ADD send fails, iavf_add_ether_addrs() restores both the
   per-filter ADD marker and the AQ ADD flag for eligible entries
   from that batch. This covers the single-batch and final-batch cases
   where the flag had been cleared. It skips pending deletes and
   primary-address changes that ndo_set_mac rolls back.

The v3 resource and extended-capability gates remain in place.
Recovery still preserves pending additions and deletes without
replaying acknowledged filters.

All 104 upstream source-extracted ASan/UBSan cases and 34 Ubuntu
backport cases passed with userspace stubs. The iavf-only allmodconfig
and allyesconfig builds passed with GCC 13.4, W=1 and -Werror for the
changed C files. On hardware, the Ubuntu backport recovered carrier
and IPv6 after a one-shot post-reset Admin Queue initialization failure
with IFF_UP preserved. The baseline had no carrier throughout the
30-second observation. Ordinary ring-resize resets passed on both.
This A/B exercised the original failure. The IRQ and MAC send
failures were tested with stubs. The native v4 kernel was neither
fully relinked nor booted.

https://github.com/alopintsev/iavf-recovery/tree/main/patches/v4
https://github.com/alopintsev/iavf-recovery/blob/main/docs/validation-v4.md

Developed with AI assistance (Codex).

Alexander
