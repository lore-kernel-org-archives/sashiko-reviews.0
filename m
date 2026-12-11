Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796987306;
	b=l4sVqshyPA5+J9foTX8oMLyqmaAubnVha09TNaPTimBek6XHc9GWqaycJPFL50xiamDN
	 9L/G4JIj5AMhtRnMTjrRni9NaV/fceh+RxRJszfZcYxERU+FZvKwT+QWHE98jXKXX3Pm/
	 QFajQlbDCTDsQ2IWrS62MXmLuywgIZDZL+zCntpnKsDhQ8HgLVw4HfIPCrUzzthgF4CKD
	 uKZ68FGbSMTLGEX4aL2Qv2bw5ZtEF9iyPJTS0BWru2AWv9RGaG3Hd695S7gc6IGF/4tJe
	 arjnC6ib/d/A8DTlF3lCxv2rUtheFNnGt4b9ayxdZC7YlUNGM/xKjhHep+y82Mah4qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=X1uXMCoZfkClHcVCLEe5EKR4YGqcULtL9esHnKEEIsQ=;
	b=C+2aZH2UJWe9VFmSdlZZBqquZA5YzIVckEFtpAw+W4ZiThW8u5lzPLWKxqUcw8OerGSk
	 U78j8i5jfYVx5ZoZuGGQy+TTwg4Kim7QJxgdUzVZ3EFntN6dUt6a5XW9JOLzNQtQEJSdZ
	 8Uwklxq094z8N9GRDjqOnkhnowMh6pZWR9PrtpL9LJNAiheh8vOIux7gYWOhgUytykUfV
	 7P/G6DQ4Eo1AqqMxk5WgJN16kyqHW8QutgujCmHarfcpzIbIc9UMUYwAgUd6AUSMKx/jK
	 vwqKMfNWdA3EsUtjzL9BnPNBCEFvRQh5iC11LnTCL5J4oWW+gsCy4vffaarjraMj+UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Ust8OMRS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1081F606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 11:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1081F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Ust8OMRS
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d28f75d62so125554866b.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:08:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796987304; cv=none;
        d=google.com; s=arc-20260327;
        b=G5VpnzaOsVwr6i9Mx4pKLHi2u3IfgsDVzu3IP+7TJUh6YJES8I4Kq4S+sODMRpnEnp
         ftakf1unfuj+dFjkoTIIjVTScIr/C8sKgU10VIAs4pJfgIOna+zgAIkSHFgICFXCTMJJ
         RNtmNdtuZOJuQVNIiJkI58d0IEmRqeDwk4LImsgACSlhdR3U0aqrFFJGgi2T/LYFToLF
         ErYWL7zpThLZLHUCSsufsIMUvVL1nX7CS6ny0z+19Ug04UQPl3LARmtYFLfVKXWIFw40
         r/SyzcEdrv4Q3C0TskL4WAtMrBcv30Ih4TDUwsEPSa4DWSa1yWfssOsZoDmt+qv5ncrc
         zWSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X1uXMCoZfkClHcVCLEe5EKR4YGqcULtL9esHnKEEIsQ=;
        fh=8s/m3WFbgYWSrFq8O6qnuwJh8MouRhxqinKYkPkfiw0=;
        b=IgA8fWk0JfZnEh8JSOYBajTIRvmxR2H4eePZRLT76UoifrMAQzupaToV5Ef7FpA/Lb
         riBoItiqeIY79KY3T16y3gg4+Xi5/IjsFeBtDZNN0V/URU3KsjlpNFTEAB2rYhvewV4I
         GnIAwvt5L1fPVjCKHP6IB6zwHN+h5yoWpMNo4hZRhTNwKRDrumVjJ563B4fwcvUkPbez
         aMHh5v62aGd1AuSRjytnCDwAV1q9kJ9345Rsotc1clwACdXFvVnaNPBaXb+UbyOj0qpH
         X0LQhFLvOjsYNDlkpWSpqiXugMFL11OKgsobLQV+CYwzxYHHFVaw7VGSaR3hB6rl3Txk
         xnOA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796987304; x=1797592104; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X1uXMCoZfkClHcVCLEe5EKR4YGqcULtL9esHnKEEIsQ=;
        b=Ust8OMRSWcgHN3ClCGF1cwQUyB8m4NG8lUxgqNzkv/6FtlLASkT3tDe7T2VvrRmbsf
         ejrdTMc+6FWdGGezI+mFe6fWcXeg5MdA2SC++HPFEP3Vc7itzQv1aH8Kaq9VnxJD/xN2
         ODfPLi1999sVkirYfA6N06RoMTJEpFd8ZEMMuu9nkUqiFuBMF5T4XXPdtB7mLRqiuAqf
         XxGLcnJFj/yUdRpeWuqBpNNin4/EOvkQ8ssRjY3ibxgRAW0xoLBOkASUh2hjLUCZvcBI
         FwNdKOPgbkqzORJsaUjc8XKJ+AylZxqpyGD/G31PSi522KG9MQbhD4Tt83WTBd3ASDHe
         fhbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987304; x=1797592104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1uXMCoZfkClHcVCLEe5EKR4YGqcULtL9esHnKEEIsQ=;
        b=Yt9xqaNaxir9eFDSSFOyjIeMzTBY7xwiZCV2GEZiRrBkh6pMJRiKhf9nEEdWlaDAjI
         vTjumEBYowm52gmJX+HK65RCy/ZJdgilk1aQJN/Lv8QwxndnkFz1p6+CI86cWyAieecq
         93/OPrHCulRrSy4BR/KpB0Vp84U70q/28aP6fVoUUplxo9y3Vb6TIv33N5L61ygCRARo
         3m/rfv0IGhExYq+3sND0YWB3b9/aOXLopjYyl7hxM6J6DpqEDdiZWmkveR5pLgFVkL1D
         8oYEurzY7p/tvW4VTjEbO9Zlm9DaxlK9Jf8PcqrKVMe0OsoDtHXi+5OadJqEn0pVkczT
         blHA==
X-Gm-Message-State: AB4q+uFgBjXmZU1F2udx2ypsO/MNRve+Xm9cIh72MjtmS8sE9t+llsL5
	W/gw1EARaGieMs+HvX25yc/ZI84NrMziyzo2ZKMeg7ge4BQwjvuMju3b51sXWtlY1M/PXoRukf9
	cj54bMW9JRGxjsSGmdewHkxk2F0yF3jGsupOSrz9EA+ejtsmDCpra
X-Gm-Gg: AZFdTZfrDsPWr1xPa9D+EmMQGAlamRau9d2ThCqTn0K9QB49IT76iehJso4HrpaCAtK
	ZYQ08DngUAnfBLICSLTWgZZGODulG7b6mFhl93XGwsNawsfjRGRuSIetyaNbCeLb4EkNfzqqHm1
	mbkfEkWd1BJtiTFyDRebqALLR4tTlKZ/lvkhsJ4Y6A0kKL8O50kMWwM38RLmA7EMm21sy6I4lx5
	+xftYlE10HEwlvXKV+WVKpTDQxw4zlsK1gt/qeue5yFypu7S21C4KwEXpdN0kNQ2CpvM5v9APY2
	DhHFAILkJJ+gL5ey6MUXrvT2IppR1h9SXm14TGdSJGCYX1sjkp0psX1ykZcAK3pk7+mDoJA7eQg
	moN7CoGpCZaP5OZYaTVB6lPenTAeGf745czTQgI9TqXkBMia59I/mk5Gi3V2gadbPiGoQnnEUgM
	/PLhn1pjm483I9E+k=
X-Received: by 2002:a17:907:3fa3:b0:c55:5185:3a40 with SMTP id
 a640c23a62f3a-c55d10b0976mr146984066b.11.1796987304319; Fri, 11 Dec 2026
 03:08:24 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-4-5faa8dccbddb@flipper.net> <sashiko-outbox-263104@kernel.org>
In-Reply-To: <sashiko-outbox-263104@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 15:08:15 +0400
X-Gm-Features: Aa3M54o5NcogD4fVqyQ2_hKuzPIEcdrhUAPCx6TFQRYG0u_W-c54OdntFrSRkuM
Message-ID: <CAKTNdwEYnUL+HY-EZkBXym0GAuAOebnsg9x_4uyPpiZaD-7Tvg@mail.gmail.com>
Subject: Re: [PATCH v3 4/6] gpio: pca953x: Re-check level-triggered lines when enabled
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:34=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] gpio: pca953x: premature irq_level_recheck write races with
>   pca953x_irq_scan()
> - [Medium] gpio: pca953x: pca953x_irq_bus_sync_unlock() wakes IRQ thread
>   during suspend
> - [Medium] gpio: pca953x: pca953x_restore_context() clears suspended
>   before enable_irq()
> --
>
> commit cf09543fce4b89238f9b750398777a610b5946fc
> Author: Alexey Charkov <alchark@flipper.net>
>
> gpio: pca953x: Re-check level-triggered lines when enabled
>
> This commit adds an .irq_enable callback and updates .irq_set_type to
> schedule an IRQ thread rescan when a level-triggered line is enabled or
> switched to level triggering, while deferring rescans during suspend.
>
> > diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> > index 28b3ec2d0061a..c030bd4996077 100644
> > --- a/drivers/gpio/gpio-pca953x.c
> > +++ b/drivers/gpio/gpio-pca953x.c
>
> [ ... ]
>
> > @@ -841,6 +842,17 @@ static bool pca953x_irq_is_level(struct pca953x_ch=
ip *chip, irq_hw_number_t hwir
> >              test_bit(hwirq, chip->irq_trig_level_high);
> >  }
> >
> > +static void pca953x_irq_enable(struct irq_data *d)
> > +{
> > +     struct gpio_chip *gc =3D irq_data_get_irq_chip_data(d);
> > +     struct pca953x_chip *chip =3D gpiochip_get_data(gc);
> > +
> > +     pca953x_irq_unmask(d);
> > +
> > +     if (pca953x_irq_is_level(chip, irqd_to_hwirq(d)))
> > +             WRITE_ONCE(chip->irq_level_recheck, true);
> > +}
> > +
> >  static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
> >  {
> >       struct gpio_chip *gc =3D irq_data_get_irq_chip_data(d);
>
> [Severity: Medium]
> Can setting chip->irq_level_recheck here (and in pca953x_irq_set_type())
> race with pca953x_irq_scan() and drop the pending recheck?
>
> CPU0                              CPU1
> enable_irq()
>   pca953x_irq_enable()
>     irq_level_recheck =3D true
>                                   pca953x_irq_handler()
>                                     pca953x_irq_scan()
>                                       lock(&chip->i2c_lock)
>                                       irq_level_recheck =3D false
>                                       pca953x_irq_pending()
>                                         <-- pin still output/masked
>                                       unlock(&chip->i2c_lock)
>   pca953x_irq_bus_sync_unlock()
>     pca953x_irq_bus_sync()
>       lock(&chip->i2c_lock)
>       ... update direction/mask
>       unlock(&chip->i2c_lock)
>     pca953x_irq_level_recheck()   <-- sees false, skips wakeup
>
> pca953x_irq_scan() synchronizes on chip->i2c_lock rather than
> chip->irq_lock.  If an interrupt on another pin runs pca953x_irq_scan()
> before pca953x_irq_bus_sync() acquires chip->i2c_lock, it clears
> chip->irq_level_recheck while the pin direction, PCAL953X_INT_MASK, or
> PCAL953X_IN_LATCH registers are not yet updated, so the newly enabled
> level-triggered line is missed until another input changes.
>
> Recording the recheck request under chip->irq_lock and publishing
> chip->irq_level_recheck inside pca953x_irq_bus_sync() under chip->i2c_loc=
k
> after committing the register updates would close this window.

Seems valid, will add in v4 after waiting for any other feedback.

> [ ... ]
>
> > @@ -1490,6 +1514,7 @@ static int pca953x_restore_context(struct pca953x=
_chip *chip)
> >                       regcache_cache_only(chip->regmap, true);
> >                       return ret;
> >               }
> > +             chip->suspended =3D false;
> >       }
> >
> >       /* Only once the IRQ thread can read the inputs */
>
> [Severity: Medium]
> Can clearing chip->suspended before enable_irq(chip->client->irq) leave a=
n
> active level-triggered line unhandled after resume?
>
> CPU0                              CPU1
> pca953x_restore_context()
>   lock(&chip->i2c_lock)
>   chip->suspended =3D false
>   unlock(&chip->i2c_lock)
>                                   pca953x_irq_bus_sync_unlock()
>                                     irq_wake_thread()
>                                   pca953x_irq_handler()
>                                     iter 1: scans and dispatches line
>                                     iter 2: pca953x_irq_scan()
>                                       irq_level_recheck =3D false
>                                     stop =3D handled && irqd_irq_disabled=
()
>                                       <-- true, enable_irq() not called y=
et
>   enable_irq(chip->client->irq)
>   pca953x_irq_level_recheck()     <-- sees false, skips wakeup
>                                     pca953x_irq_defer_levels()
>                                       irq_level_recheck =3D true
>                                     return  <-- active line left unhandle=
d
>
> Once chip->suspended is false, a concurrent pca953x_irq_bus_sync_unlock()
> can wake the IRQ thread while irqd_irq_disabled() is still true.  If the
> level line stays active into the second iteration, pca953x_irq_handler()
> can defer it after pca953x_restore_context() has already checked
> chip->irq_level_recheck and returned.

This looks a bit far-fetched, because it will need a consumer to call
enable_irq() before its provider resumes. I can skip the wake in
bus_sync_unlock while the expander's own IRQ is disabled, though -
that's reasonably easy, and also helps somewhat with the next one.

> [ ... ]
>
> > @@ -1511,6 +1536,7 @@ static void pca953x_save_context(struct pca953x_c=
hip *chip)
> >       /* Only now: disable_irq() waits for the IRQ thread, which takes =
it */
> >       guard(mutex)(&chip->i2c_lock);
> >       regcache_cache_only(chip->regmap, true);
> > +     chip->suspended =3D true;
> >  }
> >
> >  static int pca953x_suspend(struct device *dev)
>
> [Severity: Medium]
> Can pca953x_irq_bus_sync_unlock() wake the parent IRQ thread after
> disable_irq() returns and run nested handlers against a suspended expande=
r?
>
> CPU0                              CPU1
> pca953x_save_context()
>   disable_irq(chip->client->irq)
>                                   pca953x_irq_bus_sync_unlock()
>                                     pca953x_irq_level_recheck()
>                                       irq_wake_thread()
>                                   pca953x_irq_handler()
>                                     pca953x_irq_scan()
>                                       lock(&chip->i2c_lock)
>                                       suspended is false, scans inputs
>                                       unlock(&chip->i2c_lock)
>   lock(&chip->i2c_lock)
>   regcache_cache_only(..., true)
>   chip->suspended =3D true
>   unlock(&chip->i2c_lock)
> pca953x_suspend()
>   regulator_disable(...)
>                                     pca953x_irq_dispatch()
>                                       handle_nested_irq() <-- powered off
>
> irq_wake_thread() does not check irqd_irq_disabled(), so
> pca953x_irq_bus_sync_unlock() can wake the thread between disable_irq()
> and setting chip->suspended.  On the first iteration of
> pca953x_irq_handler(), handled is false so stop is false, letting
> handle_nested_irq() run after pca953x_suspend() enables cache-only mode
> and disables the regulator.

Same ordering violation as above. Sounds reasonably easy to fix
though, so why not.

> In addition, once chip->suspended and chip->irq_level_recheck are both
> true, pca953x_irq_scan() leaves irq_level_recheck set, so every later
> pca953x_irq_bus_sync_unlock() while suspended wakes the IRQ thread and
> runs irq_finalize_oneshot() on the parent IRQ controller.
>
> Setting chip->suspended before disable_irq() (or synchronizing the IRQ
> thread after setting it) and checking !chip->suspended under
> chip->i2c_lock before waking the thread would prevent both issues.

Ditto.

Best regards,
Alexey
