Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866164;
	b=wyin3LSiAQ/ZTUhUHpjng24qdKQxtiKLwFou77o94I5NduKJ7CDdulRhM3PU0najqI3y
	 08hAaI4ohTKe8Nx4YrWk+Z5P9aDLvf/j9dh3SfE9K+pcSxt6iokLtcEkXkB24Fxev6cli
	 zDcf2fdX2XiKkzQuD2JyCxhVaedY9hr8dqp/9b1Ooy8Nyy7aH6R6bPCm/tnnvkaExpO0Y
	 4alesVh1og/UdtzcJO35f9VYqNkcvipl8t96Kl5Eo31RcjdU1OOorDUx4Njrmp96H3eLQ
	 woTP1zTbKFU8A3JT7ppEcd028aXCFSqoiS2KH8YcP2ChP8wlptKtob7zdRETVDRi+QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=4OzXBE1sajNKlpubf2mBrokrBURoQHbZa6un5YO6V94=;
	b=EYfxTxEG8gq7jRmZpJL+3UcGReXneZ0gVKo9aKt84OQTwVkFIxenn8FNc12CjNaRqvFy
	 4y2iBAXBjah9YEdF4376hRIJdhKFANmGFBdRpZa8LPtX6G8Z+4DRNNsmi5AGk8R4D6I2w
	 moT/5YH57UVQn83EvQ9p4ag5m/O05KF7hVb/WiFKARkrGWQvzKrX9glFbIsM4VlL2U/Ss
	 ue3zs3R/ifmfQfrh4DjESyJe0LzuSjS07RQljIJ3qmcJf9v47lq3AyUhblnv6i3DBy9MP
	 UlUM3zoEfGeZ578lBVySHRdFvuB73w5tlbPMo1D7fRc01aAr/3ZPhpddmfg2Y732KGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I8CGqIlE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829FD606A335
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829FD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I8CGqIlE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so2075955e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866163; x=1798470963; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4OzXBE1sajNKlpubf2mBrokrBURoQHbZa6un5YO6V94=;
        b=I8CGqIlETmR4uf59czcRidyIJJnmk0aQDlOQqZCuuckvbTYdz+PKpp8vDB534On6/7
         dqEn5srIOGf1uvHgyXT7JivTUI8yOopFUMhFrp95aXSX2VjL6QwugFOd0XM9Ihc3jpnK
         RZbTU4HmA48h95GtIr3OdJuBKtti7VoTBkQFs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866163; x=1798470963;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OzXBE1sajNKlpubf2mBrokrBURoQHbZa6un5YO6V94=;
        b=EvwnIVjHYLHoDfWvd0rbztfNeqiTf6YNwSGOJXxChUYsv3xFunleIcYgMzdKQiiwP9
         Q5YOoWV32lEUVItfZ7d/PKDpMWdcG5wRHCCKYTf1a0SRhBE+g/UXoMa4Kjn+Rrxucj8/
         MHUQJ54fzT1C1ABfPe0MPKQmS7NytkwEP1Sz5qE6ZfrbBcmA9gTy9PtuzXt76SViiJk2
         okp20i3rEvgmq+O665820hZiza+9cwf5D9lI+xEX0VZpPrKdE5R9Zziz764b+/bFxIiV
         34CTpMjt1hGkA7NL80nUiwyQOh9dv7q2nRnCihzdMZKM0cu0kJyFkNV+w7RgFA6QGrVG
         Zk+g==
X-Gm-Message-State: AB4q+uHc+EFkpUDfnIs/jIU0z/4shnoJF6/eKKZYZdaPe8pwfDcjRQ3X
	D9ib9hd6eGCA1dQx3WRqkjUQjhFio1ZAjGKBqUQXlp8p9qe1UTn5juNdQpNXCmTiuOk=
X-Gm-Gg: AZFdTZeKQ9/6Ag7a6EEnkd3XqainqDrPXCRClZkXa1v84yEutbAx96njNNhptPsh1fE
	fwNaV5lIZOvLHyPp3G5Y3Bz4Tgw9dCpRQPQzjOkOniTX2EqpJsE3ehS7XwmvFBruTyg0qtgdrcL
	/hVTK3gGvNeyDn9uQA27V+BeA4RBqB9UbNEuiqEuomceOhL3ramnC+E0p1zCrJ3sKi3BWVZRaPL
	TLtYvW+3WHv9OnYqMq0JeYI2+25fz8cgpkWiY32wv1wJBxb68BY9GlNzmJ/Z3jIgGwpFtdGVgm3
	cQBzfjgcd09AwJZvxymOIdBQrqi6v3jf/deQOapb2Gsky256etJUcedcdHCzMqxue1TfLWDxXzs
	X4AGaiNOcDu0uojabJfEq1HYBGU4dpPzBz5K+sTxeRLxRLx/rkZi7//MNE4gOVjLdh8pzj9Tdis
	Km4hUy1WcI0JJNjzBFZtK2kTll4qMLj38g4LNC2UUoGYERYxFyz6GPdGWvERNJ5oiMEFEiEhZ/L
	LHuQE5QWL0cnY1TxX7goklbo8oMtkQNlRD4XrQhZkOZVjHEsrZa7X3pxA1n3qHlajR9BW6p+TWM
	cYvC748hsDTr0mzKtixMKhg4e1PHxOGTzVi9rtF/mxnR8L9XdH9S5AJYevAj8/pvwHYoDaVloxk
	e0HHqAHAD7HxW9pU3TYjz+Q9ze5xPdUuWOLmkI0Nf5cgr/vWh2T3wZID12gjAj0AuivTYJRMuXT
	66NwjBQo9BUba2lDN5qMAgUm1pXKUWOaeGZItrpWE8yOrWvuOlW8jHy43fTcIXHTuTUuSBXJiqT
	1MorVvYLA==
X-Received: by 2002:a05:600c:b85:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcce21780mr6955775e9.2.1797866162852;
        Mon, 21 Dec 2026 07:16:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm262084345e9.2.2026.12.21.07.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:01 -0800 (PST)
Date: Mon, 21 Dec 2026 15:15:59 +0000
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
Subject: Re: [PATCH v9 03/18] printk: Prioritise user-specified configuration
 over platform defaults
Message-ID: <aylCr4rfgJAhAae2@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253285@kernel.org>
 <axtvqwtVUCr2bBxf@chrisdown.name>
 <axwXWV7-9o0Jxhge@pathway>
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
In-Reply-To: <axwXWV7-9o0Jxhge@pathway>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>I am a bit confused. What do you mean with "leave this as it is"? ;-)
>Do you want to remove this patch?
>Or do you want to keep this patch as is?

Sorry, that wasn't clear at all :-) I meant keeping this patch as is,
without a special case for the braille entry.

>Anyway, there is a risk that this change might break some particular setup
>when the options on the command line are wrong. But the new behavior
>makes sense. And we should try this change in linux-next and some -rc phase, ...

Makes sense, thanks.

Chris
