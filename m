Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222544;
	b=nH/bRpyn2LgNCk4+JiISJAK0GcTO4wNQ+q8rPry9hzNUkDx0wBEj0t21z+XbynOpI1G0
	 tbvJ/DM9nD/bsIWPOpf49wbv1UgZpPyCeaDAZymcYU5BQfmL1qAWTn6mojfXV5A1W1Tuo
	 AIKGmwKCAwZ4VSx6KgNNjUmSdJHTHgMURI60lWRtV4e4L6JvDodZPtGbsY9IUSXLxLO1z
	 sg7CjGOGDmYjyUGSXmtzDY5q86Kam/K5B5T99RUwJOyIqfZaLBR4aqRaedjcZ9qhSMuXe
	 s5zOuZS4LxZf8OkNnlolibzlHuP4y1kOXqoTIeiU2ZgwH65X+RpxzCam0N0zl8U3FaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
	b=XoQHF3JGQHzziK+Skz7gQ1FVHDilH5TXvz2FuO+3E53UJpEPfWZhzRvYDFAV7peaekck
	 rZ4gdW0fJ7bSUS2iW2AmsGQYxOOda8oRBDC7n0EOY70QaZIhQyy4pZfMyqEMLdemzz7dK
	 +WRLdUXaorXSPZLV2PyOaQ8NC+OCFq4R0b60slQNQZ6ZfA8GFxkTAiZbSLIyL98BUhkpq
	 2h5vqS6o940xMBNw/HHJXY72cjB5QeSwdMZHmvT5weVZfN1R2oEZLRdw/zQDHTgERL46f
	 TtpCeBgQAOjVbxqZDT3Flu7Y7X7Jd7D8LeAI6BxJuGYeafE4a+ToOl/XswqT0Tsb6kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIeCNPbk;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658E4606A32C
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 14:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIeCNPbk
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-cd697a57d7eso3807454a12.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 06:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222544; x=1796827344; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
        b=HIeCNPbkfxKQB48LDVVS4gatbqmx3MSj/74JzQzT4+fVZmu7S7j9Yc5jP5qrCJcVBu
         WIdFl5DvdmwV2omWYa5l5s9WIUMgt6ze07Nx0fIUZ01r5Qv8hkFIOVx0LRaqODu0MOsu
         hvOQ7Cv/2eVd1MDdg7VrwO/0iutJ9wUptAq6tr+iC8vraapL9lRMHDBe3G3YRiACGT37
         a8a5A6+h17FKJ/unE0pGGGpgDQ4zo0wVChDf7Et/PRlBa1+Hm3bkQvaE1c+nQmQBvvvu
         RX969s8V847uvomh8gFolyqK4rd+Uhur6fWDXhantS46mJA3r3nuOZKoWU0S11FeAMCT
         tsLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222544; x=1796827344;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUgpWouCb9NAM6sDTZUbasCMKaf+fBsMYPw23Y+5pOo=;
        b=qJOKOlbTpBL2a8okTCwnLId96ykibkjpvvWeytsscYPagq9j4W0tY+fBIOK/y6euV9
         130NgnzboNBumFEY3YTBbFoPo094Zz+sDZ3VHK339uC+kfzyIhkFGKz7WdwraMAvr8bF
         g/tFkCgEbE9HN/gdFCNOFfmtFQQ3WKvhwtG5EoIPqG61gCDoDFfl0B0PdoDpRECJM/by
         Q2kv9dQRMLKDYpnuUkORikTAsAc+6HzcuqizYAMWJbEsiM3zJKG3//62wajBOfZ+wcQ9
         qN9exFjm/SJ8o+rjxhYgm4WJiNQSrwDOZFMibRuBw2WyzrR4y59SeN5tjKXxYaQnaa9k
         aJfQ==
X-Gm-Message-State: APuU4Z8/hgKwTpbSuLcO0BOoIRDAmF+koH/q07lQfgqzM4NhFZtAH2pN
	HhVpPvyyPc+4BQxAilcuAH2PRLDzJ5PWGNXWRz/pDLEHyr0dJZuBSdGMtjYCohWhVbrUCd0g
X-Gm-Gg: AZFdTZcyfWNa8N84bCAGFfhWVdLSMMpTplucoM1hSemMz5xesXLne2HyuukIo2GVoRT
	Z9EFH5QkvCHlncZXgMj/XDbKmbWDzJkS1mTTjMZxps7bONn6ZDdQRdpSGkLDs43sMKb1fHwNSNo
	Tno/rAfgW1P8ai3uPsOIPC76O74vJ3IbCxIdUS7mK/aTEFnXvSpGki1i0QukkU+HY5VwBZNDuTZ
	8cPmjnEP1aC0pThXbtrz/bdQaMuXwqYq9AExRNKf8B+Xcdc0RVc9VbZdLZm/iWCE1LZxZFTQc1M
	OiNNEk4Xn/cgnBXMaJ8jrR26trKazdimqwrGi/9muoK5dpwBQ+OGpu2qZ3BagoET+WDZHz/QP8q
	NZTzIULy+DYqyf3NnBlB0vylgv2kgGLvP6ls+nZBzbtk2nFQGGG7rQhIWKIG9Wpc0ZiYCpzYag8
	R7DBPovQAsnLQwJ2Vb+76EXsm84hS8F4A6MUEU6CxrX6mHP5TDNXdog8n/xoynxl6J7oSilwOZs
	ZpEFRCy+/hM9L4+DSK3sU0ZEZ5w4UCg5G4N98z5UOpwrD7JsS2NxGNCXBzG7YcwzHmpN6IK+HY5
	AEoNsTsOk5LbHlr7wb/XimwwD3xi6BLvgE4kAymRziDc+DjV3cYMBmiE
X-Received: by 2002:a05:6a00:288c:b0:874:705d:f64e with SMTP id d2e1a72fcca58-8c87c6712dcmr38317569b3a.28.1796222543628;
        Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm22699638b3a.4.2026.12.02.06.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:23 -0800 (PST)
Date: Wed, 02 Dec 2026 22:42:18 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
Message-ID: <954d28a9-094c-48a0-b97e-fff1777b6600@gmail.com>
In-Reply-To: <sashiko-outbox-239606@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
 <sashiko-outbox-239606@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sun, 29 Nov 2026 12:48:20 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	regmap_write_bits(rm, DPTX_ANA_TX_CTRL7, DPTX_ANA_BG_EN_RCAL,
> > +			  FIELD_PREP(DPTX_ANA_BG_EN_RCAL, 0));

[...]
> [Severity: Medium]
> Should k3_inno_dp_phy_init() (or k3_inno_dp_phy_calibrate()) re-enable
> DPTX_ANA_BG_EN_RCAL in DPTX_ANA_TX_CTRL7?  k3_inno_dp_phy_exit() clears
> it, and neither k3_inno_dp_phy_init() nor k3_inno_dp_phy_calibrate() sets
> it back, leaving the resistor-calibration reference disabled if the PHY is
> re-initialized after phy_exit().

So double checked the code, the write in k3_inno_dp_phy_exit() is not
needed, will drop it in v5.

Cody
