Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725723;
	b=cntutNWfSPhrf43g4bxXRcV0BpYLN8bkz19JUdmnLnrUhjJAqIcQSvQl51xkSywchOlA
	 5qoNxLg71hLaKmMAPpOxVyw5cJgZxaqgyx+6C2vw2maNbMxemESH3B28CkfRk4+wLTiH8
	 GRhafphcVkG4kUsFYk7/+RHZoNlHdZCy8PJ1D2wEhzIYUviCxrGSHXcqOBsZs9Xfbwkkn
	 VcjxRq0Pa0rF+u5NmMxVJIlUviV9m8jL9oWz2dCNeQNrXPvBBBjHyTRsrHu6Zsh77vHkV
	 Q4tEkGCecXoUh2/6dv1WuNE+4dG2Ok1F/lPFWiexaQKpi/RZK4NAvWna3bfbmYXUONg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725723;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=OdrcCB8S2zFoHbPuvHHcgXtwP3VcfVOxRqjxm8wMSbk=;
	b=aKh2rxOS9c7uu+SvYSVyuGGJysqQtWxsKVlZVsFtf1ajM8Cw7siFJikloG4OVSAnS47h
	 y0dAhW28vMBMOLXjc4txP5Vnb8Z9q7gn8GGGcqD8iRo6EnLSRrXlpl0rgS8b7Tb/CRKM+
	 yaWVTimLDR3h9wWNHAGwqmXidX/BRP5WXuWhclopGAQUSXPLzOfBFJmGs8xVIKoD6ZJxo
	 2R8oR1JLwl2rGpCYiH/1wZOYjWAcGWXlOx/foheuVoygHCYh+LBceW9gb2rZeC8zS6GHt
	 PE7TzwjXrozGNlK+342rCTgJr0llgyqSDkpBfydOKdDCFjF+DhA7zniO9uRd+9r0xfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="yB/QCS6X";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF73606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 10:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yB/QCS6X
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7CEB0C08C92
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 10:28:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E11E860259;
	Tue,  8 Dec 2026 10:28:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9445A11EA0C52;
	Tue, 08 Dec 2026 11:28:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725720; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OdrcCB8S2zFoHbPuvHHcgXtwP3VcfVOxRqjxm8wMSbk=;
	b=yB/QCS6XXaP7sCYZijK1X3IOma3qz7NxdTRFIU7q6b1Ioa1c/nCUM7XFABr7Pm/RJXAw71
	F0xMvujEARWPhEmWzOiJz0qpK7Rl2EF9QvRPx3DqhaqsbbDZdnvwIbyTreoKsBX4FULoDJ
	qocsF2svRaO+XJvTJAZgKlriuA+GWiiI1HINiD0hXHo1cObm60Bu0qg/xvFSi1is0gBWSE
	bpYPilyJcel3bfcQ9nCp0W9O9aV7XWU7EhazDhlzKn4DHum6/t0x+xTfTPvHGCTx2VvSbW
	lz/Z7YMKCqim2zb33mExghQZRQb4j0uSNy8n/FcBmNhjLaWJngXc01mRQDHPJg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Lee Jones" <lee@kernel.org>,  "Richard Weinberger" <richard@nod.at>,
  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Vipin Kumar"
 <vipin.kumar@st.com>,  "Viresh Kumar" <vireshk@kernel.org>,  "Artem
 Bityutskiy" <artem.bityutskiy@linux.intel.com>,  "David Woodhouse"
 <David.Woodhouse@intel.com>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 09/10] mtd: rawnand: fsmc: Reinitialise completion and
 sync DMA on timeout
In-Reply-To: <sashiko-outbox-254403@kernel.org> (sashiko-bot@kernel.org's
	message of "Mon, 07 Dec 2026 15:54:05 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-10-lee@kernel.org>
	<sashiko-outbox-254403@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:28:36 +0100
Message-ID: <87y0a06p7v.fsf@bootlin.com>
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

On 07/12/2026 at 15:54:05 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mtd: rawnand: fsmc: patched dma_xfer() path is unreachable dead
>   code
> --
>
> commit f2090929e637a46dfe78fafc1c83d9b7462a261b
> Author: Lee Jones <lee@kernel.org>
>
> mtd: rawnand: fsmc: Reinitialise completion and sync DMA on timeout
>
> This commit reinitialises host->dma_access_complete before preparing each
> DMA transfer in dma_xfer() and replaces dmaengine_terminate_all() with
> dmaengine_terminate_sync() on timeout.
>
>> diff --git a/drivers/mtd/nand/raw/fsmc_nand.c b/drivers/mtd/nand/raw/fsm=
c_nand.c
>> index 31db23593ff2a..4d58ed7ad809e 100644
>> --- a/drivers/mtd/nand/raw/fsmc_nand.c
>> +++ b/drivers/mtd/nand/raw/fsmc_nand.c
>> @@ -514,6 +514,8 @@ static int dma_xfer(struct fsmc_nand_data *host, voi=
d *buffer, int len,
>>  		dma_dst =3D dma_addr;
>>  	}
>>=20=20
>> +	reinit_completion(&host->dma_access_complete);
>> +
>>  	tx =3D dmaengine_prep_dma_memcpy(chan, dma_dst, dma_src, len, flags);
>>  	if (!tx) {
>>  		dev_err(host->dev, "device_prep_dma_memcpy error\n");
>> @@ -537,7 +539,7 @@ static int dma_xfer(struct fsmc_nand_data *host, voi=
d *buffer, int len,
>>  	wait_for_completion_timeout(&host->dma_access_complete,
>>  				    msecs_to_jiffies(3000));
>>  	if (time_left =3D=3D 0) {
>> -		dmaengine_terminate_all(chan);
>> +		dmaengine_terminate_sync(chan);
>>  		dev_err(host->dev, "wait_for_completion_timeout\n");
>>  		ret =3D -ETIMEDOUT;
>>  		goto unmap_dma;
>
> [Severity: Low]
> Can dma_xfer() ever be reached at runtime?
>
> fsmc_nand_probe() zero-initializes host with devm_kzalloc_obj(), leaving
> host->mode at 0.  Nothing in drivers/mtd/nand/raw/fsmc_nand.c assigns
> host->mode since commit a1b1e1d5bdfe ("mtd: nand: fsmc: finally remove
> fsmc_nand_platform_data").
>
> Because USE_DMA_ACCESS is 1, every host->mode =3D=3D USE_DMA_ACCESS check=
 in
> fsmc_nand_probe() and fsmc_exec_op() is always false.  DMA channels are
> never requested and dma_xfer() is unreachable dead code.
>
> Since this timeout cannot happen at runtime, Cc: stable@vger.kernel.org
> seems unwarranted.  Unless DMA support is going to be wired up and tested,
> removing the dead DMA path would be cleaner than patching it.

The conclusion of this report is weird. If it's dead code, then it
should be removed. So please feel free to remove what is "dead code"
there instead.

Thanks,
Miqu=C3=A8l
