Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734719;
	b=OYiqKIu62UPcn41QMJ6cEs97kP9qyRN+oOy8FFCTuxY5nQ8n+uUdrF9AesoHEmufKrLy
	 YBxjYbVDhcpyljMI0Aks/9ALQrm2mztBEtDOOZ+kkamdAWDAXB6veCek4GR0r1w0Wu9Un
	 MP+vHHAN5wCdBanC7rfrN/5HjsSz4PzQXlvHpXvYufHY2tGENhxx6U2QKkImAceaLLAaW
	 l5OZ7theK4J5mCXjTMM0mZQjgoNq1BM463LBg4ocXM3FYDykdzTS8yiWABrzYuUmo9c3O
	 r/SW6wMYYvshGFG5yEJ6M5U0aRS8CFWJ44TUWPqyQTw5+dTkmAIOQYqJWSAG8So2RIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=p0ZbIbJ1FnojOqB4zGiSDIBA2E67vIoqW+AB1T9fACs=;
	b=JWhcNKupWAXnYLKgwWSdtlmGxGEmEODkNipYBQNgopyn5yVJE+5Qj2r1FoTUSkwr+dXV
	 LCIq0sgXLa1IHEsewMONpX/VFYXV/cfy/qI6mvsOlJD9pQz4D0nQNpzIMon1tvYfr2+Va
	 +Sv20xglRSGeg8nnBIEIqxbOMMeiMgNloB7WJ+YMtPBkSckmnjwwulhrYjk9k6P8ss8Di
	 55F+pyFNWZbgCvnFhG3vVn+xpjQl69tVSD8WNlwOkR0fCRYZ5kETqDT5hJAUOZg26m5As
	 TBDFQ4+QlrsmsrYfUphvChFKZ7+1dlR/gV+0EDoDv+QJW/Jg/zNG+4aagkupBUJqJ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R5/IpM7O";
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF35606A33F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 12:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF35606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5/IpM7O
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-5722bc8ddc5so1443864b6e.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 04:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734718; x=1797339518; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p0ZbIbJ1FnojOqB4zGiSDIBA2E67vIoqW+AB1T9fACs=;
        b=R5/IpM7OLXPwn7WoMfb7oBA552r4WCC+F8tbr8nwvtTZ/LwSS2KuZDJloSAV2w8bwT
         4G/7F/1DYnnWkVQoR2DibvHrHd52FWPVQ9qQarWkaUrA6BOkiYe4oALfZwYAD3lkCUSM
         dFDm2eyCfQtmZl8pexxXbpuyR/xTz5U7mGhBOZMeStW0lWO4dZCh+mn9VE+ATMUjMq7w
         dKfP38ZepZGxhLZBAts1XlwZuTNEnEBDgmmIDluz4ejqOAhQD+A0Qp6eiCSpRk/x7Hn6
         6YhUw7hO7Vm/fO6aNTGMclVuw2i9M4oJIQv4j3Z07s7zDJnOZvRZPsIhrzP9gpsztJ1D
         Kb3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734718; x=1797339518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0ZbIbJ1FnojOqB4zGiSDIBA2E67vIoqW+AB1T9fACs=;
        b=i5kLs/JztGwloOLPIWV937aNe+0+WQA3YMPDQzte/JFSEEDBRyDCODZdfow80MWEww
         8gFHDvTPkjall4qpl75Hz2t0Ym2+vQQ0TQAj8OfN8mbRRAme+A4qwqXtj16Fu8e826qc
         zaJ4J2W1d9zoEoDVavrnFerU+axQxZG+OUEgiV5ZcQEX1W5oMnAj6hpf+FV1ntWkV5NJ
         674CtIAAnQWdolywTbpFUjkf3plKtn+s+IT8fmnhoDxtIqTb0p+71gh1TbMSKoKV96vC
         6olnYlH8T7wO+3180XEudLcTU3H0Tj2oxLaTDrgA6z794vGYk1LGZjRU7a/Q85bSWBGt
         6xOA==
X-Gm-Message-State: APuU4Z8O7kyNv0/hSd3Zj2Dpv6GXtUcMB3vOqbp7B8Rn2jopL1ZLI1Wh
	w3TV8jKKu+HyNyi8YftDSgt6WUIFit/QQxl2Gcmy86kCvwln1Fc8jBWA9GCjGER4
X-Gm-Gg: AZFdTZf62TV0vOcYKiPcRR0LRI3hDNQexSHYlSl+1732Umk9hBsm/GDenDyXAo7EOIR
	XEgUVBEF1ZpzfS35giCEVgWNcCLAz/ij3n6gEbROqJfnnY9ZBf1WrutY8chuTgTmPvIsMxQT4Rl
	txjknWULD97ldinOUGkCgYUhHH1uMVqXtqo7PCc361PwLD3m30ofKw7paD0PfjsTuWahL6ZgSH8
	jGH2y7+0evJVANNViTBLHcoSQ4rxqWk8heGv5Qigwtsu0nsarg5/ydhDbQhkTFZ1j8PPuOze7j9
	5HS7c8Rzeit6Q1C+GtymLp1WCoYcAYpqAJt5RH7now+B49TBWfZlS2XLWDhU7kMug37zyfa+ZXk
	7hidP0GJubRGWlbPp013JPV2fFrAsMx0DUN9W1c3MAITc4LVKzA7i06z1um0ByYFw8Z1ydt+V4V
	rhyJuqy4B1Op2BAWK7emHKQ8pSRosOD3FyGZBqH4oBkppLBTKrQNq9fWs//NGX9SJAsnEFvZfWN
	UfPU++IeCLrEO4ldsszaRFZtADTIU8Vc8jFvKq5GeIT81aysX8cx4UBF9kF+XQmB3EnmHoi9r+s
	uM+ENCHHzPn18RR3vaJVkeJ1asYoT2nn/IhNXMWJbl0nvm1TWN4DtNglGZI=
X-Received: by 2002:a05:6808:1308:b0:4f7:8bdd:b74 with SMTP id 5614622812f47-57f2087298amr11414088b6e.51.1796734717638;
        Tue, 08 Dec 2026 04:58:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:70::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f66752csm9917395b6e.3.2026.12.08.04.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:37 -0800 (PST)
Date: Tue, 8 Dec 2026 04:58:36 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Chris Down <chris@chrisdown.name>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-mm@kvack.org, Vlastimil Babka <vbabka@kernel.org>, 
	kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Message-ID: <20261208125647.3155944-4-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
 <sashiko-outbox-255281@kernel.org>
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
In-Reply-To: <sashiko-outbox-255281@kernel.org>

On Mon, Dec 07, 2026 at 10:25:12PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: uncharge_folio() leaks root page_counter for reparented
>   kmem folios
> --
> 
> commit 39fb612a384f067328a12937db46e8d8ee3dfca3
> Author: Chris Down <chris@chrisdown.name>
> 
> memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
> 
> This commit routes kmem folios in uncharge_folio() through
> __memcg_kmem_uncharge_page() so they are uncharged via the per-CPU charge
> stock instead of uncharge_batch().
> 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index 3d040fea074ac..b2bbc1c0fef8c 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> 
> [ ... ]
> 
> > @@ -5575,6 +5570,11 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
> >  	if (!objcg)
> >  		return;
> >  
> > +	if (folio_memcg_kmem(folio)) {
> > +		__memcg_kmem_uncharge_page(&folio->page, folio_order(folio));
> > +		return;
> > +	}
> 
> [Severity: Medium]
> Does this leak root_mem_cgroup->memory.usage (and memsw.usage on cgroup v1)
> when a kmem folio is reparented to the root cgroup before being freed?

Yes, but Chris points out in his cover letter that this is how all other
kmem uncharge works anyways. I think that should be an orthogonal fix
and shouldn't block this patch.
