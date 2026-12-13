Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206037;
	b=qxI0nG5aRerdkqq4DBXgoR0RHwhHfk66qQnGJfg5PmLuC7KMONs2slTMNnn1aF5Wb8nt
	 I4q3dhMHvAPWNTuqjkdk53uIgfP4N9posXY0Ty4zJMOIGOgsJP+PInjf41buKMbRJZx+b
	 aRdD+Ss4H/HA+L5xkYU3PJxgQ66P+Oks0L548C8sERPXaH5jTe/FXjFqHJEq5YqIcIo1S
	 puslKdFbVpgCYSJyl0nequu4VTeC5zVLphL60Hkk+wquGWLGPEEDz8O+u7bwBheLHoYTk
	 GFDMEmDJtMk0X30ylV1/4c/ngFgqlF9IEMj1axWPZCDEziopH8Ns2DgnI8AzOzRJSLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
	b=ZXPinKPPWAwy64LmYYFROBhkZxzf+huH19yr4WymK6ZN2sxgTsTG0d906M8tzy+ch8tq
	 nUPtPgK0AZrfyYn+azX0ewWPDGlLxToaFpvbpqoExxaa/cgK50exqtH87Ucrrr31AAg5g
	 o7Vqmz3fUH+SNEhw1wmJBOqQaL5FT2cZwljcljz2N2hsQCKi33HyRENqYZyAHRibhj5hX
	 hshWyuWs7rxR9shZgNMgYyxdwsaLoUZ9Q33lph+nTf6j/M97680BaSmDPi/A21z2LWXiW
	 i7ailv/vdFgCozss3zhu3KeiupRGsSstOqBsDldoMlspSlO9bfnTmTBf1g+hGhInEsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hErpiSdl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDD5606A327
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 23:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDD5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hErpiSdl
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67da7d18f2fso2935833d50.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 15:53:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206036; cv=none;
        d=google.com; s=arc-20260327;
        b=YlXD+uOqnKoo4K5W6w208TXG/eXzA3EaP4Ta/Bo2YHGnpWi6VTLCRADOfGjT1ytLoA
         hy7/ldiQcZY3nA4jgtiJJt2OZVoVZtqTVk/wjYIRf8DvaGdiNJ1H3anMF/LPVgVWdeJH
         X9LOJHVI39vPp6z9ZnRN0wtUIdC23ZvLo3/8EI7p+nuX9pA+zJLxDw2FyNW7WeWegXC0
         0WsBOwuwm7WbCn577EIG/QKarSg6iy8gyZPNUaWAH6aG73rxAMpLAiR2oWGV2pn6guJz
         Cmt0HfoLVqd3qjTLieRUcPUOzXFke7IKl/jWBScs0Eoe6y0D3kcnb5WQmfZdV36Pjieu
         lAZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=Acregke0ELJH642W+rrgv4n7p4y0UA6ETHT6c6xWv7dhWprDzogPTNQ+L6l16E36RP
         3kDrCToHdt7PPn5oeUoF9Pb2EI5zzoivgQ/JhxkxiOBXTwiADC9Fc8Teg0/7pIB2Bcow
         Jurz/wp4eBKAR2vDxamwxIYgchYs5ALrpuViAD6RXGw6u+8B+3YjxsA7wKWjmEpvWqcy
         A+lqn2ehzbwIcmu3HQdCllkBiCknk5JjGBBTQbQjApJh9r7xoxpp7L2+BK+YWM9hvSkm
         oFfn0Pd3Xtz/ie89JTyqrQX521NvONJhDgvNQiZN6wngidVI5iMuTQFYDn7AQ9bGm+M3
         kU+w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206036; x=1797810836; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
        b=hErpiSdlvJtq5ri6fv7kEbGj0xwR2Muyx2x4eksgLlogBqaMtcwvNN6ImXhBBgd1cd
         0/cgY29W07EqBYJU7H1rQSoq2peK68HvK6u/L9f0oeb+xKpOkfRObpf6nklfT/Bq1iGP
         2JgBkCjT3FkqJykqBF1XL+A75NWwa+kuPPC3e7k8AGNQOOgbIYjYh3ZZhsQ6c/057Xyb
         YmTgRxk/4UQuxVQg3I8VmusS02V2tWUExxSgAEF0K3Ift9fNJTB+8lMmnUT80c2xyjQZ
         IYidQIKT1LrxubVorPZsywbwftdLYOjzNpqhmhhf54JSVCcNjXA0A6pPIqad2GKeDHQk
         HYiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206036; x=1797810836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=87rqYXU2Dr3FEV05gpvHLy0HyunYUFsp4ApW30G/rFQ=;
        b=O9j7y/FqNmOu+axc0JsjOstqgxCtyuGMwbiD+I1jB3QCzeE4AdYhXK1ZUsP2WXOrfn
         le3b1fph890MbV3vW/oJU0AVJprFuw44lh3jMzdv6vis/dep24lm5pkq84+uBbyRurwx
         YamOc+LBmPSNUUquvL50aIgS6PuR3u/3WTJw3IRASDPvl/O5nypDr+eEMLyqginVJXxF
         IVunc8B50MRcvyC2AEOpKMXV1mWMJ2Io5UBpoNrElZGYv6IKdtDEkNeylR1VqDx5JcaJ
         Zdb+rR/kmrcC4m0IpqIvcsw+O6HK/djGKx5sK2KdVfO+YLpbGzYToaY8/amRupczHsFb
         8aOw==
X-Gm-Message-State: AB4q+uHPX/DwPqqnaYOvv+MrpuTKbCVHr+/AuEgGvCTujlJkpIcGJwdS
	qH7MG7T4Ks4GAz0iteAeFPFK/Ly8SHVlO0jy9HAnEkDdRgio9dZ1J9x0RP7SSI/OseVnTq+Gm+g
	dSO5foFzrKm1sRMG1DQHWI+Vn4j43GYytlllj
X-Gm-Gg: AZFdTZdyZmXMM2QY0ofBvaDyqamiAqvG+Y+aV6qD7CZzDwfSnueEBrAftrG9cUCmje3
	T7GF7mkVm8RvBxWaIAQd8rUkbbgRo4kRa5IxkU4IpbyxD3sUPz4wEzwBst0xlzDJSniXR5L/DtV
	2o15ja5dCSNYiWb/Rh/yfOXtDGpLHVz67Q16yryexN3Ms9MJWIDXhXPfcYaJj3PnkUC1SCZfsVP
	F7cnc76mYuuYh6R6iqmz1tFaxyS3j/t/68gI2P/WflBEv+YJvFWUq1Z+Z9tp0OPsqxe9dg9vDyL
	x4LlgI9Z6yQ81Mo9kIgbvca7kYyRI6IXzEoJrKE7f0mF9SRG3cwxMXVrCGAN9Thy7plsA/RyjkD
	3FAsqzlQv6kmN17h82WTwqQ/YUSdn3sMkvRdz/4gZATILsqy/tuSIp911QSznDCjvAIu31wIMjZ
	zmhafpyQaTMiNGI8FwMXW/dEOPv6lA0LEYGp9SInQacTsaDasL0JDjNdrYO7D1uuvAF5tN+AnF8
	g4ZEmv+VpNrGj6Yrx7iBm6dtZ7Bw/VX/tyMGfWMNQ==
X-Received: by 2002:a05:690e:c4e:b0:67d:bcce:d615 with SMTP id
 956f58d0204a3-6805e8ee2d9mr2169498d50.10.1797206036494; Sun, 13 Dec 2026
 15:53:56 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 15:53:56 -0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267295@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-1-a2e0513944e9@gmail.com> <sashiko-outbox-267295@kernel.org>
Date: Sun, 13 Dec 2026 15:53:56 -0800
X-Gm-Features: Aa3M54q_HxVlRwVxPeycXp_5kTmYu7XZ_NyHFQThxP2lLdeyk9gVD3STkZhtWNw
Message-ID: <CAKb52UThG71yVm8Us3GFn0n8FzxUUhoQPCphEn_H84KNeYivww@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Can a transient MDIO error in mt7620_ephy_init_shared() permanently
> lock out all five MT7620 PHYs?

Yes, for the lifetime of the PHY package. In v4 the once flag is set
before programming starts, and subsequent calls return the cached
error.

In v5 the driver checks init_done under the package lock and sets it
only after programming and page restoration both succeed. Another
config_init call can then retry a failed sequence.

I simulated a single failure at each MDIO operation in a host test
of the driver functions for both package variants. Across 68 cases,
all five follow-up calls per case failed in v4. All 340 succeeded
with the change in v5.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-1-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:20 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: phy: mt7620_ephy_config_init() permanently latches
>   shared init failure
> --
>
> commit e8185a961cbf02ae70fd4add87d3fd53fa7de3f7
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: phy: add a driver for the MT7620 embedded PHYs
>
> This commit adds a PHY driver for the five integrated Fast Ethernet PHYs =
in
> MediaTek MT7620 SoCs, programming shared analog tuning registers once per
> package and per-port tuning values in config_init.
>
> > diff --git a/drivers/net/phy/mediatek/mt7620-ephy.c b/drivers/net/phy/m=
ediatek/mt7620-ephy.c
> > new file mode 100644
> > index 0000000000000..c7f6aea866402
> > --- /dev/null
> > +++ b/drivers/net/phy/mediatek/mt7620-ephy.c
>
> [ ... ]
>
> > +static int mt7620_ephy_config_init(struct phy_device *phydev)
> > +{
> > +	struct mt7620_ephy_shared *shared =3D phy_package_get_priv(phydev);
> > +	int addr =3D phydev->mdio.addr;
> > +	int ret;
> > +
> > +	if (addr >=3D ARRAY_SIZE(mt7620_ephy_local))
> > +		return -EINVAL;
> > +
> > +	/* All ports must see the result of the one shared tuning sequence. *=
/
> > +	phy_package_lock(phydev);
> > +	if (phy_package_init_once(phydev))
> > +		shared->init_err =3D mt7620_ephy_init_shared(phydev);
> > +	ret =3D shared->init_err;
> > +	phy_package_unlock(phydev);
> > +	if (ret)
> > +		return ret;
>
> [Severity: Medium]
> Can a transient MDIO error in mt7620_ephy_init_shared() permanently lock =
out
> all five MT7620 PHYs?
>
> phy_package_init_once() sets bit 0 of shared->flags irreversibly for the
> lifetime of the package.  When config_init() fails, phy_attach_direct()
> detaches the PHY without unbinding the driver, so the devm-managed packag=
e
> state stays alive with shared->init_err latched.
>
> Every subsequent mt7620_ephy_config_init() call on any of the five ports =
then
> skips mt7620_ephy_init_shared() and returns the stale error, leaving all =
five
> ports unusable until all PHY drivers are unbound and rebound.
>
> Since phy_package_lock() is already held across the check and initializat=
ion,
> tracking an init_done flag in struct mt7620_ephy_shared and setting it on=
ly
> when mt7620_ephy_init_shared() returns 0 would still serialize all ports =
while
> allowing later attempts to retry.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D1
