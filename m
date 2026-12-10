Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912734;
	b=plP1vT2piLMXV/IiM9yH+XUmSzmzycHMUx7JEYlFQi27t/RHkXRN1IS6QxtBR+0MWmWO
	 6CJiNkImluD9YgpgQJJf/Eu+LGNtpVVWtvxcR5aznElMNKAr2AkquPnY7cGHS0kLA1UjT
	 iSEW+9ckOsF6S2jhJK3BKoByncboZQIxYv5ZdX21H7XBPRRAnMtps6JhSqMJRXf15nFVO
	 nsVZUnbfDOt9kYDi+YrtuZNgEyeLv5CCJnC51wA1YDtdQQZDGktPG9CPob+O6aYxWCOC3
	 jNkNRUzri4JfPeXAN/ofNTm+1kYkdSKXR3I0EfBuk44+lAZhTxMLMc8FbnIpjrnok2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type;
	bh=/MaHg8A/qLY+VJ0j+aCT8OaU7kR5y8MC7N/wcASopMQ=;
	b=McPATV8dEPPYq36CMvGBpVlzwaFE5xTdJRYUytLucBm/TNRXfG7lFJMMVgvT4P+FfwtI
	 iO/Fh0GHF401nMxucj/QtFW1PLT+j4lZa1GbY2JNx6ohkSmGv7xB/JS7u940UbLP4XorJ
	 30uGuw2MVwZd5lEtyjq9Z9mH8RnYL/pyz/2UcwCs8go4q4vX44eAOWd2cjXeePjZrWaeU
	 7mBOZMXO0kvUh4SQdF7vZt2CaT4dqVNKSCE6l+jvQRNUzp9TRFYDeog+f9bKDxzUJCgND
	 WspitV88c6mOx0m+/RarvS9EfPuh/d33Vf/cP9nRdX/P8mF/F/u/D6qHNlW8/MuDcqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI2a5iQu;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C061606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 14:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C061606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI2a5iQu
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a32576da88so1361054f8f.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 06:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912732; x=1797517532; darn=lists.linux.dev;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/MaHg8A/qLY+VJ0j+aCT8OaU7kR5y8MC7N/wcASopMQ=;
        b=YI2a5iQukz9bGm6G2i4d5/qRBynwpUC00qm/XJ/f2lI9zNjMDCre7RwtCSg35w3LHR
         Efev1Tu9+nQih0mpoS5IiPvWR7A8taW6fsgtf40Q1Fb6YTIq1G5X0L2BdDyVWfpn9RPZ
         J3lKnWpRKmsdNPixV441hbiK67SJvYIKmjpOYeNPiNcZ38D9gKo668kCuPBK55oUhAnO
         GQIxEqHcRs3S5+oFeMocjkGqpmqhWNsRq3GS+Wql98oI6lqlwdYZpv7u4h4ggtExEmxh
         YPPJTCVo/jeyH1hWJT90La3AkOj/qOGxwxXpRdcuS3DguUoMjB5KasKxLgRfMXxnk0ON
         EHEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912732; x=1797517532;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/MaHg8A/qLY+VJ0j+aCT8OaU7kR5y8MC7N/wcASopMQ=;
        b=Rnrw9T8iCO4CfwFYuttvahEaJnY0ve6vOFkNuJDsGMf70d2wV0RAlTpbfLhjdNMVgI
         EdQBdr4hr6BmDJoVfTMnodCeS21m3+oFp6Se2epm8xFbzNRGJqRWPLAgk2Ru3bzRfqev
         gjDwzZYONbGdZ0oYuhmyNClkFqM3JThzwhhWQhH4LC2oz6agSdnUZe34nF8G43sQ/MDw
         HArH/RXV1Hn6otomYursylJjt8pwWrfc8l4J3kRnmPHSYYLq+Z1RmNy5uUP5tETImmgA
         2GoLGt5GPWyjsXLAGSXqF5iJ1JAqi2AIk0mp5UzlbcAMY6HFcunPTSkOKompKLBI3KeU
         g/uw==
X-Gm-Message-State: APuU4Z8LOTChnPwSYa7XwOhkyq0z+3egWlfA+1PYrQsFD9rUnkbLMcas
	m1pPAj6hz75x+HaF/cC35Fzf8B4sH26llvYu/N9L3hFn4KZ/EUl4zTOvxNhxfNOvDSY=
X-Gm-Gg: AZFdTZfuo/QFBkm/CzSpTrymqVLbu1g7dCUtFESRV+4omm9cuKLLsdUeEy99dFpbvZT
	QD59giiaZAL3pR8f01U7+js/9Uz21Lb8UrH306uGMnCxLxMgy9wB9220zp8LchnSxNctg4+YN98
	G6WVtF15CHs4KXq+s+dLqQ9cIlnBOGt0ZsltqZvdyJQS1rxNen3ePlXLnPEYXr/R53WhL7BUeSx
	oLiwNVGmixA7mshJKUXn0iwSf1TTfaiV9r8eBk34sJCAWdPCBhnfJwSgq7untVCEoFOwzxLzLUJ
	O3Cb1zhn6pXnDpXtjvpr0Nq3K/kw6Wl+vdN62OIiuqPMUHVqXG+Kl5rATbOEjCDWshRVm8WKzv0
	utrNO0/lnki7Z+ZUl+6jUFWpeDCbXlWrFr5iSjZxepw48sVGUX/MxH8SpbWHQVwpIYaRD764XHp
	XgkmwQ/aacQnWOZObyTNk6bkUxg5Vr4Hz1aNm0kzEhq0NDf3Yi5/46+2yaDNHc1b+Y4iSUCqrRO
	kHa6E3NDCOhntNYARWX+5qR8c21SUqb2D/whfSoXSNh0v7OFUteMqClDNcwg2TQsX8Ki80mBwL1
	irvOY9eXET1CEyZQQ/RfJkI3vKJ7jYcH5QWawC6J36tAJGLRDptaOZgJMh6sVOpDSPuo8w9h7xl
	h3gksEs1ZEL3y4soNBgSdBuZjkAekrsaQqmk2TaY=
X-Received: by 2002:a05:600d:10f:b0:4bc:2463:d83d with SMTP id 5b1f17b1804b1-4bc2463d86cmr11074825e9.15.1796912732125;
        Thu, 10 Dec 2026 06:25:32 -0800 (PST)
Received: from [192.168.0.41] (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm67558725e9.0.2026.12.10.06.25.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:25:31 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <53bc6bb4-efff-4293-8ffa-7ff0a7ca8dcd@gmail.com>
Date: Thu, 10 Dec 2026 14:25:29 +0000
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: cleanup dead dcn10_dwb.c
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261210133822.555802-1-julianbraha@gmail.com>
 <sashiko-outbox-261189@kernel.org>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <sashiko-outbox-261189@kernel.org>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------WHLSvRBRwP1uVllJCgRLxxuR"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------WHLSvRBRwP1uVllJCgRLxxuR
Content-Type: multipart/mixed; boundary="------------WZWXiuQaoBiPit8cGUWct005";
 protected-headers="v1"; hp="clear"
Message-ID: <53bc6bb4-efff-4293-8ffa-7ff0a7ca8dcd@gmail.com>
Date: Thu, 10 Dec 2026 14:25:29 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: cleanup dead dcn10_dwb.c
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261210133822.555802-1-julianbraha@gmail.com>
 <sashiko-outbox-261189@kernel.org>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <sashiko-outbox-261189@kernel.org>

--------------WZWXiuQaoBiPit8cGUWct005
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/10/26 13:46, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/amd/display: deleting dcn10_dwb.c leaves orphaned
>   dcn10_dwb.h
> --
>=20
> commit c7c0dcb318c027b43cab6dac71ae05cf831e790f
> Author: Julian Braha <julianbraha@gmail.com>
>=20
> drm/amd/display: cleanup dead dcn10_dwb.c
>=20
> This commit removes the unused file
> drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c, which is not built by=

> any Makefile or included anywhere.
>=20
>> diff --git a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c b/driver=
s/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c
>> deleted file mode 100644
>> index e9efbb49586e1..0000000000000
>> --- a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c
>> +++ /dev/null
>> @@ -1,131 +0,0 @@
> [ ... ]
>=20
>> -void dcn10_dwbc_construct(struct dcn10_dwbc *dwbc10,
>> -		struct dc_context *ctx,
>> -		const struct dcn10_dwbc_registers *dwbc_regs,
>> -		const struct dcn10_dwbc_shift *dwbc_shift,
>> -		const struct dcn10_dwbc_mask *dwbc_mask,
>> -		int inst)
> [Severity: Low]
> Should drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.h be removed alon=
g
> with dcn10_dwb.c?
>=20
> Deleting dcn10_dwb.c removes the only definition of dcn10_dwbc_construc=
t(),
> leaving an orphaned prototype and unused DWB definitions in dcn10_dwb.h=
=2E
>=20
> The only remaining include in
> drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c uses non=
e of
> those definitions and can be dropped as well.
>=20
> -- Sashiko AI review =C2=B7 https://sashiko.dev/#/
> patchset/20261210133822.555802-1-julianbraha@gmail.com?part=3D1
>=20

There's always more dead code...

Anyway, yes it looks like Sashiko's findings are genuine. Will send a v2
to cleanup this header and the unnecessary #include too

- Julian Braha


--------------WZWXiuQaoBiPit8cGUWct005--

--------------WHLSvRBRwP1uVllJCgRLxxuR
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxq2WQUDAAAAAAAKCRDElYPCBXNxICjC
AQD4WlI1BbLvLRJYqFJA4M0mSRmCK7xiJQ3akZFVGIqMrwD/ce4al7kWEd6OgEOFCZ8q23yIZD8S
9L5hYVajRbwqPw4=
=JlBO
-----END PGP SIGNATURE-----

--------------WHLSvRBRwP1uVllJCgRLxxuR--
