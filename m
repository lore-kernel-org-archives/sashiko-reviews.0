Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825241;
	b=5hVyTD2P3HI0ok3zw2KMG0u+0uyQymTkI8ffTh73/xLtSXmfPzzKxbtxFxAKZcchf+sw
	 FNUQ8u9fP62KzPuR5FWuVgNwDUnuzPZOC6tewyZ+Rkx/7OIokrmoZVSJRV7jFkQMBnx3/
	 mTdCyPOJYgd0jpETspZKE0B2OrM0q7VtE32hToufZcVgs1L2Pb9UTEDXw7L+UM4qbhH6v
	 24FHsxGn6q0zpQ81UTPYLT7X+R2fM87P/9DxywEEKUaUgfGvGQurhKmjNgaFDyfVu5jCL
	 zfvgnNCKeQavE8wgMvPpMoIuz/mLBimI02Hpommc+4hU2LWHGoeNQHZwr5yN3kYZZRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825241;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Reply-To:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:Organization:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=mRyXU4QE5OzzIUNJQmEcDUVfGML7upa+A8bZ3yl9DAA=;
	b=iJv+M88PQMe7K8ugsNy+dIbZdXyoHPByc+lcnjIiyG1ag0kmQvt2OJejnBdLJP2wA3YG
	 NvzgJVPa9eFCxZlRtAL+m7e8C53q9X1sI9kOrp6mKZ1HVFAUCl8QMR2oWL+FcMTkcjpNr
	 2NPdpBaQTKphP3lHHinpriDLri4X42UjX2MWqZQjY4nfED5QemfpnMC9mOIyQ+nYy2qDu
	 IZRMTEnFg8IJs4pw9LRL5MRTNwmB6Y0jczqQT/bMClwH3E7gs4Bg5jznE1s+GFU+NM5E7
	 XdZXq0LAcCh/URFAIJv1sGokTL08pXQmHDoLazsEL7j7ZlS+KAMow8hfjN/CMyJpgxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gMe69U+O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EA7606A334
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EA7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gMe69U+O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796825241; x=1828361241;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=mRyXU4QE5OzzIUNJQmEcDUVfGML7upa+A8bZ3yl9DAA=;
  b=gMe69U+O67ND4r76V3uSWlbEL3tmV5L/wIQcTtv3EjQXNbhkM/WQ1GhX
   pfqtBuqQeI2pEZLVdLqjItruomACxIw4bjW/YL4xnk6Gj2iD2imHP18/H
   n01ISsLjKv1qtvoXppur1xDulQbqXBQ7FXLUHmY4H+PliWfRm2G0pfhuB
   x1UMY+aCA8YG5k+yg4xpoGvzPLRievIwO06VpifXsFBBR4hvQPOmeipD5
   2OHtOk4dxgY+rs7R/LoKkbZalkYvIJvWUJUW+p8ES4m+9XJ7zL1nKKA0m
   LgXzSigbD9ws5jLu9HFcgwbZZtjs88mMlgVj0j/Wn6ujHS5enH32rLOsn
   g==;
X-CSE-ConnectionGUID: F9tjQRi0STe32sM77XePtw==
X-CSE-MsgGUID: vQmqzZpaSu+0plvRGjSKpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5795379"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5795379"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:05:44 -0800
X-CSE-ConnectionGUID: WKJD9ioLTZmNTclstDdMAg==
X-CSE-MsgGUID: ErSU02iMRjKKCocQkdRNzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15682270"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:05:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:05:40 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 06:05:40 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.30) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:05:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N6DuNJDgauBfgWHicEkTZX6bOKEy7183qj+x8hQewVdqXe0XKKoCq3ns9xhagEAyB6G7x6ohjXr+7yHknb/mZL+WxZ/u2LGGQt7YNy1gGj8OsBe6CjA72XRmDxE8w0fvAXy/dCGOUqlylXIo2EB8q+MlNMQttt8GiZX6rcrABPpK5Pbvj/+JzYrtw1LCBcvgqO0Uer9+IxqYxas5Dneh3DDgjL5iQfZEr+cyuGv7FGi1/1I2ZXfBdqmEF8Im5wLLdBv0r6znSGvYJPCxtiCoWnbbez1tRr2k+5LTSB+qzaG0OsQ3lfMHBReC64JafY7ROjV+JQZL9VCBbj197Chfaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mRyXU4QE5OzzIUNJQmEcDUVfGML7upa+A8bZ3yl9DAA=;
 b=NDbjiFi5HkranCRPfjSs5UoDPskzVnY1SgZZxLNzwXuMRb2QvJtXWW/KQUt4mYadNdXtbulfZZ0j1q5J9TEbzJ1JZkGsV4pdacOJCo6549znrQDtJN3u+drU0XpHB6vdFwsTW+rZFMN20Y9ZHKekvYvXKPPOQmorQCFahHA3FU0WnXIsQUaXmJ9x2HALntxmvsYMeOrIIi+cjOh3VT0i4X4K+w8/stQdQu8Kd4cKRTbSrpQFL4nqXqvVtED3zMFYTLCTFMRZqHWLH4NglYozDH2LAMZdnlwimwEbMoKZvYzfSWsUxSVogXUsTfqL0uk1D+j02KE89OMDskIA/ou/pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by DSM1PFC0B76D9CA.namprd11.prod.outlook.com (2603:10b6:f:fc02::14e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:05:37 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 14:05:37 +0000
Date: Wed, 9 Dec 2026 16:05:32 +0200
From: Imre Deak <imre.deak@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 03/13] drm/i915/nvl+: Add support for remapping
 logical HPD pins to HW pins
Message-ID: <axlgLGk5KBdFeQCV@ideak-desk.lan>
Reply-To: <imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-4-imre.deak@intel.com>
 <sashiko-outbox-255079@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-255079@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GVZP280CA0009.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:273::7) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|DSM1PFC0B76D9CA:EE_
X-MS-Office365-Filtering-Correlation-Id: f4bb2d76-d341-4e2a-d68f-08df55fd800b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|56012099006|261022105027099003|10067099003|261028144727099003|261026121527099003|261009223027099003|261022075727099003|261102123227099003|261026140227099003|261021121427099003|18002099003|22082099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: dTESOagZBc2bG6bD5DFY1dTYrIW4MUEbH/wjjz0dgPUfoVsymKPmMsq3EYZkk+OZcM5m7ab6VYQzQqshE1qHnLCQ1ydf5krWnvy2pou7ioJcb8Q+I41mQkj6RtZqN6Bo2nqnAMU+9TSl6pwy/99Ydp5S2AezC8cf/6ZaNxJHDEIzWZFjmdIjTGHkGFPqV+CZbIwJpsbg6k8GA2CcF8LZneKlOJ5Qn7rKDf4UOzRiIajsxJ2LMsewsC2kYTRz32hJ0GF9zymbhRmX0cpkfbVGW7yNV4rpxnWPip/uO/1suZ9iWBuWEuEwCq9rMmpL8RkfBXQpcU9gpInFbuH+4X8BHzA9Kx1jPlXLUAMzdxMl5UlBsVC/ra+DCqOJQkCpDhEN+aciqV3RStJ8x2bvxL0ag20GTfuGJgkP+Q5R67QqMj0HUL5/fHiSBiq342dMbIshXJ1Tpj+lS8u0PIqoOIedzdUB894fKO8hub5Y5vW22YJeZzrxfFtB5CkVlbyaQRA93THNmFWQ65oEIJkzxHeoIdDzlA35ZXw7A1RFAMsSzjeNy0T1MvTIkoT9kTg9ARF25W8+qUne/aDJzUKgawZxaKpTpl2vYqT69WgC/0l79u8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(261022105027099003)(10067099003)(261028144727099003)(261026121527099003)(261009223027099003)(261022075727099003)(261102123227099003)(261026140227099003)(261021121427099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVdMWEMyZXdGcWJaSzlXM2s5a2FpZ282ejJxSCtFYjFFdUV2L3pIeThQa2lq?=
 =?utf-8?B?VXJ4SUM3NjU4Nm16MW5yaG42aE4zVk96VGFqeFZEMXpaN2xiNmpVZmQ3M0pk?=
 =?utf-8?B?Sk9lK3EyVTRLbGJZTVNZWFowbE1ncFNYSzRrMERuZlVTRTNFQjBkT1NUTDZM?=
 =?utf-8?B?V040cHRPQzY0czdQdS9FZW4zQzY0OEFuWERzQzRvSWRFSkY5MUVGZXdNTVpE?=
 =?utf-8?B?Q2sraUt0dlEvalRET0JsTWk0M3d2SkNlY2Q4bzJvUXY5U2pPMklTVXFHVit0?=
 =?utf-8?B?dzFPQjdsNm5LMitCMkhHQ2JLampSYmlZdTVGNWxxU21JaGpoUUFLYTF0YUww?=
 =?utf-8?B?NUtTV3U3ZnNuK2dGSkhuYnJZNU9Mc1I4ME5JU3N2MFdObk1SaXdVUThiVnly?=
 =?utf-8?B?SytmWUI1VjFIK0xGNXJPbm1pOEFTTEZLRnhPYTN0b2ppQ2FzRmo2V3ZkcnBO?=
 =?utf-8?B?N1NZOFR6MU5HMjlZWGI2WDZCdHRya0ZRdFJNWmMrRlVUSkZEMkd5Y2VtcjlM?=
 =?utf-8?B?S3FUSGdEYjJlVVMxTitzZnhrWGRBR0pxVkoyNDd0VW5hckJycWRHOUtPeVEy?=
 =?utf-8?B?TTBzS2pOcE1jMzhoYzl0Y2tHaFB2SjZsVmg3SmJNOE9XWEhCRjhwdWw3NDJC?=
 =?utf-8?B?STF0d2RkTkh1VVY4SlFrdkNOZVpUa3d0UXU1TUhTZ2laSVl1WU5UY3NPdGJv?=
 =?utf-8?B?bVpwTUZiUjRyOG9CVUdEbXI1R3RpK2xWeVZxdnRnV2pXekVuT1UyWkorU3No?=
 =?utf-8?B?UitidUg2U0dxT05xSm94S2tlZGYwMmt0SlZhN0JtekppRmd3NkNHejBpZVhn?=
 =?utf-8?B?QXNMQ3hxSUxQODlOQndvSndBSVhVUlgvdE4vdVA2NEZLWDJud2VTZDhEQlhV?=
 =?utf-8?B?bmIrT2tCVUFVazhSVi9ldUY5bWRkS2JMMmE1MG1oRTlyM1ZxRWgrV2UwVThh?=
 =?utf-8?B?MTFQK25QR0djUU1YeVVmMFBsY2RCNVJYb2pDTlJUVlI3Q3ZVVXJKQzFGK1Iv?=
 =?utf-8?B?MitvK3dQR0xmR3h1UE04UG9rYVFuVUlyMjlpeXVRMktsUU5NUVBhQmpvaGpJ?=
 =?utf-8?B?ZEllTmNpNlZyOWdEZ3Roc2VSMEhZaW9oUlZsbWhJUGtOR0ZEMVErWVU2bHNK?=
 =?utf-8?B?SUpweWplS3N6ZzFGMmNRdXFhYzByaThhNUsrZXZPeUd4OElETVFZKy9Uc1Nn?=
 =?utf-8?B?OU41NExzU1hFNVo3N05UemFySVNXMlo1d1hCRmRWb3JNT1liZ1dlMTlyKy96?=
 =?utf-8?B?dmtwbXc5d0ZWbnNqdTV2b2FZZE8ydXpOdjFmckx3N1dZNWxpc3FiMnJXcnBT?=
 =?utf-8?B?Tm1PQithL2xheFJJQmFmbTNGTkRzRE9JUGpteUhYOExSenphZlk3QWNHdW5G?=
 =?utf-8?B?S3dtZFF5QWwwUElhT0QrTkltK0d3Q1Fsc0V1QzZmT1ZzTFlBanh5SGt0WDZN?=
 =?utf-8?B?RE9KM3A4V1pmNTJMajVFR3Q2Ri9yR2x4c0RNUmhTWFpuaWZiS3lPSmlSYzBw?=
 =?utf-8?B?VkEvNTkzalFqODVMV3h4SG9kTytOUmlOb2ZNUWdPcGtBQWV5cytQN2w3UmRl?=
 =?utf-8?B?UVpmZllXekhOdWIwM3BsNWR4SWxnbkVaMjluZE90a3BEMVhyY2Q2YTlsRFc0?=
 =?utf-8?B?MjhWYXlUK1VUNTBiUnNzcVQ4dE41TlVKREs5OE5TNDkxalM2TjZURDkzRjFX?=
 =?utf-8?B?MGZvOEpPM3FlckhlVlMrTHp6SXZBYUhUcmtGLzJxazlYQUw0bXZlODhWWEtp?=
 =?utf-8?B?ZUdSUWxZR0xnUm1Ob1cwVHI5UzVtNk1COUJVTHZVRk8vbVFJNk9ZMGIydWMy?=
 =?utf-8?B?RjR1RlRuNmZFRlNWaUsrbXhKb25oMy9VNVFkbkNIWUl2Ynp1b1pnL3FqUUFW?=
 =?utf-8?B?b0svN1JEZlZLZlBwR0R4ZVVTK2JoUXMzbU5lUUpBeXlkU2dHSFk2TVZYM3Zs?=
 =?utf-8?B?TlZ5Zzk1T01CNUd2NWNBaXlDdFliSHZ6NnRiem1KUDBxR0kzNWs3ankwYk1u?=
 =?utf-8?B?aWFBam9QUVl4S1FZTkVNbjg3VnR3VmZQZ2l5OXdNUGlhYy8wT0c2OFBWdWJN?=
 =?utf-8?B?cGxEQjVHT0hkS0VBOXM0R2dhclFYeFJyNStOdXRyenZOWXZrRzg2ZU9aQUdx?=
 =?utf-8?B?V3BzVWdIZzVOMkpnN29RUmozSUlYNy9VcnpQZnBHbnRvcUtRRGdkSW84b1o2?=
 =?utf-8?B?UnFOVE1OcGlTUldrTEJ6QklEUmhWOXpySHJGWEJsaFh2bUUwdTNVMEEyelRU?=
 =?utf-8?B?MFR3VHBmbjlSQjF2VlBBWFRCUXYzUHhwdk1Ra0IrV1d4dEEzcU9md0gxdnhN?=
 =?utf-8?B?dHZYaFRwSkdjOTg1Vk9hdldiQUROTEp4QlVYdWFmeDhicGJ3UXk4UT09?=
X-Exchange-RoutingPolicyChecked: QsC6kpIY+BatCVK+B+TNxR6g3Df1BlGmIGItSsReck2gMSYB+Mmmy77PXlDI0YseZCfcGn6ky4Znts1M3duIJMUgJLIjdAZRhTxnMXf6c7+6fttXkPDMFT3fBaqTZ3kLman7iAR6trZet3X1fAxPZJYfxmuF7/JOiNSHMYw03vnGcRMjopd7oqsD1iZy71TL0y8YJ0bmIrkcxptLWuMD/KoSiuJ703tZua86FBtB17rvS1TOJ94ivvEGpa4jhwPDs+MWczCFaaTGCF5wYz5AkRWjOwnqMKWXoYpnHCQruPICVW10KOJBivluriKBkeHbd70PGSOKUGScQlq1ip9/gQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f4bb2d76-d341-4e2a-d68f-08df55fd800b
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:05:37.5045
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gesOy2o+9ac9WC8wVTbF1T05zbLe4DmxEog+vqpOp3S+PhKXBnbjUrb2CkeXOmFSv6t7wy3K+d16yCJOLWdVeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSM1PFC0B76D9CA
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 08:55:09PM +0000, sashiko-bot@kernel.org wrote:
> > [...]
> >
> > +static bool is_xelpdp_pica_hpd_pin(enum hpd_pin hpd_pin);
> > +
> > +/*
> > + * Remap an encoder's logical TC HPD pin to separate north and PCH HW HPD
> > + * pins. The north mapping must be an identity mapping or disable the
> > + * source. The PCH mapping may select any TC HW pin or disable the source.
> > + * Either source is disabled by mapping it to HPD_NONE.
> > + *
> > + * TODO: Make the remapping generic and independent of the platform.
> > + */
> > +void intel_hpd_set_pin_sources(struct intel_display *display, enum
> > +			       hpd_pin logical_pin, enum hpd_pin hw_pin,
> > +			       enum hpd_pin pch_hw_pin)
> > +{
> > +	struct intel_hotplug *hpd = &display->hotplug;
> > +
> > +	if (drm_WARN_ON(display->drm, DISPLAY_VER(display) < 35))
> > +		return;
> > +
> > +	if (drm_WARN_ON(display->drm, !is_xelpdp_pica_hpd_pin(logical_pin)))
> > +		return;
> > +
> > +	if (drm_WARN_ON(display->drm, hw_pin != HPD_NONE && logical_pin != hw_pin))
> > +		return;
> > +
> > +	if (drm_WARN_ON(display->drm, pch_hw_pin != HPD_NONE &&
> > +				      !is_xelpdp_pica_hpd_pin(pch_hw_pin)))
> > +		return;
> > +
> > +	hpd->hpd_map[logical_pin] = hpd_xelpdp[hw_pin];
> > +	hpd->pch_pin_map[logical_pin] = pch_hw_pin;
> > +	hpd->pch_hpd_map[logical_pin] = hpd_mtp[pch_hw_pin];
> > +}
> 
> [Severity: Low]
> Should intel_hpd_set_pin_sources() and the new mutable mapping arrays in
> struct intel_hotplug document their synchronization and lifecycle contract?
> 
> hpd_map[], pch_hpd_map[], and pch_pin_map[] are updated without a lock, while
> hardirq handlers such as xelpdp_pica_irq_handler() and xe3plpd_tc_hpd_pins()
> read them directly.  The function also only updates the software tables and
> does not reprogram interrupt mask or hotplug control registers.
> 
> Documenting that callers must invoke intel_hpd_set_pin_sources() only while
> HPD interrupts are masked and no HPD/TC readers are active, and follow up
> with intel_hpd_init() or intel_hpd_irq_setup(), would help avoid data races
> or stale interrupt masks when runtime remapping is added later.

The HPD maps are set up at probe and on system resume, before HPD
interrupts are enabled. We rely on the same ordering for the rest of the
resume-time interrupt setup, so I don’t think this needs a separate
comment.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207192418.1584765-1-imre.deak@intel.com?part=3
