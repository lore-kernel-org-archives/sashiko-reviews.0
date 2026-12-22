Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915045;
	b=YAdzIANXxx46HEGYZOAnKJ1hSQuR+4idx3CdvPMnosgOQB17PfQk3VUDmAs89ULJj5G5
	 Xww3IYDZVrMT6Q3vR52Iu5/c7NHOmnyNvPTUWT3JJdNg3xW8UQWaIZ8VWj62W1dDZwXRc
	 9jTuzuGoHPOcvMlTrKpA7sil3hQmRPe9Cq3MeUqXDlk7iT6UuVW6tybhtKRTb8Tqni2g8
	 SviH5pEpMjF9GjHKFYM6qr3dGwDlHUCxxKKXuj9ofoDUTz/JA3RSjDHoWEQKzdsN8alL+
	 sWRc7Hu7gwwimiKHHS5wsPkL0eGo2hXLjuaCPMoLdysFgJclL4p5dOd3lDu/ScKDhDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=+Mw2Lg22SaMDHlMQZCuhGLaz36GnHTLQzTBOW8Tepw4=;
	b=yAS2lxY02kOwnC22J+1fZ5tJa2pUaYo7oKNj//YVYNsxKsj8GJirikMMeLnmkKVyLByT
	 0U5x8lRawMowsXNRtvAdWrErNBuHCwQVUgbi7C2g0/vDjZFDmPlRxlDncaBL8r4rYrbsZ
	 Pl5kV9aZdHX9OWwU2hYwS3RwynB+QitP2IB6kFY2ZAmr6co9KsiWcRXAIDLX0AmB+Ldvh
	 REE62Mp0LLkXrwMzqY2Wjz9QMO+PjlFcM/X1ltfqy2GgDSasJpIxb8wtF2OC8LEnjkiPj
	 SlEFOg+x2gpqKNGy/gR52ZTkmAxPDveKUn9cqclw39haH9py9vo1+o2XRj2hJ04H2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dK7AyBLH;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6DE606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 04:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dK7AyBLH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797915045; x=1829451045;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=+Mw2Lg22SaMDHlMQZCuhGLaz36GnHTLQzTBOW8Tepw4=;
  b=dK7AyBLHKgvR71wV9H37PPQKPaOxvm0ewlsYyzJKAPQosVjP4G/i6Kxx
   WmXHGEPcwnYUBnBq3FSYTscbNCt3o1hN6o7zfWz9DsRu/ugaZilePyD5Q
   CystrsH6rGM6fztftVd9vI/JO2YlLuH4ME96Mqn9UZCRDWa+latI11vlg
   U/c0r0IndUaV6KjK41GfhQ1iwin5Tm3bRUhqN+CUcjDrHnaud92vsdyfo
   rLvIeTiTbJpVegVqsBWbcVysgV1LtWlu9GnqJlOndm6tIQpiPAbfnNXcj
   7p/l4SRC6vwvddGOJ3VJtrvdsQDXEaz1aVvNkIvlxpnN8iGa1u0Be5G1B
   A==;
X-CSE-ConnectionGUID: VubGNw30T7emStA6Nc47Gw==
X-CSE-MsgGUID: l0ZGTun/SWSNMyvz8KPs5w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6616560"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6616560"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 20:50:44 -0800
X-CSE-ConnectionGUID: dub6ndODSiWpXVMRIekc4A==
X-CSE-MsgGUID: sqOclZnmTwqWZFWHacFqBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18840414"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa008.jf.intel.com with ESMTP; 21 Dec 2026 20:50:43 -0800
Date: Tue, 22 Dec 2026 12:37:02 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v7 5/7] x86/virt/tdx: Make TDX module initialize the
 extensions
Message-ID: <ayn+bnFsJ0CGwCCy@yilunxu-OptiPlex-7050>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-5-712075981c3c@linux.intel.com>
 <sashiko-outbox-281975@kernel.org>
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
In-Reply-To: <sashiko-outbox-281975@kernel.org>

On Mon, Dec 21, 2026 at 04:56:27PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] x86/virt/tdx: leak and strand extension pages when
>   tdx_ext_init() fails
> - [Medium] x86/virt/tdx: UAF in is_pamt_page() after
>   init_tdx_module_extensions() failure
> --
> 
> commit 8814df211569c54c709da6fd817ac11415572cf9
> Author: Xu Yilun <yilun.xu@linux.intel.com>
> 
> x86/virt/tdx: Make TDX module initialize the extensions
> 
> This commit defines TDH_EXT_INIT and calls tdx_ext_init() from
> init_tdx_module_extensions() after setting up extension memory.
> 
> > diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> > index 12c4fe66c3a62..5e00a6f8d013a 100644
> > --- a/arch/x86/virt/vmx/tdx/tdx.c
> > +++ b/arch/x86/virt/vmx/tdx/tdx.c
> > @@ -1344,12 +1344,35 @@ static __init int tdx_ext_mem_setup(void)
> [ ... ]
> >  static __init int init_tdx_module_extensions(void)
> >  {
> > +	int ret;
> > +
> >  	if (!(tdx_sysinfo.features.tdx_features0 & TDX_FEATURES0_EXT))
> >  		return 0;
> >  
> > -	return tdx_ext_mem_setup();
> > +	ret = tdx_ext_mem_setup();
> > +	if (ret)
> > +		return ret;
> > +
> > +	return tdx_ext_init();
> >  }
> 
> [Severity: Medium]
> Does this leak and strand the extension pages allocated by
> tdx_ext_mem_setup() when tdx_ext_init() fails?
> 
> tdx_ext_mem_setup() allocates ext.required_pages via alloc_contig_pages(),
> hands them to the TDX module with tdh_sys_mem_add(), and discards the page
> pointer.  If tdx_ext_init() then fails, init_tdx_module() jumps to
> err_reset_pamts, which resets and frees PAMT pages and TDMR metadata but
> leaves the extension pages permanently leaked without warning.

Yes, the extension pages will not be revoked once added. That's
intentional for simple error handling. A TDX module replacement and
reboot is expected anyway.

> 
> In addition, neither err_reset_pamts nor tdx_enable() calls
> tdx_sys_disable(), and tdx_enable() skips register_syscore(&tdx_syscore)
> on error.  Across kexec, those pages remain in TDX private memory without
> poison clearing, which can trigger #MC on X86_BUG_TDX_PW_MCE platforms and
> leave the TDX module active for the next kernel.
> 
> [Severity: Medium]
> Can a tdx_ext_init() failure cause a use-after-free in is_pamt_page() and
> leave the active TDX module reading freed PAMT pages?
> 
> init_tdx_module_extensions() runs after init_tdmrs() has already completed
> TDX module initialization.  On failure, err_reset_pamts frees all PAMT
> pages and calls free_tdmr_list(&tdx_tdmr_list) without disabling the TDX
> module via tdx_sys_disable() or zeroing nr_consumed_tdmrs and tdmrs:
> 
> CPU0                            CPU1 (#MC)
> init_tdx_module()
>   init_tdmrs()
>   tdx_ext_init() -> -EIO
>   tdmrs_free_pamt_all()
>   free_tdmr_list(...)
>                                 tdx_dump_mce_info()
>                                   paddr_is_tdx_private()
>                                     TDH_PHYMEM_PAGE_RDMD <-- freed PAMT
>                                     is_pamt_page()
>                                       tdmr_entry(...)    <-- use-after-free
> 
> On X86_BUG_TDX_PW_MCE CPUs, paddr_is_tdx_private() does not check

TDX module extensions are not expected to work with X86_BUG_TDX_PW_MCE
platforms.

> tdx_module_state.initialized and invokes TDH_PHYMEM_PAGE_RDMD whenever VMX
> is enabled (before cpuhp_remove_state() finishes or later when KVM enables
> VMX).  The still-active module then reads freed PAMT pages, and a PT_RSVD
> result sends is_pamt_page() into the freed tdx_tdmr_list.tdmrs buffer.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com?part=5
