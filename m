Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007061;
	b=nGwVChdMeCNcbHKPOuvNqkHr6ExvBbWUsHBfGpbnpH3qB4FceiIIh2ZUILDIS+x3xpwN
	 7wsnTesOCENDEMTNF7kkfXcH6pyhOhqodvhhcHEYNxJqM+y1LNhLG1phymTdO4lR+g8Q9
	 WRQ7KfqdfUlO5be8yFUbxsq17SkdBAzNXj1e8PIizXmyox3rgwFB1wabFe+ELTVjvJJVO
	 MUH4FeDdtHJTMVF8N/oxrwhw02yRyAYp9VAw3G+hj4+cM2SNY/X8yth8KWC+8OBOyKFw/
	 qY0Ptq7o1l8WhRwAM+TNOAFeywtW98q8LZJ0edEcc8MHNjl7T/zjrZzUUjiYQS589Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ePow55O/p7yVf4d27s9fXP6TljchJBXTispNgD7QDxM=;
	b=a0KLgVg7QZ03LtoFjVkKc1P/pF3C/f9v6ZslADp7M4DV4RI5mpH8ypOka/JU7JgE8VoB
	 33bzPJcbt9SqNAGKZeipwhyYFZdIsfnnUpk7BjvOYvzi3PSU6O2Nh6FIsmWo95b7hFpsu
	 stS9nTrJAb70yRHKXamFVYzeNOWmz8TJyymqZtdxsCdUQ6fnNBGRi7szVfXb+aFaNTXpO
	 8BaUgOl0mi6mnaJMigRpInnzEUkw18nTjSRqMparm462I51Ye+sJd/LOiM4OmITPwl9+1
	 4IA5BeMTPo5K3gwtd3/HnfVhfiVRkdqO3POWolsw19jqiS0lENNDOkgLNOi+++3HFTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="dros/bHv";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243F7606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 16:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dros/bHv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so10612855e9.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797007059; x=1797611859; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePow55O/p7yVf4d27s9fXP6TljchJBXTispNgD7QDxM=;
        b=dros/bHvXwMc6feWpyvlFRv5G0hxupZiImS+2Wp1JJqjyl1E6N10H9igIsC/szthEM
         tyGAxnG7/KlMWpjyoQlKs0VFxK32zzlUPCZzu+V4Mb0wayeKIyOXkeJW6poZxKhw9PYc
         18UHoQtpwzlid7LpInGay9nmh0IBaUQnmO7cCvld51VEiMX68YTAi2RyME5ZWip+ZoMP
         muN7IyXM7bVrx659nAu5YOTW3a4dlSAA30HD+6LNKZDynE6dbb9h0F0SQrL8x6FGhf3q
         BTCdirnetwSnmIijBipxRZwklLwQg6uKDZSTCAMNeNDTridwSEhZOJxhVPSJptVmZTLZ
         +b2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007059; x=1797611859;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePow55O/p7yVf4d27s9fXP6TljchJBXTispNgD7QDxM=;
        b=qhUbPK3NrAn+TxAwuaR4HAd1GtJWOM4LDidwL+vs8yPKvTmMPPA42115Exiuk135tk
         B6YttzbX9xYmGQQBKnIOMK2p2wVvGAxL63ggSLwNpzJot4tQaC/FHq3zA/9t9MKUx9QW
         w36p4nEbPimauPfylryeDoXg4UJGr9bE3zyy2sZHuquUj30vm576EtzeBeYz5ySYeqOS
         DGJ0Vk+w8l24XkPL05KBzyApUPIjfvAQGW8ug8qJsYS1/F+tjzyMM3XbCfOwo8kXh1sq
         ySY+sM2PVe4WnOMvaWoMoqurFt/Gd/WO5niAg8aXLfzsJNnxoqzd74hcrniycrA6y2Id
         vbfg==
X-Gm-Message-State: APuU4Z+iFyfzqK+4yFZATwxAVNI1c9iBtA9L61+1NMyz0QqCV8gVIGyz
	SotUejGGR43fjXaSyEEjvq0asfSmvIugyIoQxe7r/Vy4PAQoqSG9kp0zbRuIo23Dkps=
X-Gm-Gg: AZFdTZev1AKdcpxl1t1Irdw13vkiq3Iw7srPWzeE8k4QXYuSiv8FM2nGarAkebLA0A1
	XCZJfMRpiBKBEFj8rXVfZRc14JW/3eNbq1BRj8F5OHmTihlXuvH4HMcmg3RQOmt2lYIoRPrumEu
	JRJ/b8RFrT2aaWJbCJw66rfjYV/K65F283S4lbEhZO3LSWQYvz3SsvhLnRJ4ObI469aVHhlkUmr
	VBA+dU6WbjME+JxhmVsUq9V2RAPJBB1DmyhdTKNeVgsSNv4met+C2SXaJG3NlFzU+aZqHuWPIMk
	5hpSTizAtL1w05ZUn7kIvBSVO6Tt86bivkSKs8zsWURqBzXIFQ6t+4k9leIM0iT1i/qmaFlgx+z
	AnhwsZDWIagAUHO+aaYRe9k27Py6ZfP47zhktsg+fXBJyWoYgNm4IYusVHkjYhej5o10fw+oNAg
	h+2vZjXf+pYqtK8jS9CCbKn4Ztz0nNR41NUpqMxU2lxAr+bnuJhDClNfKgH1eBTlJ5Atsu83TNX
	F76Nlo46MJfcb4ECh8oAZ9kI2l017XwkxRdwEZ0gOOluU8rEFykwvqf+ZUpEEHAe9wvnP+N4bwk
	Tm1r2IWO8KIFggppYtabTQK2hAK/zuVp8zmY0LCp7Q==
X-Received: by 2002:a05:600d:2397:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc27a12dbbmr46261255e9.15.1797007059440;
        Fri, 11 Dec 2026 08:37:39 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm6693807f8f.33.2026.12.11.08.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:37:38 -0800 (PST)
Date: Fri, 11 Dec 2026 17:37:36 +0100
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
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
Message-ID: <axwm0OuMqe9xqXSc@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253276@kernel.org>
 <axtvrdTnNAbibY6V@chrisdown.name>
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
In-Reply-To: <axtvrdTnNAbibY6V@chrisdown.name>

On Thu 2026-12-10 22:36:13, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Can loading console_loglevel before printk_get_next_message() cause
> >console_emit_next_record() and nbcon_emit_next_record() to permanently
> >drop messages logged right after raising console_loglevel?
> 
> Hmm, yes, I think this is right. Before this patch the loglevel is read
> after the record, so a record stored after console_loglevel was raised is
> never checked against the old value. Now the printer can load the level,
> get preempted or interrupted, and then read a record which was stored
> after the level went up. It's a single record on one console and it takes
> some bad luck, but it's a regression all the same.

Honestly, I would ignore this race. The setting of global
console_loglevel and flushing consoles is asynchronous
and this racy by definition.

A reliable solution need another approach. This is why we
introduced the LOG_FORCE_CON flag for SysRq. It stores
the preference with the message.

That said, see below.

> Petr, John, the callers pass the effective loglevel because of the
> discussion on v6 [0], so I'd like your view before changing it. As far as
> I can see the choices are:
> 
> 1. Petr's first variant from [0]: pass con->level, and have
>    printk_get_next_message() work out the effective loglevel after
>    prb_read_valid(), with a special value for devkmsg_read(). Patch 10
>    already reads console_loglevel there for the sysrq records.
> 
> 2. Keep passing the effective loglevel, and accept that a record stored
>    while a loglevel changes may be checked against the old one.
> 
> I'd go with 1, but please do tell me if you'd rather keep
> printk_get_next_message() away from the per-console level.

I think about 3rd solution and passing struct console *con
in printk_get_next_message() instead. devkmsg_read() would
pass NULL which would mean no-suppress.

Motivation: We are just discussing another race against syslog
	interface, aka SYSLOG_ACTION_CONSOLE_OFF/ON. I proposed
	to introduce another global variable
	"force_minimum_console_loglevel" and do something like:

static bool suppress_message_printing(int level)
{
	int check_console_loglevel;

	/* ignore_loglevel has historically the highest priority */
	if ((unlikely)ignore_loglevel)
		return false;

	if ((unlikely)force_minimum_loglevel)
		check_console_loglevel = minimum_console_loglevel;
	else
		check_console_loglevel = READ_ONCE(console_loglevel);

	return level >= use_console_loglevel;
}

, see https://lore.kernel.org/all/axhNCyVB6UzOxJe9@pathway.suse.cz/

The proposed "minimum_console_loglevel" would cause overwriting
CONSOLE_LOGLEVEL_MOTORMOUTH and break devkmsg_read().

Of course, it would be possible to ignore
"force_minimal_console_loglevel" when CONSOLE_LOGLEVEL_MOTORMOUTH
is used. But it is another twist. And CONSOLE_LOGLEVEL_MOTORMOUTH
looks like a hack anyway.

IMHO, the solution with passing struct console *con (maybe NULL)
might be cleaner after all.

But feel free to disagree.

> [0]: https://lore.kernel.org/r/Zz3P_vDLiNNCLCQR@pathway.suse.cz

Best Regards,
Petr
