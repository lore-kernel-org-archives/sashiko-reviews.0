Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433972;
	b=ffN5iKmSaVSjSZMjngCTQsScxs1XZSryrOkmnVzxgTyK3xPkbnZKRrwIoWW5Wdz48I07
	 wikSZXI4hN5LzF3uvK1Tl3X4BreYUsJSwxFM8GzbnbIkBXo5rGE6S7eXcp+maIfYOGRKU
	 sp251O6ARMoS/CufydCLXCW6SNhvm2gYNxinW1jV434MRnKK+ROb3HwrJjGk0WwK83mN4
	 aWvtRQXTbsUXABDdua31zz8suaZJ/de3tBmcLn91cOdxIHBGiW1ai0wY3le+FU3VPLy6h
	 Pyiemi1ZH4VeF4L3pcydl9gjyGVr7slXZ4fXZrw+flI4zS9jyd0fQvBAmF5d+TeqDJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433972;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=sr5VoVahtM1SyQ8Bs2S8mRIldXHShNUT0dInKO84lf8=;
	b=v2Ptjz1Ncxd/P2xTUvv99f4CCWv7TR/8prDOTo1jR5yu8m857HwUTIY2RkiijRpzitHf
	 y1esK9wh4FrtdYLK1ZJmR931oGFVmqK1PsZnAgq2Ny/9bQ3AIXU4yXCwBduAnzNPkHb3B
	 bN7oBgmIcpN8EHSjM+8FXL/VfGcx/2tU8kH0tCWXsT/bPmHymdGqFr2cD6WXpPs4capoE
	 xLl43HcDgvPVBXJj43ZjBSbJDLLRK2/WHQLBANod+GECTLBdkzQg2LVDF8KhQryAcPYdw
	 NqKipTOO7uUX3OCayc0O3WONdqhJ8uNBQE70Jkp56bfEilVBlNLhGYMXfwIQSykAKqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qpIyIPg6;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017F2606A321
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 15:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017F2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qpIyIPg6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4F8E5C07290;
	Wed, 16 Dec 2026 15:13:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2A8D860887;
	Wed, 16 Dec 2026 15:12:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3FBD9103C1F56;
	Wed, 16 Dec 2026 16:12:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797433965; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=sr5VoVahtM1SyQ8Bs2S8mRIldXHShNUT0dInKO84lf8=;
	b=qpIyIPg6uJGVhCg6fOtwUxDR5x8hHySWpy7CQY/3hct2UD15rISCB64BVkH52YGjJwt8r7
	e+CuBmBkacVuJie6qIQBIxawq5lVeMaKBjQ9/nArtMop8/2L0FLFiFsW8hEVRAn37vhf0+
	+oPQFhKVAC4PAv4At3sJGVYziBtzgU1DmZ5BbddNE/Bm6b3nOyLPr72qhO7AJE1Ki6hD59
	f2Sz7bjTTmGcupT+qdJ8x/TOcS3R3pjpSb0xl+PsKgzVY8DbDXZBIbJ3yLon0nZ9oZ6pcI
	Wa1qoKRzRXIdSJyBBCRNf1eUbYBme+Ldn4wZoc/A0/X38QU6YnCEN1P2tJaI+Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Teng Wu" <gigadevice2025@gmail.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,
  sashiko-reviews@lists.linux.dev,  linux-mtd@lists.infradead.org,  "Tudor
 Ambarus" <tudor.ambarus@linaro.org>,  teng.wu@gigadevice.com
Subject: Re: [PATCH 2/3] mtd: spinand: gigadevice: add continuous read op
 variants for GD5F1GM9
In-Reply-To: <sashiko-outbox-270268@kernel.org> (sashiko-bot@kernel.org's
	message of "Tue, 15 Dec 2026 09:03:33 +0000")
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
	<ayD9ts3u/ake83gl@gigadevice> <sashiko-outbox-270268@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:12:42 +0100
Message-ID: <87fqvx8djp.fsf@bootlin.com>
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

On 15/12/2026 at 09:03:33 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] mtd: spinand: gigadevice: CRDC bit dropped instead of cleared
>   for Mode 1
> - [Medium] mtd: spinand: uncapped 0x03 continuous read beats 0x0b on
>   GD5F1GM9
> - [Low] mtd: spinand: gigadevice: duplicate Winbond continuous read op
>   macros
> --
>
> commit 2f930c2de1a3d9d730adb13c0b779c75af05617b
> Author: Teng Wu <gigadevice2025@gmail.com>
>
> mtd: spinand: gigadevice: add continuous read op variants for GD5F1GM9
>
> This commit adds Mode 1 continuous read cache op variants for GD5F1GM9,
> wires them up via SPINAND_INFO_OP_VARIANTS_WITH_CONT(), and removes the
> unused GD_FEATURE_CRDC macro.
>
>> diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
>> index 2733c47f5e80f..fbede4a27942e 100644
>> --- a/drivers/mtd/nand/spi/gigadevice.c
>> +++ b/drivers/mtd/nand/spi/gigadevice.c
>> @@ -26,7 +26,6 @@
>>  
>>  /* Feature bit definitions */
>>  #define GD_FEATURE_NR	BIT(3)	/* Normal Read(1=normal,0=continuous) */
>> -#define GD_FEATURE_CRDC	BIT(2)	/* Continuous Read Dummy */
>>  
>>  /* ECC status extraction helpers */
>>  #define GD_ECCSR_LAST_PAGE(eccsr)	FIELD_GET(GENMASK(3, 0), eccsr)
>
> [Severity: Medium]
> Should GD_FEATURE_CRDC be kept and cleared rather than removed?
>
> The new Mode 1 templates require CRDC=0, but gd5fxgm9_set_continuous_read()
> only updates GD_FEATURE_NR in register B0h.  If a bootloader or prior kernel
> left CRDC set and the chip retains it across soft reset, the chip will use
> Mode 2 timings while the driver sends Mode 1 dummy cycles, shifting read data.
>
> Clearing GD_FEATURE_CRDC alongside GD_FEATURE_NR in
> gd5fxgm9_set_continuous_read() guarantees Mode 1 with no extra SPI transfer.
>
>> @@ -38,6 +37,54 @@
>
> [ ... ]
>
>> +#define GD_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(ndummy, buf, len, freq) \
>> +	SPI_MEM_OP(SPI_MEM_OP_CMD(0x0b, 1),				\
>> +		   SPI_MEM_OP_ADDR(1, 0, 1),				\
>> +		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
>> +		   SPI_MEM_OP_DATA_IN(len, buf, 1),			\
>> +		   SPI_MEM_OP_MAX_FREQ(freq))
>> +
>> +#define GD_CONT_READ_FROM_CACHE_1S_1S_2S_OP(ndummy, buf, len, freq)	\
>> +	SPI_MEM_OP(SPI_MEM_OP_CMD(0x3b, 1),				\
>> +		   SPI_MEM_OP_ADDR(1, 0, 1),				\
>> +		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
>> +		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
>> +		   SPI_MEM_OP_MAX_FREQ(freq))
>> +
>> +#define GD_CONT_READ_FROM_CACHE_1S_2S_2S_OP(ndummy, buf, len, freq)	\
>> +	SPI_MEM_OP(SPI_MEM_OP_CMD(0xbb, 1),				\
>> +		   SPI_MEM_OP_ADDR(1, 0, 2),				\
>> +		   SPI_MEM_OP_DUMMY((ndummy) - 1, 2),			\
>> +		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
>> +		   SPI_MEM_OP_MAX_FREQ(freq))
>> +
>> +#define GD_CONT_READ_FROM_CACHE_1S_1S_4S_OP(ndummy, buf, len, freq)	\
>> +	SPI_MEM_OP(SPI_MEM_OP_CMD(0x6b, 1),				\
>> +		   SPI_MEM_OP_ADDR(1, 0, 1),				\
>> +		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
>> +		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
>> +		   SPI_MEM_OP_MAX_FREQ(freq))
>> +
>> +#define GD_CONT_READ_FROM_CACHE_1S_4S_4S_OP(ndummy, buf, len, freq)	\
>> +	SPI_MEM_OP(SPI_MEM_OP_CMD(0xeb, 1),				\
>> +		   SPI_MEM_OP_ADDR(1, 0, 4),				\
>> +		   SPI_MEM_OP_DUMMY((ndummy) - 1, 4),			\
>> +		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
>> +		   SPI_MEM_OP_MAX_FREQ(freq))
>
> [Severity: Low]
> Can these five continuous read op macros (0x0b, 0x3b, 0xbb, 0x6b, and 0xeb)
> be shared with Winbond instead of duplicated?
>
> They match WINBOND_CONT_READ_FROM_CACHE_*_OP in drivers/mtd/nand/spi/winbond.c
> verbatim and could be hoisted into shared SPINAND_CONT_READ_FROM_CACHE_*_OP
> definitions in include/linux/mtd/spinand.h.

That's indeed a good catch. Ideally this should be done in a preparation
patch.

>>  
>> +static SPINAND_OP_VARIANTS(cont_read_cache_variants_gm9,
>> +		GD_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
>> +		GD_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
>> +		GD_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
>> +		GD_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
>> +		GD_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0),
>> +		GD_CONT_READ_FROM_CACHE_1S_1S_1S_OP(3, NULL, 0, 0));
>
> [Severity: Medium]
> Will the uncapped 0x03 entry unconditionally beat 0x0b on 1-wire SPI buses?
>
> spinand_select_op_variant() picks the variant with the lowest calculated
> duration, not the first supported entry.  Since both 0x0b and 0x03 pass
> freq=0, spi_mem_adjust_op_freq() assigns max_speed_hz to both, so 0x03
> (3 dummy bytes) always beats 0x0b (4 dummy bytes).
>
> That makes 0x0b unreachable and runs 0x03 at full bus speed, which can
> violate chip timing and corrupt read data if GD5F1GM9 requires a lower clock
> rate for 0x03.  Setting the datasheet frequency cap on 0x03 (or dropping it
> if 0x0b is intended) avoids this.

A max frequency is indeed likely missing here.
