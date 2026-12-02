Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245959;
	b=SeOgCKSpY5qn6zYFPkr92ad3xIydGp5liVmHDgUcpTlhVRMAp11koCxEo03xlVzInBL3
	 rg85MmwR+1swosb8V06PTM/fBEmGEV67G7TmriUiHXp6nFSYyRBA2N7tURjdgVkzw/r6a
	 s3dVbx5OnahGYFGZ0JJ/ZrwWDD/MQbdjSwuT5a2LBT+r6UxucaaEfC9wUd4JzCsHnWg85
	 8ePIz2BxdVaxv2moVoKzcl37RZWKb4PJ514f+8ryyopX/oiACzgHZwz5183QxzmkUCHEC
	 ksh89VSrxV0m30PrGEXWt8jL7/YF62Dp+eRWdB+xzuhReYIdZF6/Ix0J3p9sSm8hafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
	b=2BqaRMrxuKU+rkzxaQDcM535gfOto0H+IzYZh9Ff8Mo+m54D93OcKzuekNaO87VFvcus
	 KrLUVTg4JrB77Tx9Vb/9MfGEg2mb4j8NR+FLNHxIOuGZRqNceAM0Iqn0SMr7MZ6iFbfhe
	 Pah6RRJHGAwTflBExwektXRLKb+vv8uUfW0yICTLrqWoFntmiutLAbVSElHNOAzV3V465
	 SG2MiLYGIMqZMzWHTRISKfrDz/fPjw3RhwmO9KEKGpqOZnpNRykxWxpPEZRxSR0DGOVJt
	 NlModbmLpNSrtiSb3xz3uj81q2Y8HHuWUeg3M+8pK4pmgi1WhZp1lkhkXTuKKOFcVew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2C6buWd;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCC2606A684
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 21:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCC2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2C6buWd
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so69662775e9.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 13:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245957; x=1796850757; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
        b=j2C6buWdon5VN2XSf1i3yuN1pLt4r3ioBZZ5V12gzAbTYS5KasCvpEJ5AZ0F4cMKdr
         Gn61ewsvy0BDW9sxuDyrHH+Hp4wm30KRn64RrA4eZuyNb1h1Rtdj/sPfrEp4Q2vUtnPl
         0YEsmhi6jfeVmmz2RJFlQnFHt4U1fZ98b/K28wsYyLN/BFLsxOTVpLazuF0CgbJtGdBb
         utxxVe5FTWZigJKnEOCG5CpnSZCaZRXS3yOsN3FyaWpkEhhSZOclfYwXzNHLWF4Hor0G
         L+J9+CJalmW9FOsAM8g45ybtQmwjtObpNXwcWIOH48kYqlKthG0zcMqeXozO+5jmLEDt
         COTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245957; x=1796850757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
        b=05+30gpaQARRMhRu8kXRQzTZ1pcXsJWOSIf4ml7OAM8CK9s1yW9/6/FZlhONNtDpDw
         3SDGrZiOEtKE6pCtuIuavuJUbJQHu6ykY63aUMYlJ0xzDXW+GGH2ha6j/z6TFqcJ8QYn
         inHSBv/waJb68jtb8JWW/W6thfSFTy/8Ep2ATMwkopmNAYZ74jxk7MqMteIo36jFPTb3
         fBeZfJYPK3pevcRbX0mCsDw3AUjz9CLSe9T8rirqOZXHZrOEM9sE/n6F53qfcNcUjt5a
         hewuk5JeM5phEA4KZ+nDXrnXbi40n4g+qsBVpvrfpowgNWLncpfwguhKLjLdD5jLva9e
         E5mQ==
X-Forwarded-Encrypted: i=1; AL+hErGhUWH/WoTKNQfC+UO80TLyzcYQ+oFFJ0p3iar2Nm9g2KkAuuK3FIPHFylm8Cd/KthiP0BZz1W+Tey7PAii18k=@lists.linux.dev
X-Gm-Message-State: APuU4Z/PxyKUluyj8UpxUA7U51DR4QdWXI20bwzWs7ZGZRH14CkpOZDH
	/KY+8NuOULgPFC4obF7yLnQOjf6+jRV/01WuZJI40jM7WtKQRbJOQg0B83y+Ciwt
X-Gm-Gg: AZFdTZexXctzWL/OlRIofLZwUxHCwUewy2NDFq/S7FblHmzm9pJmPa+2qfBQQxCNEuO
	B7McQhOEPQgTDsAeilkBwBYttThRaeYmx9uE6Wx3Zj32kSzPzU7PfgBms6bZcN/xg7CDSFWhahn
	wcNAmqBpVMV//YYjEOLI2pMCHQvmbRv93vdyNWsGEQsWREqPbaEEEBiNbA5Y/xpd1FOIMpq16UM
	9zLY/VO+bioxF421efhFvxhelS75e+fYKATJcYMOFmA5ZRM4NNo6KeYUHpWCHp1ZAacw58yy2jj
	bJ/fOOBbIF6zelu7O3XKNRcmN0PVGx+q5l0s9JWJyXMBlWcsTMH6Q4CT/Ulapv+qnvSrMG2HHqo
	1wNRGSOXOPBsrOpJN7btpB4+WnRwXIG2IDo9+pim6uK6zHxPRt5AmbYaxeqLFA13NKrR/nqaSZf
	tphbhcM1gjnh7x2pRKeEQA9ni7ap1FdWPHUQ/sVJkQXiFSJUHr8T9OYUovSW9zyhG2rkfj0BNI3
	Okv1OWNqfAZuaiMoVOMLXE3fwwOmXp97zpB9LI2bRH5NwdYBku3KxSB1DCDSPT8tYy4PicDrJqy
	oM95sSDSbEByERHifA+qx1NAxCh5akOtM+pSIxMt+TwniVJ5+/Hrk0mFf6go3bRX0sEe9/JXzmh
	czDeGHDNy3Q/iDxS5TxkHUSQpqXy70ygg0+nJ8uhF3yQs9Ja7v7xzIZ6eHMODSoPsljUiLNXAs7
	Sphnxnik4GYhGy
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr816202805e9.31.1796245957139;
        Wed, 02 Dec 2026 13:12:37 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:36 -0800 (PST)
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
Subject: [PATCH 2/3] dt-bindings: display: panel: ilitek,ili9881c: Add GPD XD panel
Date: Wed,  2 Dec 2026 22:12:32 +0100
Message-ID: <20261202211233.3024959-3-romain.tisserand@gmail.com>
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

The GPD XD handheld has a 5.0" 720x1280 MIPI DSI panel driven by an
ILI9881C. The panel module part number is not known; name it after the
device, as other handheld panels are.

Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 .../devicetree/bindings/display/panel/ilitek,ili9881c.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
index 616cf988efa1..2f4f462433d8 100644
--- a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
+++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
@@ -21,6 +21,7 @@ properties:
           - bestar,bsd1218-a101kl68
           - dcltek,dt300249
           - feixin,k101-im2byl02
+          - gpd,xd-panel
           - mingjun,mj070bi30ia2
           - raspberrypi,dsi-5inch
           - raspberrypi,dsi-7inch
-- 
2.43.0

