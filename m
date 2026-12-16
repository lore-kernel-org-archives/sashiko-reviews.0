Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410374;
	b=j1varZ+Foq7aoPtw8UUF67fKisxY1XQp2edaDFR4wbNt6seE07jZcbqhgsWm0hgle1ru
	 sRCD17h5mekEoeOg7/5j6WNhqB9TyTbKTYuHTgXlSbUPS7lMVF3pIKZASUVlQblV67S8S
	 0SABMEg4b4Wr8qY/YZVSI1WC6rvA/hwGn/lrGaBcrcaZAej8pylhIaLIms6ftb9VWUkzE
	 JQ1SeE1fURof8vg78S4H2LyDCJuIHLluGm4FpvsTK3RJ258tt+o8V2wqnLOkUDWRpmIl/
	 oMn7wiAzMYsmwUC9ff30xTkIAHViSm8X7919/6DnU8i3k7f0r9xY+20lTncLo2wq16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410374;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=K3X1GJ96WFDV6R22tasxFv2ROIzykijDOEtBeAg0ksg=;
	b=4+7N9h2cLPRgO33eWpZnsUiublLjhwUsVoDE49cvpN+OHD5zH4ZQxmqVOILZG92t1Le3
	 tzKFFVV1/Td8HT3mNCR0iT/j69Qc17NAA935jjvc69exDoQrO8RJ7SiCxAqNonnwQz5Gz
	 WNac4cVr7x8I2lm7z2qtbq8hvnnMEiP9AsfsDNe+ycvRXnfOzUyakj/PK00Lk+vBGk0sa
	 f3v0EoUq9ZSQdcnSLwX/sHGt4ZkpEFK6w4Rm+H86p3i8PKKIq8c1wS1eS2sLQQV3eerOi
	 Mp9wt3nLs1nOwDYgiF697w980JtaHIYJr4icccmZ57QBRwy6aQwDhr2jc/foU3MWfsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANs17sI0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CDD606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 08:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANs17sI0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6813E1F01567
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 08:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410374;
	bh=K3X1GJ96WFDV6R22tasxFv2ROIzykijDOEtBeAg0ksg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ANs17sI0hkkau+huwfCAku3Mgmx2W8mTcNnl+59UJTeQw2//UuyAOc/KdosWpJpNQ
	 bItAeSCKICpbwrEDmNiYGJzxpwhsPMZu7BqLF5YvBSehIbt14XXzaGJvfmL6EoQV/6
	 ySi9q4pE1mmQT5F1Lj4qP+GcOkEVzNNkleZoIpPwnZliXsvd11TQm0tfarTUfI6ppz
	 qirglJ0dyUqBVwIQMNeNKAJ5TmfEh8ewu9e6lmiJLGOLQqjVx5hApOPcPTsBI8vzKa
	 usSFDWo9TZPgw2asf/Tub8InXKwo3MT3ska0R0hHHvdki7+K8zhQ44324QRPL0+rXn
	 HfDJyt6ToBUJw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so14735861fa.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 00:39:34 -0800 (PST)
X-Gm-Message-State: AB4q+uGcwUV0Ksy0i5d12TVCDf9VpjQRJY27uY++/whk6/lwI9asoL7r
	eGGTJd2NhYQb1i/ErjfBp8xrFG5dmiGfA2q4uoTNKOdDcL9R0KDE6mLwTf1qSxun6Uv3kNSgqIh
	BQ5wGedySg9hZf4/t4AURjFt6KGDbjtI=
X-Received: by 2002:a05:6512:b92:b0:5c3:a4f0:a71f with SMTP id
 2adb3069b0e04-5c54dbc58b1mr387007e87.9.1797410373234; Wed, 16 Dec 2026
 00:39:33 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214093925.367529-1-mwalle@kernel.org> <20261214093925.367529-4-mwalle@kernel.org>
 <sashiko-outbox-268232@kernel.org>
In-Reply-To: <sashiko-outbox-268232@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:39:20 +0100
X-Gmail-Original-Message-ID: <CAD++jLkUN34ObJ=DhF1gbpaG3xt3qOZtx8PtyJrG1u08p3R=Og@mail.gmail.com>
X-Gm-Features: Aa3M54oxKARIk5F67hj0CKbhkaOU9ZP4MMNFRswkQ9lprmlhKnr_QTtJEC0aZ0k
Message-ID: <CAD++jLkUN34ObJ=DhF1gbpaG3xt3qOZtx8PtyJrG1u08p3R=Og@mail.gmail.com>
Subject: Re: [PATCH v4 03/14] gpio: regmap: add callbacks to handle IRQ domains
To: sashiko-reviews@lists.linux.dev
Cc: Michael Walle <mwalle@kernel.org>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michael,

On Mon, Dec 14, 2026 at 10:54=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] gpio: regmap: UAF of gpio_device in remove_irq_domain()
>   teardown order
(...)
> CPU0                            CPU1
> gpio_regmap_unregister()
>   gpiochip_remove()
>     gpiochip_irqchip_remove()
>       (external domain kept)
>     gpio_device_put(gdev)
>       gpiodev_release()
>         kfree(gdev)
>                                 request_irq()
>                                   gpio_regmap_reqres_irq()
>                                     gpiochip_reqres_irq()
>                                       gc->gpiodev->owner  <-- use-after-f=
ree
>   gpio->remove_irq_domain()

I suppose this is how Sashiko tell us about all data races so we no
longer need to rewrite the kernel in Rust, we have Sashiko as
borrow checker instead.

I guess look into it...

Yours,
Linus Walleij
