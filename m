Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960176;
	b=PPQLj7YgS2gnAKjP5DOSnQqHZ/7+6QlTtx9IpMmIBR5tIhP4Putqg3T9jTjqcKfHVCPI
	 5rMxM3eFudis43k/5Cj1PPCL1b+eiU6btunfW1cARq9VQnxupT2n+1rkDxtqWdOD/v9pT
	 Y0ukG3GoCw4AI6Fgn7biGnTWZi9DFI5ifwoOh5wy9fd9o3q9UdFLNZoRkB6W3XgtE67BP
	 +12fmnEyDAP3bxrfm2bDSXTkGs+OdxtEtFqy/3ptEbF4KdjNKlhd8GW8/LT07qAa1xaBi
	 1ct1cMFepYo80M7ZKaG6MEE5ijWqvlbRBgVXuO/IacMZWCLGc1jZWyzsWubmMmj2OFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Muu9Qvubrtk5sqzlIZ1TlRKWPAVdmUc/defS0yxAJME=;
	b=rUb2wz8WQf1rWvrOf5vWV1l9tQfgiPu4Vbam6Xc+JHbsKlDUmdOpcSil4yp/VEkaI9LZ
	 xnXDLZWKROZp8Eta9QxP+Td41vCOYUL65GCYu55YX/t1G7TEllY/0/yYNyTDji4awi2kG
	 LPxFyb7LBMiG0MaPnWI1Fxjum7sTv+xrw4nUGpDz50M6WHFTl2UHvojo8C/tesQJrBfuu
	 /fyeFstDKFvEcFXwWtM7YJtslA+JCEnZ7nmBBwKEt5Jxyz9wJj7TpYwsw3tR4hGHuoQSC
	 0w1QKWk+3L0ng4EaPFvHKZOZyFTivf4CYlAd343wSMkIHj2fznGZUE5Mpyy4AoaGVew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JxH3Dcbu;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0647D606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0647D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JxH3Dcbu
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da7d18f2fso346353d50.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960175; x=1797564975; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Muu9Qvubrtk5sqzlIZ1TlRKWPAVdmUc/defS0yxAJME=;
        b=JxH3DcbuwfGAIkAeQTfMQZI4iYPx/xnY4TgOdgX3RKBCZoTSKl+prrVOtb4YbbjsRg
         D+Da4Zc4RS4CR/f0+nwll1z+zq9PAQIn3pH4yMYU/KwJtN/v++7/Xs2SVvgVhd/3udhA
         iPuIIcxP8mloeeJ7MJQFlhXL4VXH/67yLlGsk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960175; x=1797564975;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Muu9Qvubrtk5sqzlIZ1TlRKWPAVdmUc/defS0yxAJME=;
        b=YLBwk7D8bw2gCzr5Pi0Dy2v+MCm8azqdc6zBZgjOZ261kXpJEW/eaaKMVHv9b2YNed
         zq42zE4uUUwpGuciODSTl9qOD/sjSNpmGYS6w+LH7CqFpdAh1SNsgSxt4PLzqDnTFqQk
         e96/CG9nS/Y7oP2UO8qMOKBplwe+kYmcUBxfFMPT61m+6h3AEzE5bFbRRs2r4mQHtZi7
         BJ4uJt/fRMv2SbHFIuUksoYhMScZMAEi1bx2hPMWCqDd1SCT3Ob9K2FCx1HFZcDlqvng
         +hALrcH+lYz7+8LFmU5folF+O91lyoYR0zqdCZd9u62Q38gU5M7Tpg+DqXsXALl7UXQW
         L5zA==
X-Gm-Message-State: APuU4Z9SSEVHtUBd3G5lGqxFuOYdJ1lHQI7BV2uRTcZeeOYv1E7yUUtt
	Jjx3cru8OdVv26U8OyNE2eCVs3T0xxnV9lJQGSaII/ZGVABDahysJhZt+PW97TQ2UtkQydsS+Ro
	clwUGi0Ltfqe/
X-Gm-Gg: AZFdTZfLtFcjdlDZrhimYLhgBxfCquXSS1DgKPqHUCOTmL80LGbqDW7zLHpt6RpAhcN
	DZhj3J2atMjZFyV3Ak1JFUnPni+j4BasilbVGf0t6gVh/08TfVIeg8qnTtE3TCp59uLGwIKqDNg
	Rkg+s6ESn+B9xoNsppJHoCRU4VqmQVDxlasI/5VO7igUZJEfOVHrNgdWcvVCLXIaUjnvvfd3/S6
	GriDRid1RyoSuy/DfzXussXB/57gHNFvyLegb0e1PQ7Kwq4/pRfc4uoZCCDuhoP9TzqJJmojYJu
	km+Uldw0vNrOPYgnLpQQ0Efqjy6CVI3H16xjvmXSvFHOET6cmW4VJb11eDWPxwYmjt1dk2NpbXB
	YszywvpbO9DU6sUmn8GB1VhTYwfAHwmoI+mjZziq7t+2Zjzw10ctA3HWfuyjYUNb0PiZd7R9sID
	+Bgq2V53ApPsVmFz7gRxVBgP16HcJGR5zXJrEOS1bv7ekQgAMw98yBrg/3PcDB7n3+v1e2+zDzP
	RknW2v3q5GbZSswf4FnON3KYEDh2hcbIZLn65Yqjg5lrTFUw+jP6rqMST95ZcH0MJWLuRcAeZpy
	M9aUsySycbM+zetS/EUEVVWvNtRqidXVY2iFudFGggY6JmYsOuU8awEfmWGesz/HqIjPXlVfNPb
	C+LADZOlDoaMN3lfqIf88w0JDwhfJCdF3XPf9tl7duFb1D/G1XzSe0WmusiyLlDPxBOQJ5WbnxA
	67EVzoQA39xTlhulSU2NuFDwaNkJC/QBDCwuTvDzy75RPGCGm/GDtdpVdgURrXqpqPbnGwU4knS
	y8Uuc85rs6emQVZcpU=
X-Received: by 2002:a05:690e:a44:b0:67a:4920:f660 with SMTP id 956f58d0204a3-680551569edmr193614d50.11.1796960174934;
        Thu, 10 Dec 2026 19:36:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6805082181csm687983d50.1.2026.12.10.19.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:13 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:11 -0500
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
Subject: Re: [PATCH v9 03/18] printk: Prioritise user-specified configuration
 over platform defaults
In-Reply-To: <sashiko-outbox-253285@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253285@kernel.org>
Message-ID: <axtvqwtVUCr2bBxf@chrisdown.name>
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
>Can this overwrite c->options when a braille console entry matches an
>already-added console?

It can, but I don't think skipping the update is the right fix. In
console=brl,ttyS0,57600o8 the options are the serial settings for the port
the braille device is on. When ttyS0 was already added, we drop the brl
part of that entry, because brl_options is only stored for a new entry. So
one gets a normal console on the braille port with or without this patch,
and the patch only changes its baud rate.

Petr's preferred console cleanup makes such an entry update brl_options
[0], and with that the braille console needs the options from the same
entry to come up with the right settings. So I'd rather leave this as it
is and get it right when rebasing onto the cleanup.

[0]: https://lore.kernel.org/r/20261111154816.71103-15-pmladek@suse.com
