Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815361;
	b=JrP6Y3u4uERM9SG4g3L/14UPM9yrz68uSb+P6Xi8ljGPTeABiWZX34FgaViLJxHxYFM2
	 82RtCdvZqOKrWyGe7tex9BpoCD8WW/hrJ4WCnByE3TT8oKM2AiOvf83i2728e9/Jnb1QC
	 IimWZV5gEHYwzDDHbcBhFu6gIwxAv/e0GiI6dBW6gzVx2ywvEF2WcHP2d1FrzAWCCokjH
	 LJXbg/bGLNN+H4xJbX0V1hI22OMWwKVu88ZC+oFLGLmizgTiUXskc8522zLJ5kY4h4uh/
	 qS5uFzG6PaBDzunqu7XhwhJABox3OikTopknPCbkDGTJznREXP3tFgnOl/6WHyQEmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815361;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=T4CWeTmaArhBzf3T/zdrE6uBkZ/dlQpxMNnQzSIlAIk=;
	b=ttd/HZYxmacrgUZRJ+Vstcp5yUQRYKU3q7JylpwfsXfHLSljgjuzdWrQNJtIy0F9utTX
	 1OTJe9M90EyNOwkgWuglmuBUXodYt9uksc5wIZ/L17i5MZSwHp7bV0OZLQICzcOU0V8Ka
	 IColh8dBVp8NNqCrQlrSOGsRnYDOW3XrB+EpIidOtm3pr86e6XF/kSevWQYBuQFNnj1/p
	 kXRVom59jkeo51LS9I4MExeKAAMmeegdA61Tote4xdQiqMqY3//A1PX6YcddYbi0x2zbd
	 XooBluqqykVZoiotEh0Ost5Gffkc0V38hAnPpSu42KUWwYthXpo1vlRSIf2x02hHH9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="b0/1hORb";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EF6606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b0/1hORb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796815361; x=1828351361;
  h=from:to:subject:in-reply-to:references:date:message-id:
   mime-version:content-transfer-encoding;
  bh=T4CWeTmaArhBzf3T/zdrE6uBkZ/dlQpxMNnQzSIlAIk=;
  b=b0/1hORb4j1ElKNNj9tWnBu5j7yhhOyW/cv4hHqd6VacOctyyld32BgD
   XGE5s7w7oGnGV14aclRKsSBZRc+0wbtRMpJUkkpddB2kEgpyIR+1Tox9t
   MmuESv6fuzYWVBw8tReb/u7n3GXF9AfBcEZCabckpT2tHmGfEsAn10f1p
   fgw5NLxlMzM8awdArcj+NdCLhEab76Yxtusbjz8c/RmqRzKMx0BhdfQ5c
   4eyjKulcuXqwDyQfBVHD3t5P9e6BP1QY3AlFI5LVdVJMc/T/JVIrOXXlP
   XZFS1VFWXHfhixuFRAGTrydFsHjfTxvRRH6A1zCrY86cyFwm8VhT95KvL
   w==;
X-CSE-ConnectionGUID: IuUurc45RQWzjELad/jtGg==
X-CSE-MsgGUID: gLK6/KdARE2+E6AEGSqYmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687978"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687978"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:22:40 -0800
X-CSE-ConnectionGUID: D15ypluQTbO3lq/aHTDPMQ==
X-CSE-MsgGUID: uRgWNrBwQU2lKPQQqEcPpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15054524"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.42])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:22:39 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: sashiko-reviews@lists.linux.dev, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2] drm/xe: remove final compat i915 header
In-Reply-To: <sashiko-outbox-258568@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261209105209.1546943-2-jani.nikula@intel.com>
 <20261209110805.1606184-1-jani.nikula@intel.com>
 <sashiko-outbox-258568@kernel.org>
Date: Wed, 09 Dec 2026 13:22:37 +0200
Message-ID: <e5ebfdd20d2684778a9750cf16ac32ca5894e46c@intel.com>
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
Content-Transfer-Encoding: quoted-printable

On Wed, 09 Dec 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/xe: removing compat i915_reg_defs.h breaks
>   CONFIG_DRM_XE_DISPLAY build
> --
>
> commit 0af19a12baf215f85f8126a5b2dc386ce7fa450d
> Author: Jani Nikula <jani.nikula@intel.com>
>
> drm/xe: remove final compat i915 header
>
> This commit deletes the last header under
> drivers/gpu/drm/xe/compat-i915-headers/ and removes all references to
> that directory from the xe Makefile and MAINTAINERS.
>
>> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
>> index acd32476356cc..3bfffdf5cbf62 100644
>> --- a/drivers/gpu/drm/xe/Makefile
>> +++ b/drivers/gpu/drm/xe/Makefile
>> @@ -216,7 +216,6 @@ endif
>>=20=20
>>  # i915 Display compat #defines and #includes
>>  subdir-ccflags-$(CONFIG_DRM_XE_DISPLAY) +=3D \
>> -	-I$(src)/compat-i915-headers \
>>  	-I$(srctree)/drivers/gpu/drm/i915/display/
>>=20=20
>>  # Rule to build display code shared with i915
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h b/dr=
ivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
>> deleted file mode 100644
>> index 723279c975b11..0000000000000
>> --- a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
>> +++ /dev/null
>> @@ -1,6 +0,0 @@
>> -/* SPDX-License-Identifier: MIT */
>> -/*
>> - * Copyright =C2=A9 2023 Intel Corporation
>> - */
>> -
>> -#include "../../i915/i915_reg_defs.h"
>
> [Severity: High]
> Does removing compat-i915-headers/i915_reg_defs.h break building xe when
> CONFIG_DRM_XE_DISPLAY is enabled?
>
> drivers/gpu/drm/i915/display/intel_display_reg_defs.h still includes
> i915_reg_defs.h and depends on i915_reg_t and _MMIO().

You just failed to use patch 1, as only patch 2 was updated with v2.

BR,
Jani.


>
> With -I$(src)/compat-i915-headers removed, no include path in the xe
> build points to drivers/gpu/drm/i915/.  Compiling xe_display.c (via
> intel_display.h -> intel_display_reg_defs.h) then fails with a missing
> i915_reg_defs.h error.

--=20
Jani Nikula, Intel
