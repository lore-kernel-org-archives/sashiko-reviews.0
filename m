Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896078;
	b=rc2EbAmiyR2xzrBEEUcONKA80R0gachaHyI9vf16dDMkpPInN6Zy8d2pfd5LBPii2R31
	 UUFL7+c8wKCtUeQz3Q2BKp4oRnXnPszceeo7iQB1ZD2D81SVK39vE8adZuTywJatBLyl0
	 7xhxaWj3rucwcUmUjpGgjppUAOckK7KqxM3s582CtPhWvehDuJQZRDU57Q6g2pJ3yXht+
	 FYo80tOIDauSKKYJa7i6JRRKc4uN3ek6aBngD/w4vZ4RFvfYe3m4ZAGAorbupvnAm49No
	 zEEUTaFcLI4RgZzLBcyJlSWDgw/tCGwBxkeycjqbrhUG6m8o9yPZ8S4BoHGGI+dOvLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896078;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=DGS+1Jdg4q9XewUtqg92WKQbVcR/nXRyAgdVqYOys+s=;
	b=tsTeqvJvoIAbahgIJUEn2mSEB+MDa7QkGJ2U9A3a/Gh01W/x5cvFm6jKUyO+HIwAWN57
	 c59JqR83PKjmyceGGOuJ8ZjVBogE8zH9RYN7Xxsl26ZV4+O+QyCY5OT+myq5FmcYTLhT/
	 narqAEfrNToMJ+hd5e1c84KL3xihGjr7aUE2OpQ4js/iSFjoZvm5yOzUmSGwy2uqa3jtA
	 eqdcsh9ml1Sz1oGMpBXET9hQiLFP+uKBmxbn9xpOa81Luzl0VmS72rVOCTNKitrap7/qj
	 ejX4d8UrvlQY9NuXmsaTezjQn7nkJS7DMXPZMKKCOcx34mSyaoLtO3BrJoCziUOdg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NVSrbgGj;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BB8606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 09:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NVSrbgGj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796896079; x=1828432079;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DGS+1Jdg4q9XewUtqg92WKQbVcR/nXRyAgdVqYOys+s=;
  b=NVSrbgGjuRw9Duyr0pi7XdtdhyeBoTgEVvWZHhmcEZ30lsyKf++iVN4t
   onQ55UI7fj3OtGmtgf9af5qcPzMd5D37/anJeKerMFh/jQZm6EZc4f/Ej
   XEihXmGbIIGf2REApoxUutW2770VtAn4uFOMYSlYr913hgfEh+h9d9XRk
   x9iF9Jnyb6UgoO0TW++P/lspXkwW3pRL2/G6s6N/IkEjPJTNfJuz29rPI
   QUTGvzM9y23g2XlBlsUAYb2FwL3keLG0dZmmk2WOCqXbD3v/XyNeuki9W
   oqD+ZJlDY2f95m/bKsLDHO/dgfh1ff/AaZnhPbBeF3INMYVHa8AoBJtzM
   A==;
X-CSE-ConnectionGUID: P2q0+B/fS5uvXq/i6FPKHQ==
X-CSE-MsgGUID: GAGPFG5kQjCnxtKVS5cQGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5808515"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5808515"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:47:58 -0800
X-CSE-ConnectionGUID: ACxR9PYeRAWKguIkBcqVTA==
X-CSE-MsgGUID: TtBbcxcMRHmmtsfLbdCfKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15572518"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:47:57 -0800
Date: Thu, 10 Dec 2026 11:47:54 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Subject: Re: [PATCH v3 1/4] gpio: Split fwnode_is_gpiochip() helper
Message-ID: <axp1SrvawF_fS5Ky@ashevche-desk.local>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
 <20261210093024.842770-2-andriy.shevchenko@linux.intel.com>
 <sashiko-outbox-260687@kernel.org>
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
In-Reply-To: <sashiko-outbox-260687@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 09:36:14AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] gpio: fwnode_is_gpiochip() drops const qualifier on fwnode
>   parameter
> --

> > +static inline bool fwnode_is_gpiochip(struct fwnode_handle *fwnode)
> > +{
> > +	return fwnode_property_present(fwnode, "gpio-controller");
> > +}
> 
> [Severity: Low]
> Should fwnode_is_gpiochip() take a const struct fwnode_handle *?

It is not obligatory, but it can and it makes sense.

> fwnode_property_present() and sibling helpers such as
> fwnode_graph_is_endpoint() and gpio_device_find_by_fwnode() take a const
> struct fwnode_handle *.  Omitting const prevents callers with a const
> fwnode handle (for example from dev_fwnode() on a const struct device *)
> from using this helper without a discarded-qualifier warning.

-- 
With Best Regards,
Andy Shevchenko


