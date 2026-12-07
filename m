Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663657;
	b=s26i2ja36Ivtr7aWhRXXOCn6AlcVjLTmlA8z3lp4xLZKWErT41jKu+6qMMbnfrXUoRoR
	 xk2e4XPEXSB1g3eGDudZ//tVx5O96Mf6XQXQFTglJHPvtyTfJcF68XAciIzU0WWPLIdkW
	 TWIlDYNiXj4T4gyzUbZBvpSw1x/jao8kHz2uzvR0+VVdR0NUl4nNE7Wg7KdPc5omav9vR
	 fPc0wFqHTgtOvZVJZXReBnX3HD+IhOjddYcsK+XejJC+7TINNiqCJ1rx1VZSfmjiA1hS4
	 lwp0CWNLOl7mifEmXHdyUfS/0GrJxm5fT2fs2uIJJz/aonRRsBFPOGbHfI4r1BGTZNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/0EZdcEZtJCB9j6BdJFzWPf7JIethb0QEXTOuophIfI=;
	b=Urf/SU7AD+ZjwN4FkDlfcfgZauY23pWJczZkfnKq75nnqHHJ0YpFFC1BBhnfC1b/o8DO
	 qOky057u4QkaEKZbqr8ZXzA0HDoA8tx/UxFj+oMXFL3ZkQPSqhIA6JETKaZYXzuKTqgIQ
	 KjH6hH/Z2RBflAASgVKIgTHvsIa6ax5V4Ze0tLVawHjnMxmAFRkQ95g6nqxiFBV7aLPhR
	 QMH9MNgsbOHBH6PJvHls9CQCUE1saSTDg+juNXMKu14U/8RnciGj5kgjEQ8lyXuiCLlHP
	 U8x3gAFpEWkB2UC2sU52HlUAPhLMqoWXG3pbHvfH7dANrYSLp+FX18JJVKCZQ1KFfjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=hFuCTiiq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288AA606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 17:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=hFuCTiiq
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so3808763d50.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 09:14:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663656; cv=none;
        d=google.com; s=arc-20260327;
        b=BwyvghOCRK+rCZ3b9Xv3kmeXAoqLRcMOdP4ACA3FKdBcAKn+II9//5oqpPLCPJ6jl4
         F/e4728Xwpylc/DvStWcgJd+iEHSKnBYSZmd3SOVxtY75CfZ5FsiHIzYl55f7UX5h2Y4
         W+SQJuUxTPrW54aGIb1NT0b8kuym7rPDsWd3mgOaJySMo9T9mipjGhuW4kPxHor5tVFo
         swdYXMaa0EkSfuAKIJH6CjLo3OPFWi5Z0yORtT6sE8QEHweprKkp5bV/aBxy4rW5dru4
         upx9jmyRN66/d2JEgqbG0h6rn0VYoYS5kiyUuQPNzK4Yzyth+ZOI/+JCnRzepnr2Nd30
         LYaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/0EZdcEZtJCB9j6BdJFzWPf7JIethb0QEXTOuophIfI=;
        fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
        b=UkRwXrcejGuxp3C6Om67m6DI8sM33/Sjv8IbHoPJt/hbJEDvfWJJlWVzqm/9c5+Wma
         N81CXjxmbCCu4bRBmanKlsGa6krCF1a8Btq4jhoT+Q6rmrfTWI+3ayV5hJeeC1/WiFb+
         dp5bCu911+q5WQsl4mA5tdY1wsg4V/DTk0jOePPZEBkPXGWp8idgW2gjfZ0b55NpKOqU
         KWBZw8l67eSK1cpCcRNBkLgRinCMRiEgku+79GLvk8Vsc8GnyG/GQdKkiknKQYLK1HGT
         xaRagAxzwCSJZdsoQqtH1+WjiS0qKmPw91ZbichgoHLKyjs47Ddm0ARQFnt99lKfUMN5
         i3Ag==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796663656; x=1797268456; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/0EZdcEZtJCB9j6BdJFzWPf7JIethb0QEXTOuophIfI=;
        b=hFuCTiiqX83KE5NiqnSHUtnGUtmi3SFGK/338O9fOlxYfqCz+CINAkgprfzK76Asb4
         kNYGbC2eQZ7saulBUVmMw0YnuI0R620yaRaRMdKTeg+PnkhBQ5zFGZHkHTaBAcW8mJrP
         kFJxLz592bHJA7+eygdA7N6HtmMyYuUqahDtw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663656; x=1797268456;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/0EZdcEZtJCB9j6BdJFzWPf7JIethb0QEXTOuophIfI=;
        b=cKH+5HfGXM2HoSPD/liMZ8f60L4VdNHcUuZ142nIIrSXI41odzM1VnMaOFW39/vFW9
         lUTHL33zu6GnyIZ3LAZqpjm5L1s1RP7CQQYDIXpe4fMMWwXvWED8rOrOso9bxpepJNCd
         21x6+sd+CQSkK6WfXN9//Rqx2tfn8Nci8ro41yJWVNlCUdvoII5bBzFw9puC8Y5ktcBD
         NBIn+tpczb5028RmOboXBS6gS+GLHqbA90Kp7nyOhwTqB56h6yDu169hefRST+mG2B4E
         LZ83WNW1QLa4CsBlGUiop32e5i5FDlr4cNc6iIcJ3LUfBbmJFqOfD/MTUh/z7PNGaX6k
         ezTQ==
X-Gm-Message-State: AB4q+uHgyLewjfoLqqhjIO6XgtGeBDekfkLIDZxXHf/kAdbLS8r8iQkh
	yfhnPgJbl+SQmvBR+VawOMxDF4NLeeCmPaU/EybG/cS8uia9GFVJ+4S1w1knMY5Enk9HzQGdixh
	g6XLirDbsvOwdM4drDtZkabQl66IXOtKzIWhDBcDzmFPnkIIrfLwgxGQ=
X-Gm-Gg: AZFdTZcA21Dawn3WxFXn0RNmv0e9ELZKn8T2ZCyBzAIV9hxLC/lPHGhjl0IDXv28uP4
	ABGi0BjmhzcTN1yG7wc3HAS4T7EGgNiSnSYEw/I+ZshmVXhaJrn8XaFXnRauF87Op2MJlaAS3xS
	DG52GwqXhgo3YcNQrAgW9J0HKemOV+ej1AlsbuhN2PpqAQD3SI8FvJ4YsG0B8i/qRitU+2HSYst
	v4+4yBDiEP3GXiTueedNyDlkXtafyJG0ZUXv3YIpitQ7Om5PcfI0eD44uj4QrMO78Zswanqwe/K
	OwddXhBKjI5SFlIh5AAPtSSzuYYYwIaPD90kptcvmY2nHZKrX0GxAnrzwfrLuSEPypDKd4ueMxf
	ks5tPp0g8JlmRHtP3oOcE8lSqI2HAtd2Il1POT3vWi0EWeBzlcN01ik64gNP9tgutsw==
X-Received: by 2002:a05:690e:1486:b0:675:6f9d:dd53 with SMTP id
 956f58d0204a3-67f6a3b861dmr3803877d50.8.1796663655952; Mon, 07 Dec 2026
 09:14:15 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207153223.1582744-1-dario.binacchi@amarulasolutions.com> <sashiko-outbox-254505@kernel.org>
In-Reply-To: <sashiko-outbox-254505@kernel.org>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 7 Dec 2026 18:14:04 +0100
X-Gm-Features: Aa3M54pFFHWh_P-ayszV_-PNCGXIxfeJt6p0tzlf29pYdOKvz7MBk_JPKd-y7gg
Message-ID: <CABGWkvo5W15TwzLV2YoDU0a4T82gB18pn-o=3tOMoCms_6GCkw@mail.gmail.com>
Subject: Re: [RFC PATCH] drm/stm: ltdc: disable the LTDC left enabled by the bootloader
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:44=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/stm: ltdc_stop() prematurely blanks display before probe
>   deferral
> - [Medium] drm/stm: ltdc_stop() uses arbitrary 5-6 ms delay without HW
>   sync
> - [Medium] drm/stm: ltdc_stop() uses clk_get_optional() for mandatory
>   STM32MP25 bus clock
> - [Low] drm/stm: missing Fixes trailer for boot-hang fix in
>   stm_drm_platform_probe()
> --
>
> commit 7d48717cf607191ca4f4be043c8a1fa3f40f63bd
> Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> > drm/stm: ltdc: disable the LTDC left enabled by the bootloader
> >
> > Removing the firmware framebuffer releases the LTDC clocks. If the
> > bootloader left the LTDC enabled, they are gated while it is still
> > fetching the framebuffer, which may hang the system, as seen on the
> > Engicam MicroGEA-STM32MP257D-RMM.
> >
> > Disable the LTDC before removing the firmware framebuffer and give
> > it time to stop, as gating the clocks right after disabling it is
> > not safe either.
> >
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> [Severity: Low]
> This fixes a boot hang introduced when stm_drm_platform_probe() started
> removing conflicting firmware framebuffers before stopping the LTDC.
> Should this include:
>
>   Fixes: 77177c934c9a ("drm/stm: remove conflicting framebuffers")

Yes, I will add it once the approach is settled

>
> > diff --git a/drivers/gpu/drm/stm/drv.c b/drivers/gpu/drm/stm/drv.c
> > index 0967b9b3451db..97a65e978a9b9 100644
> > --- a/drivers/gpu/drm/stm/drv.c
> > +++ b/drivers/gpu/drm/stm/drv.c
> > @@ -190,6 +190,10 @@ static int stm_drm_platform_probe(struct platform_=
device *pdev)
> >
> >       DRM_DEBUG("%s\n", __func__);
> >
> > +     ret =3D ltdc_stop(pdev);
> > +     if (ret)
> > +             return ret;
> > +
> >       ret =3D aperture_remove_all_conflicting_devices(drv_driver.name);
> >       if (ret)
> >               return ret;
>
> [Severity: Medium]
> Does calling ltdc_stop() here prematurely blank the bootloader display on
> deferred or failed probes?

The firmware framebuffer is already removed before drv_load(), so
the display is lost on a deferred probe with or without this patch.
Moving both steps into ltdc_load() is close to what the ST downstream
tree does, which is the question I asked in the RFC.

>
> drv_load() -> ltdc_load() resolves panels and bridges via
> drm_of_find_panel_or_bridge() and ltdc_encoder_init(), which routinely
> return -EPROBE_DEFER.  Stopping LTDC and removing simplefb beforehand
> blanks the screen on deferral and loses display output if probe fails.
>
> ltdc_stop() also duplicates MMIO mapping and clock setup that ltdc_load()
> repeats with devm_* APIs.  Moving LTDC shutdown and
> aperture_remove_all_conflicting_devices() into ltdc_load() after endpoint
> lookup succeeds, before asserting rstc, would avoid both issues.
>
> > diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
> > index 5311e0b3e8dcd..c6b1c59a7c5e9 100644
> > --- a/drivers/gpu/drm/stm/ltdc.c
> > +++ b/drivers/gpu/drm/stm/ltdc.c
>
> [ ... ]
>
> > @@ -1921,6 +1922,67 @@ int ltdc_resume(struct drm_device *ddev)
> >       return ret;
> >  }
> >
> > +/*
> > + * The clocks of an LTDC left enabled by the bootloader must not be ga=
ted while
> > + * it is fetching the framebuffer, so disable it before they are relea=
sed.
> > + */
> > +int ltdc_stop(struct platform_device *pdev)
> > +{
>
> [ ... ]
>
> > +     bus_clk =3D clk_get_optional(dev, "bus");
> > +     if (IS_ERR(bus_clk)) {
> > +             ret =3D PTR_ERR(bus_clk);
> > +             goto put_pixel_clk;
> > +     }
>
> [Severity: Medium]
> Can clk_get_optional() allow an unclocked register access on STM32MP25?

I will request the bus clock as ltdc_load() does in the next version.

>
> On st,stm32mp251-ltdc and st,stm32mp255-ltdc the bus clock is mandatory,
> as ltdc_load() enforces with devm_clk_get(dev, "bus").  If CK_BUS_LTDC
> returns -ENOENT (for example when filtered by RIFSC security in
> stm32_rcc_clock_init()), clk_get_optional() silently turns it into NULL.
>
> clk_prepare_enable(NULL) then succeeds as a no-op, leaving
> readl(regs + LTDC_GCR) to run with the bus clock disabled, which can
> trigger an external abort or bus hang during probe.
>
> [ ... ]
>
> > +     gcr =3D readl(regs + LTDC_GCR);
> > +     if (gcr & GCR_LTDCEN) {
> > +             writel(gcr & ~GCR_LTDCEN, regs + LTDC_GCR);
> > +             /* Let the LTDC stop before its clocks can be gated */
> > +             usleep_range(5000, 6000);
> > +     }
>
> [Severity: Medium]
> Is an arbitrary 5-6 ms delay enough to guarantee the LTDC has stopped
> fetching before its clocks are gated?

The delay is empirical, as I do not know the root cause. The runtime
path gates the clocks right after disabling the layers and the LTDC,
so the layers may be what makes the difference. I would rather hear
from the ST maintainers before testing more variants, as each one
takes about a thousand cold boots.

>
> This clears GCR_LTDCEN without flushing the posted write, disabling activ=
e
> layers, or polling hardware status to confirm scanout and bus transfers
> have quiesced.  5-6 ms is less than a third of a 60 Hz frame period, so
> with slower pixel clocks or bus contention the hang can still occur.
>
> Note also that ltdc_encoder_disable() -> ltdc_crtc_atomic_disable() ->
> ltdc_suspend() gates all LTDC clocks immediately with no delay after
> clearing GCR_LTDCEN, so either runtime suspend shares the same hazard or
> the difference in teardown (such as disabling layers) needs to be handled=
.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153223.15=
82744-1-dario.binacchi@amarulasolutions.com?part=3D1



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
