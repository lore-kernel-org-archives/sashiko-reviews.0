Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613045;
	b=h7j61OkTjHARLuQ75b/rOqbkROCG+X5XFPo3ycsDYL02+UWkWCHs7/jNNTsF3kMBp++2
	 kw3mkEzqrIjrD2GR0RX6RDoBY5e+5iTPeORaXiCwXRvOh2yyoAXNEKK4qJKXi+BR9Jadt
	 B2IelSnohKZ92bo5Zie4GgQDYShutxKqm5nzYmUkfVpm5Rg1nnNmmNHWafa3SUSmwecpb
	 cASkUCAt8Fn82HbuVtuAGKK8cIvIHCeyi2EGhy18TyXPGP9n1t2ndA2ITIeI9WPtgNiuX
	 FPVyfqIdLQWLLnTarobrAbuOO9j/WAaogUdk7lO1uskvxVDV3zMiCk1rm1AtN8q1zcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hcB9BOin7duvAQUQhH2Xj/kD5HYRZtHEGcs4kBnNmkQ=;
	b=W0VukPPg0QKxwAkKQZLaT82B7aLcdQBmUECifpGuZAR3NhslZwxpgTXqjYAKdCnVrczD
	 LdYrP0S6bTewQPxFTmEiZePwgFzXn8aCLoQXQ8t6j6enrG9dXGx8gOaqKcjyqNzyNEy+G
	 Bny1psXLcWx2pQiBH9rw7kXjIl2aEGg92TV7Qw1ELqyOj2iWFNgbeOQCKh7j0+GL0yoPX
	 wJjfQ7brVZ/tsdavKpTPTpmRNUKzTb6hIAFlvBzEF0iFYmecmkcT+3MYfPNXr3LwGNuXa
	 FmU623Fx+E40h9R6JiHdkQQRL6vHDyDK5c9y8x7UUDIasFTL5+aOPC2C2+h60h98amA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er3ER3ro;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8701606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 06:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8701606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er3ER3ro
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso2414515a12.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 22:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613044; x=1799217844; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcB9BOin7duvAQUQhH2Xj/kD5HYRZtHEGcs4kBnNmkQ=;
        b=er3ER3roQ1X9KV6+RXzs+/esh5LXBgpdzMBY2Vj+i8c/CgzEebr7cQ/kJ4o3tRv8ST
         +MqFxLT2y1H65O4Lpp0oPDLmBIBTMQZc9uKNUw4oFgjq1RkZCfEi044pMZEM5YYz/lUe
         BDdzIGEU+nPb8OzcXccMVXqBMap6tKOAaSjvESRGT7Ulwof+fDVPFbFxsV66x1naVYzV
         fNFnat7H20nFvLBXiuRXBaglO6E4PU0SvLPE69NCcjPSiu2Aa9GmOaoIaYsKVAUrqZhO
         jXo2zexYUWLfx3fvSLYbPfUPaq9d5Nn+lelDn2k/U/QrhAX5LdstkWmdCKAJewS59pSe
         8ObA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613044; x=1799217844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hcB9BOin7duvAQUQhH2Xj/kD5HYRZtHEGcs4kBnNmkQ=;
        b=LKFGyMOlY4wRO0Xi6/C2tlsNHBr7cusWGxs7T+PSBHvOemxVEFLv/lcZLiyxq2dM58
         oFDG9ZBBPh+ck8yZu2mNkGN/Y0PDpDSAxKEzdN7GNYIsiK6UJjDvbkcP8UtL6EvY03W3
         kef/UgEey9HotlPz0OeGYIKBwMdA0ozdzwymkY1zS45LYN8LCfoXIiOnoN+N08gWDNpv
         XreN9uStx3sJL53O0yfPFzNdFvwmKPZbEsO5eCG3VAfublypQgGeI2xsWIsm1oqMTeif
         IplstMo7i1fzm10JVtOmqtNBrIWOdQxrZ4OOwz7ihjtIR1dm73qHqinAAltO5AGEj5VO
         mHKw==
X-Gm-Message-State: AB4q+uFPDeErj6gToMQvWBBZbP7KEI8aQ1+18eGObZh6AC2RvPKz5GzF
	CgmLVL9LQarDLJYmN2jhCborq+JljPW3G6Rik0LSA1OzHl/kxPfcKCWDge7OIEwWPRj3zg==
X-Gm-Gg: AZFdTZcm5miZ87ehAhdqXPfosOPiF399UX0DspeHaq/7K+wQA/IHVNWtVMXGdeq63QH
	ZMjlCQzK22HM6KSMwWpbTV/nEpCt45I5wtc6KpaScov6+Hi3EOOa2nQWQ7nys44MXD5Q010tieI
	CroAtySHOZrWFHsRBaosQI2/9+9s81LGms8gOHA6SU73/ctNzsIOYXswqe3+mrjgBKFWd/IWwXO
	qw7sEUgta7e8xTmxTBYV5Id4oAIk3j6KQGs0IOUIsiP3uRQ4y/5SGc8BD+BMe7shw2PR/Pp2TrD
	oAnD/acGoBYrPGJ2xexwjqIMNKG+gYp5qLlRsDE6i35RScpALVsyHHNihrYe32U0OcJ+hbYhEuD
	PvfWeqoKaG/+V2WCIKy3aC/C0OGrV9isOzLxDywUpEH+BkfdBFPqDAcS285HQNlFKHPKVNDubkY
	uU3XrGncnFV0qjwjcd3Dh+lh8bzuCF4GdKqMzK82Uunv56pZW3eC/+a/0aQvVaAoqrTPMnyNS0A
	pgIFp+2UBfCVMBDLclm3H3850vDcDdDb7P1W6nYRSrH5fbg3532nTCzl5orxvhlRTIDC6GWTapr
	HVWquwyvUBorKImHslvqQTthKwYOSkvyr9g=
X-Received: by 2002:a17:90b:39a4:b0:3bc:8d0a:ff57 with SMTP id 98e67ed59e1d1-3bc8d0b020fmr7035850a91.50.1798613043387;
        Tue, 29 Dec 2026 22:44:03 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm25749702a91.7.2026.12.29.22.44.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:03 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: dbc: remove sysfs groups before stopping DbC
Date: Wed, 30 Dec 2026 14:43:58 +0800
Message-ID: <20261230064358.1395496-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-291346@kernel.org>
References: <20261229100907.2935134-1-0xbeac@gmail.com> <sashiko-outbox-291346@kernel.org>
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

On Tue, Dec 29, 2026 at 10:21:50AM +0000, sashiko-bot@kernel.org wrote:
> - [Low] usb: xhci: dbc: unlocked read of dbc->state in
>   dbc_poll_interval_ms_store()

Agreed, while transitions into and out of DS_DISABLED are serialized by
dbc->enable_mutex, xhci_dbc_set_state() updates dbc->state between
enabled states under dbc->lock without enable_mutex.

I will send a v2 that reads dbc->state under dbc->lock in
dbc_poll_interval_ms_store() to avoid the unmarked data race.

Thanks,
Yuansheng
