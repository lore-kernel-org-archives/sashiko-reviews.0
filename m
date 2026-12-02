Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245957;
	b=NlL56HKO0C1ectTcerVwml+M+07zk0AN0f5c1YxEchvLATlWi9gLsTh/iOorc2bsxBEC
	 uQgqenLfHyf90+8ssZgju08w/QpkZQtVCVjT/oExCLuCNJcUzQ/qF2vAlKTQ8Oo4HIIUn
	 6k6v3FJLGqIvcIovg3x6Z68kK3f09Vg2b14V+kr0MS2qymrhS0tRCg6znvcOzVMT5cO3v
	 +zlozZH71c/7wogZbp6R5GPWkDP/LIg9OACgKlOxVLFaj8rgoAEnQ+K4wCeqznz7Uh8lh
	 GSOjecIRqGckigTjS+BGduD+PrjZjhUvrXtoCQiNSCHDAD5un4I8NIi96fUzcMajsTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
	b=qJcrGzkHfg5PNDVzMcR1kXQBDili79N/d5nzpQfRrwcCMwyKagSaQl1V6LoEHRIVdm1c
	 4+s4ZwgX+N0JcTgK0TrI6R3wMGFT9hSe/vjHtRtQOFz7cM0Hxh+ULiJZgn5pzVvyp8oZ+
	 jCUsJiwtk41VGOqT2hzS6CkXwT9MTeYVzpmCB7knb0YKRZ/OZlPNE8PzL05iLmk14oPCx
	 k3P5O/bnlIRHKC5BZekaIj4xk3sz4GlgA69jJ+JjMM5AXqlKtLJhu6pTjo13a+eLfned6
	 CbKBH5LcuK2Ofd7hBQg5Qj0Jz0OPfpFx0+KSLWEx8Jr86HceEy7dJ84iT8L8m+8MjEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JK22W7dK;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED12B606A32C
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 21:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED12B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JK22W7dK
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso14210f8f.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 13:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245955; x=1796850755; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
        b=JK22W7dKeOWLPnIrInKxcjGwGqMEebtUWE+4zNA68j2zRkK6ONhvnT6aKB6+97dM3O
         vQe4AShmqk8r+EXu+2hR7wOeEFTbTByA4kwILN3hFH4tj93RgJmJqMyVTEoUWrERENT5
         OH4W+MOzJEj/KBWE77vReKoRgtmssaHC6p6vMsweDKJDVscKqatWzFP1JV5ajumIur0B
         gjhqN0ikvFD8Psoijwe4HAMQRfJbVgzUF7TV+wo55NvFUSv5XPDP+c3jYmuT0DoI+JPe
         AJzQZ5t94J3QufesyUmQvyWwe6qJpWMYI1FWavlQXQkWinZBBpE3biVZh6Fv8WNlpS64
         Oxog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245955; x=1796850755;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
        b=oZjKJOgzAWPo6JQW2mu7p0CT9jEY0Wn6NPtx4kQ356/75SORYVIVsswu4GC5LLYIH9
         FfKEzPzuOYO+TP/+vuY2MMzoIgoustRN8ziMPYC9EP1XbPJOlzXgiqAOL7NFH4OzamrO
         M8a6HhYB41z7MBf+U8AI4j33K+u0N3u9fi25uuF8SalIditTA8d66WcfT+d9isz1xWji
         I3XcTeZHH7MEtF74iZm6J2UpaH7NG1JiiGPlbX19SXd0gKDKH7zdWKjzmZwplhmvdyAI
         Z797ljUkmsXbelj8+NpkMxcZJyQm8ukA3e/ejg3rU8wgyl212vU+B+Fc19dL3NtuXh1p
         c1fQ==
X-Forwarded-Encrypted: i=1; AL+hErErKa0cNgpsNWOfEJ1SrLXPEAuH2/BrRhkqx4nwu1ShfqgNO/pc3QFxiR84h3otfQLb/2swlgmCstVoTNT7xgM=@lists.linux.dev
X-Gm-Message-State: APuU4Z9LjwMnQZqWXMyjqcZTdYpXO70EFhZSCC6PiVfs5KQwXCVEP6Ej
	9+FIkWTPOo0v8dw3km6NRs+N9Ph8tS1zupJ9KnciUKgGQ59fUGfjd03C
X-Gm-Gg: AZFdTZftd/3zFZeIguLCsByy31r4znSghJXsoQtNaLBU5y/AHu2RGKWqntDnug1B2Un
	jpbzh5vZEs6LX9ltEcGiCv5sFMsvMjXPX2Vi1XvZ4rb2NMaWv7qE00sgu0838uxLkvfB+9HrWvn
	FlwTJbzENUzLx3yujMTQeZ80+xu8d8xM7+K7N+dLrta+XjhbVPvy8rLMtoVFK5g8rsBt8jfp0XR
	LHnl9FMp/oMoeWldXu+FxBfP/7+10DPBVy3qygRvhRLcu2FR+icVwxHQq5spgJbmkXg2zPxfZdW
	umEUupXoKPDn08sIHXsEZW6unTO8+bU6E56G8kXYbSfxlkjzNpVDHQNmbXSx028gRSj7yUiHJ5Z
	NkwsujvqY+hZIQ9e8u7Jkr0seJHF6oob4VTuQui7/FA1K7i/F/hHb/CfJrWTj62noehVgjpbo5D
	9R1kiKA0FbhMhYBJQHhXTHaXCRcKUFVP/wcWgkJmoZA00Y3zfaxVocS6oXYfUpSZjNUzcjJrh78
	IxQsGNxrG6CNgddmfnFjxVNNe0SO1Z+sWvhFNofb2ziV9ahpCZHtdA8cvyR5RsHtKbPFh74MAuE
	a/W8kOeJPsqjKYcbZTV5+VjMMqbD9PcCzF6Or3ILwRfhJYzovaInkNoV4Y+CanAmth5DLJO9SLq
	ybon+lCDF+waw7opG7ZvF+sZd1g40Sz63vt36BdWdE3wz9UlWqbCoH71Nvt5n4g7YgqopAo9/tD
	Lz8Ioa/KomRKQO
X-Received: by 2002:a05:600c:638f:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bb8881a2bbmr766483795e9.17.1796245955200;
        Wed, 02 Dec 2026 13:12:35 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:34 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pierre-Hugues Husson <phh@phh.me>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH 0/3] drm/panel: ilitek-ili9881c: Add the GPD XD panel
Date: Wed,  2 Dec 2026 22:12:30 +0100
Message-ID: <20261202211233.3024959-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The GPD XD is an RK3288 handheld from 2015 with a 5.0" 720x1280 MIPI
DSI panel driven by an ILI9881C. This series adds the gpd vendor
prefix, the panel compatible to the ilitek,ili9881c binding, and the
panel entry to the driver.

The initialization sequence and the timings are the ones of the stock
Android firmware's device tree. Pierre-Hugues Husson first used this
sequence in his RK3288 tree; he is co-author of patch 3.

The board device tree is not upstream yet; it will follow in its own
series. On RK3288 the panel needs "drm/bridge: dw-mipi-dsi: let the
glue compute the hcomponent lbcc" (v2, under review):
https://lore.kernel.org/all/20261101143031.880389-1-romain.tisserand@gmail.com/
Without it the DSI line timing is too short in non-burst mode and the
picture breaks up. That is not a build dependency.

Testing: dt_binding_check for both bindings; W=1 builds for arm
(multi_v7, =y and =m) and arm64 (defconfig, =m), no warnings. Tested
live on the GPD XD on 6.18.60 with the same entry backported and the
lbcc v2 patch above: the panel initializes, runs at the 448 Mbps lane
rate the Rockchip glue picks, shows a clean and stable picture in the
UI, and comes back after suspend to RAM. Burst mode was tried again on
the same kernel and gives a striped picture, so the entry stays
non-burst.

Tool disclosure: this series was prepared with Claude Opus 5.5
(Anthropic) as a coding assistant, in an interactive session where I
asked it to prepare the panel for upstream. It regenerated the
initialization table from the stock device tree with a script and
checked it against the table running on the device, and drafted the
patches and the messages. I reviewed and understand them, and tested
them on the GPD XD as described above.

Romain TISSERAND (3):
  dt-bindings: vendor-prefixes: Add Shenzhen GPD Technology
  dt-bindings: display: panel: ilitek,ili9881c: Add GPD XD panel
  drm/panel: ilitek-ili9881c: Add GPD XD panel

 .../display/panel/ilitek,ili9881c.yaml        |   1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 216 ++++++++++++++++++
 3 files changed, 219 insertions(+)


base-commit: d7248c50b2b09f2680071b0b6d02ce9c2a569f5f
-- 
2.43.0

