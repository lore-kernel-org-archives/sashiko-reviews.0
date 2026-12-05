Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796460147;
	b=jfQZPfyuf+ED94FwsSyv7RlxLnnm/9vncjxF8ErrjnM7+054/IzGPZ3axRoy4vMbTYIl
	 iZ1dD/Nxu0UrXRTqpTynqQsRfyqOfnmu8JmbOfW8neoVoUiNU8J/rLWERPxxcNDpclUhL
	 Ayu6C5E4IOjH7TVKD97qm/QZMceP0ZYL3cntlW7Q7ffVaeXmkuSiefA7MrRgVTpIMkm3n
	 RSRPqp8D4JEHO0SEfMsNKtv4Geqnk/QkDBpvYmLaXD1WZ5AK90NhWVZOkJtIFRAD+DCky
	 yHzjS6dUzq3R0UShzpH2Az3FPklG4Ao9GnojEc9aC2T1EMeFhP27ljfMD/CZYi2z/EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
	b=l7113h7Am6NgtwVr5ZX2bdyfgg7IfLTQs2Jnp2U73jpDvdUQGxdjSjgQ6t8kgrLj6uUV
	 Zsgv+0+1RnSMvdKztgHPErI3mt6cNYet9k6EIKg2rBACWbwzViGZUDYGm/pgUyIW6rHkm
	 x+Z4lKrRgzmu+ZPzCIsuGHglHBMeHpW3yGD+8H2ho401gcTjltDi9vIMJPETH1jZte8Pv
	 LReFFa2pWPP2wJ3NouVeCDdw+QVpHvx8PgOa9fw+LZ7LLHSODK38B0+K2WFAxzq8XzieM
	 Ao4o2Dk/mUx34uoaxwjJ+haYsupBEMRd2slPmc4qCBgy/+TC5vH+mVqZzjIHgFvK+UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9N4fGWq;
	arc=fail smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCE4606A330
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBCE4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9N4fGWq
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso4535797a12.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 00:42:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460145; cv=none;
        d=google.com; s=arc-20260327;
        b=YvKUFcfRDyHrTvtnloGjPlg51mWIbvqOzbxmhw4Ac+VWoLEmV+ScT5FGX2qOUrcNtU
         kllBj436FXivn+TA230rn43rYfjJr6ngladZCkzA2oaMUR7cgCTTcOq+zU1wcY3ceq/p
         006tbHGMM8IUplHlcS+7x5GyzGlAF4MWv/Z5FLrAyotzHrf9712ocn+w3bK4oxjR5tsG
         Oxkjff32ocqtJXuRDFkL8n1Zt+WotWYBXC1NPYvaIiPkjD2kblz1KNt3DHG1cpScPcZi
         gI3g0k2i1aKBOK9YdZBmWF72ABFKwyKgF7abi5Z2Sp1VGGdYQjA9b+FBCZBbnNBvyQPk
         yRtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
        fh=+1h7SXQ5DHmI21+Yvraf6m2PAXvkxbyN0ishmZ3r4eo=;
        b=dGT/TTSkrVAspy60/e0PByx66MC0X1z0qme+JJUcSmhbMzO6DP9lpVaApST78d6dKD
         D21S/+V7aY20nnPQfMp40z8gAfp2VpE6Os0gKt9/dkrq9wjirD7Ug3aeoTSg6V2rTvzm
         rMzRTuCByWJHhfVkI30pUtIoRKumwpXwKXJk+ri47xLvBgfSJkn86d07jbsuz150cGsm
         vuqL8aIMimqRijq4aHCS0njXwyRyJDOS3W1rU7HYgHQkB+mcbgrYJWbUNPi+l59vcOy/
         bhB+Liq+gG5wVcIU05YaH5HS50z23Cb0v0KyozrhemFa7fLEVPc5HwllMKcnCUmkAid1
         b1rg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460145; x=1797064945; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
        b=b9N4fGWq88K0FfloiXCq95Xt0ufndP8EfJMp5ok7NHFU13DBRXJfo9UYXO4Veusg+w
         CTIJfIeyL81bMTfS4SGCN0qDqHsmRZU1249LETCwa/M0m4q6NFlqehVnKhpgh/ngtLHx
         q3woFio89yyiKWvpRJElYgsjnWoCrkOH8+xidK520SDY+8TKFbITVmuu/69uzYQQOxYH
         jNBdKv9FZ4zJGSYBM8hZeZKfEoOokcb78/tzPy//gKWTndOia8vrLmjFRIzl5o0znmYV
         beogWqzdVyC0DCt0brcmI80OFCeo9GUjpQ2wUgJ8bY/e3XAtT4PsrSxaiACKD5zW5wXj
         dDbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460145; x=1797064945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
        b=q97Km/0uN4weHpKEqkFTzxgDJohkbPtuVT0DcZvEgdkjp+DikrK3tpE5FYGclggu9r
         jIOgoLzmBOtOlzLVG302FUpykDrV40h77wqcFcdVnBqbY/HWMqnwG3fweW6SMZ3wYLRR
         dEPUj/79BBQ7Vv5v8VnQyw4IH39v6SF9/dsRJzGwl8ShAyF8IRIAT3AgHXXTOt7NWvaG
         XiJogdZgBWpgs8fq+zWwYcLqwZ/VbRam0dFfFNaR+AzmMB5e8PvWRwsHzk/bwKcwS5Ah
         +F2rFHz69KYBmTAVgsyGqV/npuf7T7soDTARqVRiiiLn35Q/UFAVnmKk16+rm6rA2s+N
         u/kw==
X-Gm-Message-State: AB4q+uElM/ZyJH2MZkOsZsD3z0hLs/sUnaOBZ+spXj+7iCvuAsCc92ZE
	+2QAzvBHhHj7ACC8OdxzsB3N7xGD8zZftUop/Ij2PuwNd3m77tGnji1y6VPmrswxszitpa5mvPc
	0fOQYGixTGr48VI1icMJ0YqlvQ/E0E/lsaSuc
X-Gm-Gg: AZFdTZc7MaF9l1Nd3GFWkpUWeEgvxcNivXei9TczodZE42uJ9dhtv8l4WX1HQv4mBfh
	mTdHbQL3/4PsbhVfauPEXFB3aBKTpD8VJjhYT0FFsOCXOEoqM1guSFAUXV5o0SC+OWwcFJxt+Ny
	xZ8e9+ouUoF/4XOdZIbypNjCsj68/9jrr/M8OB+Q4QM2vVYP4zU2ApXlzEVYh07zopEn97S+rQK
	bMS+MBsQe2+EGYYMo6muLjk6jezdvvSsAO2jPWkTU43Rx42/o6KX1b6AcHB54pI6EqBizJKY1tO
	z/q4bVwCcyqllb2of15x7IdYWfVbJmDunR3VORKvzNAoDvzob6UJaXYrJMDZTFBCmSxIJWD/BXE
	RA+8U6XpR20I8VFNgMNjifwW7XWaq4i6ie1okYjA=
X-Received: by 2002:aa7:d7ca:0:b0:6a9:8863:ada4 with SMTP id
 4fb4d7f45d1cf-6bc9c465f10mr3706945a12.3.1796460145212; Sat, 05 Dec 2026
 00:42:25 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
 <20261204081448.3199171-3-a.shimko.dev@gmail.com> <sashiko-outbox-251259@kernel.org>
In-Reply-To: <sashiko-outbox-251259@kernel.org>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Sat, 5 Dec 2026 11:42:14 +0300
X-Gm-Features: Aa3M54pmgcoHTd4qYXxEkbSDT_q0Wkor5HE1KTh2X8lJqA_d0jb7NkS9Ie6NPAQ
Message-ID: <CAOPX745rzf=gQ4bw1XYebzenMe1JHoSbCEE_ZFTgjGRVg11a4A@mail.gmail.com>
Subject: Re: [PATCH net-next v9 2/2] net: phy: dap8211r: add PHY LED control support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:15=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: phy: dap8211r: dap8211r_led_hw_control_get() ignores LED
>   force mode
> --
>
> commit 85921fb87a4aee5097a4e8dcd4ee62712d18ce09
> Author: Artem Shimko <a.shimko.dev@gmail.com>
>
> net: phy: dap8211r: add PHY LED control support
>
> This commit adds brightness and hardware-controlled netdev trigger LED
> support for the DAP8211R PHY, along with a dap8211r_write_ext() helper.
>
> > diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
> > index 1fe20efd394d7..c6d18312c8c34 100644
> > --- a/drivers/net/phy/dap8211r.c
> > +++ b/drivers/net/phy/dap8211r.c
>
> [ ... ]
>
> > +static int dap8211r_led_hw_control_get(struct phy_device *phydev, u8 i=
ndex, unsigned long *rules)
> > +{
> > +     u16 led_reg;
> > +     int led_mode =3D 0;
> > +
> > +     switch (index) {
> > +     case DAP8211R_LED_ID_0 ... DAP8211R_LED_ID_2:
> > +             led_reg =3D DAP8211R_LED_0_CON + index;
> > +             break;
> > +     default:
> > +             return -EINVAL;
> > +     }
> > +
> > +     led_mode =3D dap8211r_read_ext(phydev, led_reg);
> > +     if (led_mode < 0)
> > +             return led_mode;
> > +
> > +     if (led_mode & ~DAP8211R_LED_SUPPORTED_MASK)
> > +             return -EOPNOTSUPP;
>
> [Severity: Medium]
> Should dap8211r_led_hw_control_get() check DAP8211R_LED_FORCE_EN(index) i=
n
> DAP8211R_LED_COMCON and return -EOPNOTSUPP when force mode is active?
>
> When force mode is enabled, the PHY drives the LED from DAP8211R_LED_COMC=
ON
> rather than led_reg.  If an LED is forced on via brightness and the netde=
v
> trigger is then activated, netdev_trig_activate() gets 0 with empty rules
> and reports hardware offload in sysfs while the LED stays forced on.

In practice, activating the `netdev` trigger is followed by configuring
at least one rule (such as `link`, `tx` or `rx`), which invokes
dap8211r_led_hw_control_set() and clears DAP8211R_LED_FORCE_EN(index).
So I would prefer to keep v9 as-is.
