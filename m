Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798104001;
	b=OPBVM8ABFqI1Hr12xOnRjIE2vF01GXf4MJjl/a9bD3ALX4O9H9CgTlzSfWuVbPdZhKZt
	 dGH3G8lONDR8BRGewIJXLcn7HZWkY9vpwrgLVUpo919ZR01IADp3SFYu6umwP9sujYdzz
	 fpGuh97xSZxjcqi002ZjQfL4jaarfNHQKCYEKXx/BRib8F3QF5F58OyvadrHe4rVfbRFC
	 lvgZumqgnhXunmn+F3mJxCV2dchPTDub9zcCL4Lbp0ubaQVhL+e/MRziQALZhHkpJzP7l
	 ZFPgK0yYsNhe+75UF2QrxXx3jk8Gqt6+TP2oDy+v7a6OPbfoeEwxTyuJ53PFgKq5OFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YFtMQnDg1fan3aSQrmtq0Y+WmtMhtRGmVBgIveMg1Yw=;
	b=B2r9RER55sOeL3i+SJfFCfLHBIkY89HkFLyOis+0nO8neawNIzkLYsevayrCjUudvVV2
	 t31Kim2KHru+TqmTROatSexOtIB5WUny7hzTl9QZVJ7OGQD0Ad8Y7vME4ifOEJcNX7RBD
	 +vcssDTdHYYtoiWiame3HG1FurqZ2OGGTizfAMCmeuRgJdQgGjIlpVrnvAHZnnaVa7iTr
	 gUcx4NUQaq3V8h1LeguHsKIfFVaUUZbrFoF9jfq6yb1GHhOb8y/kvl68HTtDywFqwdyhZ
	 F9zWWw9vA/rpbGK5X87nU78+E201F0SHXOPKf2l8GuRpDJWduKbfjXkpb1u4ZUy/z8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbF5EXNL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC64606A338
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 09:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC64606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbF5EXNL
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-954564905e3so297587285a.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 01:20:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798104000; cv=none;
        d=google.com; s=arc-20260327;
        b=Foai/x/NX7fO/cNV4HLBlQjUy6aoZVCPtJXp+bwGTPU/tAmqCmDgCAx/uvAV666N6r
         V3qfe/Hih7bnfBM/KTBQA7zKQSP4zMV4oGvlUZ0WjnvFDhrui/JLNx2778JWZ2qw0pdo
         9J8BK3EUH7Yd4dFk9/BbwZNowmnM0siVccF3aBnUJfz2nwSDbbnMeLWkyshak0zu81ke
         aBYvmEYFej27FVLGg+urJ5RWHOwpV1EYxkGBA2aLOVX5n1bFW5hk/VV/0kY5i53usbBN
         wJkoWCP0feTDAUlF/FIh7CmDkYgMQHtq/NRmvPd9QQ4DTO9JDF84Z3W7J0cxeaO09pTx
         F3Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YFtMQnDg1fan3aSQrmtq0Y+WmtMhtRGmVBgIveMg1Yw=;
        fh=SKlRGCwKdtdyEF8Kb5l+vwcMyvzCcNyahRdpojZj6w8=;
        b=ac1+fybZwFlfKJZ7pQBeQNBzs90ClQwi9HNawJNzON7s/eTlGAv8mpf5hVX0ZFhNeV
         hrnaKa1nGC1AK3aN1qR5Zb7slV2JX5ckNkISVc5CFk7NZdxn75C/tAeL5XPDD2Ssz/LV
         EBP0ceRrrfxodyLMScgEg28ROT0waiCRANJ/2qU/XJr2Ehl8ALEBzqdAwZPlPL+tn4KF
         2g3lECKUY7dAMcFCZQLQ7OEv/aTKt4srwgvCMpa89n00zC1p5kj9V0oyVt4kmWVkfYrf
         42PD9Y3FZJpQx99zqy9YB4MyKBNDMzSZOJjYJn+IuxSmvTVF3nN3WozbCGKdXyB+C+sP
         RXXw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104000; x=1798708800; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YFtMQnDg1fan3aSQrmtq0Y+WmtMhtRGmVBgIveMg1Yw=;
        b=xbF5EXNLRHI2MY/cLrs1g1nSj5kgmfIYVHMFXvaEM1niEm3zhw3emLiJFJPZtO2jg8
         OHIN2jY8mKBzPj2LV1j84z8yVmYdN7SRw7I8GHm8oGSGUxtSpAGbzSa06ttaveD6THjt
         +2A9UnMFufaZtv3sDU9oyflitj51acu3O9WCI/UAYChV7O2sgM+7YKfRAfXY6JDCLUSJ
         0a7KW37N35p5iX5dTyRQtp/fu/vBczPUm11kbat0O/vpO7R4KLKaNFDNTJQ483H8R98I
         YdsfwLSgti0JrMTIV1hCVbPnqVC1L099PoO2NW2MEHHGD6zcL4O/7z2333br3gWWvXWb
         FoGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104000; x=1798708800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFtMQnDg1fan3aSQrmtq0Y+WmtMhtRGmVBgIveMg1Yw=;
        b=Qs5Cz5mYvUgEHyrSsTGwUnBthQyL9xh5yA2H9qZbm/l/RzE/jpnkHe5WEYzooN5a3M
         ONTJGX3UuAYBS2Ts3KLHIP3sVQO95kq87SzpLrz4/8vFKXgsjgbPHhVnyZE4Z3WbKyQM
         hHjnLcvIXLfXAMehsi+VlAUOTerd32aDeekHGPtSD2zEWplspJmSbwrZwcgqFWtjaVAb
         Wf+k9/8LDOIIaNmkfirtp+9+z+1P247Tl4uTlUYRhdb/TPqOBFHgxIxIQYJvz7xZF7f9
         D1WyXCXkSh/6nByO7EWn6x3lQ9b3y0fsEr39HmlyOfRLF0eTvQ0csRYqj81DQ+HQH3rK
         I3cA==
X-Gm-Message-State: AB4q+uGDuVnsjwq9wfbpaCroPxE4Yl6gbUYMmYS4l+Bk8K7eQyMoHqaD
	30c87jEehus85GzVNnCy0tg9MMsBiMTO0H8ASTCdDupQj5dhXZBZ+yjpOQwLI8UueaxhoEor6lQ
	wsSRIWOZJr92pJgB+eJ06pTxjIEP0O5daHbAh
X-Gm-Gg: AZFdTZf8fdqhXyGi3MPhkHex7CxF0nPgEShSpKZQDWk6dMv+wvQl6btZ+dBR5RIpG7I
	QCAXl4HbI43cdYf1o2X02DuiUTKdSSL9YqZDywnULJaWyrBMSzhbQFbYT8AlTS5jVAxo1dSaraj
	sZq1tgWWjQidEST+HDEVsizW/yphsWej0ryUMRawcRJcM83jsnSC2sMYjMkByvCDFGlS3J0GbKF
	qWL28C+W5uHAQaBuHx/pN1AR2sqLPFqrvuCZCCUPEX6SaOYoyOfm8pzchjusZ7bdXSsSO0EmaZA
	zMJMdZASYHYPR7MP+AHLrPiB8VrNa3poBC4fNlA+WLQ6rFWQ+DoQj1uTvFQGi7r3wrozINKQqmS
	z2e5UGuCxwsxETz6m4e9JTLBzZmTpC7wqaWZL8TDvOgnsrjSxh+SX7YVxmd8xqgUApd4hnJzuBj
	M4o25h
X-Received: by 2002:a05:6214:1c85:b0:924:7940:6ed0 with SMTP id
 6a1803df08f44-9249fd35aecmr160648206d6.19.1798103999691; Thu, 24 Dec 2026
 01:19:59 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-14-a0282524688@gmail.com> <sashiko-outbox-260712@kernel.org>
In-Reply-To: <sashiko-outbox-260712@kernel.org>
From: Ming Yu <a0282524688@gmail.com>
Date: Thu, 24 Dec 2026 17:19:49 +0800
X-Gm-Features: Aa3M54qWiwfXaJUOhgaCDggIbFWXBZB9CkOPOudtXBbTbhLNgV8y1-UWTE8GSvI
Message-ID: <CAOoeyxUbXXwC+s3apiPgSFNK6Gnj7xdSVEH1A2DKYYuKkNre6g@mail.gmail.com>
Subject: Re: [PATCH v11 13/13] mfd: nct6694: Add Host Interface (HIF) eSPI
 transport driver
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8810=E6=97=A5=E9=
=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:44=E5=AF=AB=E9=81=93=EF=BC=9A
>
...
> > diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> > index 8b969dc37312a..82ba54d74319c 100644
> > --- a/drivers/mfd/Kconfig
> > +++ b/drivers/mfd/Kconfig
> > @@ -1194,6 +1194,19 @@ config MFD_NCT6694
> >         Additional drivers must be enabled to utilize the specific
> >         functionalities of the device.
> >
> > +config MFD_NCT6694_HIF
> > +     tristate "Nuvoton NCT6694 HIF (eSPI) interface support"
> > +     depends on MFD_NCT6694 && HAS_IOPORT && ACPI
> > +     select REGMAP_MMIO
>
> [Severity: Low]
> Can CAN_NCT6694 be selected when MFD_NCT6694_HIF is enabled without
> CONFIG_USB?
>
> nct6694_hif_devs[] registers two nct6694-canfd cells, and nct6694_canfd.c
> uses only the MFD regmap interface with no USB calls.  However,
> CAN_NCT6694 lives inside "menu \"CAN USB interfaces\"" in
> drivers/net/can/usb/Kconfig, which has "depends on USB", so CAN-FD
> support cannot be built on USB-less HIF configurations.
>

Correct. This needs a change in the CAN tree, so I will send it to
linux-can as a separate patch.

> > diff --git a/drivers/mfd/nct6694-hif.c b/drivers/mfd/nct6694-hif.c
> > new file mode 100644
> > index 0000000000000..9e07cf3442f46
> > --- /dev/null
> > +++ b/drivers/mfd/nct6694-hif.c
> > @@ -0,0 +1,543 @@
>
> [ ... ]
>
> > +#define NCT6694_POLL_INTERVAL_US     10
> > +#define NCT6694_POLL_TIMEOUT_US              10000
>
> [Severity: High]
> Is a 10 ms poll timeout long enough for synchronous I2C commands?
>
> nct6694_hif_devs[] registers six nct6694-i2c adapters, and i2c-nct6694.c
> allows up to 64-byte synchronous transfers at baud rates down to 25 kHz.
> A 64-byte transaction at 25 kHz takes at least 23.4 ms on the wire
> (11.7 ms at 50 kHz), and modest clock stretching can also push 100 kHz
> transfers past 10 ms.
>
> When readb_poll_timeout() in nct6694_hif_xfer_msg() aborts with -ETIMEDOU=
T
> while firmware is still running the transfer, hctrl remains non-zero and
> stalls subsequent HIF commands while holding ddata->regmap->mutex.  The
> sibling USB transport uses a 1000 ms timeout (NCT6694_URB_TIMEOUT) for th=
e
> same firmware commands.
>

Will fix in v12.

> [ ... ]
>
> > +static int nct6694_hif_err_handling(struct nct6694 *ddata, unsigned ch=
ar err_status)
> > +{
> > +     switch (err_status) {
> > +     case NCT6694_NO_ERROR:
> > +             return 0;
>
> [Severity: Low]
> Can nct6694_hif_err_handling() share an implementation with
> nct6694_usb_err_handling() in nct6694-core.c?
>
> The two functions are identical, and both transport modules already depen=
d
> on nct6694-core.c.  Exporting a single helper from the core avoids keepin=
g
> the firmware status decoding in sync across two files.
>

Will fix in v12.

> [ ... ]
>
> > +static int nct6694_hif_regmap_read(void *context, const void *reg_buf,
> > +                                size_t reg_size, void *val_buf,
> > +                                size_t val_size)
> > +{
> > +     struct nct6694 *ddata =3D context;
> > +     struct nct6694_hif_data *hif_data =3D to_nct6694_hif_data(ddata);
> > +     u32 reg =3D get_unaligned_be32(reg_buf);
> > +     u8 hctrl =3D FIELD_GET(NCT6694_REG_HCTRL, reg);
> > +     const struct nct6694_cmd_header cmd_hd =3D {
> > +             .mod =3D FIELD_GET(NCT6694_REG_MOD, reg),
> > +             .offset =3D cpu_to_le16(FIELD_GET(NCT6694_REG_OFFSET, reg=
)),
> > +             .len =3D cpu_to_le16(val_size),
> > +     };
> > +
> > +     if (val_size > NCT6694_MAX_DATA_LEN)
> > +             return -EINVAL;
> > +
> > +     if (cmd_hd.mod =3D=3D NCT6694_RPT_MOD)
> > +             return regmap_bulk_read(hif_data->rpt_regmap,
> > +                                     FIELD_GET(NCT6694_REG_OFFSET, reg=
),
> > +                                     val_buf, val_size);
>
> [Severity: Medium]
> Does dispatching NCT6694_RPT_MOD inside the regmap_bus callbacks serializ=
e
> fast MMIO report accesses behind firmware polling?
>
> regmap_raw_read() and regmap_raw_write() take ddata->regmap->mutex before
> calling the bus callbacks.  Because gpio-nct6694.c uses NCT6694_RPT_MOD
> for GPIO operations and its IRQ handler, fast MMIO accesses block behind
> millisecond-scale I2C or CAN-FD polls in nct6694_hif_xfer_msg().
>
> rpt_regmap is an independent MMIO region with its own fast_io spinlock an=
d
> is already read without ddata->regmap->mutex in nct6694_hif_irq_handler()=
.
> Storing an optional rpt_regmap in struct nct6694 and dispatching
> NCT6694_RPT_MOD directly in nct6694_{read,write}_msg() would avoid this.
>

Will fix in v12.

> [ ... ]
>
> > +static int nct6694_hif_irq_init(struct nct6694_hif_data *hif_data, int=
 irq)
> > +{
> > +     struct nct6694_sio_data *sio_data =3D hif_data->sio_data;
> > +     struct irq_data *irq_data;
> > +     irq_hw_number_t hwirq;
> > +     int ret;
> > +
> > +     /* The chip is programmed with the SIRQ line, not the Linux irq n=
umber */
> > +     irq_data =3D irq_get_irq_data(irq);
> > +     if (!irq_data)
> > +             return -EINVAL;
> > +
> > +     hwirq =3D irqd_to_hwirq(irq_data);
> > +     if (hwirq > SIO_SHM_IRQ_NR_MAX)
> > +             return -ERANGE;
>
> [Severity: Medium]
> Can irqd_to_hwirq() program 0 or the wrong SIRQ line into
> SIO_REG_SHM_IRQ_NR?
>
> On legacy 8259A PIC x86 systems (such as noapic or !CONFIG_X86_IO_APIC),
> acpi_register_gsi_pic() returns the ISA IRQ without an irq_domain and
> init_ISA_irqs() leaves irq_data->hwirq at 0.  Because 0 is not rejected,
> SIO_REG_SHM_IRQ_NR is programmed with 0, which silently disables SHM
> interrupts.
>
> On multi-IO-APIC systems, mp_irqdomain_alloc() stores the per-IO-APIC pin
> index rather than the global GSI in irq_data->hwirq.  A GSI >=3D 24 on a
> secondary IO-APIC with local pin 1..15 passes this check and routes SHM
> interrupts to the wrong ISA SIRQ line.
>

Will reject hwirq 0 in v12. The multi-IO-APIC case does not apply:
serial IRQs are delivered to the chipset IO-APIC, which serves GSI
0-23, so its pin number is the ISA IRQ.

> [ ... ]
>
> > +     superio_outb(sio_data, SIO_REG_SHM_IRQ_NR, hwirq);
> > +
> > +     superio_exit(sio_data);
> > +
> > +     if (!devm_request_region(hif_data->core.dev,
> > +                              hif_data->shm_base + NCT6694_SHM_COFS_ST=
S,
> > +                              NCT6694_SHM_COFS_LEN, "nct6694-hif"))
> > +             return -EBUSY;
> > +
> > +     /* Keep the device quiet until the IRQ domain is ready */
> > +     nct6694_hif_irq_disable(hif_data);
> > +     outb(NCT6694_SHM_COFS_STS_COFS4W, hif_data->shm_base + NCT6694_SH=
M_COFS_STS);
>
> [Severity: Medium]
> Should SIO_REG_SHM_IRQ_NR be programmed only after claiming the COFS port=
s
> and masking the interrupt?
>
> Routing the SHM interrupt before masking COFS4W_IE and clearing stale
> COFS4W status opens a spurious-IRQ window on a shared SIRQ line if
> firmware or kexec left them set.  If devm_request_region() then returns
> -EBUSY, probe aborts with SIO_REG_SHM_IRQ_NR already modified in hardware=
.
>
> Exiting Super-I/O after reading shm_base, claiming the COFS region, and
> masking and clearing COFS4W before writing SIO_REG_SHM_IRQ_NR avoids both=
.
>

Will fix in v12.

> [ ... ]
>
> > +     ret =3D devm_request_threaded_irq(dev, irq, NULL, nct6694_hif_irq=
_handler,
> > +                                     IRQF_ONESHOT | IRQF_SHARED,
> > +                                     dev_name(dev), hif_data);
>
> [Severity: Medium]
> Why is nct6694_hif_irq_handler() registered as a threaded-only
> IRQF_ONESHOT handler when it never sleeps?
>
> The handler only performs inb()/outb(), a regmap_bulk_read() on the
> fast_io MMIO rpt_regmap, and generic_handle_domain_irq_safe().  Using
> IRQF_ONESHOT | IRQF_SHARED causes __setup_irq() to fail with -EBUSY if th=
e
> ISA SIRQ is shared with any non-ONESHOT hardirq driver.
>
> In addition, child drivers (nct6694-canfd and nct6694-gpio) already run
> threaded IRQ handlers on the domain virq, so running the parent dispatche=
r
> in a thread doubles kthread wakeups per interrupt.  Requesting the IRQ
> with devm_request_irq() and IRQF_SHARED avoids both issues.
>

Will fix in v12.
