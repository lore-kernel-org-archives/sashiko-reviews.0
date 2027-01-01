Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768331;
	b=xApEZr7i6EBe7OTMhVGkF8hjbfNLmcf/jhqieBa4qIMayR2TNF0TN0OU9kwEP5tqJUNZ
	 forUi8qtrFSee8YjsezOrttrlHlTLtmomEdxPG2BayVsyE7ZMGBtd5jjTNnS9oqkKk/3a
	 iXltSsyf0Z9n7pknyyPYQmNLUF096/BEFz7FGXlt8kfM05fzszGOJp5hIGMIrExuHNWyP
	 4mXBezRmn8IHabtSkfILCbwL+/zd6/FxJuN9dTtjj60J9byKD/BdK91iWxMjd3AflIW8z
	 aXlzlxUh8SvudL0aTaP+2wJwsDm/96C/5k/2oiL4LIMJRQM/MVhsZLcf+n3uR0sdNvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768331;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=P1Sqq6u4EeYFOnTn8JtShK6SRgKoaEmSiobMNyQ/9Fg=;
	b=o+L3CT7FtuZmIh54KN8FNdCHDrN7If4PbcU58GZeaWl8FlySnucOIDP1vlvNIaO35fJX
	 vVVu3u7bIdlmI+uneIgjrB/SUQTMM9h39+eY5rayJAFyPfpnQ37cyGHHwDn6mWGLEAgwq
	 hM7qHFlO4+hTfIqv4+aAhmdKRwWymSQpT7QgvHqvmwXF6YPGif0nln9VFqx1qfqvocfb/
	 wN3Dkr2KkeSPXLvVGf0KL123ij2ekCTZRTR7Fh7zB8ejUYrOAqInpo04okqHg3KsmIzPS
	 5DqpiBqLOsl0qWO84Aa+FxCWaDYhnkwkzHwoTxPI92ps3zT14VKzDxmY+9BVhdQatNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=J7TVQqYs;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6EE606A31F;
	Fri,  1 Jan 2027 01:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=J7TVQqYs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=P1Sqq6u4EeYFOnTn8JtShK6SRgKoaEmSiobMNyQ/9Fg=; b=J7TVQqYs8wQUYslHgHYGp3fGdo
	5i42fbe4CmDHQhJU8IIccQZpcGq2FQsso/hyyvFlPFr0jgdiUSA4TqCScO52iguIbxPsZoLnX9n+/
	dAP3lsoXoREqcK6nYpNnwak+++hFZQtOuw+URTvmn8NL/BWwbvof+78sg/9CpfBw55Q2zRwK6/teQ
	XvxNxY5bWCtSXjPQ2ja9QL462HtZEGrAhPbP+B95KRVhLZo98ZXlgVy8X++qYrUwDYLskXV/qF+91
	eAg+Y8HeGGt9O20X26Wda1wDHm3vlOgLxjdwwGBuI4vQmBjQxyJ6sT+cqllwI9VoE9vELpt9ea0mP
	Ebp+oViw==;
From: Heiko Stuebner <heiko@sntech.de>
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Subject:
 Re: [PATCH v2] mfd: rk8xx: Move the poweroff handler before efi_power_off
Date: Fri, 01 Jan 2027 02:52:07 +0100
Message-ID: <QD6OhSlJQMqZQZqG_SHcNw@sntech.de>
In-Reply-To: <sashiko-outbox-294405@kernel.org>
References:
 <20270101003506.929992-1-heiko@sntech.de> <sashiko-outbox-294405@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Freitag, 1. Januar 2027, 01:55:16 Mitteleurop=C3=A4ische Normalzeit schr=
ieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mfd: rk8xx: IRQ-disabled SPI power-off hang on RK806 in
>   rk808_power_off()
> --
>=20
> commit 2d634a66790a7f29dff3307eacf8abfbc4d6d1df
> Author: Heiko Stuebner <heiko@sntech.de>
>=20
> mfd: rk8xx: Move the poweroff handler before efi_power_off
>=20
> This commit raises the rk8xx power-off handler priority from
> SYS_OFF_PRIO_HIGH to SYS_OFF_PRIO_FIRMWARE + 3 so it runs before
> efi_power_off().
>=20
> > diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
> > index d4dd36b71057d..91a51a1c68616 100644
> > --- a/drivers/mfd/rk8xx-core.c
> > +++ b/drivers/mfd/rk8xx-core.c
> > @@ -874,7 +874,7 @@ int rk8xx_probe(struct device *dev, int variant, un=
signed int irq, struct regmap
> >  	if (device_property_read_bool(dev, "system-power-controller") ||
> >  	    device_property_read_bool(dev, "rockchip,system-power-controller"=
)) {
> >  		ret =3D devm_register_sys_off_handler(dev,
> > -				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
> > +				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_FIRMWARE + 3,
> >  				    &rk808_power_off, rk808);
> >  		if (ret)
> >  			return dev_err_probe(dev, ret,
>=20
> [Severity: High]
> Can raising rk808_power_off() ahead of efi_power_off() hang power-off on
> SPI-attached RK806 boards?
>=20
> On arm64, machine_power_off() calls local_irq_disable() and smp_send_stop=
()
> before the SYS_OFF_MODE_POWER_OFF chain runs.  For RK806_ID,
> rk808_power_off() updates volatile RK806_SYS_CFG3 via rk806_spi_bus_read()
> -> spi_write_then_read() -> spi_sync() -> rockchip_spi_transfer_one().
>=20
> Unlike i2c-rk3x, spi-rockchip has no polling path:
> rockchip_spi_transfer_one() schedules an IRQ or DMA transfer, and
> spi_transfer_wait() blocks in wait_for_completion_timeout().  With IRQs
> disabled and CPUs stopped, rockchip_spi_isr() and timer ticks never run.
>=20
> As a result, rk808_power_off() hangs indefinitely instead of setting
> DEV_OFF or falling through to efi_power_off(), regressing EFI-booted
> RK806-SPI boards such as RK3588 systems where EFI power-off previously
> worked.

this is wrong now. During the merge window for 7.5-rc1 the spi subsystem
gained support for atomic operations for exactly this case, so this issue
did go away now afterall.


Heiko


