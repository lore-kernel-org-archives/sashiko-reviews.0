Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871909;
	b=UpJ+tEPYFibj4vAjmO4/S3D5ZVKA5h7aH/lnP/Er4wgt0xPKucs9abWI51Y4Q3o/FVZV
	 DA3U5Ahtf5eF6swGPPEkz5VcuHLF6nBWsSfOG4+iORCiiG8ok57NcVOsFzkLav2+sJkbU
	 w2rgfufucxzjYoy9FljO6VpUyvD8xBtVBpqKOntUy6s+F4WnJfFO9NxhBt+kdc1M74XuV
	 tQIFqD4r4GpqzKuqHzO8xWoDSrCNr9qNzi+LwOgQWZmTrTC1xZRJrYq46+lsPeE3O5dHl
	 gDoz6g4fsfTcveUiD9OvEXk7I+V7E5Hi8AtkhF+QtXyB9rJExtnGQtkudFlzf3LcWIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871909;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To;
	bh=FVDO5rsUjLBPOHCdyj9W16N+ToMFuE9JCWT+36ASMiQ=;
	b=P38eozSfiDtkFiRJ56rHPcln6s43EXsBWu+Us0vGbDDWeTqVp0Iwa0X0Y61um/Scxa/C
	 SKsvKn//k1Jyy49QBwrQD8b4INVBC4ssEHv+T1s3YHeeGDqT1oxbQNyZzvn0yrPUElpEN
	 vaoFRTFYuupPTnFuvFEOw8lBVrpv4OZjzu/vHZO5z3A89FGOuqCrZQ3NMwaSnva10K42e
	 PqA9CWQexlZEVgXEHSXHMURF2XCRHZ8wQcYBiiUmIAZDVGKhJovLiFfNL7ekum2sNDTn9
	 GrFDX6R0WMa4A8f/58YLpdCKdz2fsmYuMqIVs4Rbc+VRpsTewmU93jItj2C35yOezWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pi5gC0IB;
	arc=none smtp.remote-ip=91.218.175.130
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFB1606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 03:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FFB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pi5gC0IB
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=0/SCTqkVYsqZRc8gDvJqc/7z7SxgQRyTaQ//zOiFR8Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871906; v=1; x=1797476706;
 b=pi5gC0IBnsO5IbHcebaimL+2Vp5QXk9MzhqPMESSjicakkCzRsJs5sSairts/y7sxEJOJtJm
 t0b1QMIQO5uCGaURMqezANHR6axya0WHWEd/96JIjbRg/1yMBsO0sHtA793Bdqjyk7y3hWLZPZw
 nmobYe7Ief09iz7h3dSwNezg=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5a64c670ad26dffd;
	Thu, 10 Dec 2026 03:05:06 +0000
X-Mizu-Trace-ID: 5a64c670ad26dffd
X-Migadu-Flow: FLOW_OUT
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
Date: Thu, 10 Dec 2026 11:05:02 +0800
Message-Id: <DNGPXG9006R4.2Y0F8XFR4XAD6@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
From: "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.21.0-146-gb5c16ebe1835
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev> <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-3-1412e6c93649@linux.dev> <sashiko-outbox-257307@kernel.org>
In-Reply-To: <sashiko-outbox-257307@kernel.org>

On Wed Dec 9, 2026 at 3:17 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] riscv: dts: canaan: missing Fixes trailer for K230 IOMUX APB
>   clock fix
> --
>
> commit 42d1393d20d25694f0b2eaeb826fdf741c91dc08
> Author: Ze Huang <huang.ze@linux.dev>
>
>> riscv: dts: canaan: Supply the K230 IOMUX APB clock
>>
>> Connect the IOMUX to its APB gate so the pinctrl driver can keep
>> registers accessible after unused-clock cleanup.
>>
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>
> [Severity: Low]
> Commit 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230")
> added sysclk without supplying K230_SYSCTL_IOMUX_APB_GATE to pinctrl@9110=
5000,
> allowing clk_disable_unused() to gate off IOMUX register access.  Should =
this
> include:
>
>   Fixes: 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230=
")

Will add the fix tag, thanks
