Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351528;
	b=VBZrdp/Hy+oNqRSia5hCYiutJ//5UwrxUTvx280Yfxuk3e3Sme5wnzcZRB1Xc57tm23W
	 jYO+XvqTiXQPyve2bvTyQvs1q+b0SEuiiCdRIbtv0UAlL4pKNgJbuNMpKyDYcRjzubgn6
	 iNbfRsY63SZy9/P6nCmJi2cu34+p7/HWJQIFjwhVkRN8BCXCqeIiLSjBcDDxytgCOElD/
	 iuM9mbTdteU0DODEu/mCPBO31jObjNeTjIVfVUTpG87phEi5mjtOikrbCBu8YMfzIEoGz
	 ziAK/i4UnEoOuOf958w9ioge5Gc1Pv1B6njGg3rU5z9s34UN3sFe/IZv6C4GxfUzNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZXtLHucoIuP3YnGNfyHdcOetjNLFvbAF63hvUHaQYMc=;
	b=r59MlbBqh40vw1oZnteNjHCCSTciWTZxLmKudBnNzN/F2BxBh5N9Fanzs8CXX0W6W6Zd
	 KMOcnLPQqlYt7I/s4jUMOgIgF40Y0iOMSQ30YNAoQYjb4RfoZngIdJdPrnquenHGiHZmx
	 m2E4Otcr9h3KOVFTZOMPLSp8FzCtlFWgfGObYnqkGgW0IhK5wgz4p5o0BKAAkdq21WNSp
	 InA8xYA/O82OgnpEP81lQ/mzBnjw17wq6MEpB+1C0TBttCmGrv0KNcQpi+XSFmuRm7/ke
	 up1OoxgR+IP/oX8ZZ2ynolsEN48Gq6j43HY/gAiEobvrD0bMrG/HJ8JRmS7+6vZzTKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G4uUmQlL;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B76E606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B76E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G4uUmQlL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so6254735e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797351527; x=1797956327; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZXtLHucoIuP3YnGNfyHdcOetjNLFvbAF63hvUHaQYMc=;
        b=G4uUmQlLMgMXWTGLjCGlUQbs9GqdCAyUKx9BH0xceN3O5IEkbnS6+xiFYIkD7ShyqQ
         R4HZ4ggUm86f9mFAa6b5ISa0zTHGX0w7Z89ZlSS2WwM+whmnfpnrVfI6acPhLRqbljMx
         +HoGJJPNnw0nZccT+TXcp+j5CKx9wOoJ2P99PgAuRxbo0KQLFP98WhINRUk5xBwLODzW
         N/2t95a7FokWBhHMSNU76lBISosKXslkoX1Wu5BMqg6KcQzQYhrugHo22JwhN07+9FNc
         PA+OnOUK4irAzTkElKXeIkj16BhU0O8Xei6lNPh1G8y/HJLKeQO2G3oY4ZOO81MCt03E
         45lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351527; x=1797956327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZXtLHucoIuP3YnGNfyHdcOetjNLFvbAF63hvUHaQYMc=;
        b=t1pIV7U5tVRidnMgRYzvskymidw3M77vu2DxdGRXED3eTCRp3swKxL+TMZDo7VJQaI
         MWRBQzn/yDKf5915ov8zNpD1m7N8jtT3IvWEZ5/u1CX7bpASGeDOmWuiRMvbkMBoLIlE
         Fpe6H2bQBDJqzk3LZomQ/RubuQH8p32GgnHj+VeLnpl4vuIO74APEb6QoF78JNnDf936
         Yrd5iGy29wkU+mRdr7qmeEuKMRITSw3PoBYgX8tlkDTpQyJ1OupKzZ56yT2JhKx2sIc0
         e5dLUFWczkwQB2gjZ/tIJjud2VSgDuCimIVc3+I2SiF7SSmRTPhiBkvW1nfzGGgRk2RC
         6YoQ==
X-Gm-Message-State: AB4q+uGVgG3UqaN7XcmXs0iJfGzYHuf+eCQEA/AFDfrUtRCqbsWIANof
	9vZWfGQWrC/MCquF7KjyVlRWz7ZhjScbeXH8PUqMZ/K0EkKpCNqSFd6OM+09a7sJ4/A=
X-Gm-Gg: AZFdTZdLQW5U0Oo8kVJcfxRAUV05L1jG8WAQCWrNRJbYz8fO0Qag6oTWkDcNH8jUjZg
	o/D1pAORw5nwkcBVo2kO49Nt6VWiwvNkjsKn7O37b/pbfMmT0RtLAhyY9nU18bD4mzUgHcHzrXt
	PbLoct/2sqkDUoAhXncyJJqpTQSh/nnRFa7H1nFM7C6VLI/O4PYvBg/O2efDt8iIgs3Y0XYAqqF
	RJC+VM2RRG2NLjEwFxCDsafTiwa+SCdycA11uaB2VNQyEhDXyncUjxlipDGuI9Dq0L1Elo7AmHZ
	jeb8G3EM/spkwRds8NNAtz1xOQghupvZCZ9knXZRxBjd24UeYvD0aYy4AMuuylIUOLXSJ6JXPxN
	EL+m9xYLIwkHgSpAoPzTpUpXtEze0yzTNhUrC1KKMDtLR2dcJjwY2d6chtNIgpHWQ6jIo3Esg/C
	twB1oYTNwPgP3J97AMe6IqMpjt/LwvicQB3b9P3qo+Jf09rXdHDOtdAh8Tn9s+wVUbDm0MXuTtI
	5iNdsk46S+Qes78fbESKMa1qsivkcdh3ry8ONUgIF3xXC+Sd5XtAhOAHHjjNiUT5S2xahJBWIMU
	qrDdJqNgvpTbv3IQVS1/Twoiwz4uTgDjPvhEAsE9I4ZhGEGr+13sIgW6UpkAPGkPFCxs1H1QWAo
	HhdScFof/lLSL
X-Received: by 2002:a05:600c:620b:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd8c55bd6amr46417185e9.3.1797351526733;
        Tue, 15 Dec 2026 08:18:46 -0800 (PST)
Received: from pathway.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc6ccesm4669780f8f.38.2026.12.15.08.18.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:18:46 -0800 (PST)
Date: Tue, 15 Dec 2026 17:18:44 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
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
Message-ID: <ayFoZJioar4n1xwr@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253279@kernel.org>
 <axtvtjQxUHF5bwpK@chrisdown.name>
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
In-Reply-To: <axtvtjQxUHF5bwpK@chrisdown.name>

On Thu 2026-12-10 22:36:22, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Can saved_ignore_per_console_loglevel hold a stale true value when
> >saved_ignore_per_console_loglevel_forced is set?
> 
> Yes, I can reproduce that. Will fix that.
> 
> >Should ignore_per_console_loglevel be restored before raising
> >console_loglevel?
> 
> Yes, that order is better.
> 
> >Can this pr_warn_once() fire on rejected calls and miss valid ones after
> >SYSLOG_ACTION_CONSOLE_OFF?
> 
> Yes, the check belongs after the level is validated and the override is
> restored.
> 
> >Can ignore_per_console_loglevel get stuck enabled when console_loglevel
> >is -1 (LOGLEVEL_DEFAULT) before SYSLOG_ACTION_CONSOLE_OFF?
> 
> Also yes, although one has to write -1 to kernel.printk first, and
> CONSOLE_ON doesn't put that console_loglevel back either, with or without
> this series.
> 
> For now I'll keep the saved state with the above fixed.
> 
> [0]: https://lore.kernel.org/r/axhNCyVB6UzOxJe9@pathway.suse.cz

[0] points to the discussion where I proposed to introduce
the global variable "force_minimum_loglevel" instead of
messing with "console_loglevel" value.

It should remove the need of adding saved_ignore_per_console_loglevel_forced.

So, it should simplify the entire logic here and hopefully remove
most or even all the above mentioned problems.

Best Regards,
Petr
