Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516277;
	b=2vs8jCJPw6s1QW5nCAH+JjSK5RtBjcmfzWMp5ZFMDR0sKs4dPhzuZo3M0WXFrCoOKrfR
	 ZeC66SMYDibXzvYdrAAEf2a70W00/pNIDz1r6xO52cJapGtGLdvrm4Vr/y2zYgmzDkHQI
	 ASRQVf70eIyltULeEsMpJjVgohreZMABi5TEYl08FrOaXAwsQOHGudd0mCGLMb/3ss0NG
	 t7hox/ECjxt5h0vYY+32t5UlajefNWMXfAqkWL5hk1+Wp5fZMKrLCxwRn+WjfwsZFAioQ
	 uLRRmbavPEnaiLy33+PD7W85IwwSnSszlzmwEUjGbPUXbPjLF3SOiY4pS8PPbN9rQRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516277;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=pjxhpU6zt8JxEQNtJq4gdkeQBuIco7QGZY740ivote8=;
	b=jBBXt8KYTOJzAQ77Lu0D3EuNAom8gChxI3JSTtjjjSdMToFgSEsGKMtNwg/9e+tOgEcj
	 6q1qM1YwxdkuV2CPMft0D+MOLOpOau78O31gXhHZGRuESXklDAA7TK+0OdaMnp4H9NnFq
	 Dpxw1GJlYfS8Euu4q7Qoi/LeuOO9yomoDMrNPNWkEgLUPz0HYkXg2AWYBHL161slSgU5y
	 6WhfFEGg69IrAkIZe4T9RX6GqvS2xggJYXgNjcSHw2qQcA7dDjr3PZV3e+Fm4OyY9p+wD
	 tdD6lxZHwhQ3G+KQp0NjPDWduBuXGVCCpSjWxW3r5nOb+LrazVFpv3Boc27Qm0i3IaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=1eXt0fOy;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D637F606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D637F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=1eXt0fOy
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jqswd3Y52z5wpF;
	Thu, 17 Dec 2026 15:04:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797516273;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pjxhpU6zt8JxEQNtJq4gdkeQBuIco7QGZY740ivote8=;
	b=1eXt0fOypPSAWI6/jFJk0m5bAvbr+Sx/IJt2ElFd4srxAFgBNGbemInD7V1K92AY0VNW7e
	K/V80SfheQMrlYjfNEQ4KWuqhiNXJeXtRiJyeC/oeJqv6Hwz35lzsPxvhuAVsm1tTRX+p0
	2mlYeLa93nxY8kZwFmFp667qyvfUZjVLuC4NLw4EvwKtgNg2K4T0zEE04LpiCdBvceYOD0
	TpJtCPzs4VYsKQiuhBm6LPt9AbFt+mVCgd82uCYP9iS4fJC7kzKupEsqN920p4k45HNqKc
	vHj3O7SJ2gpiWM40ydt3cehnMWqbe5AOLeSHvegmXRZRvC7OfoTsaCGuORIv0A==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v9 2/6] igb: resume the device before changing XDP or XSK settings
Date: Thu, 17 Dec 2026 15:04:26 +0100
Message-ID: <20261217140428.2215580-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-275040@kernel.org>
References: <20261216102346.2580138-1-antonio@mandelbit.com> <20261216102346.2580138-3-antonio@mandelbit.com> <sashiko-outbox-275040@kernel.org>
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
X-Rspamd-Queue-Id: 4jqswd3Y52z5wpF

> Does holding rtnl_lock() or adapter->rpm_lock across
> igb_init_interrupt_scheme() deadlock when MSI-X allocation fails with
> SR-IOV enabled?

For system resume, right: taking RTNL before igb_init_interrupt_scheme()
was new in v9, and v10 goes back to taking it only around the open.

For runtime resume, the deadlock predates this patch: an RTNL holder that
resumes the device (ethtool, igb_open(), igb_xdp()) waits for the resume,
which then waits for RTNL in igbvf's unregister_netdev(), with or without
rpm_lock. It is the same RTNL vs runtime PM problem as the suspend side,
which needs a runtime suspend and resume that don't rebuild the rings;
that will be done separately.

> Can igb_xdp_setup() skip the frame size check when adapter->num_rx_queues
> is zero?

Right, fixed in v10: with no rings the frame size is checked against the
largest buffer they can get.

> Should system resume avoid holding the global rtnl_lock() across
> igb_reset()?

Right, v10 goes back to taking RTNL only around the open.
