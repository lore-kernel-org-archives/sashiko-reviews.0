Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866190;
	b=OXzJfLmp7LSW0xYPuDgmVmFwK46TfEKTeGHMgMqmCYH4VSBxaIRE5cynn4aSRF2euKaV
	 vOnmTHy99Mb1UieU8QLbx3Lvb0HqgHN/EoUTB7wv0yltqkgJ69fjfBCuXS/7/aC2jF+aV
	 f8JOw2lfSLfo9hSqPF1VvU91U+DR6gsgtuFRHDNiymxEdPyr5xyIfZV7Du1h7I9WuCc6K
	 Kie0YaNfW8Z6f5zgbstLjM6BKlXsOZ7epFFYx4bCpnhnCMqOsluANKyqKtYlpMVRnn6yh
	 i8dN2XDUNRL3wPKC8+qOoEsO0isAFPjFBAyovOjoxJtf1pAwdNbtyBJ5YMUxVqQ2YqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=3hb/3vYylFn0sZEepVpEz+5/l7NBD7YJIj/Zp46h/5A=;
	b=nL2zDYecrRG0ZeSWaZC2OOoxiWgY2KoFF3EssmOekOKHiux0l+fnaDZydtZJmm3STLsQ
	 jkAsV9yQJCOsLHTuZST5fANSYWtxEMvlO4pgoXGt3reVTP/SoUUmi8+dtlpnNIne2xxan
	 Q8VyeO/CfS3XN4/mJJFgLxNLI+vaelbqs0ZB1kmNAa1fsuGYeLGxA48N6R8qaNRq0v60P
	 wk2yRdgW9FTWMQ52vpbJlRMb2NWMXMU/1spRkQI264DNv8J7TERjmnRME8qsOFy9K+S9T
	 hFbzIIEJZ8AVRWsltg6BRbrmGBjHjAksiTpiluHx+6mT5QFqHXWUMkRG0+v4BLg5LHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YLO5l9VY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B99606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B99606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YLO5l9VY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso851251f8f.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866188; x=1798470988; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3hb/3vYylFn0sZEepVpEz+5/l7NBD7YJIj/Zp46h/5A=;
        b=YLO5l9VY5IPVREsgun3DXH+xT4DaFCKaAIKBxeN+dyjvtFffDXClPmQduC0ox8maJu
         yH3H2vTAr8iY0+2Ci1mh6H7Y/HZ1hCtlxMXXoFy/HMd7Ze6e3lQIc6XsHvRs6n9SSLAJ
         o+899t03im7WARjHg+v4hnQu0/cAjxWe0e36g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866188; x=1798470988;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3hb/3vYylFn0sZEepVpEz+5/l7NBD7YJIj/Zp46h/5A=;
        b=VdCEyxzT15Thrkjvx7oqP/15QDGEPj07EH1uBRCBueZy6SjFHNlCx5p5VICdbH568T
         byU6KAY1gGKO5OGCU3kHnPZQZUp20+hv/E36p0vQEZBKfPJ0FecL7qwmSdp1sVwcJ6WU
         pxqZLzVpaVdP7YCAd+CX44YvEwRhbYom/Fiv/gaUlKJPIkX15k6OCQKuMm3i0eNrjHBw
         /yswjtPqQP2bwBY2LbNgX2H85II5mXxYDIDakqOJbUtp/s1O1E44dg2RxYtorFtozGL+
         9A9440ZnbcTIFhwnpwX+bh529R9+ucgkzc+76f7BmQctVpVWEE6AZXENG/V7qvaLJyff
         RHDg==
X-Gm-Message-State: AB4q+uFb6IzozBjD662evc4J9etKkhW1FOhTxoczrFOL53QhYWGwHca4
	BQUghD0PD/pSnd4c5u0SvlFnAA05YlEd92hq2hi/+hwsoYmQdI1LYZeuqqNrTFY0EVIf7yPWR+E
	sFPtf+i4=
X-Gm-Gg: AZFdTZepzRrqbs8x80zDzDN59AYL+LS3C+cBpSgxYq7sXFz7tjSXDFjZiQVtSi7XEUg
	h9aXeqr9qeHRLUgK87olIsKV2rpbb5bjpLEbIDeMjI4/jXOZzHRBtRqqrdluOES+JZzJhl/XaNm
	YgD4AZeXyfsdBBuUbMBM+c+5kyKp2uvnbDmgDWXL6ApKFh5S6O8NHAuodOCEPR3wvOVLU9ujTbf
	42LJZAKbP+9ze8kbkkG7/wA9WI+xb/nfePUf76BlWmOGOXQwJ4N+NDwga49oJQn4Kjwoghp/Ps5
	qqGTI1VSjkYvefhlGmO2EUjJecYcTXsima5vCE1FO29AYOjH0Op5CXGlWqtPUxGlGEcEz18CfrC
	GCQT/39uU2cotn5blli7O2OlJ03cTFxVvwW1wmz92sGyL1qMMVHKDcHmjghFD5fyBGTJAu1dyEQ
	VRcdsCOEQ3HKBTEYdbW19SXX7TCLwb49Jz352elRR3Ldj59jFKsCtFK/mxAute381XM8L/N+iIA
	UkFPLRmH0NPbTWmBAI6L6jG0Lb0Xwdk36wAWUCL+do/BFrndMlD5Ub699YdpONU/CHdEup5uOSi
	svm4qBoS6KrRPgzXW4pNhBTqUW4O3zUJdq3cPDo+yoV/CB/9fevSI50QsBCYiFAqWrBI8i6mpOD
	OWCwsAGcGgh8cptnet6r00aw/a5ipFW3ZdKqnDKYCyiJHXa4u96RhYnvFNazUqnKC8izzIl9/tG
	NyWpuk2W9cPWzL6TFwmDdMYANy8874t1s24hYPbL9szQvhUlpJYvYgasbasnmqG988nlmmvOcjd
	MN1SwH9lnf7dl0YEjGQM1tK6xA2RMY=
X-Received: by 2002:a05:6000:310d:b0:4ed:6fa7:9d67 with SMTP id ffacd0b85a97d-4eef68e8b6dmr10692634f8f.15.1797866188521;
        Mon, 21 Dec 2026 07:16:28 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm18797025f8f.56.2026.12.21.07.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:27 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:25 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
Message-ID: <aylCyfD39I62IK-J@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253279@kernel.org>
 <axtvtjQxUHF5bwpK@chrisdown.name>
 <ayFoZJioar4n1xwr@pathway.suse.cz>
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
In-Reply-To: <ayFoZJioar4n1xwr@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>It should remove the need of adding saved_ignore_per_console_loglevel_forced.
>
>So, it should simplify the entire logic here and hopefully remove
>most or even all the above mentioned problems.

Oh that's a good idea, I'll do that in v10 instead of keeping the saved
state.

One thing I ran into in testing too is that systemd-shutdown reads the
first field of kernel.printk, and writes a higher loglevel to it when
that's too low for its own messages. So that probably needs some
consideration.

Thanks!

Chris
