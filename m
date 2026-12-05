Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796445729;
	b=u0iQGyFFswHVntfqa7Ci/WCsWSML+FIxyaXYK5o8gdu567FbY9Fnv5ZkZT/3vSgV7vpi
	 AAwDBUU7LIvm+30fKtWj5uLiJHhKp3IuTl5VGVgKf7z2FwSE7tRzvsLBqP33iEJNIwTo3
	 suz15hwVGtIyx9oCpXStibHuskZ6Bx4twez6bXhrZBYcvZJEREQ8u0OZ8GSj7Gq1SNiyq
	 Ng/pujuRy4XjRwMLxG49hnqIWwiDUJ5U96sRKKHlDze4f+B9431RLt9xb88aZHR0Vvj3X
	 900Ve6xbOxVQ7PWJR9lGqf58eA8SqeojVdsvgBcN1cVoeteiIgwUcnQiXJtWmfiMRVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796445729;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f/35umQTKWOF/oYIv/WToz39hGFQF++DaHJFh73boRU=;
	b=bxwgGP/yFzEjSBuaj9hnAag1I52Byvc13IRIi9RJzRgMf/bCDZCLXNGyBeLT3qI1tIgp
	 wPT4MyuSJ9++PVY0njOVZr9oNyd7Z1DOjvIps/Q2+2ceD3Qnhiw70IGsDLw8+jfnetd0v
	 MAA//b936okjpUBpWTrvoCF7FGhGhuBgGt43un+HWI5arOOwriKZL8Z+uvfcpBmcL+d+V
	 9LeiJ5duMEHXcDVUc/vMmTcQob4oal7JH5SbaJMOGS+ERLauR888zNeHjxkvMVh/wHIn4
	 NYEwXdxM+i//g4JM1svqHdAZ4K6F/GlzxXwZldy5PAkZoRoPXT/rM/fTEpipOMy5Ptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M8OPkzzB;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDFF606A32D
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 04:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDFF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M8OPkzzB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796445728; x=1827981728;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=f/35umQTKWOF/oYIv/WToz39hGFQF++DaHJFh73boRU=;
  b=M8OPkzzB5FA0tZwH07MTZP+c2mjgpPnEJbn87vJFDINeZyITW3xOFeNi
   U1XxH0qa0yg0RZTujtCgdhnMq6SvUTkV95fJVHf0Yfw0RqgHyV7jTe5jG
   dhmeKRnw8huFKQXKwmnfL0IzDEnUOZCtkgU0TjP+SbVwR9hiFJfXLNZPl
   NpXden8PV5X+uku8zgUGi7FPXE7rU8YJstiSU4yI3grXCwMmJCOjfB888
   Rf1AZ3qJ8AHePJzKQZIIkLhKxRNndNhF7ZxbeBcCLDS7msI3qD88dNQqB
   873rZ/xiy7bOWz4Y88ZAZZU6G8pghTOB0zFoXrC1p9AjWlBjelCLNG/LX
   A==;
X-CSE-ConnectionGUID: zowGOI3yQKCsDUkeq382Yw==
X-CSE-MsgGUID: dbObA+qmTTuApyRWSO0MUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5531946"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5531946"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 20:42:08 -0800
X-CSE-ConnectionGUID: a2QxJeZsROKW6UwDNKgRrQ==
X-CSE-MsgGUID: 5Vi538ezRASGvjGmQ/TiKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14796828"
Received: from hjeisenb-mobl.amr.corp.intel.com (HELO [10.246.162.21]) ([10.246.162.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 20:42:07 -0800
Message-ID: <72c66792-262c-4a7c-bba4-dc2ba00f6740@intel.com>
Date: Fri, 4 Dec 2026 22:42:06 -0600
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
Subject: Re: [PATCH 11/12] perf/x86/intel/uncore: Consolidate SKX, SNR and ICX
 PCI uncore ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-12-zide.chen@intel.com>
 <sashiko-outbox-251015@kernel.org>
Content-Language: en-US
From: "Chen, Zide" <zide.chen@intel.com>
In-Reply-To: <sashiko-outbox-251015@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/2026 9:53 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf/x86/intel/uncore: inaccurate prerequisite in commit message
>   rationale
> --
> 
> commit 61c1c6333811b4a38a88e98d376bc02052ac4e9e
> Author: Zide Chen <zide.chen@intel.com>
> 
> perf/x86/intel/uncore: Consolidate SKX, SNR and ICX PCI uncore ops
> 
> This commit switches the SKX UPI/M2M, SNR M2M and ICX UPI/M2M uncore
> types to ivbep_uncore_pci_ops and drops their custom init_box callbacks
> and ops structs.
> 
>> Now that snbep_uncore_pci_enable_event() programs the upper dword and
>> ivbep_uncore_pci_init_box() uses uncore_pci_box_ctl(), customized PCI
>> ops for SKX, SNR and ICX become redundant with ivbep_uncore_pci_ops.
> 
> [Severity: Low]
> Is the reference to snbep_uncore_pci_enable_event() accurate here?
> 
> All three removed ops structs (skx_upi_uncore_pci_ops,
> skx_m2m_uncore_pci_ops, and snr_m2m_uncore_pci_ops) already used
> snbep_uncore_pci_enable_event() before this change.
> 
> What eliminated the remaining difference with ivbep_uncore_pci_ops was
> moving the ctl_offs8 flag into struct intel_uncore_type in commit
> "perf/x86/intel/uncore: Replace CTL_OFFS8 box flag with type flag",
> together with ivbep_uncore_pci_init_box() using uncore_pci_box_ctl().
> 

You are right! The removed ops structs already shared
snbep_uncore_pci_enable_event() with ivbep_uncore_pci_ops. The reference
was an errant carryover from other patches in the series.

I will update the commit log in v2.
