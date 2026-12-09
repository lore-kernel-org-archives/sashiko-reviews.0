Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814325;
	b=FF/ZYtYxple+0A3tq4JusFl6RCbIXuODeJFiukL8BNJGYt46oyXLJeohzkR6ETLgC7dy
	 aozcuwojWDBFQKaCeg+bDnpl/KqKAqn/dGGzs54Nmif9uZcBxRXknuYSipY+s9EnP8fap
	 OwONNl5TThHegdWIO1lfwfeFmWgEcqr5u6fHJUapy2ge1g1f//3MOhl+3ZX3ePmx4J/Cf
	 dBQNCcIcNNnhELmTOB97s+JDXhJs7ZNx3kM+FHeo3tuN6+vyHTggQBvgnk7xBtgvN3Mtu
	 bvPQeLarLwySZl8m0Pjcx2g0Ak3xmb0U+IJxO9jr1p4kFyISenP5/vI+Tx1xaHtCRzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=6+gM4tSGND7maQcU83J2PJN0tLN65ma+VkTGu8LABwA=;
	b=EfdW0BF3xQ1rM9OIGlsA1TgjPluraMkm7qj1c/uk3L0fMXMX5MyQnfhWtEERgDIQWz8j
	 SYParWx2CXE/S6nu6MYQrtmv/ydx8UG3FbW/Y0k/5ZfIepahP8gx/rFsow/LsTvQAacGm
	 adTqNr9nFbXm0gBlmE4O+wBOX4nCGekZL6h2ie2cJ2BleYA9ThLpA9A9jc6Yl+71E4QnF
	 bXJfLpmiIaxpWUypCwJFWorud+9+cahDkrHfZOcMu8O1pwUEQ1khd5fZrbSsJ9IlBUaiz
	 Me8/dprLWdw7ZYAnR0pv3+VuzQvDbo2I1ma1DwVeb7BURumT8mx3ZOQJ/hzvAtXvMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSeS9LV3;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616DE606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 616DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSeS9LV3
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8633b750a12so423193a34.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 03:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814324; x=1797419124; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+gM4tSGND7maQcU83J2PJN0tLN65ma+VkTGu8LABwA=;
        b=HSeS9LV3mfdbJv+WraM2xg7Ttrl/Wi58jZfDYeNvArI5u1lBGgxtcukrgd1LFbwdeY
         EhWcQerHwAJbCgqdJS9Motrga4zEOdekrtjnyhRmm5t9sS909lEtN1mRly5ou7utCN5B
         9BPqQIxCK1+iFN0nu66CM0GitR4f+OwZtJBMqs+G4IxxzlLSQL8KckRzBNi8adF8rX7I
         qbiBIaTGN8044pCGdhJRq6UgnIpT0fTcKXYE73LY2BW8Qyn4EYoDy4hBXWp2eyGLO7I+
         vwBxMXqOGn4lic+RTEnooSBFit0zSQnf7a4ifdWw8wz95xtI3VGM264PjQjC8pM5caQl
         Qjhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814324; x=1797419124;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6+gM4tSGND7maQcU83J2PJN0tLN65ma+VkTGu8LABwA=;
        b=HLnwW5CmsSWivtg/U/ERNG8DukVpRsrhzurTWHLnhwMsVaTuLD4R8O/Jjwq/nKTILP
         eRNoUoralWtLxQFwB49nlJ8sd8ZjXF14qns5CNQPDj8Egyj98q2lfDtkeh6HiudJGBka
         UR1ty1DFKMZGakzc3cYnxJwc0Ip5lRFNafGV2Oy0/5KBRb4Y8ehKrsUfiEQ/4nyws3Jr
         J8gNWohWLo7G9HDFvy6dh5F+F+imiZYt8NKhgDZl5Juqw1G4FzBs3R4fobqPiLz8usg8
         q7pDCmAguU+4inaURvqE9IxpLbD6I6mSHFyIw2oKt2hbNjEWFUlNvQJ84mpXvgNH5KRR
         AJbA==
X-Gm-Message-State: AB4q+uH1wGvhG+u4hLKj2f1/+I/QDAhHW1Ul8H7FV8II88aDyDh2V8l6
	4PPS8a59tI+9JZNitqH/qUxrZDgCDVHv0XxFkewI3Mh7/UHpc3CzIV4N2KBlJU6w
X-Gm-Gg: AZFdTZcSqBx8F9eVd5NC2bTuOcX3jMSGT09S2mapLhV6Y+ZJfq6s7KkOeKF+kZlBsxH
	L/qXpfPmTG1Gnp1rVckuIqXkTMnafodVaOP6qp8bHytpPAhZiwp7XRm99GI8xWNrfa4ECZCy4H8
	ldO8QcM/y4rge0oT3UZr4Z7FnWfSMaV4M6iEM2CkX8tWJllTVRShuZa2aO+ogksPaFcQXAauFwB
	8VJ/CZtGapGId8PDNqG8S5s1pdlevGcwPe1wQkV6y5KymJS7Abfe0Hg+QWaJFdMVtF48EUEc7cz
	CedGpyLkpWpawOs/acuwLVRtbPKLhBWEuzj1MWOKHc/j5n0Jb/s9qdRrwAWZW74YkNfnUWV6dWi
	8GXcsCEi61nSHa+zhheQ1eQx8CodhdfkJ6NxakDrh5GYDphsnMaeWWfkc+0p6oc8iGv1vHTP2Vm
	9yZQN6EJ+mRTpCasGYhXZV3/WLpFBS8H97bh1DDr3UnRsXGZYXmwnWtAnt82Zi4Bfgc8OR9Z+Oi
	5NIhWSeBnx8hkKW/ZFpQZNgF9WmEAzSceIVSQIb+Y2fKSEtejcDZ3gtyXv5wW2PqDYGp5cxUmOf
	UWSj96mip0zLU5Soux4+Styj92979+t3PBum9Q9TdwK9XPJ50tO/6Q6cIQ==
X-Received: by 2002:a05:6830:25c6:b0:862:9e84:85e7 with SMTP id 46e09a7af769-8643c4e8f4cmr1556134a34.17.1796814324250;
        Wed, 09 Dec 2026 03:05:24 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm2061170a34.25.2026.12.09.03.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:05:23 -0800 (PST)
Date: Wed, 9 Dec 2026 03:05:22 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 2/7] mm/page_counter: introduce per-CPU stock
Message-ID: <20261209110439.3155944-7-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-3-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256726@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-256726@kernel.org>

On Tue, Dec 08, 2026 at 02:20:05PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/page_counter: missing kernel-doc locking/lifetime contracts
>   on stock APIs
> --
> 
> commit 6277a475ca37aa0c4aa34f7a5b1c5a4ba25f5de5
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/page_counter: introduce per-CPU stock
> 
> This commit introduces a seven-slot per-CPU charge stock structure in the
> page_counter layer along with drain, refill, and flush-check helpers
> copied from memcg, without wiring them up yet.
> 
> > diff --git a/mm/page_counter.c b/mm/page_counter.c
> > index 5293460831f80..70d76689e3212 100644
> > --- a/mm/page_counter.c
> > +++ b/mm/page_counter.c
> 
> [ ... ]
> 
> > @@ -192,6 +219,121 @@ bool page_counter_try_charge(struct page_counter *counter,
> >  	return false;
> >  }
> >  
> > +void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock)
> > +{
> > +	int i;
> > +
> > +	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++)
> > +		page_counter_drain_stock(stock, i);
> > +}
> > +
> > +bool page_counter_stock_flush_required(struct page_counter_stock_pcp *stock,
> > +				       struct cgroup_subsys_state *root_css)
> > +{
> > +	struct cgroup_subsys_state *css;
> > +	struct page_counter *counter;
> > +	bool flush = false;
> > +	int i;
> > +
> > +	rcu_read_lock();
> > +	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
> > +		counter = READ_ONCE(stock->cached[i]);
> > +		if (!counter)
> > +			continue;
> > +		css = READ_ONCE(counter->stock_css);
> > +
> > +		if (READ_ONCE(stock->nr_pages[i]) &&
> > +		    cgroup_is_descendant(css->cgroup, root_css->cgroup)) {
> > +			flush = true;
> > +			break;
> > +		}
> > +	}
> > +	rcu_read_unlock();
> > +	return flush;
> > +}
> > +
> > +/**
> > + * page_counter_refill_stock - return pages to a counter's stock
> > + * @counter: counter to return pages to
> > + * @nr_pages: number of pages to return
> > + *
> > + * If the stock cannot accept the pages, uncharge them from the hierarchy.
> > + */
> > +void page_counter_refill_stock(struct page_counter *counter,
> > +			       unsigned long nr_pages)
> 
> [Severity: Low]
> Should these new public stock helpers and the stock/stock_css fields in
> struct page_counter document their locking and lifetime contracts in
> kernel-doc, matching the rest of mm/page_counter.c?

Yeah, that sounds reasonable. I guess before they were internal to memcg
but now they're exposed via the page_counter fields, so I'll document
them in v10. Thanks, Sashiko!

> page_counter_drain_stock_fully() mutates stock->cached[] and
> stock->nr_pages[] without locking, so callers must hold
> local_lock(&stock->base->lock) on the local CPU or guarantee exclusive
> access (for example, from a CPU-dead hotplug callback).
> 
> page_counter_stock_flush_required() scans a potentially remote CPU's stock
> under rcu_read_lock(), which relies on cached page_counter objects and
> their stock_css remaining RCU-safe to dereference after css_put().
> 
> Finally, whenever counter->stock is non-NULL, counter->stock_css must be
> non-NULL, caller-pinned across page_counter_refill_stock(), and RCU-freed
> with the counter.  Documenting these contracts helps prevent stock data
> races or CSS use-after-free bugs in future controllers using these APIs.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207141943.3506310-1-joshua.hahnjy@gmail.com?part=2
> 
