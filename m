Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851512;
	b=uGA6+pDTPsG2OymMi11wPNOh/QdIV9c3qNajyW/c/eY1hl5S2LXfdRaV2qMSqi/MksQq
	 miyG4AFRRo10KivWSyUR87lMwX6/wk47nYwEB2bk9DnJiG84pxuPtvW+4pr1Oz3NF32f3
	 pCaONkKWMXS2L3DbwOTL6F2elerkCbN/F3oZSJUnCzn6QScmK1+Mdck2K5VzF/cCm86zm
	 NRJ6xJjNmvGFNr24aO37lvhXqJtWzvRyh8BiLUr4qwtCTD929GOlJSSVffij7mQbgN1kx
	 XfkH99sUmOjrlR0mSh4ksjWG7fwdlEBIQwbIz8x9tAw4AND4WqbsqFMurnAXoEHZjeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=1iOkD42AHGZUG4vlBt1YaexkW7wGkecHdfYuxCZ7wmo=;
	b=cA8s0JLLpCY2CilfF3PZ+XqZqVnsHwsk7UkBtXIUrQnF+OxCRWjWPlzeQOeDfMw0320F
	 o4lu6uBGid9K8NlFWKLFrBnbGoqu5iPDgcCMZ/jasTuAp1aiUf+rPL00vcqJc8zY60teR
	 84xOyP0ZPh3P4eS4yvpGjN6Y3scKYzaAwaxv0hupkS70CIGTeI5+hGexlF3rUKvXO9mFn
	 fhvHnpjK1HTYQ0U+1NHKqnPjYj4g8Alpmo3y2U+6pEq7dAP0l4c/vS9fLV8pua7jq9M8e
	 LPeSi9pz5Q2lyycq092Qw3XeBEOTJ4vGVjZ4VFVJzAgxnD3mcpzORO2w+3yeJr2cVXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YmiYp62D;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE0C606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 21:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YmiYp62D
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4e2ec4b42so10422077b3.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 13:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796851511; x=1797456311; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1iOkD42AHGZUG4vlBt1YaexkW7wGkecHdfYuxCZ7wmo=;
        b=YmiYp62DdjzjO20x/a3F7QpC3WKBDPf2DjwXjKtm3Fslhy/ZEKWm4a9g9ZHGk/IIbh
         arGYCcezMlcpUibaoGjrWMTKqEx5r7BFSuE3jIDJmgHAupR/Cbk1VCoHuJ3L6VBx7xzD
         M3a0tVpR8NleUWHwl4DcoSgF+pA1YRxkyJgd8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851511; x=1797456311;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1iOkD42AHGZUG4vlBt1YaexkW7wGkecHdfYuxCZ7wmo=;
        b=BV29FMn7wiIlPoSCHmnNt4ihRNgl5abWqEqq2OkXaxHYflUkCFyOaslhPQ/x2PB19C
         TtjA2Ez8UM6up6cztcyj5hSBXss73T3LXU8h7v7zWd/hgrS0spLJQGtaVFquth4XxlfL
         9LM0RGUBcuBTis/m5n2FcGYRppnadSQ01Ms8HFT7u+/W+VN+wqEGrN4C7mJyf7aeXh5G
         ta/iG8fQMwUEteH16idDZ8kHRR2LRaOU2L9NV8AodXvHW75BCQKz30vsb2T9X8G//Jsx
         cKMkilulLEFnaGDqAw2AnJrpfUU8KiO36NgNZbURKnA6toiN7RLFHqQB7peAkgj4vyOE
         CjMA==
X-Forwarded-Encrypted: i=1; AL+hErG4NKzTuCof7blbGqTpZt6wf9FmV/FSdXzLfBzSLCJLJmGWL8TkdsJrXxiIC/a0tKgmdDoZfC2L7/oTT6SdiS4=@lists.linux.dev
X-Gm-Message-State: APuU4Z8OBPoPjs1qtoCV50IAsi8XopdrSBIXdZkDScxRGDGR78rwlJlf
	0PdzPaQ3Xhtw6htIubU/Uz4GxbXjplAxCZdy5MDiG3WRMo/2JG44QdxHWyfOAH+iT9A=
X-Gm-Gg: AZFdTZf3kpdCCJ0uJrulWX0Waq7lwW7W027d4JSHtyZ4tk86CWTqkRziOwdtKrb3QH9
	qeY79blNxh5O4R69X3ALUY4QpzGgqmMtP/igtJBf/nQcEiIoKhT2GvKypmLjZN6yMCeAJCewgIv
	LNjY5BvVZVoX12KQLGPNhaSrLFZLBYpdFuE5A1UkpTSzBpNhMLkeExFVTkRUv8qGNFifKGKU+q7
	2yHYy+Mw69Z7gppkTW1Jm+SeVIJNmnc7jHFyreOCCnPiOJ8tmg3Px7H6UvDQmTQImbN/bH6v1PS
	3Byq0LeZQGfhxvNPBNRJ5RvT4tTQkRic+SryIqjwo6D4Gulw5ne6lSxRExVJxilIPs4tw336Yop
	bcJOl1+bZX0d4gWQefuBmWlsbvMHP2mqRNusDXSYVnNBAyQ9h+3JsemkMzyzpG12v2fv0HLRRxd
	phANaQNqCJ+l7V2+ZKI+Mj0gNk87hXPQ8FwV9SrxB9oDClwmILTspIs2BHp2+MTGK9AsCxQqR0b
	NdnBVLAqic4cYv5HZUzV9TMkUOigVy9aUsSm/po+m/pPcr8mcRCB0LELvmLExpA5USpy1zjXfhb
	+qVjxbqwxUKPMStS1p7yGfRdh/68WsjMY6nuUi325/PSDN3iMqXJK3O5F7uQjIDHhSP3JAP2AcQ
	TcNNqhs0NCAOp6dStjrjQ+5iDoGihcv1mKE748RhG3f5qrAYvOvd088lBmGAMg9q1QSBpy3WV7l
	Dzh8DTerfVl9nOYlA3F/eNQnpsGqUxV3DNgOKrWZEOXWGrCMjq4tafRncC6HcajjZIFX6THQTWV
	4acknqJEq5VtfQRUEQ=
X-Received: by 2002:a05:690c:81:b0:8b3:5eaf:29fa with SMTP id 00721157ae682-8b735b6d011mr24970397b3.55.1796851511308;
        Wed, 09 Dec 2026 13:25:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364ebe11sm15159057b3.3.2026.12.09.13.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:25:10 -0800 (PST)
Date: Wed, 09 Dec 2026 16:25:09 -0500
From: Chris Down <chris@chrisdown.name>
To: Roman Gushchin <roman.gushchin@linux.dev>
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, axboe@kernel.dk,
 urezki@gmail.com, willy@infradead.org, kernel-team@meta.com, tj@kernel.org,
 mkoutny@suse.com
Subject: Re: [PATCH v2] mm: page_alloc: support __GFP_ACCOUNT in the bulk
 allocator
In-Reply-To: <sashiko-outbox-259330@kernel.org>
References: <90c77ebc66d42ed2f9a1a4991409db84bf27f838.1796837105.git.chris@chrisdown.name>
 <sashiko-outbox-259330@kernel.org>
Message-ID: <axnHNdDwZG6W_dFv@chrisdown.name>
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

Hi Roman,

sashiko-bot@kernel.org writes:
>- [High] mm: memcg: use-after-free on borrowed objcg in
>  __memcg_kmem_charge_bulk()
>- [Medium] mm: __memcg_kmem_charge_bulk() bypasses per-CPU stocks for
>  50+ page batches

I wonder if you have some thoughts here on whether it's intended or not to
repeat these from last round? These two are nearly word for word the same
as two findings from the v1 review [0], and I replied to both there in
detail [1].

I don't know whether Sashiko looks at the previous version's thread at all,
but should it? Would it make sense for it to not raise a finding again once
the author has replied saying why they don't think it's valid? Or if it
still thinks it is, it could say briefly that it was pushed back on and why
it still stands? As it is, it's hard for anyone reading the v2 review to
tell what's actually new (including even me as the author!).

(The third one about BULK_ACCOUNT_MAX_PAGES is new, and I'll answer that
separately.)

Thanks!

Chris

[0]: https://lore.kernel.org/r/sashiko-outbox-258040@kernel.org
[1]: https://lore.kernel.org/r/axmPE0p4ztR4jvFP@chrisdown.name
