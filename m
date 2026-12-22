Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938130;
	b=AzYnlXA/vsCh0keI2sDuvQ6oOuS5S48dDZ49cOE0osa4cWNs5/3z2SaJldnY0LFg1cad
	 JXOlD05eZ1k7B9jBFsGLORQQ4XyijZkONXrBLZicSb0wEeQKqw2xNBiNXvQFEmr9iHe5W
	 fm+4DhTTLT5D+kysn4gNdtmVxwkiChTFvzvWXv/EDrqx/e10npIMrwvjvhxpf8fWyxeBi
	 5eHRfyRgC0HKSNPcDjN+JEIKrl+0wspUlwAKgKq0K7w0nJNvTY4XwdDlptwTfhQ2Ny0x8
	 p7t6yKbkjJwahvcMIvhtDfUD/UY2CICasWksoCu+aQhgorcVK/IrUtXGStemficPhCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938130;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=AXq5n0kwdrbJakIV02Tf4P9TxYW/Kw/ZVv8iuOKZt4E=;
	b=M2F9e5i7Jbsnvd9E7TTCDC6Dmv42vM56lYhvGz7iUn+gKU2w3qtw/bICTI82u/sGuDhC
	 wXmNaUa9zrNkowOT9KC4HuOgTxoWGdbM0QXugtQiFUMQ7uPwPnoeW+uS43x/vHFQAtgts
	 T75+Dy5OXoDPC6mW9cXqN00e47EdfXZdDMCXdMl3DcUFUKPJzzY2iCnPIlZDvBd/y0iEy
	 VV/V+KVfU1PotxG+wnAwmcKt4faxbQxCjgJeK4zEiZFVBKPr/wiBjYmzNEFq8VbF0bNNb
	 nQGACFKspuPm6ekt3GHDV0t85Vwxm2cLGPBzueK0rk0zsrIM7lYCukiRNtf122uTeWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H1RdoVn5;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC715606A334
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 11:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC715606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H1RdoVn5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 28347C072BD
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 11:15:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BC161602E5;
	Tue, 22 Dec 2026 11:15:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8F967103C1255;
	Tue, 22 Dec 2026 12:15:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797938126; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=AXq5n0kwdrbJakIV02Tf4P9TxYW/Kw/ZVv8iuOKZt4E=;
	b=H1RdoVn5jQiXCEbQ3F4uFdoZ06YmNsChqiB/6nzVanLzn3h3J8Rz/20tsivKQB0G+m9ByM
	ESBctw5K9cuDuAgppk27saN/4MX5brZ1fNx4bjaOmYFDMIFJShMjZa/6tZsIL/hxFxxuDn
	1Sfd2Ii6PS71npADji3vF6uDQ7qxi3sjb6j9lVg0tNnC6PLHu0Icl+KlLLuigxDwdC+XUZ
	ccnK2vCjv5Rf9cJ72FLv7fyenf1jXMgl3oE3Uem0Gb5Mm7XFzJz3QV+C10sjaHfOwZG9Fa
	ofcqCyoNaS2QdCZ6DzlUSkCXiY7FUNZcIbek3oKq8fACJkZ4KfL5/pUPZt8KxQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Fang Xieyan" <fangxy@xiaopeng.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,
  sashiko-reviews@lists.linux.dev,  linux-mtd@lists.infradead.org,  "Lin
 Qiaojie" <linqj@xiaopeng.com>
Subject: Re: [PATCH v2] mtd: rawnand: nuvoton: only check BCH status of
 configured ECC steps
In-Reply-To: <sashiko-outbox-284172@kernel.org> (sashiko-bot@kernel.org's
	message of "Tue, 22 Dec 2026 10:54:33 +0000")
References: <20261222104338.96842-1-fangxy@xiaopeng.com>
	<sashiko-outbox-284172@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 12:15:21 +0100
Message-ID: <87v74l7eie.fsf@bootlin.com>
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


>> Stop the inner loop once j * 4 + i reaches chip->ecc.steps.  This
>> skips the unused status fields and is a small performance improvement
>> for this uncommon configuration.
>
> [Severity: Medium]
> Is this commit message accurate in describing the change as a small
> performance improvement rather than a bug fix?
>
> On clean reads (status == 0), ma35_nfi_ecc_check() already skips the
> inner loop via "if (!status) continue;", so the added break is never
> reached on the error-free path.
>
> When chip->ecc.steps is 2 and both configured steps have correctable
> errors, the previous loop continued to i = 2 where an unused 0x00 status
> field entered the else branch and falsely returned -EBADMSG.  Describing
> this as a bug fix would also make its stable-backport relevance clear.

Ah, that's right, previously this configuration was not working at
all. But actually I am wondering if that logic ever worked. Any time
where there would be error-free (0x00) bytes in the status register and
at least one step with bitflips, we would report -EBADMSG. So this is
very wrong.

Sashiko is wrong on one aspect: it requires one of the two steps to be
error free and the other to contain correctable bitflips, but it does
not matter, the logic leads to a failure.

I believe the fix should be slightly bigger than your current proposal?
