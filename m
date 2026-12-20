Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798429;
	b=N46yzrFy192QlSALoG6lezhN0rJxR3J0y1EZ5XfV4IyUunf+llqezgYAPJqWtfTk8rZr
	 axYEBcUL/CBMw8EnQVvs8O+P6e2/K3n7SaazCaalaMRnlbtiGn1IqfNaBaIUBYEb6FgL6
	 SRKuTYZkZe3BMupm8c0rjaQvlLzCaU7gfdeTFa6na51oUYlsLEbf4/8EwLgsjp4ZcbHur
	 i9kqq4w2xdE+wxOFBlqsjBPUGcAAYT+vmi/WoxiDxmHDGfuBxb2Qbtt560j2RuiXl5qXK
	 te2pd/r32kE5eOCQKsNyZRX+addh3g4pSOBOgnJ5//qeolc/Ebx5rb80hTUI52/uwIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798429;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=pXnmBd6/qD85zpXFjPnyye0SPHYjdVopk8m5vowDmVI=;
	b=TSH4g15/vhFsZD9EdcRD1/trYl/O7LQdf13TVBkw5Fs6eav/a7HlOEi2x0NRNAufP7LB
	 wyAyKs/XLLLLPFExTuhn27ZCso82bplcDvXO4aXNDm2UdV7+XVVUYNE9tzQOuzHh5XtTY
	 ZnJvYCjwgfjLslWdOwlHzQccLBp90ktgUOIEkzqYZQxhrxXL96AStNlzP7MPlxPzuaWLA
	 RRmh9P2TjJhEcUaUJ+15AkQGe5l8/eKY0SmmcIevSeQlOqF2RKoy12NLz+AKke2KNykgn
	 TVRk0+bBREqTSEmcgh1P2zre+2u9z3rqHFsRDMv3BMTCjcGlnQXpCqeFg0vyrp9IZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ZLKpcR5S;
	arc=none smtp.remote-ip=195.10.208.46
Received: from mout-b-106.mailbox.org (mout-b-106.mailbox.org [195.10.208.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7744D606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 20:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7744D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ZLKpcR5S
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-106.mailbox.org (Postfix) with ESMTPS id 4jstGV4Br5zNkVk;
	Sun, 20 Dec 2026 21:26:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797798418;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pXnmBd6/qD85zpXFjPnyye0SPHYjdVopk8m5vowDmVI=;
	b=ZLKpcR5SPvdZ+K8nBOpAo+hoQrCm72STlZqYB9z6P9CnTYfog3jqLTV5POn9eebAvjHG7k
	Ey3eH2OcKGAiU/HTTEcu5d/8oTQC05IaN3FhFdZGwiAHNoi741SE0PBgWuVB59JKcpfpmN
	NeII8bMIZ1pJSkKcfuf4EM7EA7nzb9+bRpbzC+KQx1Q0UgBRAKW5BSbkTaTZsdvW08HKMB
	e4DCdisjtaXmL0i2YG7TTlwqpticPgZDiqdaiq0ajmqKOG4pXweb61976PXmQSIhcIClck
	51FJU/2LnLVeFGglBtp3SWsW7HSmN2QqzGI+mILNq32iJTJsKB03u5Mg7VHR6w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v10 1/5] igb: resume the device before changing XDP or XSK settings
Date: Sun, 20 Dec 2026 21:26:50 +0100
Message-ID: <20261220202653.114253-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-278092@kernel.org>
References: <20261217154909.2455384-1-antonio@mandelbit.com> <20261217154909.2455384-2-antonio@mandelbit.com> <sashiko-outbox-278092@kernel.org>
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
X-Rspamd-Queue-Id: 4jstGV4Br5zNkVk

> Can calling pm_runtime_get_sync() here deadlock with igb_runtime_suspend()
> over rtnl_mutex?

Yes, and it's known: in v9 a patch avoided it by only trying to take RTNL
in the runtime suspend, but it was dropped at the Intel reviewer's
request, as the cause is that igb's runtime suspend frees the rings and
so needs RTNL at all. The cover letter lists it for a runtime PM rework
in net-next; until then igb_xdp() is exposed like ethtool and
igb_open()/igb_close(), as the commit message says.

> Can holding adapter->rpm_lock across igb_init_interrupt_scheme() invert the
> RTNL -> rpm_lock ordering when SR-IOV is enabled?

Right, that's the narrow case the cover letter lists for the same
rework. The retry hitting the fallback every time comes from a resume
retried after a failed one not clearing the previous interrupt scheme,
which predates the series; v11 adds it to the follow-ups.
