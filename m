Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795883353;
	b=XwmKb3vzeE4wZXsrZ/0niZZo+LHy5I5Api/UyPRQtgOMvC6So/IRQlAYiP1a1R3cpzTg
	 YrBy3esYIlF0I455RhS4lmewyJBcdUYpMkbXb7EXGNXsh3OSfkg47DU7D0WDTR370rTfv
	 PVLHBysIEBeQ8xAPujZCpl7szSL0PZu85R+80o/Y4fRkT+wSRqu29U6iI0Duhk1BRtV+e
	 51lDq1HOgASdlz0RJn0Vlf+8OZNw2gHtubn3HsWXWKUIfDGvwe+xcvRGmEBX9e8qTplKU
	 xbrHAszLDttid+6lHey+Q2TsdC98m/A+Ja7fTJwpkCF4k7a1QgA1lkE/FMXkaP/xoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795883353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DluxFtlMNRoUKWvupun2bed9YDR+SDe6lRKDozU0OjU=;
	b=xhroayd5kXFcGQgwaz9iR1nAcEM21bc0SyBL15PNSgp2lH4faUK6NDJge44kA86Rontd
	 d+Ucyv252g/tLbNTJfxRbRBA/4IlHmlHwQd+rKoEwgSrjcMVnjI7FFeufXAux3QGgboOw
	 7Vg8phgsvJnP+wAiT2B7VPw/fbKWpoG/2GT+K3AliwZl1jydi5PohI89P6DbX/8F2xVbx
	 roZu53OAp93az2I9lv02fN/x+oDwMqpf4IENhgABkIu+8EmH5wTNojE7JKz1BFQLU9sNG
	 Vrn4jKnRx7EZJ5AOiGIpDIwHZW6p7gbAJiK5NsQLrrK/86xCoAqdZuOpOswQipJ2y0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVeV++Bo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E885A606A324
	for <sashiko-reviews@lists.linux.dev>; Sat, 28 Nov 2026 16:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E885A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVeV++Bo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso64487435e9.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 28 Nov 2026 08:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795883351; x=1796488151; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DluxFtlMNRoUKWvupun2bed9YDR+SDe6lRKDozU0OjU=;
        b=hVeV++BovE2Y6vs+mZS+gUaPsutc7cW5MCIE6mr76kIdgSm3N83uJ7rihqABsu0LhS
         pN93imKGfQRGN5b2RDzzMYZSSvdEV+N5wxG4/KCxK4hJvAD0mThK/VdyYIkumykcWe3J
         OgHLixm9LVrcvXvetUXenXraqZglisnQ0iK6VYLluPwGYxj1OhGeYyvIRToZfIjXqcQp
         tWqTkohwa8wJhgBxcbON4rzmujD1BN4eyRRxlDJ3AwsiB7k8NthuakL7wzIzUysT5WWV
         vB6zRT0h3ryTJBCm9agH/HaxF/MzsE6pGhYhg4oHkJFOJ3UxaYSUGA89fNrRLOaYyWRQ
         iyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795883351; x=1796488151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DluxFtlMNRoUKWvupun2bed9YDR+SDe6lRKDozU0OjU=;
        b=IJonWzwuRzu2Er2aZH2gi+Dq6O9KtdDL65fp06WZu75jXpkM4qKh/SBFeauoyDourn
         XDgrFHaBl4/gpFKqphPWqRULiY24kvaiOsrSYPaVDoa6UpoarC5rGvVZfpHNd4hCRrKy
         rby3kje0Mciz2TrhE1EXRbwtUduwDag2BFGNB7ZAimoehCowkrE8sghJDSNPL93Y/HuB
         ji4deM3Nq5DM3BtQhqEog9jhT3GnXSQ6xSfnAKQM+gWjVNKNnG9hcqT2f7xuMbNdP8Vv
         QILZH3ZS9eB5tSHvDlOsDEdVIRaUUSXMjuDhkCvTdDtUvf7J85DE6dN+u1pouPzGhQOD
         xsyg==
X-Forwarded-Encrypted: i=1; AL+hErF8E7hZNTXo/ql216DfcGlOcMG16ZieHC5reVDs7PyLimxX83Gt31ZAuEjFNme+BCOcvdpSTs4Mg8KJib50rgI=@lists.linux.dev
X-Gm-Message-State: APuU4Z94ksydtIKpQiyHMZDmPz/8SThDsGOo4pcOZqm7QFIfrzVgL86l
	/2dgUgUVzMC+8RpyOUfDaZfbXxdbs/sTmWJSY6PiDOgRrHrRrEHntUvT
X-Gm-Gg: AZFdTZc/MRrZicwIbEYxkmh3odoLnAUTQLe6yLUEdET4goQNrl/5XaKg5KcLZNMSiWs
	AQ3/uvDFAdKbNSvOCOnPV1OjfMKvhZ4l/omI3DruqiUNQDTovYvDvyr1mPA6zefryNNwbTvDVbq
	cAzKQQOlwiPVIwy6E58haQWFj4HSFEzGEOxkaKAdDwai+CuGiDPdAEu3px11a0ZwhMc/Iv9XTT2
	tQf4ruphWIGFJZhhVvivq35IXxZYD6LsjnAfl8CpfJnCzrDO6nO5AIowkoxZnCV7622nDuVTENp
	SR400WK+AxOUoQH88a4QHL8Qdbf3CmzvEiZEFhcejm4e+2LiTN+L/8TV9EA4j67XqxrDB7OsXUr
	waTCYLKGwajIOWWtEZg4LO9uUiOlf8tTNa3By3zl4wmy2HOZimVYml04o0HmSlKX1nIi2Kx1NGe
	AXDEV2HYYZXOEEWs4BIe01H2Kp1dB4HA/HoVKJLcEjA1NKwQI1O6huZVPfgZYl9iHQn2GZwCexq
	Hxrzioh512xalLmnprNJ+A1wx4fYD27DcGXYn3Gbi1Iu3JFJyR/bv7UAHMXlmX+CMBvycVWGGBC
	w3rqhpxb2y99Q7TRttwPGgCR2y/PHyQ8cXQbflD7xT7tb6cCCIAWJ+1KT+g5zf7fDs/ndiMVQ+2
	G0uTP35vDE2MlN/smB/gEKviC1YZAFVkWFuTB1WD4v8mnaw==
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr541316905e9.12.1795883351147;
        Sat, 28 Nov 2026 08:29:11 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net ([2001:861:39c2:e340:7966:a38c:a84a:d91c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm748927465e9.6.2026.11.28.08.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:29:10 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 0/4] iio: adc: Add the Miyoo A30 and PocketGo S30 analog stick MCUs
Date: Sat, 28 Nov 2026 17:29:09 +0100
Message-ID: <20261128162909.2534617-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128021144.67d1672f@jic23-hlaptop>
References: <20261127012612.1589039-1-romain.tisserand@gmail.com> <awluLgvMt9BN1Aj8@ashevche-desk.local> <20261128021144.67d1672f@jic23-hlaptop>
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

Hi Andy, Jonathan,

On Sat, 28 Nov 2026, Jonathan Cameron wrote:
> On Fri, 27 Nov 2026, Andy Shevchenko wrote:
> > Why a brand new driver for each of the cases?
>
> I'd also ask whether we expect to ever see these as useful other than
> for the joystick function.  If not maybe going directly to input makes
> more sense than using the adc joystick bridge?

Two drivers because the two MCUs have nothing in common but the job:
the A30 one is on a UART and pushes framed samples at 9600 baud on its
own, the S30 one is an I2C slave that only answers a 4-byte read
(value, complement, value, complement). Different bus, framing and
flow (push vs poll); the shared part would be the two channel
definitions.

And no, neither MCU does anything but the stick: no other inputs, no
commands. I went through IIO + adc-joystick to follow what the other
Linux handhelds do (Anbernic RGxx3: SARADC + adc-joystick), and to keep
the axis ranges and inversion in the board DT. But since the readings
are only ever a joystick, I'm fine with plain input drivers in
drivers/input/joystick/, as qwiic-joystick and adafruit-seesaw do for
their I2C sticks.

So unless you see a reason to keep IIO, v2 will be two input drivers
(bindings under input/, Cc Dmitry), with your and Sashiko's comments
on the shared parts folded in.

Thanks,
Romain
