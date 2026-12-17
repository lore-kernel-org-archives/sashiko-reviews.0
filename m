Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503717;
	b=sskZR82Xi5mSPn5u+pQ7fW0lgjf9Gt22iCDiqcTXlUw31qSK8CyF3G8P0f5gFDmKv3ft
	 lFT8bzTikpFWBXMNVrU2yGbBEjQEIpiFsSHFnw2kS5KBTywFt9QtyxoZyPS0MMylt1rPH
	 8CxwsQp3UbkmczqmEnh2n4kqDQuppRc5KyXpsh3USi/W7ZuBpXvDAubq+OiGIzlT5i7ny
	 UZhAr8FpLu1suw9PgUUgSENU1oeGhYDIzS+8tN1FF0lRq7B/nlloYoO5jWGjFBhltVkQE
	 pBSixdWTQdJqL0NIeRWzU1TPlh4ofHURo8UzDLaq9SOhJ83Zjq9IunXVCF7Q2dhtpdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503717;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=mCTUnlV75DUj4HN5cp0cMn3lckqvqnPR+wRLPUvIlZI=;
	b=CUZqYDCAnhlQvOP+qfOGmjWzoMEYmd4k2ezNwEsxIcWgbqK5petUOsBDKAQhfdiWOaiL
	 B1PrLtOdatzavCkWlgsJ6JzfwDLhzsQVyO/RsC9QN32SQ4vRZ+P+/gePaGV0vi4Bl2m6Q
	 uJ/LeYle36locXWLa3UMcyhtsDiZ9pApM2zpDkZzrZ0Kph+QarXIIeQuS4/Ji2X0T+Xnx
	 Gf2V16dPr8Bw5c3db7Sx24fD/LQPNd+qnauxLYXabgTYL7OGo+8SbzRCFTbJclhs21MrS
	 AAE3vIrj5G+KcFrfqwCIZ792EW93mkBglMAdETMqXafvqRfM/Gh0LyiJReRglhQY2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=N5+UmxO1;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65F1606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=N5+UmxO1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D60A0C072A0;
	Thu, 17 Dec 2026 10:35:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 48059604ED;
	Thu, 17 Dec 2026 10:35:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B68EB103C1F6A;
	Thu, 17 Dec 2026 11:35:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797503709; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mCTUnlV75DUj4HN5cp0cMn3lckqvqnPR+wRLPUvIlZI=;
	b=N5+UmxO1ebmsY93OK2JLem3ahj60od/1GLVJ7Oi6U2qp2ljldN4HDK3Dp6sFySxDUAOCV9
	98Z5RhOxSDN9PZTZHb2BDb/K0ls2uKzW9hO8FjrOuat3SdOf/FRYSiSh5/iutAU7MbD7iY
	1TDubeHijsSOml1IOucgCbQckqtyqzekbjQ2O1Z54/KnlLs2cZlxTJITMO9NA4k/T7vdBO
	Wp2S0mMRBVIOI6UkBljshGQ316JI1CBic8NaqvYZCT+iuVbhex99jyVoRjiCF9DCFeeUDT
	3S6asn3SW8pWyBcP+hWg6Q+5cDLDKbvQTUqPjQV3jxrReRHbCGvnceTXlKUbWA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Niravkumar L Rabara"
 <niravkumarlaxmidas.rabara@altera.com>,  "Piotr Sroka"
 <piotrs@cadence.com>,  "Jacky Huang" <ychuang3@nuvoton.com>,  "Shan-Chun
 Hung" <schung@nuvoton.com>,  "Hui-Ping Chen" <hpchen0nvt@gmail.com>,
  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Lee Jones" <lee@kernel.org>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v5 3/5] mtd: rawnand: cadence: Size the bounce buffer
 correctly
In-Reply-To: <sashiko-outbox-272728@kernel.org> (sashiko-bot@kernel.org's
	message of "Wed, 16 Dec 2026 10:17:31 +0000")
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
	<20261216-perso-upstreaming-rawnand-fixes-v5-3-bf3743f7ce32@bootlin.com>
	<sashiko-outbox-272728@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 11:35:03 +0100
Message-ID: <87pkv0fb54.fsf@bootlin.com>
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

On 16/12/2026 at 10:17:31 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mtd: rawnand: cadence: unzeroed kmalloc()/krealloc() bounce
>   buffer
> - [Low] mtd: rawnand: cadence: unchecked bounce buffer length in
>   cadence_nand_read_buf()
> --
>
> commit e8cfbcff992afee372c7e885acb90e3fa22668be
> Author: Miquel Raynal <miquel.raynal@bootlin.com>
>
> mtd: rawnand: cadence: Size the bounce buffer correctly
>
> This commit shrinks the initial bounce buffer in cadence_nand_init() from
> 16kiB to 2kiB + 64B, resizes it with krealloc() in cadence_nand_attach_ch=
ip()
> before BBT scanning, and drops the post-init kzalloc() reallocation.
>
>> diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mt=
d/nand/raw/cadence-nand-controller.c
>> index 346d4775f6ef5..49c500118819e 100644
>> --- a/drivers/mtd/nand/raw/cadence-nand-controller.c
>> +++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
>
> [ ... ]
>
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
>
> [Severity: Low]
> Can shrinking cdns_ctrl->buf here widen a heap buffer overflow in
> cadence_nand_read_buf()?
>
> cadence_nand_op_parser still allows DATA_IN and DATA_OUT sub-operations u=
p to
> MAX_DATA_SIZE (65532 bytes), and cadence_nand_read_buf() and
> cadence_nand_write_buf() never check sdma_size or len against
> cdns_ctrl->buf_size before DMAing into cdns_ctrl->buf and calling memcpy(=
).
>
> During nand_scan_ident(), before cadence_nand_attach_chip() grows the buf=
fer,
> nand_flash_detect_ext_param_page() reads ext_param_page_length * 16 bytes=
 via
> nand_change_read_column_op().  If direct slave DMA falls back to
> cdns_ctrl->buf for > 2112 bytes (previously > 16384), it overflows the bu=
ffer.
>
> Checking sdma_size <=3D cdns_ctrl->buf_size in the bounce-buffer fallback=
 paths
> (or capping the parser's max data length) would prevent this.

No, that's stupid and useless. Sashiko does not understand the concept
of param page which is by far lower than 2kiB in any device today.

> [ ... ]
>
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
>> -
>>  	return 0;
>
> [Severity: Medium]
> Does dropping kzalloc() here leave uninitialized slab memory in
> cdns_ctrl->buf that can be DMA'd to NAND flash?
>
> With kmalloc() in cadence_nand_init() and krealloc(..., GFP_KERNEL) in
> cadence_nand_attach_chip(), cdns_ctrl->buf is no longer zero-initialized.
> When cadence_nand_write_page_raw() has both buf and oob_required set, it
> skips memset() and DMAs the full writesize + oobsize buffer with ECC
> off.

This is also totally stupid since this buffer will be used over and over
again. Expecting the initial buffer to be zeroed, if there was a problem
with this, would only work a single time. But that's anyway truly
useless to do because the page helpers (users of this buffer) are
responsible of only syncing bytes that have been written in the buffer
by the controller or the ECC engine. Sashiko also misses the point that
ECC bytes will be produced and consumed by the ECC engine that is
pipelined on the fly, so it sometimes warns about those unwritten bytes,
which are not unwritten at all.

> Any trailing unused OOB bytes are then written to flash and trigger KMSAN
> DMA_TO_DEVICE checks.  Similarly, cadence_nand_write_buf() copies only len
> bytes into cdns_ctrl->buf before sending sdma_size bytes when sdma_size >=
 len,
> leaking uninitialized padding over DMA or PIO.
>
> Using kzalloc() in cadence_nand_init() and GFP_KERNEL | __GFP_ZERO in
> krealloc() would preserve the previous zero-initialization.

NACK for both comments. I will therefore apply these changes.

Thanks,
Miqu=C3=A8l
