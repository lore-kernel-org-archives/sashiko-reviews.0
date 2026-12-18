Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612973;
	b=ulfMB+qDkUXZIIQbnwmOqp8CqNhjLgbUtFOB4r9XDXCJNKED2M0L2tPnkwprlTjUYYis
	 /q1FYJ+aK3DJHUQbgxmjk3qtrQOPJlYWKMCNlct34dk20cFlstERWcYEqcppfnkyIVB8r
	 v5pVTVkfQdPtJZzQbFJjz6bQ5s57BcHYeLnZbvcBp2cJuhJN6UuP3Gbol8xjpiBYjZgaL
	 3G97qwb6Tqt2Un5gct6cVOFJjx3gzhblWvdBKJmH1wwHxTH8QF/ENw60FxzXTxUTeSDkj
	 9UauJ6pvbpmr1D21uDYkYfXjrJPYb5SpjpJWx0NYkBht1Bm2x1gtMkfLw/DmEDX97+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=f7dEQYcpEFNyMgKKTikhGPHIFN5Sjf393hY56gEwyVs=;
	b=INfwjeht1Z5KSG9JZ8SeUWyCp7UdcQ8mCwziwMkQ1IRetew680iRQzojuolMWCleHlQw
	 EQpN5umb+Md1MrwhRambCTqP2Mtlt039c5HsREa+kI+xsM6lbFkDzGyLatR7jS+kWCqIh
	 O36uAQT3aYgnUJxrzDz/sujK+1Fzr8rGLBgzythZHpTUAYNnTnwQJs/1hgFMIa1vUlmI1
	 kkA8Rdtf5AHl6pLSCiv7XVLAGht+nqjV3SuTtasAtQL7moicY28X0d9XOYXu+UnJhUsu/
	 95/EEkfQo0csu3laCF3voyU1ShXDG2yWcilKzKc5ncAENu4ZAF0t7TkIfoa87PtnGmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rx+0vkHe;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9008F606A332
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 16:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9008F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rx+0vkHe
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so11363925e9.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 08:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797612971; x=1798217771; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f7dEQYcpEFNyMgKKTikhGPHIFN5Sjf393hY56gEwyVs=;
        b=Rx+0vkHeGiW7cUMdJLjnZz0DbvdafdoC31tznAcfFogeUSB7ICUx/1uK6qttst488R
         CLHfeREH3Eznts21NUSOaXAipZ4KiLuFSo2MxbE1vBnz9haqt/+KfDx8tAomkM1YBhpa
         QJi8YC4cieCxaGJYoLf8mShQ/KnPebKL41AzCpvuDXQRZOvVr0cxrILdz5eu9ILY4Fa/
         +LO/GdMELbdKjkzzgYAIc0GG5WObaOC27bq37EH9bfc6EiWpKsT+2xBgY92/Rj5a9yWZ
         vwEAtZCTfDvR2d4uPW6tQqLG2QOXF4wccEOeWX4VeeKDnF0bLlYCnwuGhSv5iWtjgi1H
         zF/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612971; x=1798217771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f7dEQYcpEFNyMgKKTikhGPHIFN5Sjf393hY56gEwyVs=;
        b=EOO4u0dpmb9wmqSzEqiEwgH2GiNgpaE60zKLpLwg+5LJJK1dUnS7flcYrWiaOx4Pd7
         zjPm6UwPFb2KEx62Sq5lgk89V4yexF7mjSo+iEIlldE15g0I9DbAzqAgUEGc6PQnpInk
         nCQg4TjwmOvo4TTHn7L2x0UaM5NkuNyybE1Ay+wHqIGbNVJ2ApXE8V6l2diomopbEaNu
         o1TjSzaIytp0moB2gU88RcXATei6zOA+Ig6clUGJAyW+5GYIIyfUCO2cZltolIlMxzCD
         EZrgj8RchjvjcNjsfTCQL4+ds5nI24lXUKdOyB3ujnAmLgx/OBkhWmho+S+2PspVpZYh
         liMQ==
X-Gm-Message-State: AB4q+uHXi6ePaDYKKKvP/DbTWi6itckdeYGUMk/6qSSretrH1DWAppnP
	DPtScXbMlxmrB8qkWVazyKpGtSFbAXJwEzIA1lXKZ8LS+wmx0ykU/O0ZelmumwVgHV0oK/dQVBL
	fAzoB0l4=
X-Gm-Gg: AZFdTZdi8wEdKj2JyERROjeetslovoHfw15E+3apEowHw2kMbm2t3H6sbf+8sfuiyGL
	snwGqJI6Q/W9TLZPLFzJygdCCwDBft/H85jqIWWmm/qQ5YsbFgfNY96/Ttl1/aBVv0Be8U5w/7m
	ajByIC28C62fwSUSEgIcJ35t/VMyGRqtal4ZugiUcn/Xu9z+YWSeMqD47OSftx4YibDD89+H0Yq
	I2KL2SNZZdSulMvNxHOJXKYYi042uH6mvRIGglwotwGX97Rm8s1s5FdYoejCT+oje3dSiT1C/sR
	iZrfXBJobUYrXryxDjpx0Zt1LPKuqk3mmTQ/RPZ4XBx8dJqF4Zp81X1ghTs/q726WfqVc6aIU0I
	VWVLP8JQmg29qqee9Oc1cK41Vy0qADWexpPzIrgbZ7/30PnfWkvs9QceL6fbSS5evX1CF/K3U+G
	P7T9I/cdKd73VR54HtIb18xVw0wXZBxnjzvkCtVj7zXyN+IQeK6Xiv2Qem/4/hYQN1a4FD8kAac
	OPyIhiOt7ADwA/QCI8UbUrTMWj3j92C0D4Hj1nLLlhX07bhErWLofphFuA1MqhP+3uz+Fw11TDV
	lfZ/wsJTG2ldhT0pd1Q4KPFZvTiQnl5l+ZtAzuME0qgyeOPOb3h5tNRpvc2oNS6mbNN+89iCLOM
	/t5qTkz8wXIl4+uBCDGp9CRjHwrm6BisM4/YDgQ==
X-Received: by 2002:a05:600c:a00f:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bda5f4f632mr59474005e9.16.1797612970903;
        Fri, 18 Dec 2026 08:56:10 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c323fsm8970285e9.10.2026.12.18.08.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:56:10 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:07 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 03/20] hwmon: (pmbus/max20751) Unconditionally reference
 of_device_id array
Message-ID: <ayVlBdWsdALPe8MR@monoceros>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
 <2ae9f7d56c598661367e9af104704591ce0d6c75.1797606280.git.u.kleine-koenig@baylibre.com>
 <sashiko-outbox-278044@kernel.org>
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
	protocol="application/pgp-signature"; boundary="o5f4ecgivdvke34x"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-278044@kernel.org>


--o5f4ecgivdvke34x
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 03/20] hwmon: (pmbus/max20751) Unconditionally reference
 of_device_id array
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 03:34:48PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: commit message references stale rebased commit SHA
>   bbb8f767c345
> --
>=20
> commit 3de37bbeb756a86a362c690ff4c3d54c5d4b56f8
> Author: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
>=20
> hwmon: (pmbus/max20751) Unconditionally reference of_device_id array
>=20
> This commit drops of_match_ptr() around max20751_of_match in
> max20751_driver so the OF device ID table is always referenced.
>=20
> > Commit bbb8f767c345 ("hwmon: (max20751): Add OF device ID table") added
>=20
> [Severity: Low]
> Should this reference 517ea86ac675 ("hwmon: (max20751): Add OF device ID
> table") instead?  Commit bbb8f767c345 ("hwmon: (max20751): Add OF device
> ID table") is from a rebased branch and is not in the ancestry of this
> tree.

Oh indeed. I initially started to create this series on top of
next-20261216 and failed to notice this change when rebasing to
next-20261217.

I will wait with a resend until the offending commit makes it into
Linus's tree and fix accordingly.

Best regards
Uwe

--o5f4ecgivdvke34x
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslZaQACgkQj4D7WH0S
/k5OmAf9ETpL9M294Y6+nRRSzS9fPo90/C4BtLPhfL92jdXTZYxeD3BkBihXqpUB
3BDRuaAOoFcVqXSeL/QJHv3ckhxprBYReXjScRbecSMAv17l4QFHkEzqQQwYRXTj
hEnFNI1ioCE2QKS3hWBlZrzymyUHtWheDZSYBgfdA14E4IJW7vmAKkyY9xzy1VAG
I4ttrhTe4ZYezLNijGVEzOkSVIor+zGrCfo7Qp3HxlL+GSaZGeF0a52BHKWsrQ7Y
gJWQPOoJ+6cBJv8zo91t3XpzQrMkbUS9uTiWj0LiI+tbuMiNvLDX/Y24uwNn2ZES
pt8kK1M0gUhiUX5/GLj1o0oFsnxB5w==
=J/C1
-----END PGP SIGNATURE-----

--o5f4ecgivdvke34x--
