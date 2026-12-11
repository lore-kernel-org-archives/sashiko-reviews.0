Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021868;
	b=slNCvG3XrVY7cw4FXfCTgihPV6z2nZiQQnCST8OCnkTY7yJ+Wrs1jtSh21X5VKti1Q+M
	 K4LsPLUfvezXKnUp+37MZ8Atp0V310zBRD6/XYrxTRDhL98RtAt0iAV16BLO77gX6ORvI
	 ZYpGwY729UP2IgiS6z03DJS7RAiNctMtyZZR4d2GB4S48/bzENiWooBtrnD651bbYV8vJ
	 NQRHzmI2vBNz+ux1NuNcwd5RwMPWHswl3lqq7/g4cPue6xccCONrW/FMKu1Nh12tDCnUF
	 Hxn9OodMmQOqaxJJwxRMSL7D4FBc8YzheZNhkyGjTPN96X6kwecsuiLnUt+1Zsk4qdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IS7lycGdUX1oWWwZKvCNrYKRPbQ5MMS+omFlIxYtpmM=;
	b=Zio2SlyhnqVewCLe4uWp8osmX8iQLIY3RSGEg71mE05XVmeXpXb/3SR81NQk5ghdWc6v
	 SFTU6+VXQ6utO8KNzHOvxiID7xEvRF4lLkncrNnvTayvf/ToTnyvANTXFwidCH8XiBVIR
	 GNHe8Z9r472Zv++8FhMAih1CO0BReWz7kmR27krNJBCkwLhJ3FI2NBsf6K9OD784EzdDs
	 U4tdY1sKFAFFwcASC0M20a/HUV6eNz29t6D6D9Y5AoRv7h5lSgrqtUS9P3lTlV/Qva2pp
	 Yzzszpux557Nn4lIOIhFc6+UMBa/4I/cWGMQ5aEwfGpue8QWTJvFA7en6Eh/647HZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZT884RM;
	arc=none smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A462606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 20:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A462606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZT884RM
Received: by mail-yx2-f1.google.com with SMTP id 00721157ae682-8b70fa0f163so3752207b3.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021867; x=1797626667; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IS7lycGdUX1oWWwZKvCNrYKRPbQ5MMS+omFlIxYtpmM=;
        b=HZT884RMzTL5II4ZJBYL596ApDI+j7rTdqfOXPWWIMHmqWPVKXkgRvVpSK2V43PN0V
         ZHFdWMx9xmV/GFUIjRF+N3h3Ev4BEoPCng3hM3MHsOAxSist6mDdaoasSTYx8R8k+GNc
         3fcGob7QRsG2fHNjpG8r88ISk65ziCkbPXWP5LeeknRJfAAYeE35wuzstklL7/IhhYJv
         BIRtwjufNPg2JdS91MvwnTzb+6I5p5kxaUOPmI7zUniDDwWQoYByCh3bUTNeoRvUz6F/
         wPHus9IGT0WEHR0otro621LFMokNVgJdKBbEJrenFhD4T7bgacXLHq/hk9ZY91xDhltm
         Dmvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021867; x=1797626667;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IS7lycGdUX1oWWwZKvCNrYKRPbQ5MMS+omFlIxYtpmM=;
        b=yfiPXIH9DIHTD+KHFKHljYqk7L0JVVBCeTlYpLdyAVy5RDe7SA+Gr9nVcVFq7QjIf+
         wEoGiqVqFUjeYt4yOXAGtTrSYl7k9XiihhrjmgwlV2mqOPJgTMk704PH6C11Grxti4du
         qXS/v8hpJ7exQ4L4bcgNLQoYnWdE3jWuX/h4/8R/R9jejYYODv6SM15lvf07GVUUJ33y
         NHoLwi61O3S2OIKgzW9ZakDM2GYwmir9Lcqdy/tnbls4AsjWFuGJw/kiRy8FXoPBeGUw
         kDLiIGireQGfrBVMs3/+T1dK1GkBQmhUCO3oCAqYOTOxt0RyXnOCrD94bgMlWmsOX00B
         9U4Q==
X-Gm-Message-State: AB4q+uFtDpPAtjkQiTvcFMghGOss9Pxg44+k0gxN27rBfWVImhRfgaf8
	jhrpE9m8DyLkUCM+sP/clUatiJPsOXty1xCur9nj/Dvc/PkZp1TVzll9AuPaFF+O
X-Gm-Gg: AZFdTZdwB8PaLrEhL2HnPUSIPwBCdOdhk/IqrRX/BnsqFOeO1FGtrXaiLTjAshUVN9j
	7sH+yrgqLbrAplCYliJpIwSGGOcQfJ5Q36f7Q5OXWAkZDOpyILCN/bPGTPXeW8I/+E/e0qvh/HF
	Iud4HOJ88ZfB4JV5u8A0l++dpu550OysEEiKdmVUkt1kdBBxZSH/SH5GywvdzNu4aSJtIhPmt7+
	G9USkCnoTNLvvIjXtUq3aUtz+CsifE5m/UYfNom26iERfNLbkwc60xm4qKkFItfqqq0xe6+5/hs
	3Nv4TDWaG0lcqM5S3gDsbs5MNFxLM2k6hRQ8mWYExGuojuiAB3HRDTKxxW5SmKsHC9pADV1q59s
	B0bCJyLp7MppO7U7oj63k1koR6KUsicWfZMZeA0fez45mNyGNirchnCLyb2LpgeKT70g7NZ26Ss
	jrG6k/gxSGQINlK+ldVBxDciXUPAFkNLzR4qBZraCrhTIUbvSOFtWAo8Fatyzc3/pdPlv8/ZxHr
	b4SG1z8q560WUx288XX8wDHdfJTmVB9h1AKGZbdCA+QLQtNl2hpQ91+7gRx82GyZ5KjJKSFwboM
	UbrYlbbMF9DG2+oQ1Mn6Md4/ZBrHz94yfEbi
X-Received: by 2002:a05:690c:e247:10b0:8b4:b5e4:e76d with SMTP id 00721157ae682-8b75ead3b7bmr10628077b3.59.1797021867149;
        Fri, 11 Dec 2026 12:44:27 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec21196sm15169697b3.45.2026.12.11.12.44.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:44:26 -0800 (PST)
Message-ID: <3b08af07-2191-423e-8cb4-b5801b49c16d@gmail.com>
Date: Fri, 11 Dec 2026 15:44:25 -0500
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
Subject: Re: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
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
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
 <sashiko-outbox-264378@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-264378@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 14:11, sashiko-bot@kernel.org wrote:
> - [Medium] handshake: validate cipher_type, secret length, and CCM limit
>   on KeyUpdate

Correct. v2 will check the secret length against the negotiated cipher
in handshake_keyupdate_attach() (already promised to Hannes), and
return -EOPNOTSUPP for SM4 and unknown ciphers.

For AES-CCM: RFC 8446 and RFC 9846 give no limit. RFC 9147 (DTLS 1.3)
section 4.5.3 and Appendix B.1 derive 2^23 records for
AEAD_AES_128_CCM for the same confidentiality target as TLS 1.3. The
analysis applies to TLS too, so v2 will use 2^23 for AES-CCM-128.

> - [Medium] handshake: fix 32-bit jiffies wraparound in hs_ku_rx_record()
>   rate limiter

Correct. KeyUpdates can be weeks apart on a slow connection. v2 will
use get_jiffies_64() and time_after64().

> - [Medium] net/tls: NULL deref in tls_hs_rekey() when setsockopt clears
>   ctx->hs_ops

Same race as in 2/4. v2 will fix it there.

> - [Low] handshake: document built-in keyupdate module parameters in
>   kernel-parameters

The parameters are an open point of the cover letter. If they stay,
v2 will document them in kernel-parameters.txt and make
keyupdate_request depend on CONFIG_DEBUG_KERNEL.

> - [Low] handshake: fix premature ku->asked update and RX race in
>   hs_ku_tx_record()

Correct. This affects only the test parameter keyupdate_request: the
peer then sends one extra KeyUpdate. v2 will set ku->asked in
hs_ku_next_key(), after the record is sent.

> - [Low] net/handshake: traffic secrets in DONE netlink skb not zeroized
>   before free

Correct. v2 will clear both attributes in handshake_nl_done_doit(), on
all paths.

I checked these by reading the code, not by testing.

Martin
