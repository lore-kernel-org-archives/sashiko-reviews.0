Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798429;
	b=iAdlv/Mkl9ou2VZjsPi3byQzvFFm+Eg5oLr8eqPohsdgywnNhXwrX33HPKxTGSu3A7oq
	 uGFlzrURcVhUD1lqZ/a2t/jFACsM+dZPRxODDq9NAseq3nD8+saAKmUQvlR/vFaQogNU6
	 aWJnx7e2f9ghH6GcgOyaGri1FcwXBaogtJoJdM8u9RycMrrxhQ+0LmHerhLgikNA1NA0U
	 O513cIIZzUIxq5IztGh/97S6to7VOomWC+qGFwehIh+SKYJ4ZU2y8yl9OqhRd5bdrFNsk
	 BGRbLO7F/KpySdsGIX9qSOw5qGz07ysPk6zbshDbPciY70n+MxgOJ8yNxrIjQDX1pSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798429;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=ZzRspzj4iwEpH29wj2oKAh61h+UOqOIwcNGDdq182wg=;
	b=Kavu2nY5TMK+xnVTkN2d6YFyGdSvRUid1sBas3KzI28nGCeubXk8dcFJoe04TyKTEQts
	 ekzswAyslImWw8eAEKbHNoDTOIAZkPtr88esjaSosepVlqdZ8t9wkMHoKkWvrG7hbAViW
	 WkKk9DM+YmlHz5RU6q8gyr7+Ha4+UWyNET33OP03+0H1Hy/M+vkkioOjx+UCUVlqmayIv
	 HxGZKRFJSgw32j8EZMmgBfl9de/vAl12Rwdn+t2cU0A+oCQCevdOmS+/YzZFT0hh1SIrl
	 +AfA4neLRGY3xfPmDqDftOeXYe7lktjVisqYLWCPSZQQCC7vx7NrtuAY3+dmloqKFrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=H8NPhdnr;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C772F606A333
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 20:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C772F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=H8NPhdnr
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jstGW6CBgzNkVf;
	Sun, 20 Dec 2026 21:26:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797798419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZzRspzj4iwEpH29wj2oKAh61h+UOqOIwcNGDdq182wg=;
	b=H8NPhdnrV6FpwMGB1VWw6+XqDTUHm+XCifxK5By3M+j/vWjJ/BU5g7VG4MUsMKxvnh6O9O
	Ohd7FDor0D9SFGiFPFySd265b+4gEKk+tCo4M8rrZa/foBYStYDZuZNm5Ot9dqYweOtHyh
	MAqlBO+B5L8raZ/FchCTlG0c8Ve6riXUWWbWH+ml7uy/IV4M6KaZKRlaLKq0veLIX6tIQs
	//e6Rs+z8S0bOQzL0ISRvkmn1PzX0p/ftyZkCQ0DEoSCHWNKoldqC5YXcnK2iSOg55ygOS
	NPAXfl1DbBrx6umSNxsMCRwc4ARdlcb4jCixraP6T//DkQdHhqaxLXo+htsW1Q==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v10 4/5] igb: keep the stack's Rx queues that still have an XSK pool
Date: Sun, 20 Dec 2026 21:26:52 +0100
Message-ID: <20261220202653.114253-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-278095@kernel.org>
References: <20261217154909.2455384-1-antonio@mandelbit.com> <20261217154909.2455384-5-antonio@mandelbit.com> <sashiko-outbox-278095@kernel.org>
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
X-Rspamd-Queue-Id: 4jstGW6CBgzNkVf

> Can igb_rtnl_resume_task() race with system resume on adapter->num_q_vectors,
> adapter->num_rx_queues, and adapter->num_tx_queues?

Same as on 3/5: fixed in v11 by cancelling the work item in
__igb_shutdown() for a system suspend or shutdown.

pw-bot: cr
