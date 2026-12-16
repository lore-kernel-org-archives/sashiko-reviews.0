Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416542;
	b=OZkowntppHLJl32ILCwGm8vbmXf3biFY9/dHUsNmxN2K1sBDd/P0L74NX13BpqI3jSBi
	 3k5+ScV0xLbS3xtKP62MMhT+H1/m6J0uF9Y9dIhk8vgs8Ez8TaVY9aY21zFrR28mYd0Fm
	 4U3q5c/cd68Tdu1kZ3xj+Xs0J5pCD/W+l18t3Ddn3uLhynTgFfo2zhYDRkj9UDfONXoc0
	 hoTUhdx+drDIc2nfvjQvkVBf58bY7sY9dEQS38FfCj7ln2Z0/k4etlwTG7AvK/a+GPztz
	 AtCCJ7l98QXI/Ey+rRTW7di5mE+tTJtIaz4q4KW/cvI2lGD5BGZ1mjQ2FcjXQFbB+8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416542;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=H51IF4OyBOtthaHa1Q+nhIXY5tngevsBqWiulo/yppU=;
	b=ZJI3p83rfT8yzwJNaesp/T0C2qk+FKafzNqfkvwTR2TLOdNLH6iics0kdQ9jmgIWW5WT
	 hiQVVwwWxsy+A6oiR7lCBytvqxXpFE7vYBvxzMwYqGIAV7JJoK9F75vh9icytzGBD4nZ5
	 v7NQBjf0/6lEYWXKDlKPZWUgUbCweI3erMrsg+ouKy3l8Rat8c8mUhiV0JUc7eeD/eZXt
	 CZDKmFbRBDpPQfAk8/OB3LinWjKRxrlbj6ISj1k1fNY7pz/EBFmC1DeJqQ3tog7PcnNo3
	 T0jqQq9jE0kWGOn8Jwx6ssKqW8g3ABwJFTXM6h+QJpx9s5FICEDgniU0S3Bml6pui7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=pOQU6fuC;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD96606A690
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD96606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=pOQU6fuC
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jq92X3h80zLls1;
	Wed, 16 Dec 2026 11:22:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416532;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H51IF4OyBOtthaHa1Q+nhIXY5tngevsBqWiulo/yppU=;
	b=pOQU6fuCRrpIZnD5LnYLuXbtjAU8vCDjT9Elnc78GnQ+Pprixb2frsRaspBGunQkXf1Jqa
	C4YFMuXP5/VppLG5bpgLLJrQpSqbjFXWU0udSVb9fxQSYMDtYYLa0OaQWox6CQXTx9Thi+
	FCUpf0IiSjnTtEz7M5Y4JXpQQ14Gc2hk5tLtgHutAx06ZWTtFmYFPTBwGTaHbasCtPIQdK
	xVBsw62UIlzC1dzXKEaSXnHNNgDTHthyJRg0ZgfY4Mo0kc3KWKzFFuWsLU9gp5TpLzGVvZ
	Dps4X7HcZiK70iQ69UcVKk/UIceJbyD5c1Gp6Nv6KwdfmeW6DTMwoi/qOt4yOA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v8 2/6] igb: don't touch rings that don't exist when disabling an XSK pool
Date: Wed, 16 Dec 2026 11:21:52 +0100
Message-ID: <20261216102200.2576340-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-263833@kernel.org>
References: <20261210153450.1913294-1-antonio@mandelbit.com> <20261210153450.1913294-3-antonio@mandelbit.com> <sashiko-outbox-263833@kernel.org>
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
X-Rspamd-Queue-Id: 4jq92X3h80zLls1

> Can igb_xsk_pool_disable() race with igb_runtime_resume() and dereference a
> NULL rx_ring or unmap an active XSK pool?

In v9 the resume patch comes before this one, which now only handles the
missing Tx ring with VFs. With rpm_lock, igb_xdp() is also serialized with a
resume that is retried after a failed one.
