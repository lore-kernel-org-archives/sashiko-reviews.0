Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046133;
	b=R/HZrSzB9ruHT5lBC0rdXPioDww91Eq8H15js0ZSINYS9HPZRfslENH9A78SYJe66+s9
	 OiraTjvunCLn+7xOA1CjvA3vJJN64VM+6XtL7rIWstpZDjWAuSCB71KEacb8u50D2qI+G
	 FdtNZ1NE2+Kw7Dr3izJDAKS+QFjXLbGs0y6mV5j4xvCbJ8vXLYV5TT5/LajThZJDUzGcc
	 P/0j+ofiqKHfmTq273bzbQ4NYlKf6YgNHlu8eZqQzm0MJQZ+IFLAEJlGIkpdB1edRbuWO
	 IqqVpl5tKHp6j6MhHWB28OoFdvvskgNFSuBf3IxIfHxcNywqCvsQyalYbcT5I9yLsGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NDPdUVsPVVjZ+RumeQAR9JM8mRkQx5O9QgoQ04DlkZc=;
	b=0X+jkpt7/0XoA+2MRsoXjj4nzNkWnOicfuT9H87VVqZP7zmI9+/jEIKgrAM0hnjpQK4s
	 jQVXC54CnWN2AQYEyWHXg5bFDzBvlGbXIHh0dKk48il7HJeFr7E5aeNwm/xz5emsOql0d
	 k0cqkdRfw82jyUrudnt+I8YcPYaTNoIA+gi8qJJpaKWrwGUt3OKU7uABFLTp/WlqeJXqD
	 I3kGin+XVIjAEIK/ZAB2KUfvGgYSp6D2LsCejfMfaT5gwsxS7aNBvtUKsfiuClz79QAB1
	 3AaxifkamxQ3BijSJq78UzL71hpCDDi3dsf21ZXPPURoT7Fahiqj2fXKEywm4WZqEPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XHEEvgv9;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD6B606A325
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 13:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD6B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XHEEvgv9
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so95424225e9.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 05:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796046131; x=1796650931; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NDPdUVsPVVjZ+RumeQAR9JM8mRkQx5O9QgoQ04DlkZc=;
        b=XHEEvgv9u+4GD9SB495Y3n7yI5XcA4mHPy0LnBq4fjkpaijBwPaMa/iHfNPSM9WkfU
         fAfcF4FhifTytNZCS8ScCNOnKbzhiZvz6KpVWZ0+RZhWCtBGfgyraTecEDyciwBnBAiK
         X5fiMivwVFOKWI6VUGlrsK5nsN7GMUDQfXEqMgBdmu1zujUDAQWeJYzsdZue9+lQ80ur
         dMDS38A1BRh1nocKXisBf7tnDQIsWXgo1OJmOSRMd3jnRh/xdT9Wb+K0JpguNzMaC5RQ
         kLY5yQPLyLui1FAqHLxZuuTl6Q9i88fytcDHY8GBu3DED7JOSkOxFQIOPVKxcf215Ya7
         6agw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046131; x=1796650931;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NDPdUVsPVVjZ+RumeQAR9JM8mRkQx5O9QgoQ04DlkZc=;
        b=AffeON5xOxBCeiGfJcZ6NY6P162vxVaCvyiEPl8QRsMD91F8oN6izbhSEPu4ibrqHI
         DESqjMcc9z55eUpnnKy7I3Q4/BmvDxNK8P/nA3HD/zwZGYLEJmNKDRcMLUolwI68EMl2
         o8FjjQ9O2Fv1Bnt3QrGumtbbrnZyZuIS/T1UHie+Y/OKp6SZROCe6kpt/NfWb7bEgWVT
         Ess93fzyr0NhWh3K1iYiCW334rNW4XvWcC8ei3eZNEkAnWZ6loClww4s8YDMJ3ve3+qf
         O0vPw/cpDr8c+GARuDe3TV47bpnXNLj54OEKJrFg5a2Mtm9aVJ4u+SQXI/5H2QsuPuZA
         of1A==
X-Gm-Message-State: APuU4Z/bKV2N8s16FpJ74ZKHpank+ar84GBf0A9qRQP6qcNiK6RqyPCK
	RWCMQogCXmE7aDRw3r2sWGm4oHyzBqjLIJgvUa7opBnDoa4OpEzj0cyCy1HL5HG6/kJLT+wF4l2
	YCU4lEyA=
X-Gm-Gg: AZFdTZfrxs6NckWhado/kjO9StF/XVrO7X+flrjrRAUUEVQjbTSod2nh4M3sHoBWWBC
	suP/i08L8nwXpGWg2dXvls+2CZwwma8LgZRVu4VXsw9zVXN1obzHzalNiNB78ZHF+/5tm11exIC
	xu2zZBR8xLsvMiRXlpF9UJ5OIJG2I2CkO1GlKUC97JVrfyWNaMY8aC79C5pBpQAKDhoBCd96Kxd
	yuxHSmUGWmrwanalrDNIAEyp2r6XWllGxPV+bQtnZsvCMfWxeoj04HiJpVBH3DOHWCWNjGvVLg5
	U5nZ8QUwe13xgyzNEBD4bOzEpa+4KA19YkhfT2xDW3knMiNfj11LpjRDxdXBVF0AmH74itnTLbk
	VG7yKQqVH9pyljnpV1fWUzd3gFDskRESf92nEkbpOy10uk4JliX2cft5z756jrvMyxNELKW3xw9
	W/QiU49UivaieqPhWwthLalgJXHPyqM1TVSJI/2bIYQmJahYXHxqcS17/Fq2KE9TgI7XHP8zKKW
	TloYKDizHJldUUb3DMnMUrUSH/zozhVqlnhX48QX9rR+0aKHQH+MBDVPszHp3VNjH9yMuORGUfA
	YmXPmg8tPn1qm6xKgTmgB+iiacVKNfQfhGR4O6ouuVpaJLm7O5MinlCQ
X-Received: by 2002:a05:600c:8b11:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bb88822346mr690714125e9.23.1796046130783;
        Mon, 30 Nov 2026 05:42:10 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb884ab091sm1276073375e9.11.2026.11.30.05.42.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:42:09 -0800 (PST)
Date: Mon, 30 Nov 2026 14:42:07 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Xianwei Zhao <xianwei.zhao@amlogic.com>, devicetree@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
Message-ID: <aw18Za1zi5XLNV4r@monoceros>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
 <sashiko-outbox-241019@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="twdgoaob2gzzvdxz"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-241019@kernel.org>


--twdgoaob2gzzvdxz
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 12:06:44PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] pwm: meson: unreplaced XYZ placeholder and incomplete commit
>   message
> - [Low] pwm: meson: unaddressed v4 feedback on MESON_NUM_PWMS and XYZ
>   placeholder
> --
>=20
> commit dc63cdb88cc6bfabf5cc70eb8f664cded9a113d3
> Author: Xianwei Zhao <xianwei.zhao@amlogic.com>
>=20
> > pwm: meson: add the PWM count driver data
> >
> > To prepare adding support for XYZ which doesn't have 2 but 1
> > PWM outputs, make the various loops iterater using chip->npwm
> > instead of the constant MESON_NUM_PWMS.
> >
> > Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
> > Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
>=20
> [Severity: Low]
> The commit message still contains the literal placeholder "XYZ" instead of
> naming the target Amlogic SoCs (S6, S7 and S7D) and has a typo in
> "iterater".  It also omits that this patch adds npwm to struct
> meson_pwm_data, sets .npwm =3D 2 for existing variants, and passes
> pdata->npwm to devm_pwmchip_alloc() in meson_pwm_probe().

The typo is mine, please still fix it :-)

> > diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
> > index 3a28c853089f8..422aa8bb20b44 100644
> > --- a/drivers/pwm/pwm-meson.c
> > +++ b/drivers/pwm/pwm-meson.c
> > @@ -108,6 +108,7 @@ struct meson_pwm_data {
> >  	int (*channels_init)(struct pwm_chip *chip);
> >  	bool has_constant;
> >  	bool has_polarity;
> > +	u8 npwm;
> >  };
> > =20
> >  struct meson_pwm {
> > @@ -440,7 +441,7 @@ static int meson_pwm_init_clocks_meson8b(struct pwm=
_chip *chip,
> >  	char name[255];
> >  	int err;
> > =20
> > -	for (i =3D 0; i < MESON_NUM_PWMS; i++) {
> > +	for (i =3D 0; i < chip->npwm; i++) {
>=20
> [ ... ]
>=20
> > @@ -699,9 +710,10 @@ static int meson_pwm_probe(struct platform_device =
*pdev)
> >  {
> >  	struct pwm_chip *chip;
> >  	struct meson_pwm *meson;
> > +	const struct meson_pwm_data *pdata =3D of_device_get_match_data(&pdev=
->dev);
> >  	int err;
> > =20
> > -	chip =3D devm_pwmchip_alloc(&pdev->dev, MESON_NUM_PWMS, sizeof(*meson=
));
> > +	chip =3D devm_pwmchip_alloc(&pdev->dev, pdata->npwm, sizeof(*meson));
>=20
> [Severity: Low]
> As reported by Uwe Kleine-K=F6nig on v4 [1], can MESON_NUM_PWMS be droppe=
d in
> this commit now that the channel count comes from pdata->npwm?
> drivers/pwm/pwm-meson.c still defines MESON_NUM_PWMS to size
> meson_pwm_per_channel_data[] and meson->channels[].
>=20
> [1] https://lore.kernel.org/r/aw01OAIy4gGjXvDI@monoceros

Oh wow, I didn't know that Sashiko refers to other reviews. That's
strong. I guess that means trouble if npwm > 2, this is exactly the
failure I had in mind when I asked for dropping MESON_NUM_PWMS. Maybe
add an assert (BUG_ON?) to catch that?

Best regards
Uwe

--twdgoaob2gzzvdxz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNfS0ACgkQj4D7WH0S
/k5m3Af/dbyv3rn5JoIsktE2jo2soY2XPyTDHqJFf4r9+uaN3amQy9synIPsbpiu
ObrJTbr61u3FjB0U7B/4Z3yLp3N7zcVeTMVqGHuxWcIqZdNacv3ZR9Sb21s0G6mZ
Po094+KgnHxOC/UGJPLQLY+QEPxWcCfz4Fqyeq3NpMcsuZmm7AYmW5a6yos9TgCM
Ec8b5W/J8ZC6PmgOCwMfcV6/Qt+tjmGartG3szAjbYMYZLmjEtgl8TFbKTMyAd/e
7mbBcBhhyGg5k036tbHf4TvPB6lK3lYmB2uRYWx6zDfr0bDh96AuELH9/+Rs/bAE
1A3rvWgpwR0XjVN+VjqS+XrHZI8x5Q==
=F2jh
-----END PGP SIGNATURE-----

--twdgoaob2gzzvdxz--
