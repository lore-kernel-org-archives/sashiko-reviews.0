Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738539;
	b=fTstEp3vpKtwL01gOdtK+jY8KKH+kZZgWT5xTqAU9h3VYh7dslEPp4UwXjYoY5RItbxM
	 wk6XdDCEbDiF3PopU2qOCnCxfklYecxLr3L2Wzm1P1XHoyulKYJcHmTKo2mADDKkLCjXn
	 xxrQv5DvWHthPvS5m1kdsjC5J3JTXOPWU/SRITzH0tvcG49QFOF/6+nrIboK662Z77E6v
	 5ib4w9tlbfTunewinntACjKeCoaztZ9F3v91SlXhcQULIIDOikvxl9EWI2mR4RNFFfGKO
	 c/BtwKuI11mfs1WbfQlAv8PPQ8EtqTrdm01py/N04r7l7LfySunoji8BBDHTpMSdOFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738539;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LEA+d1O7aVtMA0A3aBzMJbM8trpsFTqk4kFL5oEiRGI=;
	b=DTZCwLhqUzODKAUQN2O3WqCRZoFJ3rpX0ukfIQo+Kt7eucCrl4uOJt5596pTNuntp5Mm
	 5NYlsfvQIAEjAV9RP3TsJ00h/k/steJpX0Rl4+652q/+Wsrd2RsxMpKCt3OEja/BLCWgk
	 bFydqTeYZ1w9XLOo5vBgKtdFC8/coVABvCDp3sqkXtDius+fe0QbffpGb6Xgv+2/w/tEy
	 zs9MnaT7xyOXgKSjfhsm0Dx3UcDTsrwJvigTwFkWxJeGZ7M3rSvwZhFnGik3QBtnJPoUB
	 Ud/UIZsfYqs5TDbmfwdZ2afbtur+nCuUIU+IENiCLKI3MP0IACP1UaG8D4zW+dhsRBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVqd54ME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A87E606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 17:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVqd54ME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B93C21F000CA;
	Thu, 31 Dec 2026 17:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738539;
	bh=LEA+d1O7aVtMA0A3aBzMJbM8trpsFTqk4kFL5oEiRGI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eVqd54MEULlP/k6XtSB8asX2XpXZnpsWWwuBq5QCrXYt9/d4EguCggzz8nZ+sUA5U
	 0n9GaU1sMsDljp+DxEIIZ9EsWpScn7pcgdrKLpf1uJBqSvVzBuFJL9d9A6G58DhKpG
	 fh3tFe3wdqSQWWqIut5dMm6lRvv+zRI2GX+pLXFlowbIHpRedOW8Q3YNXFjuCAn4lL
	 7fjrJbpcfWQ1+z/qGN1AJ5RqEyQB6y2tTf7tTptILZQSjmkcO8hmJziNu47lplCk9m
	 pyVRSjoq+FsHQ8KhZZCWWW9Mq90m1FnWwD+7Hlmn3pXrlMfilCIv34/LngxCvE+ckv
	 5ESAOQmxcIsMw==
Date: Thu, 31 Dec 2026 17:35:37 +0000
From: Harry Yoo <harry@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org, 
	Robert Kolchmeyer <rkolchmeyer@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azaMrG4OEoFftzsp@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <sashiko-outbox-293833@kernel.org>
 <azYzsGozPa-4Mr_l@tiehlicka>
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
In-Reply-To: <azYzsGozPa-4Mr_l@tiehlicka>

On Thu, Dec 31, 2026 at 11:51:28AM +0100, Michal Hocko wrote:
> On Thu 31-12-26 10:00:02, sashiko-bot@kernel.org wrote:
> > [Severity: Low]
> > The "Cc: stable" trailer is missing an email address, which
> > scripts/checkpatch.pl rejects and automated stable pickup can miss.
> > Should this be "Cc: stable@vger.kernel.org"?
> 
> Fixed
> 
> > > diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> > > index 886ca2fe62106..a2703af7b71e8 100644
> > > --- a/include/linux/memcontrol.h
> > > +++ b/include/linux/memcontrol.h
> > > @@ -360,7 +360,7 @@ struct mem_cgroup {
> > >   * TODO: maybe necessary to use big numbers in big irons or dynamic based of the
> > >   * workload.
> > >   */
> > > -#define MEMCG_CHARGE_BATCH 64U
> > > +#define MEMCG_CHARGE_BATCH (SZ_256K >> PAGE_SHIFT)
> > >  
> > >  extern struct mem_cgroup *root_mem_cgroup;
> > 
> > [Severity: Medium]
> > Can this leak offlined memcgs on CONFIG_PAGE_SIZE_256KB kernels?
> 
> Is this a real thing?
> Hmm
> arch/hexagon/Kconfig:   select HAVE_PAGE_SIZE_256KB
> arch/powerpc/Kconfig:   select HAVE_PAGE_SIZE_256KB
> 
> > With PAGE_SHIFT == 18, MEMCG_CHARGE_BATCH becomes 1 and MEMCG_STOCK_LOW
> > (MEMCG_CHARGE_BATCH / 2) truncates to 0.  On a second 1-page uncharge for
> > the same non-root memcg on the same CPU, refill_stock() sees
> > stock_pages > MEMCG_STOCK_HIGH and writes 0 to stock->nr_pages[i].
> > 
> > It then uncharges the pages without clearing stock->cached[i] or calling
> > css_put(&memcg->css).  When that memcg is offlined,
> > mem_cgroup_css_offline() -> drain_all_stock() checks
> > is_memcg_drain_needed(), which skips slots with stock->nr_pages[i] == 0.
> > 
> > The dead memcg CSS reference then stays pinned indefinitely until other
> > memcgs evict the slot or the CPU goes offline.
> 
> yes, all correct. I will fold the following in

I think it is more straightforward to have:

#define MEMCG_CHARGE_BATCH MAX(SZ_256K >> PAGE_SHIFT, 2U)

/* refill_stock() relies on nr_pages[] > 0 for reference counting */
static_assert(MEMCG_STOCK_LOW != 0U);

IMHO we should try to avoid breaking an invariant (MEMCG_STOCK_LOW > 0)
that the existing implementation has relied on for correctness,
at least when backporting patches to -stable.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 56bfb621034a..e9e9bef6520c 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2327,6 +2327,17 @@ static void refill_stock(struct mem_cgroup *memcg, unsigned int nr_pages)
>  		if (unlikely(stock_pages > MEMCG_STOCK_HIGH)) {
>  			WRITE_ONCE(stock->nr_pages[i], MEMCG_STOCK_LOW);
>  			stock_pages -= MEMCG_STOCK_LOW;
> +
> +			/*
> +			 * Odd page size configurations when MEMCG_STOCK_LOW
> +			 * is 0 need to clean up the slot to not leak the slot
> +			 * memcg ref. count. This should be compiled out by
> +			 * default
> +			 */
> +			if (MEMCG_STOCK_LOW == 0) {
> +				css_put(&cached->css);
> +				WRITE_ONCE(stock->cached[i], NULL);

Commit 30a397468e10 ("mm/memcontrol: publish null pointer before
dropping css reference") changed the ordering.

> +			}
>  		} else {
>  			WRITE_ONCE(stock->nr_pages[i], stock_pages);
>  			stock_pages = 0;
>  

-- 
Cheers,
Harry / Hyeonggon
