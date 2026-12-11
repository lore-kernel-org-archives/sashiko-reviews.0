Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960242;
	b=0IUAE3PbknKBnqWYqaG5okoSZgIRfS3eoWmIdNGvCqBN4ON9fSLEcMSxhGleI5wp0rWn
	 wseMIXApfknINAWz9NFQZk++MLGkTrEan8KWNeJHDu81wsMjj/gm7tTAouuXtF2beH6Y2
	 Q/rkwW0PU/vWR1MmlHgx5mjfFfBMrVMGGomEGIv8wbVMqHuQKA7NZ/OWTeVBfiILoPU12
	 30Df+gFlUnYwmbR54oOuRYQ//QJBZag16xQNCyB9lsoL0nvBc+0m8hvIXKSAafX+a2i39
	 SbzBPq8XogAD/NzIQ6AlJXJbxwFc8poewqFMS7vMchFG73Jw86NERZM5ccEd57ySExw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960242;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=Ob2QcAIhb3ojpL3dwFdG+O7oxeyk3TWgU+IrRaB1G2k=;
	b=eXLbcDrQuh1g+hb4Fn/YOIUa5uHI7udp5uLjUZplFZh04S7yKK/dYGEXT3phoMkkDE4L
	 qiFoVlfVEOljoNcxe/F7TynI1Rya72mpN9hkMQ4mEIn6SMGw6uEI/KoMt9q165+FlKLcW
	 0LDy5hDHNC7oGUlwAxUyAX3933iGmRaBVlsOo0OvTsxokdzxlxx9EMIm0tfDy0TNRcLzI
	 TTgX/rI4rTbthyyt0sTK1B4GD2WZLFXZK9R3/QNILdBfRfsTUow/3TNrYWdUfMWBRQ2gE
	 MPB/b239e9ioxcAa3FX1o1mUKI9h9Q60vred72/LAejD3N2IvwnUoZ9jv9ubvbBF5Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5i1T1vj6;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D280A606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D280A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5i1T1vj6
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id be7BxeDbuX1kwbrRbxEkIj; Fri, 11 Dec 2026 03:37:15 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id brRaxjmrFhDA5brRaxJXVE; Fri, 11 Dec 2026 03:37:14 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b1b6fea
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=N54-gffFAAAA:8 a=1XWaLZrsAAAA:8 a=dz8BGjyFh5JLPOuFv_cA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Ob2QcAIhb3ojpL3dwFdG+O7oxeyk3TWgU+IrRaB1G2k=; b=5i1T1vj6H3TWyX9JodvI7t1JsY
	KU/fhk9qMjkFMLmFHpUUH/LMO2vqa12ZHJFJmpgx2uYEujSAwF827t8c8V++kwKQ0H9qOl42t1CV4
	TCMubVEj6hRDEjk59oZ7VZkOXMfX5XQ8rPYyErN0ehZtBPYaLcakGZT4D8WxDgDir+y7JDjsZI1Nq
	gG1HA1a3eZFfzgu1uDB6t6NKkv1aELsGboNdxxV82YLMb82XnymxD9I1oVxP3CFormKaYbdPXXDFL
	BjmY4hJtp8Wilj2wNr/IZd3/HtIv+SfVQAI0wClz14TsUvQQV0qmF00Bk/LlLxTOc+qPmN+yw+2wX
	uIRqumew==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57318 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbrRa-00000000IIo-0qcA;
	Fri, 11 Dec 2026 09:07:14 +0530
Date: Thu, 10 Dec 2026 19:37:13 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: sashiko-reviews@lists.linux.dev
Cc: Bart Van Assche <bvanassche@acm.org>, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Message-ID: <ef4eefea-727c-44fa-96e5-2f6c2fb5805a@roeck-us.net>
References: <20261211031744.1496331-1-bvanassche@acm.org>
 <sashiko-outbox-262482@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-262482@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbrRa-00000000IIo-0qcA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57318
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfK6WZ49hlXNMtoq1SFRti0YukJSLbx2i8yW9Dgvst5I7Z4p28w4JrpAlYww+diiKxtnhVZK/rVb+5W5hwKtprNdvCYklA9x8T1dmPxFmLrLqUrH3rh4B
 QlOe1vi8bvdbP89V1npUx7F/Hds1enJYuh65yX/iLXps2+bPHYT20O2K103gXNPX4tEElFPuog0ICvwSa5iIDfaaL+QLDVFpe7REPKIIsqLzhO3Q1H7zMNZI

Hi Bart,

On Fri, Dec 11, 2026 at 03:25:19AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: commit message has Gerrit Change-Id and Author/Sign-off
>   mismatch
> --
> 
> commit 8d32d944f3a81a84b0d305a5fe91024d57abf327
> Author: Bart Van Assche <bvanassche@acm.org>
> 
> > hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
> >
> > npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
> > formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
> > module loop, and passes that pointer to devm_request_irq(). Because
> > request_irq() stores the `devname` pointer directly in `irqaction->name`
> > without copying the string, every loop iteration overwrites the buffer
> > and returning from npcm7xx_pwm_fan_probe() leaves all eight
> > `irqaction->name` pointers dangling on reused stack memory.
> >
> > Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
> > dereferences those dangling stack pointers and exposes corrupted stack
> > bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.
> >
> > Remove the stack buffer and allocate a persistent per-IRQ string with
> > devm_kasprintf() inside the loop, returning -ENOMEM on allocation
> > failure. Because devres releases resources in reverse registration
> > order, devm_request_irq() frees each IRQ before devres frees the
> > corresponding devm_kasprintf() string on probe failure or device detach.
> >
> > Developed and verified using Jetski (KUnit KASAN/PROVE_LOCKING tests
> > on x86_64 QEMU, plus arm64, arm, and x86_64 builds with W=1,
> > KCFLAGS=-W, sparse, smatch, and arm64 checkstack).
> >
> > Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> > Cc: stable@vger.kernel.org
> > Change-Id: I5f234f7ffe0ec9cf924ef1d691f0fcafee4c0edf
> > Signed-off-by: Bart Van Assche <bvanassche@google.com>
> 
> [Severity: Low]
> Should the Gerrit Change-Id trailer be removed before upstream submission?
> It triggers a checkpatch error, and Documentation/hwmon/submitting-patches.rst
> requires patches to pass checkpatch --strict without errors or unexplained
> warnings.
> 
> The Author email (bvanassche@acm.org) also differs from the Signed-off-by
> email (bvanassche@google.com), which triggers a checkpatch warning and should
> either be aligned or explained.

I could take care of the Change-Id issue, but author and Signed-off-by:
must match. Please fix and resend.

Thanks,
Guenter
