Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021739;
	b=LowL/ebgAsicygYclmE7cz/ZRDGqMjbSRxP1tewdgXjg/04I++YQG01kf0MZpsAoEreL
	 hsqDQnKugoetjPFWsU5wRklwD1dePFxNIPPEbFG0zA9B92Dc5F+51oA+t78bVhUxrX15y
	 BfPBV64pZcqI3M/GcQCHHx/2p2rxnWBGwMq3QlchnryYZx9DEfrvtXu86ucFM8bifXXHS
	 HnjEJiGz0kXnIEVn0SB8DTIjTzHAzG2uIFk9XXwl8WmCshjz+Owi0+4bCBl24WhRjJaMo
	 zudhQQlWAxmo9wQqLBQ/18rs371sXKLpX7+OtK2XndCNbL0MVIf6ijgAS004l2rk5vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zr/Y5yVXy+/1M3/3eG5vUx8mHEHxdehkLlRHFM2Zkek=;
	b=EFsMXZiJMdOElBVimX8xrslRd3i9G1IEQxeti1KUpyMnauAPZCaryjAUs5xb+IKAiKkg
	 N378v/DPpk8NJ0z0Tum0AR6hH1fELI9OcQqywhzGp6WwbQcV5I55vHHOMnmuhihDpRWzZ
	 yIpF9mj4z6LEgHw/AKvQIRNg/uCxQkMqg6Gchakc3nC23KybPJDqkIxjC5l3RUwEzxOm6
	 D0XAVosWR4IpUg9SvriCiU4+kFBb8VmpdeR2vOUKcJ2UwkxQp+KKGP2/vU1m4i6+P45az
	 0e1Oh3QT5SqGXmd2C/ZEyGJMhruA0yZBf7mZ0ijZXJSKI+ZdF5Dto9hhFKYRwZ94oBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xm6gb9b8;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5EF606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 20:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xm6gb9b8
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso551616d50.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021738; x=1797626538; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zr/Y5yVXy+/1M3/3eG5vUx8mHEHxdehkLlRHFM2Zkek=;
        b=Xm6gb9b80UnHSN3933O17SdPM4ouETPtJZWmwRB0zMx4l8PcnJDViy1zIgM3OJh5rf
         oeg0q50OzFGJRrrqW8PK4Nbkpw/TkQlR/b0y+6gTO4s84WJeeDrlkV7LaBX5IHjr4rlZ
         tRQP8+Hos08KdNrwnQFO3KbUvvxKNZsq72M00MEmrfDNHqeBgr/814uvyldUz+xStkQx
         1irxrc6ZfIlKKdZnseugX8+cgytsyKnmLEsq8Rg8iCy0m09MSiunPXOwKu1BzcydsfMj
         p9JbON65mcszvkgfGgakxX3R/fGPM4NDkampLB60Eiqi3hRxs4TboYPwNk/Mkih5BA8c
         5ATw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021738; x=1797626538;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zr/Y5yVXy+/1M3/3eG5vUx8mHEHxdehkLlRHFM2Zkek=;
        b=Mz5fbhvQG6R3yYcL8OSnqNba677nblER0WOLDNqUkMCHv4hvXWLmOssBXXYxgTbNKA
         FllDuOWTC6fqRKPjqKpClh6mxp8Io0gDIaU4fnUmQVepN5f2Swb736j3vqlZ76ICikY+
         Q7gj91v2yb2cA//DxHs4HqfMSbC1Wy3NbUNSW4tg7XTv/IO+FyO5LWtErC8GVaQSiFKy
         SIcig41JPM42VhpNZ/7vX1aCISrtAtEelBfXTEb5N9LDK7WS2EkTJLkptHJ9UsMjdBMN
         eGFnYQOZ52JUZH38QdJ/9vPAg5wLTh10v4tXiQAXPatTnXfNHsG3SBh6ztjsFHNa/7Ey
         cNHw==
X-Gm-Message-State: AB4q+uGG9U6/U4MhMA1CtvG2CYj8u2/bmMY4nwDJkAULuEVb9eM6e+MY
	EfN0foWwOFBNyYPQGMcPz3BlUOo4vkE0ZPwSIeMNpgAH93ifosj//W6WSnfdjn7+
X-Gm-Gg: AZFdTZfA+scE1unPMNUPRYVZst1ry0TRfQw8R0LQkktOO/TatC16Xm2YB9Lze1Kvv/o
	5LfbIt8q/eT3JSZTyeQowoqrbqcXrcBpUlX4mHQUD9/dk5my5/hNiNFlJakUEB2Lrt30i1MuneP
	Ig10ESew41AjdTHLoLf0cQI1hwtkE0NC+EROiNpIrA5RSz68C3f2+GluBIapyb7qA4I2cbtDGyd
	wKqiqIXMLt0lM/AnvXr7FvQHR9kuzoOM1f5CDxq/B+x5DvaWH4jnkWIBPJNEWVkuILsP8IKYuJG
	yR5P7iE6vAm/0U3dacmzyZ+0PuQbn84wLQ4ebZpDPyhKZ0ql1YF3fVJOVUpyF6ACcZMIsjX4T1w
	woUyg8YNGhlYIc7S3ThqHepaSl3nR6GlxH1zFeu65qHWdQ27j981SwdWIBm86jClhx5tpaVA3sm
	ZN5jcPp844YfYP6xjQ868pJySOAdHXiFM2N7inMQ11iTcuS3grkMdWiMMwaxEokosDxonHVwUvE
	cmUmOBlXk0TcJ3zsdiu9VHsxA3t936Mf3XKEJhBysm7UEEc2KR3bwER8DZgmfkFWSRWziYwobg8
	46BXbFLEWSx5Xoo4QAERhstj5D0wFxh76E1r
X-Received: by 2002:a05:690e:4188:b0:679:9bc3:5546 with SMTP id 956f58d0204a3-680500de16emr1962201d50.60.1797021738377;
        Fri, 11 Dec 2026 12:42:18 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b5d0f9sm1784020d50.17.2026.12.11.12.42.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:42:18 -0800 (PST)
Message-ID: <e4283e33-0470-4970-8dde-a6272857f8a9@gmail.com>
Date: Fri, 11 Dec 2026 15:42:17 -0500
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 3/4] handshake: pass the traffic secrets in
 the DONE command
To: sashiko-reviews@lists.linux.dev, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-3-42c927f5b26c@gmail.com>
 <sashiko-outbox-264377@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-264377@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 14:11, sashiko-bot@kernel.org wrote:
> Is attribute ID 4 intentionally skipped before tx-secret?

Yes. ID 4 is reserved for the session tag attribute of Chuck Lever's
series "tls session tags" (v4:
20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org).
v2 will say so in the commit message. Whichever series lands second
will be rebased on the other.

Martin
