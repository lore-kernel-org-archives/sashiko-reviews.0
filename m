Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896183;
	b=UdTzry3Bem0yZ+6A7dG/257fb/I4pnkbLp0B/LqvndrVoTr8k+TJ/8XULeempZRi1gxb
	 J9VfEjWi5XStknKNtExvIFRaFBK7re5AYSqHDk/YG7HBr3zhsdYaEz2LSRRVl5tzJnz10
	 roa7REy/mJXVZYR8UIMbR3Yo/olmA9mBER8jxXx+FObHsFVlhHPDtfwFaW0t3nCz5l7ua
	 m+pnIYhHuv1ybJZYRtYt1LevqSl8bNu8kFKxQ/hHX+xNkN3NStBpGMA4QktZ85n80T+Qf
	 i04ayaoVAV54NhKShdpEPKVkkTlrQoIm8Z3roHSFPB/qf1W3RiCIL5zinyvtRGhU0BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896183;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=FFlY5NwhoQGTkOhNYUC/xifIxoqRCW4LtaSPTpcae0M=;
	b=k7u2FYBf17lxYgNTBz/KpyXxbBPaLy71aVRLhlUev8cDsikCgGFHlJdT986NJd7qf8Jb
	 SPLeJnw127a5jHSl6qSkxjoeDMRasg2aydhFJicGJlTh1Ws7uvsb9+tVE0IZS1ldLBevM
	 /s8N//7WH1/QNk3wJK1dSvx/CXAXhsVCp1inTJz6KxEDJtFX/UExJ6rNRczxf3eMw0BGd
	 vtgrww9kTpaDWrhZApsS6XWkBmh/4LIcHCNNq8UiQgnfSyBf/kSb8RhjW0MSZx6m9Qahh
	 CkpNTd3CJRWbMlXODgWYYoUbfVYDUmeblZ056BRUeQt+j4F0uyLcLu8I2Fw9FLDBrkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ByabYl3H;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42434606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 09:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42434606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ByabYl3H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796896184; x=1828432184;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FFlY5NwhoQGTkOhNYUC/xifIxoqRCW4LtaSPTpcae0M=;
  b=ByabYl3HhQdOp06SnHueBPDS2aOhWn1n2uLZdi1f2YPYg50qUwcx/3VD
   ILiQjsE4i1xJ/z6gMgjppDn/m4kFMf7xelKGcEma+LZTob+HDM0b7WlPC
   gvffmLijdBUDCGAJ/XCB6w8y4WZxTt+ZCKfEacqA8+SdtTAApVJX6LLe0
   0j/VxqYbPF6/moCoBAnVErHyWY0VFqqRcoVKg+Vr4dSJqTeM5cUJriD/x
   bm/UVXAbGZC+8CM1iDpCJpOANxeBK1qWl35jcOsRu2gvui5WX4SR+ovCD
   13tbhxVM/PUvUrMMUgSSR6Cn3G9svINc5u59eZHdkzCw0Vl5Qnu3WdUGz
   A==;
X-CSE-ConnectionGUID: +uzEp2VUQwenplHorGctgw==
X-CSE-MsgGUID: mHq5A/9nRfqTpmW2Zx0plw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5806757"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5806757"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:49:43 -0800
X-CSE-ConnectionGUID: iDmnxIT+TGuMXGK9RNqbzA==
X-CSE-MsgGUID: hOwTLsblSYWEs6tVoeltzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15500851"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:49:42 -0800
Date: Thu, 10 Dec 2026 11:49:39 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Subject: Re: [PATCH v3 2/4] gpio: shared: Replace open coded
 fwnode_is_gpiochip()
Message-ID: <axp1s8z_nE5qLQMc@ashevche-desk.local>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
 <20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
 <sashiko-outbox-260693@kernel.org>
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
In-Reply-To: <sashiko-outbox-260693@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 09:37:26AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] gpio: split __free(fwnode_handle) declaration in
>   gpio_shared_of_traverse()
> --

...

> > -			struct device_node *np __free(device_node) = NULL;
> > +			struct fwnode_handle __free(fwnode_handle) *fwnode = NULL;
> >  			char *con_id __free(kfree) = NULL;
> >  			struct fwnode_handle *curr_fwnode;


> >  			if (ret)
> >  				continue;
> >  
> > -			np = args.np;
> > -
> > -			if (!of_property_present(np, "gpio-controller"))
> > +			fwnode = of_fwnode_handle(args.np);
> > +			if (!fwnode_is_gpiochip(fwnode))
> >  				continue;
> 
> [Severity: Low]
> Can fwnode be defined and initialized in a single statement after the
> of_parse_phandle_with_args() error check?

I don't think so. The problem here is the scope. And TBH I have no idea
how 'continue' affects the scope of the variables defined with __free().
So, the implementation is at least safe for all these cases.

> include/linux/cleanup.h recommends defining and initializing __free()
> variables at the point of acquisition rather than declaring them as NULL at
> the top of a block.  Moving the definition to the assignment keeps the same
> scope and avoids a no-op cleanup when of_parse_phandle_with_args() fails.

-- 
With Best Regards,
Andy Shevchenko


