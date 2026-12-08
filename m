Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725586;
	b=x3gE2+iU9JQx+JMIo+mj2iPhnaeL1EbEdHkBFv9X+9I4G+W998M44Xl7rSfrV52KBMns
	 ARYLAoKGGC5Fa+2FD9P9GPnDvxA8BaxWobK6qxEYxHuBZJ1stCigr9es/jIbzUQWxnAWN
	 JVQr/Vr2Wl+MiN5oMQeER9zc3M2+1JNOHL1hRyqebmZzYK4GK5yY0rZ5iyIw5762ELLBI
	 DSy3J3/fdmUUBtH+PNdtZ2f+DwZ2117HBh0oOhFBKxX7ihptnWJ+YORWGOAcM85AEejpE
	 yfcEalJYURLKuu6iZ5ABPQwQG2fhKboao8lVJL/8sywHfTdoFzk99xfRorJ++PbvzNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725586;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=sETx5Ml5qUUKA4UCLqtN1IHz2ZNOknQxcGaQHg3eYCg=;
	b=k60GijEqxoIUh8YVsxjZmFtF6jDmAqaeOco/CPnyAp0k9v1Eb16Psm6A5WB4LHRPCsGj
	 XQp3UEwLSDziIGw7t2BL8h39gp1JgCB1QVPmAggHGMX4QDO379PYR8+VvmZYzxfTLvyRB
	 93017F58bzR7Ls42y75QMJO170QodIAL9DkcSWB3DQP5ChWE0Knj6lf3PBhPtse+dCy72
	 eTQ6USp1Ds7mC4srRM8BWoyEPrTUbFm7Ek+t5ij12jFAfnzXJ09XczrFoQrjyy3+7VPs4
	 Vhi48k90XDe/7BXt8OmvwSAbkHl8OowzKA/fNLo/qUQkNr/NQjnN5Q3zzhXALSdIVcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KDWLcG5F;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD6A606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 10:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KDWLcG5F
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C036C1A1939;
	Tue,  8 Dec 2026 10:26:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8E37760259;
	Tue,  8 Dec 2026 10:26:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4FBFA11EA15EC;
	Tue, 08 Dec 2026 11:26:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725583; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=sETx5Ml5qUUKA4UCLqtN1IHz2ZNOknQxcGaQHg3eYCg=;
	b=KDWLcG5FoDAybdhOTqDx40f0gm/x3Ino/TTDaooRy/kmt2ZRhxsBK44ohWiNs0lcuy06Re
	oszgUmEOlEo5Rq9Yq00wRDwmESa9S5Xskb7/IlgPXwvU03iz2RwOeWqBuFXYHrxMuNcYNj
	fK5a1GYtVAPwatVHErTnTH7+hCP6K4mnwAqiaKQku7+drQr169hBKMoXVATUhztWamwHTT
	Y+Q3cS0QvzSnIBmbJQTwDOZllX2FO0Z9yQuILmDXRCrpDG4mgE8vxSNOL461wJKlygko24
	bmgXzcsr5RC4NzEVswPHSBZtrJlPjpTBjMJbT4jrpOrwP3hSRGzQ7gSfqpbrNw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Lee Jones" <lee@kernel.org>,  "Harvey Hunt"
 <harveyhuntnexus@gmail.com>,  "Paul Cercueil" <paul@crapouillou.net>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register
 offset in jz4725b_correct()
In-Reply-To: <sashiko-outbox-254194@kernel.org> (sashiko-bot@kernel.org's
	message of "Mon, 07 Dec 2026 14:03:27 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-2-lee@kernel.org>
	<sashiko-outbox-254194@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:26:19 +0100
Message-ID: <874ico83w4.fsf@bootlin.com>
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

On 07/12/2026 at 14:03:27 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [High] mtd: rawnand: ingenic: jz4725b_correct() returns 0 instead of
>   bitflip count [1]
> --
>
> commit f5628cea26480111932697459a0b65a98456ec9a
> Author: Lee Jones <lee@kernel.org>
>
> mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in jz4725b_correct()
>
> This commit fixes the BCH_BHERRn register offset calculation in
> jz4725b_correct() so that even iterations advance by 4 bytes per register
> pair instead of 8.
>
>> diff --git a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c b/drivers/mtd/na=
nd/raw/ingenic/jz4725b_bch.c
>> index f2e048efe91c8..7e0e4c9c43b04 100644
>> --- a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
>> +++ b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
>> @@ -255,7 +255,7 @@ static int jz4725b_correct(struct ingenic_ecc *bch,
>>  		if (i & 1) {
>>  			bit =3D (reg & BCH_BHERR_INDEX1_MASK) >> BCH_BHERR_INDEX1_SHIFT;
>>  		} else {
>> -			reg =3D readl(bch->base + BCH_BHERR0 + (i * 4));
>> +			reg =3D readl(bch->base + BCH_BHERR0 + (i / 2) * 4);
>>  			bit =3D (reg & BCH_BHERR_INDEX0_MASK) >> BCH_BHERR_INDEX0_SHIFT;
>>  		}
>
> [Severity: High]
> This problem wasn't introduced by this patch, but does jz4725b_correct()
> [1] return 0 instead of the number of corrected bitflips?
>
> After the correction loop, jz4725b_correct() returns ret, which stays 0
> from jz4725b_bch_wait_complete() instead of being set to errors.

Does this mean patch 2 should be fine tuned? I'm not sure.

Thanks,
Miqu=C3=A8l
