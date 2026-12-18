Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633951;
	b=IEhgI9b3ZsveLihr2djuvtvCBsrrao+7WmYqvRGcpbJsw8XpSjGm794n79yNEFuv0H80
	 zejQA8oBOsTfmoFmomPu58MRJJPDwPl0+41/gMs2piE3ra5li2Y5moLMNmzOl84tBvHYx
	 vabcHJGIjARXhSIKpKjssa7aiwhMmYcdg8glZzjPYoH1H3QM6acMdjl3fyXvqpQhRDCxt
	 KagJg8W8+xS2XG2OeNHkIpz4JkB8nEibKVVeRd+p/uGS3invAE/g98Mvevk3PbnThiWL8
	 W3Pt9iI7Q8VsQjcg+QL94yMigqlvBbo7OIAT4/7cJuQzZJlLhtB0HM/qZnVpJMpYpnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633951;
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
	bh=fNcApjPrz5mwbk6U1Z9k/6NWbhSm0vy+flCxkF2hduU=;
	b=cL59lNG1Sm5sVmqTTJW5zG07cBylRD9bad4BDdQIs4uAKPXbevWKFuzCPulrNY4ShbiN
	 81es/SHy6zszT54xoi44EViGfEgeFA0HCx/gpISfoxV4LiX4+CAf1GHsUyd6KvwNQ+O9y
	 r7pQ9EBzp1tJ6PlwJvs1nbK9AWkULJ+2y0DrqEv+HxqhxNcbn4I48619HojLDAI8noWfL
	 fJRyxjx/eVMN1rgRKbT5mG0+ZtFooJEA99ThYCqXIH8j5+dsY8w0NHiYmtjezaeARRHc0
	 1+4KLh2y2mMGWzQdEn1QSbCB48+FHaj+cMHWGEE8NCXavvBQeWx5O0ZUpc2ch2v34Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KZLhaWkU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06AB606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KZLhaWkU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797633951; x=1829169951;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=fNcApjPrz5mwbk6U1Z9k/6NWbhSm0vy+flCxkF2hduU=;
  b=KZLhaWkUZaHCdK9HR3ehVeyUSXwRC1vmdFZwnnpa0dSSFgn3kkdMi0Sa
   k9P1JSiSoCdDR220e1KrcbzGI/vczaPXz7UWXsUKdDOw3imQk50uuqGtH
   CYW3PxZnvL78k0WsY545tkL/fT86P+7De5/822HXjXXgqZOE+qK1SPRBV
   j+jBzFxeMWe04YmxJP7vuXzTu+h5hMNm5db0kxRHt5NZv9v2qL1ZUdPY6
   aisVed9OfM9btA63oXJXs9Qf6ROY+QxOQfqzQKyCuBLOHZJeZJemPo7O9
   XsGzDc/Gt6bqpTTAnVrXUTTikMWBymDG27AVyQNNCaOrlwGuiI7NqJdus
   g==;
X-CSE-ConnectionGUID: mll+illWRz2RBH9pTk2DNw==
X-CSE-MsgGUID: 5mLz0BVhT9aHGAqFUb8wIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6726875"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6726875"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:45:50 -0800
X-CSE-ConnectionGUID: /Vbg6VSURDO1TCy56lTvOw==
X-CSE-MsgGUID: QBHkQtBSQMmNtMMTKBdrxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18042780"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:45:50 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:45:49 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 14:45:49 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.14) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:45:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uUfjcS8OLYpVDpJYhCz6AaI58pDxgosuPYfzT+f7TnXRhT02MHcugjG4cpQ+EV4SbF5RCoymicr1nlA6Sx2QgmZgcFSAbOJRtbLnvMGFfUl9kPUrXFsjHbn3ph/evhGxITysGrpTGkSaGeHvUDmL7WDaQTMmfA2m0LLmvJ2lIZCNY+T7s35fz+gtNaRH2AzAhVg2NzTsD/oBisELpNUgUZkVPoCkXC06DDirXEAI9DKsjHlaifBD4ypfqQtZeWW6w1s4xdt03BKuHbFiJX5dHkZC7T5BvmrHWANoG/pKab3r7Ly2vQygBaCu4DBOtpUVEf9xtUV+ch3X73E/Li+lMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fNcApjPrz5mwbk6U1Z9k/6NWbhSm0vy+flCxkF2hduU=;
 b=CG83r5Rd34tyuGsBXfFaxrpOo/Al2T8Atzvz84LoCagkYELDRZmPH7MxSWt+d30RbdH8wGEVUr29XxLFkTf5kf+zF1Istvc6zNFZDIuolBn8/lk5r5rmuVcaCA9w3tGJ2Mrx3V+U2dyqUepqwBBDKuZuJPjyQft0lXFuG0Pmvh6YnO/vMEcvGspnbbkrlca+3Y1aEqTFgdrAHJHKOw4vyZgCDogK3pTqZcALuIt6Ne70hWcgk8I0SaMzMtn4DDkmUFx/37Tbrpq7ajRET41zdquDNDH2VXOg1rgOPV3tYqHzGYxM+PmO1Ajz5Y1HDuKW9fCTyeXqHFF3PKN9h8bGTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by SA7PR11MB9593.namprd11.prod.outlook.com (2603:10b6:806:4cf::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:45:46 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 22:45:46 +0000
Date: Fri, 18 Dec 2026 14:45:44 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: Harish Chegondi <harish.chegondi@intel.com>,
	<intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 3/5] drm/xe/eu_stall: Apply and revert EU stall
 workarounds in open and close
Message-ID: <ayW3mJwDgOglGHiW@soc-5CG1426VCC.clients.intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
 <ca300994ff0dda6555247a261b5ab3d8824f39d2.1797621892.git.harish.chegondi@intel.com>
 <sashiko-outbox-278565@kernel.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-278565@kernel.org>
X-ClientProxiedBy: MW4PR04CA0058.namprd04.prod.outlook.com
 (2603:10b6:303:6a::33) To DS0PR11MB7408.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|SA7PR11MB9593:EE_
X-MS-Office365-Filtering-Correlation-Id: 68ff1f2b-ac63-494b-a7f8-08df5d58a78b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|56012099006|4143699003|11063799006|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: N7dYxvgyf140w9l3npqKGBD1+4xSsca1WfXTOUn1pM1svT5QDaMQlbsuQUqlETAPgyzlnq3qIeVk6fESgi4J2LY/I9yx5W69BqxCmPAoP8LXAlRuWUk+giKZsoOJYjzcSgJo7efLHlZXE4c9ChwZfljS0xVNK4Wo8PdPbs5JhdgZ1ST5tVZBCiZEWaq4z4YNIe0elj+sIAC6fQTLCQgzoIC0hsPu5eWVn2nRMmh6icjQIG5+OmjuPeVURP3NAfzL6LIClovv2NuweYEMarCsbM7tS0+hH713HRy8RBWU7rxjyJJmrnFX69yhrdbOYSwNZRo7wmvniyxUj3r0D8ME+Oyb7gavBB/1dxK/jAAuRjLD+NNRFDwZWtDmGp02WYpbQ9TNmI3fCOi44XrPFu851dCcEFc9K0MvRPCDDMlnkqbIBOTRau/0wnCzYespQnO09De/2q7yIGtQmqW2ODdCH4dops+CnvxIbTiEfslDYSsq5cvxYCTnsdHgQeL8NNqTifHFcZn5xm/exLy855KC0DmvsQqUTpNrp/MSYcx4E9nEBP3zGnIxNroIFZGyLjXwh3EPhROXKJzWUEO+eq2vpIjEBBIJOVB1ytUBUgglq7c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7408.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TVRtd3lxaGZWbngwaGxCVVIrVDdjZENhTS9PQzVKSlE2K2cxSU1rTzVEc0FJ?=
 =?utf-8?B?cWpIR0NRZjN5MlJxZnYwb0Q2WTN5YWdnbXB6dEtPRnBVUnJnQ0ZENTMzUFoy?=
 =?utf-8?B?N0tqemhJMjY2M1E1bDNaSWlUUDBEVkIvSzVPYmNPblNVV3BOb1g2VGRCMHBL?=
 =?utf-8?B?S0cxejR5aEd1endQcVVCcVN3T0VQeTJ1eVVrS3JWYmJQenNuZW11cnJWcVlj?=
 =?utf-8?B?WXNGcmhRZGs4eTBTMFRQN2V6WmJ6NFdRbGlWRjAxMnRCQmFiZ1A3VjZWUWZB?=
 =?utf-8?B?eFhyQXZjY2Z4TnJaN2ZDb3JmejdyaXJZREUyUUNZWXl5dUFySE1QSFJSTHJx?=
 =?utf-8?B?R0RCb3V4L3NFK2tJYjhheGxnY0tCcW5OdXkxSm1jcFN6anpiSjFqNzYwZGJv?=
 =?utf-8?B?dWdnWHJsYmM4SVNESlRVRERpaHlxRnl3R0ZaYVcrSWg1L3dSeUg0RkxHamVD?=
 =?utf-8?B?eUkxazNKbW0xOHllSGlpMGZYQUN1bFh4NFhzS01CNGhTYUxNN0VlZ3h4ZTc1?=
 =?utf-8?B?cHNFWjIwOTBxNDdaSyt3NHVsbkpsZ2NYZDNFR0FmTjYxaWFKMUhqdEt3dUdv?=
 =?utf-8?B?OG1aREs5MWVOWUFKYUVoV3RLRjN6c25XclBReUxvVnk2eUJkNHFQaTM0NDVK?=
 =?utf-8?B?dWh2Skh4Q2lSTkxKeEtUWmJSWXFXcVA4QllSY09jeXZ0UVoxQk92cUZoTURC?=
 =?utf-8?B?VjlUL2QyQXNrcHIxZDZsOFIzL1lDMnFpZk1mek9HTWNGZmNuU3ZrcUxFdUJU?=
 =?utf-8?B?blBVREcwZGFydGxjdy81NDZiTTltSTZhYThyWkZMRjJwRFNSVUtGczBlUjFo?=
 =?utf-8?B?ZHNQSkNReWU3RW1VdHRiVkpnazJLUHFQVmoxelpoK1Q4SDZUNHNkSDFxVmhu?=
 =?utf-8?B?b1Y1SStGVGYzSHB1Szcvb1FIL1pxQjBySU9hYzIrd0I3VDhHVjlxdUw2QmU0?=
 =?utf-8?B?T0REYUlzelUzVFo0QzZ2dzZlcXg0YWgxbzU3OEVvNS8zWklGelFnNEUvSzdB?=
 =?utf-8?B?RlJFZk90RE5paExJMHhBakt1UUtsU2gvb0ZwaitGRVB4YkQ1WFFxV0djNlFv?=
 =?utf-8?B?NTErNXhNMzVqU25lQTVFN3d4cFh6UDFpYzM0ZnREVTJtdXllYXd3Vlpwd0sy?=
 =?utf-8?B?dGVFRU9vNmRIajYzV2ZMQmRtcDRoZFNibUY3RzN6LzY2UjhSUE83YlNCTWpa?=
 =?utf-8?B?dTV0Y1VoN3FodEhCbHdTSXZsOFhrK1JFNnBoM0VOV28xcng0UmtnVHNiVUFp?=
 =?utf-8?B?Nk80UWRTRGNhOXhlZnNjalNoSmFIVXZEUmhRRFY2WEMxWUxpdU4xcUk3bFZM?=
 =?utf-8?B?WkFMUFRSeVRyUkk1MXoreGdMQzF0SW9Dc1kyeitLajQ1Q1lFdGlCM24vaERX?=
 =?utf-8?B?azNhcXpRNFNJOG8xeG9pVm5sM0lndXNnY3BqNHBYaFFPZXM5SEFnL1QwVlBM?=
 =?utf-8?B?NkdhOEQrUFc3VzQydGI2bmh2anQzbGFId3JYbjZXd0R0QmNnUGtFUis4aDB1?=
 =?utf-8?B?YkU5NG56YzBUUlhPTlpKQTZMSmcvMnlQVHlGbHBaN3dpamE0akpQK3BsRWoy?=
 =?utf-8?B?VEJGYlEwOE5DQzhRTmJwdHA1YllsNGpaNHFhOHd0ejNWT2g0UFZwZTBtdHNF?=
 =?utf-8?B?Y05KeFIvcDJwcXRwSXJaRFNJZTdEMm5qWjBESFBFdHNwcno1bDhyUFIzOGln?=
 =?utf-8?B?aWZrSTIvSEJIQXBxQnB4cVp4Z3cwbFNwUkNGZnZaT09RWWZndnNiSDQxS3ow?=
 =?utf-8?B?Mjg4c1MzemN5ZlRvTkx0U1NzWWF4RGZ0QmpmVTFhL1ZMVUpBREhKWklPNGVE?=
 =?utf-8?B?WkovN2NoamdqMTdpOFlSNG84MUVHbmphMUN1Sld6M0NyK25XOUpheFFaOG4w?=
 =?utf-8?B?L3RaQVVrcWliMnpFYmJ1ZjNzb3V4L2l4ZVF1RjFrbTcrMW5MR0xVTjNtM25w?=
 =?utf-8?B?MlhFZ1cyM09zVDFObFNqTG0wTWoyaGlVUTdKamlnSDNNNVhlWExpajZkWjFI?=
 =?utf-8?B?RWRkZ3JNdXBla0JGZmtYckUyOXJQUklOZ2xoZ01VYmVYeCtRZGxaWGNXT3Fv?=
 =?utf-8?B?ZTNQSHU4WkxMRE5KR2pZZXVKUTJhZldNY0FVUVk4ZUFUT3I3a0dpcEdva09u?=
 =?utf-8?B?SkhPcUR6d0tid0s2K1F1ZXVxK1d1VkZuS00wQmF0Sk9YWCtYaEJmUGVMbERI?=
 =?utf-8?B?bUkxYTlaMkorTzNCR2NxTWNCK0lTQlRjY3FhQXhzKzJFVk8yOS8xRHcySjRS?=
 =?utf-8?B?QU9uNXhXRm5tUk9tMGNFbnlYelM1dGNkeU55MzZ1Ui9UQkhrSS9hek9YdmlM?=
 =?utf-8?B?KzB0eWVMbklhaXVPWnpySDdod1NRdXpTSGxmNDdqZVY5V2dIckFpK1k0MlJu?=
 =?utf-8?Q?Sn2bU3jI5MghZlRQtVTTSPqJg0/Df+XybHUNs?=
X-Exchange-RoutingPolicyChecked: CyuK4nLBDNzcfQ9OquIj412lqPeGOXsPtFArsl3WHmx3WBjH9Wwtg+qJQ3PYwYDAZUFdJr3+Si9DwF31bKwozJ9qEtN7OpSMj34/Rt/FgJOk00oRJPn6sxiLdEz8O1VodCDqkmxjTCPLSQS3b0lGqdJLNrSle+SbyPajSGWwVKpbTI542DN1hc5ZfvcWnRwo/qQ1SZI05T6o5qCwW1cBLOstIvwZY6Y9HoIEgoEnUyBpT0YltoAa/E+nus8GEYAFuQBngdtbACKUIvRXeFc9a9Zj4c0b4dsabzWzF/awVGKCM0iFQ/X690Ubq5Cly1Nc7+WFmAZpb9e815p6BGJdzg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 68ff1f2b-ac63-494b-a7f8-08df5d58a78b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:45:46.0602
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zs66OD0b+Gidat7ASKer9Z1WH+o0+pZxP2fm0mnRESR1uPYK3/1SVpBjWdb9QerDH1PEzfSavzcJ6hAQEDPdeZ4oJqebjXO/is3+pKgP19Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA7PR11MB9593
X-OriginatorOrg: intel.com

Hi Harish,

On Fri, Dec 18, 2026 at 07:43:48PM +0000, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 3 potential
>issues to consider:
>- [Medium] drm/xe/eu_stall: xe_eu_stall_stream_enable() skips WAs after
>  reset/resume
>- [Low] drm/xe/eu_stall: xe_eu_stall_stream_close() returns error
>  ignored by VFS
>- [Low] drm/xe/eu_stall: missing Fixes tag for commit a1e4e62ebc79
>--
>
>commit c2be81a7d015f5b71d1e0c6ef485458e36e4351c
>Author: Harish Chegondi <harish.chegondi@intel.com>
>
>> drm/xe/eu_stall: Apply and revert EU stall workarounds in open and close
>>
>> Apply the workarounds in open() instead of enable(). Revert the
>> workarounds in close() instead of disable(). WA 14027054324 should
>> be reverted only after all the EU stall data has been written to the
>> memory buffer. Since EU stall data can be written to the memory buffer
>> even after EU stall has been disabled, revert WA 14027054324 in close()
>> Similarly, move WA 22016596838 to keep the workarounds together.
>>
>> Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>
>[Severity: Low]
>This fixes premature reversion of WA 14027054324 in disable().  Should
>this include:
>
>  Fixes: a1e4e62ebc79 ("drm/xe/eustall: Add WA 14027054324 support for graphics IP 35.11")

Applicable for the one WA, but we need to revisit the patches that need 
to have the Fixes: tag. Usually I will club them to the beginning of the 
series so they cleanly apply to stable.

>
>> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
>> index 7cb5ed51c95f6..b6ef43b756239 100644
>> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
>> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
>> @@ -694,22 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
>>  	u16 group, instance;
>>  	int xecore, ret = 0;
>>
>> -	if (XE_GT_WA(gt, 14027054324)) {
>> -		/* Request the firmware to apply the workaround and wait for an ACK */
>> -		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
>> -		ret = xe_mmio_wait32(&gt->mmio, SWF_SCRATCHPAD(0), SWF_EUSTALL_MASK,
>> -				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
>> -		if (ret) {
>> -			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
>> -			xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>> -			xe_pm_runtime_put(gt_to_xe(gt));
>> -			return ret;
>> -		}
>> -	}
>> -	if (XE_GT_WA(gt, 22016596838))
>> -		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>> -					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
>> -
>>  	for_each_dss_steering(xecore, gt, group, instance) {
>
>[Severity: Medium]
>Will removing WA 14027054324 and WA 22016596838 from
>xe_eu_stall_stream_enable() leave them unapplied after a GT reset or
>system suspend/resume while the stream fd stays open?
>
>When eu_stall_data_buf_poll() detects a reset and read() returns
>-ENODEV, userspace can recover on the existing fd with
>DRM_XE_OBSERVATION_IOCTL_DISABLE followed by
>DRM_XE_OBSERVATION_IOCTL_ENABLE.  A full GT reset wipes GT MCR
>registers such as ROW_CHICKEN2, and do_gt_restart() does not restore
>DISABLE_DOP_GATING or WA 14027054324.  Because xe_eu_stall_apply_was()
>now runs only in xe_eu_stall_stream_init(), EU stall sampling on the
>re-enabled stream will run without the required workarounds.

This is now applicable and needs to be fixed, but I think a separate 
patch/series for this should be okay.
>
>[ ... ]
>
>> @@ -898,6 +914,7 @@ static int xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
>>
>>  	xe_eu_stall_disable_locked(stream);
>>  	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
>> +	ret = xe_eu_stall_revert_was(gt);
>>
>>  	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>>  	xe_pm_runtime_put(gt_to_xe(gt));
>
>[Severity: Low]
>Is there any point in propagating ret from xe_eu_stall_revert_was()
>through xe_eu_stall_stream_cleanup() and xe_eu_stall_stream_close()?
>
>xe_eu_stall_stream_close() is registered as fops_eu_stall.release, and
>VFS __fput() ignores the return value of file->f_op->release(), so
>-ETIMEDOUT from a firmware disable-ACK timeout is silently discarded
>rather than reported to userspace as DRM_XE_OBSERVATION_IOCTL_DISABLE
>previously did.  Also, xe_eu_stall_stream_enable() and
>xe_eu_stall_disable_locked() now have dead int ret = 0 return paths
>that can never be non-zero.

This is a nit, up to you if you want to fix it in this series.

Thanks,
Umesh
>
>-- 
>Sashiko AI review · https://sashiko.dev/#/patchset/cover.1797621892.git.harish.chegondi@intel.com?part=3
