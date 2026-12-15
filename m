Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352867;
	b=CenHMZzk2thQpJRvbkPB6RVmOElhrQ6TvCpb7KLoO8VOxLjwSTEC8ap1fA31qxvRPwR/
	 GKcJ+aFiw7WwibQLZ2HR0ctSoyB/YZA8PWf/6mnap4p1mPt9JPpJH52xB9V3N5M8KVXyp
	 QVIVHZNT7jgJgVoKG+1amhjMw6z/S3JRowEVH2ZR+8258TlNaiH49aMomkrof6X070hJt
	 S66V2zhpn1fEKwKNIynRUnmRh2L1o9CFma39yyUM6aXcxrOKC6dMWfQ9XtS1SsbKolvKv
	 tFDKAkscHC3vOmFOpv74MYe7yBYU16xA7xlcm2uRpFrp4M2PEY1ZnvUglUyy7ryyiVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352867;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=wmWFUWhruXF/Bhq2pre41CK0wf8OLRdiCIjgUxdLM3E=;
	b=Mz/VVQ+6fWwHOfNoVTbptKfrSJ8kuwCJhN3Q4pdaCxzZjmrOx/uKX6avaGDSTI/B9q+F
	 4Ftw87ap8bZa0cWPQ9v4SQ9DV26LLxeImFjUyAgATBMvNOE597i9ie2xbQYLt6CqyyFfC
	 GQVGRRJ6rLZnk62ClzS02hf+v7SQrTowcfk19IBiZKaILM4Od3U+Ex/FTOoFctWsyUNMw
	 1jY846k+TA49xEHFi3Qe4nhLQy5GtsGR759XW25mTm9oa8e21AIbs7G53YldbeYLN3/Wx
	 G1dKc2GMYZPY2I58e2fNEnwHFsHx/MLlWfh1cKHj8AI/IBOlqrKYkOK0vCQ72dEqPow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="GCL51sX/";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E029E606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E029E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GCL51sX/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6A04CC07284;
	Tue, 15 Dec 2026 16:41:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A3DC960080;
	Tue, 15 Dec 2026 16:41:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CE334103C1470;
	Tue, 15 Dec 2026 17:40:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797352860; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wmWFUWhruXF/Bhq2pre41CK0wf8OLRdiCIjgUxdLM3E=;
	b=GCL51sX/UW31vgZcSbKEqWLJpU7dcPalvurEva/B4d53aOvekxzwO/IjFn/e3o7OYQpfzL
	0g+qC28AY0elueV14maoa7tGRUJ41y5IbpLPHnXjnzLWwUnxGeevWvApn3ZN1rHGzSWNwh
	nLWn3SWl2r6jtVlZxNEiwXb5Z0OWZpZIRVyVu9q+kKLJxGzyaa8InaMKjNmt2g0YRbtRQK
	skfU53Sfbl6jdfH+9pbPcvfaOn8UlgERNW4n05bNd+3al24l/Dv9LKIHKqJlFTP4kPXp4V
	MMQLKWWzbLLuQtndfMbXBb85ft1kjFzs/k+9CuHXe4g2Z2UrJAPi36Rfil6alA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Lee Jones" <lee@kernel.org>,  "Richard Weinberger" <richard@nod.at>,
  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Jacky Huang"
 <ychuang3@nuvoton.com>,  "Shan-Chun Hung" <schung@nuvoton.com>,  "Hui-Ping
 Chen" <hpchen0nvt@gmail.com>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage
 buffer for larger chips
In-Reply-To: <sashiko-outbox-261033@kernel.org> (sashiko-bot@kernel.org's
	message of "Thu, 10 Dec 2026 12:27:48 +0000")
References: <20261210120417.2190495-1-lee@kernel.org>
	<20261210120417.2190495-11-lee@kernel.org>
	<sashiko-outbox-261033@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 15 Dec 2026 17:40:55 +0100
Message-ID: <87pkv2fqeg.fsf@bootlin.com>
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

On 10/12/2026 at 12:27:48 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mtd: rawnand: nuvoton: GFP_KERNEL under controller lock
>   inverts fs_reclaim
> --
>
> commit ffe48388e93b5a611502ca00e434741b73ba0e12
> Author: Lee Jones <lee@kernel.org>
>
> mtd: rawnand: nuvoton: Grow controller subpage buffer for larger chips
>
> This commit replaces the unconditional per-chip devm_kzalloc() of
> nand->buffer in ma35_nand_hwecc_init() with a size-tracked
> devm_krealloc() under nand->controller.lock so the shared buffer only
> grows when a larger-page chip is attached.
>
>> diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/dri=
vers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
>> index 1a36b227ddeb2..b11833638e9d1 100644
>> --- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
>> +++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
>
> [ ... ]
>
>> @@ -238,9 +239,19 @@ static int ma35_nand_hwecc_init(struct nand_chip *c=
hip, struct ma35_nand_info *n
>>  	struct device *dev =3D mtd->dev.parent;
>>  	u32 reg;
>>=20=20
>> -	nand->buffer =3D devm_kzalloc(dev, mtd->writesize, GFP_KERNEL);
>> -	if (!nand->buffer)
>> -		return -ENOMEM;
>> +	mutex_lock(&nand->controller.lock);
>> +	if (mtd->writesize > nand->buffer_size) {
>> +		u8 *buf;
>> +
>> +		buf =3D devm_krealloc(dev, nand->buffer, mtd->writesize, GFP_KERNEL);
>> +		if (!buf) {
>> +			mutex_unlock(&nand->controller.lock);
>> +			return -ENOMEM;
>> +		}
>> +		nand->buffer =3D buf;
>> +		nand->buffer_size =3D mtd->writesize;
>> +	}
>> +	mutex_unlock(&nand->controller.lock);
>
> [Severity: Medium]
> Can calling devm_krealloc() with GFP_KERNEL while holding
> nand->controller.lock invert locking order with fs_reclaim?
>
> When swap is enabled on an mtdswap device backed by this controller,
> reclaim synchronously writes out pages through mtd_queue_rq(), which
> takes chip->controller->lock in nand_get_device():
>
> CPU0                                CPU1
> ----                                ----
> lock(&nand->controller.lock)
>                                     lock(fs_reclaim)
> lock(fs_reclaim)
>                                     lock(&nand->controller.lock)
>
>  *** DEADLOCK ***
>
> CPU0: ma35_nand_hwecc_init() -> devm_krealloc(..., GFP_KERNEL)
> CPU1: pageout() -> swap_writeout() -> ... -> mtd_queue_rq() ->
>       mtdswap_write_block() -> mtd_write() -> nand_get_device()
>
> This triggers a lockdep circular dependency warning, and can deadlock if
> reclaim writes to an already-registered sibling chip while another chip
> is being probed under memory pressure.
>
> Using GFP_NOIO for devm_krealloc() avoids entering reclaim I/O under
> nand->controller.lock.

This deadlock can only happen during probe, after first chip has
registered and before second chip is registered (tight window) in cases
where that second chip would be bigger, with an mtdswap configuration
already set in this short time frame, under heavy memory pressure.

Said otherwise: not practically reachable.

One may want to clear that lockdep warning though, but I'll take the
patch nevertheless.

Thanks,
Miqu=C3=A8l
