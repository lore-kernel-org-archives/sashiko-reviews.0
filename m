Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413017;
	b=oO1YtYjaRL8m6+v+Wh0+OBsfI5waSOzZttlgUkBFAWfJnntSTdPI4x0he/DcnKyukllw
	 4XST2CusKFSSkuZP0Aw9r+JgcXWvUBHU/Zr5ikF8SZKnCO2H1EIhEl9+YXJiGAcCnxz2U
	 3B/Apn4jHfX+Ntwb/iiQ6BWbaDaLdOnyxLYQ2TWF7YM4VzaGWNOTXpQUwdlYuELthFCFM
	 qUt7zDbqBtcDGqfjSDQxgOZqJuFNDMyTKP+cMOhRNw44KY9wSrzwvQ47msphHqjzYNQ0C
	 iyHn7YVBWGi3iWbt8SDQ+7+Yaa6v7NGw8rE/pbjGJf++E0BgWfF364AsKAbizglAUTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413017;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Eh1k0fGBO80fthXEQk7F4Fus8+N26uCeMx5zY7JZIn8=;
	b=K1DSMFAKebFLviOEtMfB/A40DHMNL4jWvKnue8pN9eKMR4mG4P7j+gAfHQGuc99q4WcY
	 uR5p04Fc4U3NH5rAn8EC9hq3rB9IjZcuJCKeaQcqD7z/6bftvCTxWuQaur8SWnQ7M3jsr
	 HSiZcFXYcZu+oHHAQjN4/XY9fnOSIKkYjvH4fDqXJrj/39CZzNY0LhpVWVkUQZ88TDHs8
	 AXsIlLezcuP8XLX+1ASDlfOfUY8eMhC4ywrD5/LCF3dXewl8/au4VCenooDCQTu4U9Ubj
	 FdjruGg7MpwQRLgLnexNyksbwft/cuf0GkQ7pO2cQtLpLQ1vZONelZHqA1HDB8RBXlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZEVlxVyi;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F19F606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F19F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZEVlxVyi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797413018; x=1828949018;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version:content-transfer-encoding;
  bh=Eh1k0fGBO80fthXEQk7F4Fus8+N26uCeMx5zY7JZIn8=;
  b=ZEVlxVyiUP80zMc+G6kBdcjkCa6oTHl/Rwqb5gbL5/w6YOcknOyGlkvf
   h0g5ZUge1X+V0E9dVecbOYNQVNsRyofp9dxfMSolQVEuwE2oB/scrErxE
   mhaMyytUdmsO9ICTFn/H5SxS1Ioaahkq8ww07WIlBH3zgE+HOAR+CXWC1
   gU4VqBkRIBiMNRQ+98WRFsBG+A0HwQ9rCHudUalQdpWHnl4g/1kfpjG/h
   8oa08/m0aBfoiHrYI4tHsdPFEfZftv81SXmQT/YSho/lrHugx/QqTJ3m3
   aGtty2iKuBGUXyLrFtPootbcakZh8huSr0ORUS8RD+DSu0ryXufscWXoh
   g==;
X-CSE-ConnectionGUID: Zcy/vOjkRL6D3YYqCtw9HQ==
X-CSE-MsgGUID: Yw8XZFQiTpyQ8PQ9Fw3FtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6513252"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6513252"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:23:37 -0800
X-CSE-ConnectionGUID: 18l/9TeNRAuKXN0c6bd/Zw==
X-CSE-MsgGUID: qkuHjzicQByuoVxgyH907Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17380259"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.20])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:23:35 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 sashiko-reviews@lists.linux.dev
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 1/4] drm/i915: Call
 intel_display_driver_mmio_suspend_late() during system suspend
In-Reply-To: <ayFsQFmGmkQkJxy3@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
 <sashiko-outbox-271007@kernel.org> <ayFsQFmGmkQkJxy3@intel.com>
Date: Wed, 16 Dec 2026 11:23:33 +0200
Message-ID: <97cf0961d06fcdf912640f8f67f2199390ee907d@intel.com>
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

On Tue, 15 Dec 2026, Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com=
> wrote:
> On Tue, Dec 15, 2026 at 03:49:08PM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] drm/i915: intel_display_driver_mmio_suspend_late() runs on
>>   suspend failure
>> --
>>=20
>> commit 5f7e7b2fb964ed53c7fa880f79ea6a16325b5232
>> Author: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>>=20
>> drm/i915: Call intel_display_driver_mmio_suspend_late() during system su=
spend
>>=20
>> This commit adds a call to intel_display_driver_mmio_suspend_late() in
>> i915_drm_suspend_late() to align system suspend with runtime suspend.
>>=20
>> > diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915=
/i915_driver.c
>> > index 017871b9aaa2d..0fbde92b5eaf2 100644
>> > --- a/drivers/gpu/drm/i915/i915_driver.c
>> > +++ b/drivers/gpu/drm/i915/i915_driver.c
>> > @@ -1137,6 +1137,8 @@ static int i915_drm_suspend_late(struct drm_devi=
ce *dev, bool hibernation)
>> >  	if (!dev_priv->uncore.user_forcewake_count)
>> >  		intel_runtime_pm_driver_release(rpm);
>> >=20=20
>> > +	intel_display_driver_mmio_suspend_late(display);
>> > +
>> >  	return ret;
>> >  }
>>=20
>> [Severity: Low]
>> Should intel_display_driver_mmio_suspend_late() be skipped when
>> vlv_suspend_complete() fails?
>>=20
>> When vlv_suspend_complete() returns an error, i915_drm_suspend_late()
>> rolls back display suspend via intel_display_driver_pm_resume_early()
>> but still falls through here.  Because suspend is aborted, the paired
>> intel_display_driver_mmio_resume_early() does not run.
>>=20
>> If an unclaimed access is latched, intel_de_arm_unclaimed_mmio_detection=
()
>> logs a misleading suspend error, enables oneshot reporting, and clears
>> display->mmio.unclaimed_mmio_check despite the rollback.  By contrast,
>> i915_pm_runtime_suspend() returns early on failure and skips this call.
>
> I've been tempted to just kill the entire vlv_suspend_complete() error
> handling. It should never happen so it's just dead code that complicates
> things for no good reason.

Agreed. And for the same reason the failure handling is bound to be
untested garbage.

BR,
Jani.


--=20
Jani Nikula, Intel
