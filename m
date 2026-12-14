Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248955;
	b=0agTgEbinjwMMmLEAa5B5RkagyW+hBs0zPaeO2ZsCuSHnm+PwZLXGbry8QJiuZ/hT/k4
	 TNPCtNLMwiwu7LBZjv5YUO7PRYmvSb7Atx3i/nmWp2hTINsaVBX+wSAFbLT7y85089tFj
	 EEsJfeLNMJCC4VtSTyfEvINCuix7fytY8soJurkfIsPCxNJaCMw0CrxfnlJwOFNRvpnNQ
	 sz++NiE6+cCzm7wFQkC+1l6q1bgJacwbPzKD5+ot1ASUWOwvNPkAOeoFMzMbX5NPbKFzX
	 ggyvKaaUsdyW6OLp/cPUZd8+0O/FHnZPUrepxV8s76ozWLNXiuIwLQTCU0a8XuKwOqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cSXQ+NMbyFgKNbx0zgxT1L1vSmytfAfgvzU9LmQqvZg=;
	b=rCJkXpJ5IiuuNCeusaB/d2rdQHNVLNpC1w9B08Hy2/RAgxHVLN7nNSNtGbOmwA9LbxdR
	 iC6DuBsKHAM9jD5Ux5cvCO7xnSKdqc3A3Z7kGNPZOPeo9fhfZ6ogXC/+y7SogESCQyc3v
	 osE9jz7JfXaqOQkdLAExI1lQZUvNbC7P0KvsFEYKT8gA5zV7nMO/thRV5ZzPE+APOPbHH
	 S4oyR/zWKFN5hwQMYhTL8Rhi9b2x3dIgH/4v31MokmON1yy+/S35BsVgNDuZAPXunwrp2
	 3JCRxd47n8M52IA7G6re8sMNXFw+SLUTBZqLai7oDeKfUDTZUrbyVh7LpGoo/i8RmtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02JJfksg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE47606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 11:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02JJfksg
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55fc7e8596fso11977951cf.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 03:49:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797248954; cv=none;
        d=google.com; s=arc-20260327;
        b=sSnTBuepe2SGV6eE7SbwQK4KRslprff71ZhVp3bU0bPm5Mq2pOKWOiS3meZTYcfICU
         MItgYIvY3RhzkXJpfUKDKoQg9jmV+EdMCnSlDkzpQ7hN9OKSU68CnKqvF8HVnLCilY6V
         /6dXS+hglLDPeg6yYx6Rck+rfsbf6qpYELaVNhQywpgpxtCvyE4pNEXqXkA86LHGrkgK
         3ECj6kJuyJFIhAInxdl00YitrPKgrvMOEuODMp6YYvZ4hs+6NkHhaBXcKNXXkUZ5ZAOB
         AStSr6BFVT+ast/t51knbLg/ZPZlm6SVDvGuBRCaFSzNQG/DpOO4wS4z4J1lj4OZb8+y
         +FQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cSXQ+NMbyFgKNbx0zgxT1L1vSmytfAfgvzU9LmQqvZg=;
        fh=/2/TVb8EmMqD0c6FnZUIl35MxfX2j1aZ0hEPu1HIwXo=;
        b=li4I4mbXkX31vnod9d1hiSBYvX/YQt8i0TJ5IjvDfxk/r25+SNgNqv59Q6lGHhkS8b
         Krgr1OMWhIITjHt4EMtCQt+iYe86z9WsAhSwkjJjh6Z/CpZLGAo5TRKK5zv/1Te1lQxM
         K10dZBB60P62tmvHt+cJvT1zm+bGdMcZ6OyBJqongGaVMyTd1o4zVDudIHD0XKJXCipj
         2joEjf5GdJOlgRJFV3UT5wiI4q95fJ+fVrluTiKCaeh+iVlCJtz4N9AACC/9kDvwu4bx
         qb9+U/QesBXgdurpXP928GN4I1Kh3dtJJQ7IJOAVQixnGDw44QGwaQv1sCyhbOaFHIa7
         ObXA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248954; x=1797853754; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cSXQ+NMbyFgKNbx0zgxT1L1vSmytfAfgvzU9LmQqvZg=;
        b=02JJfksgnSUKeI99V+Fnmmd+z4UNpWWyrFe1EVpNLF8f5A4CzC7T2a39B+u40zRn/a
         M1x51JknuLBquM6P4vbyeCRc2dqmexAxa8C3WwL6Tongo+BKuoLmWfZPidyckvIg95fq
         QX7lda924osCc1PoN53Vtc60esT0Hlr5NmxH2SYtgs3zKFAjBCWkDQfH6GmfvcfI9n+P
         /6kIayFSZaWdLmJIZJ6cP7G7JMsgpDvumAbom1YligPwiA7IoKMLDWXYxuq1ZHJCOZv+
         3UwmxIn+PeEkFsEcPFXDADe0mcioEIO+gxsXmXQgA5Wz3pdmPXlotCsl6hZHS+PGmuPG
         ySdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248954; x=1797853754;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSXQ+NMbyFgKNbx0zgxT1L1vSmytfAfgvzU9LmQqvZg=;
        b=KsONpdgSkAqZ4EqXJR6RZ8+cd+Hiz+W5nEYcVzDZOy4z5NKrJfr8krbfecM1+IURGp
         Te19ZMBM0DnLtm/Oc8M2QzXoEzljcFsewSnvknXIg1sAxxoc9lM0vt1UoeHUbulLddWP
         KSSzRXtY4lSuwoHYoaWO8Euir8g9fKtaFci7h75WeHk9IVzZjRjf4wDlLfLOk0XLpmDU
         r2gBC+/H1gT8ceGwYI8j3dp+P9CAWVk07X2UzoMPNrLvtate5xoSjx2bixCAvYvzYxwp
         cdjmfrsDqTw8wqNVKgGCKdh1zenHEda0mBDip6Kk9oM/xkAS0It2TX0PjupbFMjnbhEG
         dxDw==
X-Gm-Message-State: APuU4Z+yfoq0lcrwE+AlMh/LDauUlh7U3JuaJXf+rogikCyKqNQy7WUR
	9xIHj5pNRnrRxrj1uzmGZpc0Y86YHKlfS/a56K4b3S+dewwL/heRM6guRfqxSZI16VhYPlrU4nK
	zeBTk1GB5z+Jn3/zypjE42qXo6XBXBU+xkJtT
X-Gm-Gg: AZFdTZcz7+ZI1JrMrl1BYwysqRYCKDN0znxlnducWHNqsOS+YGqzGt+pG+q7N78WhXF
	ZTpuq5eCo3CZ0vkulCJBg+4o1L+xVsOi54ErG6b/sSgqrutgt+82oTK3NwA7XNxMOkIMd1LKslp
	R6CTasCSK5jqhkuabfIcsr7s4TY3iCQHiMf4x4hI9cXHY/ynysTFxN8ZQKFJ5qiUGbHabRG+nKp
	6AI2Pe1pVClLSjhjR10UABrGXm/02+jgWfckAmnXUgEfAI4x9X8Qtgg0HfqzbJ3gjN+9ZCP72AD
	xbtc+4j0ZI6+evwCDXZcAOegiA+0qzoQWRw+71DWdz06U29HdCTeEStGjQ1z6muI2v4ZiG6+HcL
	4RxlaABRDOmXT7uCObQWyyFBGMqbcFbDSjDmJ92lkaWmGWH+6WvO/D+5IhjXlHeQWuekRdw==
X-Received: by 2002:a05:622a:191e:b0:535:a5f8:a5c4 with SMTP id
 d75a77b69052e-55eab5e2adbmr116339661cf.68.1797248953895; Mon, 14 Dec 2026
 03:49:13 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
 <20261211-sdhi_hs400-v5-3-d885ad14bdf6@bp.renesas.com> <sashiko-outbox-263847@kernel.org>
In-Reply-To: <sashiko-outbox-263847@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 14 Dec 2026 11:49:03 +0000
X-Gm-Features: Aa3M54pz6a2PSTvTArGZEsQ4dRgcyTT15TkhQRU5ebwQTj3OQ4VmtmBQNrZkPIU
Message-ID: <CADT+UeCjE=Pm+Yk_07G9rRfDJVPYPH7Ahkkxtt8CCDRDPPbaFw@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
To: sashiko-reviews@lists.linux.dev
Cc: wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:41=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mmc: renesas_sdhi: HS400MODE2 max_shift guard bypassed in
>   hs400_complete()
> - [Medium] mmc: renesas_sdhi_set_clock() prematurely disables HS400 at
>   clocks <=3D 52 MHz
> - [Low] mmc: renesas_sdhi: redundant hs400_clk field duplicates
>   hs400_active
> --
>
> commit e8ee653fd661fb41cdab8dc18d783470d5d36f84
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> mmc: renesas_sdhi: Add RZ/G3L HS400 support
>
> This commit adds eMMC HS400 support for the RZ/G3L SoC by introducing the
> TMIO_MMC_HS400MODE2 flag, configuring RZG3L_SDHI_SCC_HS400MODE2 alongside
> TMPPORT2, and restricting the SD_CLK divider to 0 while HS400 is active.
>
> > diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas=
_sdhi.h
> > index a1e79cc847a34..7b63a5d9e7259 100644
> > --- a/drivers/mmc/host/renesas_sdhi.h
> > +++ b/drivers/mmc/host/renesas_sdhi.h
> > @@ -96,6 +96,8 @@ struct renesas_sdhi {
> >       const u8 *adjust_hs400_calib_table;
> >       bool needs_adjust_hs400;
> >       bool card_is_sdio;
> > +     bool hs400_active;      /* HS400 enabled in hardware */
> > +     bool hs400_clk;         /* divider bypassed for HS400 clock */
> >
> >       /* Tuning values: 1 for success, 0 for failure */
> >       DECLARE_BITMAP(taps, BITS_PER_LONG);
>
> [Severity: Low]
> Is hs400_clk redundant with hs400_active?  Every read of priv->hs400_clk =
is
> in renesas_sdhi_set_clock() or its callees renesas_sdhi_clk_update() and
> renesas_sdhi_clk_get_rate() when new_clock !=3D 0, after priv->hs400_clk =
has
> just been set to priv->hs400_active.
>
> Dropping hs400_clk and checking priv->hs400_active (gated on
> TMIO_MMC_HS400MODE2 where needed) would avoid duplicating the state.


OK will drop hs400_clk.
>
> > diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/re=
nesas_sdhi_core.c
> > index 05ea1bb0dc6de..c11be11baf298 100644
> > --- a/drivers/mmc/host/renesas_sdhi_core.c
> > +++ b/drivers/mmc/host/renesas_sdhi_core.c
>
> [ ... ]
>
> > @@ -181,7 +182,13 @@ static unsigned int renesas_sdhi_clk_update(struct=
 tmio_mmc_host *host,
> >        * for 533.333333 MHz will selects a slower 400 MHz due to roundi=
ng
> >        * error (533333333 Hz / 4 * 4 =3D 533333332 Hz < 533333333 Hz)).
> >        */
> > -     for (i =3D min(ilog2(host->pdata->max_divider), ilog2(UINT_MAX / =
new_clock)); i >=3D 0; i--) {
> > +     /* RZ/G3L HS400 bypasses the SD_CLK divider, so only shift 0 is v=
alid */
> > +     if ((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_clk=
)
> > +             max_shift =3D 0;
> > +     else
> > +             max_shift =3D ilog2(host->pdata->max_divider);
> > +
> > +     for (i =3D min(max_shift, ilog2(UINT_MAX / new_clock)); i >=3D 0;=
 i--) {
>
> [Severity: High]
> Can this max_shift =3D 0 guard ever run when entering HS400?
>
> renesas_sdhi_hs400_complete() calls renesas_sdhi_set_clock() while
> mmc_doing_tune(host->mmc) is always true (set in mmc_init_card() and
> mmc_retune() around mmc_select_hs400()).  renesas_sdhi_clk_update() then
> returns early before reaching max_shift =3D 0 or clk_set_rate():
>
> drivers/mmc/host/renesas_sdhi_core.c:renesas_sdhi_clk_update() {
>     ...
>         if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2) || mmc_doing_tune(=
host->mmc))
>                 return renesas_sdhi_clk_get_rate(host, priv->clk);
>     ...
> }
>
> Because priv->clk keeps the pre-tuning rate selected with max_shift =3D 1=
1,
> forcing clk =3D 0 with the internal /2 divider bypassed overclocks the bu=
s.
> On RZ/G3L with max-frequency =3D 90 MHz, HS200 picks SD0 =3D 600 MHz and =
tunes
> at 75 MHz, so HS400 entry drives the bus at 150 MHz and breaks transfers.

Previously, sashiko was happy with this change.

OK will fix like below


 20 diff --git a/drivers/mmc/host/renesas_sdhi_core.c
b/drivers/mmc/host/renesas_sdhi_core.c
 21 index 250d136bef57..c914d6c6ba76 100644
 22 --- a/drivers/mmc/host/renesas_sdhi_core.c
 23 +++ b/drivers/mmc/host/renesas_sdhi_core.c
 24 @@ -157,7 +157,15 @@ static unsigned int
renesas_sdhi_clk_update(struct tmio_mmc_host *host,
 25          * SoC (may work for others, but untested) or b) if the
SCC needs its
 26          * clock during tuning, so we don't change the external
clock setup.
 27          */
 28 -       if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2) ||
mmc_doing_tune(host->mmc))
 29 +       if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2))
 30 +               return renesas_sdhi_clk_get_rate(host, priv->clk);
 31 +
 32 +       /*
 33 +        * hs400_complete() runs while the core is flagged as
tuning, but the
 34 +        * HS400 divider bypass needs the parent rate to be
reselected.
 35 +        */
 36 +       if (mmc_doing_tune(host->mmc) &&
 37 +           !((host->pdata->flags & TMIO_MMC_HS400MODE2) &&
priv->hs400_active))
 38                 return renesas_sdhi_clk_get_rate(host, priv->clk);


>
> [ ... ]
>
> > @@ -226,14 +233,33 @@ static void renesas_sdhi_sclken(struct tmio_mmc_h=
ost *host, bool enable)
> >       }
> >  }
> >
> > +static void __renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host=
,
> > +                                         struct renesas_sdhi *priv);
> > +
> >  static void renesas_sdhi_set_clock(struct tmio_mmc_host *host,
> >                                  unsigned int new_clock)
> >  {
> > +     struct renesas_sdhi *priv =3D host_to_priv(host);
> >       unsigned int clk_margin;
> >       u64 clk =3D 0, clock;
> >
> >       renesas_sdhi_sclken(host, false);
> >
> > +     if (host->pdata->flags & TMIO_MMC_HS400MODE2) {
> > +             /*
> > +              * While HS400 is enabled in hardware only divider 0 is a=
llowed.
> > +              * Leaving HS400 (e.g. mmc_hs400_to_hs200()) lowers the c=
lock
> > +              * before the core calls prepare_hs400_tuning(), so disab=
le
> > +              * HS400 here once a non-HS400 clock is requested.
> > +              */
> > +             if (priv->hs400_active && new_clock &&
> > +                 new_clock <=3D MMC_HIGH_52_MAX_DTR)
> > +                     __renesas_sdhi_reset_hs400_mode(host, priv);
> > +
> > +             if (new_clock)
> > +                     priv->hs400_clk =3D priv->hs400_active;
> > +     }
>
> [Severity: Medium]
> Could this <=3D MMC_HIGH_52_MAX_DTR check disable HS400 while the card st=
ays
> in HS400 mode?
>
> renesas_sdhi_hs400_complete() sets priv->hs400_active =3D true and then c=
alls
> renesas_sdhi_set_clock(host, host->mmc->ios.clock).  With max-frequency a=
t
> or below 52 MHz (or when mmc_clock_opt_set() throttles the clock), this
> disables HS400 on the host while the card stays in HS400, breaking I/O.

OK will fix like below

 21 diff --git a/drivers/mmc/host/renesas_sdhi_core.c
b/drivers/mmc/host/renesas_sdhi_core.c
 22 index c11be11baf29..250d136bef57 100644
 23 --- a/drivers/mmc/host/renesas_sdhi_core.c
 24 +++ b/drivers/mmc/host/renesas_sdhi_core.c
 25 @@ -250,10 +250,10 @@ static void renesas_sdhi_set_clock(struct
tmio_mmc_host *host,
 26                  * While HS400 is enabled in hardware only divider
0 is allowed.
 27                  * Leaving HS400 (e.g. mmc_hs400_to_hs200())
lowers the clock
 28                  * before the core calls prepare_hs400_tuning(),
so disable
 29 -                * HS400 here once a non-HS400 clock is requested.
 30 +                * HS400 here once the timing is no longer HS400.
 31                  */
 32                 if (priv->hs400_active && new_clock &&
 33 -                   new_clock <=3D MMC_HIGH_52_MAX_DTR)
 34 +                   host->mmc->ios.timing !=3D MMC_TIMING_MMC_HS400)
