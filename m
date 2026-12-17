Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509196;
	b=QGD0c4j5BfZ6mqyNWm0lDVf+TfdzpFFnB2CZD+TA3Qo8FwToIL5sAzGAJA/5zpAQeJZI
	 J6CHe5O5CQ6hcmgTERzt9P2ElRhhdcp8qYZJ+Du/tuvnI523P8JYsd1xoYmXcVFZW6q+5
	 APmd/Q2z7TL3KmjlBUECbwa2wpcXiv/5uHfUYtSIsmrJQV0sz+0lKLMerpf9xGyGR4bN3
	 Mpc1jvdFgvDZNN4eHC7ecNp0DtWWU8I6Hh5hQ4p7Fkjvg+RAdJqYHc5/jo+xLNZa18hZf
	 BBdYLYMi3g77nCrdMkQqw/EG/JhWKW4J28aU8FozbiwCoWho9bVpg+IwpqKJmIeW+PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509196;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dY8He5EwdweOsTT5pUmDSzIANTKSpk3FFr/btGG3PXk=;
	b=CPXEOWN90B3pixU8j82rs137SuPk9lEuNSmxios/HutIE3W6KjEIaePnw5Ng0B+aB8ya
	 VVsInt0WfxSctW1iYOPjhS/0YRbiCv06y0/VZhtkBsXayn+ZH0GivMTA4YWiQjbYsnNgN
	 xOU5tpFrG0XoTzhLTYJ4t04EXAbNA38zJMIl2BUAaeXvwtY35Kmi9fLrz5y2K6WI+Cra3
	 wJ5os3KLyaPQ56I6e88akCneNJIFRrNW8GRC/bcmvczzpEGXKliBUKqlkoRS54QdNbzS3
	 HByfyyEWAOJOnFw3iZ6JfXh7qlg40Uf1MTHKBDRIwXUyUF5GmzNTOPmNNxTixJeam4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CN9goIS8;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5F6606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 12:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CN9goIS8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797509195; x=1829045195;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=dY8He5EwdweOsTT5pUmDSzIANTKSpk3FFr/btGG3PXk=;
  b=CN9goIS8KHRit3Jf2iWfWD5N9Pqe8BoTbNpGXjT5Oq4JlxYIRvxg7pnf
   +eKMzVe9lj5M7D3mnsWa6sE+isVOb8TmdZ5OGluXt/PtuBCMiJK6v2H4p
   /0t6JFQpa7cejaWBwE1H7aFad2vac8IJJAHmAQ9dmD4o+3hXwcfBR6p3H
   gF73GOhuM98j7JGO/eWQvRuJo1JoWo5rHupQYXLWdjDY/rjS6jBD3nc+M
   LPYc0lk4H6XwpqWZ1+zFMUXjThqI3G7YMlDpqxz4ILhdqBuKATJ4H9YyI
   ylPtPpdmu4oVr4mwscvAOIQh5bsoUyBETNTqfd0xSOPaIlBMGra1Yg28i
   A==;
X-CSE-ConnectionGUID: p9vOJpIYRLS/swUh9HJfZg==
X-CSE-MsgGUID: oLJZg0IuTueRNcNPNugf8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6492343"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6492343"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:06:34 -0800
X-CSE-ConnectionGUID: pdfLl0nTRiSueBfDCCEPPw==
X-CSE-MsgGUID: buUXnayNR/uf9iSz8IkG4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17594853"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.233]) ([10.245.245.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:06:33 -0800
Message-ID: <d6d0864c-c235-4fe6-96e9-4d75d732cea0@intel.com>
Date: Thu, 17 Dec 2026 12:06:31 +0000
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
Subject: Re: [PATCH 3/6] drm/xe/vm: make PREFETCH to TT sticky
To: sashiko-reviews@lists.linux.dev, intel-xe@lists.freedesktop.org
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-3-0c580467a11d@intel.com>
 <sashiko-outbox-274079@kernel.org>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <sashiko-outbox-274079@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 22:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: shared bo->sticky_tt clobbered by xe_dma_buf_detach()
>    after TT prefetch
> - [Medium] drm/xe/vm: bo->sticky_tt not rolled back on VM_BIND error
>    unwind
> It also noticed 1 related pre-existing issue this patch does not
> introduce:
> - [Critical] drm/xe: out-of-bounds array access in op_lock_and_prep()
>    [1]
> --
> 
> commit bfbdfc6a3d764444fc1d4ec2f91fda988539da95
> Author: Matthew Auld <matthew.auld@intel.com>
> 
> drm/xe/vm: make PREFETCH to TT sticky
> 
> This commit updates op_lock_and_prep() to call xe_bo_migrate_tt_sticky()
> when handling DRM_GPUVA_OP_PREFETCH targeting XE_PL_TT, so prefetched
> buffers remain in system memory across subsequent validations.
> 
>> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
>> index c774804ca5567..01f61bd863369 100644
>> --- a/drivers/gpu/drm/xe/xe_vm.c
>> +++ b/drivers/gpu/drm/xe/xe_vm.c
>> @@ -3517,7 +3517,10 @@ static int op_lock_and_prep(struct drm_exec *exec, struct xe_vm *vm,
>>   				mem_type = region_to_mem_type[region];
>>   			}
> 
> [Severity: Critical]
> This problem wasn't introduced by this patch, but can
> region_to_mem_type[region] read out of bounds [1]?
> 
> Earlier in op_lock_and_prep(), the assertion checks
> region <= ARRAY_SIZE(region_to_mem_type) instead of using strict less-than.
> If userspace passes a region equal to ARRAY_SIZE(region_to_mem_type), the
> check passes and region_to_mem_type[region] reads one element past the end
> of the array, passing a garbage mem_type to xe_bo_migrate().

This is fixed in patch 6. Will try to address the below issues.

> 
>>   
>> -			err = xe_bo_migrate(bo, mem_type, NULL, exec);
>> +			if (mem_type == XE_PL_TT)
>> +				err = xe_bo_migrate_tt_sticky(bo, NULL, exec);
>> +			else
>> +				err = xe_bo_migrate(bo, mem_type, NULL, exec);
> 
> [Severity: Medium]
> Can xe_dma_buf_detach() clobber bo->sticky_tt after a PREFETCH to XE_PL_TT?
> 
> bo->sticky_tt is a single boolean now shared between non-p2p dma-buf
> attachments and DRM_XE_VM_BIND_OP_PREFETCH.  If an exported VRAM+TT BO is
> prefetched to XE_PL_TT and a non-p2p dma-buf importer later detaches,
> xe_dma_buf_detach() sees no remaining non-p2p attachments and calls
> xe_bo_reset_sticky_placement(bo), clearing bo->sticky_tt.
> 
> This can also race when the detach happens concurrently, because
> dma_buf_detach() drops dmabuf->resv before calling xe_dma_buf_detach():
> 
> CPU0                              CPU1
> dma_buf_detach()
>    dma_resv_lock(dmabuf->resv)
>    list_del(&attach->node)
>    dma_resv_unlock(dmabuf->resv)
>                                    op_lock_and_prep()
>                                      ...
>                                      xe_bo_migrate_tt_sticky(bo, ...)
>                                        bo->sticky_tt = true
>    xe_dma_buf_detach()
>      dma_resv_lock(dmabuf->resv)
>      xe_bo_reset_sticky_placement(bo)  <-- clears bo->sticky_tt
> 
> On the next xe_bo_validate(), TTM falls back to bo->placement and migrates
> the BO back to VRAM, undoing the prefetch.  Tracking dma-buf and prefetch
> sticky ownership with separate flags, so xe_dma_buf_detach() clears only
> its own bit, would avoid this.
> 
> [Severity: Medium]
> Is bo->sticky_tt left set if the VM_BIND ioctl fails and unwinds?
> 
> op_lock_and_prep() sets bo->sticky_tt before later ops in vops->list and
> ops_execute() have succeeded.  If a subsequent op in an array of binds fails
> or ops_execute() returns an error, xe_vma_op_unwind() does nothing for
> DRM_GPUVA_OP_PREFETCH and never restores bo->sticky_tt.
> 
> A failed DRM_IOCTL_XE_VM_BIND then leaves bo->sticky_tt set on earlier BOs,
> keeping them in system memory across future exec validations instead of
> returning to VRAM.  Setting bo->sticky_tt at commit time (e.g. in
> vm_bind_ioctl_ops_fini()) or rolling it back on unwind would avoid this.
> 
> [1] https://sashiko.dev/#/bug/linux-154f4d89-4be6-49da-8a41-d8c96b12998b
> 

