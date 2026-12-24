Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131076;
	b=gawVhbGh+mZm8+42hVkHx133qp4g/cbVgEeZmRbvLtzqs2jY3XuGCRc0U0JK3CZcYUhh
	 Oi6cwwsQOFsRzpsaKa1DKXaQo0Xbl8f0SZvuE3TwN3ASDELS+51eTH8ulGMup5YDM5qub
	 0ogLVUK30IgI/SoSIbVZeUnTKvmCT96/NM7r3aMe/djuZl2ELteEUAt7qCVTOFIsbaKOr
	 n1tm6/egkaELU/OJ6ZH0UcUcbGzRP6/eal/brtMbYEDBjDYHs02BwcoQ+DwNyFvNqkiFB
	 OR0Hn5Pn54L/KHTPadYlmWx83QEqJiLycxaVtREvk3h5iKyJf7plMbBN8XGZD5h7djA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:References:
	 In-Reply-To:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:Thread-Index:Content-Language;
	bh=KjSvOuK4WBCbRlpxbqBxmpBfsenqVfVdHjmAr77dGMk=;
	b=Ml5DQXMb+wSSgQ+dJnYFlv65TlPHv3K0ITSJqfP/IK9erqA3tIwBy2siiqYGu5xvPiup
	 mDXpVVII8l4iE0xcthraccbcyVPcb2th8kBv2EZtdiZ0q7ULtVZtSDwP/9Dp4nuN3qk/e
	 hp67IXYzcJUl2pCZgfxIaGKPiN9fUaYRpJVqidtIs80FZJTlfkcYEnYdTU6tBV2GuafpE
	 lJ0ch9i9uGUIg/w2GX8qZaqaEjTLkGzbeIg3by8JrKgVyXIkyM1MRdVEgyaKvZXbgeaxE
	 56IUQ8TW62UDzCfPOgdSNaivNO12obl6QLJ9prz3Gy0LljeOyifJJ+qEvC9d51b8Gdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftJ2szoy;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FE3606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 16:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftJ2szoy
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9528b562a48so326379485a.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 08:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131075; x=1798735875; darn=lists.linux.dev;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjSvOuK4WBCbRlpxbqBxmpBfsenqVfVdHjmAr77dGMk=;
        b=ftJ2szoyI7fDWMIoR0hkScNyZufmHy2r5VguG1HxP3aUbLA9Ar9wGdB6fDdywT8h4k
         JlSYACNRBNWbyVOw1mRa6eDBdR+dNRZdn0CuGepOUG1W8pfROiXZOy+NwC+VpYpcKUyz
         zxe0DxABRQzVgVco5ZD/r0W0thvzZJgUaUqt6FDdF4/aggXV67+gdLM6+KwhPaEEgTEt
         xoTeEGjL5LqSVRH+07jlzUCOXd/5xLajc07tqNofJWnmZfkKysu8kBV5SVgDQE/LMl4v
         AWgRFeibkGGbEs/zlDWS1dKjs0rGT0g9IpAer+Atg9Eed67zh+RfwXv5wp1e8yLPE1cK
         EF1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131075; x=1798735875;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KjSvOuK4WBCbRlpxbqBxmpBfsenqVfVdHjmAr77dGMk=;
        b=wPLziBD3bpQD3g2j5L4spzUhx5BgWY5sqY/AhfCBm1T1195eDQCnbcRQAxW5b8wIQM
         MnigUneyLMO/zF8Y9E5KYyzych23EVjgAnizSK+kAUydRXTybOJAmGclpjGE9MxDg5Ga
         8pHNVwQQT887K1mn6UWUnuwLvjIWC9HgW3prVPwOOjG87qzexJEVsW3QxFvys7ptyy9k
         XvW0OTGmW9f3pQCUxHe5LwEOMAMmGvP054vrC4Z0T6Ao52WQz6Sx/C6YKHw/4sm7K+Jk
         g8Nj/llez/Z67cNgDFN0daMzPYxKNZv7mxx3Vmvn5oSAC38E5DQ+10Rxml/btBEdEmFa
         l3gA==
X-Gm-Message-State: AB4q+uFczrEroOBsE6TXX0C8scQ8uIijRv+0W6GRBUupxj/CMMoaXoNW
	FQebBsGulnpOJ9G88gmX7y1sIik2pZpDleJIi7LbW/CaA/r5mJtPMnqRB0PV1w==
X-Gm-Gg: AZFdTZdGtYVmPrnFDyoMi+RaqVKP9u9zswG7hfKdeDYuSW9t271ahH378gGSbWgXiC6
	Nrm5E20IHiqGbzfIkaQdnXSpA0/IP/sCVj9R663WS4GIkLGu5PlUlSmI1kwW74/v5+0mWRaUItQ
	NJNKxDDduwDz9r6tF+xRfeGPXgwHat/ArwH5e+LXy8VJv96+uh3vSoPmYEzTSA91zDkBHVbGXkJ
	l4vxmEo5+dlTqBuM++Q1UWEXnx0l5xQHL8xVBvcXotr8EcuEb6DdLn8aHK0YviiYCuhQKADE6dI
	0ag+CkXXacpes4deGvkSUbLZZmHqcjoz9AmKlmqvSPTxxkGhBsFnj9qs85HvFj17aqffVA5JE5n
	u2Bf2JzbRD3zQlO5+TxKVssmQxWIqNaiuPq2gfRi9AQMstzAi6MDbjaOgN0CukPgQlG9j/V1vXm
	AkFm/IU6v3QITfhtxjF+xV3gzR23kBTEnyRaV8taPiOHAIM/PA/aEbm2qQ3gQv/yR1mVNKkwKpE
	/md+YjX9aWJhtY+O97hsvow6YOA/InUHd5idbWOvVPfzSid9VazmXQlAl/i5F3tKdWId8/yv1iX
	MVZfnRQxwQP97+DCiX5wPahPwSfBz2kA7KGEbALOyxBXtDk=
X-Received: by 2002:a05:620a:31a2:b0:949:68b6:db42 with SMTP id af79cd13be357-9562b3666d1mr1809149385a.23.1798131075114;
        Thu, 24 Dec 2026 08:51:15 -0800 (PST)
Received: from RicsPC ([155.117.189.95])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm1327652185a.25.2026.12.24.08.51.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 08:51:14 -0800 (PST)
From: <ericdelang@gmail.com>
To: <sashiko-reviews@lists.linux.dev>,
	"'Hang Nan'" <2122295973@qq.com>,
	<mptcp@lists.linux.dev>
References: <20261223164811.81548-1-2122295973@qq.com> <tencent_254CF4A2DBBE8EB8F6490E09FC6B2A5DBA05@qq.com> <sashiko-outbox-287529@kernel.org>
In-Reply-To: <sashiko-outbox-287529@kernel.org>
Subject: RE: [PATCH net v6 4/4] mptcp: reject token 0 in mptcp_token_get_sock()
Date: Thu, 24 Dec 2026 10:51:10 -0600
Message-ID: <109301dd93c6$fafc9d90$f0f5d8b0$@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQHdkv1xHe56PETSxECOwPywr9ibUrdsZzSAgAAAaJA=
Content-Language: en-us

Do you know of any MPTCP monitoring apps that can estimate the actual =
usage of MPTCP across the Internet?

Rick Lang

-----Original Message-----
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>=20
Sent: Thursday, December 24, 2026 10:48 AM
To: Hang Nan <2122295973@qq.com>; mptcp@lists.linux.dev
Subject: Re: [PATCH net v6 4/4] mptcp: reject token 0 in =
mptcp_token_get_sock()

Thank you for your contribution! Sashiko AI review found 2 potential =
issues to consider:
- [High] mptcp: token 0 guard misapplied to mptcp_token_exists()
- [Medium] mptcp: mptcp_token_exists() returns NULL and inverts token 0
  check
--

commit cf55d34ee92786de63dfb909ba310fb8f9f440c1
Author: Hang Nan <2122295973@qq.com>

mptcp: reject token 0 in mptcp_token_get_sock()

This commit adds an early check to reject token 0 before walking the =
token hash bucket chain.

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c index=20
> 0c19a93015059..9c81a50a9d617 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c
> @@ -263,6 +263,10 @@ bool mptcp_token_exists(u32 token)
>  	struct mptcp_sock *msk;
>  	struct sock *sk;
> =20
> +	/* Token 0 is never assigned, but is what a torn down socket holds. =
*/
> +	if (!token)
> +		return NULL;

[Severity: High]
Was this guard placed in mptcp_token_exists() instead of =
mptcp_token_get_sock()?

Because both functions share the same prologue, this hunk leaves
mptcp_token_get_sock() unchanged.  An incoming MP_JOIN SYN with token 0 =
via subflow_token_join_request() still walks bucket 0 and can race with
mptcp_token_destroy() to return a torn-down or half-initialized msk.

Moving the check to the start of mptcp_token_get_sock() fixes the =
intended lookup path and matches the commit message and Fixes tag.

[Severity: Medium]
Should mptcp_token_exists() return a bool rather than NULL, and is false =
the wrong polarity for token 0?

Returning NULL from a bool function is a pointer-to-bool mismatch that =
evaluates to false.  Its sole caller, subflow_check_req() on the =
syncookie MP_CAPABLE path, treats false as an available token and skips =
retrying key generation.

If a random local_key hashes to token 0, the server sends a SYN-ACK for =
it, and mptcp_subflow_init_cookie_req() fails with -EBUSY in
__token_bucket_busy() on the third ACK, dropping the handshake.

If mptcp_token_exists() is also meant to reject token 0, it should =
return true.

--
Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/tencent_B18CF480B2D00B79FB536280A75524DB2F=
07@qq.com?part=3D4


