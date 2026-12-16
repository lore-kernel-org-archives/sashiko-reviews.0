Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414815;
	b=0kiU4u/hVg5nUUDNL3CUrIDJ67BMEs5h8RBKpdLXhBxorkeKWViCdqiP/uFyQ9VWI97t
	 B2+qQ+2MLRbmalvvzk5vS94tGrhrAsfkjdqIMFQMJcz70Idb4G/T/9VW7BX4Nm1EyZkjn
	 AuFd38oY5HMgL7fr3pGAUGS21EIbfaSDnDN7iBfICNFypWUqLJdBBh6o1qdXUrzNltErC
	 6a9R7qtWBP08+xS9X3NsrZG+5E9dlBnoy7RRwyoXOEhLWAOYCqaxiDQ+wqJbLbensuOTW
	 +N8hw1DVMK0jcEP6enx1xFi1P1hcdeTXcy1G40HRVtZbS6ADxty3QZ6pybL8uDMGn3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414815;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=3gerrhQ/TNZ4e3qok5tvtt4a9ZEUP6o/wtYA2W+g9PI=;
	b=jBQNDGS0Ut/Shu45fMZZEOUhPkNwnEvvFseyxEzVTKo20/+Q4jTifHcpFTIBvIKdj2sa
	 Q8oFqqDS15vg0XecZMbDED0v+tn2fVAtRCqq+pVJ1UAPOehMCSa+t7Sn9LITucAafg9ig
	 ovVzQ3ZCVWY6sX3kNAKERcqywc0/9Bptjj1lxOfV2JEHBtiM9X88N60QjzQLE/JYz1eN/
	 ZCJwL+qT8CXr4zwDFxm+C+vJEsgUrrtpSHFzFhXoJ/GW0lo7XoR5qMCypTT0AxyblRjQH
	 E6saPvRHagTu5RWWiqkUEa/WXqVhuSDpMHfnu8gBT1WdsPoJ2bVfymmIuulk8r4UzhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cXiCk6en;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9237F606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9237F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cXiCk6en
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B0BE01A1ADD;
	Wed, 16 Dec 2026 09:53:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8492160887;
	Wed, 16 Dec 2026 09:53:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F387C103C1C5C;
	Wed, 16 Dec 2026 10:53:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797414811; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3gerrhQ/TNZ4e3qok5tvtt4a9ZEUP6o/wtYA2W+g9PI=;
	b=cXiCk6enukBdpTyL9Lze2KrZ4JuSy7JB/LRk7Ih1rs5yDCXf8DG9v6I3qYQmdMIDZ5h/r3
	7Gni4ogEQfSLyuYHQd40z1B4uZpn6T+HP/hur6ka8/wtErYUgDl/tuNAXS1TwuR0uq8a4w
	dq9iWIYcYEpk5ubtgqTaE4NkZUhz1hZIgf+EHaLiyNLYMLzoxsNRv+p8Jc/WonWA1xLhkg
	6EmbHaMy9FDmJ4bm3zRu9iXxUlIz8JWOX6SSJ+f3xVACR3Sq0SPcZ1Ato4tZ5b9E1QzDlS
	K1rzTyKb341BwmeiO+LQ3yONfPV0dcQDUSdKJ4/9Aybinb6yA5zatey2lBubRg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: sashiko-bot@kernel.org,  Richard Weinberger <richard@nod.at>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Jacky Huang <ychuang3@nuvoton.com>,
  Shan-Chun Hung <schung@nuvoton.com>,  Hui-Ping Chen
 <hpchen0nvt@gmail.com>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage
 buffer for larger chips
In-Reply-To: <20261216091508.GK87716@kernel.org> (Lee Jones's message of "Wed,
	16 Dec 2026 09:15:08 +0000")
References: <20261210120417.2190495-1-lee@kernel.org>
	<20261210120417.2190495-11-lee@kernel.org>
	<sashiko-outbox-261033@kernel.org> <87pkv2fqeg.fsf@bootlin.com>
	<20261216091508.GK87716@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 10:53:26 +0100
Message-ID: <875wwtft61.fsf@bootlin.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3


>> >  *** DEADLOCK ***
>> >
>> > CPU0: ma35_nand_hwecc_init() -> devm_krealloc(..., GFP_KERNEL)
>> > CPU1: pageout() -> swap_writeout() -> ... -> mtd_queue_rq() ->
>> >       mtdswap_write_block() -> mtd_write() -> nand_get_device()
>> >
>> > This triggers a lockdep circular dependency warning, and can deadlock =
if
>> > reclaim writes to an already-registered sibling chip while another chip
>> > is being probed under memory pressure.
>> >
>> > Using GFP_NOIO for devm_krealloc() avoids entering reclaim I/O under
>> > nand->controller.lock.
>>=20
>> This deadlock can only happen during probe, after first chip has
>> registered and before second chip is registered (tight window) in cases
>> where that second chip would be bigger, with an mtdswap configuration
>> already set in this short time frame, under heavy memory pressure.
>>=20
>> Said otherwise: not practically reachable.
>>=20
>> One may want to clear that lockdep warning though, but I'll take the
>> patch nevertheless.
>
> Thank you Miqu=C3=A8l.

I actually faced the same issue in my Cadence fixes series. The locking
approach proposed by the LLMs (in my case as well) is the wrong one. The
good way to handle this situation is to mimic what other drivers do,
like the sunxi driver: register all the chips at once after they have
all been scanned. This way we no longer have any race with chips
starting to being used while controller-wide ressources (such as this
buffer) are being modified. No need for the controller lock for that.

If you don't mind, I implemented this approach both for the Cadence and
the Nuvoton drivers in my series, so I will drop patch 10/10 from this
series and apply the other approach instead. I believe it's a better
appproach which also prevents these (unreachable) lockdep warnings.

Thanks,
Miqu=C3=A8l
