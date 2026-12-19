Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656792;
	b=jbSZAHok3hTWWPEth9c/oF0Fxwb58DUMI0M9+3JOkF6eEC1lKwfUmU/cwKamTsxpbZxL
	 y9dD4vVeaPw9kbiFCXbagFP8S6jRy3ZOjPNFr5R25hSR4qmVBMV9l2ktfbANTbL9hhvJG
	 8EqCQQxsy61Oecie+dK7r2cdp2p5v8uDPA1Glyfsvau6+4DNG96Y3XrHElBpyuQVSoOqo
	 8NiU0nQCKS1TRtQ0f6gFnGdGNr4Jb/1RfQriLglBG44tgSDMZRBzLrtP0FFoxAPNfuQGQ
	 wgBAD93/QT04/FP52ttbTdkT2NnFVo2GW5J2//s0C32+H5dLfuBiowHo24mpzg1lvlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AMVZE+yTfnMfHSPQ7lQu7dS1EOLSgAPfru3T7A1OB00=;
	b=oiUl+X9TKoOoKqCF3gmwKMBmlxP9jbxh1VJB+qn+9osbEhSDmf1vWQmh7r/2AQioBB9t
	 AmxkWScw72ZOoUsPobD+Asvu3z3vywzlQFGImT88ONx8qMAEgD9WA6j+eF5OSIvKXvheq
	 SyHSe7lkxx/31yECEG7ZzJzEI+CBMkEy1Ce3m9q8z+JZCJTotof+pyVQT144dq6EeSAec
	 GZwvBTtRwMFakYUjFrcP5vtQ1HdHaVuUVrSJ+EJJDcPadylGpTAN+9gPcyDr2uPwWTg0x
	 FCoEi3R8hsfOv1voGKQ+aYxpMo+J4EM6p3+WNgm08idXKySzljxxbwLKDKbTker6nJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDhDg983;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B420606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 05:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B420606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDhDg983
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db17787a16so776200137.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 21:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656791; x=1798261591; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMVZE+yTfnMfHSPQ7lQu7dS1EOLSgAPfru3T7A1OB00=;
        b=MDhDg983j2bKyhBojs8LKcMSI/k4JFOB0rXcof4Hs8dgOmUnctuvRHsJyIV8PD8czH
         JX3QY7AHT9+mukykVZWzzbFVM876RKrA5G2VK+OsLQ6ACIKs0EyukkFavZ9lBvMdwqgJ
         NG/f11/kTqj0LPP54yvJk6Z2JaCtw4iZKhioFYR76zJYsKJeZKBJK43Bh1pTv9feuxY4
         DqFJZtJk310v3Q7P4PNf07Cw3HEGz5s8Nd3DODvAAh9F5Fi7K99LRo7xeninuCX0cn0J
         6BqT5KNLabrJnGEx3/xVgztyoMNsSBO6pccno0VSBQhcUQfCH3RH78LkCcfu1Y9KGGXw
         OcnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656791; x=1798261591;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMVZE+yTfnMfHSPQ7lQu7dS1EOLSgAPfru3T7A1OB00=;
        b=0/bHYx6bP2zEHwNY090cxhYqJ9PZ45hV/eukBS4Rbe1FDFtTGouliRfUh4NaFc1Ay4
         v62YsFt+Vi0C25mDvyb4ViSoIVZgCNVmpTDdptW6mCb9KSzmgKnBDtwqdjEN1c1DRf7b
         TZi9JVqjHlGy3wapJYq5b6pKo3CLSeZvr8Kl0C3XI+/Vm+E9q6Ve/KLlWANxQKO4yTzI
         kNddtUFUmcaZiNmJyuJ9ZT4gBMNT8kD1quW2PoWsQe2bZhULbIMHDqqGLBEcA39p9qJc
         K2ZbOq4s94sGof0+faFxBbOmCiHr/fnr7Qz0KhuzgKFNDE6sFnKRycgoC52ZOm2UF92D
         2rmg==
X-Forwarded-Encrypted: i=1; AL+hErFacxcWOR/lAUZIY72kjliq+eiSwRGTYcnBtNQ8RQhQMkKJKMDjngLmg66rEcv4XeG1fyGkjWTk6Ddk0TAJwO4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHplyRqWLdbx4mwRJZDiNfeSos3E2ajdgp8dC5yMei9AScZQMLl
	BSfFw6EHCfDrPWamANUj8ixOdlT0gEnXVkTNLOXbMdfoytGdQbj0zz4O
X-Gm-Gg: AZFdTZed3toTf8OgKORFhmzhE3/nvt5mDXSGnAvKiPEEJ8QRuslTQ6a6oTemm8xP4zo
	AGI0ChhlJzrM99iSAyoj+HrXSK31OhasYAeEcwwQK7SaxiqUPjL20+CToEuW7ZpGQiFIUAZp3iC
	8dyTvOGOhh4croJB9Cif68DaLXhLN+4qTggtgS64rneH9eXFNsTPMrb51FLMIXRvW/Zd5q/o2uh
	+wRGzA2LA2DE7JF07C87+Tu4qIwMiGyHu/HyDEw3VBW2FCLgUQlp9Xa22KK5qGRPIUAAjUeD2cC
	I1XAJbc542CWuxuqNTch/7t8p4GN3oXNxsOLX8wNQNJCV9V/T84mBswjRuTKjPLkBzelSMRbN5F
	IiyOOrPPD1ucgRDFHynETRqqkGckSQzYEvfr4zZBW9Xx5V1Fszu1qI9MDdR2hpxote5VfRpBSNa
	ilR+GfEBo5yateKkUwI/YdnPpqYiSTlsMVVIw1EaCLDESw8RUe3z/xB/A0t3wy4KgCYbWTh/OnK
	aBfuQt/Uivw0g2fuT70vcMSiMCyq0b7IqqE5L7je+SbQAoiNhPT5eqF6FaSsV6aqtLSlEQJ/29I
	uNE/80bULZyPOuBEE5KmS2v5l4mhBxmA6BkZzUMPq9bTTlRLATCxPgDn4FBbu3W9jU8WcjgdzVy
	332D7HfJTHCNVAhdqTVmuZvQKPv6oFNUaxQiJSG8oHvERQY3hCcgNbbo=
X-Received: by 2002:a05:6102:c91:b0:7c3:8150:83e7 with SMTP id ada2fe7eead31-7dd9084592dmr193619137.9.1797656790873;
        Fri, 18 Dec 2026 21:06:30 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908c9b56sm262811137.8.2026.12.18.21.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:06:29 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 21:06:27 -0800
Message-Id: <DNOG5BF0T310.PX3O9XYXPCKJ@gmail.com>
Subject: Re: [PATCH bpf-next v3 1/3] bpf: Put unprivileged cBPF in separate
 packs for JIT-spraying mitigation
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Viktor Malik" <vmalik@redhat.com>, <sashiko-reviews@lists.linux.dev>,
 <bpf@vger.kernel.org>
In-Reply-To: <90da8db0-2861-4314-89aa-7874df9a463d@redhat.com>
References: <cover.1797585110.git.vmalik@redhat.com> <2b9f75664390005e32a36e5705f86801beaa8ebd.1797585110.git.vmalik@redhat.com> <sashiko-outbox-277185@kernel.org> <90da8db0-2861-4314-89aa-7874df9a463d@redhat.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 10:53 AM Viktor Malik <vmalik@redhat.com> wrote:
> Good catch, we can now limit the bitmap_copy and bitmap_set operations
> to the case when unpriv_cbpf is true. I'll update the patch in the next
> version.

No need. bitmap_copy() runs only before the flush, and it's cheap
compared to IPI + IBPB.
Ignore the bot here.

Applied as-is.
