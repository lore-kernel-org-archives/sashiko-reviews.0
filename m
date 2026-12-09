Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824733;
	b=ab7MUBLgb7lI8zWpIhpY7yYzuqLHgRNPoYzVMnHdmBlNWgwOHcFsvlc3HqVig3/Rv2G0
	 6FEXHtY6LYk+uqSMbPH4AneTHvL6qOrvS4NlC/1+CPIUAyumnqc+WRyVEeylWKaPExPTK
	 MeKjJurL9tTT9HpVjY2Waxh0qyMcyge21dhMtWnEtmkmU+ZCL+On0pmhJZhEMJ7Nrh4GM
	 yRNbtDusTjd33asYnb6/+dzaWH2FJDN+CMkAljiowfCoDB4eqtcWK0iOGmwf5lZ6QCkfl
	 Xq3EAlbQIYMimqwca80hmSVyEd/IjxEhlRpx5oaGffhpohfb6a+EOQ8S9TYEndZrm9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824733;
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
	bh=ex3oO+07lVq35s+fPQRNcBGCEk/a6w4OBhvbacdNJcU=;
	b=j7RgCI+j9HSoZhV4AWFzWciDwvh/LA/DngAuNxYpHcVBAuCcZxIj2rtQypiqWu7vLFkQ
	 ceRsHAQ0KIvDuRZwIpd609O7eAkb2Av2GcFR6lrnITWL2ErJOsTKYmk5N2ayjH8WHkG+8
	 Lb+9HBo3FClzsC+NRribswfFjXzNW+Bc68CSwvNAWOpORpyN1fCPsKioyY32+fLAdEBm5
	 FKg/jjFpQWUrPJZXzLd7JwNvfECw2BCsBcKviAxD51vDHNGS4Wny2EWdVvQKqW6U0/dcP
	 VMEldwr6PokZ7wx7kw1AExjBC2KyL92T44pNCx4GY/T+5CwGOnwG3ZRVAXqOanVPWUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SIW9JU9O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D20606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 13:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D20606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SIW9JU9O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796824732; x=1828360732;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=ex3oO+07lVq35s+fPQRNcBGCEk/a6w4OBhvbacdNJcU=;
  b=SIW9JU9Omhf9DhXtVL0oLSP+83v0tPdefuEWb/41jvnMY2Y4igsBO7Dy
   7dGCM5dlQmUv1FhSVQ6TsNbyZ1SuxddS2lQXDAKq4hfKvjoux6mD410Ks
   lEeCStT1FwcQV5kG046dCt3OSIrG7IPi7W6N72ia3EgulG9d15uWHxi8v
   bpobSbVrYdlTY0DtxIsRQRAjmo4z0/uCyYKEaym1h9olnF/IrBZ0YSYv9
   bj/IM1njEeq0fEL2HDwxHg4F9T1IUGm4/m1iv6fuvzS8LTInKIoGgrQAX
   0rHAsEShdnbbdi4A2Qr5Hdhxf6T1BowPGOTJ1tfTApNInVpFaoJIdUc/c
   g==;
X-CSE-ConnectionGUID: fsrth+ZRSh+c/9uFqJeKQA==
X-CSE-MsgGUID: 54V9XcZORlyHJggKOLn2UQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5801681"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5801681"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 05:58:50 -0800
X-CSE-ConnectionGUID: S2VqttRdSVGkER6ITwKkVA==
X-CSE-MsgGUID: m+386AcuQYWCBoil0/NPYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15408101"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 05:58:48 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 05:58:48 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 05:58:48 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.38) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 05:58:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UvGAW7dXdQrI88p89a+zroDaKl3LAhqo9SY7azpmQ7tRRItnWSWldFwPGL8tclAOinIduLYrFYTxp3+eq77nU+4ckVSfEtj9K+2nHJRer6OK7PRijmj+DlRFM74qqNshU+YVA/yQO5lwDGV5kfTDAWksDoJ/7O1gzQRRf9mM09Hd1zPX0sQ6+qyU/5K8CsBLT45lmKpszHaeKLa4uENN5ArtCDIwTb73sWkDGPPIRflZtYpfsIera2uzMSmA4tjJW0MFZuAqiC4rrrqRQ5hxLAp+XK3cBfGrzqiWhdSRr2r8gjFjvDvFJDawX9qkUu964rIoQ9rYeCGlF5tecL9kOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ex3oO+07lVq35s+fPQRNcBGCEk/a6w4OBhvbacdNJcU=;
 b=nBNTvfgRolgRUgWppbbCdulznsHVKR2vsod//+4EQctyv6rK7zhecBcCKhQ0LSgyJNHzzsWLM17MyxYurS5W25sRk/yI0mLJ4jFfM+Ev51J1hq1yEBIZL3ZVTslqArBL5u5NZ0m1Sqf8Oh/zPDRwVihhFIAC2hDOsPgrQCIfjfwFEkE+rTgD6JdU+BJHjeaTf+DIVQFlbK5mr+6KXxfQoSUAP6K3H4Snp8B9+c7OoWOrZLTHCskqQZ+0uwGr6+aDIlGELTlDzSJDKQJN+dkE+TyE4rD2QI++rc/ZwF7v9Nc/HDb/qMIo5YlEli13t+jfZl6GZftroVQroo7tFPHKPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by CH0PR11MB8165.namprd11.prod.outlook.com (2603:10b6:610:18e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:58:45 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:58:45 +0000
Date: Wed, 9 Dec 2026 15:58:40 +0200
From: Imre Deak <imre.deak@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 01/13] drm/i915/dp: Allow rebuilding the source rate
 list
Message-ID: <axlekJoZeIdT9DXM@ideak-desk.lan>
Reply-To: <imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-2-imre.deak@intel.com>
 <sashiko-outbox-254989@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-254989@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV3P280CA0031.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:9::22) To IA3PR11MB9273.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|CH0PR11MB8165:EE_
X-MS-Office365-Filtering-Correlation-Id: 686377f6-bf3e-43a5-9f6e-08df55fc8a6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|261022075727099003|56012099006|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|18002099003|4143699003|11063799006|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info: e2c8hlisS7+eGJRZ1+rxImbd9BsdsMOyyYuqIxVUNkjBTnAcg5zkyc4TXyu++qlZ3i4BRtBU2cEqdi5lCp04ENQg7bWhPhLhcFb9GwHEX2Q0EBRnvqMYoOBQboNR4Wqv7kEN9Dj19OJyot0Eifpi0jpEiiuKkOXksZMVNX+YTAqXxAhpd4ZVSZdIkvsf3ij4RxE4XOmG2rvcI//dUZc7RLDxPK2P/Apah84DNDnV1y0XjV/f4/Uu5yarwsPcFfYDlSZ3jpF634Ol5cPEx3RHyMJjjYB96xia1NdWVCP50Ju8+CqG2o6MyG/lp8f1TfcTNq39ZP44IHEHxJVgVk2rNF3Rn17gj7zUlZHc88ydHL886SDU9N+U0EfDxGTJ/+vnicbEE2e5Om2VzIr4rEOwEGtut/L5Vtu5sP1lk90jHp81LA1X4tb6/Xbs8wlKB3lGbzxZ2t4LQG3KYBKRuhQ3B3Kh0VXTpbfCt7/n/3acdSNRgm1x5fMRMF8fRhXZTck2KTTXgMenwVBVuUjUBuDyoIQfwRrCzMLSShYnTT5xx860I26EgavbCDmDSFRZbbv7ttTKjw0B5PPOsaxkynQfkc7ub1ST+Kq/B7jGR37JJ1k=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(261022075727099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(18002099003)(4143699003)(11063799006)(22082099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RlFkM0xYVWs1UmZvenNRZjJLb1YySE5nYUFkOERFRmM0YVVmejRReXBMbTA0?=
 =?utf-8?B?QlVoOTBLMFpkQXBybWttUXl6bEw2VEJTdnU1SVpEQmlBVDZpV0tYckpKZ0My?=
 =?utf-8?B?MnYyb3pBU1NMRThGVWpiNWxTbmw4MHJFYWtHSXQzNWhHK2RWcndMZXY3cjcy?=
 =?utf-8?B?cDIzeldUVW5IMEdVVGoyZVc2WFVGT2pra3VjbkFZZE1TdjcvUGN5MmtKVFJP?=
 =?utf-8?B?Q1BkQ3dDRjJ3R2VGaWozTWMvVXFvY21Yc2cyVGlmendVdmZvaTdKalpUWTdF?=
 =?utf-8?B?b1BSTmdGVzQxUk5Hcm9vU015Vkk4aXYxMzBqTm1VemZvSHA4NUV5alJBQW4v?=
 =?utf-8?B?VHFEVVJtTitzKytLZzd6WVU2L1pkdUtORk9LQlNnVTYrOTRYSXlyYXJvQzU3?=
 =?utf-8?B?QzRQUmF6RDhMMU9sdlBPSDFKcEoxZlhiT3lYRk1uNGZJdHdPdlZ1UU1XenJu?=
 =?utf-8?B?OHpYQTEyR2NmUEFjaHdYTnoyYVg4UFpWRWE4Z0p5bFplNDcycjlySTFaMFVy?=
 =?utf-8?B?NWZoOHRQMk1zMnJJQTlxZWFQZWd2ZU9RMVY3bWRTWEcxd3orN1FkaXRHZnJu?=
 =?utf-8?B?VE5rZmFDS3BaYlFHUjN5aXBKZExDK3ROSDFjRFRPbDQvNGc1bjlOZ3ZqRHhC?=
 =?utf-8?B?RGVCY2JOdWZQY3Axdnk1TThOSTc5VlpFd3RPVEI1NUFwcDFOOWtlY0wrVit3?=
 =?utf-8?B?K2lYb1UwemJxbk81aU0rbXN3ZksrMWY5M2c2MWhVazd5ajduOU1NU3RmWXRu?=
 =?utf-8?B?VXJUTlVEL2g5blNJVjBZaFFUYWQ4Vkd1L09RdjJJYi9FYVFjcFR0bmhCdnBN?=
 =?utf-8?B?TU9MRHJrNld4Q050R3d6U3VPaXdOSW94elREeGZjYWRkUDVjOENMQkR2Qmcv?=
 =?utf-8?B?aVNYcDVtdGo1dVZCanFDM1RZYXBsRU5YdGtBbU0rSU5YRkxKVFM4TDFxUjE4?=
 =?utf-8?B?cTl2RERvdUVlMGxSWS9FRmNzVHY2a05HWnJ6WXZQQ2ZWc0t2VU1RVVhzVjE4?=
 =?utf-8?B?REh2aTNrcmJrNWduaHcyNTNXR0VES3libXlOUUJzOVJvSnJZcGZUVEJuSjI1?=
 =?utf-8?B?a0ZsM3dXa1Y3WXdrZHVWZ3pZZnBZM2x3elA5S0l1Q3BIc1dHcnJNVWZkWmdB?=
 =?utf-8?B?aHQ3NEN3QjJtejYvWUs2Vld4dk9HOHk1WjN0ZFIrVWxDUysxWi90WXo5V1p6?=
 =?utf-8?B?dDV0VURXd25ERWNtL3ZJRHVVRE1kemE1a1JrdS9NcGgwSi9rRmdNM2FsVXdE?=
 =?utf-8?B?ZkwzREdnWWZRRGpFWVcxZjlhSmgvZHgrbFlwYkFvSGpKYkN6SWVmUGtIM2Nl?=
 =?utf-8?B?Z1IvL3lXTWQ1Q050QXhqOWtpMi9FeVNwVSthRU92UmE4cFZNaXc0OENhZlF0?=
 =?utf-8?B?bXd6U0lRZHlPOGlSZllpVjZBUVkzZ1hyV2h5NEdFUjQ4bDRsQVRPTkdCd09O?=
 =?utf-8?B?OU9LR2dZdXlUOGNHTS9ZU0UzcGF5ZzdkeEcwaTJQL2pSNmJ1TFBQZHBUZ0Rp?=
 =?utf-8?B?RnFMRWQ0Vk5RYmR5Y0hOaXlIaWpqaTh4M1g0b0R5YnhjenZsN2F0Rm4vOUpD?=
 =?utf-8?B?TzlTTjhmTXNCNzQ1cG02dFpXdzBqc0lrUGxrOENPcDhaNjlNdFgrQ0Q3SHhw?=
 =?utf-8?B?U3lFVWNKMXJWWEUxNXlFdGtKYVMxK25FS0xQTTdSc3FVNVFPOVY0bEpKMk05?=
 =?utf-8?B?Y0o5UGVKalhpTFJTYy90U3A3SGpOcnE5VCt4TTRjSzdMcVNZcjU5UlRXa2tu?=
 =?utf-8?B?TXVDb2E2a0doV2tzQXR1YU1MdnVadDd1WFdyOVlKaGZDK2MyWllSVlUvTlJN?=
 =?utf-8?B?QW5BUHlmSzByUnh2TXhZZngxSDhGTjZHSEhSNUd1THFIT0xNTjJPb2FRREND?=
 =?utf-8?B?c1IzSjhORDJBMklSYVhFNjU2cUMrdE1MYitraFM0ZXRWbHZxOEd1Mjc3c25Z?=
 =?utf-8?B?MzBYN3lCNDQ3cUc1Sm9pYkRxcmE0bHRkMEo0ZGJOUW9SVVpVOVhJTSs1bzF1?=
 =?utf-8?B?S0lFYXNvTEE0anp5WS9ueVBuakJiWlZ5Qyt5YVlEK2t3RU85L245L2lsRUFs?=
 =?utf-8?B?WTNMZis4NnpNT0NXWFhDeTk5T0RjVCtsa0YyRDlvK3I4ZkVqaTNaMlc2MWZZ?=
 =?utf-8?B?d3MrMWZ6a3U2MWxjVHBLNVpFMUxPaUZKV1FpVCtqbmZKa1RYalVBTnNNZGw0?=
 =?utf-8?B?QkRYNG9IUEplZlE1MEsyK3k3Y1RwanNTVXhwNzhveDZwa2t6V3F2OWlEVER2?=
 =?utf-8?B?dktRbmYyNzhiN1VBWGFJeUl3QVNnK2wxamYyRExLR2l6K1NzSGoyVHJoS2Rv?=
 =?utf-8?B?eVp0SlJHK3lCSWlSVTdMV2hPVXV4YkZyL3NrVzJoU0x2Rzg1eG5KZz09?=
X-Exchange-RoutingPolicyChecked: X97Y7jmVlvcCaX3HMIF1LvNK6dl5HINS9UKA9fW8IEVODBq5dUatzX7A69un66qmBl8qvpJAEcKmgEalJlMeonZeauNQitMXnpg1DApE+thBy0fhH7VuyW87u9F5SKttX8CiqbzSpCrgNmZvdsxxy0FOLztLxR2XWDaF19kxEOipd2Ms+6qisQaxFlfbT2KB/KzwaSVz524r+w62nta1EWy13T01Vpr/fmlYmgZIRdREc8lIrHXa5A9zqQ1twztKgD73RILM/SIYmy6Ht7Ho+C/baHWW4/B6coifd6m6DyVKZTDwS1cubDnXef9HtT/Xi6q5UAOo7IXSbqABwXQ5ug==
X-MS-Exchange-CrossTenant-Network-Message-Id: 686377f6-bf3e-43a5-9f6e-08df55fc8a6b
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:58:45.4131
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N36xNpYnOs5lG67pWTuVTdxiQLkiTlngW89EYZRBV2vOKMj8IECQkriKjJzEILL9+sUYuN5Zzjd63Eu/qEAZ8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB8165
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 08:16:15PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/i915/dp: commit message omits v2 resume clarification
> --
> 
> commit 8521879c9a6050ae5b5e1ef0149ece135fce626e
> Author: Imre Deak <imre.deak@intel.com>
> 
> > drm/i915/dp: Allow rebuilding the source rate list
> >
> > Follow-up changes will move the handling of a legacy PHY to a different
> > encoder, requiring the source rates to be rebuilt, allow for this.
> >
> > v2:
> > - Clarify in the commit message that only the source rates need to be
> >   rebuilt on resume.
> >
> > Signed-off-by: Imre Deak <imre.deak@intel.com>
> 
> [Severity: Low]
> Did the v2 clarification get dropped from the commit message body?
> 
> The v2 note says the message clarifies that only the source rates need to
> be rebuilt on resume, but the body mentions neither resume nor why only
> the source rates (and not intel_dp->link.caps) need rebuilding.

In v2 I dropped the part about rebuilding the common link rates. That’s
what the v2 note refers to. This patch just makes it possible to rebuild
the source rate list. The follow-up resume patch gives the rationale,
which I did not intend to repeat here.
> 
> -- Sashiko AI review ·
> https://sashiko.dev/#/patchset/20261207192418.1584765-1-imre.deak@intel.com?part=1
