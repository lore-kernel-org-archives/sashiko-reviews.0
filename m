Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960187;
	b=G/vrsvlpCT9CsvnWA706mCCgec8vJ9SNRpP7p9tLUxoWr5WXVsWH6PLYOMTgD1tr4uzL
	 LDHSZzfHEGrUQrEhUllYZ+GNRFNpxrP3P2jY+T0TQmpMgOl/16HVi4UnsoRF1Xq1hGbs9
	 nGRGF12c0xAiCnrz7hRi2SANDXN9EpCRPs3oJh/8tmjAFDU8AdML/Neopyj2YHYJlN4UP
	 gEUr3FwrtRIma6/Hy2Hj/zrMWnPtkNS/lb97sZWRT0PFvgElgtbjgjntEA7Lh8Mob1d/+
	 OovzELNhxgKkubJ1S3hBI8gPCRiMbEXtnI6+S2cysHhfFkuW6JvsYcBF5UWROq5IDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=gu6B27ytSraSTqnnpCwQ9Q6tFRlLk94KEtIDx8ZwW00=;
	b=gU/vF12ygb3ALxNEPGUMv5ej2jb2Lg8at4lAlF8sMo9Mfxa0R0VH8r7ZSLZJFXxcFe88
	 648pxMC5lfoyzFENCywafF9d2X7CIlUd1y9KEG9kSo1c0BRzCAXtD7Vubxfg9bEM0sTcz
	 kwS46YITQfl4JADvIFK0IXMjfBMw0R+tKFLE/lNWabc8/dB7T7vqFTHndtvD4W2dLZJgz
	 V9921uqujlT+nym9Cl0vnlLZmFi23L3gvsfufblbD8l5CxyBKjAEnY79AQl8z02InD7ie
	 v5KLCH+yiWRIcSf7kbiQozaodxLkQ6uxkYMgIHkdhyOdHw/hwtzaoL4pMLF9CLc1ozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rBiLbO4U;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF194606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF194606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rBiLbO4U
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d86f5328so4024867b3.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960186; x=1797564986; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gu6B27ytSraSTqnnpCwQ9Q6tFRlLk94KEtIDx8ZwW00=;
        b=rBiLbO4UxuSjhARBrvCrGqupAi776lSRgG5wEWT3/L3wu6Hv30sxgaALZO9SUgkdPy
         spiGEE1v7L8enJj9DIccpKFaDAa76y8YHn4EYW77u59b4nzAYUEknYpakpNWrCNw+yWF
         hClJJqolM+6OZG/sqIFHInWuHMqA6Y4YB81Rk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960186; x=1797564986;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gu6B27ytSraSTqnnpCwQ9Q6tFRlLk94KEtIDx8ZwW00=;
        b=Ax7K5uXQEz/Yk9mdmxB9Js86Czi3N+CNbrQO+eMlRfcecp4blX878F3VMJUXTBNBy3
         6J77Pja4b+RcOtjStjJ1s2vC/34xOEqGE2WTLyNYjGNG/7WUrjPWH4o+MpKunu8BNMep
         s5JK0Sjuihr51f0hFHKjt2wiH0FDSCQwjiZ49poQpCrtuEc7C7MGv4gyZkMcPqj8TfKk
         ThKD2AUxO5PpgNdXRnBa3ZPLCGbT793oCmcwrlEqHCuFNnG5E/W01LpydqkQeXtQPeit
         Re6X4nHbD/lixJA4aOMLke3EeymXxJqfg5Oie0YQYdnmrYb3/U9pvSrFd8ZdLhuMC7V3
         /8LA==
X-Gm-Message-State: APuU4Z98wpG+aA4iMjTJRqsRTHyAJqoFvQqMaCI9Umat4jJqhAxvpouu
	b2XHZScuTZTac54wgparOHnU3IqxTCLllX4nkur3DyFvX8cCKKJP2Ewz8lxq95LNHJqxJML8jwV
	E8/BHgfztIDXe
X-Gm-Gg: AZFdTZd+JLuL0jKAf9NweNEP4xBzf034myClXN9RDglPVUoBb0IgdfENreoGn9IueYg
	/8dHOpDgkr7vttmilH8iTmbLjroLdxuDaWFl3Mk9mAHtYh/PdZ1C8Ny4M/gmDwkxY0AJ6D7MIAp
	omTHtif6KiFijzXYi/sDIdSn+v15iuUhcmFI3+Ih6ygw1Vytujyqf3A+wY9utc5hAE1g7X3pe4n
	7zJ6EfDArb/9Y9HgIWJ9M7tFcXJlwcP3yaa7sODDV0OfaFlxXXkTgh35dDtuwIP4IQ8izx0jvYl
	xCuq1MZHdANDuw9hHT8/didU271SX55aZPjZ9+SH86a5UDdFdJ8qWzAGojHinjt5pRpmbfJeMxg
	5ivc8xkB6lE0ogrtl3aTsUvZ563mkwFWENF5S+/HOvsLe0Z66ih4S3INEC51uLCVpA5vSwAmpat
	xgzSXjEuTjBG8+aeqrbcywno5ZZ3kDlM4CrwLbmVVeEUcgVK55BEidtpqfjt38AAp213tCL3Cn0
	vOMRRL92dQxA70yDh9Mt9yl3v04qRPrRg1FJmeFWAaz/u9XQZSHrfKadtIbBMSukQyGwAe3AB1S
	WB/LZ/wtdzrLNN8XtYED/GC40YC7lfhzt+5Sjt04CAQNkIcVh2qdohlUOYsf4k/3NUuHlqm+DKg
	AmK9tjf/QtRrvDsNdOsPkF98FVeWAf6bQjeIyJrhHUumvzHLDOyUTp81rvKDGEULgFOoVCqCO7O
	xmHILIqX+g1sICjarw1dtMVQ8Tj8oxxpvueWVRwSalgrWCCGJor4TI8kmWjbp8MsNHixa2zbIsJ
	z4ucKCjra+ng0wQpCx5RKBdOiCirrBpC6BzR3G6
X-Received: by 2002:a05:690c:385:b0:8b4:d882:49d6 with SMTP id 00721157ae682-8b75e88cc8amr7989357b3.0.1796960185850;
        Thu, 10 Dec 2026 19:36:25 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1a4a0sm5126917b3.43.2026.12.10.19.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:25 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:23 -0500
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
Subject: Re: [PATCH v9 12/18] printk: console: Introduce sysfs interface for
 per-console loglevels
In-Reply-To: <sashiko-outbox-253297@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4fcacd1943ad43804431241c50d816f1596fc8c6.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253297@kernel.org>
Message-ID: <axtvt-AUb5sdy8Zl@chrisdown.name>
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
>Does each netconsole target actually register its own console and sysfs
>directory?

Any changes there are net-next stuff, so let's leave it for now given it's
not in this tree.

>Can these plain reads of minimum_console_loglevel race with concurrent
>updates through /proc/sys/kernel/printk?

Yes. I'll read it with READ_ONCE() in v10.
