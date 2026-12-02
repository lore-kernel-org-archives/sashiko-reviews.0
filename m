Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245961;
	b=c0lgf4wQ1Qs4TZwYxHtP8yIUDJkHEA7zBjtF3vYLwlkNF8vSdrOq/cVNAGgwElukeQUg
	 67vqoRJsVb1zke0bCl1TIYqev1I9CCwKXUZBdn88+KMTPgTizl6FcW9YSe4QPmQIXepY1
	 MhOsdZwHqUSxZ5oEEU7BHu9H0VI5IUY0LIEdWoNZm1tc08sZgkVdqngulP8xVV2aA4saB
	 9I+FdpE5wQZzRRs2+Az+qiXXq0TcYq/OkwAn4Uu6V69egoHi8bZpMXoOHVq2FZvVRM4pV
	 2p74fkuOK4JecDuSQQ2sCtmQu94l+wgiEPlMbbE+El8Zz6kDLD5SPXfiy16lGr0fT+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qKxfIyhAu0+IMHDRpXmpy88n1U79FIJeVxGpD1+ucO0=;
	b=2bdsCzLYorll772WeOKbMYSFJrDJ4OenkSEFd7SUv6Z0Eh67pCCNvH4bfgEr+8K63QB9
	 6xP29GCQ8jk1ry9phFI3OxFzeyYDHxe6i2neSHb/kWEhSzT0AxJyR0q9RNMvzJCDixhp1
	 /OHxvrC1zP0bbe/djjIP7VADK5gWK7CJ826HI7JiprkGO5290rb0cBYqr0nNM+vOUXQRb
	 NT+eZfz9wtzj1DvUoqwovynnfzSttbBhgBXtIbUq13qTnhJzJsVbeRZTH2HAXpaYpKNej
	 +cj0CSKFLLdDOz2XSXLJNDxAmGWajsuxIhDvG9j2BxAOTxBaXydxdzcr44s6PwfuT4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9Th0qM8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA84A606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 21:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA84A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9Th0qM8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so95534715e9.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 13:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245958; x=1796850758; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qKxfIyhAu0+IMHDRpXmpy88n1U79FIJeVxGpD1+ucO0=;
        b=y9Th0qM8cDPafhK5JxYy1XCENlpEPiSnHWH56+0QsNyySFyWpeOcR0KvKJuIzfb0yI
         Lf+z+rQe8HlDVj8O1Yn4HCTw92zXQo+3mJxPsznvhaF4ICxkit00Ej2nYscqmzYMA4Vg
         N5f58AY+zx3mGSYfs21YXkrMyVdoaSk6EqKmYZbUFfYMxk873cJucR8GubTR/t6kclI2
         GFVXk2jSXt+twwmyk+3vPOjgszfvX4BBGz8+zYKsjCr9pWlo9U2TH/APlHz7z5raQV9G
         rvPzf8nLu+6x9ur4QQIq4ceJHt+LUuSjqKc5/6S2Uj7QVDWFTXg9twaW3FjOC1m80/5u
         9VqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245958; x=1796850758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qKxfIyhAu0+IMHDRpXmpy88n1U79FIJeVxGpD1+ucO0=;
        b=oCLC7HQXSDM12agpl8sOb5fF8izrNDCW2NxUHiOViCbC6GTszUCLyLR0+3gKQAviL6
         jlarE/M0nwze3kbC+Osl1xUUXRWq2GeYQ0GWnYw9sGKtelko1fNvqEJ5BHBVyZ8mMSqC
         Tp6VmWEbr7zyOT+vinGouitwNqgh61xWAMTo9ChL0surjNee563l9DFDXpn9tjZKcDDi
         Db3EVQFaxrBlfOPATpj5WzFIBOKRR+GzcPg5Sh9Pjdi0ZUfZO2kNfStJqDWLbesDvp+M
         sWeF9zeMTgmJU9Ip6l0+2Q3uwGYVIQiGCcJ7VFaTOLtbsxfkhf1jh5fPirbqgDVDdXIc
         z6Sw==
X-Forwarded-Encrypted: i=1; AL+hErH3pGoCQlxzcA7nKuaaoKNAgZhKi9pwBJekiNoQxbbXdiUpDkdcJdLZYvHNnt+k0irrJWb4Ay8jIyaWmqlW/28=@lists.linux.dev
X-Gm-Message-State: APuU4Z86Ro4YRWsoBJGUy3I32WG7ouhgeYwO9hojUfTUJLpwaMP7IDEd
	8EeqkL5wBXe9THt/t9LHjVSTnLfX12YUZZsAgcWXATju3c8tNjq4zr9S
X-Gm-Gg: AZFdTZc6DStH/KaLzlAooT2CbtCVgyfJ98d9HISu0SI0FJtlxEUlwXy1nhMP7UushHl
	cQGyVb8GbYHyCvYucaq4q/iaeVml6jeCSxR1orkafV2THiP9vlugaIkK3hjPHcXP1IJX7ICznt9
	PSZQab61bgbwmZCdoH5ZhDpElXmBticB1X6ntnlWrW5XhGWQfTe6+LV9SIwP0GhGShLQGN/reRt
	ICwXdozKBxmm84kx4MguEjSWUwAERbJOc9SlAUFUvIQUkYpsZ1weEjIv0FBbFvQi2xrwp5jN2ZT
	rteOCTmkpMOI4hDsRy0k+AWnWDe3S8QxkuMPx7gEhJJQNPBj1uuj1oSqv/IUPqsqEPlVvh8A7YQ
	5RmqQRIBIBSddIOkBKocaIIWh0s92Rp8yfmKFBJGniMibRXp6HZbMFQqbk8fgh04JxSY/SiZeHU
	uhfTL61vk2S1nGcFHGJcj67k1/AMuH9dFBCS4BNOR1ytLNsp4XHFKLtVTwUUyiaoEFdSDpmvln5
	le/qt4b+sd7Q6Hb3UWu7kj2FcJb8MWYlosf7bdZKy2Y/8m+jRduSGKYOB8+5zZhSFKRlKa4AFFR
	lXgoPGFmqjDv36ANIE40ORoEVLJOJYNrMSf+HJQrqdNXUYIpgg0y2NP70tVaRlOu1FBg99pe727
	18KwPdLCw3kmO7ECIjZ8nGpVi4zXFR1esbET/cV/TioHTEraJGFAphuFX9pKJdn+dChoy0r1WM5
	eakQv4mX7pA5M6
X-Received: by 2002:a05:600c:638f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bb8892692dmr760030235e9.22.1796245958211;
        Wed, 02 Dec 2026 13:12:38 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:37 -0800 (PST)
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
Subject: [PATCH 3/3] drm/panel: ilitek-ili9881c: Add GPD XD panel
Date: Wed,  2 Dec 2026 22:12:33 +0100
Message-ID: <20261202211233.3024959-4-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202211233.3024959-1-romain.tisserand@gmail.com>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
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

Add the 5.0" 720x1280 panel of the GPD XD (RK3288 handheld), an ILI9881C
on 4 DSI lanes.

The initialization sequence and the timings are the ones of the stock
Android firmware (screen-on-cmds and display-timings in its device tree:
60 MHz, horizontal front porch/sync/back porch 10/13/4, vertical 48/4/8).
The final page 0, TE-on, sleep-out and display-on commands of the stock
sequence are left out: the driver sends them. Pierre-Hugues Husson first
used this sequence in "panel ili9881: Add panel for GPD XD", in the
rk3288-2023-09 branch of https://github.com/phhusson/linux
(https://github.com/phhusson/linux/commit/c918f1d0fd1f).

The panel does not display correctly in burst mode; it works in
non-burst mode with sync pulses, with commands sent in low-power mode.
On RK3288, non-burst mode also needs "drm/bridge: dw-mipi-dsi: let the
glue compute the hcomponent lbcc" (under review) for a stable picture.
The physical size is from the 5.0" 16:9 diagonal.

Co-developed-by: Pierre-Hugues Husson <phh@phh.me>
Signed-off-by: Pierre-Hugues Husson <phh@phh.me>
Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 216 ++++++++++++++++++
 1 file changed, 216 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index acc560dc5ea5..d962df390815 100644
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@ -2387,6 +2387,195 @@ static const struct ili9881c_instr dt300249_init[] = {
 	ILI9881C_COMMAND_INSTR(0xd3, 0x3f),
 };
 
+static const struct ili9881c_instr gpd_xd_init[] = {
+	ILI9881C_SWITCH_PAGE_INSTR(3),
+	ILI9881C_COMMAND_INSTR(0x01, 0x00),
+	ILI9881C_COMMAND_INSTR(0x02, 0x00),
+	ILI9881C_COMMAND_INSTR(0x03, 0x53),
+	ILI9881C_COMMAND_INSTR(0x04, 0x13),
+	ILI9881C_COMMAND_INSTR(0x05, 0x13),
+	ILI9881C_COMMAND_INSTR(0x06, 0x06),
+	ILI9881C_COMMAND_INSTR(0x07, 0x00),
+	ILI9881C_COMMAND_INSTR(0x08, 0x04),
+	ILI9881C_COMMAND_INSTR(0x09, 0x04),
+	ILI9881C_COMMAND_INSTR(0x0a, 0x03),
+	ILI9881C_COMMAND_INSTR(0x0b, 0x03),
+	ILI9881C_COMMAND_INSTR(0x0c, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0e, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0f, 0x04),
+	ILI9881C_COMMAND_INSTR(0x10, 0x04),
+	ILI9881C_COMMAND_INSTR(0x11, 0x00),
+	ILI9881C_COMMAND_INSTR(0x12, 0x00),
+	ILI9881C_COMMAND_INSTR(0x13, 0x00),
+	ILI9881C_COMMAND_INSTR(0x14, 0x00),
+	ILI9881C_COMMAND_INSTR(0x15, 0x00),
+	ILI9881C_COMMAND_INSTR(0x16, 0x00),
+	ILI9881C_COMMAND_INSTR(0x17, 0x00),
+	ILI9881C_COMMAND_INSTR(0x18, 0x00),
+	ILI9881C_COMMAND_INSTR(0x19, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1a, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1b, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1c, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1e, 0xc0),
+	ILI9881C_COMMAND_INSTR(0x1f, 0x80),
+	ILI9881C_COMMAND_INSTR(0x20, 0x04),
+	ILI9881C_COMMAND_INSTR(0x21, 0x0b),
+	ILI9881C_COMMAND_INSTR(0x22, 0x00),
+	ILI9881C_COMMAND_INSTR(0x23, 0x00),
+	ILI9881C_COMMAND_INSTR(0x24, 0x00),
+	ILI9881C_COMMAND_INSTR(0x25, 0x00),
+	ILI9881C_COMMAND_INSTR(0x26, 0x00),
+	ILI9881C_COMMAND_INSTR(0x27, 0x00),
+	ILI9881C_COMMAND_INSTR(0x28, 0x55),
+	ILI9881C_COMMAND_INSTR(0x29, 0x03),
+	ILI9881C_COMMAND_INSTR(0x2a, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2b, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2c, 0x06),
+	ILI9881C_COMMAND_INSTR(0x2d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2e, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2f, 0x00),
+	ILI9881C_COMMAND_INSTR(0x30, 0x00),
+	ILI9881C_COMMAND_INSTR(0x31, 0x00),
+	ILI9881C_COMMAND_INSTR(0x32, 0x00),
+	ILI9881C_COMMAND_INSTR(0x33, 0x30),
+	ILI9881C_COMMAND_INSTR(0x34, 0x04),
+	ILI9881C_COMMAND_INSTR(0x35, 0x05),
+	ILI9881C_COMMAND_INSTR(0x36, 0x05),
+	ILI9881C_COMMAND_INSTR(0x37, 0x00),
+	ILI9881C_COMMAND_INSTR(0x38, 0x00),
+	ILI9881C_COMMAND_INSTR(0x39, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3a, 0x40),
+	ILI9881C_COMMAND_INSTR(0x3b, 0x40),
+	ILI9881C_COMMAND_INSTR(0x3c, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3e, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3f, 0x00),
+	ILI9881C_COMMAND_INSTR(0x40, 0x00),
+	ILI9881C_COMMAND_INSTR(0x41, 0x00),
+	ILI9881C_COMMAND_INSTR(0x42, 0x00),
+	ILI9881C_COMMAND_INSTR(0x43, 0x00),
+	ILI9881C_COMMAND_INSTR(0x44, 0x00),
+	ILI9881C_COMMAND_INSTR(0x50, 0x01),
+	ILI9881C_COMMAND_INSTR(0x51, 0x23),
+	ILI9881C_COMMAND_INSTR(0x52, 0x45),
+	ILI9881C_COMMAND_INSTR(0x53, 0x67),
+	ILI9881C_COMMAND_INSTR(0x54, 0x89),
+	ILI9881C_COMMAND_INSTR(0x55, 0xab),
+	ILI9881C_COMMAND_INSTR(0x56, 0x01),
+	ILI9881C_COMMAND_INSTR(0x57, 0x23),
+	ILI9881C_COMMAND_INSTR(0x58, 0x45),
+	ILI9881C_COMMAND_INSTR(0x59, 0x67),
+	ILI9881C_COMMAND_INSTR(0x5a, 0x89),
+	ILI9881C_COMMAND_INSTR(0x5b, 0xab),
+	ILI9881C_COMMAND_INSTR(0x5c, 0xcd),
+	ILI9881C_COMMAND_INSTR(0x5d, 0xef),
+	ILI9881C_COMMAND_INSTR(0x5e, 0x01),
+	ILI9881C_COMMAND_INSTR(0x5f, 0x14),
+	ILI9881C_COMMAND_INSTR(0x60, 0x15),
+	ILI9881C_COMMAND_INSTR(0x61, 0x0c),
+	ILI9881C_COMMAND_INSTR(0x62, 0x0d),
+	ILI9881C_COMMAND_INSTR(0x63, 0x0e),
+	ILI9881C_COMMAND_INSTR(0x64, 0x0f),
+	ILI9881C_COMMAND_INSTR(0x65, 0x10),
+	ILI9881C_COMMAND_INSTR(0x66, 0x11),
+	ILI9881C_COMMAND_INSTR(0x67, 0x08),
+	ILI9881C_COMMAND_INSTR(0x68, 0x02),
+	ILI9881C_COMMAND_INSTR(0x69, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x6a, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6b, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6c, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6d, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6e, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6f, 0x02),
+	ILI9881C_COMMAND_INSTR(0x70, 0x02),
+	ILI9881C_COMMAND_INSTR(0x71, 0x02),
+	ILI9881C_COMMAND_INSTR(0x72, 0x06),
+	ILI9881C_COMMAND_INSTR(0x73, 0x02),
+	ILI9881C_COMMAND_INSTR(0x74, 0x02),
+	ILI9881C_COMMAND_INSTR(0x75, 0x14),
+	ILI9881C_COMMAND_INSTR(0x76, 0x15),
+	ILI9881C_COMMAND_INSTR(0x77, 0x11),
+	ILI9881C_COMMAND_INSTR(0x78, 0x10),
+	ILI9881C_COMMAND_INSTR(0x79, 0x0f),
+	ILI9881C_COMMAND_INSTR(0x7a, 0x0e),
+	ILI9881C_COMMAND_INSTR(0x7b, 0x0d),
+	ILI9881C_COMMAND_INSTR(0x7c, 0x0c),
+	ILI9881C_COMMAND_INSTR(0x7d, 0x06),
+	ILI9881C_COMMAND_INSTR(0x7e, 0x02),
+	ILI9881C_COMMAND_INSTR(0x7f, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x80, 0x02),
+	ILI9881C_COMMAND_INSTR(0x81, 0x02),
+	ILI9881C_COMMAND_INSTR(0x82, 0x02),
+	ILI9881C_COMMAND_INSTR(0x83, 0x02),
+	ILI9881C_COMMAND_INSTR(0x84, 0x02),
+	ILI9881C_COMMAND_INSTR(0x85, 0x02),
+	ILI9881C_COMMAND_INSTR(0x86, 0x02),
+	ILI9881C_COMMAND_INSTR(0x87, 0x02),
+	ILI9881C_COMMAND_INSTR(0x88, 0x08),
+	ILI9881C_COMMAND_INSTR(0x89, 0x02),
+	ILI9881C_COMMAND_INSTR(0x8a, 0x02),
+	ILI9881C_SWITCH_PAGE_INSTR(4),
+	ILI9881C_COMMAND_INSTR(0x6c, 0x15),
+	ILI9881C_COMMAND_INSTR(0x6e, 0x3b),
+	ILI9881C_COMMAND_INSTR(0x6f, 0x53),
+	ILI9881C_COMMAND_INSTR(0x3a, 0xa4),
+	ILI9881C_COMMAND_INSTR(0x8d, 0x15),
+	ILI9881C_COMMAND_INSTR(0x87, 0xba),
+	ILI9881C_COMMAND_INSTR(0xb2, 0xd1),
+	ILI9881C_COMMAND_INSTR(0x26, 0x76),
+	ILI9881C_COMMAND_INSTR(0x88, 0x0b),
+	ILI9881C_SWITCH_PAGE_INSTR(1),
+	ILI9881C_COMMAND_INSTR(0x22, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x31, 0x00),
+	ILI9881C_COMMAND_INSTR(0x53, 0x8a),
+	ILI9881C_COMMAND_INSTR(0x55, 0x88),
+	ILI9881C_COMMAND_INSTR(0x50, 0xa6),
+	ILI9881C_COMMAND_INSTR(0x51, 0xa6),
+	ILI9881C_COMMAND_INSTR(0x60, 0x14),
+	ILI9881C_COMMAND_INSTR(0xa0, 0x08),
+	ILI9881C_COMMAND_INSTR(0xa1, 0x27),
+	ILI9881C_COMMAND_INSTR(0xa2, 0x36),
+	ILI9881C_COMMAND_INSTR(0xa3, 0x15),
+	ILI9881C_COMMAND_INSTR(0xa4, 0x17),
+	ILI9881C_COMMAND_INSTR(0xa5, 0x2b),
+	ILI9881C_COMMAND_INSTR(0xa6, 0x1e),
+	ILI9881C_COMMAND_INSTR(0xa7, 0x1f),
+	ILI9881C_COMMAND_INSTR(0xa8, 0x96),
+	ILI9881C_COMMAND_INSTR(0xa9, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xaa, 0x28),
+	ILI9881C_COMMAND_INSTR(0xab, 0x7c),
+	ILI9881C_COMMAND_INSTR(0xac, 0x1b),
+	ILI9881C_COMMAND_INSTR(0xad, 0x1a),
+	ILI9881C_COMMAND_INSTR(0xae, 0x4d),
+	ILI9881C_COMMAND_INSTR(0xaf, 0x23),
+	ILI9881C_COMMAND_INSTR(0xb0, 0x29),
+	ILI9881C_COMMAND_INSTR(0xb1, 0x4b),
+	ILI9881C_COMMAND_INSTR(0xb2, 0x5a),
+	ILI9881C_COMMAND_INSTR(0xb3, 0x2c),
+	ILI9881C_COMMAND_INSTR(0xc0, 0x08),
+	ILI9881C_COMMAND_INSTR(0xc1, 0x26),
+	ILI9881C_COMMAND_INSTR(0xc2, 0x36),
+	ILI9881C_COMMAND_INSTR(0xc3, 0x15),
+	ILI9881C_COMMAND_INSTR(0xc4, 0x17),
+	ILI9881C_COMMAND_INSTR(0xc5, 0x2b),
+	ILI9881C_COMMAND_INSTR(0xc6, 0x1f),
+	ILI9881C_COMMAND_INSTR(0xc7, 0x1f),
+	ILI9881C_COMMAND_INSTR(0xc8, 0x96),
+	ILI9881C_COMMAND_INSTR(0xc9, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xca, 0x29),
+	ILI9881C_COMMAND_INSTR(0xcb, 0x7c),
+	ILI9881C_COMMAND_INSTR(0xcc, 0x1a),
+	ILI9881C_COMMAND_INSTR(0xcd, 0x19),
+	ILI9881C_COMMAND_INSTR(0xce, 0x4d),
+	ILI9881C_COMMAND_INSTR(0xcf, 0x22),
+	ILI9881C_COMMAND_INSTR(0xd0, 0x29),
+	ILI9881C_COMMAND_INSTR(0xd1, 0x4b),
+	ILI9881C_COMMAND_INSTR(0xd2, 0x59),
+	ILI9881C_COMMAND_INSTR(0xd3, 0x2c),
+};
+
 static inline struct ili9881c *panel_to_ili9881c(struct drm_panel *panel)
 {
 	return container_of(panel, struct ili9881c, panel);
@@ -2699,6 +2888,23 @@ static const struct drm_display_mode dt300249_default_mode = {
 	.height_mm	= 121,
 };
 
+static const struct drm_display_mode gpd_xd_default_mode = {
+	.clock		= 60000,
+
+	.hdisplay	= 720,
+	.hsync_start	= 720 + 10,
+	.hsync_end	= 720 + 10 + 13,
+	.htotal		= 720 + 10 + 13 + 4,
+
+	.vdisplay	= 1280,
+	.vsync_start	= 1280 + 48,
+	.vsync_end	= 1280 + 48 + 4,
+	.vtotal		= 1280 + 48 + 4 + 8,
+
+	.width_mm	= 62,
+	.height_mm	= 111,
+};
+
 static int ili9881c_get_modes(struct drm_panel *panel,
 			      struct drm_connector *connector)
 {
@@ -2913,11 +3119,21 @@ static const struct ili9881c_desc dt300249_desc = {
 	.lanes = 4,
 };
 
+static const struct ili9881c_desc gpd_xd_desc = {
+	.init = gpd_xd_init,
+	.init_length = ARRAY_SIZE(gpd_xd_init),
+	.mode = &gpd_xd_default_mode,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PULSE |
+		      MIPI_DSI_MODE_LPM,
+	.lanes = 4,
+};
+
 static const struct of_device_id ili9881c_of_match[] = {
 	{ .compatible = "bananapi,lhr050h41", .data = &lhr050h41_desc },
 	{ .compatible = "bestar,bsd1218-a101kl68", .data = &bsd1218_a101kl68_desc },
 	{ .compatible = "dcltek,dt300249", .data = &dt300249_desc },
 	{ .compatible = "feixin,k101-im2byl02", .data = &k101_im2byl02_desc },
+	{ .compatible = "gpd,xd-panel", .data = &gpd_xd_desc },
 	{ .compatible = "startek,kd050hdfia020", .data = &kd050hdfia020_desc },
 	{ .compatible = "tdo,tl050hdv35", .data = &tl050hdv35_desc },
 	{ .compatible = "wanchanglong,w552946aaa", .data = &w552946aaa_desc },
-- 
2.43.0

