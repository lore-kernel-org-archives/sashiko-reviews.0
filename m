Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866187;
	b=igaFH6P9Wdn/yZ6J4dYqJgtz+Di0zudTeGL9ZvSFDubMv64QFytjfCT7ZwKUhRNxKfRr
	 qxEGmTjyXHSgTdh19QFSTltLyCbnlpYmcOHWnyrq1NqG4g7ph7S6Ws6fCShymXhuXQI3A
	 fdQpRbhezkhNBlgzkQRLELKNMa10qtQslItMx0WlE8GN/M/ZRhgXvIqLN8DJIFWYZ57/f
	 sobgu3ofmLC5Wh3+efrY1FYr4/N7vwne9RvDgrU6bkRqoY+LPvFye0CZOdoOxt6MB7Ff4
	 rlh73TwT+ZlQll/ppIo+na/az6TAQ7SME5kOXtk9LpMuYFcL8MBBflQ9NTaVIOjYQiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=RTGDyK6ecNoDWLO7Psm/ZBucfzH8iu9oYL5GSooY5vE=;
	b=4dnvj9591KDXXIR2dbP6L2QQsKBHBbYYIfYhQYLxfPa5C0TJ2NDeyXKbBIL6DYD8+Q4d
	 tEghthzTh0Tlve4YcarDaQ8uc0WaPOE7uh37izFuNmIR4f7SSp7WMwzBa2GSUs1r+VZAC
	 reIowkjaODa4dytkgW1Y61w3Zpq4R0MROJCyUiz817wlWn0obrXTVu41Wo8JqGBxJjEuM
	 nHvNPcTA2DyJD7WkLZ+U//jHMceO11282r3kgot4xx5oGxfxAcq7aPJoX8lQN76z6iQHG
	 c6Z2GeE1JGvk80zje05FL7fR53eVudDmf6D+Fanm7TckWIvBvgnZMAzqDGSDZMmYNLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FPBaCVLP;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307E6606A33A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307E6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FPBaCVLP
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so231842f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866185; x=1798470985; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RTGDyK6ecNoDWLO7Psm/ZBucfzH8iu9oYL5GSooY5vE=;
        b=FPBaCVLPC87AcP9XnXb3GEF6BM8ug5qtcaAQM4dLNyij6JkYMRTsq5zzjlRDSd0t5V
         ZKtNLqpoRWJMpBjQfyu4p/Q42UwSM37uk4Q/cibyB0FxptL1JWqPe3iiw2NUQ+Ra5+sT
         jNsWRxYoYtk1Z6tS0QDrkalaZYvF/7AyhKLQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866185; x=1798470985;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTGDyK6ecNoDWLO7Psm/ZBucfzH8iu9oYL5GSooY5vE=;
        b=0oAyDz1tVeugMegdhGB4Ib3utfvbNGM7N1iCkZRa7AYyH4lVcha1/0R8ukkTByVZyu
         7mywima/1Hi9sed6dUfetQPxlMiH/9bIgIU1Z3NWARJYFHQgUCfcMpb4Ua05UtzDAYU0
         uF15g7GgP352rnlDPppHV8tQD/CAXW8QIZrQ/2oQvSQqmtBaAIsipq75uOGB/8dv1Zga
         UP/43XF0LxeIUvkuhA1eGCrNTYy5Uh8NPYyEY/2sRBiPVXxRj99a9d4AH4m+ACgRARqx
         xodfjgpaAMMzhgyB8LfWKRLFC3HXTZeqXRc8vQC3dUKjNueHolm6+fKkbGU+bSpJyxk3
         kxlg==
X-Gm-Message-State: AB4q+uFcMXK369mTAFpwIdEgZZlMqzqmho4Tb4hIudnJTtkgn3PKaXwg
	c0XwNV+9c5SNIYtiZ6xYHInPuMY0dap/8h54BMOBZexV7wCkeheOe4VZRAC32Gi0G64=
X-Gm-Gg: AZFdTZesuFXZ0fUUqoLM93xfCwHeSRKVXmYjS82YywRmCEvvyed8RsJ4jYpqJo6rJYZ
	YpmbMqzYfdpHKzF3jdDNLUZVoJnDhltxDk5ou+RaV0spzU36YWiCjqFTGVMuCCYGiZh30ABWLQe
	lwnB6vdhVxWrnZNQY/6DQKYHOBXTECzISdtgeHGOEbIjq7bK6htqRe9OTYD09jYN4ZMfzUNiJwM
	u9LhQU+GtDFhEiA60uyBbWpvSMIrFNt6VriyVOogG2nk8cyQqqC1Z+VCFpFC1xlKz9rc96dFeSh
	DP/heWjETRrJlVi14q0a1oiIiVTELs5R9XeEF8lp7hj1eYKYtxWDmI8FT3msSOBWfezhbIRdIjj
	5ERFohGHzvYjYTcE0xk8wo8dhHg+yEgGALOREhTMeq+eU2yYJvM3kW8YIxe+VhapRg3mP5qWx4E
	C2ZL9GLPBmxMuzzFkwPEck9w7EkrpD9Aa9ZinnS4OqkAb8LlJOtmSHonHfH3Y4VNwhziRacdBXN
	Z0+Lv4ALDp04E62t4O38uDNa5R47ItHIqGVhNdYIt2CKjQN5euX2In2k9Zow1CiVuJ/ma9wYFRM
	L1fq/yjmpnNqYmbeSVZSP8rJAuRGY74R/JST2exg9yQmyox7NBkeNZ/DFVbDnBW7ZHJyrKKrDoU
	lzDxOFb9bu+oI87RHPDHvT0Goh88vvUFsP6Oj3cO46lYpTTs/Cis3+Fji4HPKx83jrCiId6h0Ap
	4gn7hISw2dn6/1GIPpOPzbccXFNVmF3EPudJiR9kpxmMBBPGTkvvMYssLIBZY09M7NRSOumTwjL
	KToCK8/Pg==
X-Received: by 2002:a05:6000:4606:b0:4ef:f2c6:e434 with SMTP id ffacd0b85a97d-4eff7a2d78dmr645853f8f.11.1797866185572;
        Mon, 21 Dec 2026 07:16:25 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm18145040f8f.8.2026.12.21.07.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:24 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:22 +0000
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
Subject: Re: [PATCH v9 10/18] printk: Don't filter sysrq output below the
 global loglevel
Message-ID: <aylCxmcIEoGDbpRw@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253289@kernel.org>
 <axtvtO-0BtVRlwSM@chrisdown.name>
 <ayFl_q1Qxtd0Kpni@pathway.suse.cz>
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
In-Reply-To: <ayFl_q1Qxtd0Kpni@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Feel free to ignore this for now. It is an existing problem and we
>could handle it separately.

Ok, I'll leave that out of v10 and send it separately.

>It would be nice to do have one function which will give the answer
>whether the message will be emitted or not so that we could all it
>in both printk_get_next_message() and printk_delay().
>
>suppress_message_printing() is a good candidate

Sounds good, and passing the console for patch 4 gets us most of the way
there.

>By other words, I do not resist on this. Feel free to ignore
>r.info->flags in printk_delay() in this patchset. printk_delay()
>is rarely used. We could fix it later.

With the above it's only a few lines for printk_delay() to pass
LOG_IGNORE_PER_CON while a sysrq handler runs, so I'll keep that much if
that sounds ok with you.

Thanks!

Chris
