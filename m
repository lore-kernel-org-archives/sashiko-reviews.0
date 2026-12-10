Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895968;
	b=N8Ng6JUvD0k3QR8e8hLn09r4XufTAN90Fass6O8IU5zmV+ZmvY0PXPLtRU0TlYNjBbG3
	 Unp/ujD8QfdbMNx1VHEEQM6Tp0Xtgx9jRIY+qVUnII8PugvCilghvfR0IGoeIZsohRMGa
	 ZeGtV/rQGLcjcEH6b2rF1B1NJbhjYfiGz/girYPO+7NHHbrl6TmsdNVFzVjHU3GAjpoTM
	 TBujd4vug8s06vdhWpz3ltCZWYzhnDoYH1ILUObwvKC6R3UduRxFPQtTXSkRGmIMQ4DPh
	 BhxyvEDxZhtFpaEAl4vTi93tKPYmrG3vOg6ZtKVeK4oamzCCUY3g+12w63d0rt2GlSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AS+QcutcraLirWp/eeZP2OXWrCQFlGtz/Tg+95Y9MsA=;
	b=jiVMKTwOxMIAFMFRMqj8sSgzCpHTA1UMrrh2jzObw13LRMAQ3Qu/5NLlrhtOVUjf0nF0
	 QM5FWPwxujUSv5ecQ6rFsfjQnpfoKu2RoJZWzLKtJmLpcCoh/U1qtoc2+emgQwu1K9hbm
	 QG88Hyah8UJqMAF3OesX3Xg3Obyi1yBySY0kJ8PBmTC/PhCTrpNAD+2cG9YTVAYMudz01
	 mMu1c7HQug9F8btUhoyqh0/C2evrgq7StPAsDtmuI+3vVZccB82y8dYsOa+1XR2jECBaL
	 Mma1QrdpZrgl2mTTXHBy38fsFjChq3hfuZEFN2UPJV0M67KIPEbVKAgvDiw70glVGUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ET3W2V30;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB62606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 09:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ET3W2V30
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cded697ba49so780428a12.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 01:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796895967; x=1797500767; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AS+QcutcraLirWp/eeZP2OXWrCQFlGtz/Tg+95Y9MsA=;
        b=ET3W2V306Cw/5EwUcKn7IpsSsNus5LYYxtoR6X3fbG3EFYmFyQyJpLIape69TB/dz7
         JVaukSrKYjSrWksAJDyv5eCnrE70LP3z3LNHb60GyRzOy/t8HX+ZJPH2MDGTZydZ1qfs
         8Js5M/0HsFFxjwRPnjY+jmd+vx5sk3+hiYLSo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895967; x=1797500767;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AS+QcutcraLirWp/eeZP2OXWrCQFlGtz/Tg+95Y9MsA=;
        b=ZpjuKjFJ4kO9EA0yT/m9KHgrCsxY+O+BgAvo4O2Y4uoJg6QP+XBx+CWQlB/Kb5Sc4i
         OZuKZwVWaSnlOKnE1uwEc6B+vUBGstn74zYb9KYQ0mR5SGXVe+gKirZcAnh8ULlXOeF5
         i6nSb+wI7cJIq2yB3cMJYUbFHSYPD71GmwXkFYOQm6iJL7HvmwZvdAQbirsby2l8WYfK
         kbCwmiE5nSyH7L8pNbr/buor4EpiLYrSsc4RK1mN1aEZWkm7sPRXr/0kjou0//m3Dzyg
         jmsTC2WZQaCVOPwCwWV8yjMIipiyIWVpKIpi5UNIrNjT4j6P58Jh1EE8v2l639IKrIyE
         WyOA==
X-Gm-Message-State: APuU4Z+CSQ94QiL5c5iDrdkG8Hy1JFkaKMcz7bw/mhSFFGNioL6m2KTu
	Z4bPet3zC2JEOTAC3jRUML79KVRRMh3Ig2xDYeovPmMdJIUkv2LRPiXGRa5zkULKpg07KrZ2l5h
	77x8=
X-Gm-Gg: AZFdTZe+X0ssFTd6kMIt5EvJ3LKuRzGgamb8d085hIPlNM/YEWEPjxj4DsAi0OltUSC
	nBS4Y+tqGz+DtGXNLYBE5xjhtnGqz/lo9A49KxC2/RA+w5VpPshRRnD7Oj7Y8MKeH2ezIqQftUP
	PsN/g10WQ/qLSLAkmLfeI568x3oVz6QoBG09q8D9LOzQptsdfJ1aCzzR6NhRqCvTdYZ9fsh0vTH
	c6kIwztx7M6xwezajhDLU+BwKhrkPItf3ir2WZ7vlip+Xgzq7VgEfPW0M6Gvg+yqBy4baPBryq8
	S2LBXkPg6hB42EKvAfcDH8tpiBkHPh/9Nb2g08zVw2qzlkOCn8mx6XL8K/EtO4JYCN71KljuTAd
	7EALDq6cudiHkFYMkSgl2YmJvXab3xYUAsRlfbLeXeYSMCOMykvp5G7YYDUopJFKP+F//kRfMj5
	Zpzh23tlAlCjaFoOO2nCTVzBYAR9g32Gf4q03MuMI/ePts+BEGXrMqBk9677ByO4MF+TmvUfHbK
	OkEiGMEPf8V0L54IqJ9p5XfLfVHTzZHRooPGeU7PE4aW8BM1GvjCWpNQN5fBOKkt3wIiM5QQ6c5
	membMZn2pwCZLiEx5GvwOhCh6c6O2h+xMI7q/yFmiBwQWlNDRu42GfgR3JyRK/QY8V/WYg==
X-Received: by 2002:a05:6a20:a8b0:b0:41d:ebe3:fe68 with SMTP id adf61e73a8af0-41debe402bemr1383287637.32.1796895967287;
        Thu, 10 Dec 2026 01:46:07 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm3161911a12.25.2026.12.10.01.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:46:06 -0800 (PST)
Date: Thu, 10 Dec 2026 18:46:02 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, Chris Wiseman <chriswiseman@google.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v4 1/5] mm/zsmalloc: remove shrinker
Message-ID: <axp0qmwDT1f3E3vt@google.com>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
 <20261209064551.1637354-2-senozhatsky@chromium.org>
 <sashiko-outbox-260335@kernel.org>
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
In-Reply-To: <sashiko-outbox-260335@kernel.org>

On (26/12/10 06:46), sashiko-bot@kernel.org wrote:
> > diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> > index f263bd2b8d468..17ef924f748bd 100644
> > --- a/mm/zsmalloc.c
> > +++ b/mm/zsmalloc.c
> 
> [ ... ]
> 
> > @@ -270,17 +269,12 @@ struct link_free {
> >  static struct kmem_cache *zspage_cachep;
> >  
> >  struct zs_pool {
> > -	const char *name;
> > -
> >  	struct size_class *size_class[ZS_SIZE_CLASSES];
> >  
> >  	atomic_long_t pages_allocated;
> 
> [Severity: Medium]
> Does removing pool->name introduce cacheline false sharing between
> pages_allocated and size_class[]?

Brah stahp...
