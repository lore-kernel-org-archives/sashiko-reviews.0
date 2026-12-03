Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297789;
	b=2PXW2lWjQDCo9PI+7uWmtbm5Xq45qWpQX+GV1LcLaQyg/+2IFp5Hjcz+KeQJRso+e+ly
	 oba/ufDf5VitMLv5UTBFJ3ZN4yus1oBVC7xP1+CeFOuU7i6kfAO9Ug0E/EPcgBsI7N6EM
	 uUY7Z2km/HWXdkb73VivQ3XbaPne7vSfYJ+6IiC6eH/2Gp4ngPVAegRWf04wrhtBJEpqa
	 PmO0DYLG4IV4Bw47i4Q5EHjid400EAT6CqiCiK5qDb8pe3h92IjXoN72LVybLp/921Rr1
	 eAGlba7LLJBGsxVcNolfb64EnDYNxVCJRvbSwhYZ+2xbYYxxhSYvmargeoeMB7PAz0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297789;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=dYwIBCEncQrDfTTlUzWGoie4xOvXtVZbkg5ttPiKjNI=;
	b=kvyKCSOgsq1ImYVt261WhOq1zrCAGXiOVi7ZEOJnuQ/E7nr3QCpO7emw60T08hbIvIBO
	 XzZiFTZoVwBRe0DNQVj/Dap9GhK13NpsFj2EgnUIHcfnQqYgYxJ0gIT/ZuieWSCZhLu3r
	 izMxLx2FcnwHlI3mc1Kto8h81laf3becNhNSwRXup6BUuGoDP0ZnvVKm6AR/sO3CDnZcV
	 SqFPAu+gkHTXEG5FjY6ResIXDvvkfA2Gaunv7WM6WY2L/AK+o0wqul1p36pRE0WYFeStq
	 1NQfJeQOOq8X1DNbc+ifNH0UwoZSP+fQuTO3ZflKbBpRr5LeSMmcXTebKYBKoHMKAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RkeDnRsY;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50794606A32F
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 11:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50794606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RkeDnRsY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 780B34E41840;
	Thu,  3 Dec 2026 11:36:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 435E8604ED;
	Thu,  3 Dec 2026 11:36:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 783FE11EA18F7;
	Thu, 03 Dec 2026 12:36:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796297782; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=dYwIBCEncQrDfTTlUzWGoie4xOvXtVZbkg5ttPiKjNI=;
	b=RkeDnRsY8ztvGj5KzGFb2g5yfQD1QZtfRaB4AROxgX3Wg1wW/Akmv1WYNWwf7Aczvy9H78
	R1LdNe11zFarQJppp/4UR2KhAnmLlUAMRfJO/TM8xYS7BJS/eWr2CiPN4hc4LdgDNeUJz3
	kMfZ/Xv2qOMnCYx1pT6hnJ3tSm5UmVLP0EYGhFt5cMecyRIOUVizVkimxTXGxNigQgG6Wd
	eOjSGWDJo9To9AsWE74+gqMZEac/ByyiPXIf8v/fwIsS9cw/dpr0tDC+qf08Y5p3t0YIU+
	oY72XC31NusYKDatSJA6OHsVurHe9hDTmqYtw515++jJ+XUbptGxbxXGc9IrkA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Pengji Li" <wjjsn@qq.com>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev,  "Richard Weinberger" <richard@nod.at>,
  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Daniel Palmer"
 <daniel@0x0f.com>
Subject: Re: [RFC PATCH] mtd: spinand: support FS35ND01G-S1Y2 with external ECC
In-Reply-To: <sashiko-outbox-242390@kernel.org> (sashiko-bot@kernel.org's
	message of "Tue, 01 Dec 2026 02:44:35 +0000")
References: <tencent_3C5C30A7964DFBBF3EA5CD0136AB5ECDB20A@qq.com>
	<sashiko-outbox-242390@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 12:36:17 +0100
Message-ID: <87ld66iojy.fsf@bootlin.com>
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

On 01/12/2026 at 02:44:35 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mtd: spinand: foresee: duplicate write/update cache variants for
>   FS35ND01G
> --
>
> commit e64d1c9825a2af5d412fa5cb7462af483e0672e1
> Author: Pengji Li <wjjsn@qq.com>
>
> mtd: spinand: support FS35ND01G-S1Y2 with external ECC
>
> This commit adds a SPINAND_NO_ON_DIE_ECC flag to reject on-die ECC
> initialization when unsupported and adds support for the FORESEE
> FS35ND01G-S1Y2 SPI NAND flash using external ECC.
>
> Link: https://lore.kernel.org/linux-mtd/20210811084924.52293-1-daniel@0x0f.com/
>
>> diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
>> index 5ff18316092cd..90eddade6b47a 100644
>> --- a/drivers/mtd/nand/spi/foresee.c
>> +++ b/drivers/mtd/nand/spi/foresee.c
>> @@ -94,6 +94,21 @@ static int f35sqb002g_ecc_get_status(struct spinand_device *spinand, u8 status)
>>  	return -EINVAL;
>>  }
>>  
>> +static SPINAND_OP_VARIANTS(fs35nd01g_read_cache_variants,
>> +		SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 2, NULL, 0, 0),
>> +		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_4S_OP(0, 1, NULL, 0, 0),
>> +		SPINAND_PAGE_READ_FROM_CACHE_1S_2S_2S_OP(0, 1, NULL, 0, 0),
>> +		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_2S_OP(0, 1, NULL, 0, 0),
>> +		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
>> +
>> +static SPINAND_OP_VARIANTS(fs35nd01g_write_cache_variants,
>> +		SPINAND_PROG_LOAD_1S_1S_4S_OP(true, 0, NULL, 0),
>> +		SPINAND_PROG_LOAD_1S_1S_1S_OP(true, 0, NULL, 0));
>> +
>> +static SPINAND_OP_VARIANTS(fs35nd01g_update_cache_variants,
>> +		SPINAND_PROG_LOAD_1S_1S_4S_OP(false, 0, NULL, 0),
>> +		SPINAND_PROG_LOAD_1S_1S_1S_OP(false, 0, NULL, 0));
>
> [Severity: Low]
> This isn't a bug, but fs35nd01g_write_cache_variants and
> fs35nd01g_update_cache_variants are identical to write_cache_variants and
> update_cache_variants already defined at the top of this file.  Could the
> FS35ND01G-S1Y2 entry reuse write_cache_variants and update_cache_variants
> directly?

Yes, please.
