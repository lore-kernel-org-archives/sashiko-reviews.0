Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007807;
	b=KFr907+xcIgPbAYjIk2vPx+0GZzJIB82Tlm5eHZl36dQwCDY9IjfUmaW1wtddxnh7719
	 SCpvGQxcMU6mBgRDiDtqkDmFXvFCXcXnhl3+ESXP74IyRGsB/rdX1doSx8E7969JJbIYs
	 xDJMAdvihqWtNaSbcxqgxoCKANvJm/6+oo/JaNMrH6/IP0RDfw2vJ5HdBkYZH0SRr0t9B
	 2NLlerYacH9zBDxyVj8NTkoRLFZQuzmY/2laIYxE3mbEU3GuLwZxD+L+Lat7VRMH0CfLb
	 OC1Z5eZYbUWuCNwff9YFHIUFHKH4Fxz5tq4WFFniJtr6BEExRu/b/ZYcJEfbioLof1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=y/kp9Om4O1ywvLzUn5ymy5buiLlhrQ1jWQDZShJhsQU=;
	b=ui4gSXFgipVPnnSc6p5CZgA3CkRm1298Z2Ii72ANzCwWtTmSxpqg65JdGt7Df9EXCb0s
	 2xdYxk/wXJh24X3TcgTXgDMyKX1nfzs4XZjZaNYlQSP30Jfdg5dItVgoe5gC/Y6UjWtYh
	 7iUgodMgW/mHAMEetfe+7Z9bNDD2waknGTAzCe81VhXgCSRoAZu5nP6D+IPMxgXJiadIt
	 r77xWucDxyxNAAWrZsqV7MZISRBhakr1O2xkphoGZtJy7c8Cv34CpjAevEWlGCdGc33iP
	 VgcTCVo5gNKy3sOMSTDOW+fMQ2NQREAnzk138cPyXvTLkiWczwVSFNIqKSQ/MGX8uLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jBn10vX;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E411D606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 16:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E411D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jBn10vX
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6e560e00a86so610706eaf.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007806; x=1797612606; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y/kp9Om4O1ywvLzUn5ymy5buiLlhrQ1jWQDZShJhsQU=;
        b=0jBn10vXTtWDmpIbN3C3m6tAXfX6Ob9RWz1/cVWwHAHzhhTDFCjxp1YQy7YjeVe2MJ
         moRzVonYkwkpOeMdaH6Kxa8e4E5+dernALUV1O7xI+RodUic5l/oaWALYEfTRWD/6IA3
         tX1Bx6EwE9a8+4NggL5SE4uP9j05jwRiajPk6SBPdfSJojRKUPya0OtjvDXaAW6hpmVu
         WDTqhQuSqYIhG1PhjPZ76zGUwIdzI4jiqoFLxnbZ/sGNcvG2mdfV2y80RJvd86ZNmDwS
         IqyjQyd9Z4L9cyNxjqCy2ULgIDNXyzuL4FoL+dFVAVsBtAzb5fntoJGnmOm9jSq+Zjze
         lfIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007806; x=1797612606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y/kp9Om4O1ywvLzUn5ymy5buiLlhrQ1jWQDZShJhsQU=;
        b=HKhVS77mVMe4bRDk99m/wSacQUMC4pcYOYJqwFR/ty4nH+rSfOsO3SJubzlQ0y2saj
         TP7iD1/u+6zC0wEyJ46U2zKnNa17wH32EKlO8FuOUEJvf+K3SEPJ2eZ9FLnVKd80WUn1
         kJsbpbOCYeLMU/AKXE8vZ8wbwBVubT/ncFgmMMRz2lOAiQrfbxhDt3GmQRj5JDcP58sO
         rrBu8R4sCHlODKIY2Dmeu2UtzFMnXF/no0peq82Yqk1uUzsE4uZ5JqlCE0RcPShIaRau
         ikI7bx291gkQN0ivbqZ7zpYm6DiAjVn1SOwbkUwHqtj0GHiChO9yt2THM4iNJUdSF/Hq
         kuHA==
X-Gm-Message-State: APuU4Z/LKrBslUug3Olo663rv0bgjjU0wF2GnRl1VMXe3rHShZBpCtES
	n38OjWC2PRNDtd3ESV/dOiW1ju8zmfl/ravJHpw9goxesiAAhNF/mgeaqDzK6O28
X-Gm-Gg: AZFdTZd2aIuAmqa2QyrRGKkvNIo/DtRHU70Jxp2Sq/B+vcVHkLcp+czaRYo+yfBHzwL
	OWY9fuCPtWIDYAJbtkUFoHYppjAoO4yjoK4xENI3a6g/bYvlcqQPfaARzj1dLt2wTJGJI0p8l2x
	jHcrwcsY/HcOf+v2nknR34S0nqUajSV9WkEWncVFa7e4R05BhjBLMJskv9XrG8m4d9zoe5pwa2B
	mgTStthbPHayCdqrv1OtxrzLs+A4bpnyB3bBL4NN8OZAVcG/YV0tF9Dw/P4xuQ4nF4zSLE10vBq
	kf1LdXGXSEDZGYNIBJ2j+mZlKRja/cdE5xWP8j0RWGSFhEm0uufmfo+sT83PxD0UVzGvj8bwrJY
	Z+H8zvUvR9TYPtvlzSkhImettuTjXJywDElZkRt+JY4wfdcAZeNaQezLyRp28Wn1OLrQANWd4Lz
	16LM4Oymd8+mgiMg7wiq/uckpXdynOlZTv2tVz1IafOB22jzS18zPnBcVypBNjwEKXGIzpUWvf5
	kI03YfNdUSA6YyQD4Ke3vnK0pAJn5jlW4GWsdajnRbyTMFDmYHGGeT8Kvyp1BImChsyXF/FJVj6
	NfMi7HZbt+iQDFEpS6WfByJgsqObOvAW6yGzdJ0iXCPxkQaTssmUJ1d9BdR3
X-Received: by 2002:a4a:ec43:0:b0:71a:df61:2f8 with SMTP id 006d021491bc7-71c4cfd5aeemr2630786eaf.85.1797007805830;
        Fri, 11 Dec 2026 08:50:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:12::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507db1ffsm2236565eaf.13.2026.12.11.08.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:50:05 -0800 (PST)
Date: Fri, 11 Dec 2026 08:50:04 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/page_alloc: keep IRQs disabled across pcp refills and
 flushes
Message-ID: <20261211163622.3155944-22-joshua.hahnjy@gmail.com>
References: <20261209121436.2496758-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-261005@kernel.org>
 <20261210154659.3155944-17-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261210154659.3155944-17-joshua.hahnjy@gmail.com>

On Thu, Dec 10, 2026 at 07:56:21AM -0800, Joshua Hahn wrote:
> On Thu, Dec 10, 2026 at 12:14:55PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] mm: free_frozen_page_commit() breaks high == 0 invariants via
> >   relock
> > - [Low] mm: rmqueue_pcplist() relocks with IRQs off for ALLOC_HIGHATOMIC
> > --
> > 
> > commit 26fae14f1e3f228032772bab36fb5c5d89d5e64c
> > Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> > 
> > mm/page_alloc: keep IRQs disabled across pcp refills and flushes
> > 
> > This commit drops and reacquires the per-CPU pageset lock with IRQs
> > disabled before PCP refills and flushes, and disables IRQs across nopin
> > PCP drains so that interrupts do not contend on a locked PCP and fall
> > back to zone->lock.
> > 
> > > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > > index aa1ed599c7c6b..b5a09f92be5ce 100644
> > > --- a/mm/page_alloc.c
> > > +++ b/mm/page_alloc.c
> > 
> > [ ... ]
> > 
> > > @@ -2903,6 +2943,8 @@ static bool free_frozen_page_commit(struct zone *zone,
> > >  		return true;
> > >  
> > >  	to_free = nr_pcp_free(pcp, batch, high, free_high);
> > > +	if (!pcp_spin_relock_irqsave(pcp, &flags))
> > > +		goto out;
> > >  	while (to_free > 0 && pcp->count > 0) {
> > 
> > [Severity: High]
> > Can dropping pcp->lock in pcp_spin_relock_irqsave() break the high == 0
> > invariant that a disabled or boot PCP is never unlocked while non-empty?
> 
> Yeah this is right. I think the fix is easy though, I can just flush the
> pcp with the lock held like we already do in mm-new.

Following up on this after thinking about it some more.

So special casing the high == 0 does fix it, but it adds another special
case for how the lock neds to work, and it requires more rules on how
the pcp lock needs to be taken.

So for v3 I'm thinking of dropping the relock and doing what the drains
in this patch already do, which is to keep the pcp lock held, and then
disable IRQs under it before taking zone->lock. Then the pcp is never
unlocked in new places, so we can preserve the current behavior.

And we still don't touch the fastpath, which is nice. 

I think this is a nice hybrid approach that doesn't touch the fastpath
but also doesn't introduce new pcp locking semantics, so hopefully
this will be the best of both worlds.

Vlastimil / Harry, please let me know if you have any thoughts!
Joshua
