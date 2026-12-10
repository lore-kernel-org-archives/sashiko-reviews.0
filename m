Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906979;
	b=AvUoInOQr2jEQvkOB1lF4BJzc59QdW7a9W15cw9H4g+x/ln7vAiml4GN7XC6FsLFG6pg
	 Puspo8YKZKIK6jnwRQWDq0wWoX18sCCcbKA3y8JI2rqsLc5qd/XkBQzbOju+T/73ew0Jv
	 0eKN0uDfWbIHRAqrPIM5qCM7h65sLU4CNlOxVv8w4k17Y669Hx8B36qrYEOL+awTB9VOc
	 OHOeQ9DDc7mYtXBh3EtUr/S/4ogznXgDLxAnsI3kGmdIzoKdRnD57yALpM0WLCSZoNWJw
	 FR4FbZxaI974pbmjPVLCpg15ChVOxR4HvtfD+Dl1uISCVJj4TDZzhQRxA0yyNNwvmfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906979;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SD0BxD6K+TIaOaHiURNn+ziAenYc7RTOOJg/ClE+HyU=;
	b=UJruizo/M3/uGUHLwIc1YtyEzr1K8L4PitrXHCNvD7IVdSUcflGQGcRIRLHgvvXKqZbS
	 cpz2koycEgbRwkuD3Xyasesb/Yz1hD++tfs8gmfAs8NqKg0V9sJroIrZ2SLKrjTeePuVr
	 K8DLLPuKAUbMfmIlx2YabeTKaJaMX2c6BM+H9ue+Q9nSNYPGgYi4qtekpz1iusTNfkG0U
	 h0JPbC6pORPsOcX46k9dl4w2wtqSyfnQy3y0eesZN0wDd/G+Edm2o3fo5WmpYOUB57Eb3
	 vipAoqZKYpLOtRNw5QlgY3H0aOyJjJOWcA00G3c6Qm/gEfo+hAGMz/sW0beH9cRrXaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cFudUga5;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A696C606A325
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 12:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A696C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cFudUga5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796906980; x=1828442980;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=SD0BxD6K+TIaOaHiURNn+ziAenYc7RTOOJg/ClE+HyU=;
  b=cFudUga59dNmku0Y++Xg8262sQJi+o4Cu5NcIuKP1MSY4XiAPnJmcpUn
   q/fKf+1edXFfVR6PtnrQKoRbbmhZ4vjSxzP9xq++x2+k2ESfvZV6aA+Tu
   VzNMwYBhSQurIbEZk8Gj0HxDVmuuiJTABuZm8XNlNzefYOAIsSgSIE3uc
   T0KnnHjAmqRcUltm1XSIr4h1d3YckcG6Y4z98gZW1/05kV4Wbkj+rETQB
   tvEXZj5SUPIvkgVeJ5/ZSSeMSDuoOj85S4e5YyEGPRVDmaCj5Oo6pN3Wz
   b6UcvA28PbdFJ4kx1ja245awslcRF7CGV1jIlgzNv9dKJUc4o+tKzVKBK
   w==;
X-CSE-ConnectionGUID: mCG7z+LiQ2GZ59TeVJql0g==
X-CSE-MsgGUID: R39BwateQGunHqXk+ESQKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5881187"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5881187"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:49:38 -0800
X-CSE-ConnectionGUID: Vr+NOfFoRoOQLfewV2TMYA==
X-CSE-MsgGUID: LmKoCb1yTVCjWh/UpgloJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15468402"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [10.245.244.3]) ([10.245.244.3])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:47:55 -0800
Message-ID: <0eee5fea-23c3-419f-ad90-5d7ef3a180fe@intel.com>
Date: Thu, 10 Dec 2026 12:47:54 +0000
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
Subject: Re: [PATCH] drm/xe/vm: destroy BO VMAs synchronously on unbind
To: sashiko-reviews@lists.linux.dev, intel-xe@lists.freedesktop.org
References: <20261210-xe-sync-bo-vma-destroy-v1-1-d87d6b4f8afd@intel.com>
 <sashiko-outbox-260976@kernel.org>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <sashiko-outbox-260976@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 10/12/2026 12:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe/vm: vm->lock contention and TTM workqueue saturation
>    on BO unbind
> - [Low] drm/xe/vm: missing Fixes trailer for BO VMA destruction race fix
> --
> 
> commit 18037155ea589a8d5c3103601b4c2a1d0c9ee033
> Author: Matthew Auld <matthew.auld@intel.com>
> 
>> drm/xe/vm: destroy BO VMAs synchronously on unbind
>>
>> In vm_bind_ioctl_ops_fini(), unbinding a BO VMA attaches two callbacks to
>> the unbind dma-fence that execute on separate workqueues: vma_destroy_cb()
>> queues xe_vma_destroy_late() onto xe_destroy_wq, while user_fence_cb()
>> queues user_fence_worker() onto xe->ordered_wq (and syncobj out-syncs
>> signal directly from the fence callback). When userspace unmaps a BO,
>> waits on the out-sync, closes the GEM handle, and queries VRAM usage, the
>> two paths race:
>>
>>    CPU0 (user / ordered_wq)             CPU1 (xe_destroy_wq)
>>    ------------------------             --------------------
>>    /* unbind fence signals */
>>    user_fence_worker()
>>      /* signal */
>>    DRM_IOCTL_XE_WAIT_USER_FENCE returns
>>    DRM_IOCTL_GEM_CLOSE
>>      xe_bo_put(bo) /* kref 2 -> 1 */
>>    DRM_XE_DEVICE_QUERY_MEM_REGIONS
>>      /* BO still counted in used */
>>                                         vma_destroy_work_func()
>>                                           xe_vma_destroy_late()
>>                                             xe_bo_put(bo) /* kref 1 -> 0 */
>>
>> As a result, DRM_XE_DEVICE_QUERY_MEM_REGIONS intermittently reports
>> freed BOs as still occupying VRAM after GEM_CLOSE has returned.
>>
>> It doesn't look like we need the extra indirection and can destroy
>> BO VMAs synchronously, deferring only non-BO VMAs onto the unbind
>> fence. BO VMAs already have the fences attached to their dma_resv
>> by xe_pt_update_ops_run(), so TTM already keeps the backing store
>> alive until the GPU is done, while dropping the VMA's BO reference
>> upfront allows GEM_CLOSE to release the VRAM when the unbind fence has
>> signalled, giving more reliable VRAM usage reporting, especially for
>> single-process workloads.
>>
>> Alternative idea is some kind of extra flush when querying
>> DRM_XE_DEVICE_QUERY_MEM_REGIONS.
>>
>> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
>> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Cc: Arvind Yadav <arvind.yadav@intel.com>
> 
> [Severity: Low]
> This looks like a fix for a BO VMA destruction race present since the
> initial driver import.  Should this include:
> 
>    Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> 
>> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
>> index c774804ca5567..29b50eb30eb79 100644
>> --- a/drivers/gpu/drm/xe/xe_vm.c
>> +++ b/drivers/gpu/drm/xe/xe_vm.c
>> @@ -1368,7 +1368,14 @@ static void xe_vma_destroy(struct xe_vma *vma, struct dma_fence *fence)
>>   	}
>>   
>>   	xe_vm_assert_held(vm);
>> -	if (fence) {
>> +	/*
>> +	 * BO VMAs already have the unbind / TLB-invalidation fence(s) attached
>> +	 * to the BO's dma_resv, so TTM will keep the backing store alive until
>> +	 * the GPU is done. Destroy BO VMAs synchronously so the VMA's BO
>> +	 * reference does not race with userspace waiting on the unbind fence
>> +	 * and calling GEM_CLOSE.
>> +	 */
>> +	if (fence && !bo) {
>>   		int ret = dma_fence_add_callback(fence, &vma->destroy_cb,
>>   						 vma_destroy_cb);
> 
> [Severity: Medium]
> Can destroying BO VMAs synchronously here regress vm->lock contention
> and saturate the device-wide TTM workqueue?
> 
> When userspace closes a GEM handle before unbinding, the VMA holds the
> last BO reference.  Calling xe_vma_destroy_late() -> xe_bo_put() here
> drops VM-private BOs to kref 0 under vm->lock in write mode, and
> external BOs hit 0 in drm_exec_fini() under the same write lock.
> 
> In a VM_BIND batch unmapping many such BOs, ttm_bo_release() runs per
> BO under vm->lock in write mode, running ttm_bo_individualize_resv()
> and taking bdev->lru_lock and drm_vma_offset_remove().  That stalls
> concurrent xe_exec_ioctl() submissions and pagefaults on the VM.

Maybe, but we already do a bo_put() directly here, if the fence has 
signalled, so not super convinced this is a big deal. If this is a 
concern we could maybe check if the bo has been closed? For the case we 
case about the unbind out-fence is waited on before the close, followed 
by querying the VRAM stats.

> 
> Because xe_bo_put() now runs before the in-flight unbind fence signals,
> dma_resv_test_signaled() in ttm_bo_release() returns false and queues
> ttm_bo_delayed_delete() onto bdev->wq, where each worker blocks in
> dma_resv_wait_timeout().
> 
> Since ttm_device_init() creates bdev->wq with max_active = 16 for the
> entire device, unmapping 16 or more closed-handle BOs behind active GPU
> work saturates bdev->wq and starves BO cleanup across all VMs.

bdev->wq flow is specifically for object destruction, so not sure we 
really need some intermediate queue in the middle.

> 

