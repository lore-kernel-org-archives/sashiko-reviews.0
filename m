Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352520;
	b=hgDj+avviJhDmO/LuumbUQjH3Xczrcw22o1XSb29sXuY0EV1cC/A53BILjeSJYLWFONQ
	 8vutbVOPPwONofOuWfxwakvbxFBTBFnLithlaZrXA3xcG6RZ5W6YqFkG+ufNkAQf2UxQB
	 abrG/UkdyRg2eCXNoJ7MMmq+oNeFfGhflEyF8QH5Ak3aHRMt55lTvQrofhSPHC6WzKu59
	 OF3haIwrhcLCPVjXgQiDt5ZjMijdhN1fYnuqwdCsJmlKfpd4UwnY4ZoZoznhwD/i8eAAv
	 nCdWvFxI3U6+KQyJpvEOHSunD7jEfnBOgUhg2+Jx1MRk9XuQIzpdNmk8ZDfFqvLfZJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Patchwork-Hint:Organization;
	bh=kCmxiQdHf53sRUGz1xSOVbVxo3Nb2HplIqEio7WXva4=;
	b=QmQftw9aAlCJVJ/AlSe5ixU2Z2H87N0taDCxZsG0mtj6Kf6pX0Dwak1YfAvtCVZ5GHOZ
	 xmgjTxCvw7MSk13CuwpRtYIIKm13N1tSpKBM+Ixyk+SEu/YaRxqA5xJVl7NfHc+qC7Bjz
	 GSX22HLAzIGEDzabi/K0B4mE2Hl53LdtyxuWlA1Dv9kCjEUEK/XjDsbGKBryLwp2Bgqaz
	 WMxMXkzRIYB+CuG+8IFRMT4hnsNP5G7a0E3o4XZP6w9FFizWUfwN8KGyMpeqQhyyBQwG8
	 bX6zxXmKIjVjzJxj5GxolHEujcUh4JHOeOjZJdThGPltnWZ1Bbht7bU5jupCeP4FC5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AF7mDeBF;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34849606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34849606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AF7mDeBF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797352520; x=1828888520;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=kCmxiQdHf53sRUGz1xSOVbVxo3Nb2HplIqEio7WXva4=;
  b=AF7mDeBF06OmE0yZoWWgquzdA+ng+FxCccvSiDSJV5At45JNUbhLrwdI
   dkBg9qAluaOa1Y05L4uOlLJ3uQpQXaqu+evnpoOZVh5Acyv/VKiqxqJiQ
   Fh2pLIHQtHenw01LPVAwS6UDeA3LOS88CRnqWATapPaKeqfoYjKmRyMpJ
   BpLkf7u/FSS/m6RhCRSI12PMX46hqI7HLhQBqqJE9swJu8PnUOKO2wg20
   P1rd4f054fScCL1sGeD21M3z+h6TIRTCt6FCxWH89sXlMxVuKXEieWk53
   5NLiAKhf5uby+4b8Ds89z1uTlb4lyyk+MhWmx52uH8bjhBWbM37xdUnxs
   A==;
X-CSE-ConnectionGUID: ix1Df5pnR0+pOl/p9UAJWQ==
X-CSE-MsgGUID: e61u1bqzT4O76/9KLn25+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6431694"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6431694"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:35:19 -0800
X-CSE-ConnectionGUID: 4wJhY3JbQEi/iDkr35TH/Q==
X-CSE-MsgGUID: PCauavPrR0yf465eRWsNNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17169834"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.164])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:35:17 -0800
Date: Tue, 15 Dec 2026 18:35:12 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 1/4] drm/i915: Call
 intel_display_driver_mmio_suspend_late() during system suspend
Message-ID: <ayFsQFmGmkQkJxy3@intel.com>
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
 <sashiko-outbox-271007@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-271007@kernel.org>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland

On Tue, Dec 15, 2026 at 03:49:08PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/i915: intel_display_driver_mmio_suspend_late() runs on
>   suspend failure
> --
> 
> commit 5f7e7b2fb964ed53c7fa880f79ea6a16325b5232
> Author: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> drm/i915: Call intel_display_driver_mmio_suspend_late() during system suspend
> 
> This commit adds a call to intel_display_driver_mmio_suspend_late() in
> i915_drm_suspend_late() to align system suspend with runtime suspend.
> 
> > diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
> > index 017871b9aaa2d..0fbde92b5eaf2 100644
> > --- a/drivers/gpu/drm/i915/i915_driver.c
> > +++ b/drivers/gpu/drm/i915/i915_driver.c
> > @@ -1137,6 +1137,8 @@ static int i915_drm_suspend_late(struct drm_device *dev, bool hibernation)
> >  	if (!dev_priv->uncore.user_forcewake_count)
> >  		intel_runtime_pm_driver_release(rpm);
> >  
> > +	intel_display_driver_mmio_suspend_late(display);
> > +
> >  	return ret;
> >  }
> 
> [Severity: Low]
> Should intel_display_driver_mmio_suspend_late() be skipped when
> vlv_suspend_complete() fails?
> 
> When vlv_suspend_complete() returns an error, i915_drm_suspend_late()
> rolls back display suspend via intel_display_driver_pm_resume_early()
> but still falls through here.  Because suspend is aborted, the paired
> intel_display_driver_mmio_resume_early() does not run.
> 
> If an unclaimed access is latched, intel_de_arm_unclaimed_mmio_detection()
> logs a misleading suspend error, enables oneshot reporting, and clears
> display->mmio.unclaimed_mmio_check despite the rollback.  By contrast,
> i915_pm_runtime_suspend() returns early on failure and skips this call.

I've been tempted to just kill the entire vlv_suspend_complete() error
handling. It should never happen so it's just dead code that complicates
things for no good reason.

-- 
Ville Syrjälä
Intel
