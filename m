Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416540;
	b=krDTkU7tlaszrgr2s+gOyi2Zj2rMD0ceh7Q7iIgrR0zf4DdpSknG1vi8eeoATQlDjuMo
	 AtSy2niqTMYyBQ3HQbT9py/kooEVjHrOiI0yVV66H01RsedoHw5N8GnKdWpz0xBYWABI4
	 T16Xoawle6Pu7QfFqJVBvsBnapJ9jN4yEJZeAUnHF/Vsiyioqdbn7KNBDBdV/Y9H6vOyo
	 mVA+zY0OYA5QreII8hD1VhQRnwDuvlzP3fR1jfMGk6fUT9zw9SFGsi8ouD5t6rESfEQ1u
	 f7rUsqhiQuQphDeRyF3sOQEsSQ6SS7/SqqYRB54OTloU4SdR7nYWnem9SP4Pbd2o1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416540;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=l0mK7hVsU6YD6sDJk5ebC9uzgY3+26+LoAGlGVTKT2c=;
	b=NoL2gPwp+y6P5Put0cayd6w1LQnFMZ5P7Fe03y/guK/d9D2apZVI0/q/dLX9zETSvQCi
	 rNx6vj0nmfeMh8Kx7iObEAilc+4bd7CvQH75qVwnWKqfEfD1bN+GEJEY3p/X+lBi+Vdkf
	 Lr8Zb09rAN9VSVMQONf4HV0y85FhtUNAYZbspbkVz1GMjwEU4o6TsDcBJhDYKSF8G3EDl
	 Q3VnTFqDikZ3oUI9xEzFSzB22f+ckTCkV7LAzYg3EScjtCnh1k29qfQYndpZ031uAqe2x
	 Go/iaQhIJeE5VtyHebUYC3/uqbjdCCGSzzhHfxGOt87uoRUqkLXPYW6YRS5e/R3mzMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=eYVQwnIv;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8764606A331
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8764606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=eYVQwnIv
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jq92c0s0Bz5wNb;
	Wed, 16 Dec 2026 11:22:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l0mK7hVsU6YD6sDJk5ebC9uzgY3+26+LoAGlGVTKT2c=;
	b=eYVQwnIv1QThwFHh6LGKh9Devin4JlG/vWXPescH7RiHRPfYcN6hpXBCpV99xsm1teenbP
	b+pl4hl4WODmCY7LbQw0e6psE4xuYHB9v8t0H7usFXg3xbsyJwIHt/qsAxFe8dYxKEs8/Y
	YFrBsSQxZ8o4jfNyqcYrVrMZsJMnmEFBM2WX+YM6KwyjmudzabGMJBknB4l1eJfPggftq4
	o+UvlX6XTwAWGLx2egzKmKPobTlZXP8A5FaGygPvnO5Q45PJa3+yiSNCF3TVGu8qodLN6o
	gBV+IlfPQE7DC/+POWO8Lr+bGzMCxDU++I+nfDEYUGdZ56c1U3PNsiYWsJvGeQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v8 3/6] igb: fix RTNL assertions when resuming from runtime suspend
Date: Wed, 16 Dec 2026 11:21:54 +0100
Message-ID: <20261216102200.2576340-4-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-263834@kernel.org>
References: <20261210153450.1913294-1-antonio@mandelbit.com> <20261210153450.1913294-4-antonio@mandelbit.com> <sashiko-outbox-263834@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92c0s0Bz5wNb

> Does this path still trigger ASSERT_RTNL() in igb_write_rss_key() during
> an asynchronous runtime resume?

Yes; fixed in v9.
