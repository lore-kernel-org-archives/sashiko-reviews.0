Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158698;
	b=t1kkSyLrQ6VN5AGDXdE0HEMQuFCs1/TaSDnwLvEnHVuB7xmQcbE2pH14ObOzpJ8DK6Um
	 zyovzfg+upmRhR9BjU9LoCaoG3h47/sFljL1bYrTZ0bBorvMnDktufI630eDz6WHRYe8F
	 F2X/MLbSh6ELEF95IT5wckX3QUU4XaAisMoV+us8/H2+AEQ8QDiCCQGM2oVK8b9tBwh8x
	 NMX2aowPUiNcqlfOrn2Ym9sDUqoRXfzJxjWBYYaJhGmQwpw+A4N9MQKTamnp7bleew1p/
	 s/aAwNZ8DywHgtPSherw+1QMfSh+Pr4dp8twX6BWxcgOvuvK7w6LgkVLoplxAbxrtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158698;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=t48RFkhFeFuTs8/JYeLIeOsnYFQA+DO+KlMuWiHCTCY=;
	b=om8E/3gw6tOSoLqLIDKHE7Z0Iwdp0Mp6ntrQvmMatQLCACXPCVnpZjNao8foeU/zBWsm
	 sP2zByhvLNIh8ERzuXVuT9p7aWznJp7Uat5RjGXp+oAzHJHVHOR0BCZZip7L+nPF9nt+5
	 fLL0ikFeWDn857qB4Z5GWIRCLEWIzF30Es9RTJ1cJZ0riaPFykWI2yMe8xraBHVActx8s
	 wWr1howCV3K9Oomyzq90bkWisJrXF5ZluEP6E/V8YEldjbivtq5K13kEAE1pDgurnIjM3
	 LPniEsPa/efhdHXec1CDE6WCuGpGuPZA/1017ScvVke46isLIibyvFBxCGzFeonyjCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqzGg+ry;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB4B606A331
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 20:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqzGg+ry
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ADBF1F0089C
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 20:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158698;
	bh=t48RFkhFeFuTs8/JYeLIeOsnYFQA+DO+KlMuWiHCTCY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CqzGg+rySLQvTXNQOW997pDHah+Qk2Ze90V/LjNshs4oi+BBygY3JDrk+pOi0FJTk
	 8eNz3E3df3gM9NbrxGr7QULC/ZiicSTrbkoND0N16yd9gHLauv1FjabbCldIVgCgSm
	 +GomJhX3qQbGc6gZChQDGNA6wBlSkKRy/mymJTJ4QaJWKO5Wvw6uRlB4Aba5YU/y7W
	 8FYmyq+0BeADPQEFAj5EPNUxRq1BhxsPacEfjD8Ft9OyU+1fUwOLsRM7ukVnoJ6POd
	 lCjbWvdrIFGAtleDzffVG2PXofoMMbFiXbkLmYXlzj2b0y6ORH3YkEs/LYKi3XfZhb
	 quan+OHy2fTdA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c126fa1e3aso1144936e87.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 12:58:17 -0800 (PST)
X-Gm-Message-State: APuU4Z+3Hm0Up90tKPXg7IyxMDQm6d4aO+FVmhStdWZG9aipIjW5JBLB
	32+wdDVpaMvSuzXdsDpknRhb3JqShyYXkH4KKGnYVv62tec09deaIohVJwXvLSH297eR6XeZOfh
	5EaTAAhZVWz0IRfBQ7gy4/MUOZbmL9bY=
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id
 2adb3069b0e04-5c1bc6f633dmr11845562e87.4.1796158696796; Tue, 01 Dec 2026
 12:58:16 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261117200423.19561-1-michael.zaidman@gmail.com>
 <20261117200423.19561-4-michael.zaidman@gmail.com> <sashiko-outbox-219595@kernel.org>
 <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com> <aad705560d3d562f7ad7703092433a88@gmail.com>
In-Reply-To: <aad705560d3d562f7ad7703092433a88@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:58:04 +0100
X-Gmail-Original-Message-ID: <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>
X-Gm-Features: Aa3M54o5wlOoOQvsCuZKTKgleEE4lsnnPQeAQS-bTbudjXkp--wbEXjPpYw9MLQ
Message-ID: <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, 
	Michael Zaidman <michael.zaidman@gmail.com>, linux-input@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

On Mon, Nov 30, 2026 at 5:35=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> Yes, kernel/subsystem/gpio.md in review-prompts would be the place for
> it. It already triggers on gpio_chip usage anywhere in the tree, whereas
> a separate pinctrl guide would not load when a driver avoids pinctrl
> altogether.

I don't know, it could be a mux between i2c and spi on the same
pins and a GPIO driver wouldn't trigger it.

They could appear in MFD but I think Lee would immediately
see it so that would be safe.

> That said, this rule is not really documented in the kernel tree either,
> so neither humans nor LLMs have much to go on. If the diff below matches
> what you have in mind, I am happy to send it as a proper patch.

This certainly makes the kernel a better place!
Send it to Bartosz.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
