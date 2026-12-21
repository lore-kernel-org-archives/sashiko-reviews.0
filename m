Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866180;
	b=EX2L9WvunFjO1Qaj7wplFRQCcnHvUm8//By0t9xZlEiz8FMsVoAuFruK9PhuCnwSIwBX
	 +5VkYkDuaF6oC2HG8FcuQeAdyVj5RYtL1WkBD/kHnZ8CpGuR4+X8zwahzQPPH8JHIkMMr
	 Bbmz6HSVWXJ/dp9W4+JYfTOtLUcrzg4/1/gkZlGErh19qEfv/a5tpfPX3Tkvny0Alt9Cu
	 WYhXC8tFncl+Tft839asjmMbCllPWiRFoW9g2IV1mVq6rzYQNksXUYe2BU71Fz81qUUwk
	 ZNkXwFN2QAm1uheUpCRrclOM5HQmxhMvhtsEoLmwiI5eC2KIqnSpQuo2cqpMYwmxgFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=SMfXy3fDBey6mfO3uVDsj4wwaXZ8oR5bKNeakp6iJFs=;
	b=cwu/NFme7lh5F1XZjqUtSd8ydhj/3VIfVw7WfFxmScr2b3AW0b4ELNn1Oz0GPW9lIjBC
	 Xe1IrWMYSv1lCV2PetjHPkCVAU4Kq1F4jc1ZW9nHBKHgVIx3UokdSIHo3yKKnDjZnO9Ow
	 KkBha7BuGKtPSIfHtIav8MOuLYJEC/3El6mgWuCiNRlTnCJrizeg2xaHheuU5Xbd4OdcA
	 G7qWEFa40MzYrJWvoUsTBe8htYYBds6FE3ZxBlK9yDykWmhmYq/Tbsjdt0AiGZt1rll1N
	 fCilab7aXJR2t/PjK/gRvMFxVln014gWuQOiKvacZhhC2EXRXdaI+kb8qlLj++jRCKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d0coWcGa;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723C3606A334
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723C3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d0coWcGa
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so6412215e9.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866179; x=1798470979; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SMfXy3fDBey6mfO3uVDsj4wwaXZ8oR5bKNeakp6iJFs=;
        b=d0coWcGamO7B3DqIaLz8tEwHKARp07Jn8MD/wWaIOUZESuzEo9E/BOen0jJxp7gEhC
         uJHM/PrCfEYH1xBchvUUXNesujw6YHDP+Ea928+i78bHozzuWpftrRvbrN77rR26UkpP
         2QNbDkzT67xt9ZP9Cf8z8tXZ7qFsFMQoLquaQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866179; x=1798470979;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SMfXy3fDBey6mfO3uVDsj4wwaXZ8oR5bKNeakp6iJFs=;
        b=Mjj5Mc/oNtDU3PIJ9EQEcyf1w+CGePnER7QxrwY9dm0yGaOnd42b8wmBnZuS/s3hGU
         wgI/sOQxcqEVyvJ/6qJ5aA8QGldI80sEmMoi00RlZjUXyHrqVjTT9D/7gE+p1e/72Xo0
         TWnjDBHAVk730xP11U082eyn9iPmoQH2p1opZMmlpxb3fpqRa/5oZlQUo82FqzJOKaB2
         xvDaywncimt7ly2WHdYeZiyli1zFQhoFy4QV9w6o7Ru8ClG05SCcn1VeChIFwA5igvkM
         Nhpjl31rBo1hj439g1kZNDSw4dwXHxXmRsvx0868BvL5hCAl4JI96npbLGr7wbdqlV1k
         AyrQ==
X-Gm-Message-State: AB4q+uHV54T35qpHAPHdFeH4GP2KJow6oUmEzjGPie7NPHil7OWTUXXY
	WfiIGNEvj78seTJU7OHumfjzI0DYQWJVmLBKSFoEZttRuqceENs4kNCMDCyaWY2WI1o=
X-Gm-Gg: AZFdTZdmWqSzrn48KCqHafskwq+151G8E/iB0g4SJXDkwjb84T9nmnuRrffV/gBL5AC
	OrxQ/SOOyPDqLIkiHU+DVK5eyC3MYVyDu6KlCu7dokmL8cIq+GPd5Tli/tGsbZnJ6ZN28CYbKve
	E6cRyHk9KDu6AFPpjSoWnlcmIHHwI4yCxwPI+ohezGrrywdAx3iDYZMGs6xlEges0EHEAxiNtlg
	5NbsjKwXD75qfvM77HX1bUuoRSXC5yglHI+FHAjVF00a3Ceq+LCBNnyBV5Md8piLPFZzUapBi73
	r9EZCUFVrlTAqt7Xk4szqg3Es/1Nmx7KEOgAzwUigGY2CTnfcaja52ORUPeKIkG45Sfq9jb0PAH
	Qjrvegw+NCeqsDSxIYF6Gx0/1XWXFitvveEKGDN+8W0UERS+OzunwGXNbB//BFugynBAVRZc+Ot
	fg14Xdhhw7Wo6OIetJGCTd2ehha7P3VGCXf3AyN1wbddcb3k3e1P/AH22c2Tf3fMVgYxS+iZJUt
	4X3szTWbXQ4cwgAZ7ZN1M1KbGWGoZ64vfJfKvGNeejQZ4lxMacgZfMc7az9DGIXLuft8idlWPAI
	R6sHAOzN3bzhTY8gVXYXLVI/fJTUBmYc7p0LgzC5GT94HmElORnuxkDig6QmA4jwGsG/lGar/Hy
	gjUMAuVe4pfvnPeX0oO41k92bIWwd+EI/GG1CZVMpdkal/56hpDWMIdhP0qcS0D2RmqO5xoU46w
	eNBwHUcrDj66zcRTwHd0ppb7axAmJcSj89XDIg5GDK2I46FOC5XuVz15W19K23wpBv+Sfr9e324
	fsxH0Rn0w==
X-Received: by 2002:a05:600c:c096:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdb4afd3c8mr98334745e9.0.1797866178995;
        Mon, 21 Dec 2026 07:16:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm18346394f8f.57.2026.12.21.07.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:17 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:15 +0000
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
Subject: Re: [PATCH v9 06/18] printk: Introduce per-console loglevel support
Message-ID: <aylCv8hWcAWACSqL@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253281@kernel.org>
 <axtvr25gWQdwHibM@chrisdown.name>
 <ax_-0yFytjSOwPhQ@pathway.suse.cz>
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
In-Reply-To: <ax_-0yFytjSOwPhQ@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>I personally prefer the 2nd solution. I would call the flag
>"LOG_IGNORE_CON". I think that we could set it automatically:

Ok, I'll do that in v10 instead, as its own patch before this one.

As an aside I think it's needed without this series as well. With LOGGING
set on printk/for-next, everything kdb prints shows up a second time on
ttyS0, since an nbcon console only gets to the record once console_loglevel
has been put back.

>+	/* kdb writes the messages to a console directly. */
>+	if (kdb_printf_cpu >= 0)
>+		flags |= LOG_IGNORE_CON;

I'll use kdb_printf_on_this_cpu() here, so that a record stored by another
CPU in the meantime isn't kept off the consoles as well.

The flag also needs to win over LOG_FORCE_CON, because the sysrq header
line which kdb's sr command stores ends up with both. So I'll move the
LOG_FORCE_CON check into suppress_message_printing() next to it.

One other thing thing to be aware of I think is netconsole. Today it prints
the stored copy once console_loglevel has been put back, so with the flag
it gets none of kdb's output. I think that's what setting console_loglevel
there was meant to do anyway, but please tell me if you'd rather it kept
the copy.

(Also in terms of future work vkdb_printf() then doesn't need to touch
console_loglevel for this any more, but I'd leave that for a separate patch
series, lord knows this one has been through enough!)

Thanks!

Chris
