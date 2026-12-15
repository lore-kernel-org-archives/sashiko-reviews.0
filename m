Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301614;
	b=05LkFyN15v2CKcDnzOce83qU2d+uLwazZcBbOQeP/34l43JfEY2w/wnl4wOHQo1eIzDd
	 XpR6/+wgGs4tt15TuK7O8W8FzgC98drlA/wWampx1Lq3eemcrshFYsgGSsP+yu7yjGwcd
	 XekN0tOhbSwbJ2sKZ8lr5K9uLLe0Ybngmb4t7kB1cA6N5MkgAhBbUxaccikvCzg6IvYiR
	 CB2WDBvDMitQztMqbqWistbosbkCgGuaF5bsQSi43efbvhPTwsXsLFaANC9kxl/W40xMW
	 HvmSJ0mTRKMMOyuYmigK3hMd3p71raYKJtpHRc37SsIA5Mo7u060i7seGWbHOjqxvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301614;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vRdqHV4+7+GifLKe4t0W1cT8VY5NqOByXzKdjxCAacg=;
	b=HSGHcjmAl90tHEdRjRMfq1H+zeFX4HiJEQAelhZn8o8EHxAabpamCrm6sPEDNycl6cuC
	 lhQlG4UgteHh+elCokkZdUptIPVQpMZjmkKOSpMQVPeLU/CCHv63LjrtPEjcShZWXxXsh
	 kzeIIxVstPWrsK1mvyCrdPkzMrX+izxFjxTx7scqvdYeGwzEKdhuiY5Vb/s1O0m8rJA5j
	 qlAEkZsCFhVZi7Te152fOfU5Qg/WX36etDrEf8MUkvym6fXoazY66EOLt+GDfOZFEnNO8
	 mKwyREuXk2yUcu6trUMQMwoRUXeuGGPIxcCM/ebgPOirlHnhw/kx8+gZ+jr85ICe/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JScg+7oD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA293606A688
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JScg+7oD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCBD81F00936;
	Tue, 15 Dec 2026 02:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797301613;
	bh=vRdqHV4+7+GifLKe4t0W1cT8VY5NqOByXzKdjxCAacg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JScg+7oDGsyqSSZu46FSiiQvPdWv0DIl6WW0eh/Av7o3Kep134ezXUOIBz68DA7La
	 h68ZiLBqzd7pf9ZMuZwpRXWC6ucsiMPzk7O3I+6rh2yLRdd/uR5ah6Tr1Zl+9Lrk5j
	 OAGw3p+SJqp4N6RGNAfD9a1Wc6lziLBHhmM1F+VQ=
Date: Mon, 14 Dec 2026 18:26:52 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, Adrian Huang (Lenovo)
 <adrianhuang0701@gmail.com>, "David Hildenbrand" <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal Hocko"
 <mhocko@suse.com>, linux-mm@kvack.org, ahuang12@lenovo.com
Subject: Re: [PATCH 1/1] mm/early_ioremap: remove unnecessary KERN_WARNING
Message-Id: <20261214182652.42592ea3f0505094046cdd33@linux-foundation.org>
In-Reply-To: <sashiko-outbox-269815@kernel.org>
References: <20261214021320.315-1-adrianhuang0701@gmail.com>
	<sashiko-outbox-269815@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 02:14:01 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: check_early_ioremap_leak() WARN() loses KERN_WARNING log
>   level

yes, "Low".

> 
> commit c9d9b751ff43478bc7ac322ecb2a5272b5f6429a
> Author: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
> 
> mm/early_ioremap: remove unnecessary KERN_WARNING
> 
> This patch removes the KERN_WARNING prefix from the WARN() call in
> check_early_ioremap_leak().
> 
> > diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
> > index 6215b90dfef3b..70d63b7a0c18b 100644
> > --- a/mm/early_ioremap.c
> > +++ b/mm/early_ioremap.c
> > @@ -99,7 +99,7 @@ static int __init check_early_ioremap_leak(void)
> >  		if (prev_map[i])
> >  			count++;
> >  
> > -	if (WARN(count, KERN_WARNING
> > +	if (WARN(count,
> >  		 "Debug warning: early ioremap leak of %d areas detected.\n"
> >  		 "please boot with early_ioremap_debug and report the dmesg.\n",
> >  		 count))
> 
> [Severity: Low]
> Does removing KERN_WARNING here drop the warning log level on this message?
> 
> WARN() prints its banner with pr_warn(), but passes the caller's format
> string directly to vprintk() via __warn_printk(), __warn(), or
> __warn_printf() without prepending KERN_WARNING.  Without an explicit
> prefix, vprintk_store() falls back to default_message_loglevel.
> 
> On kernels built with CONFIG_MESSAGE_LOGLEVEL_DEFAULT higher than 4, the
> leak message is emitted below warning priority and can be filtered from
> consoles or warning-level log monitors.  If matching unprefixed WARN()
> callers is intentional, the commit message should describe that change.

hp2:/usr/src/mm> git grep "WARN(.*KERN_WARNING" | wc -l
19

There's some fun for someone.
