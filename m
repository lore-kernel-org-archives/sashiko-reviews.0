Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196352;
	b=bV2TJbfedwPSn3Ficf7RXpshWJvUJgoeOYA9X5UaRHKMcG5Vmh43tk5HgGzLsbbjwwZu
	 mGo3wvT41YbwdTffatydVY2BJmGj0VT5yo1vQyzM52V8qYN/lFoAxqSnXfng35T9TzKld
	 cOdtj0a7EF+XsDhcr8SJBekTLQNjvTgKb9dgDvhDrUbbWIU+IBd/yinr86JojVhev/5AQ
	 yD4/5aZcJl07lze+xQDZl/1ZoPp0jS50w6NpuWlIa2mZZyjJW2mTOaNKjV+jokEz4rduU
	 roGlMsAupeo30tBeQT95a3iTfAwno0HT0OwmKAQMLMlQJCrBuTyXzfZPN2rsOBzZOow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196352;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=DkqroY0yROWRPZshPSE/T3D8yFVOLfv2SsMzjoh3tcI=;
	b=cOOt3VF0VIycxXChI3uuPcWEC+/ZryqdFF6/PbtccPg0qpFlgu1pGM6IGRLyXJEV7PTH
	 lzF7R91ArIIz5Tifs2HgkacZKQCeKAOXZQJxLenBVWtQa47uS53AsKFAzj/3sKQuUw8d9
	 eaN1BcA58LQXyBIurwHLv3L/Xv4mDOWQ61xsZENCn4f3D6zNyXDIdpnrwyjiQEVG8kyij
	 CYGCLHwxaVOURmps84HuSHkaopPmv3+8R4xwRKqVGz10ueHkVkwohAU5nvAiCRcJZrY4B
	 DoAqHuMA9Nyhfd5f8nNsxhmKx5ZlLdNioSnZV8rvU9cLQlSVbUtrlYWdcC8Xt3HmbXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=rRhb35Fy;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84B0606A327;
	Sun, 13 Dec 2026 21:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84B0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=rRhb35Fy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=DkqroY0yROWRPZshPSE/T3D8yFVOLfv2SsMzjoh3tcI=; b=rRhb35FyboPQMyZ1GZfmTpdibK
	dznHaP5bK30nMl3CV2UOCtQvgg85f3FyAxMVLGSnBBvc+Gty1QVh+sKdf8StkqZc1CrZ/C96C7Ee8
	wPvlf16xRi9BmYMdxm60E1ElcWt7+QqbZbhcbpq8MbJS+idSDp4N/a2G6z3YMVyNOeZjjE3DsnN8Q
	QYtfyEd+dxfhQTZzh/gI5aERqw+BxOMABkQAtJmKWM2bk+fOw733AN03o9zSU+D8y7yli9EpaA9X4
	cpku4VbbQiz+XGshr9YSNl9JmvjXiNBk0VCIfFXNseWoxZwNq3TBcXQa8ZcCK3OoW5C4JrsVGNvcP
	jSrtIN7w==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Subject:
 Re: [PATCH] mfd: rk8xx: Move the poweroff handler before efi_power_off
Date: Sun, 13 Dec 2026 22:12:27 +0100
Message-ID: <tnhAWs22ThCmsReNhJjwWw@sntech.de>
In-Reply-To: <sashiko-outbox-267174@kernel.org>
References:
 <20261213190240.3476278-1-heiko@sntech.de> <sashiko-outbox-267174@kernel.org>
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

Am Sonntag, 13. Dezember 2026, 20:10:30 Mitteleurop=C3=A4ische Normalzeit s=
chrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mfd: rk8xx: SYS_OFF_PRIO_FIRMWARE + 2 collides with
>   psci_hibernate_init()
> --
>=20
> commit 6952af900c93c40f47c08c4646f9278b62ef74f3
> Author: Heiko Stuebner <heiko@sntech.de>
>=20
> mfd: rk8xx: Move the poweroff handler before efi_power_off
>=20
> This commit raises the RK8xx SYS_OFF_MODE_POWER_OFF handler priority from
> SYS_OFF_PRIO_HIGH to SYS_OFF_PRIO_FIRMWARE + 2 so rk808_power_off() runs
> before efi_power_off().
>=20
> > diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
> > index 21182df45d1b6..accfc15ee3f33 100644
> > --- a/drivers/mfd/rk8xx-core.c
> > +++ b/drivers/mfd/rk8xx-core.c
> > @@ -875,7 +875,7 @@ int rk8xx_probe(struct device *dev, int variant, un=
signed int irq, struct regmap
> >  	if (device_property_read_bool(dev, "system-power-controller") ||
> >  	    device_property_read_bool(dev, "rockchip,system-power-controller"=
)) {
> >  		ret =3D devm_register_sys_off_handler(dev,
> > -				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
> > +				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_FIRMWARE + 2,
> >  				    &rk808_power_off, rk808);
> >  		if (ret)
> >  			return dev_err_probe(dev, ret,
>=20
> [Severity: High]
> Does SYS_OFF_PRIO_FIRMWARE + 2 collide with psci_hibernate_init()?
>=20
> register_sys_off_handler() requires unique non-default priorities and
> returns -EBUSY on duplicates.  With CONFIG_HIBERNATION enabled and PSCI 1=
=2E3
> SYSTEM_OFF2 hibernate support, psci_hibernate_init() already claims
> SYS_OFF_PRIO_FIRMWARE + 2 at subsys_initcall time:
>=20
> drivers/firmware/psci/psci.c:psci_hibernate_init() {
>     ...
> 	if (psci_system_off2_hibernate_supported) {
> 		/* Higher priority than EFI shutdown, but only for hibernate */
> 		register_sys_off_handler(SYS_OFF_MODE_POWER_OFF,
> 					 SYS_OFF_PRIO_FIRMWARE + 2,
> 					 psci_sys_hibernate, NULL);
> 	}
>     ...
> }
>=20
> Because the RK8xx I2C and SPI drivers probe later at device_initcall time,
> devm_register_sys_off_handler() will fail with -EBUSY and abort
> rk8xx_probe(), tearing down the PMIC IRQ chip and all MFD child devices.
>=20
> Simply bumping rk808_power_off() to SYS_OFF_PRIO_FIRMWARE + 3 would run it
> before psci_sys_hibernate() when hibernate's power_down() calls
> kernel_power_off().  The priorities for EFI shutdown, PMIC power-off, and
> PSCI hibernate need to be coordinated explicitly instead.

=46rom the addition of psci_sys_hibernate() [0]:
"This will allow hosting environments to determine that a guest is
hibernated rather than just powered off" .

So this is meant for arm64 machines running as virtualized guests
to give a hint to the virtualization host, for resource management.

In the real world, both would simply result in the device powering off
the same way (the hibernate thing and a normal power-off) .

As the rk8xx pmics are parts of physical boards using Rockchip SoCs,
the SYS_OFF_PRIO_FIRMWARE+2 right now should even work, but
for safety's sake, we could also go to SYS_OFF_PRIO_FIRMWARE+3
to prevent any possibly EBUSY conflicts.


Heiko

[0]  https://lore.kernel.org/all/20241019172459.2241939-7-dwmw2@infradead.o=
rg/


