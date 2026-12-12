Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079763;
	b=jLfZ46nfdr4QMSGIMrIz7/+P8TlzYu43HvmlprxjU2JaCs7S6kulJX3gQlvP0XXuZKah
	 0sOVNMI6tVPwP0UFhl4B3HKviLsfQPUPk25x+JJs4I7MUyVLdxHEZJX4NLGwMcryfdaPL
	 XYiXpe1V0obu6+KS51xN0udYpETAPssa3bGNbLjJVsO7QbdUs3ew9qkadOETy3h40PO2e
	 9x7/ycM5ysTAQWbKGYDf9eva1Jd/MKMwnfGR0G/Pws8s7iAKVFxRa3NW/e0IWNDRkkjGa
	 43kg4ibkqU51lpzhwFpXs8L3yclTSq0JrfHZcY1C4y8UnHrEZSM+gJvBQGLfqsXCbpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lG+8xBAxa8WsrBYbBtbtTYkQ5sUcdqUAEamsQICJtMQ=;
	b=ff5x8EfalMuMG/6hamvWgQkmcHRw5eOIyxbUOjF0Ta1IiVfnKKyh89CloMe8x0zNvt3M
	 pNRtVAe11Dz7Ts1TU4GHW9sUchLUgT62jskqzq+L+VplCL/rDjNpHbX9TBH7Dhrj1vfRd
	 mrzS+AtFWgPbmYvifzDHd76Xfc6cr0lUAdbd8C8O/eYGO6/ynDIZJSbyDdMIXatutyH/+
	 ZGLrBmz0/f01n3JU/+TlcER5kMIhF8NsoOAt0/XLfd5HNYHq/WrkVmTr94tp9jk/mJVOt
	 UUlfjmUIiKYhjXicgS047GTPokfowivkuL8fQx6ZRYjG/RPvyWh2u8t1ekyl8wkEDWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVIfU82o;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F320E606A329
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 12:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F320E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVIfU82o
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so313401266b.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 04:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079761; x=1797684561; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lG+8xBAxa8WsrBYbBtbtTYkQ5sUcdqUAEamsQICJtMQ=;
        b=JVIfU82ovRAsW4sMfaBtSvuR41Z6LKh2hNiLc/wzdALAB8aUMoVra/u+O+T32yg11H
         uYkFVm/L3YxfPWNlc5o3D64gZ7H6oLZiRvsHr5T7zwCoLYeAdHa57vvCy3JPgeD5POOy
         pjm1PwH7q0303aULgtGUwgjNEugsFbWXzbs2S+ddgcra5KXnCTnA+qGECZTBRysysstO
         C8qBnk8qPUK/dynLYIJ2zqyNRpfYgva3f36p4krVedW3ym/jYDJiDt5xWzo7X1wDUIno
         iP2N5BN1NUVR8USuloN0ZwZFZZuBgfRs2+3MNUCtRUxIx5/rnFD8TAIhJIJYxU9Yr4eP
         +XWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079761; x=1797684561;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lG+8xBAxa8WsrBYbBtbtTYkQ5sUcdqUAEamsQICJtMQ=;
        b=18dJldhfm2ndqYLKbFOL4OtH0JM336lQGL2dCIuZkIrofOvTAQgcDFHkYP2Id00n92
         HcCDtkofuUy0jwCJo2Su5tb4NuHUhLWo3d+E/fEiXcsWfEddd8TZvMcvaexoYjCbx33H
         bUAA8G+zkmCOaa8PNXF7h8A/FgzEehRAkk0xHTHzKunZ4AieE0k9KSaSpLanQW9vsRLO
         qC+T7AAUzekv1KtjGw/M+/EO+pId6scDcSPAMw56lPZMQBHu43GwsT/p9sgdixXJ+1Rc
         p22auOc3m8TJwvMAUGjzRkkgwjDh29WdckLzADqN1NkyA5+my3xzzZJdirS91Mv0lugy
         X8rg==
X-Gm-Message-State: AB4q+uHmzXqnS987+hJlIgMzmc94+iFWjn/3cmIH32V+4i56zSsQ7fTD
	IXPUSxpzXJGLr9rdR86ufToYVxXaPizSpAjPIATJqhiljAMqDn5z68ZTKEZfSd64
X-Gm-Gg: AZFdTZfckEoUQRAr2m4120M1XJx6OW47DNI8zSopWRxM4Q+Xl7fzv952TY6WZjCKdeF
	tdzqmxBf6cIhbQ3V+i1ySVIVgGs5cxycCDcURySiY5kqAAflA+5LtOma7a/exckkvyoui22WWvS
	Gj+9e2g7o/vFppMebMYdSI5FPqi9tf/Cws9rvQyoi81W7BBM/QjWp9Hg8S9VpH3SzNOEndFDSf0
	ukdw/H8mUfMng9C6U0ljOHZ616r3V/9rOYqwxTWFT9bcf07EjWsBxvMPBHEU+YtME2X9BgbrAc9
	IFs+wdQOa/XXTTnzsYf3108id+XO6Pi4YPn5z0aFCtM3d2eBXy/ubwvlmSE5tr42/mB6+EhlYqO
	BY+JkfrP1zvYcLnxS5sVFg9GK3kgvV1QraTYhfMpZYgR+hnvDU0UmwTYWXO8U/jACVs1idQPDWL
	4q2zEULI7Zrjn8LrN6l8kRMk1w3Itkn5iV6mKt2RCDENtv6tIFX8Yq6J/lJItuEPCmvPei7Bu2r
	JCx7DqhHcX1ufhQlxy0CesK/3su4R/8lrmiutFFtBg/ULruh203zdZ3ZJMBib86M3Mvg6/z06Bs
	98cN5WET1R7poCniMnTnR7S01cE=
X-Received: by 2002:a17:907:3f16:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c55ede12ef7mr99014566b.39.1797079761242;
        Sat, 12 Dec 2026 04:49:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae9e9sm185291166b.57.2026.12.12.04.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next v2 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Sat, 12 Dec 2026 13:49:17 +0100
Message-ID: <20261212124919.1492615-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-262107@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-3-wafgo01@gmail.com> <sashiko-outbox-262107@kernel.org>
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

> Is b53_switch_get_reset_gpio() called too late to take a switch out of
> reset or defer probe when the reset GPIO is not ready?

I keep the order as it is. The GPIO was always looked up in
b53_switch_init() and only used by b53_switch_reset(), also for BCM47xx.
The patch only adds the DT lookup. The reset-gpios property is for
resetting the switch, it does not mean the switch may be held in reset
when Linux starts. On RT-AX56U the bootloader releases it.

-EPROBE_DEFER works: the switch is out of reset, so the ID reads and
b53_switch_detect() succeed, then the GPIO lookup returns -EPROBE_DEFER
and the probe is retried later.

GPIOD_OUT_LOW keeps a released line released. After the reset pulse
b53_switch_reset_gpio() waits 20 ms before the next register access.

Wadim
