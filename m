Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957582;
	b=qHUjwEWACKO/6UDOC5PvbETuJZilhdKyQsWX5j043YsxIZGq51meT9PVluLCcQb02jQZ
	 FsbLSP9xL6N7caRrlD9N0vKcjMCURJDgkgB3RiydzjLGD6Cp0h/uDCUv4Fn2MLm8CGSf/
	 oIFNPLlA/PC8SjZUykLyokvXZtAYHyQmKSucIigtZkJkM2TDxE0124r+ej4p3E7if9ozw
	 TtxhQyi4toZY4CmhjwkpGPuJoxL12w8OJxC5LDBtUMg7g0MlOEZzt51K8vXqhhFyFYbG+
	 ecnLRSu9L95O+jdWozd6yK00vORar+660BLdvYftT22E6ZN3Ol7vyuVue6nc03gZJrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=9dAmrCyomqX9pgV7/5Oa4PLGexMVOV5rJ5/63/LpQwM=;
	b=vIAq1+V1v+ttt5roXg09qbgW3JLI+kVWD/csaituXR579FfIKeRc1E/aHGYIudBv7CYn
	 mo42fDsBoGmMAJyE4BMwyO7sW7DixyS1b+IdaH6t39EwbiDRJIhHwZ7v6lDoSSBjoV/DU
	 NgaOhmE5vzlwNjxlP7gj8HLt9jKAg7zmuhChCVPr09REj9XGRQfCWJcslVP252pZ4UqLg
	 U1AcpdD3jhdVs2JOvagCOfZTOlC8jKiENK+8jwWz54ahFWKxgD2+oaz0aa11CCmibC6b3
	 5cNhJaTw6iQk3LmzqvOnrOUJPeeGVkal5EBd+NE+ZaHeieCXfQ0eFaCnhCf6YvY6XWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J3slg1xY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E1A606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 16:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J3slg1xY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797957582; x=1829493582;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=9dAmrCyomqX9pgV7/5Oa4PLGexMVOV5rJ5/63/LpQwM=;
  b=J3slg1xYeEgygIeamskmUxmxmsNcYxGCRUL+WDmuvFjOCzhvPX0b67GD
   z9vZTbCKryW7Ftaz5ZMu/ptbm8Dv93xtUQI+Y2hWELa1shNecKH4U5/tv
   Nr9pinxy1QH+MPEsQFAd0q0OFsf4Zc4KrPOsgsw8ojVzyP33hfj1PKE24
   nU5eAgAdZNKNq3djY35abk0zfYP/B/qRnGoIGUusLAztTFQrlDl1O0VFv
   ula+EWG1HvTrxvDtAGtWrBZcBQZzVoiuEi0k8bkksGofvNJvOkfDFSinC
   +PWVXxCXNgV7D3COtRwuBCRgTL5A5ei4s6bkbeg3mymAoNcCnR+RTPLzM
   g==;
X-CSE-ConnectionGUID: HDl/3ueIS9mXGI0yz9g+YQ==
X-CSE-MsgGUID: Fqkvn2N3SHipaGySYbHxrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6956573"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6956573"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:39:42 -0800
X-CSE-ConnectionGUID: 1cvuWgywR8iree1nXJieKA==
X-CSE-MsgGUID: bKrclT1SSbqWCULbKRPzSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20807450"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:39:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 08:39:40 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 08:39:40 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.65) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 08:39:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=toipC90scKHRIE0h0JcOgyiqfKFou6i4mgH0R8SCUFbg8Ou6OQUBdZsg6PnxhptiV0LhLNsKzIBnRPq9rIReThrdUOZxWOMU89uLBL4mYFGJSUdl8eY2hs1aZCEhg6kxvP6Dl96m62Vksd874B6yBMOuwBYaatz6S6qzOz0XYjDQMz541gRcpZG0C39/i+qrcuuADcK24BvNBzOPNB5kJtht6rJAKDDGBQ4P4Yfusq4w1vEpDBtPvqJSVKlCv2gWEQFOkb/HdyAxYeuwAEBB/YOp5vTwnixGwwtDO+xb+AVLi/Vd6S+sO0rDIlbzECPJuG/beS6R3R6LybIRwEvzFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9dAmrCyomqX9pgV7/5Oa4PLGexMVOV5rJ5/63/LpQwM=;
 b=CYPmUDDG7DfbAWI81+c83w4J2GPWVS2r5r4K/63i5I8PUD7JOoBU4BsOa+YIz4sVtLOjOpjXUk9lAmm8HzwtEZMIOk6r/pmvPlb5d4EMYdbk2DmjagNfULpeo6czrnFVakOn/f/nuQ6UtHp/fw94qk20eawMQAx65lggMcerx7lmbzTKVUUFjYYHnU5EIRR+PqA2pAeRIyRsPvnZeV3oLLnaUbE6aO1iynpgqDah5EX5aQGjZ2Ze/atc3fc5v948f63m6YFqVEPguHuLjX/7RTxWbatFj/rMkLSiZhwFoCQ4Ev+bLYGAwTUt9WPFszrlNsycEW2yEl3nJfuJRjgm6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by LV2PR11MB096679.namprd11.prod.outlook.com
 (2603:10b6:408:413::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 16:39:38 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:39:38 +0000
Message-ID: <f1af3906-25a9-423d-a6b1-65d50afbae28@intel.com>
Date: Tue, 22 Dec 2026 22:09:31 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/7] drm/xe/oa: Restore the exec queue's own preempt
 timeout and timeslice
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
 <20261222153843.2172841-11-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-284543@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-284543@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0160.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::8) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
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
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|LV2PR11MB096679:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ba6ccf7-10c6-4cdc-69b1-08df604a2b4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261009223027099003|261021121427099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|11063799006|56012099006|261022075727099003|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: hRQCz9xSFWhIcJ/ANs4YGTj0DDR1lXHiMl8Ij90DwuyU+32TvAeD3GmmAOVN2RNlF/tmRh5yCJKlY4ND1Ulng2zevUw9QDCg5NUTsMln+mQMaa7oAEJ5C12kfdNigkEklP71O21EV2pJKmW+djxAEOGblttl/Btkz/ftg9EggcwbX+ufo9tzmtKMP0Azu++gAfPj+H/JDWPAIVazkyXe2OqRDik2CuWvDcAtNO5f0/GjWzQM8OZtljAGciAyX0leCiVzOYvCueiyut2NvzGEtheYsOxjoNBYBRjXqDk47jNT+vYvX5kD6Sb+lKHfkVGIPYzdCmEsd2l50wpHcaur2tLiUqa7A8AlW3f2xt3SuYVedWsLeKfLKImOL0vv9yYRhLzqL/qD5hBEkImdfj1UBCtwWVRduLih0PtqMz5jA+9Bi9WfbZrJSCOZL3zGHUYwpqYZe9ipW6AYU2Vnu3H4NvRNWYYfLCh15UYCxXt2PXmwk2CYITWXzHneK46rM8r5PwQEcjTEMKOGwatBiJ06CqI7nVJ8A8yTVMtjETXnBsNzZPeUPkRnPrPsEKlM3pEKzUp8YJISOM4fHdOD16CrQW8q88dk/hScPZ0ay32tP0KERS4oEbaDnPY5f/KeoaKHPnsHr9KimSyTh+zMS3iTYIkYyuUs7Dm9uEcE958OYuY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF691668CDD.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261009223027099003)(261021121427099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006)(261022075727099003)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cGFKSlI3UkRLeXdmT0w2OVVLc0RENmJRL09NTGhGWUpBOXlmY3JFTFA4emRB?=
 =?utf-8?B?R3NyeGRCUDZSSWQ2WEIyR0w0VnJQSU1XRy9FWVpEaStmeWd2VnFSV2R5aGFy?=
 =?utf-8?B?dzRGSWRvWDRQMytzRzZ4czdvakpTcVZSZ2lKRVFaYXZIMmFsbFhLc3IwQ0tm?=
 =?utf-8?B?U3huT2ZVSzcyejQzS1MybExRWlkwbDJuOGFVMnZTejJROGFqT2w4ZWg0dEpS?=
 =?utf-8?B?ejY1KzAzWEJYbHVrU294OFE1OFBuRnhidUsyVkIwbGpXTGJpMmZFNWYwTUww?=
 =?utf-8?B?WEZzWFc0TkVRYnM0S3ZWdTdvaGhIQXpPWERPeUF0MHVaZVZGMEt5S0dyZ0FH?=
 =?utf-8?B?ZnZab1JzUWl6Q0p6VzFCNWRrbllSM1dlWHlNeGY3K0dvUVJkVWhXRVVBS2ov?=
 =?utf-8?B?ZjgvZ2VDN0Z4NVZDdzl1clpDMU1VRVlnb09QQ0xVN1hQb1hvVE5XbXFqNHZB?=
 =?utf-8?B?YUNGM0RVSkxyVHNaNUFvQ1EybVV1dS9YVGpCdUZHbk83MUJRYU9JckhqVVp0?=
 =?utf-8?B?THIrRDFsRzlnSWlMaHdpaEpPa2RqV3poVDlrazJKR1l2MTFmWXh2ckQzb2Js?=
 =?utf-8?B?b01XSVB6dFR6Qy9mSk5qY2lHbUdNWE1lcTkxN0FxQnRjNW9MNThEZXpSNHEr?=
 =?utf-8?B?bzF3RlF1aFJiUEkrZDFZN1NKeGFuQ1NJOU1yQXpJcTM2amh4TkhKMmZYdW9E?=
 =?utf-8?B?RW56UGIrczVjb2lVNmIxSzBTVGFFV2xaSzhPdjdtZk5IM0xyRFBVWENCV0l3?=
 =?utf-8?B?Nk12NXo0ODZONnYrREFkWTZscllSMS9aUWF1bE81UmdYSVV1UGhXNkhYcHBF?=
 =?utf-8?B?Mk1Zb3pSNExCQUQ3ZThWVzhkZHAyd3JHY1dkYWZZOGJJQ2ZlSUhVY2lkNmgr?=
 =?utf-8?B?QkYxNmcvcURoN3EvbEJrK3FWYStTTE1rMWRreHJRL1B6YXJQdGhXWjBrRWJv?=
 =?utf-8?B?dmdqRHhScGZqYmlEZzFaajlyQVVweTlWK1RrS2lKYUJVWXpkV0pyOGY3T1Ju?=
 =?utf-8?B?VzBOdWlZQ1diSC9RRDdIN2VmeHBXdGVmaGx0ZEdTbnJsZW9OM3dHS3JENm5Z?=
 =?utf-8?B?QnFkU1hxajJhVktFaTdFL01KeEZWWmpFR3ZZRXR6YVlscmFNeUplb3JXOEFY?=
 =?utf-8?B?Y1hwWTJ2NENSVGV6UHRkQm9LWVNUdlNQZGRXK1VuMFI1Z0lhdkJoVzliaGt3?=
 =?utf-8?B?MjJwcmtSY3QvNloxSlM0R081WEFMeU80RjFYSzNJTGlzdHgremt6cWpvUVZZ?=
 =?utf-8?B?RGUwVmZrc25GMlZ0Y0xVUWpuUmw1aHJGN2pJR1dYUW4rQkdYenlVMkRtcE5w?=
 =?utf-8?B?MUxic0ZhZjBWRlg0U3VEWWRxbTRUUlVBRFd5R1V5YktKTCtVZURCOWZDOG5L?=
 =?utf-8?B?c0QzY0pjOU10Mm1henJnNjRrSzZ0eFhscUhBL3phVlhGLy93ZENHdEtZSjRu?=
 =?utf-8?B?UEJqeXE0Z3phc0QrL05wMnNWRlpRa3haNjhTbnVHUjRJcGFpQmhLL2xhS0Ny?=
 =?utf-8?B?ZWxla1NNQjNmMDFsb2hlNmtNMldvUVFVNngxcjkyUThFU3hpRkVWRUt4RnhQ?=
 =?utf-8?B?UHc5Z3RRYWdGaCtQNHhLRDNtQ3o1TmRseTJNOS9YZEZnd2tVdEk1eTZha2VK?=
 =?utf-8?B?bmFCVzRiRTIwVmIzWEVBNFZGM2NmL2JRNU1lMFlLWG9maHowY1JTam80bExO?=
 =?utf-8?B?QUFuRlJiS0p5Y0tFaFNOeWd1SnI1MWE5b3ZLZ1VPbUdqSmNmNGE3ZWVJZ3dZ?=
 =?utf-8?B?OWlFOFR2UDBDakVPbVhUajlKa0pWbmE2ZTlRalFPMjA5S2k2NTN3VHJ4NnJW?=
 =?utf-8?B?aEJHY0hwMFdPMVUrNU1CTWxKZUZBT0hya3dydmp5bDQxU1ZobFJjSVAyK0pF?=
 =?utf-8?B?RG81N2FEMkdEd05zeGNzQ1h6cjlFU0ZKT3lqZHdFYUVXY0lrdzNOMm5BMHhP?=
 =?utf-8?B?ditrTDNyRENOT1YwdUpIVlBzS1FsNGxlOFd3UjZvdlRXYkJNQStscXBvVEUr?=
 =?utf-8?B?RERNalZsTzFnd3hNWG40dFhmNHEyN2tQTWdvay9MQWFraENQQkRzKzRteXZ5?=
 =?utf-8?B?QlExRHM1azZ2cWxmYUJGc0pZMjdnbU9lNE5uaHZZRWpjc0htcDJ1bG5rWHYx?=
 =?utf-8?B?dTFhN2I5dE1haDdURWJaeUtkRkRFUlRQZGRsWTV6UGM4T200eVVuL3VxcGk5?=
 =?utf-8?B?TzRuczE2UUxEL0Fzd0NKNzlpLzFDeDFWbDJzNWdDZVJFakthZnZSM3JadHhl?=
 =?utf-8?B?VEFpQ3NoVTVNZ2dWbmd1eDlMRkNyUEdpMitxQmNFeVdDOTNyK3ltV1AwYVBD?=
 =?utf-8?B?QzBxazRJaW1IUkxia05wcnJvSDlPcEd6cmorclNCSE4ydUVqOVJnOGVhSUVt?=
 =?utf-8?Q?fRUtD/LsRywTaQ6s=3D?=
X-Exchange-RoutingPolicyChecked: igsCrG9yF3SNHb5oG53VvFiFDpTsg4V8faogIGH4syrDMYhp2hKZj2nfpg3eCQLAO/KBdtG1MBIowSqxrkbxt5Mvge6xJVpjpoWDIHctA+7/Y0fTvXYxGPBonLzcpsAv0khUbtt0he8TH+PQoDlibAxna1rR5QQrxmHoM6lLG+Cg/i1aqrqqycxOv/KTrLQKgy5OjTL4mhcjsxK8lfA0oxQDey5G7Z03ZVc4W1V8OzTd/SKEtKrJMZK83u4zikkZaruEGGNAs6Fcs7asGTjDCetHGaGh2qh7dyPszsBAGKkAzbKm9xtAr7TtdmvdsF0oy/16Qt7C8iyPbdRNPa61Qw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ba6ccf7-10c6-4cdc-69b1-08df604a2b4c
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:39:38.3553
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MEOTtYaGOUYbb68GxC5D/bCADLQV06BUoTzZOXM2Bxc4rLgD+aHCn6bBo/NWI7fa7aOeOvKtsYq3bq4gjxBMSbBUBg2l6Yu+QMfPNJ7rgTY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB096679
X-OriginatorOrg: intel.com



On 22-12-2026 21:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe/oa: failed sched_props restore leaves exec_q stuck at
>   0
> --
>
> commit 46fdc56a7f4e7cc0cc325bccd831b7c7a1ddd881
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
> drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice
>
> This commit saves the exec queue's timeslice and preempt timeout in
> xe_oa_stream_init() when no_preempt is set and restores those saved values
> in xe_oa_enable_preempt_timeslice() instead of the engine class defaults.
>
>> diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
>> index 2b88f3fa210d9..081ff077ab455 100644
>> --- a/drivers/gpu/drm/xe/xe_oa.c
>> +++ b/drivers/gpu/drm/xe/xe_oa.c
> [ ... ]
>
>> @@ -1956,6 +1956,12 @@ static int xe_oa_stream_init(struct xe_oa_stream *stream,
>>  	stream->periodic = param->period_exponent >= 0;
>>  	stream->period_exponent = param->period_exponent;
>>  	stream->no_preempt = param->no_preempt;
>> +	if (stream->no_preempt) {
>> +		/* Restored on disable, the queue's values may differ from the engine class */
>> +		stream->saved_timeslice_us = stream->exec_q->sched_props.timeslice_us;
>> +		stream->saved_preempt_timeout_us =
>> +			stream->exec_q->sched_props.preempt_timeout_us;
>> +	}
>>  	stream->wait_num_reports = param->wait_num_reports;
>>  
>>  	stream->xef = xe_file_get(param->xef);
> [Severity: Medium]
> Can saving these values on struct xe_oa_stream permanently lose exec_q's
> original scheduling properties if restoring them fails?
>
> guc_exec_queue_set_timeslice() and guc_exec_queue_set_preempt_timeout()
> can fail with -ENOMEM, leaving exec_q->sched_props at 0.  Because
> xe_oa_disable_locked() clears stream->enabled even on error, neither a
> retry nor xe_oa_destroy_locked() re-attempts the restore before teardown.
>
> Once that stream is closed, exec_q stays unpreemptible or non-timesliced
> for the rest of its lifetime, and any later no_preempt OA stream on the
> same exec_q snapshots 0 here instead of recovering non-zero defaults.
>
> Storing the saved values on struct xe_exec_queue instead of
> struct xe_oa_stream would preserve them across stream lifetimes.

The restore can only fail if allocating the small sched message fails,
and the existing code already leaves the queue at 0 in that case when
restoring the class defaults. This patch doesn't change that, and I'd
rather not add OA-only state to every exec queue for it.

>

