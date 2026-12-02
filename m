Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246651;
	b=QGvzR2jKQpZG1eBzR+17hM/o6T059txZYktBeMQvcmuoipNIgYkydImdlmGjKgJ/inO7
	 PjIUgHT4kIw8Ars1oWXoY5PadVAJxAHhxgt7uRWwJ9tzyjuv8RPJfy3Wc66IyUxzYtMlU
	 Dup+D2iXBuYrnMeGMC+7xDynMPS16ye3TLUnWMr0agUW1wwY0tn69lo4y0MYoP5DEXcPG
	 HABZv896eK9XeysDX2M84zkQq0Y8iDCSo1paJ1YmdnmP5nndGZtuZIeGEnGahMbrOxNkr
	 KmJnMJg3bdXtFmswopcYpmHPz3J40G70rKPhWbeyIjqmdULJV/cyZMuoD/mV4WXPv4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
	b=kOcz8MZPEUag8ddTAmYlwwKHlLzKDDgROQfPeiqqk6Idsj84eMqYyzcoWmnCjx8lxmsY
	 6GY3nhej7BgdLuJgckP0xozErYLi68+oLq+A80RuLrLLj7RmAqjqzlMC1xAyxpi+kTI6d
	 oeFe8hEA9l5w31u2K2P2njPWKcxG059AE8kpBHJRB2vT4n0fAl5+UnVZFaWo+bvqLwhJ0
	 16T+4pOdIXTVh2UCRmAEaDw9KFrlNfO61nS22XlXwmQf9Ulv1uq4maNsh3au7nVaV9NM0
	 n844n4Y8vXKasAvXBeXL0AwmG/d8HZu7qYYkbNVRjMfydQHyKXiGXh0RVG1r5lL3l7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZ8hhluv;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B19606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 21:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B19606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZ8hhluv
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so1719325e9.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 13:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246650; x=1796851450; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
        b=VZ8hhluvIQLSn1dmk0BhsImJpgVqCKJNw8YwVvwI8s5/aNkEJ33A099GG4BHH/Ix0l
         JYmxzOGsYjHkHj3lLfZjX7U3pomFw3cbYYSqEB0mec95mumCt2n1nl4rzwk2i3QINxGP
         IsbYFAcXrETupkqNP10FfKMFMQzaMF3jTtoaLP/JpInxenR3J0KMvtzTpwpSAoGgfOCM
         riHQdeI7CzTn7D6/tM5IcdLT87slSyu0bT5cFPRaWL3Ey3iVwctKfRBZAaObySL4AmU7
         7aAQrTRNNWHA2B3ML82vwLgjQqjIOfgluAZ9t6LJb5C6g16iz2s9CGDEmk77eONINdop
         JnEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246650; x=1796851450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
        b=KyUnVCCQ3q3anY5EOYyJLHxuzsmcIrrEfsUgWUnXv432Hr1HI8rnUqWJr9Y7AoVyFW
         TzfWXBwjMlUnHhrkyyhCj7BtTN/j9DA8ePJdXO1t3ICHAFrgLCqzUtSC6l9B58yQbpJb
         xUY69lwucj5geYsELj2huFLNYu8GRXa4EBQ19QpRhhqiKAxPBpit3rIb+5emC7cKqzER
         Tr4QikQhn4uduAKMeqy9lgHgF+z/xJb+SGj7f/8veefW50Mqsomb+BrYfwObmCYZI+CH
         0LQ2EWx8wDqAP/6dMLisleQu0h5u/UQu1n8wzwq3iSZix6Ha7xQw95dZb70fx0+GlhmV
         e6jg==
X-Forwarded-Encrypted: i=1; AL+hErEUuRFAqEhZuy/z5J10e9D+TOzai0o/l0i9+ib0TVi0qKQbGJDIKnsuff+5YOO1UEDodBPZmaXX/NgIu0J98hQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8zQyiPWGieQwLDPh+bmQzSCSNek80j4fKQjExJ3hMih3Rq7D0E
	1NTCeO7eive/8bG2FWKMGiQ3m48j32FfJfyGzWqdtyHjDdxpHwrVbR9P
X-Gm-Gg: AZFdTZd8WvUOlXDItqOjfMChAP1CoFmLwjEIK693u12+6fS8UupqMfCMxHfA3xhg5o1
	WqBRtkvdM0vLVvL+Hcv+g0Kt2G0fUiBWmMxFycr5sj03oCHl6Q2vcx4xXSyEpzfJH98iiHsXxuJ
	NH/K0fl1lowtUPnKdlVKApvcSAdmIVJFW+SVj2Uob2vOT722jq6/RyUVaVgRhO9F5fIt17IFB3u
	MzCsVCpn+Bc53jvDGsk/qgGJpIpxtLOva2t4zs39S0WrQppGahT5QwhcCfSehfWviv2DwZ7M9ZJ
	eqGFKd7eCbY2DPbLk9SX4qthW/H9TdMUnabs/8pY+PGAxkUYE+/Y7/kUj5mNo9ogVsHojRKblDv
	Vr80LUAlQbnFwKd1Chf+GsUjloek268WKrkIjuT+RK1D/ebIcMP0QqVvDGNPYZSeSGucLTEt7Xp
	gM0WUgrSJjdRBG6Fe8EEGzspo4ST+jigasFBOG38d+p0MBYitRLeCUVbZ/VaFnaePk7N8DqgvUP
	FKa/fEPF/6YgUYZxmYls6DHuIcvUvVplIoeGQ9PTLOGGb5fPdYYAibFDbtcWwrLvZEJMJAaljqZ
	unrIVmWR5doZwGJEzT+zYIK7aeVvFwf/VNKBgxq2m4hAtPasz5/cdJ6LKG/LdpAdvUrGgEkG4nt
	jak8BbQUiczW/+wt6VMOvfiWkrSKrHN2jBSlfeHF+7tFdxyFypRPgYjDSxv+7VhToXWAckZKDcT
	Nv8qhEvc3n+hK4xw==
X-Received: by 2002:a05:600c:46d4:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bbe19926c2mr554795e9.16.1796246649761;
        Wed, 02 Dec 2026 13:24:09 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm17200045e9.5.2026.12.02.13.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:24:09 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Icenowy Zheng <uwu@icenowy.me>
Cc: Igor Reznichenko <igor@reznichenko.net>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 1/3] dt-bindings: display: panel: ilitek,ili9488: make the port optional
Date: Wed,  2 Dec 2026 22:23:55 +0100
Message-ID: <20261202212408.3031755-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5398114b-538c-4e7a-9b36-35029f301630@kernel.org>
References: <20261109160706.2272332-1-romain.tisserand@gmail.com> <20261109160706.2272332-2-romain.tisserand@gmail.com> <20261110-comical-adder-from-saturn-8c8fbb@quoll> <68b5a51d767248a71c050110d5faf6c50c964d50.camel@icenowy.me> <5398114b-538c-4e7a-9b36-35029f301630@kernel.org>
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

On 11/11/2026 11:28, Krzysztof Kozlowski wrote:
> Yes, the same for Qualcomm. So I actually wonder who needs the change here.

Sorry for the late answer. The Allwinner sun6i-a31-mipi-dsi host needs
it, and the PocketGo S30 of patch 3 uses that host (A33). Its binding
has only the input port, no output port for a panel endpoint, and the
driver finds the panel from the DSI child node with
of_drm_find_panel(device->dev.of_node), as Icenowy described. Panels on
this host are described that way upstream today, e.g. the PinePhone
one in sun50i-a64-pinephone.dtsi, without a port.

The S30 board devicetree is not posted yet; it will follow with the
panel as a child of the DSI host in the same way. With the port
required, it could not pass dtbs_check, as there is nothing on this
host for the port to point at.

The Rockchip and Qualcomm hosts keep linking their panel through the
graph; panel-common still allows the port for them.

Thanks,
Romain
