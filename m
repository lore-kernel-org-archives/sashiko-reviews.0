Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930119;
	b=H1c9XjfpTgq75pytI2VxcqnTyu2hfw80klN+9oVwbbR4PqNhQE0LAQp4qDHMQoKjHSCj
	 YP3jVbSTTnQ0WItlsTsI99yUXUmYPVEf2gvOOIqgK9Fg1l3xYsSpKlfIk3vbDRJ7HhF3j
	 +JhqGkExHA48tLGi6nTHbCun2ur4hWFtqB91HL3jhvDkk8yOP2fzZx2NCZ7krbFEwispW
	 Nz/r2vkpiNApEdkq8xdd/8Qft/ptXfiAcZzszWlRAUq5/uhFxNyCT608gcRa9jcK7Rxir
	 HcK3LEuPwW9c2fMftpuW1RJPYxssKl6p6BX+6ly5WhF4e2lKprEysBt5Ez/jv8LsQ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4UkBMmWSCGjijdrjAPa5UyukYjUpf9GJecgIsKHOTy4=;
	b=0hz2BErIexRQkdosdN19/u10jR54XEkhSs9WKQ1iv1xCY6lbIn4wrzRazw+6OL6R+/9B
	 GYstC+24hJmvuOj85kuTkHdV7KT3gIu9U5cNQfWsj+vWxuLo+wWa/AYxIz+4EtDlOtdrN
	 ZosqvqYUpkWCM3s9TEAlVRNvpwMBOo7q1qtNkynRFRjx5IzI1lqNyLZ9SjmIn3wWKhZJI
	 h4+g5Idp16DLszDdteRbuatS7Kgy88EMsSXpeiXDXTFZD6QQvOaftrnS+jeGLfOV/oE0g
	 tUnT6eBx6d+XNCGY7oLMGw55cu+EujeU+pa6SMfug1aCWrbF8671vNjQveBI7Dof6RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jMKqjYlO;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D55606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 09:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jMKqjYlO
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so4783615e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 01:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797930116; x=1798534916; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4UkBMmWSCGjijdrjAPa5UyukYjUpf9GJecgIsKHOTy4=;
        b=jMKqjYlOip0nUKlDJMQq/ruSx2GyiaqdszKGQvxXJmF/AvcupBsNcRx/2RPomGzUqu
         VVZs1zPVShWxdcnGYk7juiB11huzKDjE78Yar0xZhL1TfhApFUz2p4rWARibfc+OO42L
         vtrXBUxB6x2y4Yj03m8ber07VEpexoY2tNXCRkLZxGYP52r0gHRrE7yZ2FgudneIxkWs
         PppLC64TZGQLQn6htDSsHT09hO48hJzsz2vion5dKY8jmJ/NiEbjiDbq8eNblqhV96Z8
         9gauDxzEKggFjesD8qWbxdNutyXGYPSb2sz1rWJPFve+kOeRpibyjtbAvHsGOSfPtlZ1
         +ffg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930116; x=1798534916;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UkBMmWSCGjijdrjAPa5UyukYjUpf9GJecgIsKHOTy4=;
        b=badCukmI31xm1PJ68Wc0DVROawZv6rN4ui7U+C9O6JtZdC0Zyy+jiSDXRYbcRR9xBR
         v6IkMoaw1FDzvfTZVWShE7TbUZBwiZ1XdgVViJIvt27z9GQrA0DzQWMMMgxhtTT7iy33
         ZRA0ZJ3d6FEV+aIiAm55MNUdO7YsOd5Mi7tgOm5Bsymlj9jstMDBgKx9gk32fnX54E/Q
         zLEfigdYB1eipStfkxufHamHYUe2SlfyVYowmtxlYvvjNQH0ANZbw2guiFj/+wWb8SBY
         q5pyI+NDP2HVAP6P1qNOPDu+ahb1QdSPvup5MbhpOllyZjHVpRGqqxgnj79Q28u7mKqo
         vcgw==
X-Gm-Message-State: AB4q+uHzz78tp8WoNsZ5aF2MKpvaZxSRbJgnPR2dUb0qrwf2F1uYCm5C
	63QUaCCm9m1apIDJXRgPZk2ghVSvi08bpLfwEGDwvtbpQ57hDEK3txN58TQRrPDdZyIzxjoDAO7
	E5KV0Sig=
X-Gm-Gg: AZFdTZf5FC+hNAgyUqk46FyuLltlXTcYdAPuHB6N/24umt4DAxHcor8v4Xr2uydpNk2
	H1x0ozz0t+Nf+sBIO6aqRCxHrGJShG4VgTCVGMUi3NGf0THVFem73VxyFqKOp70j1LizIgkDn1N
	h27WY24QzWH8g0ZtKlGWjuRawr65FnfHmKfImwsgyxj1w137+jbECScuOoRfq81f1Z8VeEsIPI6
	j3neER88YWQjPI2wD2kab9v4pKTLtSeg2kFeng82PDyMKKL/1uAwBFCvhPDr6BA3wR8hGVdu7Bi
	PgK3wjHxfGM7Mg5bOxMjlJQ5QZJ8YYDWV4hQtQT7ybvZTkYpM4E2uR8Cyy0OXi2ogfevvyaPs0j
	eld3rUSpi0OY/uN/acEbwWpSkXnYTFq9mFD4eQu4qc1mdT30x1qFZc6L3vfRksxAaAm25EPGnzu
	zUko8HkATrF2FC9jYhEd/zXl8cgFXxAuTPFX9fajyhLraI0OCbN4AioThelP/nNuWJYTFdjW5Lo
	EPNx8627CWrRet/ctkBZ1pX2IFBgvWW8qiCmxRNyo9MdUhiV1WAqgVHTbpshVd8QGoMBSuFJLOR
	74FSzdLsRM9g8R9hbJRAF3GU3tIUVa3Jdczl05J9Nb+dfKzoM18+NhPPXW31hSIjVgkqSoJNOW/
	nLAsc5k+Ft4pjRo0IfF4l5h4vj0N+Xm61bEdRwA==
X-Received: by 2002:a05:600c:8286:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bdcf8e6505mr22415185e9.33.1797930116271;
        Tue, 22 Dec 2026 01:01:56 -0800 (PST)
Received: from localhost (p200300f65f125a0898dffe84ec564e50.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:98df:fe84:ec56:4e50])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm175480615e9.5.2026.12.22.01.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:01:55 -0800 (PST)
Date: Tue, 22 Dec 2026 10:01:52 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Subject: Re: [PATCH 1/6] ASoC: pcm179x-spi: Explicitly use PCM1792A instead
 of 0 in device-id array
Message-ID: <ayo73G9RxrpYxWeJ@monoceros>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
 <e10d43136d3ce233723117735bcdaf5b42fa6e05.1797875522.git.u.kleine-koenig@baylibre.com>
 <sashiko-outbox-283196@kernel.org>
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
	protocol="application/pgp-signature"; boundary="n23bvivq2org4sov"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-283196@kernel.org>


--n23bvivq2org4sov
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/6] ASoC: pcm179x-spi: Explicitly use PCM1792A instead
 of 0 in device-id array
MIME-Version: 1.0

Hello,

On Mon, Dec 21, 2026 at 08:11:17PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: pcm179x-spi: commit message falsely claims driver_data is
>   used
> --
>=20
> commit 31dca3ad021c3e6be1526bb9d11cb57aa96aa1f3
> Author: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
>=20
> ASoC: pcm179x-spi: Explicitly use PCM1792A instead of 0 in device-id array
>=20
> This commit replaces 0 with PCM1792A for the "pcm1792a" and "pcm179x"
> entries in pcm179x_spi_ids[].
>=20
> > The .driver_data values are used in the driver and a zero is interpreted
> > as PCM1792A.
>=20
> [Severity: Low]
> Are the .driver_data values in pcm179x_spi_ids[] actually used?
>=20
> pcm179x_spi_probe() delegates directly to pcm179x_common_init() without
> calling spi_get_device_match_data() or spi_get_device_id().
> pcm179x_common_init() only calls device_get_match_data(dev), which reads
> fwnode match data and never inspects spi_device_id.driver_data.

Right, device_get_match_data() only handles of-data, not spi. Looking
again pcm179x_of_match() also lacks a PCM1792A however. Will respin,
maybe next year.

Best regards
Uwe

--n23bvivq2org4sov
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsqPHYACgkQj4D7WH0S
/k4m7wf+NEFGLAQfM6ryEZoXMHMCCgEsOIQA95pcvngOc9E4PgEXPb0BvknWzgb1
H9CuS8IpP3QV2ojQlp49dLgL3TCAliqR7tFgNmRWkBVC+qejpgUJGI+iD+GqZWhu
4VPuzoEi7+wkjQCGYNthFkXSOLLciZapsxrNUeY83Z8ct/uxTe0laSSorl+oOD7D
1Np68qUyOJ+GXkepg3WP3dys5JyYfWFzvLsnmzf6+xV4rPPsyTu936WoBl7mXdo0
UE70QdDhi5PffUhUTXIC1dANMmf+7mjNY4gPDkX8hGw86hbUPczyBs+P7QrwKxOs
wkasOGJHdt+S0IyCRSVTwyHh4PLRFg==
=r7n2
-----END PGP SIGNATURE-----

--n23bvivq2org4sov--
