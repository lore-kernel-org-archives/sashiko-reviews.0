Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299601;
	b=ot/v6xNbnHMLzuGOwsU2tCa4kjAIP9xvDEjCfeHKffb401Id3M3vYQhb3MMCsyYm2+rU
	 UeB6a38ninNs0w7jq9o7EIv8WkSwUMMEN7HD3j5chhSRjFB7H3ipGA7RgVjrDFDJ3MpwE
	 mQw+zyiRrf5Ogy2SJjwq9eu2RrmwE/jb9kGryOZcKYirXukeJg3TkswlkQGUBQ5hbh2g9
	 tiNqNabhzhabM4Ci5jeVAunucYOwABZL8tcg+g4Gx9JldaHc2z/qsS0IhZAVmwcISX2fO
	 jNtAlWN0/PEheQ4qB7APwW+p18mNylpCJOzct29yDEclieOgFWYfDBnLo1Zo04lT5cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Patchwork-Hint:Organization;
	bh=jyb0JY7YccFBc3y+tmNO9WkFCw1Dl4VN8U+xcColFY4=;
	b=Vk8i7yh0kgQbnTo6UWQIbS4B4YlaPlnKEIaNw7W0hb9HHKUG07uPJcRyazsmszQsLj6N
	 lrpaxa/CK8EUyHZpfB9PRAvnyjc9qxw/pubXftuA4CUCQQmGRNxVyxircYGEN+hpw9nTh
	 hHg6YSLq8LRfwctIkGG7TRY7caup0fkL2ns1LH6yWrCtYbLgM2wYizxVt7PrLcO3/Ffvo
	 hkZTeckcGSY1v3UZbVzeWzs5idvxKQho8U3QPl66caqISyr6r93XoGovxjxoSVfNLAGSt
	 ufLX07A9tt19mLz4kICBxqQLheFNRkvgQLqYKvS4QCZ/1AIusuX0pnIHoLjw/3KHQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KcrsuB6P;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8795F606A334
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 12:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8795F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KcrsuB6P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796299600; x=1827835600;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=9Nc9VSnL9tMwV0QhmH5Yv/jK77eBGAa6C9vPnknEZvY=;
  b=KcrsuB6P8IAzixnIpbUUtv8KN2SWOo5Zm3qOjUGSLcKiF1gR3rwtMJ7f
   BsA4VoUMUm0RAuzelPOvCOXOTM9fokn9RxTq6n3r15e2LaHA35/wXKBct
   GDw10wGyMuKr8JVEiS7+0QlKS7/iJ6XBVm80RwC9z8Ce4QiGN+vwxenT2
   trqXBobxQoWfnPtRcn7RARJy85w1kMEx4d/1bWZmvdmak/Dq1dx0MNV4e
   +KJJ0tsGTSS/xPtjzByJYQOZ62bLoTe6cbGDZpVu6Lj9TTfNUBwDI+I9F
   intMrrMXqNU/lln+tE3ogr+6YVSTMrLBu8JFmS5ZmIdGWhj7hr5pdJ7iU
   g==;
X-CSE-ConnectionGUID: Oj5mDw4+QrGpqkQLKM7ZMg==
X-CSE-MsgGUID: I2pEpGBjReCyR/YwIuXkUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="10884"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="10884"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:06:40 -0800
X-CSE-ConnectionGUID: ItwIv950TlOUpmBijrz9tQ==
X-CSE-MsgGUID: fjPbG1WnSbutwx45cyivSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14065187"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:06:39 -0800
Date: Thu, 3 Dec 2026 14:06:34 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 4/7] drm/i915/de: Use raw readl()/writel()/etc for
 register access in display
Message-ID: <axFbSu202RQ9CKFA@intel.com>
References: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
 <20261201192737.13451-5-ville.syrjala@linux.intel.com>
 <sashiko-outbox-244100@kernel.org>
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
In-Reply-To: <sashiko-outbox-244100@kernel.org>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland

On Tue, Dec 01, 2026 at 07:43:25PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/i915/de: missing Wa_15015404425 flush in ptl_mmio_funcs
>   on PTL A-step

That's pre-production hw. Don't care.

> - [Low] drm/i915/de: missing assert_display_rpm_held() in 8-bit and
>   16-bit MMIO helpers

Could throw those in as a followup I suppose.

> --
> 
> commit e8135e4c35609a69906e1d35188298d3836a144f
> Author: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> drm/i915/de: Use raw readl()/writel()/etc for register access in display
> 
> This commit replaces the remaining intel_uncore_{read,write}*() calls in
> the display MMIO helpers with direct readb()/writeb()/readw()/readl()/
> writel() accesses and implements Wa_15015404425 in intel_de.c for Lunar
> Lake.
> 
> > diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i915/display/intel_de.c
> > index 658380cb8973b..d65f68b649d1d 100644
> > --- a/drivers/gpu/drm/i915/display/intel_de.c
> > +++ b/drivers/gpu/drm/i915/display/intel_de.c
> [ ... ]
> > @@ -149,6 +144,12 @@ int intel_de_wait_for_clear_ms(struct intel_display *display, intel_reg_t reg,
> >  	return intel_de_wait_ms(display, reg, mask, 0, timeout_ms, NULL);
> >  }
> >  
> > +static __always_inline void __iomem *
> > +__intel_de_mmio_for_reg(struct intel_display *display, intel_reg_t reg)
> > +{
> > +	return display->mmio.regs + intel_reg_offset(reg);
> > +}
> > +
> >  u8 intel_de_read8(struct intel_display *display, intel_reg_t reg)
> >  {
> >  	u8 val;
> > @@ -156,7 +157,7 @@ u8 intel_de_read8(struct intel_display *display, intel_reg_t reg)
> >  	/* this is only used on VGA registers (possible on pre-g4x) */
> >  	drm_WARN_ON(display->drm, DISPLAY_VER(display) >= 5 || display->platform.g4x);
> >  
> > -	val = intel_uncore_read8(__to_uncore(display), reg);
> > +	val = readb(__intel_de_mmio_for_reg(display, reg));
> >  	trace_intel_reg_rw(false, reg, val, sizeof(val));
> >  
> >  	return val;
> > @@ -167,7 +168,7 @@ void intel_de_write8(struct intel_display *display, intel_reg_t reg, u8 val)
> >  	drm_WARN_ON(display->drm, DISPLAY_VER(display) >= 5 || display->platform.g4x);
> >  
> >  	trace_intel_reg_rw(true, reg, val, sizeof(val));
> > -	intel_uncore_write8(__to_uncore(display), reg, val);
> > +	writeb(val, __intel_de_mmio_for_reg(display, reg));
> >  }
> >  
> >  u16 intel_de_read16(struct intel_display *display, intel_reg_t reg)
> > @@ -177,7 +178,7 @@ u16 intel_de_read16(struct intel_display *display, intel_reg_t reg)
> >  	/* this is only used on MCHBAR registers on pre-SNB */
> >  	drm_WARN_ON(display->drm, DISPLAY_VER(display) >= 6);
> >  
> > -	val = intel_uncore_read16(__to_uncore(display), reg);
> > +	val = readw(__intel_de_mmio_for_reg(display, reg));
> >  	trace_intel_reg_rw(false, reg, val, sizeof(val));
> >  
> >  	return val;
> 
> [Severity: Low]
> Should intel_de_read8(), intel_de_write8(), and intel_de_read16() call
> assert_display_rpm_held(display) like __intel_de_read() and
> __intel_de_write() do?
> 
> Previously, intel_uncore_read8(), intel_uncore_write8(), and
> intel_uncore_read16() checked assert_rpm_wakelock_held() via
> GEN2_READ_HEADER and GEN2_WRITE_HEADER, so replacing them directly with
> readb(), writeb(), and readw() drops the runtime PM wakelock assertion for
> 8-bit VGA and 16-bit MCHBAR accesses.
> 
> [ ... ]
> 
> > @@ -533,11 +568,31 @@ static void lnl_mmio_write(struct intel_display *display, intel_reg_t reg, u32 v
> >  #undef LNL_MMIO_FLAGS
> >  
> >  static const struct intel_mmio_funcs lnl_mmio_funcs = {
> > -	.read_fw = i9xx_mmio_read_fw,
> > +	.read_fw = lnl_mmio_read_fw,
> >  	.read = lnl_mmio_read,
> >  	.write = lnl_mmio_write,
> >  };
> >  
> > +#define PTL_MMIO_FLAGS __MMIO_WAKELOCK
> > +
> > +static u32 ptl_mmio_read(struct intel_display *display, intel_reg_t reg)
> > +{
> > +	return __intel_de_read(display, reg, PTL_MMIO_FLAGS);
> > +}
> > +
> > +static void ptl_mmio_write(struct intel_display *display, intel_reg_t reg, u32 val)
> > +{
> > +	__intel_de_write(display, reg, val, PTL_MMIO_FLAGS);
> > +}
> > +
> > +#undef PTL_MMIO_FLAGS
> > +
> > +static const struct intel_mmio_funcs ptl_mmio_funcs = {
> > +	.read_fw = i9xx_mmio_read_fw,
> > +	.read = ptl_mmio_read,
> > +	.write = ptl_mmio_write,
> > +};
> > +
> [ ... ]
> > @@ -571,7 +630,9 @@ void intel_de_init(struct intel_display *display)
> >  		else
> >  			display->mmio.funcs = &i9xx_mmio_funcs;
> >  	} else {
> > -		if (DISPLAY_VER(display) >= 20)
> > +		if (DISPLAY_VER(display) >= 30)
> > +			display->mmio.funcs = &ptl_mmio_funcs;
> > +		else if (DISPLAY_VER(display) >= 20)
> >  			display->mmio.funcs = &lnl_mmio_funcs;
> >  		else
> >  			display->mmio.funcs = &i9xx_mmio_funcs;
> 
> [Severity: Medium]
> Does selecting ptl_mmio_funcs unconditionally for DISPLAY_VER(display) >= 30
> drop Wa_15015404425 on Panther Lake systems where XE_DEVICE_WA(xe,
> 15015404425) is active?
> 
> In xe_device_wa_oob.rules and xe_wa_oob.rules, 15015404425 is enabled for
> PLATFORM(PANTHERLAKE) and only disabled once media_gt is at least stepping
> B0 (and after xe_display_init_early() runs during probe):
> 
> drivers/gpu/drm/xe/xe_device.c:xe_device_probe() {
> 	...
> 	err = xe_display_init_early(xe);
> 	if (err)
> 		return err;
> 	...
> 	if (xe->tiles->media_gt &&
> 	    XE_GT_WA(xe->tiles->media_gt, 15015404425_disable))
> 		XE_DEVICE_WA_DISABLE(xe, 15015404425);
> }
> 
> Before this change, display reads went through xe_mmio_read32() ->
> mmio_flush_pending_writes(), which checked XE_DEVICE_WA(mmio->tile->xe,
> 15015404425).  With ptl_mmio_funcs omitting __MMIO_READ_AFTER_WRITE_WA,
> non-posted display reads on Panther Lake with an A-step media/compute die
> (or during early display init) can overtake pending posted writes and
> return stale register values.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201192737.13451-1-ville.syrjala@linux.intel.com?part=4

-- 
Ville Syrjälä
Intel
