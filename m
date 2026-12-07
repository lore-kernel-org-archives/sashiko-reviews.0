Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640481;
	b=UextQp+q0sgMJVBbDC43LkqJoEdzTbQfbSxH0bRb9sIdO8cD/nkEnbtxGk57ICfP8Enr
	 7RPFCc8j8NRHsn04sIoHte2yBL68/5ElvGHF3JPf9eEEZaWFudHoDW6fTeC5INObzaYsp
	 2UKtZ9yWZ9WQwPsar1zy9qg8TrPdFhXRTJZzVGJuhWM5zGa4rgk0sr9sVPtv9vLllaiws
	 nH1GjLstpX5RBXlGTGkf0Fub2FHP+fB1Zdp2wMIoxa4xWYPGdP33RgaZ7qevGEl/93B82
	 fGlVf3lr44G8Zv9Rckn0Vl3L/6SgvHXaZaRrBloaQB6TDjo/yoMtFMdLeizKBlgQ0tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640481;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=c6KexW8bMguujlJcb6/xzTS2jjE+dBcijmYWiBAQBKs=;
	b=jMxg1whnrmLFelB2f1fIMGq1MssazxnW7TA2yIOSRfzpKEYNK7+CL5mqhrDJhdqLE/N2
	 I6lUc+iiPWyXImt62ijaE4Y32RYnJU5u1tIO7Wdxq4jzOADk9nb9Ksdr9BuiK9HdAfSvb
	 m83heNv4TNceSKFqZR/Wp9A+qEpNzKps8akXMOuEZw7S5NgqWMrPqohqB7dothw+T+8sC
	 /jrxBf8ikLeypmsOrmGGglkUTOpDJYNB4CvTJJtUbFW1K43eSlh3p+ttuXiEMEYFar0ak
	 p8S+PzNANHZkvDVPDt4NooPuoz3MHwXxnvfXZvGOzrmTlvMZZD8nqdwbFNGvqEvr1ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1a0MAib;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CD1606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 10:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1a0MAib
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796640480; x=1828176480;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=c6KexW8bMguujlJcb6/xzTS2jjE+dBcijmYWiBAQBKs=;
  b=c1a0MAibuEHnRMWA/iSw2KtTdfN1ZURbjTAVF+U/nv+YPaW5zYKfKYFm
   VwBkB0na9gwKve4z9rvHvcrDDOfTHGP6n7vMH/P1xBU3P85w6cZITBn+2
   g3QjoMHwcAWYqSMLqq9OHSy6Np0eFiVC+TU0iJNgpMVZvrH5qfy5EiVMd
   VYGpZMfoWKdnWuwnZaD2s8R5ciouOQBzsPQ0zZwh4/OgS1FF2ALt9y9/l
   6i/FQ8SWDJOmFuI/qs9tQc8Ue65dYvikzt4T6uYdTzuJu7y9T8mRlzWub
   hk14kiLpX5HDLlZbJe/UyVnNUIUVJM4wKpymmnpj0YP1DgoeVElAVEfWp
   w==;
X-CSE-ConnectionGUID: iNuAWnvTSPu9cGUjCuKEAg==
X-CSE-MsgGUID: Jp7ZOcGfQ1y39EFNduM7pA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5565298"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5565298"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:48:00 -0800
X-CSE-ConnectionGUID: 39tVJ6HCQwqjXXjkr7lPcg==
X-CSE-MsgGUID: Bic9m2YGShu1HudB9cO2PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15255962"
Received: from nneronin-mobl1.ger.corp.intel.com (HELO [10.246.22.148]) ([10.246.22.148])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:47:59 -0800
Message-ID: <092c6c86-5895-48b1-ac38-386030da22ae@linux.intel.com>
Date: Mon, 7 Dec 2026 12:47:50 +0200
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
Subject: Re: [PATCH v3 03/12] usb: xhci: rework Port Link State macros
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
References: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
 <20261203144244.1680587-4-niklas.neronin@linux.intel.com>
 <sashiko-outbox-248041@kernel.org>
Content-Language: en-US
From: "Neronin, Niklas" <niklas.neronin@linux.intel.com>
In-Reply-To: <sashiko-outbox-248041@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 03/12/2026 16.59, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Are these two extra pls = FIELD_GET(PORT_PLS_MASK, portsc) assignments
> needed?  handle_port_status() already extracts pls right after reading
> portsc, and neither portsc nor pls is modified afterwards, so repeating
> the extraction can mislead readers into thinking portsc was re-read from
> hardware.
> 

Part 1 is focused on port register cleanup and code movement.
Part 2 contains the functional fixes and improvements, including
addressing cases like this one.

Thanks,
Niklas
