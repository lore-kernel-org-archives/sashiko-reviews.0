Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458738;
	b=0eWVlOp3xem/goK9sLvgLW1KWfhyQVf8Zxmdn3Ab6Fl0Act+5kgR4zDuTFOvky542RmR
	 yG3damPRrSZBP36hQn3OJE/mmmRPouupNHqPUbYqaXQb6BT5wo/KFEwLaz9s4CrOybBmX
	 7Z25hnmB9CuFVWhi2mydcd4UJ4Zyp8FMlQ2R3lhrsaXiieHioGIOaqH60N+V4nsOr9REC
	 bdRf3pUxsV7HpGI/5kqB+YheqeDCmLXF7NwVb0Gset/qxVh+s+bioE0JShx9D4UrA4Lrz
	 ttDUcS4/RBOIZbz8BrwJ28dv84u0O8eSjhRJA1HscvFAJ22kl82WBt8uJhy3PCOgVEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kPzcN3uPy67davDm9woWxP6Lp5N9OC29fY2FDzdDJow=;
	b=J79TMMpMf7+AVQqWFZhqVHjjEqGhzd1Wmr3O8oMV5xViostu1l40ZC5okv4agNMsu6MK
	 9cCSm+jovbeKsgJ3C2sOOCVqXMf7gYnxaumCZ/iCdPct+79dTeliz6QpvKlvD1lIPLfXj
	 DAl3FUttynbfg/adbeczBbx24F+2P5z/Nt3NlFxpasck974zZ5ZvDP8NIU2cThCUHqzI4
	 F2zZUd2hkHLivC2tiBIwN4fSD8/otS9tREoBteL5gJMsUoKeljZXQPYM6/zKN5M7yruN2
	 STL3re/NEEBHv59jcD7yrTSd3FeC8BBYy0u+fGAgikRWEM1e/rhzdm1OKbF/3zoF8gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jm5oOuPl;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5863606A329
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 22:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5863606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jm5oOuPl
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so55540a12.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458736; x=1798063536; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kPzcN3uPy67davDm9woWxP6Lp5N9OC29fY2FDzdDJow=;
        b=Jm5oOuPluMoOY6Pi03wwlKNNoCTmbetTR7lFo7vgJPXTKr16JvgtCxQZaBhFxH2wPU
         SD5Zc+VDTenpTpdzowafxYJJqB19KRcNrMwMOl2LZP+oEiOAcPZIofllFCboW0rNcSsL
         ohKtKiUnzBmbeTKs8ei2EyjKlwtCqMC5JuKoJrRLflnNt5TvUpPXH5f4KByycz5PdH3W
         XrVf6WnVNd9vRb8TaWD1BWuv1YvBOKQJY+G4G9kjTg7gC/OwSLoroDN3jdTzF405dsVH
         Dm+9Vzoa0Uzk7vABL5Q3FP8DSMXOx1Qh6dubxM1JGTVP1P7tOQUtwx83hLl2jCqUdivS
         OE8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458736; x=1798063536;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kPzcN3uPy67davDm9woWxP6Lp5N9OC29fY2FDzdDJow=;
        b=ex4CTP6xEvhCOtTqEaU6zmOi04q/17hXO+SUmCgDuYSjhwFIUZy1tBEaW96uMRqgfb
         ga5CFdgYL4uFQz8gKU4DZ9FxnndizP6FVRn9eDPXfWnkzArlZiRi2bn9vZmxjd9GzAFP
         8S+qPYq717NghMDNmEP425LqzimHAOC1Mfyc5pVQl+4IWI/RnvWg9NUWd7J6eTTnV//y
         z2XaUx5k9/eHdpLg3IUU4xNcnnmhAYJ/OS4G/K7uWUY7bOtL6Su7p8o8eUyRNQmLwf2Z
         /SGiUGy3EjhnEPD4iCX8ibTDuQ3mRdsX/2aMVRMy5oUz4HCMjwRKAqn3412Yfg+phPWJ
         9GIA==
X-Gm-Message-State: AB4q+uHRImIkSxVOZ7iQwnNHNOb0iowR5zjmb+4yjScMlExAfLvZXkhR
	3mdEWkPB1Q1ma9w/8xX+AjX2+dWdqiUtI7MXAtFpkyvnL5hRIkz/HCpI
X-Gm-Gg: AZFdTZfLOywiyODMWoY9Jr9q573el8hPJDfDQJYb3a7mpaDGqcmpBSbeOp1RirF4Rfm
	8cPN88iR9kWlhIi/icSwchfaxm79Gtq/MncJvemuT2VKxMS8cTI6mhRKjzcxOHuiImBpCDboGCJ
	nrjjwbm+lxTKAOcnIFMATCS/jxqjT5iFv+JB8w1+0GTWtklbntgbH+t5gW7VNIWgpgQYLQaJF6E
	z7oKtLAhPXt0wm1DuZ6rH0eqHZA4zBzvjQ7E29KraYEpORHDs1LPtWyKQcPSJed9RLLENOrRf2b
	3CmgrSO04ptuy7X1vBmogHRaqv7aXhD0MRQjpjeyUfv1k7Tm+XAlFxuCoBv8MFgHtnoj1VvtVcK
	C35GZW6jWLHbUZk2HQnHwpm4nIlED+tShHV5a8tSwOTF7UD8pWfcGcFLO0VBTKbGvsI1qMQZ5NY
	518guvWQFM675jx5XZOO55yahm+ecvBD0rKsz3uqGTlKb8QUk4VkElTOS/L0fCNu2dHeTanIqeX
	MtBIkatRtSMCDyD6Y5yeAgmj2QHDfFh7zUcjCYZehwFiHdURDhKGEXOH/wJU/V8GjfEeuEdd+Iz
	WJd05dbUyX/+e5MUWQlUxu4JzyQ/aWd2zzqS9xxnWwjzUnzQ
X-Received: by 2002:a05:6402:4416:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6c932e3ab30mr2996060a12.10.1797458736197;
        Wed, 16 Dec 2026 14:05:36 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm2328427a12.28.2026.12.16.14.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:35 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed, 16 Dec 2026 23:05:35 +0100
Message-ID: <20261216220535.320228-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179720079183.3136.17404365504694514561@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-5-wafgo01@gmail.com> <179720079183.3136.17404365504694514561@kernel.org>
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

Thanks, v3 changes:

- [Medium] setup skipped without error: the result of
  b53_serdes_init() is checked now, with a warning (e.g. when
  B53_SERDES is off). I tried "imply B53_SERDES", but it gives a
  recursive Kconfig dependency with "depends on B53_SERDES ||
  !B53_SERDES", so the Kconfig help names the BCM53134 instead.
- [Medium] no link change reporting: pcs.poll is set when the host
  has no irq_enable, and on 53134 pcs_get_state reads the link from
  the SGMII status register (page 0xe6). I tested this with a local
  in-band DT: link and link down/up are seen.
- [Medium] neg_mode ignored: pcs_inband_caps returns
  LINK_INBAND_DISABLE for 53134, the SerDes is forced to 2.5G.
- [Medium] unchecked reads: fixed, every
  read in the 53134 setup is checked. A failing b53_mdio_read16()
  that stores an errno in the u16 is an old problem of all
  b53_mdio_read*() helpers; I will send a separate fix for net.
- [Low] disruptive pcs_config: the sequence is skipped when the PLL
  is locked and 2.5G is already forced.
- [Low] serdes_link_set: removed from the MDIO host. In the in-band
  test it powered the SerDes down on link down and the link never
  came back. Only fixed-link carries traffic on this port, b53 forces
  the IMP port up only there, like the vendor driver; the commit
  message says so now.

pw-bot: cr
