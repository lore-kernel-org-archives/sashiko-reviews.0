Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711424;
	b=BxzBEqIQ18rsZ8qiD0QKFBpeIFeKkc2RTnVew9Jj6nx3ehfB736UYAQe5XNoG/A9ko54
	 eDjUAM/71rsp+mo2XZ5JXOJ4atNauHZ10TLm7AotDdFq2EcBY5+LQ9SD07lCx1Rw3+h2W
	 nNEywtWSsxz7ggVdSlcTI3mn+FP6o4/QROCHaoCltv6VtEMTbmEASVqwyXRpdc7t/ICla
	 8S2HZ3aMC04qBXHRPX7E+1F7PZ8NRU3giTHKWSdnhT2YBrypME2oT8YyO7vY8kWhqZDd5
	 +5GMpCcm+sxBd3ki5zKGLrCPNnAuVowPyYe/SVs/7UBt8tusHYYhDz9JN3VtKD3/X5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
	b=kUlkodNaDHInfPTNV831UKDgjbvQGLGfA6HC09yy0Q8FZoAgjSQMWTkOP403Oah3bpds
	 xPC24me9sJ4/6gMzzYH6WNBqRM1JLrzj/JAQIbEVImP18jAwk04S5EAzNIJlpG45QHbuY
	 y+i+iVYR/40lnnCAaPeFZDCu6/0FyXhVm2KEgLCk5Iogu8vwc56wDbzJC8n+bdvVLHUN7
	 RsbtJ/yRuHCClTPmTBXtVihFciXlJuMjxBfcoH4TVj8Og73dnsHtd8D0cge9q23gSjhQT
	 dDs1A0GjD/R5EDfeB+bNoocQwfyOSKd1T2dJGKiQePwKBdaOU2pZGlyHSsmdO3XL1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PDBXHSdy;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A4E606A334
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 20:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A4E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PDBXHSdy
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5235be7be9so431468566b.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 12:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711422; x=1798316222; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
        b=PDBXHSdy3n8ztvBLd/EkjNs2zRWdbDUKJd7dkkcXTuF/r90DlW+/kuP1UYg+b8MSfY
         OBqY8nnIcyoRmc/HiS2FMYEUqFs1RlD1w2EldZRwjICWlksAEjLAHBwJ8FQOf0OTwhtW
         a2m1i38aN9ktKpa7xSZgy71eg9U8vrLalEl0lZXiCufJJiIm9xZpj2ofuk4YGQIzjE+G
         iIky9nya8tUcWNjXSbkfws68wPhPDr3pRwjUh2F7Pk+3ylKPuyTaWvvmBZy6jws8VapZ
         J3yyrNNEASR5pmn37CShyA3UtZSuCi964XgkxC3SodWlrQ+CjNPvpeG0VipxiX14ksS1
         vuWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711422; x=1798316222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
        b=gQrJl1UfuJ0GGilaIB8zKUg3BYLENnZqH0w/2F/TunayXMsZfV8h2EONSgl96zm2ly
         M8N3ELVoCyg4t8b8Ri0yt6W6G21hLXtXnlguydFGGt0dRyrZ4vmj7NGGsAvGiy0IF0VN
         tyjTnOaPz4yt1jrON93XmK+YhzJIqVxJwR+faGuUuAMVZOrdqRc2GEc5cpHp403h8//0
         eeHErbHu8xIFLnR1gs4C3Fr/mFMqPKo/A55frKcySH87Cw3xI6Wh6WGG/WPcCVI9ezHL
         ugiy6HnJoUYYdWrSWIS9Z0nhc6Ndrk6BtKX21vF613xzg2VODsI1pbavMUFFeiKYsTIh
         ymWA==
X-Forwarded-Encrypted: i=1; AL+hErEEOS11XS1c6jDCt8P16HQ4d79ugjPytmLTtmiBRdxXaowSm/eMjVX9FZRAuFM/LSOmnzQXxuO/GPy9vfMmz5I=@lists.linux.dev
X-Gm-Message-State: AB4q+uG67vY/gEq+8igs+5cmZYEpydH+Pefe9WdctC0ZfQVjlzujRxyV
	YVwTar1nG8Z6mGEJddEjX8UyZjpO+XP0YEs9LU+8FYp4qr4FsZ5XZuc8+HtkpRZ5fA==
X-Gm-Gg: AZFdTZfPgDl1e3SxznRa5CAgHu08Ft+EPEsSWbj7HLujoI2c1Yv7Y2XZaFWKJ1DngKR
	PrPLyetbNCUj9jWFZ7bgymmuf9KD1vxuzdKL/8VvPboo/Hw21NaeXPLhZDt8i9On3hEH+J7ONLJ
	kNxDMn0Wfrd/T1xEykfihPB0rWmUs/aC2BIZk6ey0Fxx7Iyz+XdBpIy2Bn4g4MFEeajLPCCzA48
	U3rJHKpW44nyq74DoXPfPG54Ij/PkiQNit6rSTa4bFHoWIxrj5BSS5+J2XfUUmMZEkBsLnbg5nY
	CcsTmeQSPp4QitAH62T7TLoEkx+CT8oGi1NtGcMoPW1RC1e/Nl5vBdUPIwImS8YbwFnPIW2734O
	AD7gxzMLJ/xzc8B3Fdn5JaO9KaoNya7Xye5jZzfOVgbBhNgLv5tIO/hJKLAp7pRgDEKS/bVoQFV
	L3N3s58o/CPZGtYDI0MK5/uHFDx3kXuc4+gM8Z5/or53/PCBfbEAnubUWrTmABW9o2VUGPN1kn2
	w2TITkdqoqqC/qSa4VocjHBbdB0a0cku0RhkifphaTM05wqzqM6FH1OFaXkEr9bW9bR5OMpEmR6
	133rsfYPIdzx4xkzMYnjpkeCxOjcjyeXJpHeRiypck5ue6kYydE8xm2cDXbN4z1hz8Cy8HdzY1S
	XbzxMWo2Z8OrwYoDq+YNths4egFvQmvLVSdGsVOzBYRKk9n0h48FkxMc08GjHfbW1SZQOmVWfdL
	scq0eMIK9c0wWZNhVTgzyoYNm8y3BLHLMI7qwQfDjexG5Fq8qNi7Xj3n4C68o/11bnpwJi1oGpd
	PC5nSHULbCr8yatqqp0bdRR6p1HQhKPYdp6nw/G+Z4RUZ5QzPMhP/8ZKtqOnBj8tGvmi5jaL8uF
	a12AZtlBG0lrxY+P0aLbRYG+6pygkklVeQ==
X-Received: by 2002:a17:907:1610:b0:c52:bd88:642d with SMTP id a640c23a62f3a-c599c6e3f3fmr140773166b.22.1797711421955;
        Sat, 19 Dec 2026 12:17:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Sat, 19 Dec 2026 21:16:58 +0100
Message-ID: <20261219201701.1672758-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

When a netvsc sub channel fails to open, for example when its order-8
ring buffer allocation fails in a guest with fragmented memory,
rndis_set_subchannel() treats it as open and the next MTU change, down
or channel change hangs in netvsc_wait_until_empty() with RTNL held.
WSL 2 users hit this when the host changes the MTU of the guest NIC
(https://github.com/microsoft/WSL/issues/41622).

Patch 3 records which sub channels opened and falls back to one queue
otherwise. Patch 1 makes the channel count, the NAPIs added for it and
the XDP program references held for it agree wherever the count is
lowered, which the fallback relies on. Patch 2 keeps the RSS key across
an attach with one channel; the fallback, which keeps the channel
maximum for ethtool -L, is a second way to that state.

Tested on WSL 2's own NIC, with the patched driver loaded as a module
on the 6.18.58.1 WSL kernel (16 channels), 3 runs per case. With
fail_page_alloc making 6 or all 15 sub channels fail to open, the device
ends up with one queue and an RSS table without entries for missing
rings, and ethtool -L raises it to 16 and lowers it to 1 again. After
ethtool -L combined 1 and back to 16, the host gets netvsc_hash_key. An
XDP program attached while sub channel setup is pending is freed after
an MTU change or after the fallback.

v3:
- netvsc_detach() drops to one channel when open_chn is below num_chn,
  not only when cancel_work_sync() returned true; it returns false when
  subchan_work was running and failed rtnl_trylock() (Aditya Garg).
- netvsc_drop_channels() also puts the XDP program references of the
  channels it drops, which a program attached while subchan_work was
  pending leaked on every path that lowers the count (Aditya Garg).
- netvsc_drop_channels() lowers num_chn before it deletes the NAPIs and
  waits for one RCU grace period for all of them instead of one per
  NAPI (Sashiko).
- New patch 2: keep the RSS key across an attach with one channel
  (Sashiko: all-zero RSS key after the one-channel fallback).
- Comments that repeated the commit messages are shortened.
- Rebased onto net 8873630a6911.

v2:
- New patch 1: delete the NAPIs of the channels that a lower channel
  count drops, and fill the indirection table once the count is final
  (Sashiko: NAPIs above the granted count never deleted).
- Record which sub channels opened in netvsc_sc_open() instead of reading
  the vmbus channel state (Sashiko: use-after-free in
  rndis_subchannel_opened(), false match on the primary channel).
- When a sub channel opened, set the device up again with one channel,
  which closes the sub channels that opened, keeps the host's channel
  maximum for ethtool -L and gives an indirection table for one queue
  (Sashiko: ethtool -L cannot raise the count, stale indirection table,
  opened sub channels left open).
- Set the real queue counts to 1 whenever the device ends up with one
  channel.
- Rebased onto net 3e1ea6f1406f.

v2: https://lore.kernel.org/all/20261218155018.993217-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/netdev/20261114220358.5429-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  hv_netvsc: delete the NAPIs of the channels a lower count drops
  hv_netvsc: keep the RSS key across an attach with one channel
  hv_netvsc: fall back to one queue when a sub channel fails to open

 drivers/net/hyperv/hyperv_net.h   |  6 ++
 drivers/net/hyperv/netvsc.c       | 69 ++++++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   | 94 ++++++++++++++++++++++++++++---
 drivers/net/hyperv/rndis_filter.c | 54 ++++++++++++++----
 4 files changed, 188 insertions(+), 35 deletions(-)


base-commit: 8873630a6911df9962469a69b7f36a73fb1a27fa
-- 
2.53.0

