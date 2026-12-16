Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412650;
	b=FvwObobw9BciSkHfkffGuz9Gj1/FxRiyJAd3BPKRMIf0Co+jzNoP/RcYLXN+gZJTdk7Y
	 DmGGwRm6e8IwdzkCzHYRksafQXK5mqeovV/mdfSiv9Uks14QIHUuHPiMi+tErLgm/aVCU
	 5o81Lyv5RnjmNISgfNga4YtdSbngL0iLxXyrcVrLhVtujYJdYRfmp+HksLhpVxC12dsTe
	 cEQ3BxGd5au26LC5SDdGcsahpfU8QND0SLYboiG/zfm8d61eFALucnvgZ8i2nuy9Vz0oP
	 HZtVgTkk9TM1L/+NVsVBFMpNyxSG0eGH4EgbIXJ3wiWoPwGIVMqkRxzqyATh+EWUbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412650;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Ee0VoMY3T3T+nryh0427Ngd8Yzon8mdgNCueDajBQ6s=;
	b=SHGR0VpAvv2LwrYvsOVE3Y9ji8DLSvdehb0xKa1GTOpix4+8ANqi7SsvLyS4UY+Rjp+H
	 G5RrtwPP26eZrSPy81suWYEaYZ+DtuIKeRaUp7gMY6lbb88CLfu113j6eGQUVTsVFotLq
	 tXV1msumcy13j/37n2AzLiGY2WAdPF0/yVhltFfIvfiIADOo305zLYJ3pOEvLysSEStxV
	 tbXvHbpN7ENpR0nFdZn+l5ky19VOLiTPuu2XGOOXJUNnsvXiCisCbQEbCOXs1YyQSjJAR
	 Lt1FIRy/v5jgRWPLfZ2wFBHssLJKB6UmuQXbWnYjbFzhGq7XpnNC02NHOtkqYetuUoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jThKCuAs;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15840606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15840606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jThKCuAs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 43A191A1AD3;
	Wed, 16 Dec 2026 09:17:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1049860887;
	Wed, 16 Dec 2026 09:17:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 457E0103C1ED1;
	Wed, 16 Dec 2026 10:17:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797412647; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ee0VoMY3T3T+nryh0427Ngd8Yzon8mdgNCueDajBQ6s=;
	b=jThKCuAsgK8L2T0LUeKcEjUs220QZdd+A9IZP5XhiJAvCyVy6/+J2XKrhkeezI7MrHFOrb
	Mkw+b+zcY2uEoQX953cTtI4Ruo825MJ/8e3uY7l3fD0NoFqtjodYrQuURO6WcXyVBvxGrk
	hPqIpDiRaBbq8kJhHhukG7lX49YDec3JrFB4JjA1KXuZGwZO6RQD1dG44ytFJbYBPz/nVU
	L/4LtcaSEDFd17SD4VSr0i7+KlJiIZKcJkQloRX/iB3Jo72ndbqH9eOGeQLSyqu2NoMmXj
	sPK52RpDiToNi+w4+HSSTDE7ewiItOivDwrPPg4NCI+cKdcjDwRIGOb1niy7qg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Niravkumar L Rabara"
 <niravkumarlaxmidas.rabara@altera.com>,  "Piotr Sroka"
 <piotrs@cadence.com>,  sashiko-reviews@lists.linux.dev,  "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v4 3/4] mtd: rawnand: cadence: Size the bounce buffer
 correctly
In-Reply-To: <sashiko-outbox-260957@kernel.org> (sashiko-bot@kernel.org's
	message of "Thu, 10 Dec 2026 11:55:45 +0000")
References: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
	<20261210-perso-upstreaming-rawnand-fixes-v4-3-242fb5974d29@bootlin.com>
	<sashiko-outbox-260957@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 10:17:22 +0100
Message-ID: <87ecbhfuu5.fsf@bootlin.com>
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

On 10/12/2026 at 11:55:45 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mtd: cadence: unzeroed bounce buffer from kmalloc() and
>   krealloc()
> --
>
> commit 686f327e0aa0852d6da6601e7d733f0a012b4498
> Author: Miquel Raynal <miquel.raynal@bootlin.com>
>
> mtd: rawnand: cadence: Size the bounce buffer correctly
>
> This commit reduces the initial bounce buffer allocation in
> cadence_nand_init() from 16kiB to 2kiB + 64B and resizes it via krealloc()
> in cadence_nand_attach_chip() before BBT scanning, removing the post-init
> kzalloc() reallocation.
>
>> diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mt=
d/nand/raw/cadence-nand-controller.c
>> index 346d4775f6ef5..49c500118819e 100644
>> --- a/drivers/mtd/nand/raw/cadence-nand-controller.c
>> +++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
>> @@ -2973,8 +2973,17 @@ static int cadence_nand_attach_chip(struct nand_c=
hip *chip)
>>  	chip->ecc.read_oob_raw =3D cadence_nand_read_oob_raw;
>>  	chip->ecc.write_oob_raw =3D cadence_nand_write_oob_raw;
>>=20=20
>> -	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size)
>> +	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size) {
>> +		u8 *buf;
>> +
>> +		buf =3D krealloc(cdns_ctrl->buf, mtd->writesize + mtd->oobsize,
>> +			       GFP_KERNEL);
>> +		if (!buf)
>> +			return -ENOMEM;
>> +
>> +		cdns_ctrl->buf =3D buf;
>>  		cdns_ctrl->buf_size =3D mtd->writesize + mtd->oobsize;
>> +	}
>>=20=20
>>  	/* Is 32-bit DMA supported? */
>>  	ret =3D dma_set_mask(cdns_ctrl->dev, DMA_BIT_MASK(32));
>> @@ -3139,7 +3148,12 @@ static int cadence_nand_init(struct cdns_nand_ctr=
l *cdns_ctrl)
>>  	if (!cdns_ctrl->cdma_desc)
>>  		return -ENOMEM;
>>=20=20
>> -	cdns_ctrl->buf_size =3D SZ_16K;
>> +	/*
>> +	 * Allocate a scratch buffer for the identification phase which already
>> +	 * covers the typical case of a 2kiB pages chip. This buffer can (only)
>> +	 * grow when chips with a bigger geometry are attached.
>> +	 */
>> +	cdns_ctrl->buf_size =3D SZ_2K + SZ_64;
>>  	cdns_ctrl->buf =3D kmalloc(cdns_ctrl->buf_size, GFP_KERNEL);
>>  	if (!cdns_ctrl->buf) {
>>  		ret =3D -ENOMEM;
>> @@ -3197,13 +3211,6 @@ static int cadence_nand_init(struct cdns_nand_ctr=
l *cdns_ctrl)
>>  		goto unmap_dma_resource;
>>  	}
>>=20=20
>> -	kfree(cdns_ctrl->buf);
>> -	cdns_ctrl->buf =3D kzalloc(cdns_ctrl->buf_size, GFP_KERNEL);
>> -	if (!cdns_ctrl->buf) {
>> -		ret =3D -ENOMEM;
>> -		goto unmap_dma_resource;
>> -	}
>
> [Severity: Medium]
> Does removing this kzalloc() leave uninitialized kernel memory in
> cdns_ctrl->buf?
>
> With cadence_nand_init() using kmalloc() and cadence_nand_attach_chip()
> growing the buffer with krealloc(..., GFP_KERNEL), bytes that are never
> overwritten remain uninitialized.
>
> On a raw page+OOB write in cadence_nand_write_page_raw(), memset() is
> skipped when both buf and oob_required are set.  Since trailing OOB bytes
> past writesize + ecc_size + avail_oob_size + bbm_len are never populated,
> cadence_nand_cdma_transfer() DMAs uninitialized slab bytes to NAND flash.
>
> Switching the initial allocation to kzalloc() and passing
> GFP_KERNEL | __GFP_ZERO to krealloc() would preserve zero-initialization.

This is hallucinated.

First of all, if there was a problem with uninitialized bytes, we would
face it at runtime every now and then, zeroing at probe time would only
cover a single case.

But more importantly, the bytes that are not covered are not covered
because they are ECC bytes, and those are written by the ECC engine and
not by the NAND controller. Bytes beyond the writesize+oobsize boundary
do not matter anyway since the callbacks are page oriented.

This analysis is therefore incorrect and I will ignore it. There may be
issues in the callbacks, but if there are, they are completely
orthogonal to those fixes and are not even uncovered by these fixes.

Thanks,
Miqu=C3=A8l
