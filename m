Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913488;
	b=eJFfJEhFy7TP/RZhFzEUwBOUIBS6X/TMmDo0RKswdE+Pqh8abadGebUNzjgpRa5vC3U1
	 j8xNn0y8ViRcMCcfttKz7hmr1EaurzfnCuIUrrQkXkwr3pIH+fhBXXpXBjsk4hCek6aJl
	 28F5dj61okPoiXJy50lDGVMX/ujmRvI3kiMYRDFMvWOPkPyyA+W+6SSQdWMHQso7LnHob
	 zq/w3tfKmCwv72uOTONN9NVb3WeVezjwj8ULHQiK8qa0ktCx3UoTFruTpj7mhwsy4Wi7r
	 PRW+u20hZx84Aqqdf9YfmYsxJAua/YGaKRCTrFZF2sb4sQ/3arYhEabQvn/6GimGi0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913488;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=lWFPFWHuQC37mT9MCnL6Dqk3pq70ZGxihieVnTyxDkk=;
	b=w/bojGUphh/oHHkhG0bZe5orx6TpSthhNsmjj2X1KWrd8AtGiZnI1XzollwM+pahtTOs
	 u4ar9aRs1k/otcyFMxJWgGPApPlE4B0jDzG9cSMrEfQPjA85xtD/TTrCsaE4QKWgV2X20
	 3CsXVN8XpXntU5jEWVDTByFaYw5GQTrp2ZOL1wcPQLcn78zzEdWTnbRwCNotNjOSBbgs2
	 NHt7jR88spyeiKBdPOZMOiTVCBWeZdLkBWfBztATz3oV7nvK15zbOLSGWiuyW6L+JIusV
	 0lIM5DfGw0COEy1KasBN6bAU8DL1ZYPwHYIyMq7M/g1GhSYlGjB3UZah95Ify6ifLCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="YEtv3/BG";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E45606A68E
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 04:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E45606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEtv3/BG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797913487; x=1829449487;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=lWFPFWHuQC37mT9MCnL6Dqk3pq70ZGxihieVnTyxDkk=;
  b=YEtv3/BGj3TgIzfou5/O4JELccWusOWy7F5BkoiFoor1+tG/CRd/Ng5Y
   pnWxLgyiwSWdCMQfH9Z4FCs6Vk95892O8zerqBUmEzghYFIyu1knI8CV8
   eo7DyEzGWzZEesz9YS62Um1dUdrlRPzX0LSUnLPA/75NnleirMLdSgxXm
   hyRgi2ooDlUbYab0mY4aGgtb+So+5dNNTRZ4rsBW7Fy4/pEO+XZdPYYmL
   IBzm/HFEBlzmbjiz51GDd5q5RYU4NXAMHheWAnFD8IU/L4CYNyao4EN+4
   LNqHz4FIegael3DukaebPusTn9u2aS9Tz6p1nT1+AcgV2fQ5ANiPo4hlv
   w==;
X-CSE-ConnectionGUID: t5gdzbcLS9Czxf6WAcUxCw==
X-CSE-MsgGUID: SqqOo118TgSKIauCzOBS9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6615264"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6615264"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 20:24:47 -0800
X-CSE-ConnectionGUID: kP5zakcdTVCC9sxwKbLdUA==
X-CSE-MsgGUID: mJEHTDbxQyu9phsuqr4PLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18835280"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa008.jf.intel.com with ESMTP; 21 Dec 2026 20:24:45 -0800
Date: Tue, 22 Dec 2026 12:11:04 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v7 3/7] x86/virt/tdx: Add extra memory to TDX module for
 the extensions
Message-ID: <ayn4WH2w3XVRMBoP@yilunxu-OptiPlex-7050>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-3-712075981c3c@linux.intel.com>
 <sashiko-outbox-281988@kernel.org>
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
In-Reply-To: <sashiko-outbox-281988@kernel.org>

On Mon, Dec 21, 2026 at 05:00:52PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] x86/virt/tdx: tdh_sys_mem_add() logs stale TDH.EXT.MEM.ADD leaf
>   name
> --
> 
> commit 07bf3300e582d0957ced9873dd2b6467c425414f
> Author: Xu Yilun <yilun.xu@linux.intel.com>
> 
> x86/virt/tdx: Add extra memory to TDX module for the extensions
> 
> This commit queries the TDX module for the memory required by module
> extensions, allocates a contiguous block of pages, and passes them to
> the module via the TDH_SYS_MEM_ADD SEAMCALL during initialization.
> 
> > diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> > index d65ca5af554da..4b02b215a4eb3 100644
> > --- a/arch/x86/virt/vmx/tdx/tdx.c
> > +++ b/arch/x86/virt/vmx/tdx/tdx.c
> > @@ -1210,6 +1210,140 @@ static __init int init_tdmrs(struct tdmr_info_list *tdmr_list)
> 
> [ ... ]
> 
> > +static __init int tdh_sys_mem_add(struct tdx_hpa_list *hpa_list,
> > +				  unsigned int nr_pages)
> > +{
> > +	struct tdx_module_args args = {
> > +		.rcx = to_hpa_list_info(hpa_list, nr_pages),
> > +	};
> > +	u64 ret;
> > +
> > +	do {
> > +		/*
> > +		 * The TDX module overwrites RCX to track progress when this
> > +		 * SEAMCALL leaf is interrupted. Use seamcall_ret() to save and
> > +		 * pass the updated value back on retry.
> > +		 */
> > +		ret = seamcall_ret(TDH_SYS_MEM_ADD, &args);
> > +	} while (ret == TDX_INTERRUPTED_RESUMABLE);
> > +
> > +	if (ret != TDX_SUCCESS) {
> > +		pr_err("TDH.EXT.MEM.ADD failed: 0x%016llx\n", ret);
> > +		return -EIO;
> > +	}
> 
> [Severity: Low]
> Should this pr_err() message say "TDH.SYS.MEM.ADD" instead of
> "TDH.EXT.MEM.ADD" to match the TDH_SYS_MEM_ADD leaf invoked above?

Yes, this is the one I missed. Will fix it.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com?part=3
> 
