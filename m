Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415551;
	b=mAaxcGIBP8+wrH98hagQ9H7iZQ8X/z++MAw2hVmhYEVxWQbo5QCQ7jQEsKBHF4hFIAql
	 yI7aQYiSE/OnhH25+Z/KmHcK06ED89JQFrlaIqO02PG4BcWIoCw/vxPLEeGdfi6M2tT5q
	 uII4yR4AdPiewDJuWmJ6Xz6FXig6t8rDRf0TPDzf5CAdnhjWif6Gl3UaqDG4NNnJxk53M
	 9V4yv7OrLTx+9jhMgxMvSVhhiA8TbQroMJ4qFKanCtEUOfUa5hZPWijbpsDnX7GWXnfYA
	 g3wIGTqlLGXg3p7zQpa2mTxDsyV9bpRW6oiikTEKvezPyC8Yn/agWMHGXiVr1+W6JMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415551;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=GhM+o9MJUhwwTt4MaEh1Rf1z3tI2NDy+3rZ1RY0jUlQ=;
	b=IBh8eHQrxlqhqKTB4Hsp0Ug/cTgWKekR9lp/TajNmxzZgvPwzkuMungGfmi9quaGqJ/i
	 QlkGKgA1yrvU8ibjifHfa+KOH3K6kyIdsLHyzSwonKRqTl4wC+en+D/hchQee37rptLFu
	 SN1tgaMGyBoEK8GRw+7Zo8Mea7Fh7YN7LnhMS79QMLTLgIMb80KTguysF5tBy5lzYahJw
	 UsL7Zoy2Bc2obPjQQVjHlFLZY4Afvcsw/YtQHsCy/NudoB6CK7pFb9ZCOuodeygwzk9Tw
	 eARhaD0dLelfgvdXkxgNjqPuGunu9NtzuutRzvWftvLQu6Gttlwzlev18DGhWsD+JbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pg6dZW5k;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F9A606A6BC
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F9A606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pg6dZW5k
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 78A824E419E0;
	Wed, 16 Dec 2026 10:05:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45EBE60887;
	Wed, 16 Dec 2026 10:05:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D2ABD103C1EFD;
	Wed, 16 Dec 2026 11:05:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415548; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=GhM+o9MJUhwwTt4MaEh1Rf1z3tI2NDy+3rZ1RY0jUlQ=;
	b=pg6dZW5kuXmm5jT1yosKEbZ4uC20F1TI+wTiG1I8qbv9nmssBNma0uZQS1FTGiOk1eCxh7
	lS2dYhuHi6M5kzthwIurasAzX66pHHBFL6mkWhls7LUohGaJkndMCqfsBYQS8BYiku1Y6H
	xZ8gN6xMECG957N9t2wFJRNnr5WIZUDdSOR5SjPKon+i4IMeawzv89r6vwadXzx9qpKF3m
	f8/6rd4dY6d5H17+tsUiIp+TZz+pgJdbhojmwvyVWpoH3jSa+Ma7D+EeQ65ZiLsPbi0Zn+
	M4fm5/r4HhaxaATWwpXwdcurs/EV1afqkGqQMKpOFynASFhR6Kt99iu5cp1kCQ==
Message-ID: <de3619f6-ff76-4716-ab31-9348c22772f2@bootlin.com>
Date: Wed, 16 Dec 2026 11:05:46 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next v3 10/10] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
 <20261215-feat_tps23861-v3-10-a6c9edeaf9e8@bootlin.com>
 <sashiko-outbox-272678@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-272678@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/16/26 10:50, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: pse-pd: tps23881: regulators enabled before reset GPIO
>    acquisition
> - [Medium] net: pse-pd: tps23881: active PIs left on at power-off
>    without reset-gpios
> --
> 
> commit bc73092c153219e303392cdd0bf6758726acaac7
> Author: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
> 
> net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply
> 

...

> [Severity: Medium]
> Should the reset GPIO be acquired before devm_regulator_bulk_get_enable()?>
> With this order, devres LIFO teardown runs tps23881_reset_assert(), then
> devm_gpiod_release(), and only then devm_regulator_bulk_disable().  On
> controllers whose gc->free() releases pin drive, a pull-up can de-assert
> reset while vdd and vpwr are still on.

I don't think that's an issue.

> [Severity: Medium]
> What turns off active PIs before powering down the supplies when
> reset-gpios is not provided?

Nothing, and this is intended. There are cases where we don't want the 
power of the PSE controller to be powered down. In that case we also 
don't want it to be reset.
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

