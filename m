Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996611;
	b=aXd8G88LwPfZs37CXDMUhMXOxth8h0iXiQdW2Jrcs+i6V5EyWaZ6YyLqlmfzUVZZuSHk
	 9mn9jnzMUh5PvaGxh/kdRjcSLSsnsoetLQNIYYOX66nhxMxKasV9EJtpKe03LCpP96fj5
	 22wuLBb7PmLjUVP0YOQ0EsrMXVnwzHSmeIWM+UtElh8ESZggV1gaYihzlWckq7tKtJ85l
	 iQSlV1+CgPK+BOBYUWNlupXRBBGtMdkqR7FRp2+5pI1169UbjNfmOSKDx47IoOjunDZzl
	 TvSp2dPW0Ru8f43RU9fwoP7matgw8LrqDSG+w+fkBOQEhx+dyupcPP5ztUSfSMNt0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996611;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=d3Lp339xGUKiUgkMAnA6h/LaXCfzMMoAt3ITs8PoYTc=;
	b=cvk9JVwDTEhdWqfLCPRTBnZfOpTIVOV0WiAMjPXoA8UIwzbhcpsGUMmICudiDQ227ilH
	 eoqj1LhfuzbKAddpvSc4U1C4ogM5iVoYrZFpePqHpH1dPppJDgkz1//r0Bz3zLaFM3RZK
	 rjs3O2ZUkwi0N9WqcsB2ap8LFxc9GeLVHSf+bk7YVK8+Vi2kCrrkSr/52ATzF+pnWTJB6
	 cn2Dza4fXKKhhSiSvPRelCJ6uglyLM+9Bv/CMesxpo06QaN3jEo6n1sooVmlaCYRTcfBK
	 qtdAtTyUNm9UA+p2m0Syw71nj68gs65NwsWCq9+q59zaEE+fRM6CJQIk8sEOkqNXD4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZssZi3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD20606A329
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZssZi3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE0E1F00A06
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996611;
	bh=d3Lp339xGUKiUgkMAnA6h/LaXCfzMMoAt3ITs8PoYTc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NZssZi3BSAOtakGcKLMm4yCuu+nmrBYB5XhJWfWCv/FmnBE0xkq71PRomdWO0jG8x
	 sOxYwlMG40n/MwZ30N0ybUPSgBhFaedyD7/OU87gXzzewC9zyiZsomqnaoJAzOIxji
	 8M6acOYIgWzWKJzABbXIlqTQRMx/7XOlV+0UlkV3Q4IqO0s0lWe5sttf5Jd84MipJQ
	 U7JJ7QzE0J4iuAfP1LE8t6g7dRjz5beCUXtGZ8Ch/AhHb2Wo7zR8Ic0jVcqG3n3Dnj
	 LJBENB66ncWCTWEQkiq8zrGsuZupO5UAYfZU6bAQOUwQHEdXLUzi7ch5ZrfGI9HKvp
	 f+0jK5pScGFSA==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso8277391fa.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:43:30 -0800 (PST)
X-Gm-Message-State: AB4q+uGdPyuglmGnjjBYQv9xpPgotlkWohMNSw8ADHB+0i6ArLTHoBe+
	Znb/n2C3WgWnpxhs/an8lUyHOHJecXO4U22iH08OixtF9N9uvTFiWyukYUD9Z1l+QDLW7etQZjq
	c3RV+WpgtfFZHc8Q5rI0YkewH2BMgA38=
X-Received: by 2002:a05:6512:3f10:b0:5c3:3b88:33bb with SMTP id
 2adb3069b0e04-5c505462068mr641057e87.4.1796996609747; Fri, 11 Dec 2026
 05:43:29 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205165253.4264-1-25031212351@stu.xidian.edu.cn>
 <sashiko-outbox-251752@kernel.org> <irx4ye4pabhmrqzmmaxoxugndrhpwnasc3zzjh2kvq567h5evb@ikhp25gr6vow>
In-Reply-To: <irx4ye4pabhmrqzmmaxoxugndrhpwnasc3zzjh2kvq567h5evb@ikhp25gr6vow>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:43:16 +0100
X-Gmail-Original-Message-ID: <CAD++jL=MyyecUGziGZ-Lm+pEb1TdQsbnE8qvpnM_hm4mFL_6Wg@mail.gmail.com>
X-Gm-Features: Aa3M54pe_1hmZ-r1U780jJ0jOThiBbQvlbaI8zHFEWxTbh54G7iClHVc4clbrOY
Message-ID: <CAD++jL=MyyecUGziGZ-Lm+pEb1TdQsbnE8qvpnM_hm4mFL_6Wg@mail.gmail.com>
Subject: Re: [PATCH] gpio: viperboard: implement .get_direction()
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, 
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:30=E2=80=AFAM Bartosz Golaszewski <brgl@kernel.o=
rg> wrote:
> On Sat, Dec 05, 2026 at 05:03:49PM +0000, sashiko-bot@kernel.org wrote:

> > [Severity: Medium]
> > Should the WARN_ON(!gc->get_direction) regression be fixed in gpiolib
> > instead of working around it in gpio-viperboard alone?
> >
> > Commit 471e998c0e31 ("gpiolib: remove redundant callback check") remove=
d
> > the !guard.gc->get_direction check in gpiod_get_direction() before call=
ing
> > gpiochip_get_direction(), exposing its WARN_ON(!gc->get_direction) to
> > normal callers such as sysfs direction_show().
> >
> > Because get_direction is optional, every other GPIO driver without it (=
for
> > example gpio-da9052 and gpio-vx855) still hits the warning.  Returning
> > -EOPNOTSUPP without WARN_ON in gpiochip_get_direction() fixes the core =
bug,
> > leaving this patch standalone without the Fixes: or Cc: stable trailers=
.
> >
>
> Sigh... Maybe it's time to accept the idea of reverting 471e998c0e31
> after all as it seems it's not possible to reliably provide
> .get_direction() for everyone. :(

I think in theory everyone should either implement it if they can
determine it from hardware, or just return what is indicated by
test_bit(GPIOD_FLAG_IS_OUT, &flags).

The one valid case I can think of where the driver actually cannot
return this is if the hardware has write-only direction registers.
Even hardware which is input-only or output-only can return
a constant.

Yours,
Linus Walleij
