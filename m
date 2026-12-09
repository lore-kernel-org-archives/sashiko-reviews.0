Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824185;
	b=3eRvWAT6/ryxpV5h3+bYMQxhjUdE7m8Xc7dZf+ycUq2PpKkr0bmRVFh3ccCcJkkbLEQ0
	 M9GmlRYrxi9RNl+CLt7s65hff1oJZbp/UCm9XziZ0FBv6h72XIPBhAKAitSeXlIeq2OyW
	 HpbtlzehobwMoCYGwpKO38z9RSQkrQo9eq++2KQhBLtBQKOAXRJf8zLtL/7AdEOrCNPKY
	 KMDNDGe5QkXrosI3ro8RtM0itPGn5vfGz8XeN79PxsWQmVW/vQUzNhBeuyEujxJxLu4/A
	 2nG+P+SBfH+n0ImUBH91zvAx+zqaYhdasfXMPVKRHZo9O1pcV6DMuS432fhEOR3BJ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824185;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=SsjnTscKXUO8RpIzPh9Sd1XwBRaUjMCOU5Y/JfyBUXo=;
	b=fT4LFuC/Yfbvg0ElKPjEGfOTseu2gkust8zO/J8sTC4QwkE9dUDSVhYY23jfYldngQcI
	 OTVH7cD7F1fXyo1r8Jr8WCleRk8P0Q9gEt08FaC10r3e1fNWFDt1i+9fFMoyFh/l15ZOT
	 ee2PvCO7fJLLy1noOhaT1it3pS4WMIfWhJmG9CX+pnZ00UCiv9wpJGil/wMoDisS4H2tC
	 pboXCH7W/Rkp2BLqSPeNGAQoqXTt9h3qz++uhoYCMiiMywzztsyVL9+5bDVmyJ+x3seHl
	 tQivTu4XBsRR9A6U49Ppmuhc2LUJ0BpBft1CTKYTLQKG4QooaPMr4qX8knTn/+a8ViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hl6UE92X;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCE4606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 13:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hl6UE92X
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B17574E4192F;
	Wed,  9 Dec 2026 13:49:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7D6EE601DE;
	Wed,  9 Dec 2026 13:49:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3396C11ED173A;
	Wed, 09 Dec 2026 14:49:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824178; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SsjnTscKXUO8RpIzPh9Sd1XwBRaUjMCOU5Y/JfyBUXo=;
	b=Hl6UE92XzrZ8ALcMvHZU+WCqAC2uJQHeQVddg4Bs18dEJVgTzWLJod25rJC0t3WzVU6Nrx
	bZ8dfUTHD4WfjSfe7H5hLA0WhaAVNB/RUcH88UChGcGgt+gR9LTXl5bDfr7Bx4NhBOr74v
	6t1stLAkJlCfjIv1QrK/XFhc0ZkPf4ICTkrSP70vS6evL6mX8IxYZHvR/NY5dccHZJlEoM
	kc1ntJXg3z7LGZ7my9uQe/cQYTIWaLfmYnaD5ao6tRb45iLYjHqYr2zx5bGJvEqk2/j7RO
	HBISXFRXi3UIUR60HeFyFXu+BnCIgVPLglZorRLh21VJ7ZVoZCVxh6Sab7AfCA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Pratyush Yadav" <pratyush@kernel.org>,  "Michael Walle"
 <mwalle@kernel.org>,  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Alan Borzeszkowski"
 <alan.borzeszkowski@linux.intel.com>,  sashiko-reviews@lists.linux.dev,
  "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH] mtd: spi-nor: Report missing SR2 support as -EOPNOTSUPP
In-Reply-To: <sashiko-outbox-249668@kernel.org> (sashiko-bot@kernel.org's
	message of "Fri, 04 Dec 2026 11:23:59 +0000")
References: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
	<sashiko-outbox-249668@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 14:49:34 +0100
Message-ID: <87o6au36oh.fsf@bootlin.com>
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

Hi Michael,

On 04/12/2026 at 11:23:59 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mtd: spi-nor: spi_nor_otp_lock_sr2() clobbers SR2 when
>   read_sr2 is unset
> --
>
> commit 9454071366aa9e347080887fe00c54b14d0e92c3
> Author: Miquel Raynal <miquel.raynal@bootlin.com>
>
> mtd: spi-nor: Report missing SR2 support as -EOPNOTSUPP
>
> This commit changes spi_nor_read_sr2() to return -EOPNOTSUPP instead of
> -EINVAL when params->opcodes.read_sr2 is unset, allowing OTP NVMEM
> registration to ignore unsupported SR2 reads instead of failing probe.
>
>> diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
>> index a04d22d2e2e1c..2374e1f5fadb9 100644
>> --- a/drivers/mtd/spi-nor/core.c
>> +++ b/drivers/mtd/spi-nor/core.c
>> @@ -842,7 +842,7 @@ int spi_nor_read_sr2(struct spi_nor *nor, u8 *sr2)
>>  	struct spi_nor_flash_parameter *params =3D nor->params;
>>=20=20
>>  	if (!params->opcodes.read_sr2)
>> -		return -EINVAL;
>> +		return -EOPNOTSUPP;
>>=20=20
>>  	return spi_nor_read_sr_ll(nor, params->opcodes.read_sr2, sr2, 1);
>>  }
>
> [Severity: Medium]
> Does allowing probe to succeed with opcodes.read_sr2 unset expose
> spi_nor_otp_lock_sr2() to clobbering SR2?

Yes, that's on purpose.

> On Intel SPI and similar controllers that support WRSR without RDCR,
> spi_nor_spimem_adjust_hwcaps() clears opcodes.read_sr2 while leaving
> write_sr1_and_sr2 and the MTD OTP callbacks active.  Once registered,
> OTPLOCK runs spi_nor_otp_lock_sr2() -> spi_nor_read_sr1_and_sr2():
>
> drivers/mtd/spi-nor/core.c:spi_nor_read_sr1_and_sr2() {
>     ...
> 	if (nor->params->opcodes.read_sr2)
> 		ret =3D spi_nor_read_sr2(nor, &sr[1]);
> 	else
> 		sr[1] =3D 0;
>
> 	return ret;
> }
>
> Because sr[1] is synthesized as 0, spi_nor_otp_lock_sr2() writes
> sr[1] |=3D lock_bit via spi_nor_write_sr1_and_sr2_and_check().  That

I wonder if we should drop sr1_and_sr2 for these? In any case that's an
another patch.

> clears all other non-volatile SR2 bits (such as QE and CMP), skips SR2

QE bit cannot be in SR2 while SR2 is not set.
CMP is only a Winbond capability for now. All their chips have SR2
support. It would be a bit silly to use SR2 for the WP and not have SR2
support actually.

So I think this patch should go as-is.

Cheers,
Miqu=C3=A8l
