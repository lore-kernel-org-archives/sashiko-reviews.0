Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866172;
	b=LldL/ZKEzPKoeMRy/hAY9Bm/CevBP+iRlSlkyYZaBUIY+68L08/Ic8GjmJhyE6s38yfD
	 USztUztxxwS2d1pEXQLWSxpbt3ajGo3pIytNQbOdMeotULqIndSD1RuaKnxVO9CH43Lm8
	 ZQk0ulky+7j9NMY6TGfafQnru27VFvDEofEluQqCXK2C00GkE94mM7gjmE1YvnYMYhwe5
	 D5sRWwQSo4VJMht9R9wuQxE9/Gepmt4HaQcZXcwZKbENyfsbWStfMmM291Ze/9GMYJQkk
	 vdtz7azLnP1semeNSSbWERS55v/uJyOpiJsYYZug+p8aQktOYhIvFxCFk38nJOK+D8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=JmNz9KPPRLhgFavpwflng0EarXagziKr/0nNe+04qb8=;
	b=XnjfzZC+lMQ+zxoVu/ecuDTlDm8EAK7Oj8ItrmB8TdMcmEVFelbVlGgTDwbpZg0Kb+q+
	 HFJX8Drec0uxKyKGCksAwOAwQxNQOjhpaDweSJ+bSgl3Fq2PKxek+jPt/XjtWmQiPLGaF
	 gW1QEgx622UZDGxmsgqdO0dk7bNUCpT5KHSzVwmvsL0npsImNc/6ARu3deZoo5zP9AhYz
	 V6gccyu8zRuh0gpsPFEM3eYM/TQtgokzwyCSHiQAtUGJgLp4vkJ2kJK1NEAwxyYtVkiJF
	 xxOZQVftEGEj1zeohvOPqG/UBarLhZ/pm9tDHAbdtHFVF2bYGiys5tvucs550GAv1Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MxPpNHoj;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D56606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D56606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MxPpNHoj
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1570496f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866170; x=1798470970; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JmNz9KPPRLhgFavpwflng0EarXagziKr/0nNe+04qb8=;
        b=MxPpNHoj9aXqID/WZbaoq7CA+i8c91m0z8mCNOwWo61nBryeMUw6fW2511nNlk5xPU
         G/iFCwVtyBD9arN16ZvizGN/su2zZwAZVPW4l27yA33vUNLCm7MheNRI9cQJzkGOG9DV
         lsmy8ua452cmizNREbBkuvxk7JOmmyki8du6I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866170; x=1798470970;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JmNz9KPPRLhgFavpwflng0EarXagziKr/0nNe+04qb8=;
        b=murPvBsp7HLKUHrvpju+qcNClJ2Fq4dRE94mHu5HI7+XGhOyxAJBZzlqvmJO/up6jB
         eahyEZqSbQV6qXSJ4J+X+f0ULgaVB3SlxZ2ud77cTDjRU4jI6HZLKWL/gLBIowDE4CGm
         RFAqw5Un9dsSrfTvY2SiAfx61v5XltyItDegaVwp8z5qcMg5NhZytr+N05m7Xdqmw8P4
         x6wWd17ke1voLmH7SQg2mNf/MT+LwcoEQF3ppVrLuMyXWMMhrsegu3twuWyB2HhxWwhK
         3f3R6Rk0fGPC0VJl6DE/H0leu/DOshAEcwqcCmtyax9u7+H9RTDdGr1PIeEKAV1XGgR9
         6AiQ==
X-Forwarded-Encrypted: i=1; AL+hErH/jzyHfFtD3IpAbk1gh5w9FZtCWDjUp9Vb8XLRkPGjUtnGDgZpadV13/0N32qLzr07R1+TlwKVVJsQS28qfQM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZ6cIKt6lbXdu0pblTVAvJIaPiT0M/Vj434sExkzIpzawY8FxO
	UzY9mGYNEDsdA8GwR1xCXTy2AXyPtX3Mrlwv+BicQ34udCAAgZtDSNWq99LNr+IlJZw=
X-Gm-Gg: AZFdTZdtLl4ACRtAxnesBtumjiJkz9ZMo+4PPh7wVruovKsa6MyFLEM26tCqm9oBtrR
	aZ0Uvu6LFUJ/ULbfDjVKmN2snJ4XBeLXxyqyj9p1iQuLTs+yN6YzdFli+evRAajkfKGPLtePmB2
	hAxjyZ345KFx6dl/wlZbp4ttJA68WiSDDbVMDtlQFaGQRNiLlH7FWKYuJ6JjU+mwNzM3ed9iiyY
	rxFd7q8yMhLGATEDpngBZrYNdhH6perQ4JAmYG2YO21vkHE08yilHCWfcq0925DpdHmS4m9Vr8T
	nTycCkJz9OAAI1rjTV3qrTJuH8T7nNSM6u3+9yda8mivcZsY7LehzBbNAt0S8sEzq6hd1C7qCcb
	Tlx8chUzQKvoldaV5SC1mMfKNVm1aFzOD91rmf5CR8e6KDe1CYonvUONkxCSBEQI7SRhJamICHO
	hSPP71CYYOP5zwIhjjTj1A3aVFm56srEEmaHU+IvOLeVMN1nqEdlLLXA0WfnU/8PQl/EL/D9K9b
	N+cAxe/LtE9jgFAW7ioYmaFpDVQyy+QW41ch+eAKO5Gb2IuKwI+Z+vqt7B+ySsqOIdZwo+uVG+Z
	s0na2+ogwzZWhhoXchPwz3IAS6gsGKs7jyHyXPU8KLkCRuA3F+3co+hKLdoOgRJi/+DuOBP3KT7
	Ph3H9nQKylqt327qU3K6vFrOhveh2t+w5xZHGit6DpWrd62JCJ6E2A5Po3E1RpGb/gAbb1iFexN
	dOv+tASCoLElD+t4v2m81hTHMceGweBRVDfCQhPWfIGfR42VHej6MhJp/6RjDM9hLL9wMTrQNnR
	cUy76eOYNaKFl8fPJcDodxg1d5AJXA=
X-Received: by 2002:a05:6000:22ca:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4eef5d39500mr10990756f8f.30.1797866170356;
        Mon, 21 Dec 2026 07:16:10 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm18452455f8f.23.2026.12.21.07.16.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:07 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:05 +0000
From: Chris Down <chris@chrisdown.name>
To: John Ogness <john.ogness@linutronix.de>
Cc: Petr Mladek <pmladek@suse.com>, sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
Message-ID: <aylCteUq4rdsQhGo@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253276@kernel.org>
 <axtvrdTnNAbibY6V@chrisdown.name>
 <axwm0OuMqe9xqXSc@pathway>
 <87bj6p9d24.fsf@jogness.linutronix.de>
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
In-Reply-To: <87bj6p9d24.fsf@jogness.linutronix.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi John,

John Ogness writes:
>If we can strictly limit @con usage to determining suppression, then I
>agree that passing @con into printk_get_next_message() makes sense. And
>a NULL for no-suppression is an appropriate solution. But please let us
>document that it is _only_ allowed to be used for suppression. I even
>suggest having @con passed on to suppress_message_printing() and never
>touched by printk_get_next_message().

Makes sense, I'll do both in v10. I'll also make @con const there, so
that nothing can write to the console through it either.

Thanks!

Chris
