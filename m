Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216871;
	b=YMySyyDUkhXVYDu9JdFFXlOtsAgJ74cM2DQe7HgxvcNl8U2zkR+F0wkHF6ZlVrI0SMds
	 fgadtgYH15jXQ6uIwhqeZDnMp5JB/nRnjzeHcXk7KMUQMKmW09T0GWHX7nm1Cpr3r74fa
	 LykW7MkuLGOjsG+4xah08DrOuq/KGRAiza6V4q3aMpSVaw8zA+ZxZQhSj4mLOUvbxYr2G
	 qRrQchR1k12R4uHqL09Qtd0301PFANu3D1OR+DZn8NTJJIk1nUjqbNbNMHEpoDi3P3bh0
	 nll3yQqMWmaTCn1lU2uxb7noBYb4hve4/nDfZZeux9QsjGGH3/2EhLKQgoTIFHsiV6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
	b=5CZtA91XnQ5FOaf3t96luhY+iVXKUhh3xT2HUEyPaSM+jT3y9kQkY6YMnvpXDmua9QHP
	 1kyeDgzsATSjrsy43JCaS79Zrfngk35PjBglrSN3fwvSwnRm3jTCJ3eZLT2tyEA88DT8D
	 YWyrcojqC6+PqS6Vpo38DoPSv4F3I03lzTNuwkbWcXQwIlDYSwLLH3nLFXJoM/TydvwvT
	 w2hW3MavIhcrEG7BayJAmWuOhnIeEXZLNrIJGj9BljKIRY46jAxkFbSUSZBpZJBld/Zu4
	 XQrK6aFMdJcGWwBi4AGWb+D0tsjEeSBvuFlakqswgeIA9OgAQbT/hbqjLd56AKX0OxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvtdhaQY;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37151606A323
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 13:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37151606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvtdhaQY
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f0440f49f4so90127125ad.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 05:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216870; x=1796821670; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
        b=DvtdhaQYhxmcVubmvs7D3bQjQDMw47z6AFOEi2QcIgjGPp6BtpEFi8f4ABkGHIDl5V
         uEExu7D9iwN53kyTLxiuO7XbTYG3yCX5ndOfrW4zkfBBtwdvDmIlFsoTnFI4HH9odoGT
         fY/1f6bE7hTKmZc3ZuqN/niiw+LyFdHD2EiX48P8bhJA5ff3mx7kpwmYbFbU1cMUIVgZ
         a80+sL+yJsurhpXXHqAqOJvLC71K+pntNvEiwjmqf2BwIKFQ7nPCim5kHRDBDfx31IxH
         GDNHWg2q2jnwoRZLhLEBoM81SZRnn50A80XzKU4TQ5vF+wJc9esBOQHhnRVeLGn/Pnuj
         pDHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216870; x=1796821670;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
        b=uSMXnmoawNZMhnCrOl4+o6nB8C4xsnH4qdlQYfwVhFq/JievRysYdFtcMTe/6UGXmI
         mnlZe7wAF3SRUtvSFTJWFFbRLM1L5TPdKWuPaOhs+VS8xX84vdsx/8Z435utEwoRdN3G
         lrJWlcujGrsAZsP/gomCwrsTx1FmA9i0tC2YUVBN+F562Z+nKl7be+6Fr8TbAw8JF8Np
         +Sefg/Ydiga26NWsNbAiBY4/hJ4c1IbTTRp4KPTjOG6BzzX92l+8lZfIJgMA2Nzgr1sy
         yvXgcSy9ZRorlKeRypJLr3/6SqMok9eBQJQB+JJlAvS62aag6cAyCjyh9Idxw/X8VOpH
         NApA==
X-Gm-Message-State: APuU4Z8ZKBVDjVKUzv2/6sQFMeI8RtloGeuK/10qAa1HxHifvTq/XN5F
	dKioFRF9pVdqJ8zCfoc8O0JCp6JM1WsgASJxG2yl85vEUqFiFWD7wn1f/78dkwyUS2ZtKC3C
X-Gm-Gg: AZFdTZd6GLI6FguPmLimWuByJPePxYpql50m9p9gpsooNjw9WrGzTBE05M2uwbk8wrW
	N0gI8TRIEO0WtpjHZxvj6wMr8cFD+Rp2gTWazA/yCrkBDW6o5gyfUYIpG8rn/ULRZfKftUkmT4N
	GxpWsSAsIZVOQd3LPNh3PxfF0Z4l16t2mHjM802yfX7JUX3JDh/aczqrfzifaHccjvBVctjjZZN
	F4h6U7KYn357dsbg2VnFkIDoj6JRUFaO0rbU6KNyOzUhTRojYs4qWZc3EwenE907tJb8aCgo+dF
	9tsVVFtLZ9zq7CQMELUm33bHSgH7jwk4u/i2dNdDQqgeunI8NVUTLLzCdt9JgrFPWm2AdZXeIwc
	lNPHZ/6a50SjHJ/vAS/3ItBX4FWrffLcA3+bShoFcfv5tOc8NXkMo3+CzefkIf9NJJRRgeuDEW6
	5rbTW8n7g3FsyQquHEkeSMuBVEzl0hC+GdubeMaDIOQxfvnM7a4ueJUNGvlBMTypE2eVb1uCEZj
	TEO7eyJ/kQ+6KbmCZ5kkQu0a4WhmZjWnN4Pmcf44f7oVf1/WSp+dOEuKy+5YGcsh/xHAh9n+EnB
	+9Yzre0u3b5eRd9Pi7iVXki8EI0S1kfTZE3r
X-Received: by 2002:a17:90b:4e8f:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b41c959e46mr45557107a91.45.1796216870562;
        Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5a17a9bd1sm9206671a91.9.2026.12.02.05.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:44 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 03/16] dt-bindings: display: spacemit: add K3
 Innosilicon DP/eDP controller
Message-ID: <e4456300-9128-4a34-b951-e3991f598937@gmail.com>
In-Reply-To: <sashiko-outbox-239591@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-3-ce6cf7988202@gmail.com>
 <sashiko-outbox-239591@kernel.org>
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

On Sun, 29 Nov 2026 12:38:02 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but DT binding schemas and example nodes place clocks
> and clock-names before interrupts, following the canonical property order
> (compatible, reg, clocks, clock-names, interrupts). Could interrupts be
> moved after clock-names in properties, required, and the example node?

Won't fix: as on patch 1, there is no such canonical order.

Cody
