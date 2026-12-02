Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245958;
	b=KNgJ2HieFJVvKDTInf+WwatT4iM0xWIXeA9nkpBJf62YOj+ICjHLYobbKLKljrouUmQ2
	 hj2llT4qUEbNn3FPT+walKIH3e+6ix4UiDT7ARZfDCf3udywwokxOH59htYkKrQi3qyBz
	 JtxYM6XnZcQL46s0xcaLKNsp+Xqt0oRQg4rXUNzxFXl9qAu7sfwREeVVlVen/LZ8mDF73
	 9n7WoulXJ7fc9H0+zIOS+UXFVQeHRQ+oIuOe51sttyBFnenvVFrDxbhh9PzSdbap9kTha
	 NL+MoQkiTqofIjsXMoZ5JkY7xNJ23S18r/zFjYIxP30640a1vA5EEU/S3eej07bkHkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
	b=BXLl44QdOcDsAZSmudth92HSv5vyE+68O/D2NADvGqSzMqW2XudVOPjmM/DRj5eXj9mM
	 8RQk9juMMOso9whsMRUeQT82yq7/+DHLpcUp6t2bdBu6gDIYCN/1+Rbj+MrlJZ0Dht3OZ
	 OdiYszvBDULfr3idd/I4PYVAKPXIkEO/Zmk8R86mLP/+UB+vsLCqnsdduwzcTDH5Bd+k1
	 RmmiB9CC7JRQmF3Rk8fpPKd/ghdtPbCuYzSDKiXVEO0zXDBJpbbPr1pQgxwH9SW0zb/mt
	 DokUYPfeb75J2qycVN4TuWHgMqEpdBPZSwOfh5DUEZu0YHkzdgcqdt9KsVEDfQjYk+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU31PQyt;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE069606A334
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 21:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE069606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU31PQyt
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so9120893f8f.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 13:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245956; x=1796850756; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
        b=CU31PQyt8IY0qFkmS63L22tPud3vAoWJYCvWlZNk1VIp503RYI/sOi5gdNsnjLprG0
         nZY48S3WX659lo226C+Q6utVB3wAphtIynrZ0oZSkui4GnvfMut3o1Zyypi9rNhIL3KC
         2MBDmKC/jpXL1QotmtrI4Y3HKyqudfIKXaj0ikPE41Cx9WFExIqbIPakNFiO6o7lTB/C
         4cFFmdNB/xN+TdXry0h/Rgh6inG6w+vfIJs/4hCL/YYY4AJsGakR8YeJJWOUWf19SRl4
         tfozsORgi9Pv8DB+kJwyzC40yJ7/g8UNFR8ARUAmRwcFJiLur3yOGQ3hNfXJcIzx6GGy
         PTsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245956; x=1796850756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
        b=U4/XRAmRSZ2zyQqmGefxKx82gwUrYpzJqdT3ApnhQx8nIzlKK65KC6gwRNbHZl//pf
         T472ZNS0SsFa7keW9Jr5TDRYVTyVr2l9P+wCSysIU8e4x4ef4jpY/I12tl3fYeAWKk99
         hs8hKqMxt+KCay62wS083b4N5cVce3J0SgBMm6v/4mygHjnMbKC4uI/UeVHzIAoGbHjf
         7cyS8dzftXMPP76IR0pW62PHYnGMXLMmpWDB8SklIKD/elHxfNak7EEUNEm8cfXXvWb5
         fUjdvI0AzojsHNIeL+9dNtTPO9T5msIS6qlGh+zBiyglZbfPYJz3gACrAbhYstp2cuMb
         hJgw==
X-Forwarded-Encrypted: i=1; AL+hErFszqTXdede+8YkZ8U5AXAaSiWlVrGTzuDAFQkJsmUVEX5Qm6e6pxlUftpLeMsg7ALuEtKWpdWqpMM6GbHHcE8=@lists.linux.dev
X-Gm-Message-State: APuU4Z+aYlZPBIYNnNS8qcotmbHkiKVeY/DJRQktd3zffvFbLLa/WNt1
	oGYZNfU8QRpTJtVXEWJB9Nl3KthTBTBHKPObusbUANxz6ssNXZBXOfWM
X-Gm-Gg: AZFdTZcpBMSkQ4S5He+bEGd0lu3xrM06Ge+7S2EtrkteR+RMP9d5cdWZGP1y/Y6xgRN
	3wucbhN5edm3XzwcHxX5OuX8a4PwG84DhtL+Sju5XyeAoxcN99a0oKQReDE/TWzi5SgMCd223IP
	z2SkJlB9TMrgb79q6imC+4J+NZ+fYk1j49OhPjIAXNhyiMS2cvABHTl+19zyBZkFNY+cQVl5EXd
	NS9myLaJqx7TSeytD9KhBe81FDc3F4dczJ7FuZsiIO7Bi5AoOayafh92hXZgAh+Mp1sDmklWKcp
	5epot22rQ5bMr2aoqcebEgsOKYUgLjMghB1PyQFq9nRkpIdIMuuoBJbDg9yejBVe96Jg8kxAa+X
	8Nry/aKaxqa1JJaXPQEWo37FVP36bJ9SJSPyKJ2RVySSRCXjz1YQXgw1+Ey/JGK8bY8gSenOAhN
	j0RhLptlflgrhXrddEaD/JiQIuQ7iod3JvzHtYH0SwHirIkwRQreltWzTI63a103+ADh8mjl7s+
	i3EZhjXg33P2v1q6dnd8/0mCUOERoedBA6RlOhfRoz+ljI1bJ2i0r6/h+xYPKA7aZlS66Ndvfko
	JydHA6oD4TggOm8AmjAxOi0czFQKh7Al9gznSe53f6hjqojJ3SofR5KPmkAExzyUb926Q1CpSfy
	dHnlw4XsNGaOW9CliT/YdEKafdUj1SWVf/1r2snPwHfII/+uUzdGMSrgU2tZBkc9Hd1gMjBMgrO
	HKZv/c4pcGVVih
X-Received: by 2002:a05:600c:8709:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bbd24b94dbmr107202405e9.33.1796245956145;
        Wed, 02 Dec 2026 13:12:36 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:35 -0800 (PST)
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
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Shenzhen GPD Technology
Date: Wed,  2 Dec 2026 22:12:31 +0100
Message-ID: <20261202211233.3024959-2-romain.tisserand@gmail.com>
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

GPD (Shenzhen GPD Technology Co., Ltd.) makes handheld game consoles and
small laptops, such as the RK3288-based GPD XD.

Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 0c94832f4f47..821071c54fd0 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -702,6 +702,8 @@ patternProperties:
     description: Google, Inc.
   "^goramo,.*":
     description: Goramo Gorecki
+  "^gpd,.*":
+    description: Shenzhen GPD Technology Co., Ltd.
   "^gplus,.*":
     description: GPLUS
   "^graperain,.*":
-- 
2.43.0

