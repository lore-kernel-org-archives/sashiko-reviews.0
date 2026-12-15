Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357362;
	b=KeNdW3V7z53pRu1yhpO5rxVJKfgNMiU0/MaZOOUYqXf1Hv4WH4LCbc+ovnXeoEWPHeKe
	 fjHcef83WCe7LXwugLTJ7xThCPGqnbc6ii6R3KqopxYIPxG+L01H5EWEoHyQbrbZtvUAh
	 HM+J0kT+HvjPHXonHDwuVLZdkEmTMGLKYTIRMbNaMR+8XMPW7pxeQlXLfTh1ylkX2+NFb
	 UMph4N6/M60d/cOQmhoezHQBq1kXaqvESEYMxQlNW493mnO/kZZllhFIDI8iVgX+j9bof
	 3TD6+nAGWvjVMnOP/ZA2jBYwQ2OI7+fsj4maErVPGt7weUbOoy9xzDFOYu/ALASx55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=OLOFeYTMUkhr9UGvDp86Rs2OB2rzwVE6LXJfuPIgqts=;
	b=Tog7msJ1RqheKbofKuKgcg7J8di32TVd3Uvwhj9L817uq1W81TGCI2I01BgzznZhrddi
	 gXhmHEC5qUTglMV1S9KaLKyz6GGlr57txmorLvNpPr3CYNf6wzF47RGY9fHqTAhQlyK0c
	 +U5Re15M3323mUVL9R0VdKQl1D+/2D2hrU6d5vbf5vp78ltZWL26jg5YiNF6K1URtye+U
	 MMhkn+4eYjQCPkW0jRtfhU6TNT5iQivfKZXPROZTs1aOOMfc3CJ9pswnC7U0C7T/zNgL0
	 LbU51bU9QormtzSG5hVLoSKrhgM0RcC1v8HE0/w//QEuiGNml8pstzc78B0zONgl9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="p/JHREgK";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D581606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 17:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D581606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p/JHREgK
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f048bc09d7so82825ad.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797357361; x=1797962161; darn=lists.linux.dev;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OLOFeYTMUkhr9UGvDp86Rs2OB2rzwVE6LXJfuPIgqts=;
        b=p/JHREgK3Dj91FPKOUfL+Chv8ggPpp1SF+lSgfAlGG7ZiuZuowj5empj071wP5DINF
         pI6ps9iFv19giC9hXb9RW6ySwgYYSVRXYiQF+zb6FUcB9/M806ew3UPVtlf+fBV56nF3
         1g2sC/Ow+zEil5zeeXo/UBkgkBjTwx0yMR3Sm9dcahiSfLXFLCgCHapt6wOe/Fbwi4s9
         IKfTz1fMIIH5zRv/Mt7LfCvgPq4/XsbWqSKYC+HyMC69LaPF0aKXHdhOKIUzhyo86LqY
         GQfPIWlinPCJs8PD8coRWnevBZ0xJytXwhYUl7WKcP2GLa6qSMkfQ5U+rAaEpqJxEbWO
         aPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357361; x=1797962161;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLOFeYTMUkhr9UGvDp86Rs2OB2rzwVE6LXJfuPIgqts=;
        b=QjVpgX6cptTDbM++QifKXA2Lz5R2DlmDl2HrflYpSE0eBphzZGI7jwNc0ouw2EDeS8
         0hk1omeA0IKMF1Z1fer8sPy7UfRB2b7+DeDp8A3MzcOHQ6ENwjHaJd+bGQTk4YmNivK/
         MSzsQmEkp5Fsh6Gi3zpSJflJB29EdXUX3Ue/eWs0szjfbGM+dwdNU5gbc1NFvVSxxhRv
         kZ6cjUti+nHcwd8cJgLunY0PERItrramfvdxSJb7G4m6ZNm78/joHeo1hO7zISDOIXd3
         2/ylVVobTTicSKMBnhyZ+xQuxcDScQy3E3w3hDhQ5QZnai8IMiSZuz1bCA8UfI8NoYiN
         Etjw==
X-Gm-Message-State: AB4q+uGLS4ylgsYrRoipJ6BaeVODKzIUzlItZK+Pg8zx2jx9cXAJtyZY
	3ne74QltoWDxOtlZeX514t/Q8fXSV57Vpwj8wm/kW0S4MxtSMx7wd61NEAdz1LcV+pVfQwI21U0
	i3zBduQFX
X-Gm-Gg: AZFdTZdLeNBS8bRvZy81wg0BGL+UCYfPyubv1kFpwKkLIhwhyR9LwTNTLduuWImbBjh
	yAuQr5UNGnPz6QpUikn54EzmasHsdfswIYEkb4DoLZAGVkyE/cNF9/EsyUBDmJuILRJVt/2yNo0
	WqI7RHbFwxOVFbFppZ8b149Smdo2yCKNMOZ1Fv8TvRebZpngRPSdk85EOUAlPZjjE8zTJhlcZub
	h2Tc3PiM9fK8ZjXw4J6f6pRoON9WCrK+5OZnuNiiTXnnQoLSc6LoC+HOEa7r666+V1LlDQKhkg+
	eOYr9JhgieMMtE9xVBod4qa6u0b30DdIS3snW9Vv3z2L6rP1o3YFfn/4ERjzR6aupRumETCMrs8
	cym+Vtq/+STSy8KlSEgUooUOhHM1zClTU/wQAOdRgqF/CCWhWzCpdDOR15ZI6ioHJaOYghe0yqv
	wPTEyPRICT/Gps8YHdRHqRXgi3YXwMJwLNZBp/ll2P0jjlmj2bR17VMMtGSrN7QFAII4xSciU+3
	/yE9V3vf1syDit2ZRurbe5OWqqYq+6Mx7OyT++57CaneOWkaTPPtNzAYxjB8AvFgn7VUJvwiMbv
	gh/h/lgwNw78o/taKC+lob9zPZx/3x1xN8hXHNr1KCKrNlyiAz5JASySnxgkUaEdlK7iHKvrZ/U
	vIWnsLDVspklfLWLL2zfCdBcYU9/cZR+ov3Q2kPkAA5wC9DN2umSTH7yS0Mdk8hwdh46w5ROArk
	xz8IEG7u+4TmrETYYBu3GSyaavvyw6s3dOASz3fhk8TV0GGEfMgh6riTefaiMi6/7pWtk=
X-Received: by 2002:a17:903:11cd:b0:2ef:ff51:d7de with SMTP id d9443c01a7336-2f51ec693c6mr319095ad.10.1797357360747;
        Tue, 15 Dec 2026 09:56:00 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:689b:aba7:7cd3:97e9] ([2a00:79e0:2eb4:9:689b:aba7:7cd3:97e9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm2711099b3a.15.2026.12.15.09.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:56:00 -0800 (PST)
Date: Tue, 15 Dec 2026 09:55:59 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: sashiko-reviews@lists.linux.dev
cc: Andrew Morton <akpm@linux-foundation.org>, 
    "David Hildenbrand (Arm)" <david@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org
Subject: Re: [patch v3] mm: page_alloc_bench: add synthetic benchmark for
 the page allocator
In-Reply-To: <sashiko-outbox-266058@kernel.org>
Message-ID: <24fd9239-5c80-ba12-e715-f96a01eb6dde@google.com>
References: <f0b77945-c1d9-cdce-3c7b-0940a7432111@google.com> <sashiko-outbox-266058@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 12 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] mm: page_alloc_bench forced on under KUNIT_ALL_TESTS without
>   KUNIT_CASE_SLOW
> - [Low] mm: TOCTOU race on num_online_cpus() in
>   page_alloc_test_remote_free()
> - [Low] mm: cacheline false sharing in page_alloc_thread and
>   page_alloc_ctx
> - [Low] mm: contiguous kcalloc() for ctx.threads in
>   page_alloc_run_concurrent()
> --

This is all good feedback, will address in v4.
