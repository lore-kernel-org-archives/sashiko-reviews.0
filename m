Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439313;
	b=KHCa2dsZmeGOClzIvED8hlFz0BEQJN1v2rbq6+BHcCiWqG9Dww2snIMUNUOMO1YnaAtQ
	 BNPMZltT9Z4GnJVpvtRKyJYRKNvX+byELbYv92GtgEW5deKlpXZy6olCcZJYhjqut4pUm
	 pPV2CuIpNJIcWU18hwXo0ED2PFo39/ls5ii+J/zHcQ+J3hrwP7mH3b/Q9avnHJ1epevOX
	 4i/ioptkxI2QNh3XpiivSjUyEkiombCCTL2Pxr2ircGZyCzvXOfNzjLiLxBxsMnuUBlSw
	 tgU62N5iAWYipcFL4UeAaJjjd1CdbpDur6a7b3TpUm5sen55FVSklPZBQOHr/ArOBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439313;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=li025e/CRsq21EXe73bL11gSzoOI8IK2T+jTdYLjF3M=;
	b=azMkyQyNTGsYq/SPh99G/QqoaGat655NWCnOWVSXm4Hxl4V9vER9NFVLmWdeRWBqPrKX
	 njsMVXBxeUdVVuvOuEzpdLE52Y/YMEA1vtVVNhLvPo6o1rz8kn/5i+HZ2MNVDe5agQQ/L
	 mdDFcYldO7XfC5Vl+7YsOMnqqZVDtPwC4evvCQRRjxqo8pS9BPCBGHjNrs3JyJYrf4RQF
	 wCOMKe36JZoZnhm2d7KKCQmsC8MHY0E3gAPoQkdM719PHYOTOvhTuLDyzOFj9Y+dsLOee
	 zOWi4DK4iwJ8ySzh/aWMf/e9aPtwbs3psHoLBiIv0Dn/cgfgV6I50nvzlSRa9tna8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EX3oteu;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60821606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 16:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60821606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EX3oteu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 087F04E419EA;
	Wed, 16 Dec 2026 16:41:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CAC3060887;
	Wed, 16 Dec 2026 16:41:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A0E56103C1D74;
	Wed, 16 Dec 2026 17:41:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797439310; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=li025e/CRsq21EXe73bL11gSzoOI8IK2T+jTdYLjF3M=;
	b=1EX3oteuVCqXR7ohWovdR1FBRPTb4oy9yQfd4ZuvQV8As2V/fUthVYrCJZi0ghAlCNPjmc
	6nC/agvKc7n0ck7qF6Le1EYMK9/uQVYJvVVNfWbvyVDgEPsDp8LGbnIZ/MHpIXNDRt8m7c
	PxrV0OhV+r8YyCTYHZVKbdUCvA2p37dKhkumxqesNqc3cfQECwb313Q9BB2iLp4G+hrNgN
	8qQAjn2Vxrab1N6u3sbANYWwbN/u9zaFTgbZQ6/02ilUG3hXNlfXExBvD8FYNLn9WwyJLI
	TENHATBUsQTNwoUot17E3evQuNrw/S68pVqBjcWHxe1pOaLX8MRg9VT0g2TSaQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Pratyush Yadav" <pratyush@kernel.org>,  "Michael Walle"
 <mwalle@kernel.org>,  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Steam Lin" <STLin2@winbond.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v2 05/13] mtd: spi-nor: winbond: Add support for W25H12RV-M
In-Reply-To: <sashiko-outbox-272831@kernel.org> (sashiko-bot@kernel.org's
	message of "Wed, 16 Dec 2026 11:02:50 +0000")
References: <20261216-winbond-upstreaming-spi-nor-w25h-v2-0-3be65906a0e1@bootlin.com>
	<20261216-winbond-upstreaming-spi-nor-w25h-v2-5-3be65906a0e1@bootlin.com>
	<sashiko-outbox-272831@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 17:41:46 +0100
Message-ID: <87h5gd6uut.fsf@bootlin.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 16/12/2026 at 11:02:50 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mtd: spi-nor: winbond: missing w25q128_fixups for
> W25H12RV-M

No, already answered.

> - [Medium] mtd: spi-nor: winbond: missing SPI_NOR_QUAD_PP flag for
>   W25H12RV-M

Fine like that.

I don't plan a v3.
