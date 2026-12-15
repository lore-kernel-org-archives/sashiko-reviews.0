Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366907;
	b=NNNpSsLmc5YCqnXCAFhltTznIphSEGn9i2xsIw+hkmelUiBp5MnfOYRrkgBbQnYGcRRQ
	 Yep5EklQtK2OAQBHD65Jrf6um7TLettVnRTjaB5jaCJvSa6W0v4TV5BHCce8Px3lVmvHj
	 LB9qkYqcvrFfKr8+OzSeS25rapHMXcQuoISJ255SIPuewmvWAc0Ijro2KXbfcxUdFg9DS
	 bhUq7xCP2owiSm7pE3mViEiA9HfIPSAANnvCeGF2kRwotcNNdLA3aeCqr/B//V5Av81XC
	 nhXOB1u073ukKUKd078aGFpDZ+AnmF0PkRyePdHyYGn3DpLWMd9akhKWCVhXEYj0xFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366907;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0IFlTP0pGWXY/GuqkawHAojNY5OWrBvSJlMMLtq5kdM=;
	b=PtzTxpu62iRNZnERhhat8PMIjKij5shLUFxF8M4mdeQV6ywZb1Jg25xMShKP3fvKtiXq
	 EB2O1eTDT5ocfZ6k7LW49I0hU/3QIZa4CkePCrrreeWSSmkXXQFgJ3k4fy0zp3sxx70XF
	 LBB9zZRLL8TAdXMw+1hu6I5Pe6bmdGOxcd3f/OaXyuEZ+h23uhyZZYB/Ff1S3NRthsFy1
	 nRJt4tvbbIk0I/I5kDsiP1spfC8FWRt2qc/uizPl5TRhJx0simstd36U/w/zpruek7xeT
	 FG67opo0HMITZmnlhM/8oRsU1n/uh3gfWj/XFk+tQ+Pl9yf53sVniIVs81ZM/vuHFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UnDYRii1;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31B6606A33D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 20:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31B6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UnDYRii1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797366904; x=1828902904;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=0IFlTP0pGWXY/GuqkawHAojNY5OWrBvSJlMMLtq5kdM=;
  b=UnDYRii1cOOKB7J/2jt2Q/Pp1IawYC2C/+OGAhRG5ji3303BBga6ymzE
   FNyXq7aCCAXMVP6dkXw6rTnKM6qT2v9i2nzaLTJCKrJ6zWspmHaSHjwrD
   w5LHfT3m1mFDMx8BrJpFPHFSDGu6Gn8yswpzyRuuZFZVWBV9hmTIWp7xc
   4VcIxBgHQL1FMr6+mhZ1fLIpIzOGWpJQa2f1x9F8VQqi+07AoMnnWeZf+
   OiMiom3uS4aGnEkwJQvBkX6WavrIctbtuCkR5vbBdT1tOaeio+K09C3xT
   lIv44xNDTDOcFKRvL56iqepa2CJtdTSgpKEWjK6MRKXcjUlBQFqKqxRxU
   g==;
X-CSE-ConnectionGUID: 9/RnJNBfQdGaFXxQ7wClLA==
X-CSE-MsgGUID: DNooDU6bTza+Fmr6AYXF5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6362212"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6362212"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 12:35:03 -0800
X-CSE-ConnectionGUID: uTcbzyi6RWCtFaj4y5tQsQ==
X-CSE-MsgGUID: CAtbZq7zStybSTuH0jhg7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="16919563"
Received: from soc-cp83kr3.clients.intel.com (HELO [10.122.184.203]) ([10.122.184.203])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 12:35:03 -0800
Message-ID: <f11d9017-c6c9-4925-950f-290046599e1e@intel.com>
Date: Tue, 15 Dec 2026 14:35:01 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/14] perf/x86/intel/uncore: Program upper dword in
 generic ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261215193523.985078-1-zide.chen@intel.com>
 <20261215193523.985078-9-zide.chen@intel.com>
 <sashiko-outbox-271411@kernel.org>
Content-Language: en-US
From: "Chen, Zide" <zide.chen@intel.com>
In-Reply-To: <sashiko-outbox-271411@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/2026 1:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf/x86/intel/uncore: missing Fixes trailers for MMIO
>   upper-dword truncation
> --
> 
> commit 79809a662badc99a3574e5cb7f24b6b23f0714a7
> Author: Zide Chen <zide.chen@intel.com>
> 
>> perf/x86/intel/uncore: Program upper dword in generic ops
>>
>> Generic MMIO and PCI {enable,disable}_event() callbacks only write to
>> the lower 32 bits of counter control registers, truncating DMR MMIO
>> events that use config bits 32 and up, and forcing extra custom ops
>> on other types that support 64-bit registers.
>>
>> Add uncore_box_has_ext_event_ctl() to check whether a box supports
>> upper control dwords: event_mask_ext indicates that the type supports
>> it, while ctl_offs8 serves as a safety guard against clobbering
>> neighboring registers on 4-byte stride units.
>>
>> Add uncore_{pci,mmio}_{write,clear}_event_ctl() helpers and use them
>> in the generic PCI and MMIO ops to safely write and clear the upper 32
>> bits. Fixed counters keep the plain 32-bit clear in the MMIO disable
>> path, mirroring the fixed counter special case in the MMIO enable path.
>>
>> This fixes the truncation on DMR MMIO, allows custom ops like
>> spr_uncore_pci_ops to be dropped, and handles 64-bit control registers
>> in a generic way for any type that sets both ctl_offs8 and event_mask_ext.
>>
>> Signed-off-by: Zide Chen <zide.chen@intel.com>
>> Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
> 
> [Severity: Low]
> This fixes upper-dword truncation for DMR and SPR/EMR/GNR CXL MMIO uncore
> PMU types that set event_mask_ext while using the 32-bit generic MMIO
> enable callback.  Should this include:
> 
>   Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
>   Fixes: 66e2075426f3 ("perf/x86/intel/uncore: Add CBB PMON support for Diamond Rapids")
>   Fixes: f8a86a9bb5f7 ("perf/x86/intel/uncore: Support HBM and CXL PMON counters")

Fixes: tags are not intended here. This patch is infrastructure
enablement to make generic discovery helpers capable of 64-bit writes,
not a standalone bug fix.

The actual fixes are already tagged in Patch 05 (DMR stride) and Patch
14 (DMR threshold). Furthermore, this patch depends on Patch 04
(ctl_offs8) and Patch 05, so tagging it with Fixes would break stable
backports.
