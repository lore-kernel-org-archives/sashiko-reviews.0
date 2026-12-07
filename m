Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636951;
	b=xGk05/FIqCQn/Ty2lL3yIkyK9kGXMhpzYdEtxE0gU9VI2OCSR6RtClCYEuMKh0Vj0q+1
	 OZ7eMfKH46y6zw74X1QJelPSwBy9tsElCl0g1910I8gVBD+P/vrfF3C9W1ChJdcsmhTuy
	 QHJTyg9BdHNkUSxgDJTPXlCvM+XPeFsWUoya0FvyhUgTjk+qEAixr+kfMdjNQLFHwglTQ
	 yBFqGocugf9Hhfoo5ZlwW3E37H2vp9oB3KLSglXRXrkF5BRSA5wADc/pRVy6XzTxFC8rr
	 7QFDi+fiaNCADlVJt8tAE9vf5i7aGUxkvUeRhvNc2u28UpG7Wno/qJNdbQRTTvTuBFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636951;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=M6QW6HiOB7xRBoY+xMUAgdK4m+Gmp5TQQgNYkJ6GUK4=;
	b=CbAMUf55Y88k8NhunQYhMqhtxA1Bwf3//ICavuXmwkrtJntP1+wtTRLPFelfmGHFfehT
	 yl4vzTB2FP5V7PFq3qvGHUQh6yh83ryB7N/pQfA1U8auMdY9uMG5pLMsdmwKTjsByCQvD
	 v/Hb7ZeWtZWFgiMAzCr90FKeD4KIJk38a1gSA953Vggl1nMHKuuvmfQhVcuvBRMW66lCq
	 xQe7BuWEkJ26QBoCcw/GEzd5mY3NjtuxX9gKRNoM3w6rAF2SjisQWrn6mwiCplWvHYqah
	 eOH7nfLuUKVj+J3b/XYtisYyVI7nyXewn2b/bnXfxBGqQv7s6TmFnXMplErI7liJz8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IVa1RPZP;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0782606A683
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 09:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0782606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IVa1RPZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796636951; x=1828172951;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=M6QW6HiOB7xRBoY+xMUAgdK4m+Gmp5TQQgNYkJ6GUK4=;
  b=IVa1RPZPRoUPx/b3lYeyTh9bqj/FgHit4fG5b+nbYsfC/BEU7le1suk/
   NeFHUXdfsIoy1HUzK6ZyB4kTlSuwedSe0p3cJyf0BAHGBfukXOu74OVq4
   W0izJzgocJO/K2gTU44ApA3kdX20S9HzXnsuP4e8Ivk8XipPmEwrF2Sa5
   wAg4/u4c2I7pawpVrm9P0wn3FETGd5GTXYWTUW60E1gF63Ce6A89VjLUe
   w9OO61ErJSfC90JR9g0FdqVLWiaRgAz3z/HQ+zl/SQMpWIOVChK1U/JBy
   G9fYv4H3OgpXUWEfuvBelaPTPGgS9KLCSt1uCE36pkEmbsDRx3PwIQmvB
   A==;
X-CSE-ConnectionGUID: b04RyD4aS5iTsh8Q98Pu0A==
X-CSE-MsgGUID: 5QR/rtStQiOajmeJdsVnzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5466407"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5466407"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:49:11 -0800
X-CSE-ConnectionGUID: UZrV9Qi7Q0uY+/9B5ql8+Q==
X-CSE-MsgGUID: Jsb3Tp5rRea8b4+dY/63xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14952161"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa007.fm.intel.com with ESMTP; 07 Dec 2026 01:49:09 -0800
Date: Mon, 7 Dec 2026 17:37:32 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: Peter Fang <peter.fang@intel.com>, kvm@vger.kernel.org
Subject: Re: [PATCH v3 7/8] x86/virt/tdx: Enable the quoting extension
Message-ID: <axZ+XDsUQmdH/Y/q@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-8-peter.fang@intel.com>
 <sashiko-outbox-250464@kernel.org>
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
In-Reply-To: <sashiko-outbox-250464@kernel.org>

> [Severity: Medium]
> Does tdx_ext_mem_setup() need to flush dirty KeyID-0 cachelines before
> passing newly allocated extension pages to TDH_EXT_MEM_ADD?
> 
> Enabling TDX_FEATURES0_QUOTE makes ext.required_pages non-zero, activating
> tdx_ext_mem_setup() after config_global_keyid()'s wbinvd_on_all_cpus().
> It allocates fresh pages with alloc_contig_pages() and passes them to
> tdx_ext_mem_add() without clflush_cache_range() or wbinvd_on_all_cpus().
> 
> Both config_global_keyid() and tdx_clflush_page() flush KeyID-0 cachelines
> because hardware does not guarantee coherency across KeyIDs.  Unless

This is not the case anymore.  The flush turned out to not be needed by the
final TDX HW. A patch is fixing the historical misunderstanding:

https://lore.kernel.org/all/20261015191710.3632302-1-rick.p.edgecombe@intel.com/

> TDH_EXT_MEM_ADD flushes them internally, later writeback of dirty KeyID-0
> cachelines could corrupt encrypted extension memory or trigger #MC.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261204182022.324230-1-peter.fang@intel.com?part=7
> 
