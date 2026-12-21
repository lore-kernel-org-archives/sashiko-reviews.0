Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865258;
	b=2b0hQmLx3XFJFzsZyZRSC4YUF1NFfPZcvnZXSjd54UiJrZqJkNKktMAlwFoPih1qvgtl
	 xVr6iC8Pb9WDY29+t6pogUEZD0m0W8fE94Xw7l4+E9scnlGbAKSpvMrvRq09nVNJBms8A
	 5Cpun+nB69nnrICUehN2KKvDBLvXpzTcNOo4/ykwlyJc416REkyW9ES6jrkf05P1RgiVd
	 PlxEqnnfoNNBVN+P+YF7U4BXbcFUZZux/U+jS4d9J/baqf9RVLKIyBv4FFCi4EWH51bCR
	 qLMlk+/I9zOX4Vu3h8h7v8yihwzlTVXQ8CsYYhFYmPD0CHnw1+18mHl+T+puv5jdgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=Kincl2s6PTvY2kSDlPRUY1uVu97wNkP2hM9+aOnFPJA=;
	b=u2kNFt3IDFjdcvnfo+BXR5xM+5Oh3hsk3s0XA/4/kpdUX1BrRPgHbbYtYaBoggXYVI9F
	 EEoPRMLFhbgXR/QaQruU43sDaRw78qo5AOwPTs/oZ3FWU2sjwfDT99dLgjMoqU9D1eGeh
	 foZ+ju77aBZdTNQDsftWdcUPOzct4/BI9UZHha12NFn8eGPeNznGhG1QLtMJMRVGpNorv
	 jJqPpQbEt/Nx1tCwKfVOfd5ZOyHFHhgkImiJOdXp4hqu7MT6aFCEzAXNknMEHEmPLudq5
	 mwZj/ehwue+zAxMVLhMQG60TjuQaYrWwAZReo1w39sZHOAgLRfRhd1ocLS/jOTm21gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nqeknjnH;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C84A606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C84A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nqeknjnH
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso163309f8f.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865256; x=1798470056; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Kincl2s6PTvY2kSDlPRUY1uVu97wNkP2hM9+aOnFPJA=;
        b=nqeknjnH+TCbcsjREZ8UgaLqaBqbBnxiKvgLxNiJlrODv+x0OWOg4kN3wTkaVkRfb0
         sGebpWxtAGufE3LAYwEPZKaAcZOz3haHuYimvu9h3RBJhM3WPmDIGjy+DdSyr2Eg5+Oq
         wpDHajTx/QzfoktwGX+ZCU2FTIbIh1EModhP0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865256; x=1798470056;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kincl2s6PTvY2kSDlPRUY1uVu97wNkP2hM9+aOnFPJA=;
        b=aVzS/AfCvZjsx4yKBcYdqD4d851PozfpB5TmIJzceZxBN/dgfdKajSkAy8S+YNeJC2
         eMP2beWd0w6SWLVwH4C/UGynda/G3n8+p8RBOz2yzrwoKW53NZpiXGfSaea7sEjxBrDo
         59Y7WmVPZe/XpbO19gNwD85jWN/4M9xCfmKBKUxvVDDvGYzjw2kP23ZiCeDK+S+lU2jm
         bRxC7lq/VEzWE3WiQRIYIHCZXJbPW1u34ijlZrMV0lAN1qbPeuhkii6e2Vrrf2KQFlv7
         qKDkSFy2b8H2lb5LkrEHHFtVYnaleOTQhLkci91xl0d8FEXT2urzWd7nIvZjs6I7JWjY
         JayA==
X-Gm-Message-State: AB4q+uHKNABf4O0a6uJa7gxl2Lkfo828FFXW3wlGf1P/nUivEKtlvU5A
	jvPxVh7mS/5PajZ/RV5nuyw08IJ3hWsAQ6Wkk6mzJPGnFpejJtvUJ32btFesWNy2lU4=
X-Gm-Gg: AZFdTZeWg7KBeG2NUJPUDtIRo4K0O9LbmTXjBgfRbA1YGh64zPS3nFdRz9/o5mvb3YP
	tra9eDjx/lUPFRgT/psuUZXIXb6fIyEAEFEJ0l3ctLdCHKCxupa+KiWRQxq2DtcmZU4VBrZupkG
	7YvPkhoBj1zG+BoDu1jikb3USYdRcHDV3hIWma7oakhffeAhz79lVW6PPWMDfBadp+Fe3HUhd+i
	Tc03pfUoOLH6N2VTvZRPJ4Ey1ywdHiYX1rKJPVb3SIporQe+9TPXH5bEbVp8DPmbak+gsjIBTjG
	iMS56LcFnGUQqvjij6n8i7dr13XUvJdEQeS/BnfVdoZHgzovbvZQVpgFKOd9MGLFvWI7k9spZEp
	5Rz74g+jMkuNt+zK/UIYJSyPWbquWJ5JM1lExudwRkLi89Q2PwPurlrl4TIbxOTJO8ghBgyUKxF
	EGfIRLnnZOxH1aXYTJYrvgJj/BpsWQ9xLj1WfK9LL4gJNcEtUVcj6VVtkp0MbnAl+zllnnHWkFj
	ccicMe4FXbQIpHyJxd9By0euxaP64PjPtLizo1jX65tL+7qASumVVjBYv5NGMI34/ld2X+BLKMn
	MJZoqF1AsKB1+vMUCBiUqBTAeYwjhZRlKa+DoW8cQbZWBJjPv4jHq3qykw3REzAb4NyfGi5TNM/
	eO7G7R15oRhD/f2/YwivEhzhW0At4Ix27zKDIv+55FC36kQUnKqPTyrp4nTiJ8VJG4mpigWE9zo
	dUENV04R/ZLZbQJVL2OrIWtgT7Fq01OFqp/xDkn0yVRBp4ONjpbyLlL9wtYP7wu8P31M8exgsqw
	kIYjL5vzI3g39u+7GnP32YT69LIvIU=
X-Received: by 2002:a05:6000:41db:b0:4ef:f822:7f40 with SMTP id ffacd0b85a97d-4eff822800cmr227911f8f.4.1797865255999;
        Mon, 21 Dec 2026 07:00:55 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm12111023f8f.12.2026.12.21.07.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:00:54 -0800 (PST)
Date: Mon, 21 Dec 2026 15:00:51 +0000
From: Chris Down <chris@chrisdown.name>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-mm@kvack.org,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg
 stock
Message-ID: <ayk_I4CuZ-MkYWOp@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
 <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
 <sashiko-outbox-257840@kernel.org>
 <axnB4hWDxDTRhhU2@linux.dev>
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
In-Reply-To: <axnB4hWDxDTRhhU2@linux.dev>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Shakeel,

Shakeel Butt writes:
>If AI can reproduce this using KCSAN then sure, we can add
>READ_ONCE()/WRITE_ONCE() but I don't see this as a blocking point.

Yeah, this is reproducible. If I read a pipe's pages on one CPU while their
cgroup goes offline on another, after a few minutes I get:

    BUG: KCSAN: data-race in __refill_obj_stock / percpu_ref_kill_and_confirm

and the same against __percpu_ref_exit().

So in v3 I'll mark the two reads in memcg with data_race(), since it
doesn't really matter.

Thanks for the review!

Chris
