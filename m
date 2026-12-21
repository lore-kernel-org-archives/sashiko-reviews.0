Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866193;
	b=KPXXceJuAQ4v2kDUJY82Hj2vPEnxc8iTyQ74cEHXId5XVelM6R6mPAmjyDIrqQfbVi4O
	 Ir0ntfkAvB1+GGLdxq4RGUQeqyFgb1FISwUB8NUiuFNbyD0hBpewnvlC9PV6DY8rh3qPG
	 tcdmTsakI3nlJ8y7eS63QOHJx61GoEzNMcdW4PCgNF3hlfTNrUp9r0ZVMOtS2yLvPlSL1
	 Q04e3RfYN1Gwa0er8IocELVMWNgdaO7yQmli7ezMF1SCEtV3x2GCRCCRj+EyPqvjwu2Ci
	 LsKDTh7OHvY+e2eyxp3XTTcMZy0fm3uO+E3MuV+QoNbeaKAn2cc8v+w4sENn2YrmUEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=pXTnFO542j1k3Y13qAGyuCFEWAKHBvOAuRFIpdY3Hko=;
	b=Xd6bF8GNehlBgt64Pm8POidJAMH1raoln3sU5vjI72BbVGvA4Qi91O01MUbs0EaUJlEH
	 Hhg7brX9M6pp4Ic9TgXhQLLvKJJJQefd8Mj8TWXNVL4bbHocBHIolSKt1zGpHT7VLpIof
	 s/rjm6RptS4ahkdQNL19yLxz5v2IE/koPYG6vowrOkIcUEs+T0l/JAdSZsXSEl6f1nMNC
	 Wx+Jq9Kux/jeEzMRNqEtz+vKamwAU9uPkxg0BufMhyMQGikgk/MARHHJP9oyuE++VFEx2
	 GNuHfysZQFBQhfw9/SUT0hUR3Lw/BPPilXUn6g1jogj9z99/siPkRK1aBJrHHjikCUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iOrkBrHA;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFFA606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFFA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iOrkBrHA
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso13937225e9.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866191; x=1798470991; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pXTnFO542j1k3Y13qAGyuCFEWAKHBvOAuRFIpdY3Hko=;
        b=iOrkBrHAbu/WMy9+KmXY/X8k8mqvmFHz6e/BHPd3ltDgkSRGDDefrJwwQYynL2kBoN
         g2JJ9AvoEXi6OohSWIL4u64M9D78dLykJ7iM19BzPsnhxYVmDM8Q34tTUN5EelOgi1Z8
         8x7C+0KYYUnie6y27m42eV37Ob/ha7XxfKoeg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866191; x=1798470991;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXTnFO542j1k3Y13qAGyuCFEWAKHBvOAuRFIpdY3Hko=;
        b=Mqf3ef89mR6/YN/IMNaK9QTtUvptX1vkLEE2ySeC5Oeu/ax211nfwh0wGHHRc3q8gw
         LrjSpmB9uc1nD8yLOhek6OYB0ff4zR+ojNz0EJShmvyyGxL4heirEyqnZ3tkOh1t5dzU
         ZHj9NcwOrxCGH6OBatX76Q9qNqSCFv7g2wlcW4ibub2LKnUnXAjRHkC863xlHCNbaN7w
         APAGjOWn1Lfn52/POMMmywf1xDz7oKMYWfAZEF4ViV4HWG/0GZtynMmX5omlwoRo4hQ3
         06Rjoh5jZYi7i4b8cZKLnYGQjX7dXVxvVryN6caTOh/ksL/hApB54mzKogEJ5Ua7Ki2v
         hj/Q==
X-Gm-Message-State: AB4q+uFcVnaNqC37yfi9vieyF6BkMYCwxRWYzK94J06paqmxL+HuK8mH
	HLIOWGVloTx9qixXvF69IhV4bxxyiQddm3XpW7mmQCsclmCaRjY/VjYI6glclxY/ts4=
X-Gm-Gg: AZFdTZeo0IQ2oAS2PqaKBD3ZL9ZMk8KGv4wpwE9kCPuRjkxB+y5+pfspPqT2BQCDNwH
	eaFPb34cSk7+RNMdRW3/7ZwNGnOzZKO+L0l1RxnFvOccQoflFfahs22hY2epQxH35iq2WtqQC9e
	QEFFjRuMCoawk037ymWBhVtYHS/T2jWdRve1XkxHcv+60xALRj+nUmINr6KUwa5RwchXvSGNJXR
	qWpvEZUPdRy+loKA2sP9OQIhWlu0P9c6GMtKMm/bUG18JY2CcGXwJs0GrNb3HMz8VVvcsGxm1gq
	BmqHwnAdwHFix51BgagVhgegBxktX9IJSEm1yTouBYYP9WTgNr5VsJKKlLlAl40lF630Q9+Hw/l
	PZ3usvjYlp01vIk+3O76x5OaU3zmfNZUQLKcH+UItnVJedcGmKVUn8bPNJCQskkUokxzwChLnsZ
	cv6bSgg5PdqFVPoBH/ZS4juQKbiMxMmUIYixspAaaFk7IEUzzlshC2yrd31Tr8sNQ062ecKMx7B
	2tF5ITJA/jH5NVmK5kAOCvfgU2sJvUhzrxYuKz1THVcY6wOr08AlB1YqH+65m79vKA2MtLKQ/AL
	vkRuEyLcluYxj8gI595dMgI1m5FDnFCUoyP4UXRLH0ZRWMgdkU5l2mK4ihxB2u/v9sNYlO6emrf
	+aYAci5erdIyh3HLlyGQwBdvs5LkBUrBFXkSOb/gmuV9DPP6tKNOdVFZ1H4Wqi01OeE7I5UfHvr
	JNIY6/KpOB8uhgiz147VIWvzbahSmUNQHjlZznKdXaJoUM1CHGkKZOg+9PYYx0+feJQS/YW2nOA
	AHMZvH+nQ==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdc114f501mr71691795e9.4.1797866191195;
        Mon, 21 Dec 2026 07:16:31 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm19314445e9.1.2026.12.21.07.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:30 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:28 +0000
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
Subject: Re: [PATCH v9 14/18] printk: Support setting initial console
 loglevel via console= on cmdline
Message-ID: <aylCzM8x7UUrsGvx@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <dc21472046df808e1897c1042ea1379816537df5.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253313@kernel.org>
 <axt0IsJAYH38hv8E@chrisdown.name>
 <ayJvJ51_WsJ769ZF@pathway.suse.cz>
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
In-Reply-To: <ayJvJ51_WsJ769ZF@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Alternatively, we might ignore "earlycon" until anyone is really
>interested into this feature. I hope that "earlycon" is used only
>for debugging problems during boot and nobody uses it in production.
>The per-console loglevel feature is less important here.

Sounds good, I'll do that.

The one part which can't be ignored is the console=uart[8250] alias, since
someone who wants a loglevel for the ttyS console has to put the option in
the string earlycon parses as well. I'll think about this a bit more.

>   My concern is that the "options" buffer, in
>   early_init_dt_scan_chosen_stdout() commes from the DT framework.
>   I am not sure if we are allowed to modify it. I guess that the same
>   entry might later be need also by console= parameter.

The console side has the same problem, which is why the option is only
parsed for consoles given on the command line. So stdout-path can't carry
a loglevel either way for now.

If someone does want it for the boot console later, parsing it in
parse_options() and storing it in struct earlycon_device as you describe
sounds right to me.

Thanks!

Chris
