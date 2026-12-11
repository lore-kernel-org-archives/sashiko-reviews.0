Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960177;
	b=25Xd3MSloRTtm0RgtcZTqbAiObYbBVYjSeGrGT3eYtLyMd/NTQCPnIcDyEznH4WOwAV9
	 cv/m98kTG16sMyu/qr2FR2lP/9PU79/PYhp8K2OoJAldQHSJnq68XPsRQXNwyBWHT5/KS
	 qK2pBbzVM0pEkbBfD2KWeJ/gwu09wXFINKoGXLCgkKkFFX1GRgoGvWU0afY2ao6AYl5KK
	 IbJR0DGASc0vHJGlnd9A9rBfnFnBFfIhkY9oL/E+ujNLOSmxiB56q5lPSUWYRrAHrbIrL
	 jwl8QwdV5PCigEvqCC1OFAecE1OHEr4arbWu9xeqjL3YY7SmngxK1CUV1YIgi2ovlsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=9q0s+5fX7yLrgqY+ldm5+bjLtqU05NPpQCMvfDvvpE8=;
	b=jKO62nXyVPuv8hYlqwsMJgnSO0bXAXj0nd4X7Z0cuVSGhfGkRQhC8xTlgcw1KKxo2x57
	 6UES0HogJCSbOC8hq9fUlSSIu6ffvK0apLmRwjR1M/M82kapybFD/zdIfH0RiBz3efcVr
	 UiBkQII5ISByEOjCw/gEtOthI6e8Hz74nyBDiR/ajOk7/hgtMY8qxS6pOVL3+dNlLXmiv
	 AtPe9v0ZX/jbErFS0xvMSnlUzr5wBRvg9c4y4qk/kAInTf4zxDB5Kq8rkJpouRTPKA++V
	 tY9rGgSZmP/LUcPO30T1PMpGq7Nt9S+bzL0mX68Rz9m+0lHlyqeX9R1yrRUxLD89OsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="u17H+/Yp";
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9AA606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=u17H+/Yp
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db1f6f50eso480378d50.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960176; x=1797564976; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9q0s+5fX7yLrgqY+ldm5+bjLtqU05NPpQCMvfDvvpE8=;
        b=u17H+/YppzfpqUtdHrQvylf41KeNMTUUIS4VjMtSBzHpEEdYuf12K4QlAFizbopXgh
         i5Vo5+xzsvG1J4jNnStgJpkEoxc9DhS3Ze0aNRggL4s9sB0oFVlHNZ4uGnvixQfrvWI8
         34TGBJ4sgAqsHTuWIVobB3v1YFHWT0l2Bw1Rk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960176; x=1797564976;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9q0s+5fX7yLrgqY+ldm5+bjLtqU05NPpQCMvfDvvpE8=;
        b=KR0xThnZTczW89w0jBtt4S/Bm5bhVm1WALu1dti0WOWzW/T6S7pwbpnzL7TEhe8hyk
         di0Lqhjkn+xSMuRCjGwsm2zerglCbdTRto2lH+YAk2Rp4k1xMHD1DmnDJSMIV+2OLTNI
         Dc1oS7Wua56IBRNN3CJONcYZm60jzMZJX9rA4ClpePoxA3RI2Dtdev4b5Iy7K4hnZ/Fv
         D+UoJMcJEvV4Sacjhx5OmWNnsAhYr6AeB5V7+BaW6TzELxs1hi3DVjm9j98BdAaDSu9L
         /xfY/BXbepbp8/4Te+ZfjFxVFlYq6WJiYNWWZOU+FCPU3kiEGqRKs+eAlEPMgi801kGv
         +lfQ==
X-Gm-Message-State: APuU4Z+D9CnKc4Y6DG0auQeYwPiseA0Hj647Uv2pKgtNz+CyvbAtXF+q
	wbMaz0qHhhZrvqsqma+Fh6bSGCtOjW/+WQTv15bY47D3UUToY6T+ntDwZ7Tuhqoctud//4x9K6o
	wAKX6k8KfsE9C
X-Gm-Gg: AZFdTZeY21aZJpKeXtU9McnzePaC68QAuo6PJKhj8y4bza4wEWPpHhhbnOkCVHnZh5v
	vQTggJmh0sqNlq2GCCV11xbbjsf+fd1lwAUcSKxSr+eastvJtYMYUKIaFCXAIXZdAccZrGegOan
	aif595AoXikzpZb5y79cE1TA9dkdv3X5U7cBq8fw9ka54sD8uJLPRHDLZqRQGpMP0qxUfJ+IBQL
	M43qqy4HTFfbJ2OEzwvlmtaYbHYmzp/dvtG1XvKMywlHSvp7dJG/deZOtTHMlK8F06x/0q0+imY
	eg6MpVjwuRl4wWt+xD0YoIyF25zZfsjFCKMWakZyORUwj7sJqv8TXjGzBd9BmzxPVRsozc9sDY9
	Ks2M2/efeoaCUEF3MbS6h9CpTjqd6rUQqGa+q11eCEMyuo+JtAh/vWI4pja0DVQk+1INZs1YHWz
	4lJRv2SK4qE24IA78l9ApRIL0aad2Q5VZ0zRlUoED1w6XOtoh9aGODsuRG/X09boP+ctxp2J86G
	TK/Bp8oeNMoXSN7BmlThQRAzmLL2VJqysUNUPZcrNYwVbYPa1nnawd0m/fTkGUveLe2TOtJE0t+
	6iIw7pGrA+nR4Z8lPqbZU6f8e/YB/OxedVZIermDTZstyWobM+0QneQZiBiPJwbOLht9Sl1YWs/
	L07uuHyYJK2MhuGPMwiOQ3uNLYD9SBusH6dbXLXNBlhKp0SbwxVuhTbrCe/zz606hH88hso2X/B
	ZITQnrzlLdPlekW533d2/KXH0iZVUoTJOTqujQPYN/NfvSpjzM4OlokoPxBWyuF8GAYi8im+9Hb
	0nXHTRdZfB71lc5VB0X
X-Received: by 2002:a05:690e:4384:b0:67d:b1bf:c425 with SMTP id 956f58d0204a3-68050276673mr475370d50.96.1796960176214;
        Thu, 10 Dec 2026 19:36:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b5d0f9sm651257d50.17.2026.12.10.19.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:15 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:13 -0500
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
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
In-Reply-To: <sashiko-outbox-253276@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253276@kernel.org>
Message-ID: <axtvrdTnNAbibY6V@chrisdown.name>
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
>Can loading console_loglevel before printk_get_next_message() cause
>console_emit_next_record() and nbcon_emit_next_record() to permanently
>drop messages logged right after raising console_loglevel?

Hmm, yes, I think this is right. Before this patch the loglevel is read
after the record, so a record stored after console_loglevel was raised is
never checked against the old value. Now the printer can load the level,
get preempted or interrupted, and then read a record which was stored
after the level went up. It's a single record on one console and it takes
some bad luck, but it's a regression all the same.

Petr, John, the callers pass the effective loglevel because of the
discussion on v6 [0], so I'd like your view before changing it. As far as
I can see the choices are:

1. Petr's first variant from [0]: pass con->level, and have
   printk_get_next_message() work out the effective loglevel after
   prb_read_valid(), with a special value for devkmsg_read(). Patch 10
   already reads console_loglevel there for the sysrq records.

2. Keep passing the effective loglevel, and accept that a record stored
   while a loglevel changes may be checked against the old one.

I'd go with 1, but please do tell me if you'd rather keep
printk_get_next_message() away from the per-console level.

[0]: https://lore.kernel.org/r/Zz3P_vDLiNNCLCQR@pathway.suse.cz
