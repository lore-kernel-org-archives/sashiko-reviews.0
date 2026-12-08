Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699677;
	b=X3SY1qlv4AUCQnGP3jLvteat8UWRZXGV4pyiODG1iSROxnraCyDAqyCteGwexwjpvglZ
	 opJEXphWtyDad9/rIA2ZxxRoDlfOE2J59p3z08x297qCi3uzQfDrHVpz/b0IoT7DbLg+8
	 EQnwXlUcWeXHlC1jmGsthEbLZdoVljub+1oXPqtpTzgMY60XvdPNRYbSGJOIV02/d3QRc
	 3e49qewlQIo2Cwkq3jF2GH2AJhgjRKaO+ivHn1dSSSxyjRaDN9f/AfsfR9lno+325Fm56
	 k3+dejIJsC+pj5NPiGrO2qjk4bG350SP8pEMr3Q/jzSWMflX2t3ZMd2ZX+6P/cTLKOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=AdBQ3g4wkY+5oAXRUJLt4J8E4etFQsCL+6nOypE/nSw=;
	b=vOiWUxO6c+DEmWnqAJCICmVM8UiEsm8uVft16tGRi8pwCwIfvsLGHPd0GdsLT2GDL6Ha
	 1P4zwInKJcr13H60EvjJLnbRyY0iwDoruE+zvfblqJvOWMn0fIVw3qivQOYODheqVWGWe
	 TBV2s5w8uXvoo6E5i4vmugHs15rNoutdw3KMpnYZe8ZeuOUQDSHAGnKd6wjblaKbZUuuL
	 QHnoelSIqeCQmNPy/zS56foTeIp6aMk6mMiB1jDP49srTGGBEUF0zc+E3IqAjIWfY/9Dh
	 VM6HLXKOM3kc9/zvTmT7QumnOit3udfarH2CK3akL9wcCtgb/TzjhAz4lpzfCGlJ3hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QSJCePz3;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E597606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 03:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E597606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QSJCePz3
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2503370f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 19:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796699675; x=1797304475; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AdBQ3g4wkY+5oAXRUJLt4J8E4etFQsCL+6nOypE/nSw=;
        b=QSJCePz3YQXkk6wxPzWgJut+xNh3aA0m/xZ8M9HZPTS2Zz97afbRw/P0tz5rfdanFi
         Zicd+s/UV/fMUly5tf0FmqSZcxBjPXzDGpyaCjZ9TMXO+2bAS3cq/Eo0OFrzzdQPaZkb
         pf7qrBIRdcZAp5iJRfNnAi3hvNtW/gb8n6NzQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699675; x=1797304475;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdBQ3g4wkY+5oAXRUJLt4J8E4etFQsCL+6nOypE/nSw=;
        b=H0Xx57hvxHEf4f31mYUSPFpLA24B7Iy/8aNNsiQpp34O1Ayq22l9jxkZv3vzTdaHIb
         tvr2/fty7qMO91A8GlVwOQBXUv5BdS6pFRGU/KR+diGwKP3+tNOUw+8VHCkQOeJbtE0b
         VkaN4dt7mTearOOHIw1r1KlAH5rCkShE11pSW3aK/ZEjYgsr+Y3HVuKxuSazNgRJsIZ1
         jPJS9dzBRiL13lePiEALY60gZ+XzpR7lGFjYtl/JM6FWFLqDIuT4RFLove9UXamUzAnR
         mNsd90IEOD+xsFLqe+s3iiA3ssnNNYGZHInngiuNw8vLrsDMcOv+WWC4KyU6t+6zgXlM
         nFVA==
X-Gm-Message-State: AB4q+uHUzEhEmWeYB63iEGgP//SAa9YmYQqXsgwlNaN8PDWh9y6EfkGl
	MK2ERPgRv96Zs/C5nB/MxK9Z/paLwenn+9SATTu3vleyCpQs4NlJMUdEo8fmkfYG1/Wl9NoYt4i
	xq5l3+3xEODC1sEA=
X-Gm-Gg: AZFdTZfaWdc1kI/uIdAfpjEwhqB50lfhUT1ldFrzXuzjIHXRyf+ixhAPSAMNos9x0YG
	B/soKpoirQuwpDNohN8Dlfo9wlMGnJBAoIQ+O/dS7P8m1O3UF936GsoRKIalgz5Q7dR1+RXJw2X
	Yx8I+e76J8YKFXSmFe1Hm0UqoaghuyLNbrr32cPp9FWSNjKANC3gXa98WtNIWvKPNET7r7AHq+X
	Crx2Bg5hXsVzNmHna/wqK/6OkDaHRu3DwQbGqvFR10MBBaWSifP/8S/EVviXX7IPgV9v3R/YxPV
	RYXKeQWmZjWg9Y+NaI0j1xG3NxO20TwNUekbJS7lrM3ufxNMDTqNIHHGsvkHYNmjYl+QTdX7+mU
	QuRrP3/yXObRzZ0HM48uTldCAzdpupuCEXDqTT6l3TvXmcx/jcg4b7LAG0UzjlLLUig5jzmGXEd
	8HH5CDNS5ffmz6gfMMgnF8GTsqIDWGGNuG2wizpZjOB6OBNe5LR4DEbOPX6LnFoXE3S3JW34W/z
	c557gf8x093Ra6zs2h5kga0ijrmVKxTG4gtWnCVoxfsKPCoqczD6Q/vOEnQLgcBL/ItQaoqYwKF
	GKRFSNWQwRB4no/7+wTmjWd6tLx/jTkUX/aqEzwhEmpZrU3o82huafm2ml4BMZdvEkeQh64MZhR
	jlgL8MhV1QKwoL4PQV6G3DW8HnIBPUfpm+MYKkAj6RLm/h/A85GQSAhtMyJ2+XZmzxkSmUXamyn
	/74FXf2BC4t5NeCobGvit11zOv58UPL0zFQit5HJRz80zYtzNsxo36I/RUd0XI
X-Received: by 2002:a05:6000:2003:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4d1e9b20846mr24371442f8f.15.1796699674872;
        Mon, 07 Dec 2026 19:14:34 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm27679015f8f.49.2026.12.07.19.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:14:34 -0800 (PST)
Date: Mon, 07 Dec 2026 19:14:28 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org, Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>,
	Tarun Sahu <tarunsahu@google.com>, Samiullah Khawaja <skhawaja@google.com>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
In-Reply-To: <sashiko-outbox-255195@kernel.org>
References: <cover.1796592593.git.chris@chrisdown.name>
	<34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
	<sashiko-outbox-255195@kernel.org>
Message-ID: <axd2FNBrnj0e2zS3@chrisdown.name>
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

sashiko-bot@kernel.org writes:
>For hugetlb_cma, cma_alloc_mem() searches bottom-up from SZ_4G with size
>covering the whole per-node CMA area (tens to hundreds of GiB) and align
>as small as 32 MiB on arm64 4K without PUD section support, which can
>result in over ten thousand full memblock rescans per node at boot.

Unless I'm misunderstanding, that doesn't sound right. arm64 with 4K pages
always has PUD sections, and on both architectures that support KHO the
gigantic page size that hugetlb_cma aligns to is at least 1 GiB. So it's
about one retry per GiB of the area and the bootmem it overlaps, which I
don't think is worth changing kho_bootmem_overlap() to return the area it
found. Or what am I missing?

>Also, both the comment above and the commit message state that retries
>scale with the overlap or bootmem size divided by align, whereas they
>actually scale with (size + bootmem_size) / align.

This one is right though.
