Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046360;
	b=DiclK4F6B9y/+A4J+GEDzuHsyv9LPP6pQVK9iWSkeq+Ng8MdVcaeBUfYQk4v0RiZN2vH
	 SVSTW/gpTFR8ozkIlPLmrwR8N4cgF19Ww8gVBp87ekXw1mjxnAXTwR6XhsGgL5T3PzKIx
	 Rm9VePsKARBdQiuIV5eR4ryNumerjX1RfXI/pda+FIFWQp5U10HVZ96okR3ByL0XqPK+k
	 icl2O7G/XSZhaR3ss8jnEO5o8yDuXeHjIsv3k6eX8WKzQeqA/z0f4bHygqbrHBcmslvUh
	 ZFOdLGLCx17FcXG02rvOX6kb0kziw5sC9iVOQAswBgYwynZaJVV3NRo38TmwBw/31lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ulw4/2HowjWFoRnWxBqL+4eU98sIHAM2i+Y+psHHbxI=;
	b=aTd/aTc3Ip8zWy+JSoR+SgD16jPyRZmrj3tYZ57JPhNMGWfiICZkmP0H5cvNSiJwLTU7
	 Z9/GZ6b24/r3pv+gT5phVxllPSd9hqEhSMxDfhlqpHXIIe27xAkmW4dny4C7VWcsMrCXo
	 0COw4fEqeAnWy26WONeCrwPzzIcwmnY2eK9G4vpqh2O9C28zK0Te3QFw88eifSOoJpyu4
	 y2UjQtkuo/xIjSLWwQm/PXNShNP01BF4aYiOsT4je65QQPPFuE9diff9/+Za3FPgyF/Nh
	 Mqvh158k3RpGnvxIQDenrQwMy3/9yTWspYPymvUWCYDYiE+qSEEFoAMcHIg1qv0u78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=o4aXOQk6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD31606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 13:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD31606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=o4aXOQk6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so6107870f8f.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 05:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796046358; x=1796651158; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ulw4/2HowjWFoRnWxBqL+4eU98sIHAM2i+Y+psHHbxI=;
        b=o4aXOQk66gX3G3PGA8c8fhagX8oe3ir+4xZ0+w8xk9PSMTjlKyavHCEnTzUOV58PST
         Ir/CT7K7NKK+owRA0WudqNlU3Ma3aPzsA429EdYnWx0uDp7R00DAoWDGDBWCWDKABepU
         HxKZ9MDrpwzu08XfL990fdzaE67Go91GWeXdK2nLWbFYgXVtVyNprQM6vXX5tHf219mh
         qO+JQ53v/enVUu8Ot9cj23T+yCBLg9afBACUPttkxr1f9zGYx71p6yDkPaeSt2Nj1rH+
         /iXwJvM6HGaGVrFiGh74XTaZOZ6IQXHwfc36Z0OjysE1BIyCwn8OB6hK22UmN/X/pos6
         rH1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046358; x=1796651158;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ulw4/2HowjWFoRnWxBqL+4eU98sIHAM2i+Y+psHHbxI=;
        b=fFeamPq949+G3Al7MMxkPQGjKQczSGtivKP+KAuC90fMNU3WbcKURhfpHGxZXWeRrH
         Z2VIh8ThjT4XzTIaxkrCLCGBbd+qNGwxbhkKEFkTzSzl6ieQmuIvlwZRfGaxKLdi5KP/
         lrTFHm2quCIYAolxUj8DwO2v8+qm1B2yFggUhN7WIzW3kCpBdFajdfJZr/EbBDzHodwF
         BkHfAbqAjyRo3JjTwLRSmjWZ7d2aEDiCpKbmLphDXBDBaeW7UxXy2i9RjZeCJ33zaWBU
         cWut+wCVJbxDLLwYAQA+Iw5E4HRgw1xcbyVLkzGRYwfBNIoAHsrnIP601zMlMzXARMm4
         h4bg==
X-Gm-Message-State: APuU4Z8tlx+YIkXanPFlkxGL1xXf71KZiV+JlS/JMAE207hWw/sjHgS6
	C5L6parB7PX2mw0g91eoBPSBUhw23TjR9ibf5B3CCjiK72+LnKFZkqofMUQX5JCK9lw67fmHYyb
	X0GPYzw8=
X-Gm-Gg: AZFdTZdMh+vutUVSSqv27xCfg8spiiQLuVhOuy61V1h3Skie5AOGwuP7sQ3QU4/uCLz
	uis7c0ipeAJGijZgNQYmGfjm8SC8/Ewu8cnlGid4V1LYuNk4z+3Rr6YH6ApRkiJCMlSENUzoJNR
	5s2m3e+ktcVZTAlO2sOmYqLsugqA0g5VtrsLZB+/pVouELsGJC/7hiBZ4vn1LkfZKNn5nB+RrYd
	/xsA/6JE/St7jpZvO59A6D88ZJfuUw9NWo3/mxCdaccxvXTFBogfCtzeXmsuJPHEfB8D4JYHZso
	77aJZpNhH6RpuocFjbqILQTTYaMGjduZtrOJTwR4X4DwrvxlaJfLFoP82Uuz39S//m4kIepr/v4
	NgJeuCteHgPdux59MdPPnskCGvpVZiiMtZ3vTS3K34K0xKJhB+ShMJyNsBmYUIPHxeSVDxr0DLV
	NFHr9tY0D4gU5xCxqxBohtI9lbG9G2/zH6Wlq06XUyMhT1eKlShPMSwn1LdsdLi4giKE2RIwZ9L
	d0yL1Y1lIWNBI0k5yfT59+to2B7BbRUgUMKOJup/1GgprqDM9NHwD6gYlbBPy4mAQhLA3+f4e5f
	4CJnGGAvO9OQEdohgsL4NRljln246DQJoQ==
X-Received: by 2002:a05:6000:26c1:b0:4b3:b495:d5ad with SMTP id ffacd0b85a97d-4b3b495d6efmr49412473f8f.23.1796046357645;
        Mon, 30 Nov 2026 05:45:57 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6bb989eesm64417314f8f.50.2026.11.30.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:45:56 -0800 (PST)
Date: Mon, 30 Nov 2026 14:45:55 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Xianwei Zhao <xianwei.zhao@amlogic.com>, devicetree@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
Message-ID: <aw19qgHbRH9oGfYL@monoceros>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
 <sashiko-outbox-241019@kernel.org>
 <aw18Za1zi5XLNV4r@monoceros>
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
	protocol="application/pgp-signature"; boundary="v5dej3uek6gsg335"
Content-Disposition: inline
In-Reply-To: <aw18Za1zi5XLNV4r@monoceros>


--v5dej3uek6gsg335
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
MIME-Version: 1.0

Hello,

On Mon, Nov 30, 2026 at 02:42:10PM +0100, Uwe Kleine-K=F6nig wrote:
> On Mon, Nov 30, 2026 at 12:06:44PM +0000, sashiko-bot@kernel.org wrote:
> > > pwm: meson: add the PWM count driver data
> > >
> > > To prepare adding support for XYZ which doesn't have 2 but 1
> > > PWM outputs, make the various loops iterater using chip->npwm
> > > instead of the constant MESON_NUM_PWMS.
> > >
> > > Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
> > > Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> >=20
> > [Severity: Low]
> > The commit message still contains the literal placeholder "XYZ" instead=
 of
> > naming the target Amlogic SoCs (S6, S7 and S7D) and has a typo in
> > "iterater".  It also omits that this patch adds npwm to struct
> > meson_pwm_data, sets .npwm =3D 2 for existing variants, and passes
> > pdata->npwm to devm_pwmchip_alloc() in meson_pwm_probe().
>=20
> The typo is mine, please still fix it :-)

I forgot to point out: Please don't describe every implementation detail
of the patch in the commit log. So mentioning that npwm is a per
compatible setting now is fine, but passing pdata->npwm to
devm_pwmchip_alloc() is too detailed.

Best regards
Uwe

--v5dej3uek6gsg335
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNfhAACgkQj4D7WH0S
/k7f5wf/aV0hCx4JcGS0JNLYrmQlW0D/882jHGyFjiv+e0ybE233JNiLc2OI+L0y
7wlpeWHIlcMooNYWwggb16jQpNpDV0MFB5qyejAQhz0GPzHIuckH7XG9f7zj+vHB
IAW75ddcCC3KC9vqpstrq9u87465OSSxOYuCSpckUD4RUyxV4dvnZVUcPuj1nPXd
lzb2AuIPPEahKpTNbwiPUC5a5vRphcjZG/UIGD2YDJtPWCG5aIhNDdoYJptGI7OE
8Sez/vhZQjZk2WaOjn61z6G1MqIVIPPOFFSJYR15j3rupRYf6P2abYLvukF/qoeT
MYNt1Uh9w/bZV6oigUMfeanWBj8mUg==
=t5Jn
-----END PGP SIGNATURE-----

--v5dej3uek6gsg335--
