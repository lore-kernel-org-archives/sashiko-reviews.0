Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458737;
	b=J6dwUCFy92r7Uq7jY8Q4zRkOaigusM4q50Ux59yvmReAF29YIS+9xHxUDMOH8N8Bh0Iz
	 DJXbPO49yw5KgIakzstgYGBMUoQ7h0qZChH6KL3tfTdua/jXK3jM1jyzubz6zxdxY+1TB
	 K3YmVwhwhYsD1HXipy6tOj+hJ1rzbf/udC6HWGlSEEjmqb3a5Cb65tRTNZV90+5YV9TnR
	 /kbfnsZzTJL5ap02JiM5KX7jmcFQKkIRBdzpQJHTQFirBVF7FFNX75nDtZaM86N6P8WzB
	 0ZKJUyZOmMsgE32Mx5dk3WwTpBi5qcRmgj6RVDw/7xS+2r9dNigaqt0gf0GiwxMKOSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xr9Rk7+qJL2nr9LK2mlnGtUDomLHXGTXcwel5SXcO40=;
	b=q2iZ3+V48TwHhc2jEOSndyrf+r6VwapXBUpE5flHs54SJk61AFCK3xSeT8Xgdh0nljdw
	 4UGkyc3wd0pvQHR6wM3jSz4aFQzZRQoIaYAq6Yjd8vWkNgJuzcxRv3pT4IOCcfZY+b+il
	 hRu1qo4lixZMUg2LFmVxtFVJrPKeU1MjaQ5TWMCHvrRE2FP+GkAKVOhV+8nMtdIXCkoTe
	 6koyWhGlTprncaEGUfGs/GZLH9nixHq/S/QQugQWND3hyEhvCiJo4y7wpWL56KzqGh8ho
	 +r4lYSGDVAdiPlWzh8zB34FkY8irv3+hYB9z5s7+ZA7X6GTIgOY38qLtxZAdqfFT8XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8NypqJu;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B3E606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 22:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B3E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8NypqJu
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ae474103so18540166b.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458735; x=1798063535; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xr9Rk7+qJL2nr9LK2mlnGtUDomLHXGTXcwel5SXcO40=;
        b=T8NypqJuYffassxY5wCiG94nZBf63KnmSZ60ZT0onmpb89WvFl4iKwloFX2eli5xXc
         1ChozxwGLvjNSL3PYsh1/XQdAWXex3BBwLSkOCvcyYG/FF56LfYxAAMOTwNTa6ZDxxtw
         832YF65iMkuueTNBJFvU3WLPYAVR0DwPVTrycaER6Um9SDTjRFzo3396SCTcpRJcj9Z7
         E8aefairb38xy9BMF6KCRN4h2WSUJ6dnwD1OX45kIDYZPBlPg+j2YVhckWH6O6iOkgF8
         RGBXsrPRpXaSaOEjySjB94atg74L82HBgzQ1vqij1Rlp9cEy2TUxVi9ihdlhXmPa5FAj
         VXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458735; x=1798063535;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xr9Rk7+qJL2nr9LK2mlnGtUDomLHXGTXcwel5SXcO40=;
        b=TXFgNELk0LVtJ4AvYyaCwRZSG382Do4tP7vgbRNC3HsvNqTzd4X/PFdXzrWojXDw/4
         z5xQE7Mtmjo7hwLNhSCnviFkD28LY+otv5sGZqFUjSMlwoIomaS1X7Qw76p9TvUGBhil
         YGL3Mwy3ynq3L1nWtnMy8EMxslRU8mObB8/kwkBbxul99T0Y2rR3O2rO+RFB6/5A5Aby
         gGt5c9I3t+5O7tuPO7y5gR8ivyyfLqZVSsJI0U4c5YNHBezD9VWU13cy3mPuIe84Q1l7
         OgKzu9+vAk7Inlp/CFbbkzePdYB27S8TJ+UiSkuGtZmt8mVqbSUq45oNjCDIVuIFfkoZ
         cUig==
X-Gm-Message-State: AB4q+uEBVR+gVGmj2RbA0+t8jNFsxIIKGtHNIuRv+jAhxxpc22TcFIOr
	nUtRtx3hXN35AlPfYHQmXSxnYbMmXcCftQNdV/vIl4pJzGYeSNaPwRxW
X-Gm-Gg: AZFdTZcKUHreS6aCyjXVg2Nsw75+D9+4xhd5qMASpIEoHfBI1ZyyZkXE/+/PXGs9HYr
	cp1S0dIxI9W11x+h7qvpToJDoRjMn+L0FzfJ1jAbkEJoNfuw2dKFevb33rnnNV0T3s+Y11j0mZf
	8EEH0ldreqPQzVTEIa4RncuSPh7j4AwoU+sHJx4NqfRqQmG3YiRcKbABIdT940OzD4crkvy251r
	ExThMmbTbloMtILEg2Le+SHIeMy4HkJfMFB3d4AG6vZn6MQbR88voN9DVFpMbCooSCEVjR8r7GE
	swKqC5y+sMFMFexSSbp0pXEQJgqlIOwh0fn4EyjPH7CXvg9nvOHubuo1STGdJvLVbfjU5MRtzAd
	yPXGXs+D9K8jrxzOdSus37PbmEm3xopuF7rU0uL8/Pff1EUUUnPjnLZXjslZxYKlX61WWwlqDFU
	22dkdwANTByEJW2V9+T3p3L23V5+/6WUiwAMeHDk9Yo3v00d/OvZLzB2TCPI8qQ0LrHyNCHxo1F
	tlkZV+EYkSZ6B2+eDV8RG8twh0WoUVtNvpdF4kCEMnKXoaDyTZHJwdujtp8HrdrqqaWtGj0yZ0q
	rr5dWlyEateWRfII8ONezPwx7s4XJsrc9lZeAVril12aIkY=
X-Received: by 2002:a17:907:72c5:b0:c55:a0c8:f8fa with SMTP id a640c23a62f3a-c5675150bb9mr281326966b.44.1797458734870;
        Wed, 16 Dec 2026 14:05:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm118763766b.0.2026.12.16.14.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:34 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Subject: Re: [PATCH net-next v2 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed, 16 Dec 2026 23:05:33 +0100
Message-ID: <20261216220533.320183-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179720078859.3136.11340661432064630470@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-3-wafgo01@gmail.com> <179720078859.3136.11340661432064630470@kernel.org>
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

> - [Medium] On BCM47xx, b53_switch_get_reset_gpio() hardcodes gpio = 8 for
>   BCM47XX_BOARD_LINKSYS_WRT310NV1 and requests it with…

Fixed in v3: on BCM47xx only -EPROBE_DEFER is returned, other request
errors give NULL (no reset GPIO) like before.

> - [Medium] Commit "net: dsa: b53: Get reset GPIO from device tree"
>   acquires the DT "reset-gpios" line too late in probe.

Not changed. The GPIO was always looked up in b53_switch_init() and
only used for the reset pulse in b53_switch_reset(). reset-gpios is
for resetting the switch, not for a switch that is held in reset when
Linux starts; on RT-AX56U the bootloader releases it. A deferral still
works: the ID reads succeed, then probe is retried with -EPROBE_DEFER.
