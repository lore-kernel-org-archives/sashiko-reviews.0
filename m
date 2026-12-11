Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960186;
	b=TZgSSmU785zCGX9RKNWlZbJyXyW9QbmCt1nN+kJwDVIrG9T+oLbw/ZgAO3ySSCF6IdjB
	 7fD/PHGSp6hI/SN3U1Yta3EGpUmFB2fenBtV/GEViHIX3SQKUbhbJvoVT/EZsHZKgDLxa
	 t6zTjXS5Fgbqtrm2lHipybgLyMS3G/UzA4s/D+d81okMc4BZyvzR/JSxOlcn19TO+/381
	 3+VFo+nHLwr2xItT4k3UY2Wkexyug9gs5FdIts4Zb1pR55MbjrgPbSae3hUM2WeG5vdY2
	 RsQP0Bf+ESB1nir6HNnhM2hLfjNqpr1wSKbvWsYIwqXMiFSVe/9umMMsNQEVNH7sLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=gEXKJi1r4q/WNdhVf+U/EqVZTtBRM0FCxEI+o+VO6gc=;
	b=hGjS+vTElblcShtDBQ5ny0UPbUnM9PE0+gT1mHDYy1qT9F/Q0xfuRvLTVnWiWWVF7gjF
	 oHiRDn3eYXbplN+mSKAHmn3n7KxzaDxdNYEHUF0B+yQgCgJIKlwNxF7A8S9OPIp6J0Iy6
	 fsRU53HsakErHElDOSwCYBz1Y8dxRKWGdaHh2PGc+5HQjvDRuXq7EMnTdGko95/qgOFSd
	 ssUOJxmoggc+6bzrcjKRQWQ28zREs+aoi87BlwY+X2yhyk9S7Q/NvObb3BGcEVZwQFE14
	 RQp2tIqEk8VzFmcK9L8Z99wTIx5RqZ5ZWZKxD0syjqKa97rJNqaqoswLhMxsAhS8k3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jauyyrkr;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF09606A329
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF09606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jauyyrkr
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-677bc4704cbso550086d50.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960184; x=1797564984; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gEXKJi1r4q/WNdhVf+U/EqVZTtBRM0FCxEI+o+VO6gc=;
        b=jauyyrkr1wwG2J449WAHDuSQjM2hEA3tGCZTNDMt8ErG71BHqE/4Tq1voyFSHfROrB
         MUwbqx5kuMfQogWVNH0bmlvyjkc2FdRdgUEvCV0+bAc9/5/4W0B9/ULUhYJpvE6k6h3U
         Zf9xCloHBBkwxQnHqmD3W0fkHXQTJyLxCewaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960184; x=1797564984;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gEXKJi1r4q/WNdhVf+U/EqVZTtBRM0FCxEI+o+VO6gc=;
        b=Y5e+UlckUzuEpHiZX76+64ogJTM5hGllg0/SFqfd/81z5gI6agNxQugOp8aF1tCU7k
         FOi+hGQ3YdRReq5fanCCPTGwKZv9YWwJAjW6u73SYzf5mI0U4RkJ0z0B0K02kw/J0EVV
         2GfjPN/tdOXN6Tdp4pcq/PkeXLOL+GLRM22u4GAJoeG+IjLKOdGIvwkKebiYjFS4t0vL
         71uSH7pZNyervQeHBYCxRB07elFNdIqWxb6HKFxHuEC62+0UdBTJfbzKRnWttQtBNbs1
         oc/bsiLDwUNii5SgS/WtcsOHYhV41ZB1++4NjRohj2KBlOgXlZlVk+Mz/bC64zjcF3hH
         KfsQ==
X-Gm-Message-State: APuU4Z/KaoKj24D6XVaKDChQth0ueoV3xC37g+2h/4oSo7qWHihzrDl4
	fGEjBcQyHCB7GArLnUBg9a0k+4wtAkYlnZi/kCtp7SNlKPUvpw1vgRKh4P/Nid4/YBdb7pBQP4C
	7+bMDZDsaPZEl
X-Gm-Gg: AZFdTZcO+yaPmYpOX8IN+OVEEgU6kXnhog0tsk4U4j7/VjsGaB0YZ7DabfSvl/A/Z6N
	kMmcjHHiAQq610EaAKwNKwXgv0xovbuu73CjrPNkQZnaKdDuDmAQMpUGeWjafQEt2T82Rgvtejc
	0KONC9B7juS63TzKtbcnCH1DpVMZPl5jC7krD/3PMS2aIwrbwt3uAOPoedxcFHEJArgSuelq2gs
	CstbTnanaqtZ7Ct1qUOFvCatsMSh8N1q/gVceEiXL4qBWXirX519VL7c3xzVu/kuLZLhwy+I4//
	/KiB7/8QJfAP7hCzyOpvxLZO9oEJjyjoo5KbfkVrsgC97CamtDg44z0uB+TDITYkloDTYwFV1LS
	tmOX3KHCcbk37dcejJE2Mvt+MS13WbIM+uhBxB2yLqmi6z348BHV6wOBfcrhTRzC7JEBGY0AbmD
	xJMoTG8stCdnxRB3ngXcrS6EKe2vdeR9bjUJyzYxpPYtjPPwVXiRHCpPhuqOa+RGAE9ZKOCKaUv
	pcaHHz/+Mu8sHVIXTGGbGciI9I8hImBP8yKlDcLes/Pg0DhucLOvnoD2IgI2qYNbEiirfCReHsM
	IAg+MgQeDmMaRXBRK5QeS+hpSSj29OVstRuOEB/gmm6537XuLJzhfq176sCJ/5V5/Is9HJUcdky
	Rh/NYubfcK8/jb6Km63phxPdCp4GU34LrA559ott9ZKhFAVOMA1UGv0GaHmDzI+4iMgER3qj5Qw
	8NT3nD/1OqkjtpGGf5DZD0I4/7gxXw5DR7wuh36qi0d1UFKcDW576bDnwu3uU//dUkHmAOogic7
	QhMsGTZYPEZfTV+/Wo=
X-Received: by 2002:a05:690e:14c7:b0:680:175a:bdf6 with SMTP id 956f58d0204a3-680501f3365mr782010d50.152.1796960184392;
        Thu, 10 Dec 2026 19:36:24 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm5159797b3.29.2026.12.10.19.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:23 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:22 -0500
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
Subject: Re: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
In-Reply-To: <sashiko-outbox-253279@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253279@kernel.org>
Message-ID: <axtvtjQxUHF5bwpK@chrisdown.name>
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
>Can saved_ignore_per_console_loglevel hold a stale true value when
>saved_ignore_per_console_loglevel_forced is set?

Yes, I can reproduce that. Will fix that.

>Should ignore_per_console_loglevel be restored before raising
>console_loglevel?

Yes, that order is better.

>Can this pr_warn_once() fire on rejected calls and miss valid ones after
>SYSLOG_ACTION_CONSOLE_OFF?

Yes, the check belongs after the level is validated and the override is
restored.

>Can ignore_per_console_loglevel get stuck enabled when console_loglevel
>is -1 (LOGLEVEL_DEFAULT) before SYSLOG_ACTION_CONSOLE_OFF?

Also yes, although one has to write -1 to kernel.printk first, and
CONSOLE_ON doesn't put that console_loglevel back either, with or without
this series.

For now I'll keep the saved state with the above fixed.

[0]: https://lore.kernel.org/r/axhNCyVB6UzOxJe9@pathway.suse.cz
