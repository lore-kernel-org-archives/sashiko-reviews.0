Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657886;
	b=yZ6JeXPPmqkWDCpd+krSTf1urCl2QGBwn/lJRCuN4z1Ky8OyMO/82boKEEiwPI/WXtJk
	 7Xr5r40mJ048pfdIV7QsrOzkepWQoxb3CTG3KWb+LnZkJBbWvbOjzS8ymU8aWOLCfjLwt
	 h9cTdPF+5JPLFYtt33Yq2i87ZKgFigjMME+4DQPdW4t/NA1Kt5VpyskXP56gQtp1BHZ6l
	 v+U19WJWZYLuLZL5FLG4alreP9/TopaznyM03iEGDYPTmAwu7OKqskb/9+FP3pRkvsXRB
	 FaYAbcD0DvDyZyA2JzrfU8bq3XQeKQOB5LrRHVA2L298lBgurNAQjQuUluLG87PqJow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=gcLlzGRx2O1Zn86q6rvw+jFBlsPRv0JNoEWtaxADa5c=;
	b=G/TriwZmIYiry12NypI4zYloR4ZlciYwAmws9frDCi53fG6Oeujfi0Qk+EpQ2susdWY8
	 nxmQsDH3dCHKusLE8LqP0LxAefEM4L0vmPa7irpJG5saLrtRFYfTuY2xUxvi18OfCMHfP
	 qaNBlMyixL53t6xPPGRtVf7atn+6OPMYZfP5N9KiWeJa4v6Doq4gccNt1iuRIqrNcheY0
	 N517n1uJs1ltPecoRAogmX6aAyLvXPiHcQ6QhkLUh3T4XbAzdc5j+afEyEUfbodKgVmM9
	 qzuETY8o8JfpF7mQsQO0Rclb4rq/6UbnaZ8bj7kMMlI9X4VXwN5d7xbOVDBWTKEzrUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="dmF/9Vbb";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D111606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 19:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D111606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmF/9Vbb
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f761231c6cso382765ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798657885; x=1799262685; darn=lists.linux.dev;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gcLlzGRx2O1Zn86q6rvw+jFBlsPRv0JNoEWtaxADa5c=;
        b=dmF/9Vbbz+RPjlnO0f64C9Q9QI8r4fvskTldGVRyzh7NHRwprws0Jy3zoUBqflfYMV
         PxwmHZVaYb7N3nDegQXztqfeCiqdyF38DrPwLxjZPEwfSfikzHCuApwDmqctQa5CnvpY
         fOBJYEzq11cyavDYl1yCkJzHQQMql2hQQc2WpN2jYDGmr+YLjkLiBdsQG9vfvjU9GjFn
         GnvdQZ2/R3wXNJwUAAGl7xf1J6m2+z8aU8FA5lnRmAUL5YXgivxh2RjSB/6oS/BWMgjs
         ukRoINvpCrtRu1OCw4klO0mUTLV/Dy9tD3gYUV9Q57xMnIPNU1b9t40RcwHJQ6urpMdh
         8EvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657885; x=1799262685;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcLlzGRx2O1Zn86q6rvw+jFBlsPRv0JNoEWtaxADa5c=;
        b=OhGvYaODn14cJo3oQHr8QIlzUX6S3uEPdmWySqaDhmkQey7BXkw3Cbf2s8i4w9014M
         Gc2WpGa9tv0lbknQ8vjF/xRwzZ9Pxg/08hHUfKlMcKv70+x6+3LYB/ZNr3tRgoogvdNL
         T9J6Rgkd7Byv8v10qk0KyufVh7brq3W4Rfswc8WqZs11Xorgm0sPd+/i80u69WaJZHBq
         Awqit3+jMykTlL7Djg6RoGxo7cNjS/NPIILKK5Aw3fZGvXIBsq18U+SXWcyJcDobKQ63
         FCkSEzUt1bEcYapQAXDFHGWPvSvkW3dNPnJ5DTf9RWwLloiiHCRM5eOHqvCyVptAx6BR
         HesA==
X-Gm-Message-State: AB4q+uET/Pdg13lfWkaxSAkaDG8wsaLdtsTdGH2GslSnRhhUJWXa/Jkn
	EfvdQaPzKl8tYXx1kscRotw9USqAFphN+bYTexTCAx9aZyxnFGhhmYc0cPUyqgh8lftQJOqhd2r
	E6/KUJnxm
X-Gm-Gg: AZFdTZetunYDmW1kn3r5f/ee0i1YkdKnx6j8UCl7pvpAelKkRKEV3rMo9c7UjsToj5b
	S8QeQ6lRkLTEpid/ALIUpxOEiWfs6Cu5YEP7J86Rs3gAiFrj2HlmvIxDVXxs4gtOeOvlwC+cZzd
	GLc4dUQVxscrrWLmv3Tf64dXwHNR/pyN1GPBfUVJ+LAe98Ja7tNHBMK1wGc+PgSerYAYTAKHRgD
	Y6WF+2LvhpVNKH3/D8FTEbsKTaN2JKhhPJ0wvkZI5hh7qAVh07Lh0j+bUdik4PEn63hn2hxUKQO
	gGkRtuafg+Hxl9rjtXuTeE8PAoKr+JKxmpJ2lcOig+D7jY/I5Wv+vCBGH5Cbs3Kz05+iRPaXooV
	63mD4TTPl6hhiJdgXj6s2WhvZieQ3vtd9YZ75XO8ztEuAA3ifxM39BlUSZAMqZiTBlXFHZSM9fi
	EHJ5dQe71u2z9o4rtExQz40XQHYvUfks4R8mK+LtWM0y9vgUQoyypIoma9KtawsweBs2ViJeMy5
	GrMlRYkG4gEM4tN97jPgDOjQ4rUai2G621obinIFWzXiYMdkRXkvwXsPdh7/zGtazuZc+nJzlKD
	aVF0BsvPdAVbvFnVNmrouw1hiBhPgkkPJe+fnvKsifgw4ZXbi390jao735fLPI88iRVuGo3BafW
	LNB179Gt1czXhOokQSuVg8mmcQmIxiVQuD9WeNyGmCa1cO7z+/8OEFzWaBzzzZxkO0mfgOOkSX6
	pO51zcffAZdw+xfp4OO5CNphlW6qHfD1jveFSkeGweCVqrojGLxLHDqsmd3CdU0naVJHo=
X-Received: by 2002:a17:903:b06:b0:2f5:36a1:5c32 with SMTP id d9443c01a7336-2f767e4212dmr22308565ad.5.1798657884971;
        Wed, 30 Dec 2026 11:11:24 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:eccc:76b3:90b5:cbea] ([2a00:79e0:2eb4:9:eccc:76b3:90b5:cbea])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm200901265ad.34.2026.12.30.11.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:11:24 -0800 (PST)
Date: Wed, 30 Dec 2026 11:11:23 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: sashiko-reviews@lists.linux.dev
cc: Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
    Christoph Lameter <christoph.lameter@sifive.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org
Subject: Re: [patch v5 1/2] mm: page_alloc_bench: add synthetic benchmark
 for the page allocator
In-Reply-To: <sashiko-outbox-292333@kernel.org>
Message-ID: <26a192be-9a88-5af1-bc9d-7ffc64bdc0ff@google.com>
References: <20261229060111.4114083-1-rientjes@google.com> <20261229060111.4114083-2-rientjes@google.com> <sashiko-outbox-292333@kernel.org>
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

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: missing phase-2 barrier in page_alloc_run_concurrent()
>   overlaps teardown

This isn't absolutely required, but is easy enough to include so will 
update in a v6 to be posted shortly.  Thanks!
