Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798773335;
	b=G2LyGzVN5sRDTEKlA3WA7UGNPQ/HH54c69O0Lwewc1CV6SfpEroF9Fi7CHnRWnsabnrN
	 hEndPbwHsQY8iGaQ9RG+C1fTSPMweIsWPwLdJytfN7jnmcW3t17YaGSzB7xrqqB0dUk0z
	 UzTJ2xgOA3bG4ReuaPxE4H5p7GDfHAt7zngRnXS6HvT+XVIDNZWWJX2RybI/nY5BjJS4t
	 jHVLYM+5M4aqmtWmYjMuDK3OXYxaHGolS99cUIfrktYjisoYdei3WBCIVT+EApbMgt/X5
	 QOWAbl413CYUzB24DgjaXlLAcovYlrI5Y8Fpj0e/U5AtxvxSu5mvBXBb6z9Ah0O5oow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=cuos2ClIvS3dwkaUVRg7xA1KhnOxZ08Gf0P+fnpuAPo=;
	b=yVrXwpIS3Jhyusv3zF+YVDyBPxtjGR70kSueZp7FbXbn0Gn7PTqHAB/RgkpaoIjmDwNX
	 0YBLlUYRKj3tH9tcFK+boe5+a2I11i/XkmYFUZj9g49lQtAQlRnlb1OwiE9/8aebt1HKd
	 VBKOOXJJrcpK/RzLQ6nuvIotSXGILurWypCx73ancim3cPCiiQB8PIadx6RHCDx8b7/gF
	 EnvPKyy4MmUrNwEAtO9qCtGWe2zL0uY9lpi5lruoleQ7yc7SB4aslx8zE0g7ncN9P4s81
	 sxIZh4BVSZcqpMlREez69WuPZ/46yXbzIcJlDaI21rco25RtZUqLmQ7mpD9EUyC1gyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXaraBkA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DE4606A683
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 03:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DE4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXaraBkA
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c5c708750fso5375268e87.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 19:15:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798773333; cv=none;
        d=google.com; s=arc-20260327;
        b=VwFsYOq/oLBoTXgJ65YT0GpwTpdaXlPahX0Ak3Swx1S3Sd9aaXQBlKujQYy8o2Ytwx
         FQbUOsKIv1dcP1wskR9vAwMvB3fLnLq9ucoUGIlB7OiJKSvkaidJ+WyBHEWMt+AjQtPd
         ouvthdE1jNd16m1YYOV1EszX9pWGidj4KBBmjbmddrNtwkwOzDNAJpU+AHxO5fXrecd4
         4rBYbzfGfPtNbgqJOxIv62LQ2aBk66ZIX7L0R6kyZbFAsc72LjyIsM13XmoQKjg8nyZr
         sIUi5MRSRQK12qBMxDt6FwrF1kWn1xMETnI0qDgSVPqa9wK0SCpnfMBFIUos2cLr5Y3S
         miOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=cuos2ClIvS3dwkaUVRg7xA1KhnOxZ08Gf0P+fnpuAPo=;
        fh=UuEIBvKRIq7mzKoTdrHfg8oBqEUwLmUXvEdzs9U2/e8=;
        b=lX1qwQp5s5zxuCbv5nJcc5kvyUnOutMAzC5Vw197+mn+Nad9uwhyQ9q8iXCif1hzfH
         a9toxomjf/fcvrqz6zN3M2IpDs2goypH9mGPcyTJ58mfgE+yMZ84hkqi8y387uYCTPmR
         SnJbjyX1fCsaVCqMKvn0mCU1F+TKxY5f74Pn4zUGnag67fl/kTudyaLVtGkmic9o63C2
         iAMg+oiZsKLwswkzt7ouXWr9xDlNlEri0EqUQrK5bOpa483N7JXKbdjhlWK0GIsuE5ZK
         AX9F+wd/WsyYnnsBiAhLK4tDxLeq9dpuHjMEF2DyO4rJTDdpAowePdNw6nIT1bBqUpZU
         eB5A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773333; x=1799378133; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuos2ClIvS3dwkaUVRg7xA1KhnOxZ08Gf0P+fnpuAPo=;
        b=zXaraBkAy4IpJ6X+2wiiiJGylEQcTwidQaFuWUicxM6HjYxSylT/NdngKTbxNrclYl
         YS6/WZp7Eqne8Hox0m4AnZD86kMaIHL/BIEBgGosTo7YtPnLjNKwshWesJWs7l5kr/QC
         nd7+k0lMTnrg0yVOILnSRw4BKwIN2sYiuT0IxYdWhUNUjYHA5EEPlF+QI+079gnJAtvK
         ARwJ2UIQ4oHia2vsF4iJ1VkwXisf3qSHnB8jUzDfhPt9SOZpjUGu403xUlL0H9SLPZbj
         E1rqZ8/0CxfQ7CpAyraXvSPiW6S20rmE7d0k+WBWtKSpMxmSXQ5/csSI9I7p6bh/UPYJ
         YqbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773333; x=1799378133;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cuos2ClIvS3dwkaUVRg7xA1KhnOxZ08Gf0P+fnpuAPo=;
        b=TA4NVPmE9fQymHkFpkQ9SlUNr7e0idux9xk6+AsZ2HoWPIDlRZYaL/FdIgqI5CySv7
         HKstE/1k4fsDmyJLIv5Zi0VYMJR0XZmiQ9/heeNyhkgyGAuziapp5jLsCR9VesQuclpd
         hivcfrXcueAAyIibrGzAfKHWgzEVLC6wDKvj2pLn6L8pbFkd0QYdjIxkErXTcK4dLtm1
         btJGb4Ch8XmXpPdv5ils9KutKwi6YZTcLNztnJ9Jo6i48kM3LoYSY5pQX5IQrTbOUd0r
         voJ80Oukbvq71aIYOqmiHDSOus5S7x+4TRAT4LcTnQS292sRbxGAyHakmI1qa0Uzw9U9
         Kwhg==
X-Gm-Message-State: AB4q+uGoeJFjabGbsCdp3BuL4IOi0epwMoriRlCUf4nWDPJoRoIp9gxl
	/HhBSthrf9YgKXFFZueqH10gdkoc6BZMburqWFLZ73wu4iNG/7iGydbRwPhQvOF9EaubIyf945e
	X8Ejq59jdmHCQi6E2Ca2SGHONbO+5Flja+QbyxfxH8A==
X-Gm-Gg: AZFdTZftq1yCln08qlgZcTmh5c8DmSUHYPcJ3N9Csm9m7goqx2dSEEAnNHfn04PDwGZ
	lh7b8p5AfCItS4ZBrsZq38oaVGpFuB6SojqL4fxNrMMGoY517P9Z7Ohh0sy6AzMTsedqwpqzl6X
	U9jxq5lOzq4WHO/OAMdkKGuyEPOyXRbpxJYNXKUFxThjoZoTAvFuxEsDiqu5Hj/oM58c7mZtViO
	H4OaOpMH7Qmy/hAGekHNh0sP9ycRbqKFlnwe23dtvaEuM0SYYpS++zmItr1E1Uvsvi5BEkmsY02
	eo+364SS9bzbcWjVyGBOc+92K16o2bsUrlf00cL77aooMnLLC4YC+VJVNwhNLZiw8BF79O3aCuO
	NSIxTJzAoSmaEQ2sKKwTD7enGRxkaYvcbIcpIlJOBu/2ke5Qu7fYLLOfj
X-Received: by 2002:a05:6512:31d0:b0:5c5:7258:1459 with SMTP id
 2adb3069b0e04-5c5a40130b6mr7326016e87.53.1798773333164; Thu, 31 Dec 2026
 19:15:33 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270101020735.35066-2-jonathanzwierlein@gmail.com> <sashiko-outbox-294459@kernel.org>
In-Reply-To: <sashiko-outbox-294459@kernel.org>
From: Jonathan Zwierlein <jonathanzwierlein@gmail.com>
Date: Fri, 1 Jan 2027 03:15:21 +0000
X-Gm-Features: Aa3M54ocC2dQ11Dkbs5AbWMp1-K0rakgij0DIvfbycxotsaTgTw-y3yFfyoSWUI
Message-ID: <CAP0cSYEywWoJS5fEAjabN09kW3+-8tmPrLeq=-mpg+Xd3ZO7eQ@mail.gmail.com>
Subject: Re: [PATCH] ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming
 Laptop 15-ec2xxx
To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

That is true, I missed ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT. I have
sent a V2 of the patch now.
