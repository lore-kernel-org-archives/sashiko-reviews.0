Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872484;
	b=urP+RvT0EWSjZ2lj3Ou/9kTvcf9V2Vrs0JIbuj7mMn+mmvgT1LVEqh8tMPKPk5Z22g8/
	 yqtzzztjQfgmLTQ02slyu/Ygw+D+BdJ2UyH0xwW1Pq7RtwBAhQL2iDrZmI/RiCCZBZ64t
	 y8mpGliPX3uHPcMtN9h6sT/tBkOjkdCkARpTgR39Ry8rivxxffasBAzTUtSXodVHx49M0
	 tnZzVPWbb/Eir1KA1vUT7tyY/XEvz7X9O1yb9kVy6xUWz2DuqiLlt3WVy2EQZewJXjR5N
	 /t29hG3LwPsXdVbrD2f2lP9Rc1RAz+YgF06zR7gfZrnBMFUsC4qT29z6Yv4xHWZ5ELA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872484;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Zb4j4wbgGq9vicdFqALl+4hiwODmrQQjDpPsSnT2Zgk=;
	b=Rvisd1wQ8sj+N/xv+/TGh2qZHTu2p/W+PlgLkTpDW8urzvmzhbMETDxC11hL+w18eMQ5
	 dDsC1A7thvFe/1JkHLNykMwZRhjwVlAn23Pa6A48T8pmObFf8wnF1sw+sN5HY0HRNj21n
	 v+pYk2DwBAANrOoWB64tou70BmGUXyMOwcQ+202K8eVissVD7qqsPr/vZk1gdAptkryua
	 DhtBZQhPA9/qWHyCWjjiNYNAljc4ZrFYXCiT9wxFJ/jPA6o/+hm66rwHdA2FPVZ1Qlkhb
	 7a3fHQUutb02Vxv3IaB8ZRSDqk5EcwwbcIAzwpG+zxyIvkOXRnYqxfxJus0Hcyes1hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b5acgl1R;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294DF606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 17:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294DF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b5acgl1R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D47A34E41A76
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 17:01:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A944F60360;
	Mon, 21 Dec 2026 17:01:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E3648103C1963;
	Mon, 21 Dec 2026 18:01:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797872481; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Zb4j4wbgGq9vicdFqALl+4hiwODmrQQjDpPsSnT2Zgk=;
	b=b5acgl1RohnJoen4cC6OokXH0jPuOy5o3FukF5GNpDsvXSuBHnNKI35ykXWIHsdAJpnaJW
	ThjA/ifRg21a2kxsepX2oYd51x5p4Thj8NEeja98I/E3n3BZWD6tPnIJaFHF+XU7yrIVmv
	ItZYFjXhASeVrzCvmjhT8inRrO4uAxoAFQKj7hZLiHIoCQl9VNERZKdtxl1q7zHzcqH+cj
	lBYPW+YMW1IJ67i4Pg7a9VnaPOh7I7ih2Ja/IBSV3lbas5a0br1wk31KBKAXCR16cVZcn9
	1zmfTruNwjIz2hXqc5bzI71BXmK7ckBxNKjirZrPL0aHyN7RrIWBpDVjoZlT4Q==
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 18:01:19 +0100
Message-Id: <DNQKLQYH68WT.2Z926ABSFXQ9A@bootlin.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 06/21] MIPS: BCM63XX: make the interrupt controller
 locks raw spinlocks
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-6-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281661@kernel.org>
In-Reply-To: <sashiko-outbox-281661@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:10 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] MIPS: BCM63XX: missing Fixes trailer for raw spinlock conversion
> --
>
> commit 1cc7cd24662eefda6091dcac9ffb5342912d1f6a
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
>> MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
>>
>> ipic_lock and epic_lock protect the internal and external interrupt
>> controller registers, shared between the low-level interrupt dispatch
>> code, in hard interrupt context, and the irq_chip callbacks, called
>> with irqs off.
>>
>> On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
>> switch to using raw spinlocks. Critical sections are tiny: they access
>> a few registers.
>>
>> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> [Severity: Low]
> This fixes a wait-context locking bug where ipic_lock and epic_lock were
> defined as sleeping spinlocks despite being taken in hardirq dispatch and
> irq_chip callbacks.  Should this include:
>
>   Fixes: 74b8ca3f3160 ("MIPS: BCM63xx: Protect irq register accesses")

NAK. This is a bug fix only on PREEMPT_RT=3Dy kernels. But MIPS doesn't
support it, so we are not fixing anything here.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

