Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681705;
	b=X8yfOtDcVnqBpHZkcE8MhXn/cEW+NSCk5+lcw2zXKpv2qAtZzBq3TEcnSF1pnPe9G7Zf
	 VBHlFCfnKX0+lUyQkRX4ceyGFVphsHt9w17vI3SbW713FJdzF1UGpbRXOd72SsehtES+d
	 7NWkou2k9myyamrSZxwXx1LblRu29bxjDD9olOKYxtU/NUyHCispiud6s1VfRvlYldl6l
	 2J9imObothINUlVPxruyr2HmxUW96WNdgDuxLB5go1+fZOWkt0mvj9RD+MCcnn06VSZLY
	 bGc/equ5dGAFZp2CcfI81hp1Ijx9uDclLGYJDrnzsnisMSHD036M/SolqNPt7UuA5HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681705;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=feoGLrSNmd+7RA4XM52RxWluOXTiLgcBAZIKqWeHmY4=;
	b=HZt9u/+NCkXvmfQksAYskzwtbT5HpR8iaoyfRRaAIqvyVtCYA/NQR7kYC0JQ+c5CcIhX
	 i/DNer62rQ63ZWNDTYhtLrAroGVluJoyKrT8MN9azLE9Ayekd9x5pBjSbd7p5i/tXFOL/
	 FaWuotBvk9ZhINbQnqfx+Dh6bf/wDs9siwpxyRUZ6KRgkpbhDlSuQZ96v53GVvXRcHrxs
	 yM6AEP0zNnCG7qGUAJOcuVMM30dEm46NyZKuQmyiYOlCTjm+e3h+ItHvf8tmlgHXA3Gks
	 9yWoKGFAWNKPJAUYAWsshw7H/GLTQpfpgbcWtyX/BHYqRpKTFI/7X83uU1bbgY33chg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BelOvqud;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4AF606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 22:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BelOvqud
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796681705; x=1828217705;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=feoGLrSNmd+7RA4XM52RxWluOXTiLgcBAZIKqWeHmY4=;
  b=BelOvqudJEnVgzpbNZewKxc4G8IjRAcHeocen1yqjxRTxJvQpNbptMOF
   L2qAfwES2vd0MRBLSnxkPZqYc/dNIOSSM2NHgI1FH4sNCzrzxvdLckP98
   GH0+kdd0oHdm/kR7Ei3WYiRKEjwtbx1925o6cB6g4/Bu8hADZdg/S9Vsr
   8JASkLG+3hnYdciSbPGLO+cYhFponAe1LNJF7T+yKRHcddqRbGsVMOect
   DLDxBbV315ufj7eAZaVpuYtqqiCjESA3wn6Pf0ukjJ0gIcYYjHkpRZSy0
   ZXE9ZBDQzh1aubbQ4EnbHjdVKOH3LB9iZQm7Rz/hB+ossF7y5qBNTjCg/
   g==;
X-CSE-ConnectionGUID: MysqR37SS7iliqbseU1tYQ==
X-CSE-MsgGUID: rtkm+ymRQ6ScQpGxgX1evg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5620286"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5620286"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:15:04 -0800
X-CSE-ConnectionGUID: 6NlQIYgSR+2Nv5GKt6MRkQ==
X-CSE-MsgGUID: k1GzaWExQASXwwZIsWyyZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14691080"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:15:04 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:15:03 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:15:03 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.18) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:15:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MezNq462lRrpa2H/2tomSH9vijkDGeHp1wQwihuYyo6RL10982c4D0D/h5AxHZ2M8P+UWZ54KfCZFRyYU++TmL5kYP0dEUFYuGrihHD42EYxdGWiSB/zctWatBXq1y+1Dh2F6iU28KCJn1iSs0r2m7lCOM5ip4BnMRcZ7Z8+ShwktKHiJq8ifkJQxCqPOZp/JengDzxUms5eVhMz2oNrZ5ctjjnmzCUeK7giol1XLGkM4vxvGqq1WhXO+miuJ1N9LP4NfJ74AmN0TAo5VlcMqAXK8+5lSTFeYQr1QyMeQLxeTr1DEUB0hPPtPmtiZ3J93Qqha1LWDnZy9AXJjXcFMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=feoGLrSNmd+7RA4XM52RxWluOXTiLgcBAZIKqWeHmY4=;
 b=ejSQQ5i1BnIiSXJ1gniTUoAQDJ9Elk9KX3OqMRaW1avZa9KMQ7pJ/ti00ZgMor+giSmtj1uruZvg3aFmYwLILG9TIoLow80Ssgin4awfySL5cqxk6rSXWlyP/Lj2nYui0u+6qQyfqRSQi4moTGpqPhT9KPWvdQuCFDa2YD1W1MHAaF1WFM6f63gdyYrXy0aMhhydcRWAxsoMCg5/9XCNSK1TfBl9QuYQZ5s8EBC6PQKxC9QOh7wkUo7AagdgnNbMqRFSQbFa25FYiQzSXx9V4TTtEANacyYGxTGHvf7KowGLPby1phB9TtVds2ekUeRA5oPD8M6tJVcbZ+AINxGLBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by PH3PPFC15E4803C.namprd11.prod.outlook.com (2603:10b6:518:1::d4a) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 22:15:01 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:15:01 +0000
Date: Mon, 7 Dec 2026 14:14:58 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v3 1/2] drm/i915/guc: Use a delayed wakeref put in
 guc_engine_busyness()
Message-ID: <axcv4rXKN5aeiWux@soc-5CG1426VCC.clients.intel.com>
References: <20261203194610.2030696-4-umesh.nerlige.ramappa@intel.com>
 <20261203194610.2030696-5-umesh.nerlige.ramappa@intel.com>
 <sashiko-outbox-248591@kernel.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-248591@kernel.org>
X-ClientProxiedBy: MW3PR05CA0030.namprd05.prod.outlook.com
 (2603:10b6:303:2b::35) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|PH3PPFC15E4803C:EE_
X-MS-Office365-Filtering-Correlation-Id: 37d3d7bf-aca7-4299-1796-08df54af895a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10067099003|261022113327099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261102123227099003|56012099006|261009223027099003|18002099003|22082099003|4143699003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: 7SuGWk/C7xt74YoiPXf23klPYs0vGiGn5EGDFlGATu/IzJVcLgPnnGfhEh4aIeUEkpB4dcKPWm4pvsg0JP5YQCURHMQEwgbLoaWgK7H/ai2Fq6TAEUW0lOnbWsNQ5ACdCIk7z4gf97yK0UyVBttumIXqiJfgM+9cJeQp2zGhuhZ/gfFTtln0TwHRLeGJSY+38qDcHNEaZGlSAdXV80rK8OVYP+jm1p8s6bs3j4dOw4l9zZgr4o3K9Yelj7JJClFmzCbwjTP75ZoWwHZmXPIgZIYkfN508XgUalPgIGyAjcaStCM0ppyWNIz7QDlWvUfU+Jfq5aZNU8XvIwfjyI/nBs6plNr2TVmVFwHamitof1ypvWG2eT6plHJ7baFYZQLQf0oTc8+wxIaqEjMl24IkQQpfNwh8voEKmlV4lxBoo0wI4k9KiANK4O5hemq7NMrBvyvSgyTfEWewtM7psSA9g6VNPiOpln4fBBw79wrCZjfKsbKKMYa99WljxtEQsIvu4LL014Oj+GNvJtldHz6Xtgo3VJBn7Quu918uZgvaIhEiJQh/wA0JnN71F+0TdaEL3uvQDCadBMWeKsIwo+hQ5np/TGFjr1d0QflXCM4f2g4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7408.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(261022113327099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261102123227099003)(56012099006)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NUpMQWNBRy94YjlLK3JDV05KTHJhMXhNRmpERUptUFBiV2x0Sm9VQ1E5NnpF?=
 =?utf-8?B?OUlhc2c5Z0VOTGdOYjJJbWc1aGVxY2dXb2xBUXMzWVJxcHdLaEZhS3VGQ2hj?=
 =?utf-8?B?akN3ZEN0dkIrOGFWVTFNT1lEMFk4YnhSM1NoYUM4MWJQSlZxbjIyVXp6Sm1I?=
 =?utf-8?B?M0Yxb1QrU0NKZ0xHdXZLZFBkZFV2T0hjKzRzcFlRenR3citRbjFmc1cwQWxJ?=
 =?utf-8?B?VmNIaVBzb1IwOHJVQUw4UUV4QXlXSmV4MGNvK2swdWRQK0o0UEpJVDJ1WVJ5?=
 =?utf-8?B?S2QrOWoxVi92WGlHODJPTmVGak9TWEk0eHpqSHlBYitDZjZJSlE4Q0lqYkgr?=
 =?utf-8?B?NWZRcjg2bHlTTWFwLzIxenJMMzU5QmpnbTBLdDA2d0psUHFRUy9iaHV2eDQr?=
 =?utf-8?B?aDZ5aTJLVlhnTlpsUnQ2bHNrTjNwZWo0WWMvc0M0WjdpaVJ2dUlqTW05U2or?=
 =?utf-8?B?dnBPcUJkTnZBNlkyTUxLUGttMUR5M3U1YU1xc09GKzRXMFFLMFFaMCsxUU9m?=
 =?utf-8?B?TlV4dUdJYlZmSnNDYVR5UU5Ba1dCcVBhNlNiMDIvZGMzTlY4NXllU3pqbXJR?=
 =?utf-8?B?OFY2QmZrU2tNcFdUclNhWXJVWlNsV21aRDIzcWZIaVBpVFVaTUtodWNrUjFk?=
 =?utf-8?B?aW9IUUZDT0RXa2FYUFFQaVJjWlNEa1ZtOE5rejlpb1d1UGJISTY5cVZ4bDg2?=
 =?utf-8?B?VkEzekR2NWMzanBTbVk2SVF5Mm1LSjk5QjZFOVZHM3g3Z0tpNFRYOFUrYWlC?=
 =?utf-8?B?Nzc2bzM3RUxkR2RqdzAxNDdYcW5qQ2JQZzVERmpyV1RnZHFNMXdFRUxHNTJa?=
 =?utf-8?B?OXBJM2I0YUlEeUw3S3QxNzFReFBmTHhaaVV3UEpyMHNwTGZHVHVYbkFISEg0?=
 =?utf-8?B?TXplMXRuOTBTcElKRW10eFg3SDJRYU0wL0tZUzZDYkNLTlZUNjN3Q2IzbVI1?=
 =?utf-8?B?N0lpZ1h2OHNEWWNmOGwzTmZQclJHK0NLQU5keEpzYi90Ri9kMTU2cjBObC9K?=
 =?utf-8?B?Y3BPbmhaUExCdnU1MDVqVzNINm9rRFVGV2k2dVg5dVJXSHZQc0lkMHBVL0Qx?=
 =?utf-8?B?c2pLdG1LMG9LS3hFdlQreWtHd2M2eUd6OVdnMkxzaUNaMHJTdHFmZnRrSWdD?=
 =?utf-8?B?aldxRTdMQjhNRW16aGl5Tm1SZzVLU2RhVmdza3VOUGpwU2dnd3hHNmpTVkJL?=
 =?utf-8?B?aVdZK3RUdlFPVUFHNTNrSWN4UktySE5BbFk2b040d0RNWVkwQ0lOSEZrZlpI?=
 =?utf-8?B?ZFBTTlN5TTZTMmYyUzdJbHdCcjVwWG5BV0dBN2k4Skk0Z3N0WkZOVjRaZ29v?=
 =?utf-8?B?bG5LdE9DK0x4NE92MDZXMjgvK29EWk1sbXo1N2F0RTZWbk9WNGZZbFc4Yk1M?=
 =?utf-8?B?c3ErbW1MejVHRDVubVl5S3JuT29neDRGY1ZnK2dwb1UvdG5OUVpQcGdsNHA4?=
 =?utf-8?B?bHQvNE9ZcDRWQW5JWmlmUUl0Rm9oS3k3dDlHbTkrbjhDQVd5dDByU1Rtc0Nu?=
 =?utf-8?B?UTBWdUdqeFdQeFBIM2c4dlJISVQ1OEFlNWwwRWtyY3pFeWRYbUVrVy9wRCtU?=
 =?utf-8?B?V2laZHVUUytlMmYyN3kxQlZpazV5SHo3UTN3QVBzSGdYNWtUVFB2MGxVdXQ3?=
 =?utf-8?B?dEUxZmxzLysvOXl0eHdLMFJkck1TVTM4a1hGY2VGTndvUy9PWmhvckFTQU9Z?=
 =?utf-8?B?eHJWU0ZPMXdRRk9UNEhvdG9QVlVMbHVxOWlGZzdialFKSS9YeW91SERneXdM?=
 =?utf-8?B?Sko0aTJ6N0Z4c3o0QkdqR2dnUTRRM0tjWXpaMm9oK2FrWmF2cVBrNUJKTWNu?=
 =?utf-8?B?aStFMmNYeUhMME8zTnp5VVJTaXZsb0RRZHdRT0VXMUVZUVYrNlRNbHhuSVg0?=
 =?utf-8?B?aUxhTm1CNUIrZmZBb1IzVW5aSEtheEMybWNUZ3h5dE1QUHRhbERUUGNidG5E?=
 =?utf-8?B?ejN3T0dJWFBsYTk3U3Fjd0JOemxBMjVjeWpFSTNCUEkvS1F4UnV3b0tYRW1L?=
 =?utf-8?B?SVdEWFNyKzhMVEcrRlhkQTh5c0ZSMEE4QVV3SkRkTkVGdW8xS3JwZ0JrbDJM?=
 =?utf-8?B?bWxOTWpmd1doc0JqYldvb3ZEMkd4UUpETHg1VVdxd24xSVg4TUNNZjF3YlBx?=
 =?utf-8?B?bWd4WEdhenFtOU9Wd01DdVNxK1ZWTUFTclZGbS91NTZ5NmwzY2QzOHFLT0dG?=
 =?utf-8?B?NmxWZCtRUmNpbDdpcGc2NDhQdWRIb0JmV0tHUFN4a3pyN0p5d00xaURIRS8z?=
 =?utf-8?B?SE5pMlZIbTU5dHBxejg1VmFmQXltZk5sU2FKME45SG5qTmhVY3AzRnRQWHI0?=
 =?utf-8?B?RmNMaWFGbEVPSG8rclVvZVhhWkN6WUZPczRyR2lUMGxtdEhJNStvZHorck1W?=
 =?utf-8?Q?ZKLJJ5rwAjiRwNLs=3D?=
X-Exchange-RoutingPolicyChecked: gVqdesezfsqblQlkjCdVh0INuZIlAlTREGRWMSuhi+VKhrDgcW2OD7KaCeUZuwAhHwnCY6a/4LcdB39aKaB0Wi/CHj59Z2k3ddReJ0mxQsU+0WZAGMwQxRcfvuviTG+F99SkP0rImJvOjhWWdu/xeHEuT/a9yT2lp9cBpolh6B2BH1BfsRfyK0LqQsJAJa4oqWFwOVa+Exahojs7mkW9zPveiNTOZpg0lTyckgEamWLXzAA+r/cLi+6Wx0r52rDEUVQcywOa2Bx7KoN0rP7AbHJCOA+lEHpYqjoVgHqH6PmmSkNA6tc0H2Tt1qR6JPVdhdT8Y4F5/GmBZ/B4coIOFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 37d3d7bf-aca7-4299-1796-08df54af895a
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:15:01.2367
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UncGWaqSZHRX56G5QcfKATP2XmoJS8Ixj+E60qLuEZgxGjgiUQc2SEIlEvbeL8Y4o9tmPg1V7czhsDv3I2Fr4KXz3uu1ldQQHrl1rsS5HeM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFC15E4803C
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 08:09:10PM +0000, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 2 potential
>issues to consider:
>- [Medium] drm/i915/gt: intel_gt_pm_put_delay() can wake kswapd under rq
>  lock
>- [Medium] drm/i915/gt: intel_gt_pm_put_delay() breaks scheduler safety
>  on DEBUG_WAKEREF
>--
>
>commit 0ade1154ca3e2c5818eb07814d5eadbfbfdf75dd
>Author: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
>
>drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
>
>This commit adds intel_gt_pm_put_delay() to defer releasing the final GT
>wakeref on a timer, and switches guc_engine_busyness() to use it with a
>1 jiffy delay to avoid waking a workqueue worker under a runqueue lock.
>
>> diff --git a/drivers/gpu/drm/i915/gt/intel_gt_pm.h b/drivers/gpu/drm/i915/gt/intel_gt_pm.h
>> index 6f25c747bc29b..24c8b014864d8 100644
>> --- a/drivers/gpu/drm/i915/gt/intel_gt_pm.h
>> +++ b/drivers/gpu/drm/i915/gt/intel_gt_pm.h
>> @@ -72,6 +72,30 @@ static inline void intel_gt_pm_put_async(struct intel_gt *gt, intel_wakeref_t ha
>>  	intel_gt_pm_put_async_untracked(gt);
>>  }
>>
>> +/**
>> + * intel_gt_pm_put_delay - release the GT wakeref, deferred by a timer
>> + *
>> + * @gt: pointer to the gt
>> + * @handle: the handle returned by the matching intel_gt_pm_get*()
>> + * @delay: delay, in jiffies, before the release is processed
>> + *
>> + * As intel_gt_pm_put_async(), except that dropping the last reference arms a
>> + * timer instead of queueing the release immediately.
>> + *
>> + * intel_gt_pm_put_async() ends up in mod_delayed_work() with a zero delay,
>> + * which queues the work straight away and so wakes a workqueue worker through
>> + * try_to_wake_up(). That deadlocks if the caller already holds a runqueue
>> + * lock, since try_to_wake_up() then tries to take it again. Callers which can
>> + * run from inside the scheduler must use this variant with a non-zero @delay,
>> + * which takes the add_timer_on() path and never wakes a task.
>> + */
>> +static inline void intel_gt_pm_put_delay(struct intel_gt *gt, intel_wakeref_t handle,
>> +					 unsigned long delay)
>> +{
>> +	intel_wakeref_untrack(&gt->wakeref, handle);
>> +	intel_wakeref_put_delay(&gt->wakeref, delay);
>> +}
>
>[Severity: Medium]
>Does intel_gt_pm_put_delay() violate raw spinlock nesting when
>CONFIG_DRM_I915_DEBUG_WAKEREF is enabled?
>
>When called from scheduler context with raw_spinlock_t rq->__lock held
>(prepare_task_switch() -> perf_cgroup_switch() -> i915_pmu_event_del()),
>intel_wakeref_untrack() calls ref_tracker_free(), which takes non-raw
>dir->lock and calls kfree(), triggering CONFIG_PROVE_RAW_LOCK_NESTING.
>
>ref_tracker_free() also calls stack_depot_save() with GFP_NOWAIT, which
>can wake kswapd and self-deadlock on rq->__lock under memory pressure.
>Commit "drm/i915/pmu: Use a delayed wakeref put in get_rc6()" reuses
>intel_gt_pm_put_delay() with the same issue.
>
>> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
>> index 788e59cdfac9b..32d722c378e84 100644
>> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
>> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
>> @@ -1361,7 +1361,12 @@ static ktime_t guc_engine_busyness(struct intel_engine_cs *engine, ktime_t *now)
>>  		 */
>>  		guc_update_engine_gt_clks(engine);
>>  		guc_update_pm_timestamp(guc, now);
>> -		intel_gt_pm_put_async(gt, wakeref);
>> +		/*
>> +		 * We are reached from the perf callbacks, which perf may invoke
>> +		 * from the scheduler with the runqueue lock held. Defer the put
>> +		 * on a timer so that it can never wake a task from here.
>> +		 */
>> +		intel_gt_pm_put_delay(gt, wakeref, 1);
>
>[Severity: Medium]
>Can the tracked wakeref pair here still wake kswapd and deadlock on
>rq->__lock when CONFIG_DRM_I915_DEBUG_WAKEREF is enabled?
>
>Both intel_gt_pm_get_if_awake() and intel_gt_pm_put_delay() invoke
>ref_tracker with GFP_NOWAIT, which includes __GFP_KSWAPD_RECLAIM.
>stack_depot_save_flags() preserves that flag via gfp_nested_mask() when
>allocating a new depot pool.
>
>Under memory pressure, alloc_pages() enters __alloc_pages_slowpath() ->
>wakeup_kswapd() -> try_to_wake_up(), self-deadlocking on rq->__lock while
>guc->timestamp.lock is held and stalling __guc_context_update_stats().
>Untracked get_if_awake and put_delay helpers would avoid ref_tracker.
>

The DEBUG configs and the memory pressure use cases will not be 
addressed in this series. The scope here is limited to resolving the 
upstream bug. 

Umesh


>-- Sashiko AI review · 
>https://sashiko.dev/#/patchset/20261203194610.2030696-4-umesh.nerlige.ramappa@intel.com?part=1
