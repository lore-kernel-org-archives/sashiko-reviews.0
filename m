Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005429;
	b=oo/egCCScooNTyZzTCP4ORaxM3u2/ibBUjuwBKaCyPGbS3FONHlxFFZoa/67wjIUmovM
	 IZi7yTUJWllefUjAX8GPJiKcU7u5du3ADgR3zSx2ItMmOMyNQv67IaR3CgD5IZIO8AA7o
	 ILEwi8QbE1hZ5Jwg6/OSA//BWJK/fT8pBiXGEgRXR3y2dkGw5pI4aFijrfCZ8fq+weyJH
	 WqKQGt4VOSjsKJWpVHekSVOfMN6+fm8xqfEbOi/jUX/21jPBaktMq7K8ruCYRpd8KdRpd
	 /PJS/1h7zo72ULdlJjsj0haOvbLqf8pJnRLQL9uI9D5h2EQQjAKXwz1g17SzeBiREyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gPqLNALt66L1y0SDBmiUUoUPhNaKpejapSSyZpqN+cE=;
	b=TJJzNYE9G3UvYntiofoEjz3yI07g+1TQR3Wk9CRd0YAjbibV1QHKLXl2HpkmaYauRVtJ
	 5UpWuBxnYkKZNuXFBU3rLivuiXrb1SHwprlrXwIEIcJavSPPkGxLKHq2uqqad6hsJPHmI
	 OHaZby8Y69tZ4QhIvC7afNyn5G/7uhTh2ttgsfKf0jA8Da1X+d4+HXhB8QZkDTCPTh6aF
	 uWCA4WumQVwbwpL+zE7jz/u9yIV2Zw0cTx754JR1ajcwj5rwKqugxUud58+zSl6e7+NgS
	 b5DqbIuZlEJjOeWWOUTYnC9QWW9857UvnhtMVwSv6yvn7adGrbsVOh7jrDLkvro4tng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y40/L0AL";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57622606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 16:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57622606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y40/L0AL
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8629ef8613aso511288a34.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005428; x=1797610228; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gPqLNALt66L1y0SDBmiUUoUPhNaKpejapSSyZpqN+cE=;
        b=Y40/L0ALgg+7DVY9qCfq9EVrzHwzO49/TjH0RS0A5k84tl/oBb1Kn0WZtw8zxWWNQQ
         8ILsiTyPG0rzhd7dLpwxpT99XUam2xrSNm8ZT0hKSegwP+b6GDbwjY/mWjUBInPSN1Jf
         aoMC3KCTjjyw/Ubc/fYPH88szc2nN5WCY5UcQOZopgcZH4ikLi+3p+Be8N/I3mjbL7pD
         OsZ5+R3HKfSQXsnxGmRMwE4fSooCUjXGNvspnRJk7GkZZbRpFVI8vneo7H4UcMY7kxpc
         KThEHthXOYBgEIpt8zPI/BAIq0IGuj4Omup95E4jYKAxQjNYH38odhp0SriJ/ACgPLnG
         igEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005428; x=1797610228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gPqLNALt66L1y0SDBmiUUoUPhNaKpejapSSyZpqN+cE=;
        b=C9nMNZkH9hJlW3VAsPEhLTB909i+zD2lCZeRlSFGqgO0aM3Sb0GVMtgEhNHEz7NlmK
         Mhp2sJ9amLP3DuowCfQ0Ihk5ogmCjona6PBF+I0g0yZWJlR8OQbIsUxlIcbaJw13ww+b
         QEJXdeNPHFqEHWnaw1dkfDtpG4PzrCrrx2Qh9w9C2nU2PqzZPRuilAEUcO1HO7TW+bkj
         AchWLxD9Kfi9fX1ufHcjcU27jkB8xX0ujY2xGPiqu40xhBHys3IhyVetCpkJQgQxrh04
         FGmRk9xQqWU22meMrHtlAxe9x+ycgG7YYpQuII1Is3G+oIfqTMgozUe96PYsVLOmXiuQ
         M7IQ==
X-Gm-Message-State: APuU4Z/ub4ZgcVCOJC+WWXsXo51K2zdX435NOTkCUz58TTz5riCgu96z
	Rpn6GWckyussf+g6lA4usRLjOT9jfiYgmBZJHgl5KlcYV3dQSO5t+Tb//7p2+fQC
X-Gm-Gg: AZFdTZdrkiK05K8IhylKq5eDZN4SjzG20GP359SNXQ6+aJMcv2TO5fumqSRnYBKIEwz
	K1XUmZfnQb9R7D6OMj3KWjD/k1ucasV+YjNl+QRFbkrL3DeG+1kMwpQPjdyKdPMsaCfQlAMwKgH
	rPder/OLxQD35k84f8OJ2Mfq3466ccvKWZ3XQGArxXPoK+sZn/ibxL+AkQ2lwofFW5DeKVKbxjT
	W+NzSr1GQ/nteOoF9bhA1rZej6fcXTXOiJqr0kq0zblO3Zs9kWbdgYQYudNYPewrWTUuRAMbpFr
	RrT+6OAyHxkgUuG2Dv4xvsNm0+rj3achbNr2GjnvaYb5NUINveskUnBgZ3ckpj6f7SQQrkQ9Giu
	P7SWqMUhOpZ8NAdEoIzD4crrgn+hqKFI9Jo7K9VIBQJeqfD8mp4bBCtz3WS1Fp8HS6ERCBGl1dt
	2zvltqsjOjfqOUXM+orFjGlqhMFxrfHoVBdyKUB56JGT4mBBhqclZ9FEGsWAgR+w0DHrZGeWNr5
	K02r840PrW8PFs++baFLfUYwoRRi29tlSINB1BCQKIAwR2KvKqW2RiGx8JV60RqfcIfoW2EqCyX
	d6QHzrOL/woww7Ji5rcpJyaGRNj+cp+lwn39J7bzB4gYZdKu5Tv2NOHTRss=
X-Received: by 2002:a05:6830:4486:b0:822:95ff:43f3 with SMTP id 46e09a7af769-8645bff1ac3mr2948166a34.24.1797005428149;
        Fri, 11 Dec 2026 08:10:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:8::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d9959esm1952378a34.23.2026.12.11.08.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:10:27 -0800 (PST)
Date: Fri, 11 Dec 2026 08:10:27 -0800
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
Subject: Re: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to
 leaf cgroups on v2
Message-ID: <20261211160749.3155944-21-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256731@kernel.org>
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
In-Reply-To: <sashiko-outbox-256731@kernel.org>

On Tue, Dec 08, 2026 at 02:20:07PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] mm/memcontrol: unconditional xchg() dirties read-mostly
>   page_counter line
> - [Medium] mm: mem_cgroup_disable_stock() scans CPUs and drains stock
>   filled in alloc
> - [Low] mm/memcontrol: mem_cgroup_css_offline() inspects internal
>   css.online_cnt
> --
> 
> commit 863fa94553f6ebebea9015c313b75c575fb4770e
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/memcontrol: restrict memory stock to leaf cgroups on v2
> 
> This commit disables memory page_counter stock on cgroup v2 parents when
> a child cgroup is onlined, scheduling per-CPU stock drains for the parent,
> and re-enables stock when the parent's last child is offlined.
> 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index a9f32e31369d5..ac7f67b535446 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -2229,6 +2229,22 @@ static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
> >  		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
> >  }
> >  
> > +static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
> > +{
> > +	struct page_counter_stock_pcp __percpu *stock;
> > +	int cpu, curcpu;
> > +
> > +	stock = xchg(&memcg->memory.stock, NULL);
> > +	if (!stock)
> > +		return;
> 
> [Severity: Medium]
> Does this unconditional xchg() dirty the read-mostly cacheline of
> struct page_counter even when stock is already NULL?

Yeah, that's true. I'll change this in the next version.

> > +	migrate_disable();
> > +	curcpu = smp_processor_id();
> > +	for_each_online_cpu(cpu)
> > +		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
> > +	migrate_enable();
> > +}
> 
> [ ... ]
> 
> > @@ -4341,6 +4357,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
> >  	 */
> >  	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_objcg, GFP_KERNEL);
> >  
> > +	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
> > +		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));
> 
> [Severity: Medium]
> Is disabling parent's stock here in mem_cgroup_css_online() too late,
> causing a self-inflicted local drain and an all-CPU scan under
> cgroup_mutex?

I did think a bit about where to do the actual disabling, and ultimately
ended up here. css_create() can still fail after css_alloc and the error
path frees the css from a workqueue, so it's not really plausible to
later re-enable the stock safely. I think on the other hand the cost
here is rather small, so I'd prefer to keep it this way.

> > @@ -4393,6 +4412,20 @@ static void mem_cgroup_css_offline(struct cgroup_subsys_state *css)
> >  	drain_all_stock(memcg);
> >  
> >  	mem_cgroup_private_id_kill(memcg);
> > +
> > +	if (cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
> > +		struct mem_cgroup *parent = parent_mem_cgroup(memcg);
> > +
> > +		/*
> > +		 * The parent's online_cnt counts itself and its children.
> > +		 * Once the current css is offlined, a parent with an online_cnt
> > +		 * of 2 will become a leaf again.
> > +		 */
> > +		if (parent && !css_is_dying(&parent->css) &&
> > +		    atomic_read(&parent->css.online_cnt) == 2 &&
> > +		    !mem_cgroup_is_root(parent))
> > +			WRITE_ONCE(parent->memory.stock, &memory_stock);
> > +	}
> >  }
> 
> [Severity: Low]
> Should mem_cgroup_css_offline() reach into cgroup core's private
> parent->css.online_cnt field and compare against the magic constant 2?

OK, the next version will check cgrp->nr_descendants and subtree_ss_mask
under cgroup_mutex instead. I think it's a bit overkill to add a counter
to mem_cgroup just so we can track this.
