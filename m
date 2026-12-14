Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258981;
	b=vAP4Xgqy5gzNxn6RLmDhZtJPUNUVskvs2tFzdC/Ay2HCifXXXoXdY9/74vTqA3Tzwoqq
	 ERHcL9w0mCIm0rAafuIjYekYpIMErAA6NH/ShFS5RBszjZa/TklR86XXrTq1mlGd3swup
	 w9T33yeqX7abghlE6Q7c2a4WT+VZKy6/kLHzm/OS7TcpvdRRyd4kV0QoBYjP4979RcA3U
	 B7RvCbQ3Qt0qBXXoLW+peAHtjlljui2+LvGhxBDeZZM7qDrlp0YjQcW1eHZdt5uYcpzvT
	 I7nPycR04TJJYr+8ZRK2M0ljpTbrysiUaB5P37Q2W4HsclC37b2lNELtMcUfuLooCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f9VnXgsHwKCWhV2l8S2bNgq/4HJ6qmXYJrh6XUqi0No=;
	b=utHttFxdSh8PIGONOCzK55ga4iJV2Oy+U7ggIsubpOPbyOIxKiHcU/4et0HAukDIRMKU
	 KzXhtny4yYMYPeKRzqhpaj3WjdFy6qrjC69DGgZg3w3ttUsfD+PDDNhE6oQQBokK/gMio
	 mwc3dKmVh8NuOHB/kRXMXuozgYQl4QMzClFOZrsTG3AYuMRUldgpfCbvw+4VnWTF2xDi6
	 yqwG+yNoyg4xAlu6dAzljQ5hBineXI5BZNOENoxqXnWXvHPtFaWXyLNTYJP6SceKQhl4+
	 4FWSoLnwFSvHPwxtx2vAqEcVM2gfqPYADA4gdcpnBjU3uCoX9oVMv0KJ1A6ws1RAsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z8Jj4/Xm";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D06606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 14:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8Jj4/Xm
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2312031b3a.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 06:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258980; x=1797863780; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9VnXgsHwKCWhV2l8S2bNgq/4HJ6qmXYJrh6XUqi0No=;
        b=z8Jj4/XmaJpLXzMb4J1MEbzV4aSQcQ1NPILzS0Nqcre9JDf6F3jUmuOPf6MOWav2k2
         rxRxEabrUSq94NMZY2g+E/pf4NCXyCe1VsP/iOhK+zg+9+WhWfoNYBQB2kSeuZZTNJtM
         UJsoEVhB70wWKHyHTCqJJHVtjXP7QpgG5nyiOuYydvlEsYrTtF6r8PV9azb6d7Qpaq4J
         2lpYOhBmByJkM3A7zfUZ5GRZqZyuo3X71mOy8b/qvSRQ0xKCJ+XWcu33E2WuobSV9Fbk
         DgFql3huqXOOWrZi0tmfPFdjD3AnODbZn7F6eJfiQ/ARNkaSz86d7k91enbDswJW8d6Q
         7PmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258980; x=1797863780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9VnXgsHwKCWhV2l8S2bNgq/4HJ6qmXYJrh6XUqi0No=;
        b=bU26pD9k/ybvrcy9pQDBEWgXt3DIP2ustMOiiS1UKsw/S7j1LFCO/0yS0IVIP3qhlJ
         KtpHAA1shTY5o/21YaBP0g1gKWTJ2vrwtnNlTwPTiDvnjXQ2jI0ChXgKM+HefcPJ8tvj
         pmzPsAkr53mYL5iDNpacVRGWN1M2/Qv6Z3ervaSF8QMFmD98j+Z8GewaN/23PP2E0+/1
         Rpir2ZTG72chreCTctmUx8J6JQo+1BsuuQr0sOtP7ma8zOyHqjgf0ifSvst2IK4WUZ2f
         UntZsVuseYO/eKE3wGp0NnYHe30+Lzooy2LvBWsGqKTAORwLw3qrJDhA5DN7LvA9N1cC
         etBw==
X-Gm-Message-State: AB4q+uFDYcGC89q54rkpFnPtvnUBgICy2BTnBX5GR8S5yiua4oN/51ov
	6U10dM/BA+LBN6U/WoNxCtXGKrGELBpOp5GA5hkNo6jIMuhSnYr02vgW5hE+zftV
X-Gm-Gg: AZFdTZdaqznqNlp0WD7qdslfzMdLypSfChM2WOPRvIdRpMSbl79NT/FXFHcNAe1+9V+
	JeSlNlEQli9TDjDGU+KzUDT/pXB5rqFmL/soZPVdjGNiyMaP5iIherc3ESp0vD6x4Z8piD1hQ3n
	w3xQEeuH5qAJORWP3nTh8yHbr6wBZTyTagdziMSUAkt5MBA9Cy4UUrEJiygpKetY9WlvJH2ucA8
	+pj9upLV3sbRv4SrRyqGnVdZLpcVYJoaC19y8AbBHK4wmHM2QcM9cOM8v5n3pjWAvBbElIZZ8Dj
	WLXbjDve3rq2tiD2kGO74UkSCiXWKOnkL1l/Sft4wV2/GEwBK1NrGDX7r7hlF245aLbPDAM9b3j
	wBfPdzVqozVwowMKghNOL+l5sKzvpLbyI7hi8NdoY4ppD07nhrJ3llShZ2W1z7o5xd5aYQr5ve0
	f03RK7lHSFib5NU/pbBIb68wtpeLpc946FaQ3FZSiB1gJUoFGe4l6pkAEJs2ThL+cTy/24yEIbp
	Ox0EvnpRSXCNH3Eo5V5hkQ3WQVPWQUPyrBtD62s4u+0LpPNk3NMnJnAc5L+qAsXw1CxyFUu/82F
	REq9FsNbPoJIN4BPfslcZ0dk0KCjqROwvMBgzDiGQa4SFjZ6R/Hyw9e/8l2eGD8=
X-Received: by 2002:a17:90b:390e:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b8ea030b48mr5018368a91.66.1797258980325;
        Mon, 14 Dec 2026 06:36:20 -0800 (PST)
Received: from localhost.localdomain ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm10750821a91.0.2026.12.14.06.36.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:36:19 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH 4/6] scsi: ufs: exynos: Gate Auto v9 HCI clocks while the core clock runs
Date: Mon, 14 Dec 2026 23:36:17 +0900
Message-ID: <20261214143617.637310-1-parkch98@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-268568@kernel.org>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com> <20261214-exynosautov9-ufs-host-v1-4-e191348a384b@gmail.com> <sashiko-outbox-268568@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 01:15:59PM +0000, sashiko-bot@kernel.org wrote:
> Should the POST_CHANGE / PRE_CHANGE ordering apply to all Exynos variants
> rather than being gated on EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK?

Exynos7 and FSD also have gateable core clocks. However, the clock
definitions alone don't tell us whether the vendor HCI registers
remain accessible with core_clk off.

I've only reproduced the shutdown hang on ExynosAutoV9, where reading
HCI_CLKSTOP_CTRL after disabling core_clk stalls the system. I'd like
to keep the ordering change local to ExynosAutoV9 for now so we
preserve the existing sequence on the other platforms.

If testing confirms the same constraint on other SoCs, we can revisit
the common ordering in a follow-up patch.

Thanks,
Chanho
