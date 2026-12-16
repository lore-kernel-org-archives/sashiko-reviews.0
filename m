Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416761;
	b=EcCICYgh2fkj+fAddqd8nmR3lbJwF2LE57EhDPvzzlPMc3C4+9VVjSB/azAYEkODaJM/
	 7sxaAIMSzdBCUarg2/acoAWIXt6bjAjozoxfyDDKo95i/lUz0K7zNo1urwX6PGds8NCTh
	 FjjDo6RbAYgVQcZUfT7vaz4FJ+F24t/pF/PE4FuyqOuSob7hKo+yc5htY2Ak86JT6PK3Y
	 +GKphpOToxzXh3XcwWg3VX72sqjT8wT7q6Yms7CFGvVaeaCP89b2PnC6EISnVrEin+NDm
	 dKxLntMonh7U6ymhxja3E5rJpKU/DvyrGlSqEdKSq8qRLPYsZg7XusUGHgD0sFS8y9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416761;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=+DMRsY76UN2qoCYZRfS7sDCCm/hbThaOVBhW0Uof34o=;
	b=tvyOKHi4uDaoS8VLDivmEZvVGckGzg0+P5uv+JNB7MeR8esLrDYNSwCaNpsveXDHddAz
	 SYPDV56jmqFviRaOMemXYGAbiY68/NZMAb67XTOnlXUP+0PURnScUYzuQjHalCuBYw2+J
	 ITa0NwM0eKzsnl7gefeCGlGrx+TxMiIe8kMLS+HovtxP6WE/hGhJVUIvdleZNxb1GgEkD
	 L2HiY1EweAClUhi9pHP8foWGDnWXkvm4pKzSb7pv62vkZhUwFRa1QKWeHFneOF+8V884K
	 00p5oM6SCmpGdg15eA2gTsIiAW2PEgRIEQM+YwqCRlUu0/BGWRpg7Or471nawyu7RTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=n3C6WBiI;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9155606A6B9
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9155606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=n3C6WBiI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4928B1A1ADD;
	Wed, 16 Dec 2026 10:25:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1003960887;
	Wed, 16 Dec 2026 10:25:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 542B1103C1E93;
	Wed, 16 Dec 2026 11:25:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797416758; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+DMRsY76UN2qoCYZRfS7sDCCm/hbThaOVBhW0Uof34o=;
	b=n3C6WBiI0y0bNYv+J285TCYDZX7tQc5SqpZMW2dzxJyBbv3bD6B41ko1ygTjAD3dYhSQMb
	K6/zmc+mx+xesv4Yv2CeIwQrjaOmUwDqo1bip4UO+VRz/DIsIvjEqoU+QxogfaWLZnK67l
	HrTwLTfmKvAq0vbPFu0B5bX3WQuO8f6zbjNjV1Ly1m8iCheNZ1hrUJAhjz2aARERtkbX7l
	03l4TwckZOhuYEfIvQT6+lO27KcBMNSofqpbd+UCU4BKvd48IlHil5l2SKOvYnRJzTyYLw
	73n+4JaYaUOOEDdJIixjmw5wZ9hJm432BPLbm2SyXIygmcyD6QBN3YveVrX+pg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>,  "Richard Weinberger"
 <richard@nod.at>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev,  "Vignesh Raghavendra" <vigneshr@ti.com>
Subject: Re: [PATCH v2] mtd: rawnand: omap_elm: arm the IRQ after the
 controller is initialized
In-Reply-To: <sashiko-outbox-263408@kernel.org> (sashiko-bot@kernel.org's
	message of "Fri, 11 Dec 2026 12:38:50 +0000")
References: <sashiko-outbox-262919@kernel.org>
	<20261211122329.1163887-1-yuanfuxie@stu.pku.edu.cn>
	<sashiko-outbox-263408@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 11:25:54 +0100
Message-ID: <87qzfhed3h.fsf@bootlin.com>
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

On 11/12/2026 at 12:38:50 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mtd: omap_elm: elm_probe() leaves ELM_PAGE_CTRL and
>   ELM_IRQSTATUS[7:0] dirty
> - [Low] mtd: rawnand: omap_elm: commit message misstates pre-patch IRQ
>   crash mode
> --
>
> commit 523fcf323b439f2f813b52b84fa50eed77d52568
> Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>
> mtd: rawnand: omap_elm: arm the IRQ after the controller is initialized
>
> This commit moves devm_request_irq() in elm_probe() after runtime PM
> enablement, IRQ masking/clearing, and completion initialization, and
> reinitializes elm_completion at the start of elm_decode_bch_error_page().
>
> Link: https://lore.kernel.org/r/20261211084043.434604-1-yuanfuxie@stu.pku=
.edu.cn
>
>> A bootloader can leave the page-valid interrupt latched in
>> ELM_IRQSTATUS with the page interrupt enabled.  As soon as
>> devm_request_irq() has run, elm_isr() completes elm_completion and the
>> done count stays set, so the first elm_decode_bch_error_page() returns
>> from wait_for_completion() before the ELM has located the errors, and
>> every later decode is off by one.
>
> [Severity: Low]
> Is this description of the pre-patch failure accurate?
>
> Before this patch, devm_request_irq() ran before pm_runtime_get_sync() and
> init_completion().  An immediate interrupt would read ELM_IRQSTATUS while
> unclocked and then call complete() on a zeroed completion, causing a NULL
> pointer dereference in swake_up_locked().
>
> Even without that crash, init_completion() ran afterward and reset done to
> 0, so a probe-time interrupt could not leave the done count set for the
> first elm_decode_bch_error_page().
>
>> diff --git a/drivers/mtd/nand/raw/omap_elm.c b/drivers/mtd/nand/raw/omap=
_elm.c
>> index 6736dac26b2d2..181f8bdd91022 100644
>> --- a/drivers/mtd/nand/raw/omap_elm.c
>> +++ b/drivers/mtd/nand/raw/omap_elm.c
>
> [ ... ]
>
>> @@ -415,8 +410,21 @@ static int elm_probe(struct platform_device *pdev)
>>  		return ret;
>>  	}
>>=20=20
>> +	elm_write_reg(info, ELM_IRQENABLE, 0);
>> +	elm_write_reg(info, ELM_IRQSTATUS, INTR_STATUS_PAGE_VALID);
>
> [Severity: Medium]
> Should elm_probe() also clear ELM_PAGE_CTRL and the per-vector status bits
> (BIT(0)..BIT(7)) in ELM_IRQSTATUS?
>
> On platforms where ELM is not reset before probe (such as TI K3 AM64/AM62
> with ti,am64-elm), bootloader state in those registers persists into
> elm_probe().
>
> Because elm_configure_page_mode() only read-modify-writes ELM_PAGE_CTRL f=
or
> sectors with error_reported set, a stale bit for an unused sector is never
> cleared or started.  That prevents INTR_STATUS_PAGE_VALID from asserting
> and hangs wait_for_completion() indefinitely.
>
> Stale per-vector status bits BIT(0)..BIT(7) left latched in ELM_IRQSTATUS
> can also cause premature page-valid completion before elm_start_processin=
g()
> finishes the newly loaded syndromes.
>
> Clearing ELM_PAGE_CTRL to 0 and clearing all status bits in ELM_IRQSTATUS
> (or soft-resetting the module) in elm_probe() would sanitize the leftover
> bootloader state.

I'm not sure these comments are totally relevant. For example, it is not
possible to have an "unused sector" in Linux that would be used in
U-Boot. By definition the chip geometries are identical and the ECC
configuration *must* be identical.

It is anyway not a bad idea to clear those registers correctly and to
be more accurate in the commit log.

Please send a v2 with this fixed.

Thanks,
Miqu=C3=A8l
