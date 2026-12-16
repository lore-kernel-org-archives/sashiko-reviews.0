Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414316;
	b=eI7xgFmC3fChADw26196897xafMfb4iYPCSj/H9jth4jHc9Q2egbiSY2B7ziEwqUYEsg
	 W8XaKF3MKQCVjuD4pSJRjPp27EWHl14ns220F7E04udHa5Y2FqBq34fzTZvZe94iNSaEt
	 Q4mcFHySPkkG1A446v7qy9lUXFjLl3EzYGWYOszGPdL1PKrttrIx2k99veLoG7dQWif0+
	 AQPKdIveDL6z8QSAVm75J/bPCyKy4lN0mfcmy3hDevW76XN9O/1XFp2NhnGscGHOKsTXn
	 KQ+/xtj4zUklaFCEnSghlNcoN2qhkeeoPLjDWkMkRasXqwxbMWWRGuNhlCHwTfi5Sag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0SGLOke4VzzmGNn6KtNvCtBi5goxEycxQppliNvCb+0=;
	b=WicySiK8rW7a6Macec63uS0UPXpI+UV8bv9JSnN/fGfzAnP9QW+gj4K+DopnM9Zdq4m6
	 PxGxZlPKz1gRh+j+EzWogc9wCm8vKDOjYZ8mUTEjEa7ceCQcF/AwOxTltzfqh9LufsfQ4
	 Qis9nPX0vIViX65/4tc2lGu4F9F1fpy0vtYT/glF7FcFHqenIvXbI9LyG2YDMWQQtZJ/1
	 5R1TDbW9obcs1vh5tlmx9dcosXyPghZeJNwrzgq+eq4OApKLz5HLs8NKGoF/1aZhkx5VY
	 /+6bUqgBhio+Zx7sild8LWqBYrXffXXmFuxk8HcrT0ATTlTihlj2bGl9bbC9W4jTn9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+JBuE00;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790C0606A327
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790C0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+JBuE00
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so11750705e9.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 01:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414315; x=1798019115; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0SGLOke4VzzmGNn6KtNvCtBi5goxEycxQppliNvCb+0=;
        b=l+JBuE00Ufd5+vQ2RFIqpsVgoMuUk+OJTf7xrxuVA8CaBeEYvjEQdaJk8GAlEav7hm
         04TG1YtYB5CsgANE5N8+aMdx/JRTVDdb+V+kYztKP2s4cATeudxF8hx4ThFQ081Bc+XZ
         6sY4aSW8LcUyZpLpHqrvhS7kL/95qvroxcMZx03Q7xgElcXlbfMB+BkmGiRydOGG5OMY
         7T/pwheRhN+y2nM7ul9S9fmda5IhrW8OiQ4RkClQK4VIGCoplBIuucsjSPF00qh+201P
         xvz+QyNIchTRR9mBi3rtDO8KUF5YfGYsgZY5wilRiVs/i2f8wYyGUC9w4OiUs0LGr6Qm
         EYkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414315; x=1798019115;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0SGLOke4VzzmGNn6KtNvCtBi5goxEycxQppliNvCb+0=;
        b=zikiqjVf+6hXunO5f6azYfPOAs9D0IWYhdvFgLGRHO2fqxaNusW5nZDWcUNBhX7r9M
         h9UqrToHpcEgE9mkiXiZBa/v/hYPBDDgoVB/BcnuS9tdgVObCVx/Zr5nvp2OTCHCUYar
         a7TAYd8iM6xVDK4aWsoGKmPERk1qodq8xNIQcmQNWHmxQ14dgzSYUaHvl/Oel+9O2IjX
         Bcm/hctyT3F1Wu+sAkOZcd1m3SYfmdFmtIVOS1SGSsAPTtQBXqg0boM0co4FWy0lJkup
         D7fqI2ssARY5vP/E4zOHer5tHEW/a0LMi8MdRuXiwZOYg+p1nGnoxSpCcdDoin1aw52Q
         4CoA==
X-Gm-Message-State: AB4q+uFQGzU0AStr4SGGv8cLA6KK7U0XRgluJZCg7SnkkgmyJoswbZZB
	esK3TuWL98HaM+sCYxkje8XDLngeujHcRLSpDE4EpYiei95hV00J/1zCxRWw5C4S
X-Gm-Gg: AZFdTZdxK9xdhvHLpA8v45YtABChxsS++7GE7AVP2CLLwFXSL4okPNEhXBU9n6GK54j
	1vO79slB1YgULbSJG0HCq9xEzhHQXqvM/cdPVXvUoHyhOaSEfCam4tdJ0T3oFrofXM+TFY0I3zT
	qhslOJkJiP7oEuGBr7OMB1+tc5Ix9sYVspSSGIMiaYzYKahEvQdZHC999BGBFEkzLyqE0h13p/v
	9JRSUzhGbKUsTIhbeb1nA9ONh4Wk/dMxBqRlEflafMmeNs8euGZiBv4ITZLn1OU2OOfoVLO1P3b
	BnpMy2elvI+aIBqd62IGhXpqGkCwzUALeG8veGz269JKn9hEqgryOYvxkRUoPV7PUW8tbE3muRk
	IJ0rfYBeS/i7MrELwSqFttO0EvTjTt246wyZcZXWT9uMZTOqFwylNpIT/h0X9r9rsnb2w9LBYdI
	+zM3r4aavThmPYD510VIau+EL+n2dgoLLwgdRpYIrxbili+M0nOOokDpQ6XwZdfDJ187EitahYK
	Nr4sobY/q1Zyneh7tUu0hcW1gpRTVaUJOiOWB9EKtwm5rTzizeIiSQWXAwHqdHZo6iw3oja6Rw/
	4aBqWUNIyLvVwmvpLJSt1TI=
X-Received: by 2002:a05:600c:8b86:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bd936cc181mr30591495e9.21.1797414314674;
        Wed, 16 Dec 2026 01:45:14 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm130195845e9.14.2026.12.16.01.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:45:14 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 16 Dec 2026 10:45:12 +0100
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 4/6] bpftool: Show section of section-relative
 address location
Message-ID: <ayJdqEJacRlaNZLL@krava>
References: <20261214213350.856157-1-jolsa@kernel.org>
 <20261214213350.856157-5-jolsa@kernel.org>
 <sashiko-outbox-269502@kernel.org>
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
In-Reply-To: <sashiko-outbox-269502@kernel.org>

On Mon, Dec 14, 2026 at 09:40:25PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpftool: double sign in btf_loc_param_str() for negative section
>   address
> --
> 
> commit 34dc4ffa7211f97a9606ecc613941f59d7f16078
> Author: Jiri Olsa <jolsa@kernel.org>
> 
> bpftool: Show section of section-relative address location
> 
> This commit updates btf_loc_param_str() to include the section name
> stored in t->name_off when formatting section-relative BTF_KIND_LOC_PARAM
> addresses.
> 
> > diff --git a/tools/bpf/bpftool/btf.c b/tools/bpf/bpftool/btf.c
> > index 71e8043c1ffc5..5104875831295 100644
> > --- a/tools/bpf/bpftool/btf.c
> > +++ b/tools/bpf/bpftool/btf.c
> 
> [ ... ]
> 
> > @@ -248,9 +253,11 @@ static void btf_loc_param_str(const struct btf_type *t, char *str, size_t sz)
> >  	if (num[0])
> >  		op = regs[0] ? (negative ? " - " : " + ") : negative ? "-" : "";
> >  
> > -	snprintf(str, sz, "%s%s%s%s%s%s",
> > +	snprintf(str, sz, "%s%s%s%s%s%s%s%s",
> >  		 p->flags & BTF_LOC_PARAM_DEREF ? "*(" : "",
> >  		 prefix,
> > +		 sec,
> > +		 sec[0] ? "+" : "",
> >  		 regs,
> >  		 op,
> >  		 num,
> 
> [Severity: Low]
> Can this print a double sign such as "address .data+-0x10" for a negative
> section-relative address?
> 
> When a BTF_KIND_LOC_PARAM has BTF_LOC_PARAM_CONST | BTF_LOC_PARAM_ADDR |
> BTF_LOC_PARAM_SIGNED (which btf_loc_param_check_meta() allows with a
> section name) and a negative offset, op is set to "-" while
> sec[0] ? "+" : "" still emits "+".
> 
> Folding the section "+" into op when !negative would avoid the double
> sign.

kernel allows that combination, but I don't think it can happen..
address is an offset of an object inside its section, so it's never
negative and pahole always emits it as unsigned

jirka
