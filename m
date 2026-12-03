Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314195;
	b=4szfzqH9PwuuS+NtDWmUKdGvGWlSwKUxaJmTXFRJ0aRYHXqg7URTQpeXRt2hJ5FNihix
	 5nFqfbcQrEMjbQDvoylwaJ8YhJTNoY4z4GQz4lJyf9ZPEN6jtqjM0GQyglXdDXJtKAlqM
	 uLHk6BBwZl8EF6uJR/HnmrfbGeNBJ+i4Iw7Y96Kc+2c68rQwsxmWRi/iJVXZ77w6JgXhB
	 WNTAU39VFTg2SE4687CDEk1cK/kbgZyZ8MGdSEjDgfzgax1C8w7Pq/QASknPl93LZW/b1
	 1hWufI0by5iil7XmkFAXn5paFkg1DOJ+/UrYPgrRiMBdKnzAHXSgXYakQlxK3SOY4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314195;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=i0sXxe041E7rJ1SdDgETS2rC0Z564nF254qnrydg7Zc=;
	b=gpiF7egzaYQFSHbqSiSNN0Cu565eXG5vW44Pd2PYcHsCGZ2k4PKju/Ih9fop7CO6+gVq
	 6nn5EZuYlprIb8QpD8i/kRf3vR0TtSoRqZq8TZ/m9m7U2ple9LUKzjzHI7qRfbtcyq8Aq
	 MbbtBwIA5E2XEFaHulxL2YjmPnSI/s4TjgvBQrlffBwz025AbRWFG8ysd/a8UOHEIrH1K
	 4zMPkGympvwrnh2k37BYkjk7ykdNUfCEIN4m5RCwwfQ44PuL9IfTESqrQpOq9j0r1yn9j
	 zvuKRuL3C7QnqQ5Mjouy+TDRcmNDddmHhqsBNEONRa+afiInFqcLupjc/+PVZet7fYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=k0dQb0Fl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Oh+FL1ja;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1205C606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 16:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1205C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=k0dQb0Fl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Oh+FL1ja
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.phl.internal (Postfix) with ESMTP id 3C2B5138020E
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 11:09:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 03 Dec 2026 11:09:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796314194;
	 x=1796317794; bh=i0sXxe041E7rJ1SdDgETS2rC0Z564nF254qnrydg7Zc=; b=
	k0dQb0FleUdCbweGs+OquOqsx7s7l3WnmINqUIPct/y32Kb+Qr6Xqr6zRcAYOYSQ
	evNpeYlNb76lpChZXQKoieGRbJTbTTiWFSDb7ilTkeIQP9hFb8bvnktF6PcB2BRx
	BAOVjVzRhZEpBkOV5tvMijWMQEIybDaLd6ogo6ppcmFvzxm9f0Z1QabojolENIhG
	ESBPJYXEocDr4dMla1tq7z9IvhySx5ELPol+4xJPMPBHuD6VaYPj80CqqIpBW/n5
	u7rauFizjSUdcopVdfTAbjNhhgnuEZfVqAtyesNngjUzA/yB1hSqRJrNM/dvSfzG
	tdSKuw0H4E7+eInaeXQB4w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796314194; x=
	1796317794; bh=i0sXxe041E7rJ1SdDgETS2rC0Z564nF254qnrydg7Zc=; b=O
	h+FL1jaKmZd74Fkqv5XH1RTRb8kyLXsWGffgPcR1k1B6/6km0inqxkHLCVKrYC1C
	skhfMbmcKlGkadp8OzqXiZON3O/xwiViKKTE+UNE+1XnWC5ABamNZm2vhy7zlwsv
	YTkysgjxvK/FJewW11nCab0+7u0vTAXOj8D3HC1URNtKLF9jSUvSenjbebmLCWIA
	bw99YMKZ9nuSzLXw+kxf72ru+/yfwlkxqPESYgAbg/KW2hkyUbfqOWb9deI+swHN
	VUcF97JqwsurHvnGT2cIplfw2i2dgYYYNhRRh4OQ4eEWbYNrx9LH/wyvohcS+YFn
	W+ZnXVq4idjyyq/dijvsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796314194; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:LxB1k6k6i14U4nw4h+jUSAVFJzMDLItblR+u8/DLXmwP3G/
	vDCMDIOZFQphr/56nNx+VTwg0493qs+PwKs1knVYF0qyPbPmAKi+Eqey9BH+2F0G
	64Sv+tM56XExyGCfGllwQFh8TdTbMLMRMGxkv9dtI+5aMq/KNn2v9rIQ55QWiTxP
	iKtiNw+RkRljqYInyztc2IiksfAImqBijL8Y+bCLd7IfD914Qi/pxcC22kHVfiaK
	FyhSjpTaVdVElCy8gEhMnRRtZF32Bad9kWaiduihwibw2eYaTlHM2VpvRyIWU/kH
	yyVQ8nhySFGXqIe6pSi1p+IvLCatjCngF1DShXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:W46vTqHHacllxzoxrD8FT0kWdIr7ZuVKuwKR0Hd9g0s=:i0sXxe041E7rJ1SdDgETS2rC0Z564nF254qnrydg7Zc=;
X-ME-Sender: <xms:UpQRazqFp_dPU8pkfziq8Isk2jV-IdPJvUAhllbOUHumEBG5XpOU6g>
    <xme:UpQRa1BMhh9nm2OfW984m4Zare3_8KOMgYDx1Ic4sqE-B2pGWuGwnfZlnHTZ6C3Fj
    qvFRNJueQf8M0DTGhcrHIw-CDC0zODOvGE2yxhbVN-sJBt8oemAXmL_>
X-ME-Received: <xmr:UpQRa1xiTM0CF-PAEWnKfrnZrON1aQG7cSpC9ebfxCJkIsxiaRi25fpSuqY>
X-ME-Proxy-Cause: dmFkZTEmbmnMCjPr4lNylsXAGR7VgTNw5LPstguKAF6NY4oJDGPAS2xohX8Wdqxy1fnPwL
    IImbQg0yiDQGJJR6aPfsAp9U4gzKSNZinmJQ4JKWDWMso5IANwg6juYDb7lKLsxK8f872I
    SXiqPwYMs1KfqZHxyqbjALewkI7yoLo6fzfdU2wehWgn5UbHaNzQy09iwiX8wC5/zk7Y2T
    7Du1tcukrNpJLY/GTdoGfdNppzluFeHSwBppTlfHQ8p3D77+C3Om/kfMPOUFpAAmPbKFR5
    a2wumR8r5Zv7xsUUFJM5Z06XZMi+p1oduYwIDFghCoWzydSvm9KnT/5CkkrXATumTaPzGZ
    t9eHrJP7DvLyCr8dIXm9mUXkjvISSSCyWiz/l6YfjE30EPz9QmEf5DGpGnQYnZ7/WjPPG/
    +U0LXNltuaq32ejW23JBY3EYjhAFZA2Eq2kncEK7x9p0ao5YlKQgmik+uEC65ArYgFqv4Q
    i3wFvL8Q+IRkCgJ5F6WxyzMllmHcQr4Ted7P0y2+pjlSkNguWVMmXNROZ/Fg9oq1wS8f/g
    +R2LmfBmQwSjQlEMFRwuezyU3XVZqCPzAokv6Omh3/7kZtT3srepgZCq97iI2KrM29K76e
    6iefywhgl0yY4i936gLK/7OUInKsaFTTEYgJ4yW9tACumX2l4XG81D0gz/bQ
X-ME-Proxy: <xmx:UpQRay1l-Gl13yhnvzwF9pGvTdlDAQLuYt0lqqA6Z8pW08CEnCFndw>
    <xmx:UpQRa1zw1CMxmekrYqXfjLAAndu5DHuwFtP1MFz3_mI487iBoUfbQA>
    <xmx:UpQRa5HTITYSFT05MUvyFKLnvzxztuffob6Lsxt9pn32kwg5BWD27A>
    <xmx:UpQRa4a6dIqMLFc0aALBMnTB0cAVdO2VGzYbFX_k2L707EGX_A3RnA>
    <xmx:UpQRa1Dd0kmI5_dilSmSQpZ0JqovTg8V3oL6fdJWvxxjouCoykf1XFXH>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 11:09:50 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: sashiko-reviews@lists.linux.dev,
	devicetree@vger.kernel.org
Cc: robh@kernel.org,
	conor+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: Re: [RFC PATCH v3 2/4] arm: novatek: Add NT9856x SoC support
Date: Thu,  3 Dec 2026 16:09:42 +0000
Message-ID: <20261203160921.276c1e52eadf.evan.zean@fastmail.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <sashiko-outbox-248148@kernel.org>
References: <cover.1796311961.git.evan.zean@fastmail.com> =?utf-8?q?=3Ced7f3?= =?utf-8?q?15745d79e3f223fb8a62c8babb0d2ba9e3d=2E1796311961=2Egit=2Eevan=2Ez?= =?utf-8?q?ean=40fastmail=2Ecom=3E?= <sashiko-outbox-248148@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Should ARCH_NOVATEK and MACH_NT9856X be placed in arch/arm/Kconfig.platforms
> instead of creating a new arch/arm/mach-novatek/ directory?

The device tree in this series describes only the boot CPU, and the
interrupt controller, timer and UART all use existing drivers. That's
why mach-novatek currently contains only a Kconfig file.

I chose a separate directory because I expect follow-up work to need
some Novatek-specific code. For example, bringing up secondary CPUs on
a multicore Novatek SoC may require a SoC-specific startup sequence.
Trusted boot may also require early kernel setup if the firmware uses
a Novatek-specific handoff to Linux.

Would the ARM maintainers prefer to keep these options in
arch/arm/Kconfig.platforms until the first patch that needs
mach-novatek?

Thanks,
Evan
