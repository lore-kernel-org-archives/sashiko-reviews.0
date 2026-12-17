Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524832;
	b=sE/1rSMdO/9DZKm2HJ7uWvWlc5w4R1FwGRF5j4GWTxy5JEQAFj1cCu7px7OYKE8lFtcL
	 nyW6ZRFglOWjMpHTNQ+KyaSFPPVXXJ0iZUtnVlhu47rWlGgl3/z/XfpPK+mU2+jy9zeIu
	 QWKo0yCUr8lVi5Z49qfWeYacEytCwDnVrOylfihScObivDHH14cXeBzmRn7m2g7+ow0EC
	 w2Qxx732PQ/pCj/oAeb36AIoyP+RDIkWeKsdRR2N2d/kvmkM2ZfMT0nKKZ5XTErfSuruK
	 vpJOxmLv0i+1uPeyB2HZtkQSwv7Es35H67WE3HUy8rHgZcakamQgKw/a49bBrM4XuLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NcAJWoYlY5weedFz5B8jeLSh4Cx84wrk2ber2RN5jzI=;
	b=fy/PtaLlwv/9wGNU6wZDFwWSRsPVvzRLJ+hn67Mo4dfcUyhUIGOUB+X1FebmvG7f3TgJ
	 O2Qgy1gR7Kul1qYZCJSFDNumBm4+4vi0+oiWCIl9+O3875wLkLuyR2Juo1Mjx528X38s1
	 L6yHOxwfwPz9tayJLSTRDLWOL3puyWrA7PBINAXKyzX661s5gIU74p2LPTNUDj0gDnnvr
	 y71YH6vlvEKsySzNpCZAe8NMeO0OI58FTPm1IG3ABPxfq2wQLdAh54RVTya5gH9/3Nzo8
	 9VjDrarpovQljHCVudIUmy/4wyjWxlGZS5IGMwaq9d+sb0qoF4kYFDO5m4ktNQtcEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QCyU9pWV;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D62606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 16:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D62606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QCyU9pWV
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so8413475e9.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797524830; x=1798129630; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcAJWoYlY5weedFz5B8jeLSh4Cx84wrk2ber2RN5jzI=;
        b=QCyU9pWVQiJWvlGKuNC2QfNzvgX3YeEGguHEQseO5yIYyvmRKbaXeh6eAKZnVv1Ww8
         OkSjqEGkSJ7PSKUwKGKJD9dhldDQZMZ2JluBgML+3fLTwYab3GwprqmP0CNNupnfkG3d
         PE9r9ckbAr24N+drNwQ+e+xvESMd5997VkThhJGGKGX46Ws+VMzNU93OvKtnzeF6Wqon
         YYxObGBNJiV3UzxqHzsYGiKnbZpALPM5MZYNF5dw5RN6Cz+XZAA69xd6snkwzE5BPfR9
         dBY9KeWv/yQLhEce+ODHMG15qza8wlcn40+GzRMXPF/5JLYpx1uC+WbskU7heoXuap/T
         FZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524830; x=1798129630;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcAJWoYlY5weedFz5B8jeLSh4Cx84wrk2ber2RN5jzI=;
        b=Cv5AZG8BSChz5LtRf92IEtFf+AzLeR4XJx/mmXBbrHPeKnHWXTEpp86huDS9vq6n4p
         JikN7FqSIha0AAzhzrqRN6+8sGSEpnvYDz2y5Ry25AexiN1dDjnCXQ4u3ermmuKV3QvI
         32dozUlcwftI0605jOI5XeJ56d65HRCHJfvid+l/+VcaO4kyB/tWOo8QChJrOQkQdJoJ
         za9qtQb6Xxf9XllXby7MQKRVcwDtLQqNHJPzj0Ur0ky3dNGcpD8RzWZ93kfhrR6HMj+w
         D9UpkBefz6Wy6jjmztnGLBLfh3alfhLzwUp9AdZxmQmsHTqbSdnffqVt6eSKOeSF4AVA
         RtIw==
X-Gm-Message-State: AB4q+uHbUqDFvP6X26S2AbvQTy0Gq/gqRQwDOMurym/CfWeEiZ2TOTL7
	DYODl2UTr2N519q7jzkJBZU33qYOfsW3/Xvcs8O1tgUbXv3g8BeaQ+QzWzshnB6Yiki7BoQlhG+
	Ky1qvln4=
X-Gm-Gg: AZFdTZc0j0+sGbryvFmziAoSOokr8nSDoqI6HJP3vwqUD1HF9gso07iqQo5gkkPd0k9
	yB0SaZpzSqu0PZci7MgiMn5LmHs0cg3eBmLBEEZeERh+Fkd/o94FnmbKZDI2HlwzT4xVl2PwZRe
	R6R8+1IDE0LPsFtLginEBhpXHwkPb3dMPQcWwpAs7TBrrqU15xf17GyYVcjIioRthbuGNybfJYH
	T+VXWVzrFrITeciHdK2rSMQEcpMyTESmzHu6/wIZpPlaoFkHCcrDbnNCVG96TLFZN4/3UeyyFt6
	6mdZSnIKKaf9HpoaPIgdpkzUWgdEsFhRy463fSc/YDFITX5M2WhgUN5uVANHudylnz9T1euFmTw
	UiKo85NWyubKhjajjOlXY6Uc579gWO7sx7lpeeODGciUQP32ZiaNZEAkMA2WJkXK1bY7UtYUOX/
	uUVysXxTaM6OMXQW20VDNdyUF5pjqRAwZr56KE9IJ0vXftNPjwMZfEO0+jwGmJkDTYwRXZ3tlLz
	wLyh5qpAwtSaHCr4nqwDTiTE/hm61gh0CSWOcoc53CkOxTvi9Uy+xMxD9NfsX+5oOihRukiKiEe
	DnIO8vUReyXWtFR3YLewc3Smm2T8nad5c2Qa9edsC1qqpvqzYsI2
X-Received: by 2002:a05:600c:64c8:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bd9e0e58bamr38709115e9.33.1797524829479;
        Thu, 17 Dec 2026 08:27:09 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm233366405e9.14.2026.12.17.08.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:27:08 -0800 (PST)
Date: Thu, 17 Dec 2026 17:27:07 +0100
From: Petr Mladek <pmladek@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: Preetam Sundar Das <daspreetam4@gmail.com>, rostedt@goodmis.org,
	andriy.shevchenko@linux.intel.com, linux@rasmusvillemoes.dk,
	senozhatsky@chromium.org, printk@lists.linux.dev
Subject: Re: [PATCH] lib: add KUnit tests for num_to_str()
Message-ID: <ayQNWzT66EcYukdJ@pathway.suse.cz>
References: <20261206061218.114152-1-daspreetam4@gmail.com>
 <sashiko-outbox-252213@kernel.org>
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
In-Reply-To: <sashiko-outbox-252213@kernel.org>

On Sun 2026-12-06 06:16:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] lib: missing num_to_str() export breaks modular printf_kunit
>   builds
> --
> 
> commit 8f2a0b4a67d8a13f9798af8957d6af1b7884b5f9
> Author: Preetam Sundar Das <daspreetam4@gmail.com>
> 
> lib: add KUnit tests for num_to_str()
> 
> This commit adds a KUnit test case to lib/tests/printf_kunit.c covering
> num_to_str() decimal conversion, width padding, and buffer-size checks.
> 
> > diff --git a/lib/tests/printf_kunit.c b/lib/tests/printf_kunit.c
> > index 11281addf7afd..065ffb96847f0 100644
> > --- a/lib/tests/printf_kunit.c
> > +++ b/lib/tests/printf_kunit.c
> > @@ -828,6 +828,43 @@ errptr(struct kunit *kunittest)
> >  #endif
> >  }
> >  
> > +static void test_num_to_str(struct kunit *kunittest)
> > +{
> > +	char buf[32];
> > +	int ret;
> > +
> > +	memset(buf, 0xa5, sizeof(buf));
> > +	ret = num_to_str(buf, sizeof(buf), 0, 0);
> 
> [Severity: Medium]
> Does calling num_to_str() here break modular builds when
> CONFIG_PRINTF_KUNIT_TEST=m?
> 
> num_to_str() in lib/vsprintf.c is not exported, while PRINTF_KUNIT_TEST
> is tristate, so modpost fails with an undefined symbol error for
> printf_kunit.ko.
> 
> Since printf_kunit.c already imports the EXPORTED_FOR_KUNIT_TESTING
> namespace, adding EXPORT_SYMBOL_IF_KUNIT(num_to_str) in lib/vsprintf.c
> would fix the build.

Yes, this is needed as well. Otherwise, I get:

  MODPOST Module.symvers
ERROR: modpost: lib/tests/printf_kunit.ko: symbol 'num_to_str' undefined!
make[4]: *** [scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [Makefile:2194: modpost] Error 2
error: Bad exit status from /var/tmp/rpm-tmp.i38RWg (%build)

Best Regards,
Petr
