Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960193;
	b=RZccbT6IQKXE7f1dN4c7iG62vblDfU7tAnCLbs5nbEN0ssPpfezBQCo4mwggnQwnQAa8
	 3vP8d9Cs5XrVADS7PlZfowCLMiHonByPwFnLn0VDVf9ZqQ2+3J9E9DwaroFL3eOU8/teV
	 fKTORpu/rV9AT1tTdxrQX+SledjO4fqQwnQCqeqsPTlNH15qpOEN9Yeejoyn2brqk1NHU
	 O+Bn5lmEfGCqoi9Ib9QVDMOFtO2MRuheeQRJcIZrE1YpucOg8H00Im4o3nv5UV0MHVw47
	 sQdax8GC2/S+eDWJ0GmMN/bN4MXObxjDXwk8B7aSXAOGIsxT744Mng+aOPnyDADb9RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=AXirMrlluvARsqxLSJLDbmOFS5gSS03nhOaxDb2TruY=;
	b=QSmzNIDt59RbAyMqHTOb2K7QB4avGE7RraZPtRp5ltUiAxSElCcwQBbj3G6k9Qdekbot
	 DNy4kcg62k0ibkEBjA3Mi8T+9cqeIxWjXN6M7Tgj1xZZ8RC/xuFK4eXa7gTemyLmHBvUf
	 9enVjddfNJOqNaUG+D6yVGJI8c3Il95HelTbwVAztsx0yYXxI9+di+XpdUBnc1D4IvhXG
	 ZL2PmMZ3Uz99xTW0I4vX9mC3wgJaxCiRWSwxGUbXaTF3QqD8/OmQtJqXzy4IRyhayDGQz
	 URriBuWktA5RFRukiNxAb0hFgeifHfnXt0LpM8li8KVpTDaCzKhKl8/uTo9DTCSZF8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v5iK1cZ9;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EC2606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v5iK1cZ9
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so3504907b3.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960192; x=1797564992; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXirMrlluvARsqxLSJLDbmOFS5gSS03nhOaxDb2TruY=;
        b=v5iK1cZ99DJ403stCqoMbIAvPdP9bFdO7hR3iGlY++oI3dEJow8DXXNF7LOAzBux8X
         eg8WleZa72iopvv3cEGze+Nfdfhd4geh0I7L6wAP9zdFyDH4sWZvfz8VpyYHFftJKKx3
         W+YPCaehq6LKM4XjSvg4cGqYaHE2zD1vaxHTU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960192; x=1797564992;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXirMrlluvARsqxLSJLDbmOFS5gSS03nhOaxDb2TruY=;
        b=xBMmufVNAfQa4tKWlo7HWPV+QbATDJ07fBHsvplW/RWrAkGx0ZiosxmCKtfcg7rFmJ
         zD4MIlOgHImuDvWlL7XvwgqUdxyppmFGHbp0M4hNfGl234Qc8WH6Hd5tDjbp6BPcMDro
         eMA8wqECYuE3pD5m1USOJ1UfY1elkCysLRxlongKRiHnLulZ7LPni0j/iYbkWRydp2qb
         1ztrHUw9JK9fo6AAENyS9FX7+6FxTGz3+XraUDzvLrOp4MjW5m9VyV0/n7VnoWxo+wx3
         BlCsAYV4EXukvxc8c5mhGaXcCHSHhb+BU5N6Or+831LbWhdKOWeODJcrs2HHoyFd4kiG
         4t3g==
X-Gm-Message-State: APuU4Z+9i5gDju/gOn1pgmtUdVkfadM1ujOpbteVs2gZMQs2X+q2AR+g
	xvKbPn2ywoZsmm5M98Kd9eb2J2GKbXmExGdGoW2PY0q4cIzjK99vZ9TcTzSQBhkxx6ksKC/jxBc
	ak+PMSId2N7qC
X-Gm-Gg: AZFdTZfbWQ3D+a50sSGqirvKhSBwmYsp3WgN+JxsVVuf09KRPfPrSTmmCMwpNYDI70h
	jWph+bKvXMPNRPBvBDZlwRYkG0nRC7bDFYUnca3IlRIqSsWuFVoQGDU+Q3RJpIBxFC0KIlWTNKg
	EeBZ0wyQRA6D7Z68fx6Cm0OL0RbQlYxCqXZ1U46hIUgiW2Qb+PCoYeF/+BfHhovehXxGsWIFNo3
	Db5wjALt8yr9FCF4Wlo+VB08JoM1xPh/8940PW7mktSVhs4i1PPVdRZUScq5zKljkVfwAgj8dHi
	rs6EWj3SiNetW3KnWQXUnUcwT03oux+h3/J75cYQPslOSFcregDPtrC09mvMpe2jlGJB+IK2D3B
	DOVnOCzFkwmPHCaW+Bb/tav35s3ZNsdwDLwEhyKSwUH5n/XhGBl2upB+CQPZowILVnGO+Cg72X1
	PFxiACsIkP3UM5aOSAhqxqUPcs/harg+3ncuQzpWMU/147imr2dTAHNn/7HLEsyXPoJ5jBMtu3T
	uqdz5cG0HV58VhXaSpl0HxnyjeLd041sXaSTGonb9UK8gYlhetVK1Lf9/z4uYakcxjRuA5SdjqY
	5IDjqEnl2eRCsMutweaB9ubGpVPuyCYZq4rntq2mb4fHY5kK/8JzEDtZD7pbnLgL/2HJV3hHNXf
	WgEOFJF+OYs+YJuc46jH75PhSaFHS8ZSp6i5klnn5H6FqbEHDicIwlpwHjWLsZMxO7QRX8xZLoE
	7hm1mvMUkh0R84SDWg7o5cGPE0jnM5zAnQm0QJMBo95h3NC2+3hKDw+WQ7sQw1eS1e1chd4h6rk
	pGQenyjz8PWPuNGX9U=
X-Received: by 2002:a05:690c:a602:b0:8b4:cd2a:b70a with SMTP id 00721157ae682-8b75eb27f34mr4943137b3.67.1796960191920;
        Thu, 10 Dec 2026 19:36:31 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebdca3fsm5126087b3.32.2026.12.10.19.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:30 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:27 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Petr Mladek <pmladek@suse.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Steven Rostedt <rostedt@goodmis.org>,
 John Ogness <john.ogness@linutronix.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
 Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 16/18] printk: docs: Add comprehensive guidance for
 per-console loglevels
In-Reply-To: <sashiko-outbox-253293@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <3a6cc772dcc5d5fbcc876849a54595c730c41571.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253293@kernel.org>
Message-ID: <axtvu-kqkqjiAq2E@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Does /sys/class/console/netcons_foo0/loglevel actually exist?

This is the same as in the report on patch 12. It exists with 0d97bae9abbe
("netconsole: register one console per target") from net-next, which
printk/for-next doesn't have yet.

>Is this troubleshooting step inverted?

Yes, ignore_loglevel can't make messages go missing. I'll fix that in v10.
