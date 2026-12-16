Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437760;
	b=GEiOHEXb1JjuWf9sh5EydpbYWFBA7skA1jOBC7ipobYZCUIG7kCEb/Apz5BP0IoiSmnG
	 6DwTuWm1DY2DPRNz0dAsgEYX4GcdWKzBl7PCnRuKGhqouL528c+6HNC1muohpk76zqKVk
	 24bbof9kxPJpmS1nbN/Co3abtdnhO4877kYOvYiHOybhTEwl5OIcddjeiW3pFBQsGkec9
	 QuXAVyuqtEh/1awiqlK++kJ15IYk+h4odkRY2Yj4V/VzAc4IxCwD7sHAWFDUh2DeQRtrz
	 A28tHUlLDMBEVqbnnunDPql46/uq+O1Aizknqy8zCsOifJVkSaQlMOO09S+aOz0oYkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437760;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=sLsy8WPdEgQpEscLgQqRJgqf2muf4RreTo0xJ3zRKhQ=;
	b=rm5F4fKhi2FDqbcprQg43PpXoXE872+1NUGr9gYvYllhFt451J4OtqqBNHLsWyml3Byp
	 5FO/DEIobDYX+/yWIoS3/T8rthP16EZMJM0juq4Uh1iQ05QH321VwrFSApuPMty8C2I/k
	 CTXyxGSMCfo1ikVySrm4Rx7QIaiW9hfxWdzMJ3F0A9RZQOmOfUpZlLZQTMtX6rYAYTMFy
	 hmXmCZTmlWnTbmpy4+GVxOk5sdL1MG62lkQ1YS5ovF4CIhgYVGHX77yU7fzLXjBXTX9r0
	 Lxg36CRrdIV0+V0z0eFhhkmVqShRYj5LzVb7clLSLKrrNgQuEk8CWLob4HQEi5AmsIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vCP1e6tS;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110A5606A327
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 16:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vCP1e6tS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9DB921A1AE1;
	Wed, 16 Dec 2026 16:15:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6B0AA60887;
	Wed, 16 Dec 2026 16:15:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE751103C1F82;
	Wed, 16 Dec 2026 17:15:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797437757; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=sLsy8WPdEgQpEscLgQqRJgqf2muf4RreTo0xJ3zRKhQ=;
	b=vCP1e6tS8pMvFsHLmgNoTNy3sALRWouG+0C3DhOgAQzAA74TLBd9X0lcG4jzUX/R90+eMz
	Uwm2VCdTbVYiHYXaDRQpKTCbPpVtrQIpfM4m3d1yGUoqTTP/VOO9pE2AsoqKgO/8PTINre
	FgX+FV8SfTmLUifWA8bF6yIPCZcFe+ULDGPaiWspc5Ek+JEbRRJpwEvcxBOg/Q5Lq/9Y6T
	5WPHz3lMGVT/iZEg2MV1WVfm6ggBTJUO9FBWZLmiogd4FMK4yEyPxXfkUlMLALeHlnuOiw
	SpgqWdbzjkr6PmxFJavsJGKzP4drS1iJsH2AZ9OfXlHskvAC1dwfsuyYgpbJPQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: sashiko-reviews@lists.linux.dev,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Kees Cook <kees@kernel.org>,
  Tony Luck <tony.luck@intel.com>,  "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,  WeiXiong Liao <gmpy.liaowx@gmail.com>,
  linux-mtd@lists.infradead.org
Subject: Re: mtd: mtdpstore: dumps corrupted or lost when zones are reused
In-Reply-To: <20261216153730.323489-2-aambrozewicz@nvidia.com> (Adrian
	Ambrozewicz's message of "Wed, 16 Dec 2026 16:37:31 +0100")
References: <20261216131424.3587061-2-aambrozewicz@nvidia.com>
	<sashiko-outbox-273072@kernel.org>
	<20261216142836.712601-2-aambrozewicz@nvidia.com>
	<87zeu58e3o.fsf@bootlin.com>
	<20261216153730.323489-2-aambrozewicz@nvidia.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 17:15:53 +0100
Message-ID: <87sdzx6w1y.fsf@bootlin.com>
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

On 16/12/2026 at 16:37:31 +01, Adrian Ambrozewicz <aambrozewicz@nvidia.com>=
 wrote:

> Hi Miqu=C3=A8l,
>
> On Wed, Dec 16, 2026 at 04:00:43PM +0100, Miquel Raynal wrote:
>> Thanks for the bug report, maybe someone will pick this up, but since
>> this has already been through a number of cycles on your side, why not
>> submitting a proper series? I don't mind if not all issues are resolved,
>> but the ones that you can fix are welcome.
>
> Thank you, that is kind of you, and a partial series makes it much
> easier for me. I plan to turn the fixes I can test into a proper
> series, and the cover letter will list the issues it leaves open.
>
> Please expect a few weeks of silence first, though. The holiday break
> is close and other priorities come first until then, so I expect to
> get back to this in January.

Yes, no problem.

Cheers,
Miqu=C3=A8l
