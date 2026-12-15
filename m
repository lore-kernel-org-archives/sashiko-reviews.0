Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356555;
	b=B496y1RuBY2CaLGUFWyv4xnm/zj3X+AH2DBBz/0sfYkMs4vI4uMH2R/elkgsnV80Ngrn
	 4XJBaCJnqDEFjAVuccetMSDkJ4aVaoauB8ps12h1XicRcajV4xBaTMh+Y7zuSg4VUomae
	 SHIFtwjs3wgDd3Qad2RMJKOA9izHceRjpKSZ2vgP0/+kQEWsWeH+im873wLmeDorNpPLh
	 e0doVawkGGYt/hL9h50M1bf1bUSYTME5RQweLJMODV8Kl0eZjaUcQMRHaGlcI5p1dPdBQ
	 kApS/k96MIMmZMo/98MbV+rh777Jso+xAB5edLFCPbLHQvZITIsa/uDb5+0eLC3MlQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=2rFdJAyThN+HaMmRclPNrQcA8peImyBLmH5waNnSHjE=;
	b=BkZPqzuz/iEGNqeJZGON3/3xJQTTt7At1b8nRyzgmggPK+0LCg9gCWN3nl7geO+Y+wMk
	 /tlEH/Fwg7xqWxCIKm+fkH/uBy6nOUklI7TZ8DRhXs8hDQVmderv6zyP3qgj9VUfduJ7q
	 YOAIVKRzMcwd14F+7vABGKC95EqmOp6StxgNtjGYRpIgQBcd0fd6CaFHTc8HDvfVRTwru
	 bCZ+3oP4SgPOhMKwKWX+esDPyVV/QEclqGM+SfPpWKcu/eNhwGYsz4oVT5r1GFpe0v8aT
	 akjIK+Rz5H44idSG7qJUvhLFQxgu33O5qfm20lI/i3H6EGVUQuWQqSB6tWrvswmn4fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z8jBrsPh;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE38606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 17:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE38606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z8jBrsPh
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so884428f8f.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797356553; x=1797961353; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2rFdJAyThN+HaMmRclPNrQcA8peImyBLmH5waNnSHjE=;
        b=Z8jBrsPhZD/CbvqPAkSfmy7MukhCDNV2kNpd9DWEVaA1AVnoa8alFO/azxCkDuKd5i
         8LOZkid6ODd0Ck2AP2v4b8BlAoZEIy9SKeA4bKa6zndcD7Tdj3hHHGxvuDgISwfaO7KI
         pA5FzzuzeoolKrVAxU65ux7zUdDC3JFtDemP0pLefOjRK4Bpp/0YD+J7bKdS+SpehiDC
         w9u5tq7BHdWmhKn9pCYUaAwJKtR0HILtDYzESY2hTZd2a5XLJ6qg/SkGV3uoOFbaJh6i
         cWD5YTOzzZ6dVILm79tSy2EgrO4RYmFwFDTUp1ZQtCFWvDKEmopNBy0LJWobH1PdYMhA
         SKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356553; x=1797961353;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2rFdJAyThN+HaMmRclPNrQcA8peImyBLmH5waNnSHjE=;
        b=rrBeEJMP+RrUAs0ViqZKSWYu5ULGd4eAZ+kAylwGUllQBk4vP34Z52UpS4IZkqlbZL
         67m/POklMVc2z/Y4VtSa84FdIecoEBkImJyhoxEhdgEVOReuxLWczpsjCV8SM64L1yg+
         rKW7Rk/dFLs/zyAZEPw97gkpIKL1DHc1JN3dWKZ4PzNvsRfCcoYtx6P9zoFhtYhLbO+P
         3fxVDiyrv2nIcALc/OMWzJKhkodSJ2iLWtoGu/Ail6ldOXovuH3BJaGWajTketcqF5+A
         1CPyE9PgmTJwTcd2jwdrcctsOnD8c4aXDkAYSqHHBjEQf/qjV1UUGe0cD8WMVFW+KO9Z
         1hAg==
X-Gm-Message-State: AB4q+uEIpq9dVP5KVMcQlVjLu9gg3p+MidMV/spiASvnXcOAxyA3ggKr
	xZR2yS/yXrwav1VeqTEnyB4c9uS2EFsbUfKapfltcmNbWXQXzaixCbqiia2QiP0jR9lmsf3HqeK
	/pC6vcmwsMw==
X-Gm-Gg: AZFdTZeYrFY4TzIlBpGm5Kf59qtv+LknKAj2cG0ubgGW7MgDB6akEUYOWYm0oENvGbL
	Trm+lsFYtFI+VGA22FqmX4oDx/oiozozBx2lgwD+9c7aS8sJttdpl+LfibmL/Fad6wvyn0KdBhI
	8OrQNm3XfJ3B2SVa4J5BSD5Aqtzr53bNWzblQ2Ne8BUqkxojSAH5OgdrsUJl9nwegrJnlhxqDN1
	QiOxMBW0J5NFAmJVYND95WasDwrFw+quoIEhYPXYseZYJ/NsvNefHpV7WKsSs6vsu5MyD+jRFj8
	WKZZNTbPJbu7dn+lU4osni65kOMEUSskv+47jjKkvgrVSp5McBcD7u0wre47/DX95jc807iIny2
	RmyTEg1PrFmcJYJ6MKegmgNTQxUnc8f7OmOCx8HI1uUyYXQC2/V/80ioAds8kkFQsbEBSkJGjS2
	Eacr11LxfJ49J8vO2HMldLeLQqA9iqkSMadMMkDgzV6o9usGi4nuXiMUre9aH4ooJe4E6PPpi8s
	M7uc8+qvB7gaMvnwQuK+ahjdY/wdR12rAFz3xCqElTzgucCEtFSMlW+LujNdepf1Pu2APuyl0FK
	l9H/4rrCwnnD07nd6OL2KsIJa/cvoQtKxj83SbM1GkJnLUTMME5lyy4=
X-Received: by 2002:a05:6000:4308:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4e921964553mr5895424f8f.4.1797356553507;
        Tue, 15 Dec 2026 09:42:33 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295914sm4659947f8f.53.2026.12.15.09.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:42:33 -0800 (PST)
Message-ID: <35708262e48ff4d4812986af169bf209b1e0e798.camel@linaro.org>
Subject: Re: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Date: Tue, 15 Dec 2026 17:43:09 +0000
In-Reply-To: <sashiko-outbox-270643@kernel.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
	 <sashiko-outbox-270643@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-15 at 13:09 +0000, sashiko-bot@kernel.org wrote:
>=20
> > @@ -522,23 +525,28 @@ static int acpm_tmu_program_thresholds(struct the=
rmal_zone_device *tz,
>=20
> [Severity: Medium]
> Can arming FALL[0] on unpolled multi-probe zones cause a continuous
> spurious IRQ stream that prevents runtime suspend?
>=20
> On GS101, each CPU sensor group shares one INTEN mask across multiple
> probes while reporting the hottest one.=C2=A0 When an unpolled zone stays
> above low (e.g., user-space thresholds below the 70 C switch-on trip),
> cooler probes keep firing FALL[0] at 12-16 IRQs/s.
>=20
> Each dropped IRQ wakes acpm_tmu_thread_fn(), runs two busy-polling ACPM
> IPCs (ops->clear_tz_irq() and ops->read_temp(), both spinning via
> udelay(20) in acpm_dequeue_by_polling()), and resets the 100 ms
> autosuspend timer set in acpm_tmu_probe().
>=20
> At a 62.5-83.3 ms inter-IRQ period, the 100 ms timer never expires, so
> acpm_tmu_runtime_suspend() never disables priv->clk while the zone stays
> above low, causing sustained idle power drain.
>=20
> Extending acpm_tmu_handle_irq() with sensor->hw.fall_low > -INT_MAX also
> adds the extra busy-polling ops->read_temp() IPC to firmware-forced
> BIT(8) interrupts on unpolled zones when high =3D=3D INT_MAX.

Yes.

This only occurs on unpolled multi-probe zones with a lower bound active
(such as a user-space threshold below switch-on).

I'll add a back-off (something like park FALL[0] after a dropped IRQ and
poll via delayed work at 250=E2=80=93500 ms until temp <=3D fall_low). I ha=
d dismissed
that before due to then delaying low detection by this back-off window.


>=20
> [ ... ]
>=20
> > @@ -673,18 +681,21 @@ static bool acpm_tmu_handle_irq(struct acpm_tmu_s=
ensor *sensor, bool *notify)
> > =C2=A0	}
> > =C2=A0
> > =C2=A0	/*
> > -	 * Ignore BIT(8) (forced enabled by firmware for slot 7) and parked
> > -	 * FALL[0]. clear_tz_irq() clears every pending bit of the group,
> > -	 * including any crossing latched after the regmap_field_read() loop,
> > -	 * so on an unpolled zone check the temperature to catch a cleared
> > -	 * RISE[0].
> > +	 * BIT(8) (forced enabled by firmware for slot 7) and FALL[0] land
> > +	 * here. Every probe raises FALL[0] on its own, also while the zone i=
s
> > +	 * still above low; and clear_tz_irq() clears every pending bit of th=
e
> > +	 * group, including crossings latched after the regmap_field_read()
> > +	 * loop. On an unpolled zone, read the temperature to filter FALL[0]
> > +	 * and catch any cleared crossing.
> > =C2=A0	 */
> > =C2=A0	if (sensor->enabled && sensor->hw.unpolled &&
> > -	=C2=A0=C2=A0=C2=A0 sensor->hw.rise_high < INT_MAX) {
> > +	=C2=A0=C2=A0=C2=A0 (sensor->hw.rise_high < INT_MAX ||
> > +	=C2=A0=C2=A0=C2=A0=C2=A0 sensor->hw.fall_low > -INT_MAX)) {
> > =C2=A0		ret =3D ops->read_temp(priv->handle, priv->mbox_chan_id,
> > =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0 sensor->group->id, &temp);
> > =C2=A0		*notify =3D ret ||
> > -			=C2=A0 temp * MILLIDEGREE_PER_DEGREE >=3D sensor->hw.rise_high;
> > +			=C2=A0 temp * MILLIDEGREE_PER_DEGREE >=3D sensor->hw.rise_high ||
> > +			=C2=A0 temp * MILLIDEGREE_PER_DEGREE <=3D sensor->hw.fall_low;
> > =C2=A0	}
> > =C2=A0
> > =C2=A0	return true;
>=20
> [Severity: Low]
> Should the RISE[0] check right above this hunk gate on
> sensor->hw.rise_high < INT_MAX instead of sensor->hw.inten?

Makes sense, fixed in v5.

