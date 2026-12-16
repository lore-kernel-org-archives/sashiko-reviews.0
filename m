Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453416;
	b=o7oU7jybZZpzDVnfIEOz9jsoOuSKU8Y/WIpjHbTCKl8c9zWAWXUX3ThIPZ2uRZtzn3D1
	 5ju0J3fzGD31jv9+BqvGbihOPj2lopFTWqsRY8ij+eHmraGhSpNtVetYopOE2VttcqqDh
	 w7Q/Sc9i3fRWWEnPU05P7rltfJwOlcuCReeT1Pjm1tIOp1bjP6lxKYVoGkTK6SjWKvsXN
	 OP1wcNkr7QXlDHqVSiODC8SRvO1Mh0ED0+2NFP+B+5kxtSXfjgyuo+hcVhICCpjf/Bbhg
	 f4uHEtR6g53xesHQaZOMLmzWNtY35s4GWeHAlCE2y/ESEfu10lVnbCpFxjc+Av1FDCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ysHqMnSYwnTl8W0aMCm8QP6Ghcr3iIe9HZf3Zq3Fg5U=;
	b=yIzXgqc2HQYwZj9zGkHfMlDOmkOKKSEgZp3w4/O2efe8hkqfoZf4s4Cr1xAcP/GlYTKt
	 bj5wDtWGSZGR0sgxx3YkGmJMlK/Jqbb/D0bRsr11CGR4mXUPIEo4Jd2//0HxxpkTbsi0V
	 IBkWgjC6XpMFaVQRq7U7Xa5k/1YBZ1Ysl1n6VunPqGslzX9BRu8FDaZEjxrsMndZqQypN
	 nxavaNjiRnyuM+enMyz1Ss3hoJokesY53kNPIeEbL1sdI2AzqBqBBG0PuDissi4ryPqHR
	 c05RiAuTZBnGfLErAWlVxdHDqKpZ1HJ/NiiuYr1Y+h59dEP+LpVNfEoSnMshbQzjz7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQKhdHx4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86538606A69F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 20:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86538606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQKhdHx4
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-9a103509210so531998241.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 12:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453414; cv=none;
        d=google.com; s=arc-20260327;
        b=khOjhxRiLBGRZFD1sxytPEywcf0BjJQHYnLSDqXNJVpo5bZDtY4Q9LjDRNweMFNpx3
         WZpPcpMj5I0VtlkAsMSlPoArbR6PkIGS/fjL5wq7X3gajXBUPCJVhsnCnvdSMlivnrTU
         drxC0/TYgGrPz/geTF0LEsmtsK/MEEJ3nS5tHCI3+h961PxV8Dz6lkb+gOLpApqbSYfJ
         qX2dcDOPRyvNp7ooXXJYUvXPfogSzWQsmDVj6UZ/NqW1ny8u7PnfiF304YUrX6uGMVGq
         4BdJ2ruIhiIPEXGQ1zYP5oWTK1E4dVTkH72zz8HVD/Tza561/aosm/Eq+6e/dhkYORv9
         JBJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ysHqMnSYwnTl8W0aMCm8QP6Ghcr3iIe9HZf3Zq3Fg5U=;
        fh=DHjdiazyXdowSKc8QFJ0cQPiw6JytCzKGsbsz5/ouWo=;
        b=aMu0nKFvAEDvwDrQFJCsxvr1rwgAdjCQTfmLWplsGIMbS7g44ou8M1lDo7btS0J9iN
         vYNdQkiqDoVPzAlEWhhTB2kkR8Sv8Escc2xiybaLYXmNFmh/P3974l5R+QPxrRIVr7m4
         woeVsK/OiXrzOvG3aE8lF+CLKZC03jMMAwJRXfgfw0EUPrt35Nncyw5xyjVPbeUYeAXH
         VLzvjU0vTnjFXdyH5DewXSKJGy0pyrOoMpBbUX3VPAx6La+NgOpXco6RIgrGVDCv0/+B
         72GcYZIK4YpafT93KR2UgpUFALQMbzcc1lvM6aTMoMd6spQJEVSVLbMdHYXQqov1cNID
         ZH0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453414; x=1798058214; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ysHqMnSYwnTl8W0aMCm8QP6Ghcr3iIe9HZf3Zq3Fg5U=;
        b=CQKhdHx4ySPNhnxNtjAjPBXgfQIvYF4iplqLHj1KyiBjLAclN0dw9/V9D3ybjfwzbN
         lq+fhPto6jhc4e1zm8aSwpUqTaQe9F+43ZtuwK/WsNSIvD94r1UjXdQJUuhK69qefCJZ
         5L7LhiijMENoPm3NTFkJAoSFKfLhOZij783aA3buqlZ6e9+qlk5juRlZoTMymTYbikMi
         9s6wy003hkhiRdLOw+3shEW+jfgLAMOqtnNV7fm2/6E2nhNvD5IAPWdGedGRqQK+JAxI
         Lfhy2yq4BsSLkDowIVXzlOcAK/MWxrqGiYF5uRQmTNCrHyJjXk0fhn1BCPuy3zSiYyM1
         2dAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453414; x=1798058214;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysHqMnSYwnTl8W0aMCm8QP6Ghcr3iIe9HZf3Zq3Fg5U=;
        b=PU+FT05sSSGXqIZfT12y6Y7s+tF3IpYL4/19zEeus3Jb/KWA/Sf26lgjin5Xfz+vgH
         B/YEDd9w80neWSzs9bvmrGW8W5RS3jUGdeyXxaOHprB51Jc0Ch8M9gMAvy4/DF1O2Tkc
         5+wLCi5JsPtQxMMc15UeF1HVLUt+faKgEQgsCrgnt9OgkvulDsLFJADlEIv2TaAX86HX
         M5039KADddc1zb7dnTAdDGm8q6Z6gA5beyRzySNXz6e4k7pwtPHPSSh4VGX4EksoUdzF
         gNstt8iZxMumK3a6MU3ZTxLuFzjczq1KSyFBvEBCDha8efkwrLMvcPsSyMOLWnJwipVh
         xP2g==
X-Gm-Message-State: AB4q+uHCkf768YKg3PqHI8AcTBIW/7hug/EqN0WgAXrM8Js4bUhsp5V9
	DDCRDLWVThWO+m4TRSZdqCBNao+iv/psuuz/0CmL4QrFIQu16dyL0CMOqBTouddhZgiyMs3dLQ0
	akzx881t3+2EnYTI0tNCWtus3ACi1xR/nA8mdygEAOQ==
X-Gm-Gg: AZFdTZeDnwHkAzJdQIlo1D/B6s2R2ZfqrN71JIYE9jfMCd3mPIYwrT5l35AI1NIzn+f
	/a9Hes5yAStk0qPHkyCOxyt6UNy26YRSBw64k3NEA1JxKN/8maNNlTyAzT27dVojlYyQ616XG/9
	jtHm+F0nDtCxfHf6qcnH4bV5nZvKQ1rahK8OGOkEt45oL8NrxhdCuxtHVb724hVZAqXPZSrx9vU
	Xl2CUWsvAsc3mWyu2h9bHuPf59STOqFWdaqz+Pn5S+XF/zNyx2dgJxQXtJWTbFjnuSlz5UJj1wX
	gOxukAQ6/aYFG++nNam0j6B+maqqNhK1LUOggQEbCO1iIBshHikvYXnhnr03IN/y/nO4REmE+2N
	Dp/Wpr4UZGpKQIfZNIpDjCRfkD05UmUZVpBrLtYoM2+EQ2AWAi5nnHWhPI+grqOWhdGfLkb8k5d
	HLpHLYj/JkV2fEik0HU6ysN0vRtBaVop/62p0ymaG+Tb24strzsZU7QNQtuesg39zYH9xAB5zJz
	M6rAO0ab+wwg19IcXzK85OGJU1X/1eZhVNcdgqGfDUFX1DLahbX
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id
 ada2fe7eead31-7dbd2521ca5mr1631653137.10.1797453414392; Wed, 16 Dec 2026
 12:36:54 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
 <20261215-submit-sun8i-rxall-v1-v6-2-784f50f01fcb@gmail.com> <sashiko-outbox-273692@kernel.org>
In-Reply-To: <sashiko-outbox-273692@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 13:36:42 -0700
X-Gm-Features: Aa3M54rkIFzmApGfcyOuZVkiSeZYQ9NPTW3nj86H-h9Z7I83UoNnEq9YlAkQcVo
Message-ID: <CADvTj4p1ShYbO=+G=gXf4qmT7Er0McYEiPTaOzy2sJ=K-_4XPA@mail.gmail.com>
Subject: Re: [PATCH net-next v6 2/7] net: stmmac: dwmac-sun8i: deliver RX
 checksum errors to the stack
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: stmmac: sun8i_dwmac_rx_status() fails to discard
>   RDES0_SA_FILTER_FAIL
> --
>
> commit b089b8c61ae82996e7a720e7ed61adb9e2f2f270
> Author: James Hilliard <james.hilliard1@gmail.com>
>
> net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
>
> This commit enables RX error forwarding on dwmac-sun8i and adds a per-MAC
> RX status decoder so frames with IP or transport checksum errors are
> delivered to the stack with CHECKSUM_NONE instead of being dropped.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > index fdd0f53b41232..90acbec394d4b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>
> [ ... ]
>
> > @@ -1086,6 +1083,83 @@ static const struct stmmac_ops sun8i_dwmac_ops =
=3D {
> >       .set_mac_loopback =3D sun8i_dwmac_set_mac_loopback,
> >  };
> >
> > +static void sun8i_dwmac_rx_error_stats(struct stmmac_extra_stats *x, u=
32 status)
> > +{
>
> [ ... ]
>
> > +     if (status & RDES0_SA_FILTER_FAIL)
> > +             x->sa_filter_fail++;
>
> [ ... ]
>
> > +}
> > +
> > +static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct =
dma_desc *p)
> > +{
> > +     const u32 csum_mask =3D RDES0_IPC_CSUM_ERROR | RDES0_PAYLOAD_CSUM=
_ERR;
> > +     const u32 dma_errors =3D RDES0_DESCRIPTOR_ERROR | RDES0_OVERFLOW_=
ERROR;
> > +     const u32 wire_errors =3D RDES0_CRC_ERROR | RDES0_MII_ERROR |
> > +                             RDES0_RECEIVE_WATCHDOG | RDES0_COLLISION =
|
> > +                             RDES0_LENGTH_ERROR;
>
> [ ... ]
>
> > +     if (unlikely(status & (RDES0_ERROR_SUMMARY | wire_errors | dma_er=
rors))) {
> > +             sun8i_dwmac_rx_error_stats(x, status);
> > +             if (status & dma_errors)
> > +                     return discard_frame;
> > +             /* An unexplained error summary is not a checksum verdict=
. */
> > +             if (!(status & wire_errors) &&
> > +                 (!(status & RDES0_FRAME_TYPE) || !(status & csum_mask=
)))
> > +                     return discard_frame;
> > +     }
>
> [Severity: Low]
> Should sun8i_dwmac_rx_status() discard frames when RDES0_SA_FILTER_FAIL
> is set?
>
> sun8i_dwmac_rx_error_stats() counts RDES0_SA_FILTER_FAIL in
> x->sa_filter_fail, but RDES0_SA_FILTER_FAIL is omitted from dma_errors
> and wire_errors.

AFAICT we don't actually enable source address filtering on sun8i.

sun8i_dwmac_set_filter() programs the unicast and multicast address
lists using sun8i_dwmac_set_umac_addr(), which sets MAC_ADDR_TYPE_DST
for the additional address slots. I don't see anywhere that we
configure these slots for source address filtering.

> When RDES0_SA_FILTER_FAIL is set alongside RDES0_FRAME_TYPE and a bit in
> csum_mask, sun8i_dwmac_rx_status() increments x->sa_filter_fail and
> falls through to return csum_none, delivering the frame to the stack
> instead of returning discard_frame.

That is what the decoder would do given that combination of status
bits, but I'm not aware of a configuration in which the sun8i hardware
would actually report that combination.

> If hardware sets RDES0_SA_FILTER_FAIL without RDES0_ERROR_SUMMARY, the
> error block is skipped altogether, bypassing both x->sa_filter_fail
> accounting and frame discard.

The existing ndesc_get_rx_status() decoder also only accounts for
RDES0_SA_FILTER_FAIL when RDES0_ERROR_SUMMARY is set and doesn't
independently discard frames based on RDES0_SA_FILTER_FAIL.

An address filter indication by itself isn't evidence of a malformed
frame or a checksum error.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-s=
un8i-rxall-v1-v6-0-784f50f01fcb@gmail.com?part=3D2
