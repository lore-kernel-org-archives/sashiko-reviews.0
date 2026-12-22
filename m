Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965931;
	b=HwRzUGXOAjagE8vYeJaLtM51TdhnCjq+Nv0fQQ4uhxnKwDL28ri6XYXsVqTLR6jhy3Hs
	 KuNq5jlOXz8XkwmVi7mmYhL4oTGrodqggmKN34XYWv/vGrLQF5LeD+No/72GGcK/1phw5
	 UPGdirK2zezazLfRSM1B6OTaNGiBa6cHcLWE7ijQ3Myvp494f5wJB9ntJbjsPQjzFov7t
	 c45lFB5PpVfrIXZW7pw73mD6Sg00Fn+DHvgKc1g/MPIZt+/vxcLyAk8ty3gHTFC054hKq
	 ibMq7ZUNkcD2Qs3HlFkp4BhFP5zGHCG3K6t6inufHepawCxFHLwYiLuSxEiBPWstqCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
	b=J3xFe/3owXYvICNhZY6GLBtF0GYysjDWAxgcdGwOz2Q9i9nvwKr4NoGWUN+852LVcSw/
	 97p8324uXYVano9ee2MO0SHSNoNCztMpGyEV/9qN6uJHpIyZN6s78kbVYY84Gp563cBUc
	 rBSgJlopZXYPPxTezQB88TQpFG8qY9LkIRHEz5IYwYe+xycg8qXcUKXz4boqELjK18cX+
	 NCyzs//OiZhlXegM79QiP/XR30NKo9Qt1z+dTLJCicLoXn3BBDsYo7e3VVC6gxn532biv
	 Egx9R3iu3N/ZqtkJIVhlR0v2fe8CMtmOE7PixINFjnf3rw2Ygmdo0fVMjsbfN5cGZ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNAVLpwv;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A76606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 18:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A76606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNAVLpwv
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so2561281eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 10:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965930; x=1798570730; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
        b=KNAVLpwvThGfl8g9YmFD7Ag9wn2bliUV2o9j7HCPkMTcEfLv4O68eMQxvjR4XSGJAU
         YEboA7KTPR8hEHdCwhScMqWQFOo+X3bMZJxiUB+t42wk04BaW5zc6WTG57mYqdFjItMl
         plYt5b00Rkm6SRW+YojafhRfJyIASmhKYoVnRi/iueBZUMknfhNsLQ16DMvnvYDSx5YR
         9jEA5zUj6KdZm6/5zLJjrvw91CvHxBo4RCaja15Ujx5yWZm9THxtL9tf+atBKaNTEQiO
         4y1QunIhRNoKA1/w/YFSc1F/RW5TvvYl/f5u1cNkAf7U8KhHobFeKtEQiK7zKgeRL3cw
         BezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965930; x=1798570730;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
        b=HpFE3Hs46jI1VyLDKOXGK3xYSuA0JaxG56TDZo/BUr+sbAkF4yT5VK0Ppnm+PZYIC/
         Els/H7GP8oaS7LDPJX6Y63o5Z3Bt3UBVzgpZpDzUgfPoopCbZ360k8UY4X8Nno4J4/7W
         3KYx9S9Huc3faJ11cTqjxaCqWRy8DZeN3WRKpni0loSyAhuPgzG61wzLkD/84nDj6mD6
         FO5PgXGNZmgSfCDaj/nBXnKzsURvnNO0Wsk6jz/K40xImVI0Gu+XH1f8D4sBZfJhq6BS
         dj9Z1vDba37OoLWHImjpMsSQ6yYJRLYp+2WDt9lAYjlfP5ZURF5dxm4ZliFHaacOBrJW
         cxbg==
X-Gm-Message-State: AB4q+uFeqpKS5rwaF9E8Icx+s0fwEtDAjx5A6J4h9AXjCrquMqQTgHR8
	BINcUqTUATDpqS6mM9FiOF9YCD5Qbj3pq96AGcsDCMzjCbLFJrt0i10hjs5aaMrN2ewKdQ==
X-Gm-Gg: AZFdTZcPbYzIPq4gnBPOF0zXW8wTHY20iwRWK20PHN8w94gJdHIENNoeiwrPN0ev3Vw
	QA8poL08u2YJYi5OsmCsCB/1z6mz1AC2LV+Y5Q1ujEukGo+A/rZ4MSKe2k+5CCQkMqxB2L2T1Ox
	PBovCLfgJuKXIE+nWIeLCnt006tDBxcp7KCDJLbKAcQZ4sD50FKg6vr+BoosrPcSGLTYuEiGTca
	jEwQfA8F49mMVjCurNL+Zk/WdYaKWypeGJMfP5YA7Le1aIwy0q3L9TSuW0/PxdWc8n6/en04uLq
	M8n5FZOLeauImDtrx2hZFVoEEjzWwzJjZlAznuEH0/vIzeZguKnTPSdeWBgH4p69DT9LNoslSJs
	DZRW3W3Bjs+Rl4qXCnR6QVMOmfdzkLu3ZbxfjXq0RsRiVlRko/dM6nzWbgFD1dMAGeInATTXLZH
	kAJCMvUqt0Y0iiJLfPRv9czd40hh3D53P3G8idzaPJFuvFiVQanCel8yf/0bdIwmNTZTdwhsbxH
	LiaylfdaAEUTss9k4Ir12ZQLjgsqiFOX5B9pZrkLW54FwA4JVMvqHIDZR7K9jXuKWMzXuWigpYR
	26g7OT13QidjjxKduucA7J9X4gE/9M3tQuP/jMWssrFO0UZsbmIZDU1KqbbYnzKem+VEDPtzyQY
	b7yIW0Sg3
X-Received: by 2002:a05:701b:4518:10b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1c9b5de42edmr2688560c88.5.1797965930042;
        Tue, 22 Dec 2026 10:58:50 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33892034c88.9.2026.12.22.10.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:58:49 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject:
 Re: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
Date: Tue, 22 Dec 2026 21:58:34 +0300
Message-ID: <IN3scuC5RH2QPvucIgh6UQ@gmail.com>
In-Reply-To: <sashiko-outbox-283386@kernel.org>
References:
 <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-3-24b72874c3e5@gmail.com>
 <sashiko-outbox-283386@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartZU39k-pNRc-TbPaq6fIheQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartZU39k-pNRc-TbPaq6fIheQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject:
 Re: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
Date: Tue, 22 Dec 2026 21:58:34 +0300
Message-ID: <IN3scuC5RH2QPvucIgh6UQ@gmail.com>
In-Reply-To: <sashiko-outbox-283386@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 01:11:02 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:

> [Severity: Low]
> Is the dev field in struct zx29_pm_domain needed?  zx29_pd_probe() assigns
> it, but nothing reads it because zx29_pd_on() and zx29_pd_off() log through
> &domain->dev instead.

Ack, I forgot to remove that when I removed the custom devlink

> [Severity: High]
> Can unbinding the driver or unloading the module while a consumer is
> attached cause a use-after-free on zx29_pd?

As mentioned in the patch node, this is a known problem pending a fix in the 
mfd core.

If I temporarily let this pmdomain driver bind to the zte,zx297520v3-socsys 
compatible directly until the Ethernet-related reset driver is added, the 
issue goes away for now. It will come back again when I add a reset driver (or 
anything else in the grab bag of registers that socsys is).

> [Severity: Medium]
> Can registering the provider on dev->parent->of_node without
> GENPD_FLAG_NO_STAY_ON leave genpd->stay_on permanently true?
> 
> When this driver loads as a module after zx297520v3_crm has bound to socsys,
> socsys had no sync_state callback at probe time, so state_synced was never
> created and sync_state was never queued.  of_genpd_add_provider_onecell()
> only writes dev->driver->sync_state via dev_set_drv_sync_state().
> 
> If the domain was powered on at probe time and no consumer of socsys probes
> afterward, of_genpd_sync_state() never runs and genpd_power_off() keeps
> returning early because genpd->stay_on stays true.  The same happens after a
> child unbind and rebind once socsys has already synced state.
> 
> In addition, dev_set_drv_sync_state() performs an unlocked write to
> zx297520v3_crm.driver.sync_state, which is shared across sibling CRM
> instances.  Setting GENPD_FLAG_NO_STAY_ON or handling sync_state in the
> parent MFD driver would avoid sticking stay_on.
To be honest I don't fully understand what Sashiko is saying here. It seems 
that with some probe orders, power domains will remain enabled even if no 
consumer gets activated.

The GENPD_FLAG_NO_STAY_ON description doesn't sound like I want the flag, 
although I can't think of anything that would break either.

--nextPartZU39k-pNRc-TbPaq6fIheQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqyFobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoi/jIQAI94JDlgGmpvqTa6FR/w
pjfSJ8yO+IC7AZF34ZN3L8PxigGHbOLz0dNTLUPk7ryBeNiC8awBcPY7StEL+QQk
ND2Yxw/DjAnhk0Uix1fLg1sDro8mhIsSAvC0zUT47e0xRsy+AiDUIIvyAE8FJEF9
Fv6rWaavEYSi3JuZdC44ZZUrWaw8xGo1DVdV4hknYV16Mo5EpfZC0SeKxERmzQ6I
cRIUqOzIOznsaCyxokfq+sL8IODW9ImyDEedYVQaDpeAi1+PIzPo2Uao4SmOipmp
aoT7j5Y+t3iXW75PUHh10DViRdHvYft9mWHSgypNY1Swe1EBY/9V3W6B810Mu82r
CDpHOhK3zUdqqQg6Xc/2+bfG3cHpuR19Lf95GF0OxqrknDWpxyQqNvWeER4g9ISt
ykFvVCL0k87CoscAB/Kk9k+rAN5ESax3vg14kyEjoyk60wFtKKr5EegELOJXwAbR
y2o9boX2d7UxX7a3vAFWLGXrnMcXY9jtxURBkB7B39Imcij/5oMGZ65tOSFx1ayF
LB5A4SFHYhLUd2IsI0HC3Yz7Hu9l764XZ8+RiVlR/TKz20X4TXfi/F8lSWbK2JSa
hABGVsQOUtVSsI9UhUUDCUa3hOUIdr9wM8JBRnDopiPr5RFLpPnm/eN8ItGKNKWt
JnOPZ3mMYN6oLI59ANv8ytHk
=0dMM
-----END PGP SIGNATURE-----

--nextPartZU39k-pNRc-TbPaq6fIheQ--



