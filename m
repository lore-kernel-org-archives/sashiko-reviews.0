Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241489;
	b=fWdEnyUM0713MAOakx5i7r5Zc2eEskIBUTM/GM+ha7AzBv6X2Pvtr6N8sbTnWTDfPBaq
	 wrYETiuL91gbkDfLDeG17bF/hhKpKj/ctRq8it+ttOeI4H4TqB++UIc8my+sZ/j1DrP76
	 GglWp/0dJRO1hmObFmImMFv+yglcZ2KXgrZMVhm+U9xqtexaa5sAcKjPPmySNqbfNWF1D
	 u55NVDb+OD+8jU4AUrq/6zsryekDpmsDjSvm7R8WsKZN6TJlODu8l/w4y4Ir4o1PhQs9f
	 ey4D/tUc4TqoD673pXfPdVJmnSwn97gu8Mcm6sEP4a0JUz8ahef0fj8H/eHUPdcH9Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241489;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=3ObRd3Jwx08PDtxneqhu6jv1Ogala5s8zk7T7r5//QI=;
	b=DWUSdexZvl7eY7k6WwiWUY5D4/sMJJnEjQsZRsmH9VxBuwY5QmdBsnNB/JmhH29YX1h3
	 dXg4FodmlMQvwI1JCOVUDpmSic5okwo1t9Xjh/7ZxxAEWr20c5CGT/K8/DAUcDEEV3k9h
	 ksRgoucfwrqzEWdEFU5/l5tpY0i4BZPUzUhDZ1MziO3UAXrI4Uo183HxzCXQ7rRt1sLFA
	 iQF5kPs2P52Zu/V5Tcg0x9Ym1onqzri/fripKjhnb9oEAzjTMYwJZT9vQemTl35n4ztap
	 H2UDRY4Yj458G4iStsMAT8uGBzHlFdo4CBuXTFA+KJcw2N/ErnJETWdqxokCadF6ftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="a+9/AEkc";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B0F606A32E
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 09:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B0F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a+9/AEkc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797241488; x=1828777488;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=3ObRd3Jwx08PDtxneqhu6jv1Ogala5s8zk7T7r5//QI=;
  b=a+9/AEkccg7pm2x+HUZD43LA1cscjiO6X3IibApOEnm1A8OJHf+WZfH9
   5QjMOFDt6Z5syKgzSY1X0V2Sokp75EYEClva//QTM8ooPRsWS2gF5RKY6
   ebNR8xKBOTaU3EpmxKexNoUFkHuV0l3By+WGx+4zBDceqd/vBy8sY/wCx
   Vfc2x8U2v8pOYdCET3amDG7qoFQw1NvbvZOnIZVbfiwT8oWC6zYwo2BvQ
   LEQ8xQpYKWG6gLluesLJ8VNPcJ/IaIh8CRbJqqgDc7uWGJSFzXO8CSB5W
   T6Q5iegxc+nA7RUDUlCG0M/Z+MQ6cXopPvb6MeJ3cp7ZxnbZd34WlKmS0
   g==;
X-CSE-ConnectionGUID: mZlqvE8jSk+XdokkulYw6Q==
X-CSE-MsgGUID: sIysCKR0TfSY2zkg6eormg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6182292"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6182292"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:44:48 -0800
X-CSE-ConnectionGUID: NPGXtZLrSvuB3RRSncCQuQ==
X-CSE-MsgGUID: pkinCtPNR6OJU4IijisooQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16612424"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:44:42 -0800
Date: Mon, 14 Dec 2026 10:44:35 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v1 1/1] drm/i915/buf_trans: fix NVL's default buf trans
 table for edp
Message-ID: <d2hanjppyl6xsyc4qli5bc46q247wj24xqjd3ggs3mdsu5ahq6@xmivv57ier2q>
References: <20261210103114.2557047-1-michal.grzelak@linux.intel.com>
 <20261210103114.2557047-2-michal.grzelak@linux.intel.com>
 <sashiko-outbox-260824@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-260824@kernel.org>

On Thu, Dec 10, 2026 at 10:39:43AM GMT, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/i915/display: inverted use_edp_low_vswing() in
>   xe3plpd_get_lt_buf_trans()
> --
> 
> commit 581b767871abe87e5711630fe370118a2cc842aa
> Author: Michał Grzelak <michal.grzelak@linux.intel.com>
> 
> drm/i915/buf_trans: fix NVL's default buf trans table for edp
> 
> This commit updates xe3plpd_get_lt_buf_trans() to restrict the eDP buffer
> translation table to link rates below HBR3 and based on the panel's VBT
> vswing setting, falling back to the DP1.4 table otherwise.
> 
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
> > index cc5912178d9cd..3cba97fdc50b6 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
> > @@ -1778,7 +1778,8 @@ xe3plpd_get_lt_buf_trans(struct intel_encoder *encoder,
> >  {
> >  	if (intel_crtc_has_dp_encoder(crtc_state) && intel_dp_is_uhbr(crtc_state))
> >  		return intel_get_buf_trans(&xe3plpd_lt_trans_uhbr, n_entries);
> > -	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP))
> > +	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP) &&
> > +		 !use_edp_low_vswing(encoder) && crtc_state->port_clock < 810000)
> >  		return intel_get_buf_trans(&xe3plpd_lt_trans_edp, n_entries);
> >  	else
> >  		return intel_get_buf_trans(&xe3plpd_lt_trans_dp14, n_entries);
> 
> [Severity: High]
> Is the !use_edp_low_vswing(encoder) check inverted?
> 
> use_edp_low_vswing() returns connector->panel.vbt.edp.low_vswing, which is
> true when low vswing is requested and false for high/default vswing,
> matching the other platform helpers in this file.
> 
> With the negation, eDP panels below HBR3 that request high vswing still
> select the low-vswing xe3plpd_lt_trans_edp table, while panels requesting
> low vswing get the higher-vswing xe3plpd_lt_trans_dp14 table.

Yes, it is inverted. Need to correct it.

BR,
Michał

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210103114.2557047-1-michal.grzelak@linux.intel.com?part=1
