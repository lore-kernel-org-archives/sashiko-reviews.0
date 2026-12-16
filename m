Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412513;
	b=XrjOs0frRKXC03BTqT93hGYFJis67EtK92OhyvJLHhXRHPMm65qV8vBf6FuOHEjPJEd2
	 4H+RN88/PT+7dQqCYgTIPX+bTmhLx7l5LQiHFPUqE5D2KKiJCjwy70yKLTFLcEBWqiFXt
	 12BkB7EG6aZYFVbvqSU18DXxVvmYxop8FwhZzRRUPHrvI+mLO8B7qnabybECvfNJ5pxd5
	 wRiKHxwMuHNw9xxpI8cyrGWWgbM3Pe8UcAuxxh4IFv3/01HcR3Yikl3iEOKRU4q9sZ+C/
	 qkim2AYaon2yIUZHL33If3M+XzpomueBn9T9sATftUg5eS739oVH2vqKatyHKWtRJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412513;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9nF8FQUKaSJZEzIuSZZ5cNIfyNPhBKW8C+8z3P6kVG4=;
	b=5qErrZC/CbaMZnUD06Qq/ZRraxz9/WuAm71KQmf28uVs4pPW3WINgitPXDhxVrB9Is/5
	 FzROdhzwMJS644aAVPDS/nQHLpPqeZZcNAPmM2gI/V1MEI82uaTaiJ5MTzqX4m13avXZm
	 ozw8fplnnIay5AmfBitV1y4o8KtMUDmILfaqq9liXBQLpQ+ArgJNbhDr649oWG3w5IB8X
	 edon3h3raAPeJlAr5j+48tLfoZ/caHykKgNPYitrfh0HERmdg1YjO2BYPzwsv1xfijTok
	 4E/JbGhx5QTVqlR3cj32qGvPJi0+Zy/qAeBM4kJGbRphphfCwd/+wkORxAConVbe34w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGlrLGl4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C199606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGlrLGl4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461AA1F01565;
	Wed, 16 Dec 2026 09:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412513;
	bh=9nF8FQUKaSJZEzIuSZZ5cNIfyNPhBKW8C+8z3P6kVG4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nGlrLGl4/b3h6uA0wg/mXtOPoafOjdzRQFwgKyDbncAexOXorPoWQT30fmIVN+IWg
	 7+xgxhPgHJQOlF9ivXl0Wip8a7cQoCLrowYlmASYtavHVCbWQCeuzfy/EQA00DQyQ2
	 adgZXiUx0aP2/s5pteiLYtj5x6jeXafaWEtlhzDUHVw0GGTdHMzFDU73kkQKKa7i+b
	 bEywSFRtevXVQBtS06BVVdQS9K6d7zDLkVA8jyqprZiyhBYpGCIGJhJzH5SYDLphN9
	 eBzKwVL+UilLi+jtLNEPG02W39j0C2Kkv/cbnfxnyTAAQ8wVoPVR7aNU02dUd5M8b9
	 wun3czTXQgujQ==
Date: Wed, 16 Dec 2026 09:15:08 +0000
From: Lee Jones <lee@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: sashiko-bot@kernel.org, Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>, linux-mtd@lists.infradead.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage
 buffer for larger chips
Message-ID: <20261216091508.GK87716@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
 <20261210120417.2190495-11-lee@kernel.org>
 <sashiko-outbox-261033@kernel.org>
 <87pkv2fqeg.fsf@bootlin.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87pkv2fqeg.fsf@bootlin.com>

On Tue, 15 Dec 2026, Miquel Raynal wrote:

> On 10/12/2026 at 12:27:48 GMT, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mtd: rawnand: nuvoton: GFP_KERNEL under controller lock
> >   inverts fs_reclaim
> > --
> >
> > commit ffe48388e93b5a611502ca00e434741b73ba0e12
> > Author: Lee Jones <lee@kernel.org>
> >
> > mtd: rawnand: nuvoton: Grow controller subpage buffer for larger chips
> >
> > This commit replaces the unconditional per-chip devm_kzalloc() of
> > nand->buffer in ma35_nand_hwecc_init() with a size-tracked
> > devm_krealloc() under nand->controller.lock so the shared buffer only
> > grows when a larger-page chip is attached.
> >
> >> diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
> >> index 1a36b227ddeb2..b11833638e9d1 100644
> >> --- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
> >> +++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
> >
> > [ ... ]
> >
> >> @@ -238,9 +239,19 @@ static int ma35_nand_hwecc_init(struct nand_chip *chip, struct ma35_nand_info *n
> >>  	struct device *dev = mtd->dev.parent;
> >>  	u32 reg;
> >>  
> >> -	nand->buffer = devm_kzalloc(dev, mtd->writesize, GFP_KERNEL);
> >> -	if (!nand->buffer)
> >> -		return -ENOMEM;
> >> +	mutex_lock(&nand->controller.lock);
> >> +	if (mtd->writesize > nand->buffer_size) {
> >> +		u8 *buf;
> >> +
> >> +		buf = devm_krealloc(dev, nand->buffer, mtd->writesize, GFP_KERNEL);
> >> +		if (!buf) {
> >> +			mutex_unlock(&nand->controller.lock);
> >> +			return -ENOMEM;
> >> +		}
> >> +		nand->buffer = buf;
> >> +		nand->buffer_size = mtd->writesize;
> >> +	}
> >> +	mutex_unlock(&nand->controller.lock);
> >
> > [Severity: Medium]
> > Can calling devm_krealloc() with GFP_KERNEL while holding
> > nand->controller.lock invert locking order with fs_reclaim?
> >
> > When swap is enabled on an mtdswap device backed by this controller,
> > reclaim synchronously writes out pages through mtd_queue_rq(), which
> > takes chip->controller->lock in nand_get_device():
> >
> > CPU0                                CPU1
> > ----                                ----
> > lock(&nand->controller.lock)
> >                                     lock(fs_reclaim)
> > lock(fs_reclaim)
> >                                     lock(&nand->controller.lock)
> >
> >  *** DEADLOCK ***
> >
> > CPU0: ma35_nand_hwecc_init() -> devm_krealloc(..., GFP_KERNEL)
> > CPU1: pageout() -> swap_writeout() -> ... -> mtd_queue_rq() ->
> >       mtdswap_write_block() -> mtd_write() -> nand_get_device()
> >
> > This triggers a lockdep circular dependency warning, and can deadlock if
> > reclaim writes to an already-registered sibling chip while another chip
> > is being probed under memory pressure.
> >
> > Using GFP_NOIO for devm_krealloc() avoids entering reclaim I/O under
> > nand->controller.lock.
> 
> This deadlock can only happen during probe, after first chip has
> registered and before second chip is registered (tight window) in cases
> where that second chip would be bigger, with an mtdswap configuration
> already set in this short time frame, under heavy memory pressure.
> 
> Said otherwise: not practically reachable.
> 
> One may want to clear that lockdep warning though, but I'll take the
> patch nevertheless.

Thank you Miquèl.

-- 
Lee Jones
