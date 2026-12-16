Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417022;
	b=ztm8QxPsaX2bOBzUQDirruae6nSd3Aatpr6Pn90pZr9GOoVMyrK4uVkU2h3yK+vfKS4z
	 220vy2wbbczEleU3uQiVG8axk1KFhQzaMywSQfHFMiI+uWqOICOhACimC9ksOYL1zq43v
	 ie1kPKRo3JosZdWjv0eGOmyKTJbq81tRh5C1WSNO5bXxTLck3V6o4SxCsMD7nkbrS2AvW
	 iQojVmK8Du+EDUJml7bgg9wwjQCY6LzG6R6H9at6YRGq36hjz1HTwyf0hKHN2an61e0gw
	 zeTpWFORtVhgcJ/7qP6gOCZwqyamA+oXPJ/8T1hWS2IwshpkrUjmTb5z8RFyq1upubQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417022;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=k8M+/k/YuhwuwlGVIH/27B6ucz1jREXFbWDNmfX/EsI=;
	b=sE7YPxoKICqniVlDWgRZnM68/lOqDRMBLNiSPfS16iqpG7RDBBtKIC7RALVr0UldbhyJ
	 IDnIdJO9CztkgCssB+jRS8leIkA7i8Lzyx79NDW4YEgx9HgaPa1Au4SuhGew8GXK3QTeK
	 ib2u4wkhMwBUXATKZQY7IcbUvJZVAyPlU/gXo5aQkB2o9uddy+o/mDZxQbnDnOqcXGik+
	 IfhLWxEyWr7PNGCTWnGRhhaV45tVBJd0/bHARtRRWicptVDjbPVA5uqxsZRcDOzLLHb3b
	 fTurvWKzOEbafYD4+zdV2wOkdwJ1PviR+4snhFjRqZTGv7qKILZ94ChXOBI6OJFp97A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GtBk0XGg;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6643C606A322
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6643C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GtBk0XGg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0611A1A1ADD;
	Wed, 16 Dec 2026 10:30:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE7F660887;
	Wed, 16 Dec 2026 10:30:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 30141103C16ED;
	Wed, 16 Dec 2026 11:30:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417020; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=k8M+/k/YuhwuwlGVIH/27B6ucz1jREXFbWDNmfX/EsI=;
	b=GtBk0XGgGJblY9iiAgOHLCjVKP5zT6WYxUZYakXch1Us93MdUF8CSucsl6BCLdFBFID93B
	UcD0DIAhVRWWLBOR1Awq2NAQzfb3qz5tKFNWFeBJOtTQXERSlawLRMlN9/kGUzPyPAG96r
	Bldzv/Tv10KNMoRlPsythzT1yReb68QMmrPwJMeIt75r1DYkPeFwy3RRmMaqx0K5Su4BkU
	HqbFHXTpXW8Kkb913VH/zPJIqgTNulWcE/L8UrwFSNs9ruE320Wzh3Oexrri3b6IADdKvD
	sxiTHkEkxmqoHj60wD6VmRagu47AdYkLISTwCw2jTz18TQ50MQYQu/C9GuzDsQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Pratyush Yadav" <pratyush@kernel.org>,  "Michael Walle"
 <mwalle@kernel.org>,  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Steam Lin" <STLin2@winbond.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH 05/13] mtd: spi-nor: winbond: Add support for W25H12RV-M
In-Reply-To: <sashiko-outbox-263354@kernel.org> (sashiko-bot@kernel.org's
	message of "Fri, 11 Dec 2026 12:14:24 +0000")
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
	<20261211-winbond-upstreaming-spi-nor-w25h-v1-5-73aedf953359@bootlin.com>
	<sashiko-outbox-263354@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 11:30:15 +0100
Message-ID: <87ik0tecw8.fsf@bootlin.com>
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

On 11/12/2026 at 12:14:24 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mtd: spi-nor: winbond: missing w25q128_fixups for untested
>   W25H12RV-M
> --
>
> commit 2e367146de94f785529be391e084645f803048ac
> Author: Miquel Raynal <miquel.raynal@bootlin.com>
>
> mtd: spi-nor: winbond: Add support for W25H12RV-M
>
> This commit adds a flash_info entry for the Winbond W25H12RV-M (JEDEC ID
> 0xef 0x90 0x18) to winbond_nor_parts[], relying on SFDP for its geometry.
>
>> diff --git a/drivers/mtd/spi-nor/winbond.c b/drivers/mtd/spi-nor/winbond=
.c
>> index 324a1f9aa238e..6c217653a8064 100644
>> --- a/drivers/mtd/spi-nor/winbond.c
>> +++ b/drivers/mtd/spi-nor/winbond.c
>> @@ -552,6 +552,10 @@ static const struct flash_info winbond_nor_parts[] =
=3D {
>>  		/* W25H64RV-M */
>>  		.id =3D SNOR_ID(0xef, 0x90, 0x17),
>>  		.flags =3D SPI_NOR_QUAD_PP | SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_=
NOR_HAS_CMP,
>> +	}, {
>> +		/* W25H12RV-M */
>> +		.id =3D SNOR_ID(0xef, 0x90, 0x18),
>> +		.flags =3D SPI_NOR_QUAD_PP | SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_=
NOR_HAS_CMP,
>>  	}, {
>>  		/*
>>  		 * Catch all entry to make sure all chips solely relying
>
> [Severity: Medium]
> Does W25H12RV-M also need w25q128_fixups in winbond_fixups[]?

Normally no. W25H is a slightly different family than W25Q and should
have a correct SFDP table. Gathered information around these chips tell
me that W25HxxRV-M chips are closer to the W25HxxRV-Q family (which
exposes correct SFDP information) than the W25QxxRV family.

Thanks,
Miqu=C3=A8l
