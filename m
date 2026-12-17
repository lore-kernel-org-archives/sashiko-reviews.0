Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519809;
	b=EOr5GBVVg95x81siFIkS37g/d7LDpWYgCk+zzhbtBr3UMKTppEiIrAH/yhYrBd1y4j3A
	 CQ/Y7aMCB6dqbZOSa4U0N72aIjrLYolM9x6uYafaJYjskkhhxTc1rTYoHig4iamLtByMn
	 yoE3ODMfKxoBtk/71TTk/1O+DERUPjTIL21Lo+I4onU6YENuI7qpC6+W6bwSo/f1pYnov
	 rkRDP73xgli6/fytQDwIgWJRhm05e4YuELqhqJkS+RCkPSKK8PfWtKpCSxsZTYHRirEz3
	 OSppKKGynuc1uRg+Ivx+IbJcgjZBRD0EN8tPOy8rKzkW/9nXw+aKTaC7ztiaR2/jqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519809;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2xV4fcXBBuZNl/b4wyDsMB22CInOadNo2OxsNU4L1Qw=;
	b=XP8SL+8BL00ok6iM5A4wEr+Y72rL/MDknfjUdd2CUhabTKMHjfPuX16/578Oby29XIFD
	 Lc2UJwcpBpHhvIoxyFndNRhKRXUK+371pctgpm4Pai/E3ga19+8+uzX3XclJmxu6X3WhR
	 K97aL9DOvZIAecApC6BBCAn7RNCl63fNtmAnA6Tr/rnTB3j3LYCNNdGTc+aMusGO6KLcH
	 pzdvK/fwPvvyisMhk7KQg+sIS7hRnGBsyTdmPuoGCYduWjlTz2NU567Ig2ZIU0QjH99e5
	 LS8sAeiHgCQRkvgWhh3w2hzdpeL91J9QeYoyLTf7DnjQ65cLsgPbKsZQ5DiH6BPDRuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S0Y2ttVX;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3F7606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 15:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3F7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S0Y2ttVX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797519809; x=1829055809;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=2xV4fcXBBuZNl/b4wyDsMB22CInOadNo2OxsNU4L1Qw=;
  b=S0Y2ttVXb84+swVKDZ9nm5cJapzVLiW6nSYQnRZF2nSyzxU8E4xuuNaG
   B0esPn9TeEw2NtaYvRKByJvjECZ7MN5KappdzTaBUdt89LQZ1lvZt+H+h
   X9qEfb6rBLntZ681aucbD2Rnc+TcSdd23FpFbC6Sr6HphIhnPLTT5SiTo
   op/q9SNRa12NdJr69AI82Z/013GFg6E5wu+f+/JgtVRL66Ilb+OsTXRSN
   dvRmo9vDB10uogvZyrVYfQDUFTle1n9l8DOk6spkyXvJynNiKzbeePdq8
   t1IhSjp4f1LOkSQ27gHuNBJV6T/1CqVTRCQsfpkAr+QZ2s6bazyCRhLPF
   Q==;
X-CSE-ConnectionGUID: y0LBEkOhTBSpb9rCo2d3Ew==
X-CSE-MsgGUID: D0Gf6/moRn2DKdrNZQu3TQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6652135"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6652135"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 07:03:27 -0800
X-CSE-ConnectionGUID: HG030lf0T2CQqaHT0QoehA==
X-CSE-MsgGUID: phuDvNT5QS61RE2YPYON+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17628827"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.233]) ([10.245.245.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 07:03:26 -0800
Message-ID: <3a32c245-e26a-47f2-aea0-a9fe7ef28de8@intel.com>
Date: Thu, 17 Dec 2026 15:03:23 +0000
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
Subject: Re: [PATCH v2 2/6] drm/xe/dma-buf: keep non-p2p imported buffers in
 system memory
To: sashiko-reviews@lists.linux.dev, intel-xe@lists.freedesktop.org
References: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
 <20261217-drm-tip-v2-2-4a3602c36d82@intel.com>
 <sashiko-outbox-275430@kernel.org>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <sashiko-outbox-275430@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 14:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: BO stranded in TT after sticky reset while pinned
> - [Medium] drm/xe: xe_bo_reset_sticky_placement() fails to trigger
>    LR/fault rebind
> --
> 
> commit 864d42a034140563fa9cd489ab855944cca19b80
> Author: Matthew Auld <matthew.auld@intel.com>
> 
> drm/xe/dma-buf: keep non-p2p imported buffers in system memory
> 
> This commit adds a sticky XE_PL_TT placement bitmask to xe_bo so that
> buffers migrated to system memory for non-p2p dma-buf attachments stay in
> TT across subsequent validations until the last non-p2p attachment detaches.
> 
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9415
> 
>> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>> index 82a32259a7316..e9d1368ea118d 100644
>> --- a/drivers/gpu/drm/xe/xe_bo.c
>> +++ b/drivers/gpu/drm/xe/xe_bo.c
> 
> [ ... ]
> 
>> @@ -4150,7 +4187,70 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
> 
> [ ... ]
> 
>> +void xe_bo_reset_sticky_placement(struct xe_bo *bo, u8 mask)
>> +{
>> +	xe_bo_assert_held(bo);
>> +
>> +	if (!bo->sticky_tt)
>> +		return;
>> +
>> +	bo->sticky_tt &= ~mask;
>> +	if (!bo->sticky_tt && !xe_bo_is_pinned(bo) && bo->ttm.resource &&
>> +	    xe_bo_is_mem_type(bo, XE_PL_TT)) {
> 
> [Severity: Medium]
> Can gating drm_gpuvm_bo_evict() on !xe_bo_is_pinned(bo) leave a
> VRAM-preferred BO stranded in XE_PL_TT after a pin is released?
> 
> If a non-p2p importer maps the buffer and sets XE_BO_STICKY_TT_DMABUF,
> exporter submissions validate it in XE_PL_TT and clear vm_bo->evicted.
> If a P2P importer then pins the same dma-buf while the non-p2p attachment
> is still present, xe_dma_buf_pin() pins it in XE_PL_TT.  When the non-p2p
> importer later detaches, xe_bo_reset_sticky_placement() clears bo->sticky_tt
> to 0 but skips drm_gpuvm_bo_evict() because xe_bo_is_pinned(bo) is true.
> 
> When the P2P importer later unpins via xe_dma_buf_unpin() ->
> xe_bo_unpin_external(), pin_count drops to 0 without marking any
> drm_gpuvm_bo evicted, so the BO remains in system memory instead of
> migrating back to VRAM until an unrelated eviction occurs.  Marking
> non-fault-mode bindings evicted in xe_bo_unpin_external() when the last
> pin is dropped on a non-sticky VRAM-capable BO in XE_PL_TT would avoid
> this.
> 

Not sure if someone is really ever going to be live mixing dma-buf P2P 
(server CPU) and non-P2P usage with the same buffer, but also this is 
more of a pre-existing issue, where buffer moved to tt could be moved 
back. But okay, this should be easy enough to fix.

>> +		struct drm_gpuvm_bo *vm_bo;
>> +
>> +		drm_gem_for_each_gpuvm_bo(vm_bo, &bo->ttm.base) {
>> +			if (!xe_vm_in_fault_mode(gpuvm_to_vm(vm_bo->vm)))
>> +				drm_gpuvm_bo_evict(vm_bo, true);
>> +		}
>> +	}
>> +}
> 
> [Severity: Medium]
> Does this loop fail to migrate the BO back to VRAM for long-running
> preempt-fence and fault-mode VMs?
> 
> For LR preempt-fence VMs, xe_exec_ioctl() skips drm_gpuvm validation and
> xe_preempt_work_begin() returns early unless preempt fences are waiting.
> Because xe_bo_reset_sticky_placement() does not enable signaling on
> DMA_RESV_USAGE_BOOKKEEP fences like xe_bo_trigger_rebind() does, marking
> vm_bo->evicted alone does not wake preempt_rebind_work_func() to revalidate
> the BO back to VRAM.
> 
> Fault-mode VMs are also skipped here without invalidating their VMAs, so
> valid GPU PTEs pointing to XE_PL_TT installed while sticky_tt was set will
> not fault again and the BO stays in system memory indefinitely.

So I think this is saying there is maybe some edgcase where dma-buf 
becomes unattached but LR job was already running so there is no place 
to re-validate to more optimal VRAM. But it was already like that before 
AFAICT, since buffer would have also been moved to tt, even if not 
sticky. And trying to fix that up once the LR job is already running 
would have trade-offs. I think this is out-of-scope here.

> 

