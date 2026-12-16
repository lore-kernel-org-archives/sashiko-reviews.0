Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415932;
	b=VoTNe42sSYccdz7H51IIU/hVydwFtFz59/EM4X8/ymW23aDWu3IC9TiZCodxBngZO5P5
	 JZvwtPBsQA4cYwA95ELUprtziUJOzk/6xSU1G3SlL6HtZDse3uUTAtwJu81g1ZYCxz31k
	 mnsuH5DKNlhSS7frSqRlE9alK7cdDwbz+QjfL54xpJqszyEUWSqA2p3IYUC6BkwEyJqzD
	 EEDWl8RoD/ovtqVKgUrd8qbmHAAlMWhYvK0gqceAbN2/nCBf0MTuhUICdyJrA+Jy27zx8
	 ZMqDjXHMvnYD4TvO0WkqbMJ39lUrWuFj1A4i8G8R+hquVaURPh/sfWzufoaeriBDX/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415932;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=JgIzK2L64jtcCeeSLBeC+CxZ422nKStl+ZyR0Sr5aFw=;
	b=vatRmmaoUEDjk7mCjDgap+I9mUF5mA/nAxeRs7SB50SWxGZrpbnlOoWhQX/u9KW58ck8
	 jLcISvibDxgAxP1bfaorA1c7e9yv/sev/J6qQtZ8wE+/dCMyAkq4XtL36gT6abytJaQjI
	 g0MBQm7W1dsYmlUiMG2cjkSuyILJfFSDE+pEJEerfXZ62LTJA6246BR1h0XPc31qVYvNb
	 431KKjcCcjNqlg4aSW0JnKoie4tVzNc7mMCrA5zoLasegrmwWb0CW+cvP016dEW3jf7ZW
	 UTEzxqgFylcwoekg690KA85yCt8TV9qJMQd9w03u08Y0nYhMxjUbhSDk7pSy5Uwt1Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q+zTpx85;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C1F606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q+zTpx85
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 934B81A1ADD;
	Wed, 16 Dec 2026 10:12:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 55D4B60887;
	Wed, 16 Dec 2026 10:12:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2436F103C1EE3;
	Wed, 16 Dec 2026 11:12:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415927; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=JgIzK2L64jtcCeeSLBeC+CxZ422nKStl+ZyR0Sr5aFw=;
	b=q+zTpx854LcVeKN0qo0qZSNjnexR6M8w2gjXnjV3RYjVDXpX2USg5Q9QlzPLxI/2SdMwFZ
	qvr4QSz76IwXJfmJe1GK7IgJN5wNIXIxagAg4JXt34RYKXZuLDKLLoKRlPhEgKZQCrT5A4
	2pFHuOJbBYmH76/XZL8TvDUmJmS7y6sw1RqzWapqyI/4vkus3rana8CRVWVfv0Mf8wn/KH
	MJR90VCssK22GYimQq07hgSd5fCciGNWNBigyWHuiW4PbwjrKItZKlZiP9zJCNquUYvPg9
	CNBiTEFylSOHwak//1/zORZR/L1cqg7AJ1mQYMEVt9tx+JeUgz5RXd2TJmgLdg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Pratyush Yadav" <pratyush@kernel.org>,  "Michael Walle"
 <mwalle@kernel.org>,  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Steam Lin" <STLin2@winbond.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH 02/13] mtd: spi-nor: winbond: Add support for W25H64RV-Q
In-Reply-To: <sashiko-outbox-263357@kernel.org> (sashiko-bot@kernel.org's
	message of "Fri, 11 Dec 2026 12:16:51 +0000")
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
	<20261211-winbond-upstreaming-spi-nor-w25h-v1-2-73aedf953359@bootlin.com>
	<sashiko-outbox-263357@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 11:12:03 +0100
Message-ID: <87wlp9edqk.fsf@bootlin.com>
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

On 11/12/2026 at 12:16:51 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mtd: spi-nor: winbond: Spansion s25fl064k shadows W25H64RV-Q
>   JEDEC ID

Yes I know, that is what I said in the commit log. I have no solution
for that yet, it is kind of orthogonal. This part already exists in the
Winbond driver anyway, this is not a blocker.
