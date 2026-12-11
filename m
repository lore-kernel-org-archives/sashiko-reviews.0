Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960183;
	b=YMKd3yYHTWA8YXbIziGvEzg+NeWIs2dhM0PZJRSeiqLV5LTGiaWv+EcshXzT/oUI+WhL
	 bNCeUQpbM6+Md2QoJbvHnRWAwuc7lPfcGaYFmU6af+zaAXl4c6kl2fTGshNLrr6crxW4+
	 AT60JRwS1dRq3+8XLnhaEN1tkBCihvI8hnVPwL0YGZ3AVBzHHmruKDnGAXSozBHnAmL/y
	 yd4DtWioEBLXw9vYFXIZuQvfmR1bjwrC/83UxbYreJEzDqE8WZaK6oLPrKYDtaVk+50ye
	 lQaZdecXJ4LZ99dBP+FANG0/u3nAevFGmBCjWNrNFFqzWiVzzw+AlUh48Aaz+DhDH1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Rvd0yoDWc7roIUrgy2Sit+gEGGyZc4tH9VKAWcj8+K0=;
	b=Sq/DBe3yRRjSFO2/HlLjHFaEiE07csrgKFYVXKoIwlZYZu5WAhoDuBervg6wToVuc6XX
	 5BTHvSt6oOzfZTIyt4F4JELf11YpfUwPHV+rstEGk9+vk6EKgW1i1HgU7mhtFlQqbrfpF
	 gDUr7S583pD+vThVEJs7QTJnk1ppteMl0ULKEnYgTkKiiTbfSOHI6mEoODZZkmG3isQBG
	 bF8PkdjnCEwAf4z/+YPGdnMi5E7KRJ0srwIC9+rlt6Rtgusk/D0kyswEMbyLnE/b/jvoQ
	 kEXpORcLK7Vo15c3oKYIIXIPtUIA3ltgxYZoUOHBT2QYbxOTbf89lkeXQW6VrJnISjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tUf3HTaY;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B599B606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B599B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tUf3HTaY
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db1f6f50eso480432d50.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960182; x=1797564982; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rvd0yoDWc7roIUrgy2Sit+gEGGyZc4tH9VKAWcj8+K0=;
        b=tUf3HTaYp3KGuCroESBOGeY6OWyMvsBdN6Gc/pSfn6a10/bS6b2n+Fx+78TRhW3mzu
         y5vcRVOoEQIrtgTwn8d3hAg9/kK/cg68R6tkxioi3fC37RoWKp6pqrNsiJQUQrsr+Te1
         hy+U81hJ2nloNNSIpqzn9KSdX9G9lvQwsaPzg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960182; x=1797564982;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rvd0yoDWc7roIUrgy2Sit+gEGGyZc4tH9VKAWcj8+K0=;
        b=jAGHBZ3NwsFbpK1aRu4/pI4FGa91wHhcAmM1Lef8TYt+nAgvbNJymL0I8/x0ncKnLl
         O/wN4skWC4WU+xGRp3855dCFWWTqyLlu93tlmMJlUh2GiXfJ8YvyvcLSJUUOJddExPbw
         cU1P1I4EdL6IoVv7u3gqKWV6bcoLEjCvdw1NsGasqdYw7rhIMRA3AIqCw6mmdA7/nUMh
         J7jAzZ7JrUts91kVWAN0sX8jw/kG0+rA1PpuCKmzROHvyl+U9/zJqu3TTnllIJ7RPogl
         gOi+vRJp89HhpfBbEnDZP0R328hLiFT51y2LyD+L69oJgtkDEP2j0XDKkt2mIKphM+cq
         oGYw==
X-Gm-Message-State: APuU4Z9MYe4/BbdGhOXZuYB3p7OtV0M73enyplOyeqsO+pjJzbvnH0sy
	ci36Pc4MrePsQg9vS3F6zZ6MT7JZE0erdVhXYCsUAdtNfFJrL0L9I+qohTjBVdm+twDn5FKmrw6
	x0bZYRML2yNNH
X-Gm-Gg: AZFdTZcEGsk+470ck+ilK46M4BmLxN0VJQV7er7zUM+Aa/RDCr5Weut5zIylXiNiDt3
	l1fPwDbSAUOaD87cxJBzc6lZI/InM3PacnMzvtXUKFOAuTfQcZWwEmF02bjSDYWZVtZoCMTO0GD
	uGx2WKOzdThNQYTFUURFYgz05EK39zn8JJvhZ3jpXLUJr5jZYWcg0kFXZaVxkzlzWnzZEfk44A1
	9hageG2UXkODN2w18mn2vo5Aw/hnPUzmDkLRRuqikl7cLXBYyDgPbyij4jsXBMgOa2WzxFM9clu
	y44AiFciAb+1m3We+Kp6UicpVF/XUxdJeim4nQ3kaiKlXxPyd8pUmSnfoL70g+08kzkI/4Ni4Ri
	+0u2G4LHCBMOsc+e5PA8nEH/QdpuQcuuSuY58orX9ZVyk2x8EKmZU+qkvdecCUYyDWBphxVykH6
	uLCa2Dy3pMENwIrdJMEXCwEDlk09qDqc8JTG69SL5e+qHOUU8QhJUC8/V7T2ayOhVwLFTBMIPlN
	jAJUvtgndjc5K2bUvWjRiwhYSIrIH3Vc9MD/Bzq/nodxTFGseNB2Z8hyiduT+1ZSHMq0G2/KZ63
	64I34fyaztmei8IxaIhRacylvIhs4aAu6Vzz2cwtmthezyyrm64ZCqMYZZYhSzl3zxRW36kNUSl
	KgDBPZb7knKgzxywlwEEJhhKudpXCHFasZjf1SVbIvk4tID0XdlD3EYe/qR/3AhbpQ65B3faCa/
	AfMbjJrI3J4aG7GcZ+BZ1hnrEQEEaaOzDTY6wpCh1OMAY26d6PB2Zb1w+8IJqHByXCfn18rgTPT
	JoLfJDrv6myxourX9g=
X-Received: by 2002:a05:690e:1687:b0:67c:1e14:4fbc with SMTP id 956f58d0204a3-6804feab9acmr1008752d50.11.1796960181780;
        Thu, 10 Dec 2026 19:36:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b93c83sm641066d50.20.2026.12.10.19.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:21 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:19 -0500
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
Subject: Re: [PATCH v9 08/18] printk: Add synchronisation for concurrent
 console state changes
In-Reply-To: <sashiko-outbox-253273@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253273@kernel.org>
Message-ID: <axtvsw9sndrDXGGg@chrisdown.name>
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
>This fixes a concurrency bug in do_syslog() where saved_console_loglevel
>can be lost.  Should this include:
>
>  Fixes: 1aaad49e856c ("printk: Restore previous console_loglevel when re-enabling logging")

Sure, I can add that for v10, but I don't think it's terrible important to
backport.

>Should the comment above syslog_lock in kernel/printk/printk.c be updated
>now that it also protects saved_console_loglevel and console loglevel
>state transitions?  It currently reads:

Yes, the comment is stale with this patch, I'll update it.
