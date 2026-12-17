Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520647;
	b=lF4122jG0exZg/mhnPL+LAIS6XFdg/p5ds+TGNCe0FbCggBcc4LROusI5g1h8qc6Y0iU
	 xoBcF8FLvhxX2FIOJs5GmiQVh750BdBOyOydaxqs9f8S/2JBXp6KZTy8EwtvjjvbrvY0R
	 5ZmAYwNuYpxs10FNXg/ish35i0C+Zrjo3aEisINNLq9PAKJUEnFXO51CmCz+gdLecEvmu
	 gGMZE32QcHmA6CsW4qxeKtdAvWrCDvwvtbkcAFuNRkW5O3hzEVKK+lhB3l+4+37x0LVQz
	 BaxojnUzsoSBLwurnZZNdjSLuJBWlw01z761A0rp6CekXVEuPvWjNPLa+Mh3N268ZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520647;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hgyRvT2wAHoSh6yjpHeg14Kcrx4JUggDG7ph+PqEXeM=;
	b=RFnFJay0vxZWjMmA/VjCndiPCgl6GXfc2NgiyxPsvjcs/wi1YqrRlsKBp9XmK5/5DjMc
	 7wUqxfLN9AigAv9M1haVJY/OiT90Ypaxz6IgOupKLmWcDx2cRtFiMTkzt0uGf1Nlq+Nxi
	 L4ufI/rOY9EORxLrEFnicCFg7/H+9QvWM44+GODhBinZ9sO28wm0jNp3wxJtQAceIPnNx
	 3zLqtorFsRBnB/Kelk3wNvPHtpYWtXK5kp+avVLWApoAXOOXgEwx5GXqvcpJYkXmcLmZg
	 cOpw1S2geKGKaeJ999n7YbhWB+m+OrXCFFesBi9P8sTnTN7WGIgPaDpw1sZT1d4Tb7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EIeeaPBh;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D99606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 15:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EIeeaPBh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797520647; x=1829056647;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=hgyRvT2wAHoSh6yjpHeg14Kcrx4JUggDG7ph+PqEXeM=;
  b=EIeeaPBhyZwXNw4X2Mlw2zOwr5iG99Bvjt3QkyPNHBttHhgcx9XPoEF+
   e5C2lOxakS6sqFx/f/ugjujVQLUzRk35n5fTfboD9qcT/HTM7VBYd5ur/
   8m85td7D37mobGWeLhAsVS84kuGEGLQ46AlQUqYRm2Ve7UHdk/GG/AYtg
   E0uHUt7DN5WRcE403mMIVb7zl5A5EzdLuRe7zHAqxkcH9iUFZvbtwzWEN
   uD0AbiMp5S9MCc6W5epCgkKcndHLijOBR5obgEKksJBe6+EG5SVxkPY7A
   eFqwshtXNbosIjjNqZIkwRWkjDLOKIyMLEmlc7/J4FRv0chIkJE5bQH9n
   Q==;
X-CSE-ConnectionGUID: 0eG4gHoJTTmVE7h6hmK5Ew==
X-CSE-MsgGUID: IJiXZUIMQq6lesY7JaR2FA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654196"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654196"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 07:17:26 -0800
X-CSE-ConnectionGUID: EExdNgA0TE26KgYQf5Z7wQ==
X-CSE-MsgGUID: gECbyml7SAmvimAK+GBiGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17631921"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.233]) ([10.245.245.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 07:17:24 -0800
Message-ID: <4638c65e-dfbf-44ed-885b-ad23b9c75495@intel.com>
Date: Thu, 17 Dec 2026 15:17:21 +0000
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
Subject: Re: [PATCH v2 3/6] drm/xe/vm: make PREFETCH to TT sticky
To: sashiko-reviews@lists.linux.dev, intel-xe@lists.freedesktop.org
References: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
 <20261217-drm-tip-v2-3-4a3602c36d82@intel.com>
 <sashiko-outbox-275453@kernel.org>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <sashiko-outbox-275453@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 14:12, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/xe: multi-op VM_BIND unwind drops pre-existing sticky TT
>    prefetch
> --
> 
> commit 9358c31db9e6f372a690d7422a322e97bcd97002
> Author: Matthew Auld <matthew.auld@intel.com>
> 
> drm/xe/vm: make PREFETCH to TT sticky
> 
> This commit switches XE_PL_TT prefetches in op_lock_and_prep() to use
> xe_bo_migrate_tt_sticky() with a new XE_BO_STICKY_TT_PREFETCH flag so
> prefetched BOs stay in system memory across validations, and unwinds
> newly set prefetch stickiness if the VM_BIND fails or retries.
> 
>> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
>> index c774804ca5567..c2df8ad29f63f 100644
>> --- a/drivers/gpu/drm/xe/xe_vm.c
>> +++ b/drivers/gpu/drm/xe/xe_vm.c
>> @@ -3517,7 +3517,19 @@ static int op_lock_and_prep(struct drm_exec *exec, struct xe_vm *vm,
>>   				mem_type = region_to_mem_type[region];
>>   			}
>>   
>> -			err = xe_bo_migrate(bo, mem_type, NULL, exec);
>> +			if (mem_type == XE_PL_TT) {
>> +				bool had_sticky = bo->sticky_tt &
>> +						  XE_BO_STICKY_TT_PREFETCH;
>> +
>> +				err = xe_bo_migrate_tt_sticky(bo,
>> +							      XE_BO_STICKY_TT_PREFETCH,
>> +							      NULL, exec);
>> +				if (!err && !had_sticky &&
>> +				    (bo->sticky_tt & XE_BO_STICKY_TT_PREFETCH))
>> +					op->flags |= XE_VMA_OP_PREFETCH_STICKY_TT;
>> +			} else {
>> +				err = xe_bo_migrate(bo, mem_type, NULL, exec);
>> +			}
>>   		}
>>   		break;
>>   	}
> 
> [Severity: Low]
> Can a failed multi-op VM_BIND drop a BO's pre-existing
> XE_BO_STICKY_TT_PREFETCH bit here?
> 
> If a BO already has XE_BO_STICKY_TT_PREFETCH set, a VRAM prefetch op
> calls xe_bo_migrate() and clears bo->sticky_tt before the transaction
> commits.  A later TT prefetch op in the same VM_BIND then sees
> had_sticky as false and sets XE_VMA_OP_PREFETCH_STICKY_TT.
> 
> When a subsequent op or ops_execute() fails,
> vm_bind_ioctl_ops_unwind_prefetch() calls xe_bo_reset_sticky_placement(),
> stripping the pre-existing sticky bit and marking non-fault-mode GPUVM
> bindings evicted so the next submission moves the BO back to VRAM.
> 
> Even without a second TT prefetch op, the non-TT prefetch clears
> bo->sticky_tt eagerly without restoring it if the VM_BIND fails.

I think this is safe to ignore.

> 

