Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035221;
	b=qT8AtgWD5tuLAnVzOun+fH+Db3M2To5G2XHFhaqal7UnvHYeBgkvWmfzYhUq1D4FK4mY
	 zikan1qmsms39z7IE4zBb5N+iMoE9U0j2zvGov6dIMarfdhTDlQ2nCwpygZZc22lQVRri
	 FGN6TolC4NM1DinDuoxVsl8pFlXSan86QEF65gLZk9ile5PDbQs3RzNGjZNHlleswWq5n
	 FI52SQEEL3ktA/Hs7Lx5BWKFxWebqwBh8GSYiwLzAY9WiDNgK8IAaQEGnwsH4sKrU4f5O
	 4Ed0ZPGRty6zVPAo0xLCJMljxKbsiyDcWw+PbollNPQ2ntBDKVkUcxvwFXAR+729tIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RwYRMTPpQhyZZQbfELAW9t1Fcr6qvT9wdurdfr8X+gA=;
	b=sZchc+VDsi3RpXNJzDikZpa9xxKAZyxlvWhyoFhzjhGncVtPkGol8hv/zBW4eg5rktXw
	 6BIaTiYbvb+JGaeKpc23Ic+y2DG/IScQGyQFinrF+1hW+cKJ0xfusSvc2syLZXPkwqzRy
	 y6FAfnYduSnpcnA87O0v9qaw1Uuasp3D+4do9+orX2afgQBSUKWrJ9PVUXKf3Wfp9kisN
	 9YNQy4ppx81BgoXM531FNmicfj+Dh2guhZl92uv+N6TjND6ztqEiJhngB6CPtgS0gr3wY
	 IzouTU+SVD0pP4fCeyxFmmI9d5+DZXdXP+vETfLRqOgnRxL4jQXYEK4A/RkPeC4EZ5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=dpz1PJcW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB86C606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 10:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB86C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=dpz1PJcW
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so1824053766b.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 02:40:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035219; cv=none;
        d=google.com; s=arc-20260327;
        b=gZ89thGhEi+g/D7o70QPX2DiVf4goYC1f2aNm8cvDMk4EtFGjtUVZyWFCY+I2uESv0
         yjHgLBvnFUtDljROdretQ+p+GYuf/5qW2qg0ibl1V4aXPGJGotmnSkk7563mHaul170j
         pB2ZUzAltYSQWK+ENT1pm+0d+QX93M4XCsZ0R605AdVBcqJxPkmExMCqtKGH6i/kNAhP
         lTONfy6oDO+eI9sjwk1/IfQMeIhny4ZKwbgrNWhKJcPikta/TjL1Y5ZvF5yLdpPWifWh
         YRQ96T7UbQnZWEzsWlBU0dVj790v3PlAvVuZnqqsQOXLUE5KMvrqs8aMrCUa9O1h2byF
         Ss0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RwYRMTPpQhyZZQbfELAW9t1Fcr6qvT9wdurdfr8X+gA=;
        fh=8s/m3WFbgYWSrFq8O6qnuwJh8MouRhxqinKYkPkfiw0=;
        b=ZoVVkVLW3iXJZPSxc+cEQxZ52yFMFVKNBliiuCYzZEsi5nO6xKKNK1i16ATakkaDf1
         zjhPX4Uu4njQHGJEQisCudpUJIR3V98noDARGRpGsGaS65OOt2Wb/A1I/kmzpH8R/hqn
         i+ZipAF79qRv5FdqqjFzN8TnDamLobJpAIVkcGrtkdil9V3QulJq3gOJhrZL2AeL4H03
         t2wmSMBkwb1vkqg5gN//vGPmophkb8WpgOzyP8DXJK+8vhlDRUl1StdAXkA0CwZ+70Sv
         qKCKI4q0mjHr4iuPf9JDwfQ4W7Bgw+2L5dpfBf5V/BYppZrYG8YUQRVcekEOgol3hxKD
         q1nw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796035219; x=1796640019; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RwYRMTPpQhyZZQbfELAW9t1Fcr6qvT9wdurdfr8X+gA=;
        b=dpz1PJcWUP8A+uMao+8UWtKpI85rpBSCI6hU41MG5qZnmVEa3y41vulk/Bu9enN7aJ
         AtzOOPRHBCIqYbDc72P6IXykgFA4pySiLqnMBMt9ae7YneD0L2AFLx5BOHAZ3C3Riv0f
         1dj9Zh73oBSRnrCQyuOfVkhrOTRzk23BAw+zOMho5Y1NPcvtcUTKVGVe+B+z9gpMchwY
         4Fw64UGwYAsLdFN8IAEWnIEhe8ji7CZrige+zwCVN+vIRAtW7zvq84Xma8zinfkq+A3i
         HVyAlh9wXXpBc0je3WlAWpEBR5upwFHHPqhPwiON3XjUyjn7atztmJaxOuO9FmwxgoEq
         X+tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035219; x=1796640019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RwYRMTPpQhyZZQbfELAW9t1Fcr6qvT9wdurdfr8X+gA=;
        b=aytLIvgoOaQiTvtov241frgvSvHtYcxBWoL5pu/wrqp9ojvIbTRtLMRkOoAkT/o131
         pOV+iWPhRSFWljP7/Cw7dkvQiTjWZm+Ljc2W5x0tG0oSARSQbb81DnWTgP03SZ4zeEom
         DpGHay9/q8WLvUIlB7NZjFkYER1o4j/NQ8NV439srRLZ8xkpWOSL/6RZoB4Y4twHL+WJ
         HNTj5nqjzFMwYYIs2UFeoV1aA1jPIfRmQixT95I/5GAXAMaSaWJfo397O4Eqll0h/6nv
         wqX4R1osY87Ul2MnVGqSW6XRzysbFzSv21O/DRwUQOx8LMFU1+XnIXr2XW85tTtlGn7A
         yaBA==
X-Gm-Message-State: APuU4Z/VnRbJRvmaDbGuZa4O3ph/keXZsyYpkSstQvvySq9xoRP4Xmww
	RuZXF7ixJsZ7Spbv6LV4Bn5P+elXFeqWd2GJDckR6FlOKod9d0azyEECtodfJlqdp9tst5fGbCo
	NPWBHcfh5mIIVHKsQjFAi/+gIhE2caj9OsErLy5ZuIpWI/kB0VQVNOYc=
X-Gm-Gg: AZFdTZeys2l8nj4666GAN+L8eGxkTrfAZfA7J0HWHCxIVUHhXDccgWok8yplAh3s0/V
	iBcF7XMQ4tLtMxtSudHeaIqsyJTmaKVBxuvfUioz0XHT5hxgMsVaFTrCX09TDfHCR4fbahsyv37
	659Y3ylAjO9tzUOoO0Mo2MQVZnDg6u3Hb2xZoqnNGX5N0Uc2aZQUva+j6qzCKBegb4Cl8HiHUWm
	z5un5+u7zWUNv74HCLqZt/twJHAOH/v8NR2ZvdjvvlMS9A/zlgvB2ewdrcXZ2MywxKruXZd9Qpf
	Q+eWTvackTsuSUuW5b7xkmbaYmQ6lE86ac2CsxTBML7fiNv707K0Qow5yMhkJVu/Ya3O5CL3Spw
	rkKtGPi7iJiGyqQuPdVwRtj+KtUBEEYMK8nySsM0PhWAVPl+pG5k+EXKbXtBCUgPRayFlVQ==
X-Received: by 2002:a17:906:b758:b0:c2d:bd87:7fa7 with SMTP id
 a640c23a62f3a-c513ab0c35fmr1803842166b.24.1796035219027; Mon, 30 Nov 2026
 02:40:19 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130-pca953x-level-reenable-v1-1-a989d2505da4@flipper.net> <sashiko-outbox-240860@kernel.org>
In-Reply-To: <sashiko-outbox-240860@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 30 Nov 2026 14:40:10 +0400
X-Gm-Features: Aa3M54pxvkyvRbfoSjyA1vOLKcWBgZhHsKCocfRtJD5SrJrdWcuMrgthVfe98qI
Message-ID: <CAKTNdwEnh17gsrj=wLX87iKTbdj1FRjY0XPDpX8jQNHYQB1pQw@mail.gmail.com>
Subject: Re: [PATCH] gpio: pca953x: Re-check level-triggered lines that stay active
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:29=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] gpio: pca953x: deadlock with disable_irq() on irq_wake_thread()
> - [Medium] gpio: pca953x: spurious recheck in pca953x_irq_set_type()
>   when disabled
> --
>
> commit 8dd2b0c1488595f3c519717f339414a171ce7d99
> Author: Alexey Charkov <alchark@flipper.net>
>
> gpio: pca953x: Re-check level-triggered lines that stay active
>
> This commit wakes the expander's IRQ thread to re-scan input registers
> after handling a level-triggered interrupt, enabling one, or switching an
> enabled interrupt to level triggering.
>
> > diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> > index 270cea8b4b492..e8ff948f392ca 100644
> > --- a/drivers/gpio/gpio-pca953x.c
> > +++ b/drivers/gpio/gpio-pca953x.c
> [ ... ]
> > @@ -899,6 +913,15 @@ static void pca953x_irq_bus_sync_unlock(struct irq=
_data *d)
> >               pca953x_gpio_direction_input_unlocked(&chip->gpio_chip, l=
evel);
> >
> >  out:
> > +     /*
> > +      * The chip only interrupts on input changes, so a level-triggere=
d line
> > +      * that is already active when enabled would go unnoticed.
> > +      */
> > +     if (chip->irq_level_recheck) {
> > +             chip->irq_level_recheck =3D false;
> > +             irq_wake_thread(chip->client->irq, chip);
> > +     }
> > +
> >       mutex_unlock(&chip->irq_lock);
> >  }
> >
> > @@ -919,6 +942,9 @@ static int pca953x_irq_set_type(struct irq_data *d,=
 unsigned int type)
> >       assign_bit(hwirq, chip->irq_trig_level_low, type & IRQ_TYPE_LEVEL=
_LOW);
> >       assign_bit(hwirq, chip->irq_trig_level_high, type & IRQ_TYPE_LEVE=
L_HIGH);
> >
> > +     if ((type & IRQ_TYPE_LEVEL_MASK) && test_bit(hwirq, chip->irq_mas=
k))
> > +             chip->irq_level_recheck =3D true;
> > +
> >       return 0;
> >  }
>
> [Severity: Medium]
> Does checking test_bit(hwirq, chip->irq_mask) here wake the IRQ thread
> even when the interrupt is disabled?
>
> Because pca953x_irq_chip does not implement .irq_disable, disable_irq()
> disables the line lazily without calling pca953x_irq_mask(), leaving
> hwirq set in chip->irq_mask.  Calling irq_set_irq_type() on a lazily
> disabled line therefore sets chip->irq_level_recheck and triggers an I2C
> input scan (clearing the hardware interrupt condition on the expander and
> updating chip->irq_stat) while the consumer still has the interrupt
> disabled.  Should this check !irqd_irq_disabled(d) instead?

Valid, albeit minor IMO. Just another I2C transaction. I can switch to
!irqd_irq_disabled(d) in v2, though.

> [ ... ]
>
> > @@ -1055,9 +1083,25 @@ static irqreturn_t pca953x_irq_handler(int irq, =
void *devid)
> >
> >                       handle_nested_irq(nested_irq);
> >                       ret =3D 1;
> > +
> > +                     /*
> > +                      * The chip interrupts again only once an input c=
hanges,
> > +                      * so a level still active after its handler, as =
when a
> > +                      * new event came in while the handler cleared th=
e last
> > +                      * one, would go unnoticed: read the inputs again=
. Not
> > +                      * while the consumer keeps the interrupt disable=
d, which
> > +                      * would only spin, as enabling it re-checks anyw=
ay.
> > +                      */
> > +                     if ((test_bit(level, chip->irq_trig_level_low) ||
> > +                          test_bit(level, chip->irq_trig_level_high)) =
&&
> > +                         !irqd_irq_disabled(irq_get_irq_data(nested_ir=
q)))
> > +                             recheck =3D true;
> >               }
> >       }
> >
> > +     if (recheck)
> > +             irq_wake_thread(chip->client->irq, chip);
> > +
> >       return IRQ_RETVAL(ret);
> >  }
>
> [Severity: High]
> Can calling irq_wake_thread(chip->client->irq, chip) deadlock with
> pca953x_save_context() during suspend?
>
> pca953x_save_context() holds chip->i2c_lock while calling
> disable_irq(chip->client->irq):
>
> drivers/gpio/gpio-pca953x.c:pca953x_save_context() {
>         guard(mutex)(&chip->i2c_lock);
>
>         /* Disable IRQ to prevent early triggering while regmap "cache on=
ly" is on */
>         if (chip->client->irq > 0)
>                 disable_irq(chip->client->irq);
>         regcache_cache_only(chip->regmap, true);
> }
>
> Neither irq_wake_thread() nor __irq_wake_thread() checks whether
> chip->client->irq has IRQD_IRQ_DISABLED set, so waking the parent IRQ
> thread increments desc->threads_active and schedules another run of
> pca953x_irq_handler():
>
> CPU0                              CPU1 (irq/client->irq)
> pca953x_irq_handler()
>   pca953x_irq_pending()
>     lock(&chip->i2c_lock)
>     unlock(&chip->i2c_lock)
>                                   pca953x_save_context()
>                                     lock(&chip->i2c_lock)
>                                     disable_irq(chip->client->irq)
>                                       __disable_irq_nosync()
>                                       synchronize_irq()
>                                         /* waits for threads_active =3D=
=3D 0 */
>   handle_nested_irq(nested_irq)
>   irq_wake_thread(client->irq, chip)
>     /* sets IRQTF_RUNTHREAD,
>        increments threads_active */
> pca953x_irq_handler()
>   pca953x_irq_pending()
>     lock(&chip->i2c_lock)         <-- deadlock
>
> In addition, pca953x_irq_bus_sync_unlock() can call
> irq_wake_thread(chip->client->irq, chip) after pca953x_save_context() has
> disabled chip->client->irq and placed regmap into cache-only mode.

Valid, I'll fix in v2.

Best regards,
Alexey
