Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952365;
	b=bMyiz7ZvYoX4AncDNmKyOkdcwWPqGYQlgaznevWBS7sz+I+pyOsVkJdmj5yYN91xWzOM
	 QVSmXY/WKhXgGjOM7JUB4bPzbu6iXKtrSgoT3I4wqJ5Zn6UD3/sqZgTFeM9psFYdLJQd7
	 gRA1zqlnu8nZS91K+zSEngtHNcoUnSFT28U4WntXkHvlojNCEAxD2/zKPUt7Z8BuDVsB1
	 UZbK2JY/NiqLqGf2Helr5g768HHAZMPjffVFp+qr7BOB1z5y07241xQsCFXvsaVfi5Qgn
	 l1rl+m2Nd7/ibNcUR8wXMLgtq3ChvcH5r7iQBZ6Krtk2xu7JOorp2+sqyjASpJB/1sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oUjPUL9jUMOpnfB6tPa8ILlaEVFvE+cFA/U/yGOU/P8=;
	b=GBpJJ0k3s8bTvmAts3Uc770ib2S0dfHbPqRwJk3Z/UPlhtgurdDuikMs556qtvOpN9as
	 1CjjW3C2Z4w/PZiriaKnU72qVR/cmUeroX1jpZwtn9mEdk3caDOmk+/lBUvYOrJXtrAvN
	 TjD50cXZMEG/4uJPQCItn9PlrUOpAQMJnwNd81b55fq27dRqA9SBWSjdBbU3VV2zTBwHp
	 cL3E91RHU7lbksXA9+7Lc9icHWfL50PrmcGCC9RPEOF0G+MbVbEKK9is8t1pZtau+pmyY
	 p8u8rEzXT6d6GfE/PqIDTD4JtPpCOiBK1loCJ0Wqe1MNpKNN9QrC03vsKuzHej7Zk4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gWqTW+E3;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFF2606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 15:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFF2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gWqTW+E3
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efb90d8790so572700f8f.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 07:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797952364; x=1798557164; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oUjPUL9jUMOpnfB6tPa8ILlaEVFvE+cFA/U/yGOU/P8=;
        b=gWqTW+E3uwtAzmkaoGdI7XtGOW6GkSUiD6IVQGcW1VlqAyTURUHSDQdmZGAySR3f1o
         A7y8kpsaSP2seZyP/0bofYBtXcFYS7Df1H6m/+0CgX2EM2ZXnECrV82m4A4Tj+D0uS3r
         ejtuc5/f2dE17PSHCOFYLUnCCL0QUBivhDKAbbFjbtbyvOrj+lkluQoD8XTiLJ5LymrO
         jOJoTnoO5wbZQ183jBfqxr1jjNNjWE0dsJSM+RprTdFLjr4Fb3XMtGpvlsjZZq17AZXa
         bNVzYmsrHqiqBf3F3wYwgzljMFEI7YVgRWIc0FAXYOGDqOPPBdRRYfa60nGl4A+fxG++
         rYZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952364; x=1798557164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oUjPUL9jUMOpnfB6tPa8ILlaEVFvE+cFA/U/yGOU/P8=;
        b=2czcQ1NNRDm0cFREbNmYTYnERkecPScj8+Di7hTMz9Hp26aiGK1SgKyyMY6KD34byF
         YYAS/wxGPu61/UYSrrozETqXAZxZsfXb80F+V34rwr2tU0TVOCQxIP5smUoD05uppRV7
         kmOc/jUa/OyjF7EtnnmZ9Gbr2LqWXTrE25P5ISNYerHRA9We0aHEV3Chamw8jUeRWk5a
         saz2/nrHlnhkYYLnLXfg+6vTImwWGavQyJCeEPfzClw5PRWVOFfTzUs0jx7u5f2muOd/
         4/sIGphOzeWJ2kbNdrQth8oW9GDA/KXBsdAoOxG+nHI5y8RZTP9XPd1sValOrdFJ55Tp
         HrCg==
X-Gm-Message-State: AB4q+uF4YWPge8LjvH2bsYnWR4fajhLfONGRJsubStLeshhTEWjfrPDx
	jkZmg01b1MXUYr92E/XU9LTV/TgcR0xI1NiTnY31u1yNnZjwWYkvs+tt7AH9PUQEbPc=
X-Gm-Gg: AZFdTZexU2tf3JcYI9TCl80fd2OmZ5nTr5PBkMHHhJXgoCu9iULg7VfHzZJ/HszvUJ7
	UgatYsJ0DTMEeuiupAs24BDCsGaxi3q18kZenq7RptI/a1tWebeQFbVXfjfjlK0ww1+RWxLCyol
	lIdtKIcbC1mvInsZEgLotLbaDYVxAtA79UapKhvXA6dWOJxJlXrhxgBpQmocXuTgpTw30DyyZWH
	9y+bR9hM/BYIsWSQa9A6UdskZcOD0utnonoigZtdV0oTooUiAhe+6/aplI6qQz+KhE4WRloDx2H
	oL/PssipuJyT2KNfnv2gauSlN6aS0IJnjBe/2LfgxjZxf5mj6YEae9oZF/Sdg936bKP0om70AM1
	KyREj90eH95Lpm4x4KZrpMRCQOO49M+OETcUnQO2v2l/syoRq315vJOQ06u3Zc5IXp/3V2ZxsGD
	qlRLah9S/dVHE5905qCeLnKar9SMggbeAs1ZHvY2nY2KVOzqphEaSEYJFCzMs8nVqciUAaGSkn+
	+H8dB3YPWZENk2J6HlZgxV4P+pCEb/4ssiWaTQii7YcjwnF+qMFIc+dqupEd5rPXp3lO3VZV8BY
	5k11UFyY78dzJ9+GpkViMYL+7X+F9QIE7Xivtie2zYEp6QgoNmO2+rrhJBslLrPRwCCxgeldow=
	=
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id ffacd0b85a97d-4f13630f810mr3667688f8f.47.1797952363713;
        Tue, 22 Dec 2026 07:12:43 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm6588286f8f.14.2026.12.22.07.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:12:43 -0800 (PST)
Date: Tue, 22 Dec 2026 16:12:41 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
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
Message-ID: <ayqTaZGb7-2PDnak@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253289@kernel.org>
 <axtvtO-0BtVRlwSM@chrisdown.name>
 <ayFl_q1Qxtd0Kpni@pathway.suse.cz>
 <aylCxmcIEoGDbpRw@chrisdown.name>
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
In-Reply-To: <aylCxmcIEoGDbpRw@chrisdown.name>

On Mon 2026-12-21 15:16:22, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >Feel free to ignore this for now. It is an existing problem and we
> >could handle it separately.
> 
> Ok, I'll leave that out of v10 and send it separately.
> 
> >It would be nice to do have one function which will give the answer
> >whether the message will be emitted or not so that we could all it
> >in both printk_get_next_message() and printk_delay().
> >
> >suppress_message_printing() is a good candidate
> 
> Sounds good, and passing the console for patch 4 gets us most of the way
> there.
> 
> >By other words, I do not resist on this. Feel free to ignore
> >r.info->flags in printk_delay() in this patchset. printk_delay()
> >is rarely used. We could fix it later.
> 
> With the above it's only a few lines for printk_delay() to pass
> LOG_IGNORE_PER_CON while a sysrq handler runs, so I'll keep that much if
> that sounds ok with you.

Yup, it sounds ok to me :-)

Best Regards,
Petr
