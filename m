Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350658;
	b=wiD0KhueZUREpBOvEFQP719Q00Qq04riRHRK7l2JEpaA9d4lIMVeINxwgKPjcYspnafj
	 vFZVAZaRlDkraIqtFe/YCWLMXnEWl9O1UL1olg73AUPbxndMxyueuF2pg6BWp69e8PsuC
	 xto+bxomqv0IszultHLKXu5Hs0pPM8YHaeuLp3kiaM/wlflMPVERP0SV5uVBOhf09M+ro
	 OLQjNBcVAegkfIsdtXVp3noop8kSC2JtJna+9lbOj4f/R6In0uVKS+trZ9qwn7vPHoypu
	 53fkJY28lIOxKqZHobHw748k2vLaoUHtvIyk2th2lILpTjR4DiBe4y3kEEvczSaKHHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pa6GuK5Zyd83kjTEgCsOmNvISFlreBAn02r62xYsZUI=;
	b=T8nfJkZndAfYoGHAU+h8AqnK2KwYdCqws8VrG6gV77FVkLSjIsDVE9gxrQU2bY2OMSP6
	 pAVYnz0t6Kst8DrgVNHu1VuIQwmGVZB50ZYiFr56AQ5GFQvbBWiZ6wIwH2mJzQjBVgmcx
	 7+Tu7lXEeLXoouvLobt4BkSEb1htCVcKsGGovwbw69AT0GLjtid/QsmHLoEI5RLcTNrRy
	 M7B/mzL/74INrT3P8wGquBB7qYxIAFZ7tJVlSJlb3c6UKpP/hh+tT3XSkg/4HRP7ouNPd
	 aBVzBPl6gxGoqIuJQyXvyx9h8jkxBjliZb0HYCWhOpzPp01c9b9ZHucbRitlhlqa0og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yuW8Rmo1;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE98606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yuW8Rmo1
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso209948137.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350657; x=1797955457; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pa6GuK5Zyd83kjTEgCsOmNvISFlreBAn02r62xYsZUI=;
        b=yuW8Rmo1I2S7oPKFl4E7H2HVnKmDbjHM1Js/a0zfghJndG8t3qt87KXvlr1OqEQ4WI
         8GKcMebXDqda6i+0a6Zj0+1J8OzIWBUnjptDP8H+fhRGmBLV0fAQg2wsdpgE79VYflV6
         iMV46WnLwBIfhnt3++EBsaUkfUo+kbyFdgA/WWKsvnLQnrDpR1xbZulgJqfk6Eomgjx4
         aVcI8OEt15q1qnOVezrXqv8g2sfchCSX40dp1KoAVyPquJOYi1u32Weu/P2DvXiTuc0+
         1qc5QBAQbG0Q+hZdYV7jFFARWRxI5GctKP7/rwJ2KTf65hd9Ure7He05rvVUyLFSpJsq
         EWmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350657; x=1797955457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pa6GuK5Zyd83kjTEgCsOmNvISFlreBAn02r62xYsZUI=;
        b=uzPtSzqK1VTknmveJ3K5fOfu5QJZRv6AL7fL3ikoJu+dm14ZMK5b26BJwjU7ho5fbT
         an5WvBRF0odRlKIDAYjzV/nMiMjYBmQpU54/Bbfer69TgjVuFmpXGPnOcaDIEBmpxHVa
         sR1uNq7EleHywYaFX4SS15J7sIBGobQxrpYEC/f1ZmlJ+F0KPcn7mcRIIl6A525Yr6Va
         Uel5UB3toKDcZypcNqNVoJzeWi964ny5WHsd9GMW1qcm4U4/JAKIOUK/vXb/gD29AIwo
         SPMARAeZX/NyZ27iG4HEh0wV5+tkq8PGQb9JbTVicFkHJCKYmxOrHima/PgHC5HO4aWh
         zqYw==
X-Forwarded-Encrypted: i=1; AL+hErFoORbGzHoPqiB2t+2B5oNFpGAlccBTxgvyaGO2OEQrwujtZOFlkXDYE6cFfh5ItYcPPtyTRNcbZYU3UW/11Ng=@lists.linux.dev
X-Gm-Message-State: AB4q+uH0hNZhOHUXxL6bIk64o+0sruwkAGnu7DxaPzI4ZMkVTdncswfx
	VlWdCQFfYfnQEX7DF/fnlXPEDx4iTJixyk1/gsALGCK7r5BtfTNi//Wp
X-Gm-Gg: AZFdTZd3wr6xbCn5rZRo9VawO872L2dsn4/DL9lT/gX7uZm26JAZjB2CQsS8Cd39Luo
	GzCMEOsoqCU+AarV+1cGPRBhkDBkJrfFhn5+UPiwVzkCaWO2WwdiE0Gnr07ojbGo/DkV6X+obVI
	oKnNLp1CgVp2nO3ebZHE6O8zRxI1f45kEbR+k4dR57JbnlY3IxeJS4Y7AVLiz57A0FPlXXaZw6c
	J2HPiDZSZ5N/SuwrggkvbunlfobyURqJszNHFXEHiMJIMytbkzdbgrF3nUWOcneXATJ/GFRiNmp
	Kb3VRp8n57GDmJ2Y/MqTlQsZ+x8Ovh1QKf8lhWe4fkJb9TW5QlHT7Ook1jWSlCuB5lbudNlUS6b
	ckds2rqtvRzD3JJRrOM6jLmGZvBoNs4UlwDv32zl9DMzFZEvMvzJte/EaJ1eGl9MEh26xD8CjDX
	QxlnNZqYpKHco+ustnzUVVI17nJFd2XJmCCPbnyZrsUtw3wM2u7tEX7pU1s7SIN20zVTklHVhhE
	Hxc6VVR2iPCPZSsyNN+fJFiRRviCT1g3o+PNijs983M9KJzXMdP5LvNrF1AylJqjoA5lNToIhs8
	8PZK3MrxR3m3ydxjxbE4iNtgYsuuHgWBgbetAkyukyBZ3PfjBG8O6jH095v/ZuaDeeUXC9D8cXy
	eJCHCtUBwAcgR2hkFL2Se2ME/4Mu+gvgRA9NhEzIWpuKcyNsLTS4MR9eGjPz43oMpI62HVtOTPW
	1BQadfzZg=
X-Received: by 2002:a05:6102:f8b:b0:7db:2e75:9da2 with SMTP id ada2fe7eead31-7dbbf339967mr984811137.26.1797350656703;
        Tue, 15 Dec 2026 08:04:16 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net. [24.101.237.33])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d64fdsm13617466d6.12.2026.12.15.08.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:04:16 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI, SPD and vendor infoframe changes
Date: Tue, 15 Dec 2026 11:04:13 -0500
Message-ID: <20261215160414.1777848-1-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152539.1736889-2-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com> <20261215012727.785000-3-alexandre.bury@gmail.com> <sashiko-outbox-269989@kernel.org> <20261215152539.1736889-2-alexandre.bury@gmail.com>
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

I managed to test one of the platforms that take the mmio lock: a=0D
Jasper Lake mini PC (display 11) with an HDMI monitor at 1920x1080,=0D
under i915. Same test as above, average and longest update without and=0D
with the rewrites (1000 commits each):=0D
- idle: 13.1 and 26.4 us without, 28.9 and 47.6 us with.=0D
- all CPUs busy: 9.1 and 14.4 us without, 18.4 and 29.0 us with.=0D
- CONFIG_PROVE_LOCKING (budget 250 us), idle: 30.8 and 62.8 us=0D
  without, 77.4 and 100.8 us with.=0D
- CONFIG_PROVE_LOCKING, all CPUs busy: 25.2 and 36.0 us without, 71.3=0D
  and 75.5 us with.=0D
=0D
So GCP and the four infoframes take 9 to 16 us there, and about 46 us=0D
with lockdep. No run went over the budget, and the longest update stayed=0D
under half of it.=0D
