Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506400;
	b=klx6OYBAPcAwVQ09wGYMEHB82Y6CRCJ8c9TvqNYMVZq+1Lj9MzeiURgcxyt98Up2JaEK
	 lm/HbW1UE9axOmLiePDmrxq7+UgBTjZzLxTyRGyhPaWInGEiEfC8/qxxEaYh9FKlQk+60
	 iCnaU9Wnar03u83TOpe68iX2KIKqwRtIIrgmOLvrz9ikDRxA2b4Zzb7oyJD/nQdG/51/j
	 HZoIrafgO2eLo2LSwYg0sNQsFc6gyhFbS49RFOu2M/+oyxHhBsI8MWMrZI52OfnkGVLx4
	 KFaUu20YNL7CR/lJThs/HclR0ldqfmolWwACpqOryhTkHX8mjbO9tGg351US6HM7RGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506400;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=WezI6gyge2oHvXVx+EQOqssvSqGUa4Y7mWv0zMUiKqc=;
	b=R4x+QtDC66ou6NdVzXrAqwiGFKhI94ps4Fgzkt4BsE+YefDBk0FeNCq9XF02E0GUDwD9
	 jdbhEBYLGjEfc8pDkl4/+xfUmjiKfcZKI+MpXBRf6Ovqo7XTs8IlOUQSeifg8SUckHaHK
	 Ws2xvX33HyzG/gzxd3bRjkKjalE0OoYzNnNsCYIA31uQxSwj83kJLG9KhglJl3lu156+a
	 ortA/07gRDF3Tli9olsQJ4CHK9LtOMydhwruVO0zZtRfE33NKwoU5WTYXJ6xmUrI3ngya
	 TbG0G+r/WLpVT0oQQuWQ5X0yXslUpS1qHIUZJHaznm8au6103H64lk/89jFyEss02qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="LVHZ2ll/";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206EF606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 11:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LVHZ2ll/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5ADF34E41764;
	Thu, 17 Dec 2026 11:19:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 22BA3604ED;
	Thu, 17 Dec 2026 11:19:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4528B103C1F9F;
	Thu, 17 Dec 2026 12:19:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506397; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=WezI6gyge2oHvXVx+EQOqssvSqGUa4Y7mWv0zMUiKqc=;
	b=LVHZ2ll/WIDkute83rlw3HnyMq/HwSrefUH1/lpqlPAaXDL9Ozbt5zevbtvHR1QTCPcfcn
	lPk1XkJG4DEjaet15pFv60RO8uks+npjg0hU4QQV5p9XOw9faGEDCA+C6epiLz74wNPTAd
	2XJPjWs64UoMv8iE50qOWlRdWDzvH0/fl9q5jAFlWHtiajlz9ABesjCITajGom/Gqa2aL7
	kphYEGij6j4z0vHojcSa70CWdrGIKYep3HoStJOjQpCV6rsNWZeG2MuPAxww5mAmyVq2uf
	Uly2vEQcco8hyn6tNgqEar+To04m0vR2fSVBdgEJBRvQwRFRgRpDH6C7Uh3/Ww==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Niravkumar L Rabara"
 <niravkumarlaxmidas.rabara@altera.com>,  "Piotr Sroka"
 <piotrs@cadence.com>,  "Jacky Huang" <ychuang3@nuvoton.com>,  "Shan-Chun
 Hung" <schung@nuvoton.com>,  "Hui-Ping Chen" <hpchen0nvt@gmail.com>,
  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Lee Jones" <lee@kernel.org>,
  linux-mtd@lists.infradead.org,  "kernel test robot" <lkp@intel.com>,
  "Dan Carpenter" <error27@gmail.com>
Subject: Re: [PATCH v5 1/5] mtd: rawnand: cadence: Fix DMA device
 dereference when DMA is disabled
In-Reply-To: <sashiko-outbox-272712@kernel.org> (sashiko-bot@kernel.org's
	message of "Wed, 16 Dec 2026 10:10:12 +0000")
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
	<20261216-perso-upstreaming-rawnand-fixes-v5-1-bf3743f7ce32@bootlin.com>
	<sashiko-outbox-272712@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:19:51 +0100
Message-ID: <87qzfgdui0.fsf@bootlin.com>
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

On 16/12/2026 at 10:10:12 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mtd: rawnand: cadence: Fixes tag cites 5c56bf214af8 instead of
>   d76d22b5096c

Fixed while applying.
