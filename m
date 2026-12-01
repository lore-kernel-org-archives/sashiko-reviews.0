Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114574;
	b=wCVwCoS+H41rEHyif1KHaEMqyb3iDNQFx7AOiYf8Nps9HbkU9RwmzN1r+oHb+qTOKYd9
	 JOr7Asl4QjQEYcoJm31mKP3LZ1akFSNFY3QqVqhRfZWC/0RAZy0SzAgRhQO414kkbEawY
	 +IsaeK3rli3mL/Na/RHhttjDq/uI9mp611o/4z6GcHDbGS9CIbQ4nNn745rXRMpUP05B8
	 AR9ruzfzpu9SOnyaqqGyXufQf4soApWteBhyIc3UKDX/Pp80770+nZPxF1PWWHUUbX0qm
	 ZI7WlERqLxZGaqwckROnrF5CZXPDHo5MoKWm4udl1KymCpeBU3MX3t0an6iVpNcxL5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BIMjvjnpMQwB54GydYm2zhzl6iwLdqxsuko1tU2qNMo=;
	b=T/h0C4V2ihF+CxA7+3qh9rOz/y66P8mmHfzBRXikt4Kzg8EGxL21miHmYLUjLbvpxwBy
	 19zZ/M5Wdrs6vMk532TBZmju6qMR2YqTDBh3/9DL0vMiivpDOtyJgxI8cFKkC2DJVCe69
	 nRBC7ItqUfBBvism9OWw4Fb2Q+rql5utQJkHl+39yScI8eMRsCwFTxsV8Cn1Q79atcPFy
	 vd5J4mI8LyZDs6+kYnGrrc5ScJfa3O6tVxFtNULqVMwPWtwE39QKZmKX3i21D7eH75Sqz
	 FN3V7kSbLjCzCKGwRoI0J5ukwzKQZTXhQVXGq5WuMP2A7xXfL4doUduPnSqMHxpMf/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=poVxDkfa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F5E606A320
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 08:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F5E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=poVxDkfa
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so199854366b.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 00:42:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114573; cv=none;
        d=google.com; s=arc-20260327;
        b=KDKwsE/Su8GUJlA9wmIiYtCkvfS3Nz74qIKKhyFp30OYht+qtx5pGx22sC1Zy7vBHp
         9aCwQBlbDWjxodOTtfYRip4xpdpmv4eOIaTXrdbZGKkH06jy/qMj0El21iFcycnkIO7M
         wPqUapEIOHB1H+JA1vY5CHBWfdT/sCGIVgNF9fHXJFZ1zcZ3pcwaPO7RBRtlRQVfSfGi
         dly7I5MqXD6qMi1dFANqyy0AybA+5WNYkuP0YUZQFEZq4UUzz19mmCldDB/CgtbY1SvF
         iQ/R9HKNZD0fkJCxPzQ8Wv8TRwS0fdpKDNvXBHCOKcqL82/dgRW7tbY+uXvzvA6JgqGY
         qMOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BIMjvjnpMQwB54GydYm2zhzl6iwLdqxsuko1tU2qNMo=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=Z79oO2fCvmopYbxt5z6wCK5rKgWs6HPPkmmF7QheT+6kbLGvU5ZSpvhCaSNpzsuUL/
         QAM6WdY0UhUaHCFTlM0bI7F6fg6+i8FOTbWYtX+Z6U1CQcGLV53mWp67LRkj6OFgzcKp
         KqVLJ12/2gp7GygqjItCeem6wWi6prnlZyNTzRmwbJcvlQH2ertVogPHq1I/PysNNbyE
         PE2pBVSWRaXWrLyUfCFuY9MF5r8enIIVORSWf3LNiE18V0DIoRIJZvkNv26zWNobBWhj
         xoDg753VI/sjd2v1ju8533rkO8lsyUGduWnb3ABDUMW3/KaaQlKYV5PPTf/lqW5tp0+9
         FAyA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796114573; x=1796719373; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIMjvjnpMQwB54GydYm2zhzl6iwLdqxsuko1tU2qNMo=;
        b=poVxDkfaLmWzTI1peWcDTIrWdoMwL8GtwIlTFVBNbSJIgcPrd03/F1jbCfGinUhQqM
         9AjiciZS2EDI4jjSxQ//EpXLetA2t2Tid8xFaeSWiIDFWiAbQUmXR+/FZFYyjySH6aN8
         /hMVVpvjGjM8UpOwP/Etjk7JZRSCmzu30fWpGmkdKixitHb4EWGqIqQE1HJrn+Olr2Dy
         1IGzETyTnVeqaR3nm+qW0xKc8m/oF9l5UdwJV7jJA4ZHh6sPrzWmK2DBKEQAh/OTLtjb
         g3Sj/mdYxalccTLee8isx6mK4pd8dyo8S8XIPq5b0IqJYtx0SwF5vIXMDDbiOWFzZ9X5
         IbMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114573; x=1796719373;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIMjvjnpMQwB54GydYm2zhzl6iwLdqxsuko1tU2qNMo=;
        b=uDJa/OPXJAsTHBEk1e8Q3o8+kPcg9m8wwlh+YCXKIA6ICcva4y8eUMTtq19owbjULb
         vGtPc0vMjC3byTFHl6MecfkNpC9iLM+ElVcg6NV4C/uAmfiAfoggfNfrepDJW+hUMXUb
         rwQsbFK285sbcPgBRK0AdeJsL2dQI8P37OvhEVSGQ/0qx0gdla+bydlbWx/TQrwXH8ao
         X2znhgwWwgSlW99mVuAJCTZjt82sCzFYJLgp7Peotin5V7tMG5fYw7wj8pi4h03vwCyi
         DOYnTS02MPrzbA2uMjWuRJ0Lw49fKBkdmUIfCA76UAeHlYSJ1EPmL/ZrSHjncTdQTMUc
         kOFA==
X-Gm-Message-State: APuU4Z9x1/swXbiz4/KZcEQH+pWv1BF4Yie8aNJdDqlVvPBM67vepEVQ
	Uil8G9X7ucAJciJ93gM9G78/cgB/P8HGoh4qKIhYh+9Y8ub6EMFDn1aRVCBF9c+z2JtgxRcw32j
	mMJqbAHFp1XY+N6J3o7YvAURgyAN7xka33bkQCZJCMshKzqUWyaXaquA=
X-Gm-Gg: AZFdTZcQVpz5dRf6fWOjqD0pmWGaviKX6wO+x4d/SjqAlG4oyyd/EvEQBDoy8sd0rOk
	6revqjOcjrJ4fG7CrIQg6H0P4ECzCKUM4paMUNJ/e6h/I4jj5pPjIsCV42pnyFB4DregXGyIH8l
	ZMcd54osk9A2J3gHT7OkbeDYFCxPOEFwJGUWpAZcaTqI19+jVcT3Shi2pS8gUdPfRSAa1PLA6sQ
	9oA5Z+T1C4jq9nPQti2bf76lQatoB/Q73CZy5t6mmrNepHtjykl8vbLW3TK4eOZmJMshly45AyL
	m3CbUjMPd7gn3+ES0jqRi9BzSUuI870hX+bLSxjZn+RMNXIjHp640gJghLGhN19YoMxEqsvVPjv
	sO8FQCS+S678A4RTM/QINSmQdgONiJf6vfySzYyzcESa9vnDGPJyDmLRGEI34S4sTsYGOlzJPwg
	ZTbsrG289S7Laq4Uk=
X-Received: by 2002:a17:906:579a:b0:c4d:5820:325e with SMTP id
 a640c23a62f3a-c513a5ecfc2mr2262173966b.13.1796114572833; Tue, 01 Dec 2026
 00:42:52 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-nau8822-gain-boost-v1-1-963846584511@flipper.net> <sashiko-outbox-242842@kernel.org>
In-Reply-To: <sashiko-outbox-242842@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 12:42:44 +0400
X-Gm-Features: Aa3M54p9ydCbrOVYeMGNn1RaFNr76i9HkvaQCy1dtjV2f0lZauEJQHbc49T1Mqw
Message-ID: <CAKTNdwEjXZPxWCeGh7xwpxK0sRstdY6mauU71HDd90J67Bttdg@mail.gmail.com>
Subject: Re: [PATCH] ASoC: codecs: nau8822: add support for speaker gain boost setting
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:31=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] ASoC: nau8822: unshifted value 0x7 in nau8822_i2c_probe() boost
>   update
> - [High] ASoC: nau8822: probe failure in nau8822_i2c_probe() on dummy
>   VDDSPK supply
> - [Medium] ASoC: nau8822: unbalanced regulator enable in
>   nau8822_i2c_probe() error path
> - [Low] ASoC: nau8822: duplicate linux/regulator/consumer.h include in
>   nau8822.c
> --
>
> commit 7be433b1cfde07c405213d2c8857611f51145778
> Author: Alexey Charkov <alchark@flipper.net>
>
> ASoC: codecs: nau8822: add support for speaker gain boost setting
>
> This commit queries the VDDSPK regulator voltage during probe and enables
> the speaker and AUX gain boost bits when the supply exceeds 3.6V.
>
> > diff --git a/sound/soc/codecs/nau8822.c b/sound/soc/codecs/nau8822.c
> > index 17b8ee0ab22c3..1e90e00c99f22 100644
> > --- a/sound/soc/codecs/nau8822.c
> > +++ b/sound/soc/codecs/nau8822.c
> > @@ -10,6 +10,7 @@
> >  //
> >  // Based on WM8974.c
> >
> > +#include "linux/regulator/consumer.h"
> >  #include <linux/module.h>
> >  #include <linux/moduleparam.h>
> >  #include <linux/kernel.h>
>
> [Severity: Low]
> <linux/regulator/consumer.h> is already included a few lines below, so th=
is
> duplicate include can be dropped.

Indeed. It's my IDE playing games, will fix in v2.

> > @@ -1189,7 +1190,7 @@ static int nau8822_i2c_probe(struct i2c_client *i=
2c)
> >  {
> >       struct device *dev =3D &i2c->dev;
> >       struct nau8822 *nau8822 =3D dev_get_platdata(dev);
> > -     int ret, i;
> > +     int ret, i, vddspk;
> >
> >       if (!nau8822) {
> >               nau8822 =3D devm_kzalloc_obj(dev, *nau8822);
> > @@ -1210,6 +1211,11 @@ static int nau8822_i2c_probe(struct i2c_client *=
i2c)
> >       if (ret)
> >               return dev_err_probe(dev, ret, "Failed to get regulators\=
n");
> >
> > +     vddspk =3D regulator_get_voltage(nau8822->supplies[SUPPLY_VDDSPK]=
.consumer);
> > +     if (vddspk < 0 && vddspk !=3D -ENODEV)
> > +             return dev_err_probe(dev, vddspk,
> > +                                  "Failed to get VDDSPK voltage\n");
>
> [Severity: High]
> Does this cause nau8822_i2c_probe() to fail with -EINVAL when vddspk-supp=
ly
> is omitted from the device tree?
>
> devm_regulator_bulk_get() substitutes the dummy regulator when an optiona=
l
> supply is absent, and regulator_get_voltage() returns -EINVAL (not -ENODE=
V)
> for regulators without voltage query operations or a fixed voltage.

Valid, will fix in v2.

> >       nau8822->regmap =3D devm_regmap_init_i2c(i2c, &nau8822_regmap_con=
fig);
> >       if (IS_ERR(nau8822->regmap)) {
> >               ret =3D PTR_ERR(nau8822->regmap);
> > @@ -1231,6 +1237,17 @@ static int nau8822_i2c_probe(struct i2c_client *=
i2c)
> >               goto err_reg;
> >       }
> >
> > +     if (vddspk > 3600000) {
> > +             ret =3D regmap_update_bits(nau8822->regmap,
> > +                                      NAU8822_REG_OUTPUT_CONTROL,
> > +                                      NAU8822_SPKBST |
> > +                                      NAU8822_AUX2BST |
> > +                                      NAU8822_AUX1BST, 0x7);
>
> [Severity: High]
> Does passing 0x7 to regmap_update_bits() leave NAU8822_AUX2BST and
> NAU8822_AUX1BST cleared?
>
> NAU8822_SPKBST, NAU8822_AUX2BST, and NAU8822_AUX1BST are defined at bits
> 2..4 (mask 0x1c), and regmap_update_bits() does not shift val to the mask
> position, so (0x7 & 0x1c) only sets bit 2 (NAU8822_SPKBST).  Passing the
> combined bitmask as val (or using regmap_set_bits()) would set all three
> bits.

Valid, will fix in v2.

> > +             if (ret !=3D 0)
> > +                     return dev_err_probe(dev, ret,
> > +                             "Failed to update gain boost control\n");
> > +     }
>
> [Severity: Medium]
> Does this error return leak the regulator enable reference counts from
> regulator_bulk_enable() earlier in nau8822_i2c_probe()?  Jumping to err_r=
eg
> would disable the bulk supplies on failure.

Valid, will fix in v2.
