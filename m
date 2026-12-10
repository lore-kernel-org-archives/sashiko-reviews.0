Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918184;
	b=A7j8cTJHAokgmPh2iX3YaJ8mEmMvctyPSUBSzArK5SQACj39uGaIDYksI1tGw2Xes/R0
	 PMyigBpU7HtdIS/N8o905MSanTHjIJagn4E0B2v+4T+5mCjMoGv8tHAxvDoXDZGYU4lAH
	 GE8WkhUPHE3gH1jrRNOkEKcxvXjCjvRraZHIDknNNxSzGQu2LPqa/DySuxdvfP64MFUb5
	 kmAkAMk1ItVnLHB405E1WyjEHTpqed4YRDdTIsqVPUtbddpPuL7iYhkyM8uP8Zwp2y+zm
	 uMZqHAS4vV+qT6X5hFYzgyRUyay5rcrlBwPfFCB815vsKf+p4lQ6OVOhLosIDdrvHSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ezAGzFE/+7iR2nJfwPa28UdC10j6ApwkSEBPgDPGWb8=;
	b=QvJhb7SKfM0yTSHsV7uw7pSLWJnIs+21GPZkW9K2PTYB+pTiS8Tyr0f7YNdB89mUXRug
	 NDl970VUx72bi6tmstRDySFKC6ag2ULBCsQn/Q6XrgymDTMOPkTUp2bJFBYKL2mYbeZba
	 nTdEC3AuBLWA91bM69b6LkPz9VjdzAAGIRddFbVFZ8VlqNwaGuyRnViaFZb3oXpqzRJXW
	 QNb/dt/7rXwmNE4ewiQGwoy9U6vChXjpB4Q+9YjEttrFxHjktxXygViYgXnEIT7xnNThu
	 NLOnLHGBP9jflN8XzjqvRuT7XOtarEPlCWZTLDSdJGMvb+8Dd8Ajb4WKCnlMixmb19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEmgvfun;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190A5606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 15:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEmgvfun
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71bf012f440so606092eaf.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 07:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918183; x=1797522983; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ezAGzFE/+7iR2nJfwPa28UdC10j6ApwkSEBPgDPGWb8=;
        b=XEmgvfunhKW3ITLTSdhNdo9tBcL1G6dawwgdgtHbl0WBLYdbyp3rdGMp8cO6osrJhJ
         o/gzkac0/WqGFBGMmMQlmLrEo0FpkwoWnAC0Ik6utLBrMCkMAIA8JUfIMO0zN66dmxbu
         n6MlKUmXRNlasoh0nJc0CNA+BSHCxgc6SgoG7NLLrUOcv06898+CNY85QttPYyFdzT6U
         jTRLonceogCGyW4ntmqW63lLuU1nG7P/DNiI/YtvCGnixgmsknQfTubmzEzIcHFLGoVQ
         OPw8dDHoGvKALCmAmmmioxlfo+qK+YuaaYqPbNkE9koXsYhl+1j9Q2qxQTU4blNZEviE
         BYeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918183; x=1797522983;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ezAGzFE/+7iR2nJfwPa28UdC10j6ApwkSEBPgDPGWb8=;
        b=uKq2+7d6ZRauAL9TsqzKwRkiy1ec+w5el5xmnJux7aOVusDna8gAAsS8tO3FJyQ7mP
         0YVcHTgX6qM3PSygRsFIL8s1RCCggTN142hXvI4O/hmOH5GY3y+IKFhZwdq+Jzfaw3Nz
         vucqMa/wQyo95ekFNlJHA3jDj7RGVFhsZE/3HtH5y7a8AnshUBr5gmHItLRRi+JS25ov
         tROeVooVLnzpcGcZxQJKK/AJrByPr/NCbuKRU+qugtTUBmjajjkGuV6NslFwtqKf6uin
         eiweYh6lQgHVBAo0U4+LWQla/qtaVntRrp0sTh6vV7CibSYBhIxPZSYlOmsFCjlbLBNq
         AZOQ==
X-Gm-Message-State: APuU4Z8q8A0zAISXTf6rqKlw8/gkn51hEq924K6VAad+CUvPt/MGBLqT
	oYw+R/KcuO7RikvHOVC+rvLpLd21WbPtyFfzAQQbWa+jPfo5Vn/6zNPxtVc9lL9w
X-Gm-Gg: AZFdTZekKs12lSuXAIvOvIsSnk8SwwYrpZNLehvOlfPWmjLT9RA1JCWh4Gi1wkm90fH
	D/Gjq3ykBT1a7yTEpD5JfFERuI5syPrG9qUB5a4S5Z4+Gp3oqx2ZdZQYaaUslihQDyL3yhDBO/d
	37Xi3j1aMWY+uCL+G9lOJo+rkrvt6+s5yziz5gRQ657bhRmkJm5XDRzpeArCtjj4htZ1Sm8upc5
	BNCV9hqamXOcFRgURb80mAjku7qyE/Vf4EqamRkObeHijc/UK2gqeDrQnQRCa3Mjds/EbXmd/0d
	X6Qf7rB83rXykVF/7nDq8aq4sxFGuLzQSRtvN5ntpnzNu7/VTA+My2QzRYuKMC85kVa3yvkF5r7
	NRwnxJNPhuq8anrOfd841DfObNjxcqmnKoeZOBMi/5LHhMBfvCWAPe9PVr4JL625f8tUJp4SicR
	tTMv+M8WcIiXukTdXuKsNa+zW2hDb9/DdJSgPyQF5USf+ICDu7IkZ6jghNLcNoTqlkOOLBmyW6c
	D5gmccT0IsF8ZeBzZGwfiyJpmbT2ZuIGqf2oSUd+11iKkJZTXvr847Gh9YLpY8ndpj5BnvDeLnI
	LRRT58M5fXXUz6zTOBtwPg5RBvjr+1hzrInA7+2YcmD8Kx8RG3aw3o29Gc8=
X-Received: by 2002:a05:6820:c44b:10b0:71b:82fc:ad8c with SMTP id 006d021491bc7-71c29bbe502mr3506517eaf.44.1796918182858;
        Thu, 10 Dec 2026 07:56:22 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm5391351eaf.8.2026.12.10.07.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:56:22 -0800 (PST)
Date: Thu, 10 Dec 2026 07:56:21 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/page_alloc: keep IRQs disabled across pcp refills and
 flushes
Message-ID: <20261210154659.3155944-17-joshua.hahnjy@gmail.com>
References: <20261209121436.2496758-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-261005@kernel.org>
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
In-Reply-To: <sashiko-outbox-261005@kernel.org>

On Thu, Dec 10, 2026 at 12:14:55PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm: free_frozen_page_commit() breaks high == 0 invariants via
>   relock
> - [Low] mm: rmqueue_pcplist() relocks with IRQs off for ALLOC_HIGHATOMIC
> --
> 
> commit 26fae14f1e3f228032772bab36fb5c5d89d5e64c
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/page_alloc: keep IRQs disabled across pcp refills and flushes
> 
> This commit drops and reacquires the per-CPU pageset lock with IRQs
> disabled before PCP refills and flushes, and disables IRQs across nopin
> PCP drains so that interrupts do not contend on a locked PCP and fall
> back to zone->lock.
> 
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index aa1ed599c7c6b..b5a09f92be5ce 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> 
> [ ... ]
> 
> > @@ -2903,6 +2943,8 @@ static bool free_frozen_page_commit(struct zone *zone,
> >  		return true;
> >  
> >  	to_free = nr_pcp_free(pcp, batch, high, free_high);
> > +	if (!pcp_spin_relock_irqsave(pcp, &flags))
> > +		goto out;
> >  	while (to_free > 0 && pcp->count > 0) {
> 
> [Severity: High]
> Can dropping pcp->lock in pcp_spin_relock_irqsave() break the high == 0
> invariant that a disabled or boot PCP is never unlocked while non-empty?

Hi Sashiko,

Yeah this is right. I think the fix is easy though, I can just flush the
pcp with the lock held like we already do in mm-new.

> [ ... ]
> 
> > @@ -3398,8 +3436,14 @@ static struct page *rmqueue_pcplist(struct zone *preferred_zone,
> >  	 */
> >  	pcp->free_count >>= 1;
> >  	list = &pcp->lists[order_to_pindex(migratetype, order)];
> > +	refill = list_empty(list);
> > +	if (refill && !pcp_spin_relock_irqsave(pcp, &flags))
> > +		return NULL;
> >  	page = __rmqueue_pcplist(zone, order, migratetype, alloc_flags, pcp, list);
> > -	pcp_spin_unlock(pcp);
> > +	if (refill)
> > +		pcp_spin_unlock_irqrestore(pcp, flags);
> > +	else
> > +		pcp_spin_unlock(pcp);
> 
> [Severity: Low]
> Does rmqueue_pcplist() need to relock with IRQs disabled when
> ALLOC_HIGHATOMIC is set?
> 
> When list is empty and ALLOC_HIGHATOMIC is set (e.g. high-order
> GFP_ATOMIC allocations), __rmqueue_pcplist() returns NULL immediately
> without refilling or taking zone->lock.  Gating refill on
> !(alloc_flags & ALLOC_HIGHATOMIC) avoids this extra relock/IRQ toggle.

In that case rmqueue_pcplist() returns NULL whether or not the relock
succeeds, and the caller falls back to rmqueue_buddy(), so the result is
the same :p

I think it's mostly harmless. The relock is indeed wasted work but only
for high-order atomic allocations under memory pressure, and checking
ALLOC_HIGHATOMIC in rmqueue_pcplist() duplicates __rmqueue_pcplist()'s
policy so I would actually rather to just keep this as is.

Thanks Sashiko!
Joshua
