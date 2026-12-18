Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603391;
	b=4rAgJwiiKVUYZPJS+8winNbJV79l9xZxytp784F1lCXA950FrI8TZKYCDrYMKuPNnag7
	 79c5XeVtqmdk60QRllm5ipStvb5EapZ3eNlVvcO6bdi7ygMyKtOp2p0cYDmyYz2lLExkS
	 pkv5mYOr8sMK+afNcVVOlEPi94p1NzQIft+b1hDgNgdL7oPq0c2UPxJQzP/2LAmYf6qun
	 TiotRRp4Z5otJOg/OMphlq+y35Ej+ABUEY3DXglhD1UNKExS4Raa5pYGnQEfMKG8CUlNA
	 3Ezt/O+nGJTGgodPne0AEzqp/Jh87OQnpiQhZOMu5/qedyH8aRcQCExFVgpFEKipg9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603391;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=71gyXgb7nmX3XRR5i3oMSi5eUZzn+3gYGEFo+pICxIk=;
	b=VIYK4OM94X+yHAdyEAxvjr2BjgaXg8HA06Orz/1+GH+nXDAus9iwIh1FaX09/Ruu6cxw
	 2RyfTHwWhWDFHpAezAVxIjUjzdNBld71IZo9SS/4rZZy+Rq8toAc2yENUn1tlgpAngkbi
	 kAmhwVPxn45twRJcGNuE7GxLeNe809FKGqhrzRt/1Cyo7tOfeyTUJGF6p6scUCxTbcPuO
	 N/+LEqonRnUjDNjHBMUbHJpmzISpe5DuMGnDuwqX/5JfQZ9B9lRwpnOM2tFlTZrx0nAga
	 8FNBxN5AfkQLO2+5CVlELvXmlarjkSNBAst2NxeAVlkFA38c+VKoq+TLL/LinC2HTIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=p17Wp2Zk;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213F1606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=p17Wp2Zk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C4C14C072B9;
	Fri, 18 Dec 2026 14:16:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B52706044E;
	Fri, 18 Dec 2026 14:16:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8864F103C11C4;
	Fri, 18 Dec 2026 15:16:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797603385; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=71gyXgb7nmX3XRR5i3oMSi5eUZzn+3gYGEFo+pICxIk=;
	b=p17Wp2Zk0wO8RftjibMDfKfay8gmGkiYvTzhBfBRKcXiBoTCYH55fMHr9bJ0iZ9831I/ce
	bUHVrCb3dJRLHg6+SYKyUh2+Dz57bugmE3OMGg3Sb3czqqLp3yCSi1u5eEnL6Qyg+w8RnF
	HlVQHKy+pnbeu4obV+9E76UUTmNjFEgypwBJEzL2uo1hY0BNFbLpx5xuZTWFGHaAui98xG
	y7/SAifqNSnlvjLgAdN36u4JC3Jy1RJye+O09K5hX3gRA52jfPAxwu+ZhtJ3iHiLQfjU4/
	PX+2Z2zSGhCvADovyTlHZuGT2HuaGszM3yJAFjOtcL0IB5Q9dfjPFXHfWciXFA==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 3/5] spi: atcspi200: add optional interrupt support
Date: Fri, 18 Dec 2026 15:16:22 +0100
Message-ID: <GlCTm-pRSs-fzb_iry1acQ@bootlin.com>
In-Reply-To: <sashiko-outbox-273197@kernel.org>
References:
 <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-mt2824-spi-v1-3-f588a5bd1082@bootlin.com>
 <sashiko-outbox-273197@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Wednesday, 16 December 2026 at 15:19:40 CET, sashiko-bot@kernel.org wrot=
e:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] spi: atcspi200: 1-jiffy timeout for small transfers in
>   atcspi_xfer_data_irq()
> - [Medium] spi: atcspi200: lost-update race on ATCSPI_INTR_EN in
>   atcspi_irq()
> - [Medium] spi: atcspi200: RMW race on ATCSPI_INTR_EN between
>   atcspi_irq() and timeout
> - [Low] spi: atcspi200: TX FIFO refill after ATCSPI_END_INT in
>   atcspi_irq()
> - [Low] spi: atcspi200: host-endian unaligned FIFO access in data_merge
>   mode
> --
>=20
> commit 5e36f3c22e381acf490f4d1963276ab5da09cc7a
> Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
>=20
> spi: atcspi200: add optional interrupt support
>=20
> This commit adds an optional interrupt-driven PIO transfer path to the
> ATCSPI200 SPI controller driver, falling back to polling when no IRQ is
> available or when requesting it fails.  It also defers writing ATCSPI_CMD
> until each transfer path starts and factors out atcspi_reset_engine().
>=20
> > diff --git a/drivers/spi/spi-atcspi200.c b/drivers/spi/spi-atcspi200.c
> > index b532c58c0ab91..07ae67f2aa3f6 100644
> > --- a/drivers/spi/spi-atcspi200.c
> > +++ b/drivers/spi/spi-atcspi200.c
>=20
> [ ... ]
>=20
> > @@ -141,6 +168,192 @@ static int atcspi_wait_fifo_ready(struct atcspi_d=
ev *spi,
>=20
> [ ... ]
>=20
> > +static void atcspi_fifo_read(struct atcspi_dev *spi, void *dst, unsign=
ed int nb_words)
> > +{
> > +	unsigned int val, i;
> > +
> > +	if (spi->data_merge) {
> > +		unsigned int *buf =3D dst;
> > +
> > +		for (i =3D 0; i < nb_words; i++) {
> > +			regmap_read(spi->regmap, ATCSPI_DATA, &val);
> > +			put_unaligned(val, buf++);
> > +		}
> > +	} else {
>=20
> [ ... ]
>=20
> > +static void atcspi_fifo_write(struct atcspi_dev *spi, const void *src,=
 unsigned int nb_words)
> > +{
> > +	unsigned int val, i;
> > +
> > +	if (spi->data_merge) {
> > +		const unsigned int *buf =3D src;
> > +
> > +		for (i =3D 0; i < nb_words; i++) {
> > +			val =3D get_unaligned(buf++);
> > +			regmap_write(spi->regmap, ATCSPI_DATA, val);
> > +		}
> > +	} else {
>=20
> [Severity: Low]
> Should atcspi_fifo_read() and atcspi_fifo_write() use put_unaligned_le32()
> and get_unaligned_le32() instead of host-endian put_unaligned() and
> get_unaligned()?
>=20
> devm_regmap_init_mmio() defaults to little-endian register values, so
> ATCSPI_DATA packs the first SPI byte in bits [7:0].  On a big-endian host,
> host-endian stores and loads will byte-swap every 4-byte word in data_mer=
ge
> mode.
>=20
Ok, I can switch to the _le32 variants here.

> [ ... ]
>=20
> > +static irqreturn_t atcspi_irq(int irq, void *dev_id)
> > +{
> > +	struct atcspi_dev *spi =3D dev_id;
> > +	int num_byte =3D spi->data_merge ? 4 : 1;
> > +	unsigned int st, en, status, n;
> > +
> > +	regmap_read(spi->regmap, ATCSPI_INTR_ST, &st);
> > +	regmap_read(spi->regmap, ATCSPI_INTR_EN, &en);
> > +	st &=3D en;
> > +	if (!st)
> > +		return IRQ_NONE;
> > +
> > +	regmap_write(spi->regmap, ATCSPI_INTR_ST, st);
> > +
> > +	regmap_read(spi->regmap, ATCSPI_STATUS, &status);
>=20
> [ ... ]
>=20
> > +	if (st & ATCSPI_TX_FIFO_INT) {
> > +		n =3D min(atcspi_tx_fifo_avail(spi, status), spi->tx_words);
> > +		atcspi_fifo_write(spi, spi->tx_ptr, n);
> > +		spi->tx_words -=3D n;
> > +		spi->tx_ptr +=3D n * num_byte;
> > +		if (!spi->tx_words) {
> > +			en &=3D ~ATCSPI_TX_FIFO_INT;
> > +			regmap_write(spi->regmap, ATCSPI_INTR_EN, en);
> > +		}
> > +	}
>=20
> [Severity: Medium]
> Can writing the cached en value back to ATCSPI_INTR_EN race with the
> timeout path in atcspi_xfer_data_irq() and re-enable ATCSPI_END_INT?
>=20
> regmap only holds its spinlock per individual read or write, so a timeout
> on another CPU can clear ATCSPI_INTR_EN between the read of en and the
> writeback when tx_words reaches zero:
>=20
> CPU0                                  CPU1
>                                       atcspi_irq()
>                                         regmap_read(INTR_EN, &en)
>                                         atcspi_fifo_write(...)
>                                         spi->tx_words =3D 0
> wait_for_completion_timeout() =3D=3D 0
> regmap_write(INTR_EN, 0)
> synchronize_irq(spi->irq)
>                                         en &=3D ~ATCSPI_TX_FIFO_INT
>                                         regmap_write(INTR_EN, en)
>                                           <-- re-enables ATCSPI_END_INT
> atcspi_reset_engine(spi)
>=20
> Once synchronize_irq() returns, ATCSPI_END_INT is still enabled while the
> controller is being reset or starting the next transfer.  Using
> regmap_clear_bits(spi->regmap, ATCSPI_INTR_EN, ATCSPI_TX_FIFO_INT) would
> serialize the update under regmap's spinlock.
>=20
Ack, I will use regmap_clear_bits() instead.

> > +
> > +	if (st & ATCSPI_END_INT) {
> > +		regmap_write(spi->regmap, ATCSPI_INTR_EN, 0);
> > +		complete(&spi->xfer_done);
> > +	}
>=20
> [Severity: Low]
> Can the ATCSPI_TX_FIFO_INT block above write into the TX FIFO even when
> ATCSPI_END_INT is already set in st?
>=20
> If a premature ATCSPI_END_INT arrives alongside ATCSPI_TX_FIFO_INT,
> atcspi_irq() pushes the remaining words into ATCSPI_DATA after the
> transaction has ended and decrements spi->tx_words to zero.  That hides t=
he
> truncated transfer from the spi->tx_words check in atcspi_xfer_data_irq()
> and leaves stale data in the TX FIFO for the next write.  Guarding the TX
> refill with !(st & ATCSPI_END_INT) avoids both.
>=20
Agreed, I will skip the TX refill if END_INT is set.

> [ ... ]
>=20
> > +	timeout =3D msecs_to_jiffies(ATCSPI_XFER_TIMEOUT(op->data.nbytes));
> > +	if (!wait_for_completion_timeout(&spi->xfer_done, timeout)) {
>=20
> [Severity: Medium]
> Is ATCSPI_XFER_TIMEOUT(op->data.nbytes) too short for small transfers?
>=20
> ATCSPI_XFER_TIMEOUT(n) is defined as (n * 10) ms, which previously only r=
an
> for DMA transfers of at least 256 bytes (2560 ms).  For a 1-byte transfer
> such as a SPI NOR status read, msecs_to_jiffies(10) evaluates to 1 jiffy =
at
> CONFIG_HZ=3D100; calling wait_for_completion_timeout() near a tick bounda=
ry
> can expire in microseconds and trigger spurious -ETIMEDOUT failures and
> controller resets.  Enforcing a minimum floor (for example matching
> ATCSPI_RDY_TIMEOUT_US) plus jiffy slack would prevent premature timeouts.
>=20
Ok, I will come out with a better timeout value.

> > +		regmap_write(spi->regmap, ATCSPI_INTR_EN, 0);
> > +		synchronize_irq(spi->irq);
> > +
> > +		if (!completion_done(&spi->xfer_done))
> > +			has_timedout =3D true;
> > +	}
> > +
> > +	/* Reset the SPI controller if the transfer never completed */
> > +	if (has_timedout) {
> > +		atcspi_reset_engine(spi);
> > +
> > +		return -ETIMEDOUT;
> > +	}
> > +
> > +	/* Reset the controller for completed but truncated transfer */
> > +	if (spi->rx_words || spi->tx_words) {
> > +		atcspi_reset_engine(spi);
> > +
> > +		return -EIO;
> > +	}
>=20
> [Severity: Medium]
> If a stale ATCSPI_END_INT survives a timeout and completes spi->xfer_done
> early on the next transfer, can the truncated-transfer path return -EIO
> while interrupts are still active?
>=20
> Because atcspi_reset_engine() only resets ATCSPI_CTRL without clearing
> ATCSPI_INTR_EN or ATCSPI_INTR_ST, a delayed ATCSPI_END_INT left armed by
> the ATCSPI_INTR_EN race in atcspi_irq() can fire during the next call:
>=20
> CPU0                                  CPU1
> atcspi_xfer_data_irq() (next op)
>   reinit_completion(&spi->xfer_done)
>                                       atcspi_irq() (stale END_INT)
>                                         complete(&spi->xfer_done)
>   regmap_write(INTR_ST, en)
>   regmap_write(INTR_EN, en)
>   regmap_write(CMD, opcode)
>   wait_for_completion_timeout()       <-- consumes stale completion
>   if (spi->rx_words || spi->tx_words)
>     atcspi_reset_engine(spi)
>     return -EIO                       <-- INTR_EN still enabled,
>                                           no synchronize_irq()
>=20
> Returning -EIO without disabling ATCSPI_INTR_EN and calling
> synchronize_irq() allows atcspi_irq() to access spi->rx_ptr or spi->tx_ptr
> after the caller has freed or reused the buffer.
>=20
Good point, I will make sure the interrupts are disabled by reset_engine().

Best regards,
=2D-=20
Beno=C3=AEt



