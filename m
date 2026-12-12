Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079757;
	b=3lY2Pq9UKtIHZIcWRZI76OoRxDjZK0+20xIPpakd40chTITahiKaZFx1aOC4MFhqYS4e
	 M2nGb5vDH3RW6F7Z90730nsyxkpvxhWTFJFOD2KFxdtdZ8IFIlKKx3GAwn2Xedzqhw54d
	 t3J5zhe32nzK41bCyP6LGj8q0dLzRA76sGzawtUmq5i2j3fSDgLz/BUa3meJRplLSDDII
	 UFqM2/Z9wnNHflbuBIa8IkvzkCeeBdn84Dssjlj6m0JHKs85YKQCUL+Nn7+alL+PxH0V2
	 pNH8O9pJb4qrW249I05w2ilxcXFKltwVZd1zynxe8kJdE5GHd6vq2LRK0Xrvh6rZSbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PiMmu/iWJeGbJV1p+i+iViMLeBZfMfM/E2/0mawbOlE=;
	b=u+iRPLPCji+ihDwwzZI32+5PLD5GKnpiV61XgfWksuVuTQaX/558SLbaH1ZDZjFfX0Rq
	 bC0nYlJQBhVEeqIXsyAe59vSNRhVVleR+pMIiXtspt4kBnoPb3vGwnhOTOK2kvUSmLEkE
	 cWF9u618+ZN6t+nWvk31KYhIF0iXLcrlq5sJbGU/XmTUDz5K8igsGMAoSRYuVrPKj6g6M
	 06qcjBXBlkpsOfINrFAym8q72ICVJDR+RJ4tkDOIQThx8EGxXLmOpK9BI5SR2byZWV74X
	 Bhg8s7oZ++pBoX+D2oKRpyk55yxMrEntOSlCC2j2A/+kg2SS18KoL5Ue/ve3baTNDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BL3oGiY3;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0E6606A331
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 12:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0E6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BL3oGiY3
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5198302d38so255137166b.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 04:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079756; x=1797684556; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PiMmu/iWJeGbJV1p+i+iViMLeBZfMfM/E2/0mawbOlE=;
        b=BL3oGiY3ISnyInYzJdgs8mhzE2/30szb+7JIvbpuQGeTqDsvAB5iBzoir/YtnIMEMo
         dYEV1IBtX2rD72zLdYtHTsGoi0yj0wglzS0BihUV2h7XGnB5SzX9UbntUx8h/cqXX1UK
         HHQ3Joxc+Srufktj/pv9SFuZYmKspkPEvtnSGbiybQS0IStyIiSLqI7D25/YpeQLkApl
         nYBM6Z0hw5XkLG4gz8hsTXjL3TDVY2qUze3J+IdbjK5nr+Va4ZhdJCulzQCVfE37xOZR
         UUmwNYCFV6mI8Y7xXsz6Ac2JF0yefc7EO6sNt3F+0pRzHnIaHvdoft7/RE/ulqppVWp9
         wJFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079756; x=1797684556;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PiMmu/iWJeGbJV1p+i+iViMLeBZfMfM/E2/0mawbOlE=;
        b=DI5RNMUj7XUArXA5DuOxILekl4koucT++bawG/jKxxa2fzFlZRP0Mk0AGNF7ujyuGk
         0/+22VC7Bf1IADUlGuqvW7hsmlPGPB2seKCIs2iADGiYVeVNcvwcMQir/pLRwOLbhlNs
         HrSyla4KnKJpj0cKV99PMLxtUOdWBIpC/d5oB9aV3bNOC4/zhKyJli+TL7JsjF92txbT
         fAqyYvQiBh0l2vktB/TIh76h7cuslgWBHzfoxly+4EHRDyO0BNJzvt/KKY1lpCj1KNTi
         1ZMQslv3rQ3dWqZyLXtVkYIxDKbG9VymqWm5lpBxxBKBblOCPIJV9baOd4IP9LMQbDf9
         hXVw==
X-Gm-Message-State: AB4q+uEJNT04VL7IczSLBEKFVnVuiII3mFDEWfbCHlgPJi4eaL7TTwze
	7dwsBwxfyrGZ3n9IjidCEiZ/tg8ojtB2DRKW/sj7vTQ0IqZmBtp19IV3hSz/iu3a
X-Gm-Gg: AZFdTZeTv1ZbH/VCRaWnYaVUuclUKmxtLQt/v7hDcE/IN2hTQSPxDVPsIPDgeZe6vYy
	NTsh1ve2WbGKkzv4JPwCdCjodFDuUhAANsehI0Od+bO7qbVqdWpnbuHhv0Rw9bU8JJVT7ZNXjhZ
	hliTKWl6ia7hYG0HTtlz9dzgsp5OR5DDdbxEyr0sxQXvmajoHBXGH6mxy87F95UF4LCw/a4I/Zr
	6OMx2LhPXByyjgfby6/NiG/IEoGDagbUwfBQyQnjnEsDI/c1umxH9ow2qxp0Xb7q4eJSb9OYcWI
	2OL+F24Sowc+TQX2gqNPUlEC4iL7yt9pbBrpmHYT/fOlY85wIsGEGswHAPLdLDwY1gy09SufqM5
	NHmIHW1EwdnTTquppmv8G0fPAgUwCDP1PFl/ct9MN/y5z6LxhXLLvqlDNoM1koIylRncIWW6w9g
	fP6b5IsFN6eT5SdBfyWSfpDHoqbkabTQEesZam6nmCknc2r+WDQQyPCXiFIEfm7BPkAunfwaPbv
	1efwoaU2vgDcYYQRRF+GjPrQVNFkDXgByvKy80eaQy+RLMYUw0m5OEW7MT4iHTznydJfgZm80DZ
	s3TevNwA8jbm73beUCkwhUCknA==
X-Received: by 2002:a17:907:c26:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c55edd7e120mr75504166b.39.1797079755480;
        Sat, 12 Dec 2026 04:49:15 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9a2sm194804466b.20.2026.12.12.04.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:15 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Linus Walleij <linusw@kernel.org>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:49:12 +0100
Message-ID: <20261212124913.1492570-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-258327@kernel.org>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-5-wafgo01@gmail.com> <sashiko-outbox-258327@kernel.org>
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

> Does disabling /psci leave this board without any restart handler?

Without more patches, yes. Linus' patch "watchdog: bcm7038: Add a
restart callback" adds .restart to bcm7038_wdt and is applied in the
watchdog tree:

https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/

I wrote this in the cover letter and tested reboot with it.

Wadim
