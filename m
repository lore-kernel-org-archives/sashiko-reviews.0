Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316363;
	b=lnoDSgbHut/uRZTWVpIoriVtPUdkjXazPltLmI3sv09oZ6jt/Vh9PbVsqcMLQeBcCRca
	 KwE5S5qgZB/6Ti/aNmWYLzWygcHx9IYCPTsuCusz2HvGkWgZBh4OXN1FI7vBhrNLpAeef
	 oEoUJxl01Tvg90grYHYw4gvV6pvXKkDBqsZCwdA8cdReD2vbgV4VaTw5YuSCqkgZDCL6H
	 kFYQg9Ly1hE9MuZAnUNTwlrvvINqTltjIJmQel9Y2rgZR6uOyB0QtHHjxdUSPmpyGRgjd
	 W2mRLT19uL9PDYXfYkFQdbcGiWRy7OVSMWM/wvR34A3tyPmvHV4wNSUSMJ6gp/Kvv2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=1Ac20fTX4mWkOt1NNWv8LInYaGWqqirFSOIzCl+B9mE=;
	b=csJBBU0/ItcTAUImqSz36qQMa2eYWh1ooQf5ThAfxDkHrfdrTQDjw4YpmG3OXrvhh4Op
	 YsoVY/CZvgmOlJkA3xm7IGG5tv5mzLmLz3QUHDMXGIw5XT1/nZLRi8vWxu2EKlZ5vFy5U
	 4ytE+1xjRpxi7UH5Ir3EsEQ89MTxAyc3bVAHOzkGU8wMIYjX7i868Dw77vt6564Y2NW/7
	 pycJKME7oKiqPcBHNYY/hRTJxWD6XI+4J9x952BEVCaLgNHHQNAnYyV4FMxRo10oGAw7H
	 cdaJL+rWm0361sn0qAN1ndAOQuI/QtWcP/bFYG7TtrZpdF2u/bFh5VBxSuvVSLufy6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=vtBbXHBp;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1D7606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 16:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1D7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=vtBbXHBp
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso83660f8f.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 08:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796316360; x=1796921160; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ac20fTX4mWkOt1NNWv8LInYaGWqqirFSOIzCl+B9mE=;
        b=vtBbXHBpY4oNtXPWQVMxrVuMcCAH3anLMox/e1ZAJpDXMaM6JUwywCOJIxRm1J3M90
         1aFCCKCw1o/3PqiSDo2AycZKIQ3HdEZS6KElCJa0pFGpDSLK2WLK4ICuYCNnPyh2UkN2
         imm72LXth4y+HopW6ggWURxFiBXrDSvClwvC46xDBswBeuEvq+qDdudTFuK3La4FUkn8
         hq0Z1OEdRox6GZ1Qud+U0Dkbntmo1IoNcsMQQPmDRMrIbUnUaxJaLVkuFwP3+owtzBMU
         IG5e/176L+YneiF7J5sTOJP9Ki052lZAFbSlpafQ83v7A7nQSLQdIK+KU/Su4MunYEtF
         mPmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316360; x=1796921160;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ac20fTX4mWkOt1NNWv8LInYaGWqqirFSOIzCl+B9mE=;
        b=Uwh3l+BLtBX+jGkTRLZPZrfVAmjjg7+pZNOM/5ZrC3wqKp15fTzqR06Y/qie06B1V/
         OJaUuCjRcAukIrtJmkbyY4+PvfkDgTDimmdcOEKDz12I3A6XdI76kP4ZXyYAIK8/5L4W
         xWm37eV1O7hTrs8o/NODp8yUQXhGn531fgNfzig6URB7v65Md+txDU/Pe1iGCUcZgZ3K
         lWo7VaNm70ak1VEcs1Fbdxht9h+sGdrUDvHlZPBPvwY7HKAfMthlJPSe5Wt28rgVDtc/
         4O+FDFreJcLf2MIC71og6L1BsRxl2KF1n/HRGJc2XBInmLd/NUb5+xhi/F2CkKcgD0iZ
         sh0Q==
X-Forwarded-Encrypted: i=1; AL+hErGT1F5HrGtiiSqakCebqrGB8t3hHcR0AXtYT0xBN62NL0ejKzD+sDZ3O9yvGwgSMCfn8t9R+ReTVikSbSy6o94=@lists.linux.dev
X-Gm-Message-State: APuU4Z9zBYWwjppnI9tTbIluMmEc4gnVndwQxGI0sNdGSv0yR/CtONnL
	G477mo19cYike9f8pv9mwKQpaeodZqrFKv6wCIMhW0BPcHBxNTbwTI3jd6jv8McP7EY=
X-Gm-Gg: AZFdTZd9B6rKvniyicJ0MFiekLh1pVv1XoCi22v7D7y9jOg0/ENDhhNNdba6Cwx73YK
	/0ukCEvMau9dAd/1rS0Tt1bvNEVTHlZ/g4Tw8c8xHDYcw+hDjFj9/8MLIpiU7iXtqSORXn94Xc1
	7C4YwkQYH30tlTvmwblBwQ6LnZbyKPEB55Ll7YzfytuUwLDg79i+YCGacJHjLXZYir1KETAu/i/
	iA09AOKC+9NlPisDoc98SfqixyXX/HaZW8aSfHpDe53h4PbgY0do+qmtQwsXudYmNIhziXR7gUS
	lgHJrgNjFbFIAr16spxG2QMKMzyM8Ga4NAa9gg+sJqNfj005Oy6DENkdzNILbW9PyRBY8d2Tzuz
	cBaIBqhdcsFzfjXLYYJmV+j36cMoSng5mu9Tld8l5xr3h9Ai4t0xHUtnBp9BbF4qthH3ayw/gMI
	b1EUa/coFhx443UjldGut4H6M4ZwJWGGituydQgw9gMI3vEs9+GWmG42fsHuD+Gp6MSnM0kW2qj
	G/Vk7edOjmvZa8pUEJrj8RRwOrYPyeeqGfQHMk6YOq7lNn7TJwjzopfhSDQMlAqLOaIcXXI8SeL
	ky6wmvyceDnoHvv3qMehvT+JniGt7IHnd86g5Q==
X-Received: by 2002:a05:6000:18a6:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4abab5ea3a8mr90298117f8f.4.1796316359921;
        Thu, 03 Dec 2026 08:45:59 -0800 (PST)
Received: from somecomputer ([2001:4bb8:12c:218f:664f:ae72:378a:3e49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad349sm166154f8f.16.2026.12.03.08.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:45:59 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: "Usyskin, Alexander" <alexander.usyskin@intel.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 "linux-mtd@lists.infradead.org" <linux-mtd@lists.infradead.org>,
 "NG, TZE YEE (Altera Corp)" <tze.yee.ng@altera.com>,
 "horms@kernel.org" <horms@kernel.org>,
 "pabeni@redhat.com" <pabeni@redhat.com>, "kuba@kernel.org" <kuba@kernel.org>,
 "edumazet@google.com" <edumazet@google.com>,
 "davem@davemloft.net" <davem@davemloft.net>,
 "miklos@szeredi.hu" <miklos@szeredi.hu>, "vigneshr@ti.com" <vigneshr@ti.com>,
 "david.oberhollenzer@sigma-star.at" <david.oberhollenzer@sigma-star.at>,
 "upstream+linux@sigma-star.at" <upstream+linux@sigma-star.at>,
 Richard Weinberger <richard@nod.at>,
 "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH 09/10] mtd: Implement MUSE - MTD in userspace
Date: Thu, 03 Dec 2026 17:45:52 +0100
Message-ID: <KNRUN1wmQ06DjuLs7C7D3w@sigma-star.at>
In-Reply-To: <87wlpqiqh2.fsf@bootlin.com>
References:
 <20261130082634.2750846-1-rw@kernel.org>
 <DM3PPF2B3CC4BE4E890F30D7A4FFF26467FED4B2@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
 <87wlpqiqh2.fsf@bootlin.com>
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

On Donnerstag, 3. Dezember 2026 11:54 Miquel Raynal wrote:
> >> I wondered why this can happen, then I found that mtdcore calls
> >> module_put()
> >> before ->_put_device().
> >> This was introduced by commit 79c4a5625021 ("mtd: call external _get a=
nd
> >> _put in right order").
> >>=20
> >> How can this be correct?
> >>=20
> >
> > I suppose that was oversight in my patch - I've missed that
> > module_put().
>=20
> Same.
>=20
> > There is a patch from Tze Yee Ng that fixes this:
> > "[PATCH v3 1/2] mtd: core: drop the module reference after ->_put_devic=
e()"
> > https://lore.kernel.org/all/20261022035352.52129-2-tze.yee.ng@altera.co=
m/
>=20
> I will take it through mtd/next (not fixes, I haven't sent the PR yet,
> because I'm late, and introducing this kind of change at the last minute
> is too risky).

Thank you both for the quick clarification!
Good to see that there is already fix available.

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


