Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798311538;
	b=uOTrRfWKmVCdVm+7FHDn0fKDmpE6hUYozVYRZIKQsfu+NhxDdRDITLolzBxOWRB7eDBL
	 0QR/tmYLRTO3RpttRfu6ejY+NCHtC0hVoqhFSS/RT0cjted0uyUbJNxsiP0ZCRscYzmtZ
	 zjLotFC8W+fkdafrSRkCGG9Oxb8Q77XaI/NoyqSi79apDzmaYzbxkVSOax6hX5I8THNL6
	 f18JhjRiJzUTk1g74n+fBW+GM7PW0Nk0PrXCVqZxHcYzfmILonmYZw0mqzOd+iXgaAgmO
	 tWxvjYkJoQF9HfxO1EPaVGy/q10JJV//rNWzovrhSK6fwmeLU871We0lZgA2e6dDCjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=5F9dmw7hKHgzWEaM1efZaEeZkFiWR3P0Kq3G79zMgy4=;
	b=VJCbGvsSSPrYFBrvX+R9TdR4ABQ/YnD22SFdtQfHMvRJYJKwj89xGRplO659jJo2gZNG
	 y926aANkQyv0H9Ozv5KHEYQ7Ouqp3Yf/CtiJV/iS4i3iB8QoPvipll8S73/vZEjoRDxDT
	 jjl/dFKuYtr9HjW2Vozuv/RlafL9pfQ7vg2iEAj5fELdHatB1CArx8ng61vz8aAp6GECz
	 PIyqSfUwYn4Zjua32qHPVB5KCPvBCch6D8ho6MiTch4IZ7OVs7PQD0RmcLNB3vfw83gGq
	 dACK3lqsu9H6yowpZ6Zd28Af09Uie34TbnqdEe1t/Xe1isNRFsvHKxmeM3L9G/+g79g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbY7QqY4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73A9606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 18:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbY7QqY4
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-924840cd914so35680266d6.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 10:58:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798311537; cv=none;
        d=google.com; s=arc-20260327;
        b=MWZ0tzyJiqH3DDVwHr56/q5tanKCUw7x+HP/en2U+9Jjc4v74CmMeiJLktQGk4Bl5u
         agqRUg3NPhOHVbJQkUnpwZau/fIDXflE7S7URbPuvNCJxnGYmE5uGPBI0arTRggxhXMZ
         leyD51DCGLI/d6GNt7G05cmqschKqXnpdBWoVaqHwCLBrngULWgd+EHtAssnc25wpdhX
         HR74JO1kDlDlegHYEynh5zs/RruablqvK9jkivK1HBbMrFnueU609DFIhz0xUEOCRvQE
         Vhr05uxv07ekGeFzFwJ/30w5FYyh7zinuSYc9Zw/Ha8FuVduArvUs84tzzsGnf3qpCFh
         rw9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5F9dmw7hKHgzWEaM1efZaEeZkFiWR3P0Kq3G79zMgy4=;
        fh=t8FKm4QnNJhs51aPqF5pdCs9rGzoO0hExqZp7ZDc9jM=;
        b=bwFm2OM5OPulEHaHkWEXLxpYwh+cMjQjBClguGTh+P45qaqKr/hPo9OJzgXjEn+j6x
         0GcS9uOMP9Qkbu2WU9bUYQhLpMrpd8sm3Q6889CInfyMwwkzigHLjdh33/RMMCNzuJj0
         hWIXzWymISRV8fjssFlfhUZD/B2eCN2w4EK5PL6uR+op3e3Fnt18EHv/NOtNA6LiSjGJ
         qqUX0trLhfDplmsDUNo1WsgR+hn1fJBkcODVqaA0VT6Cq6P0IfJF4i/Dk8nn7NMzWQAJ
         hGLbZ/jmEqL1U1OI8Aicd55DajzdTMyjriCDtMv+t1b2OTLjTYDNchqzb8H1SxPOX+O+
         pc/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311537; x=1798916337; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5F9dmw7hKHgzWEaM1efZaEeZkFiWR3P0Kq3G79zMgy4=;
        b=SbY7QqY4WDY5EYGG89oxo7PcOPZJRgfHcVMoLzyTbW2yL6HP9U7uzj4LMEdM/wMpiW
         WC0BjZ8rvmkb6eJ2lq1HYQQv6IiGvJg9TgLDHC5a9zdV2AXEDH6A6l8CBxZZqyA1sfhj
         EIlN5C7+9R2XgE05xy56jvwkX80q+zcu8q64TB5SfD1Saor8cWJvVqEB4slCHt6UkWib
         C7IhRQdnWSclDQJfBxJntur9fndw9JoRgaT8du8CoTsPQY72vfi0gQsXVf7gEUYrUfEp
         RhC0btEPISY+VMRxc3a42yvvJt7fp5UtpaOgusX1M5xHUT0MqGE8KVeWnjHIcsjwwvjQ
         M0og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311537; x=1798916337;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5F9dmw7hKHgzWEaM1efZaEeZkFiWR3P0Kq3G79zMgy4=;
        b=YUlmqipJ2lF9Oq/pchQSJe7tk63Aa9PoeF0U8w16TKyyl6tN3L/jUJ2tQOuZMD7Mu1
         znTLXqvy2PBcbPwF9duc0y99e7kj7UdqzqMztbUIbKYRnnBOcYIsVbbkihgo+fpHE77f
         HdOqNQYaMLQ9XxaPyR/7ekfOJgRE5/INGyXpR0fxN6jwyWqjIlv7FdrRfpJ08/nCRQOp
         R1Jv/JaNhzKshbJgq+yo7WMo7PuA398Y+ydkeBIbj5598Atdn3pQnYUqGaIstz3d6aGT
         n0LNdxVLCAS3OVBen4oJusHQkt6kNcM33zKYrL6Sksuz7WdTcs94MURAnIucuoXTO/ie
         tgxA==
X-Gm-Message-State: AB4q+uGjB++8Lp9c59AdgI16/DRxvgjRpn1OhyV15htLlsGGr2p1tLRc
	Q8NKpYLHfbZc5jAwalshqyU5Z2hjTYg12JL0n6kQKwWfIQEagZ2hM/dd8OPcNAuzYZ/cHvzr5Vf
	BNFAV6+39jhi5c4Qd3N+B03M3KLMg4vXLkKxMEjA=
X-Gm-Gg: AZFdTZe4R4j54NhZzlgQiUdPtcRIOyL66eTwh4aagkbgHsa1nUnrr2h6P3gS9DknIGo
	uZIklOmV17lDU6ZCYuil9vRZq24QQrRPaR6QyOsa6T1in53zHJJbMytyrYbEyTcP22YiBtN/foW
	vo9C3h85QJnj/ABEByH63voPmeD+lriXb4AhEoDlhe5QxNC7XYtBred5Fjxgx41t2UBQvHFg97l
	3mJvT1yr1OF2p1pSAU0jRsqo5QBaesJqGuVujtl5ZTyVGI0VpT3fe/7Se25pijbq8uN9metWnwR
	jvrplGea+K+pAgriX8PhdYNJcaf6scWDbD5BidBVvZUxxHZh1FHhdBcWUVDmB0XJjf5Z+Nd2H9v
	SSGtei1d/h4cWTWjNv08Km4rTPYeYNwEx8DBCFzkCegK/jGueofSD+jjfN5j8W+NHw3g8NBgn74
	Q2lgmsSeDE6VFjTiegPDw1zgLRTfKd/PDPIwzTXrpg09LN5nPepHi5geXgZi6bjR553oKH+zTrm
	kE5sO4Q+E2ze4w8cp7f2PE=
X-Received: by 2002:a05:6214:3210:b0:926:5d9f:5597 with SMTP id
 6a1803df08f44-9265d9f56dfmr136032346d6.53.1798311536593; Sat, 26 Dec 2026
 10:58:56 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226183644.36697-1-soumyadipsaha1990@gmail.com> <sashiko-outbox-289190@kernel.org>
In-Reply-To: <sashiko-outbox-289190@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Sun, 27 Dec 2026 00:28:34 +0530
X-Gm-Features: Aa3M54qFO9KNXNlpv1n1tkUgiOXfTKyWBsgzm76ClEKmoJHEFutF-wo0h6TNIMg
Message-ID: <CAF+NdqFyh3SrHA7RSJeMBjb-ecHGEjwwGUL_JEh3VcyauOFbVw@mail.gmail.com>
Subject: Re: [PATCH] nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, kbusch@kernel.org, axboe@kernel.dk, 
	hch@lst.de, sagi@grimberg.me, mkhalfella@purestorage.com, hare@kernel.org, 
	shuangpeng.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"

> Does this still leave a use-after-free of ctrl at check_error when an op
> completes with a transport error during controller deletion?

Yes, it does. This patch only covers ops that were aborted by the
teardown, which is the case in the report. My note missed ops that
complete with a transport error.

I will send a v2 that makes the decision while the op still holds its
controller reference, and that queues ioerr_work only for a LIVE or
CONNECTING controller. Please do not apply this version.

Thanks,
Soumyadip
