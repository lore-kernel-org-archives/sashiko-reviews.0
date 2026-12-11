Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961320;
	b=XL/zVX8RvRQor1mhpGIg55YDh/gOnIieiGe8CUaHguCTkrHkk1MMkjVInxcSusOYHHQU
	 N9w4mcgNXF8LmLsFe78zib8pflhBu5CLlydTeu/SKiS5NJm91530gZeawVB+nGVGmeyWB
	 c3bmOWaovZayXnMpgRrSuzrTOnYyrmnaOmvPTB+0BXokAgJzJcWnY4oLSs1EkCWuvJJ6x
	 Rs35IOdMHhwOAuWEnT6PLhnCX5LazqAQ4V8Eiu73o1FcoKLAFGl0B2oS/BMZwcI1emsof
	 U8X6dMyWktKDDV277pIVxQ9BH5CM0XGfep6MkHsPA0jm630zc9eaNJ7pBI2zySV2fPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Hg4NV4BQ5Y6mNvT+hycAU0V9z82rgSDs8S0EjtJRO38=;
	b=Ktj9C+bzpVzkwQhuGMVBbZqO74zKUi43XG6v+4o4jxLnTw2zkuNcoGNa9yaa0b4GEHTG
	 +cH4UHC7HXnWET0VDB8qQO9WxArSvpyuTQHcbJtX7oC5JFLmAUy1btOWiJWsaGNpsN95L
	 5R+XSDepemN6AQhymw7kUx1FLDLn9VdKzQ5feqvLXr4eCwV+kENLk5u0FCZ+mqxqs9K+h
	 rG9S/NKEXOTGqlgEIzGio9nH/zebOedmXTJW7f25u67XbCG+fXtJE2EECpXpiLMKkyvxz
	 h9FNnByNKPkglkNZ/HmV7dCJTRpv2+d3QQB0iGS7ITCwN03b9WXYsJ1ev4IolOo+jdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="bWqe/DD2";
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21715606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21715606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bWqe/DD2
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b10d24345dso4501937b3.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796961319; x=1797566119; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hg4NV4BQ5Y6mNvT+hycAU0V9z82rgSDs8S0EjtJRO38=;
        b=bWqe/DD2ra6Z+101JdLpGujjSGvohx/3doBUSNpSKNuOybQvGCodKuwa9fjY76Blby
         oW+Exe4PDulMLY3bas9KyTr62VI1oizKB3SovCcXJc2DGYXAFHduwHK64fEjXt7D0r2d
         Ql2Hbb7uEcfc4Ztfc7FbbO8wRBP+BG3ecQg24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961319; x=1797566119;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hg4NV4BQ5Y6mNvT+hycAU0V9z82rgSDs8S0EjtJRO38=;
        b=cy+nCkQdkEKhTlFIABgI94wY0AgtcJN/nJyd3MKv+6un9YQvkKCQ7UepTUW4ppcFB4
         FtFThBq9Zv4pwOkHuhbQkgbRgyAYM22T39VFbEfU0hqZ/xSclIfiYG0NH4vFHrhc//TG
         Qj4H0k7NPl7XBfJufYvTAz2Ms6snVrTcdVDPXdYKy1E+8C1LX/FhHGx/ZbhknY1VAOu0
         9/9BZZlAHIeeZD580YsikJJFqfgE7YzAIZAvZsUfJSKbg31jxX1D9zyA7kXi+T3QZb6O
         Tv9sBP6qg26hYJCJODsoeAPTFfmaKToWzgIo7dI+EsHsriq2qwYYSovOLlrNnCJXULcQ
         rgAg==
X-Gm-Message-State: APuU4Z+XuM6eKUt05GWd8oBgM6DmjKZFUkTXAwxdAyRpp+ieAGUE/Rh9
	mVKBcEpVTIORXMGHXOuoktCNuDY0+urYXbDUtMOKG44+nXhLKjXEGBASjFRr8lpZK17PEeFliEp
	7ofoFmO7POO0H
X-Gm-Gg: AZFdTZfQ+nbpQEpruJffOyZ9jzDGlGBbUFUoXIlgUt2WNJcyhYme2dgPAvjaXgXh5zn
	FswDgn43Uvddn6mjrfpN9SRqCZNlI+WVXQ168gfwA1vnMpaI7gatX19Z9rSI5cyJNNZZu1AxDtR
	65XEa6CnGeaALq4SHBIRfpoDgizJ8ZX81sManXMcuhGm4gX6xf85ZtheJ419BwAZ17K2kjeiX5l
	ICDrpEpPUoBT8MQC5Gd3pSw3M5wMxQoZwpD8B2lJ43N5rSa1W+7Zt+zNb/rf1ZhX0lczaGiZJfl
	Zl9cZhetnI31nfA6tH8DVPCsR8FyIE3Z8X3UOZvixBaP1BokO4Rau5XlJ2RvkX383ZjjY6LEFJ8
	92+T07tRbhrOgYr9TIEk7UVuKbKVqfno+tPk03zJKekJzaXUtX2CYtAlMJkp6bM99lvmVLPIQ1h
	GRhgdBM3aSh66MSUo22XsdOyqyEqV/XXWSl5xhRlCgpFW0FoS7h7aEKrR7pGEaorSp0GblepDjU
	2qnpQZ94evqPtcN9bMzQXB2i1y8OmJpHGn60kXVLVSMohYtSMME52oP8VeF+kxejDOtVGhCk4OU
	YIJNGa/RPh8byUbggcmmJy2sqwmItUOstjitOlLRBxnTv2yeZ0GS/bP/PU3AxNsI0vAILUokhQI
	CGyfHH4uj1DBhk4dJvLWLV116w46ORXg2yEr0wP7C4AdgrqZAPvkaKPci8E1PJ4qo8XBHnmm2zq
	C5tr2Rh4cLkZE/omsoENro3ZetuBPmy15P7AfPmniaQt1YCBHeAcqOQip4PogaD0floZaAw7u6J
	ibxI2PSJJ9vq1WYPno=
X-Received: by 2002:a05:690e:4087:b0:679:932e:6bac with SMTP id 956f58d0204a3-680502342e5mr1006610d50.105.1796961318924;
        Thu, 10 Dec 2026 19:55:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b94273sm667277d50.19.2026.12.10.19.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:55:17 -0800 (PST)
Date: Thu, 10 Dec 2026 22:55:14 -0500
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
Subject: Re: [PATCH v9 14/18] printk: Support setting initial console loglevel
 via console= on cmdline
In-Reply-To: <sashiko-outbox-253313@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <dc21472046df808e1897c1042ea1379816537df5.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253313@kernel.org>
Message-ID: <axt0IsJAYH38hv8E@chrisdown.name>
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
>Does adding loglevel:<N> to the ttyS console= options format break the
>earlycon console=uart[8250] alias?

Yes, it looks like it. earlycon gets the string before console_setup()
strips the option.

Let me rethink this for v10.

>Can resetting found = false here leave an overlong loglevel option
>unstripped in options?

Yes, also needs fixing for v10.

>What happens if a single console= stanza specifies loglevel more than
>once, such as console=ttyS0,9600,loglevel:3,loglevel:5?

In v10 I'll strip every loglevel option whether or not its value is usable,
and the last valid one will win.
