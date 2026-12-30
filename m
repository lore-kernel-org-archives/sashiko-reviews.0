Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592702;
	b=26ueUZk/cpcM8fFdJ891E6kK9ssNu726NQHgHW9moWNpRQX65Bkw8XIybTj2J8tfo0Bs
	 c9jQ10LSA0yF7RBvf2dC9rW6H2kYsDZAKwRt0Ul1GQyqLauZ/vtu0tK+32cjIwI0PBu97
	 8iUfhsNJqwme+kn2ZTgLC9f6LFCuN3ZUUZfWvvHa75Owwra+RphyeL2xacwgNzBZi33jT
	 uYJj6EwN182bChTqSbtjgIlMnJ2F92rzqd+LY+Ag78ajtb8I7Zj8HB4R0B6XnwWkLtE7k
	 m8cTC7w6xG7D7ZXhDMqfBWsGdOW+V2B7J4ET6SWRJ/osuMff/p/blzLYlVWIj5+YewQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=JQARRtSk3xbdskuyC/uPcUZ6PiacXMDyja6YF6HftEo=;
	b=ThlSJuKcowT/XCAXuzZtEgCfwq/krZtdvAXhkZUkxpkR2E0WLBhdr8+BnW9AXp64K6Ey
	 NcUK6qPzNjxJOyMu1NYhEZmEMKy5ugGtCzRzXcAHRnLkeumIrTE1mMKI6lUN5KZrl+XiJ
	 RFGGhHYGevlbSl6uu+PMrvr5QjrTra3/e3NXaadfjzIFx4dovdApSo8tqrMYZ1u8q+FnS
	 +sxiweDTN0iJDVi4jlZh+0MwO7/JrycjOKThpMzV47635oum0gENlSuHs4b03F0Em0tPf
	 z9dj79c2abDtMgBCAJfB0u2AAGUWjc1S1m+CtE2ujY5NSsDF5QVDE9QTk6ZT5Ikxo/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecjVFD7Y;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C586606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 01:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C586606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecjVFD7Y
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so45564565e9.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 17:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798592700; x=1799197500; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JQARRtSk3xbdskuyC/uPcUZ6PiacXMDyja6YF6HftEo=;
        b=ecjVFD7YKY+4I/LmGZJaffPxjjt9bzxm5987UfDf0INSoyFADDptitbnrIVkOm8084
         cP9pd1Gx2YZtV1ezkOjH9czZmlK22MkCuYQPkVmvf4uxvFPmrkb8slLF9d2UboS5wQ5E
         AXn1QrU1igIcJWNkCXOKs3Tw3l+gBI9MuYkWz4GLH1/xLtGfud4o9tMTAZHP+OabuMA3
         jRSKkmVQNFjwn5J16z+ZbbbgjmMWxKctzQvdpQSp4LnuJVRtJfftzU7buEvFAYk8sdZt
         0fKZxiRmchDgAMG0ko4XP50vw2YKpF0PhD/z2w3f5yjFHq9nGVGy491rPFbLRfE2dDee
         1Qzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798592700; x=1799197500;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JQARRtSk3xbdskuyC/uPcUZ6PiacXMDyja6YF6HftEo=;
        b=Wv/d9J6bKwzqs43CG3stDxScIhkRno9cgowkTnYuhq6ULrOjzWajhIeLapS+c0CFex
         M396kWKBrUKI7HgrVjgsbJvsK5niCSUseYUt48fQjo5c2+ycZjiYeDaBKT+7VPaqfd5+
         7GDj7qwoIBqxgLChBxji2/2Rb1toq/3b/TD9g7euYFyQk63Ot97LsDvTiHmVe40TPT12
         V24Mkn2526SHH+9VRSZtM6yz7JEkXrPWO3phQvfRYHraGff0+ZPZmo3134UeH52x1QDl
         6bFTlbXeyiJRhlCe7hS9YcIP9zPvSGyoCvZ9Vv5tctfa+FOoufChmSJ5WNzSzR3MWcMO
         kU0Q==
X-Gm-Message-State: AB4q+uGi3gjjO2tcZq4t+hyI8LzLf5LeAVlHmC9zhach2H+d2NHRri31
	XaiaDCCJTV+PWU51ce/+dKXM+5YxwIYliZVssbsKhTMj2E/fMSfLBX5N
X-Gm-Gg: AZFdTZcRTZLPwbMpX4mra/fpLfKPJarlXSuS4cGF8AAvRev2f5leFWukdB7Tnlsgo9h
	aOGTzda9TfO4diUGBu/mHPgsFAXUSfEtux1rmBcZmvHv5A+3osUHArIma7T6YWKT6+YSF3kFLc6
	ZBduV35/kHmn4oN2dq0+sb1PLMgxylEW9O34BtpbN5u+uvEJL1yhBG5MoBsBZ4xn9miRDUEZUL4
	RVMG2xhHKwJxidT2W2SUdUSVnGj4QSHJkbUabU9cyuoh+JHBAKBo7xJd65s18AX3QkKWEFaSekW
	CRFdL/dPlaSfNNJREp+SzejGIPEzPW4EXKOp406ckMFlj7krAw1h7oo43yXYDIwIPLy44g8Iitg
	PzfjxdF/Os20ag/LrRfWk0Ej7MmJcFLPQ0879SbbZrb7wW0TgpWXxXpeS12CvmXFB0Tsy/umrXb
	Sfs0ey0jar0KzzTCi6aoERMYdMw8FSQbfVt4ZGzxEbcmEGJH1Rp5nysrVA1cOf450bRk77v8vKw
	MM9oG7Bue5kZZxUjEN6YiypUwJJHAfDcnhQM9fLKDbpFYjzH5cgHZI9gz+X6LCwqSpa9ovjs9x9
	ywtFOdvf6PhQsBgTA2lP8Uj6lkiWkkDvyvMWgK1GRmnVy6v5vS5AES/Ug4cvAw==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr407590325e9.29.1798592700531;
        Tue, 29 Dec 2026 17:05:00 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm358785175e9.4.2026.12.29.17.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:05:00 -0800 (PST)
Message-ID: <e30f880c8dfc96a0603ea4dbbb0e9de647bea3c3.camel@gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell
 PTEs
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Gyula =?UTF-8?Q?Seb=C5=91k?= <gyula.sbk@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 Christian =?ISO-8859-1?Q?K=F6nig?=
	 <christian.koenig@amd.com>
Date: Wed, 30 Dec 2026 02:04:58 +0100
In-Reply-To: <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com>
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
	 <20261227190710.877490-3-gyula.sbk@gmail.com>
	 <sashiko-outbox-289771@kernel.org>
	 <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
	 <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
	 <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-29 at 13:54 +0100, Gyula Seb=C5=91k wrote:
> > Can you give more details why? As far as I remember, retry faults
> > used
> > to be enabled by default on GFX12.1 a while ago. They seem to be
> > working fine on GFX12.0 at least, so I'm very surprised to hear
> > they
> > are broken on 12.1.
>=20
> You're right, it used to be on, so "always" was wrong. What I had in
> mind is f16f5f0ca1d5 ("drm/amdgpu: Disable XNACK retry on GFX12.1")
> from
> 7.4-rc5, which forces noretry=3D1 on GC 12.1.0. Its commit message just
> says it "cannot be properly supported", nothing more.

Could offer more information on why it "cannot be properly supported"?

Thanks,
Timur
