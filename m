Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960181;
	b=BbXcyFI2/gmFLJHdgZDktRY7iihISIeVlTgCTSSmzjqL/BL1PYbw6bL4fcPJ2r4GCdp+
	 2Br2rM0P0QbQIqslWbll43OlZxYxZ0TRoQXXvGQBrrmH320HDPQteqkxvvr7urlP8hFG/
	 O0TzZtix7EDs4j1MDMbW0s4aZxDVTkhywm++oaLoleZqcbWy3MRTkNGv2JrkmKIWopiyj
	 thPfCn4tgeS91MpI/2GI/PBDflAuFCedvWcAnyZ7/ABH4+LSqDJgHlNYpyhLbcSmSaQiG
	 xh9GnKCUjW7Qd3hO0pVE8rhq/L/flUxcuZrnCpv2wDSRBadpXyD84Nq2G6eJo+RyyuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=DKDKmYGMoaRAfx31mRs3Ez8nbtek47BTa5CnM70cTOM=;
	b=b4JjFJKsE9ABGypqu3oY/R+5GeLTII/WoaOsZLG+m+XOG96k66ifX0M7AHVLzO4pJ1Cx
	 AmzUXosG8ZUCEZsI/rNtWKLymHwOkJ2V2+h+0bhFBy6mmC0zw62ihLpg6XJEN948i/+b+
	 uXYJYKBcLw2Fx8yJk6qoSGw+vIi1hCw3Z9BSYzLd0HnufFbYfA/jJDP/HzBWTWi//Yxil
	 7mVU/+Hf9o3CUZTtN4yUDtyGv2orzIaOl0QDvYaqc555t/16hgQcUl69X3TcClkOiGtKG
	 od7bIDPIV0cc4jLPhPqA5kn0XLFZEuDdVWtkFGYGgfwoIXRxqglYERbLMcwjsF4G+Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="KI7kN/35";
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75922606A327
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75922606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KI7kN/35
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b10d24345dso4415897b3.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960180; x=1797564980; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DKDKmYGMoaRAfx31mRs3Ez8nbtek47BTa5CnM70cTOM=;
        b=KI7kN/351QK6tbLKnkFtcAU6ZhtfBTYkYVwyeU3KMdb8t5PPdULgDgD5WOGdXD9jED
         iFfv2m8ixG9fkrzkOoHqhkXSnpoxm2cXO3dGUu4AQedCBjRYJrK845nQIH7IQk8p/8iV
         rrT33y/AAza3vi2WleBiZzqdJ+6LqDAbIxeIs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960180; x=1797564980;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DKDKmYGMoaRAfx31mRs3Ez8nbtek47BTa5CnM70cTOM=;
        b=dnDm6F+ycbu+kejHIWmEzlo3C4GCiHYXM05AoxcelOLmoSxxk2OjjlmZhUmhzIKFSu
         Np1EKh6BUCTnsHvFjelUBbQQELzghPwfe8sZcSjUB1KchKpY/Lo2kvRYUM5HGIkfHifK
         cFi5bZg2dLxdA5ygyT+HLkpeclrm2sbaTphmW9tPjo/USA4AvCmK3sBdol4MSilUM28r
         C8g90LBgVcgZGhfQ9wFRwxLfp+bNeugQTRbcEZB42+o96fTt+h3jcRi8vJQ9vsex529v
         Ezl8pz/yaMyOG+uDKA/EdjttRHQFsQrjDjM4c9GWurYDShSYnwWetKREivX6ipd540XH
         JAWg==
X-Gm-Message-State: APuU4Z8x9w/3ppGHIkm31/K9GbnptPU6quU+Bp1LHUtuJnEEoN+fKSgJ
	atavjQLr8kRwJN0T873OkLw012aa9NHChWFShs3fv9BaxErCOJCJGbi8gHgwxgbBKRkkQJJzR+7
	rbJojDKpH+iUG
X-Gm-Gg: AZFdTZexgwoYQBh0bR7kV2biE2+fbdGiZtNCa/GFAbbrlchJfk2FGvLRDyDfI1U4+N8
	TBSLUz04FA+5eGqu72OYe1v16E7Nkchi74XuxVjS3dtGa093XE9zWL9OUyynTxLlQ1KVzkGUDHP
	9K9FTRDpOCeIo+dwNbwXlAnjQ4+25c26PYrOaqs6xBzi6buhwvbuWmeHPrjb6qPMw6gnq8YHs1G
	3aqXYkjrXkHab7nMm7jQYLVqu+cb/m1Px1sNBR9qTT4fhzOvUTVCgj8Prvi1qf/V39N3Cflcuh+
	VYP7wFOlTuB3U7YaILlSphW6aYaJ+0QjNOTqR1lbR/U9TiqLp2P010K2+GhichGxAn54hO9K2Ka
	Ffe3Z58pNi/GaiBkImNb7FpL6STlEUXiYzqUA0jJeAD0rbWQ6xUk6JaWINGBRgIevd7k3zXWyTW
	o6asfUI36QfWPla7aWzi/NROdGJfaI5un4nruLWN8WCt2Ufs+TTWMYqpvc4/n2YEVnueOmFcmmI
	D9FZLsS5Pp+2EtUGUizJkCYGAfsRSNniaJQ51Gy/xHZ4lQKvk00mPnFlvcIUOW0/MLzasF/xFva
	ssnhZ2xWXcvDWXjxDy9pmX0O0bhx5nkYy5mx1DMWS1MmAwcTScVdXm0+LtPe1M7muQ2DMuAJmB4
	i4m/Ih7WLin8Ey71OC7GarmUwfJIjGhkyOBzz+H9YBtsbqwhcX00FSCcYc68bmU+tA3S1+6dkpj
	rE2idjPB6CPZ5yZS6vw28sxrjBfRns2WJHJA2rd4xKJSIa4YzsbXRRXEofuiVhopN+Fzwq2jA7s
	OJyQkE3nUqczMmz9gI=
X-Received: by 2002:a05:690c:c511:b0:8ae:a0c0:4643 with SMTP id 00721157ae682-8b75eaf4655mr7018847b3.26.1796960180441;
        Thu, 10 Dec 2026 19:36:20 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea5ff43sm5352807b3.1.2026.12.10.19.36.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:19 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:17 -0500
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
Subject: Re: [PATCH v9 07/18] printk: Iterate registered consoles for delay
 suppression decisions
In-Reply-To: <sashiko-outbox-253301@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1d31d23ffb33cc05170d84dcc2d688233f86b2d4.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253301@kernel.org>
Message-ID: <axtvsVLQbXgNWUZW@chrisdown.name>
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
>Should this loop skip unusable consoles with console_srcu_read_flags() and
>console_is_usable()?

Without this series printk_delay() doesn't look at the consoles at all, so
a message is already delayed with console=null or while every console is
suspended. This patch only stops delaying a message which every console's
loglevel filters out.

I'd like to keep it to that. The plan is to move the delay into the
console flush paths [0], where it only happens for a console which is
about to print the record, and that takes care of this case as well.

[0]: https://lore.kernel.org/r/aTw-nkRkuzQbFiLm@pathway
