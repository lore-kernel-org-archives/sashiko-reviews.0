Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216910;
	b=NrSd1dMUaO+LPiQQV8lXkrw7PrtEi4AHnJbZje0Ha91WylwOlql1RycYkBiNAK5MntU3
	 +OoODSxoik46XKxFxLRzpCyGurs52uQXRElBy/IO7UAPa9dlYvwq7blTCjJptDfzm4oKF
	 Tl+Fflm+EvDkcOuAWnGxlA/a3ensE8AjyoqHT5HmkzJZMA8/nf8gnnbpWrziSz289tGhj
	 IfHBhRZ/PFm5zDQHOFz01pXegDgqQCd8IxqUmMtjOilcNtjY15RxvOuHTXtQq/UMBbYQm
	 exHxLkB+A85oxtEmdpNVUgAE+uY8mmdLWQFG9+USGZXnQS7HQtXgpQHvWNZ9plb6Jrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
	b=dx/6VoaeKFl7+eBQiT1yA+FqbUVWMsrf89NVpqUldE5y86riJTBiQZquNQBpzlE7zPR0
	 ZmQ1ALN1M5P08eHAzY0MIdndgtmsgt/Ubqs9CLplNOTHFWkyUXbjR50lsOqmYBl38Isgv
	 NrWbluaqhbyAJ42yqLcRaJqCvQAqXVaI1xkjnRoYLdQjjq+ZRikp9q7/vhhWxDSeuANeV
	 dtkXWFHB/Vshwi+pqW5Cpz03Sb58W0l8pxnwsGOKT56ouWw1olvpjC9/K4lHfA0WlFzOB
	 WydHuNyVErIkjZWZvXwQrhdYWLo1l9xlOp4MqiM2Ze8qnuPYz5uLGthH4MYeU1H2FmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nolB7ByY;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D95606A333
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 13:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D95606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nolB7ByY
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f14dd53363so11526335ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 05:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216909; x=1796821709; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
        b=nolB7ByYV7znwkkNE2SPVpmdblrelnotHyMpA1zK1Z//ppHsq2/9ZOmtSUA9qqPCHS
         di/nKxWIxuVyuwuV0dgCj9+QqS82jDyRY5oEENE5prRDZR9CJHr6Z81mqx3chbcJtS0w
         Nv7iagXoes3VTOY69EjdMOk0S7q+gY2EBqeMF/9NyTNgPF0CroaLq5P5jScNypgh9WXx
         mToY2rZOUJ9vvCwjEitdpWlLOS346/M3UiK3scSly/3lY01cUFfKVCVNG0PbX4p41FMo
         1mya8toM20a5DY/5c76OFMRAAWLezWqQ+MJ5dY+UeUoYBRsweaJt6yuN1+c27dgMCRke
         uKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216909; x=1796821709;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
        b=FK5iP0c843CpKQF5oUevScOk5ZGpZ5tFUp7we7eKN2IiCJkZDZlEWpPO+agnqvNhxR
         bfriaGoe+muho4bfqFSXETH4btwK3G3qc4ftVkrfdb9iP5VXI4H02Mq8w8EivPT0Fbpt
         XK3gQ8cE8qbU3M01ddhhnab4OshJqbFyX5kN9Jr1Vb3nG4jO17ZeR8wra9jKQCUEtOda
         HeP9bp4um1mHaK0Sw8vsPo6jLHFDfBNDhR4Kpu11blv0M/wRvH9vp7f8xS4O5SaLntq2
         iws9YglpGGmkLN0S6nij7GWLtAfJ2+L0xHWr0UhPcVLhmbCkqnAtrUoqsD60qGeFEVcP
         27Cg==
X-Gm-Message-State: APuU4Z+YKMi40YCamkU/QBcdS+hEQHe1AhCScg4+lBJHUCqyi31zd2Fl
	6T7Vu+gTUwO8RWic9SiCpKXl7yAdneomRHB09YtbXrkC35dLXFJkAhTWukj6dKp4IAZ09oK2
X-Gm-Gg: AZFdTZfC7WVnjC1xWyMC5Xa1tYCfsy4iMnoSlgUkAUTBwOsyNtWd7aHakeAlVzRwp2u
	bJpicRibAxD11/3QYFNrdpND/zYqx9KFizo5ER8FwsrnCSXtADlHI5AvjHo+a19kJMz//Z84+6e
	UwwCRXdvVR+54QQek0m4rU0fV1TdTfg92U1MXzjl2189dEQaimG8NZn6X2o/2gXUxrYUGTWZrsy
	VCh9t7n6liusPyfHIW8zxn1xsZnpZwixkFX/cbXlEBtSGO5TyhjfhNcr0RjJAhfa9TyMVN3W6fM
	JPQNRrsFMtqLGnC2d8lDV03ePV3g+gu0ATG95tNcKASBj/wGGeOcNCP3pwe4KDGS1KD/JBdYvgX
	dvHvncODCodk/8MsLklyy5eOMgVGRl63Qy6reKQpXFq8toXGz55hEGXN6cidz/jw9nKyd4mtMUm
	5cUu8T+hNLFQLh+CZCdu/wWnn+mpAF9jUYdXlHbsMoKEEkqxQ7GyiqXW1U9prSAH6MduRl+qZZO
	OFfCEYV6S4RhrmjVPY/0IwTz2FPB2vgNkNAX+ZcsqLPkD26H5mL7EQkV5TgGU4FaG7ABlr6QYTK
	vWDMi3na2JKij5rqpRi2xfXE7t334I214EE=
X-Received: by 2002:a17:903:38c8:b0:2ef:f555:6312 with SMTP id d9443c01a7336-2f03f20362bmr481784695ad.58.1796216908958;
        Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0742996aesm169976705ad.11.2026.12.02.05.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Date: Wed, 02 Dec 2026 21:08:21 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 13/16] riscv: dts: spacemit: k3: add display nodes
Message-ID: <a6ed335e-dc19-4503-916b-e0e02b5120c4@gmail.com>
In-Reply-To: <sashiko-outbox-239604@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
 <sashiko-outbox-239604@kernel.org>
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

On Sun, 29 Nov 2026 12:48:08 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: High]
> Do the clock-names "edp0_pll_pxclk" and "edp1_pll_pxclk" match what the K3
> APMU clock driver looks up for the eDP pixel clock mux parents?

[...]
> Because syscon_apmu does not have a clock named "external_clk", the clock
> core cannot resolve the PHY PLL parent for edp0_pxclk or edp1_pxclk, and
> spacemit_dp_probe() -> clk_set_parent(dp->pxclk, dp->pll_clk) will fail
> with -EINVAL when edp0 or dp1 is enabled.

Not a bug: the names match the clock patch that Jerome Brunet applied
to clk-spacemit (see the cover letter). drm-misc-next does not have it
yet.

Cody
