Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338483;
	b=HK5XnkxdSgIl1pXEiyMubg4Q3V/n/jLJ0RpEEhXMHlJOJsuTfS3mELTIbd0hgonMwOwC
	 4KN13E5bQm4YEWXWL/mhCbec0htfLb7K4aYLpA/q4MmY+Ptr0rutQLxtdgG9ulG5zv1r7
	 UlCy+xcoD/hQm7Gld/eWB5Ty3O0ifBX8o7S2mueKxYyw2eFal0hGI6Ezvd68aZseB0hwO
	 3GC8gQ/9PAYKlm+4TknOkKew6fvQOiGyMa41B4847FcowG+l/2mYVZn18LLUv2hdyLUMN
	 mfTOt/ZDr9ub0qTXvqpow7FPHq0L/cbIruDkO8i90oPIDMn8ezRZXYqEPch5nxuZ6ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AEx7G0M0STstsSQHRMrn2xDwMUHTKgPxqXFYzJDrNEI=;
	b=QM2h8rmtUSK+v85S3MCoolkCsOAnsxAz91E/GkIhfnHzTsJFTvITwEX4aCEJCS+jICbv
	 TOPxg2Wn8ZqDQhzCwiKMfqx5ilQTCZtxU55ayMXAVWO04+zmkpycTHSsw8JTmLsNCLhm3
	 f3PBnBXP5q/sClWNzbpkRiaPaWMszVYfUC0KA7mv+0P9ceyvlmXPCamqfWTQA3YxIq4hw
	 w5E5izdJwxLvE4miMZzESPlw+L7jpxW6toSCpHQWoWm5zqbROMAHJQMEwHVmpjcIHzoom
	 7wQu4w7Zve74kSEi6Fnv+eZgs50DGLNIGyDCPppi1oX31AlYUX1R9V+ng88LkA1OWDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDz0LEma;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA10606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 12:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDz0LEma
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eaf398dd6so4231321cf.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 04:41:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797338482; cv=none;
        d=google.com; s=arc-20260327;
        b=Rh4iH1moqM904FmvpxB96/heAZpIJfYgStrCeLDDCxYvo+0/tnQH0TuS59cQ+r50DN
         Sf0PcPwzz74suLMqm2cSOykUt3NaA6hdl/79OMnWpsNY2/0kGRyopOokDTfZ8twlmKNj
         Ge/ZFFsOe7FDNPckRIFKmy3KyfSxSALXWX8Ua8363E4tJCNSf3aoWmEsAqiE6V+WMUhE
         50/Sp6waPrWpK9PnaNtJcXQcb6LafBfpD036N6jvO3YAnYZZSUqaBX3FTpcQ0PDzH8Ww
         2kSPJiL9beYeUfHHnB2Je1Ljo7+ouTWLHR/ktZ6JkzzidQgHRqfhzmZk0VbeIhjNjcs+
         NGxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AEx7G0M0STstsSQHRMrn2xDwMUHTKgPxqXFYzJDrNEI=;
        fh=ovoIV3eSQ8lwoP46mLx/1hpCZWJRZmZt86CkqVtrYmc=;
        b=O/e7wMh6Bko8AHBetQSdYCQR4m/DHHzEMBSKmzm9IMqKEcGXYhgXSUuqnSJCM5nv3B
         T8FO5d/VaLTcQPGUQdxTCiM4Nnm/X2dWYvYojvvlCv0OH/ozGb6wfT0jPc4NHNrDLRPR
         eTmpvvzrIkoDJPuEjBAcYX0pzN4bJE6PSUM9rWMXyurKvbfM7JaER2F4WMB3dO1kLCOb
         9BnDSstIRUgP+/RLHbcQheuEeRRVOUIQ2wwf1OgeRWgxR/dHtHeUOu9enfrVyjXKy1To
         nCfXpdDFc8oKc9JO/BmQrP7tdOxX3KHhGVGbSRBvd/3MLK1l5hFqQjxkzTtX2avfhjxI
         0PiQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797338482; x=1797943282; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AEx7G0M0STstsSQHRMrn2xDwMUHTKgPxqXFYzJDrNEI=;
        b=ZDz0LEmaAbtd0lKCxFCzVPV/aqBmWVz1Khj/GC87g9qL/v16Eb1qzuaKsdWFVAvcAP
         tXkI4kKLTnd0g7jUFzaeSO1rIkhnNSbWuqC14KxQgbNOUdKTD+qkJnjf9l6TAWy2qnbx
         vNIoQF8XdHppuel1qemWyffSDu9MSg17j+L6s6GeoTKI5K29JLC3znJV9TjOzb9AgJGN
         PKsLPSssCvZP/oYCj5KJwySUFCzXDzi40+AtaccTy2k7DDEbTFMTMg9zmmSRbFie2psi
         W3J4K6fRGg7yNYUrtp3akv3+o8KVCK80KNIVE7pJUQEnQslAEjwzGQ1E8vzFdkTRldHG
         3fTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338482; x=1797943282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AEx7G0M0STstsSQHRMrn2xDwMUHTKgPxqXFYzJDrNEI=;
        b=CEUy4lWcPpLVGMjocVOc6Fleqzbau3Ij/edzgV9s3A3duBZ44e+dGcoLj/r34mZWR1
         5IMHlq1IwzY8reOst5+bTGWYTszNQ63hw7X56iEW+6b+pk4QvCR0wS72l7g0mnmkcH7d
         7ggQC4CTL4etmMKFB9D422tzFoE7D6dWou3xttlHkOYzREFIxCCMw52mBacHXSkY22uK
         O0D8FECbb9oJursxjj0/ZPY92RHDPtOsRHXB3OghONCBKyoOQ7K9V1xo9OqzCsv90rqD
         9g4dIr73mEv7TggFv7AGphmq+GpU5N/2NgKyDU08RwHtgG3vXqsGLW4dAxHorCTNLbBu
         WiYw==
X-Gm-Message-State: AB4q+uEJZWy9vztHRKLninIZF+u3nwt2Wa0d7R6jbUim2m/jKEKX2gZm
	CVsZCRUsrf/i+AbZKvwmnF1Rp8+3EDY1s42nlQB5G1+M7dgTX8KPJHzQtaGLUzSf2ARZ69xN/6W
	4HsNq5zvWjVhnGWYX+p8WkWOx3BpOQKhh9A==
X-Gm-Gg: AZFdTZf1U6oA7pb1PZbxHvU0by+Ednc09tJHwe7/e3nllKOOHv6vA+T+DJbzHNYuzKV
	JcEv3vGLLkE63+NZBtXRqTac1t8l1LjdU0bar/ZmGgqSmacDTfyS6dt2QHRdIlbVk4sfQDqbCN9
	p+/s+oqAnqN2bJ0xcxSMhZMoYYT4lKuYNvwkAftDkC8WMLxgkEeMyfm4YomXgXlSgo4sLbz6GwG
	OOBk/N8K7BA6UwBfsl/Pvbo21vAaFeBfgCWgjA9O8u/latJ3jAFWfsSBsW3zAohAgR8CEKqSLnk
	LGifZv/+rq7CSrSLoZuhuNUg7oR8N1sxyQGBx3I59V1rrI4XO9H94TDoFJZ9ebrD1bLGTacLE5Z
	dXJ9Cvc2hLmax5dBWN9LCcus16VY1wIe87ieICRfxmYXRtC/n6sckK5JulTZEGpoShm6TVVVP6s
	ggvEBpdwI2w6B75H6j
X-Received: by 2002:a05:622a:353:b0:55c:9b4f:f35f with SMTP id
 d75a77b69052e-55eab5b3069mr169132701cf.49.1797338481482; Tue, 15 Dec 2026
 04:41:21 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
 <20261214-sdhi_hs400-v6-3-03c8ec67199b@bp.renesas.com> <sashiko-outbox-269267@kernel.org>
In-Reply-To: <sashiko-outbox-269267@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 15 Dec 2026 12:41:10 +0000
X-Gm-Features: Aa3M54ownGpLQMb3fDMP74Ni70ttDm9r7bGiaC5dED1BtNEiS2Siynsb7lU2zlc
Message-ID: <CADT+UeAB_p5uaj9fTC1DFJycGEavNpF+K7pPviNDEoAqRBBwgQ@mail.gmail.com>
Subject: Re: [PATCH v6 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
To: sashiko-reviews@lists.linux.dev
Cc: wsa+renesas@sang-engineering.com, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wolfram,

On Mon, Dec 14, 2026 at 6:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mmc: renesas_sdhi: asymmetric mmc_doing_tune() bypass breaks
>   HS400 retuning
> --
>
> commit 3e342f71fed57a33d965d56f76eb955060cd052f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> mmc: renesas_sdhi: Add RZ/G3L HS400 support
>
> This commit adds HS400 support for the RZ/G3L SoC by introducing the
> TMIO_MMC_HS400MODE2 flag, programming SDm_SCC_HS400MODE2, and tracking
> active HS400 hardware state for clock and divider handling.
>
> > diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/re=
nesas_sdhi_core.c
> > index 0e105512babac..f9a7aff6a7e3e 100644
> > --- a/drivers/mmc/host/renesas_sdhi_core.c
> > +++ b/drivers/mmc/host/renesas_sdhi_core.c
>
> [ ... ]
>
> > @@ -149,14 +150,22 @@ static unsigned int renesas_sdhi_clk_update(struc=
t tmio_mmc_host *host,
> >       unsigned int freq, diff, best_freq =3D 0, diff_min =3D ~0;
> >       unsigned int new_clock, clkh_shift =3D 0;
> >       unsigned int new_upper_limit;
> > -     int i;
> > +     int i, max_shift;
> >
> >       /*
> >        * We simply return the current rate if a) we are not on a R-Car =
Gen2+
> >        * SoC (may work for others, but untested) or b) if the SCC needs=
 its
> >        * clock during tuning, so we don't change the external clock set=
up.
> >        */
> > -     if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2) || mmc_doing_tune(=
host->mmc))
> > +     if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2))
> > +             return renesas_sdhi_clk_get_rate(host, priv->clk);
> > +
> > +     /*
> > +      * hs400_complete() runs while the core is flagged as tuning, but=
 the
> > +      * HS400 divider bypass needs the parent rate to be reselected.
> > +      */
> > +     if (mmc_doing_tune(host->mmc) &&
> > +         !((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_a=
ctive))
> >               return renesas_sdhi_clk_get_rate(host, priv->clk);
>
> [Severity: High]
> Does this asymmetric mmc_doing_tune() bypass break HS400 retuning on
> RZ/G3L?
>
> During mmc_retune(), host->doing_retune stays set across
> mmc_hs400_to_hs200(), mmc_execute_tuning(), and mmc_hs200_to_hs400().
> At the start of mmc_hs400_to_hs200(), mmc_set_clock() lowers the clock
> to hs_max_dtr while ios.timing is still MMC_TIMING_MMC_HS400.
>
> Because ios.timing has not changed yet, renesas_sdhi_set_clock() leaves
> priv->hs400_active true, so renesas_sdhi_clk_update() drops priv->clkh
> from 600 MHz to 200 MHz (50 MHz bus clock).  When mmc_hs400_to_hs200()
> later switches to MMC_TIMING_MMC_DDR52, priv->hs400_active is cleared.
>
> The subsequent mmc_set_bus_speed() call before tuning then hits the
> mmc_doing_tune() early return and stays at 50 MHz.  mmc_execute_tuning()
> calibrates HS200 taps at 50 MHz, and renesas_sdhi_hs400_complete()
> applies them before jumping to 150 MHz, causing CRC and data errors.
>
> Also, renesas_sdhi_hs400_complete() calls renesas_sdhi_set_clock()
> directly instead of tmio_mmc_set_ios(), so tmio_mmc_max_busy_timeout()
> is not updated after the clock jump, leaving max_busy_timeout 3x too larg=
e.

How to reproduce the above issue with retuning? Plese let me know.

Currently HS400 Works on G3L. Not sure how to reproduce the issue mentioned=
 by
Sashiko.

Cheers,
Biju
