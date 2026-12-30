Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798629076;
	b=BLN9DsfejgbwlK6zTM5yoC5hzoLVCz2VHncSlCxdz6v0q+qfVddvVf6PGsPoQo1uzArR
	 GbnE/gJjy92HzCX2j6YjGLsc/xKsMy7ysjJidpm0XVQgwlfDd38ijaYsNOraGPJokbXI+
	 qGE1EsyAQQAY85JcLGPCWb1RMVDJy+L6eihopim2o2KOQMfpCHcieYAE5pyyW1OEHnu7h
	 KXQFZLn5aeT9jG4zcDpSUZBF1bwojkW/8rp+l+Gy/EnhXlAf6reUkPbBwtsh5c+LbSOtu
	 lEEQD4XsDoZWjJ3t5cAbOHf0W6sgVv6TyYKbS+krI1UE1tO0ANfXv+7sRTNHduaxhMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629076;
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
	bh=w3jLmyjzRWG1QDqugJ6xV9ySgPSIFvNzbFMq+1CknuA=;
	b=QAQLGddUwGxsGiMif1HEImrUHogN3DqIVKbAhIDu87c/qZStUyEzmsGuM/ZWL1ekHPV2
	 WzMhIOdZ9ENyxrVb7X3ukR5IGwGSLcX0qGz4fH8NLvtmeGmcS7C06YFREvDzQaG93HZ4S
	 uI6nRTCt/VWDfGo3x0BT+6ricYVMCefWTeMiRuwgedeDmQLQviGe6OCXglEc6/i8EhbpU
	 XduzOtcaU40UmrypPqIhqOIb49ZFqHVooixoC4oqGtVYH4qIjhQhsgCljQMCDpA880bLB
	 SJFKW8fZJCaXkw0XUxP6MaoyMsfOlS/VKYlatQg2KZ7eVgQgGqkXIVX4M/2fF6627Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyWs39f4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293A5606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 293A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyWs39f4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798629075; x=1830165075;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=w3jLmyjzRWG1QDqugJ6xV9ySgPSIFvNzbFMq+1CknuA=;
  b=GyWs39f40ta/8zFMbKHLCDaSifvJKQXDnGe+9H/XrvMlYGXlI8pxIH0d
   jBmDrzXX7VgoXBWqg4Ns5vyWVdnsCHeGPPOA3rotOhq2Bmw578A0ogMtm
   S2JD/uJfJsFYidI1G2PDoSs3vqMrF7eOCGXZcj24hT0s3dgDu4UBMmL1v
   Iy0Sg2tUBzZQJoZSDoftFtBF+gESroUApaKLVJaaJqA37DRIeDWxrWfEG
   5VTbzaYdTsuPPlWDRbrgixwAR04TZiz3SH6LlOztBFgLYhmQr9nFvQBam
   +uS2Vc3N44nkYHcRYwcmAHyL4KzDTAzW4DtOr9EBVnEedlXgJJU1k2BHX
   w==;
X-CSE-ConnectionGUID: u1Qhl6ZMRt2xLT37iIQ4Mw==
X-CSE-MsgGUID: gxg0+ic0Tj69CR6N9W6Fwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429221"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7429221"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:11:14 -0800
X-CSE-ConnectionGUID: +djiHg9ZQbinbbrrSsnZog==
X-CSE-MsgGUID: PK8VwLFgRNaEYydF4th6bQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21371756"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:11:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:11:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 03:11:12 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.13) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:11:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yhtoyWEqZvqLJTkvcQ2WRVDxIz1OUsaT1RXDL8tGF8ZzZVRkKkz1IjML2q7th/U/sgR6LBvLgBItu0e2mufbKfUEboi0sfHGzVvPmERjs2Ho2lkO8t3dS2GBGUpq5L/hrh3LDRYzNnFlR7aSV/PiJJGSz2mQyIwUoXi8lvWGCkPqjKs/z77vTO6RnHw3T9ICZESNskO8KIU3BKat9VP08Lrb0npGVlItWVNwbXoZhZ33mS3Ka0/Xv0WNzB/uADUrnN0nqkoq4rxQ+XFQaX/buajgl07iVBqsDm453clJ0FFTr7nxDoKhTtAPkuZbbpHMUzf4xbmVywMbXOhdeFB1UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w3jLmyjzRWG1QDqugJ6xV9ySgPSIFvNzbFMq+1CknuA=;
 b=UgLdJ+DhSMZae117bkuVKDG2ePVSrgPH1O+WpKL+EcLfqQSeIu/W+DfLlVu9mBvCNfgoLBwGGsEG/uHOvOD044JUF4jp6iIYX6+p17KHF+zVnlrtYVQ5rFk2TNt/v4YX3mM15oE171xQFGba6I2MNLBgsVxj0+j+7lm2hqu24q+fl2RknWqJQxAsrhCYfR3FfhLQVMbn7yRzHJAYl5AJd0kgM6vsFbFAASK55K8C8lHBX09e6SQIPjJJyxWweG+lgzsu2FsYhANVE/m0IoHqQ7na2aac9LtwWxJNqXYB06JQSLGlgtrKbA9C0sAo/r9nOyuoyV9gIW8sTMLUJtQ7hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by DSSPR11MB9618.namprd11.prod.outlook.com (2603:10b6:8:375::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 11:11:07 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%6]) with mapi id 15.21.0731.011; Wed, 30 Dec 2026
 11:11:06 +0000
Message-ID: <14242ea4-e6c0-4211-a50b-fd068cb5ba9e@intel.com>
Date: Wed, 30 Dec 2026 13:11:02 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v2] igc: enable 100Mbps link in D3 if partner is
 not 10Mbps-capable
To: <sashiko-reviews@lists.linux.dev>, <intel-wired-lan@lists.osuosl.org>
References: <20261230074104.1191843-1-dima.ruinskiy@intel.com>
 <sashiko-outbox-292445@kernel.org>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <sashiko-outbox-292445@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::18) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|DSSPR11MB9618:EE_
X-MS-Office365-Filtering-Correlation-Id: 6fa7b427-f26c-40be-6147-08df666599c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|376014|23010399003|366016|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261026121527099003|261028144727099003|261022105027099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: C5dRgDOuqP9h5RHWTd9Ij9L96q0aUC4zQrtY8CzM7jUog4AmUp4vSziMNVDrHptSYwEmZe3OWJDFx6nUnBRr/WforfA1IOROlvWqLFPNxHj9BQcbhLNfOlIqveDjeV6BJc2ewQPWeVNX1XgQLn0wT5RQs1y3jE+LxnTThw1txJX63+YFfFrW72hQm2gi1oRFsWDXd8J7p+QYY9QQ+NbxRZdEZjvjqBhFGYSfu354r99WSABiH8GlUDwMf7Xi2KFvP2XiFd8ZnBlhOj6SlVtK9e+wasg1M9VriUfots2SRCjPcAjQUFP2UeuC9tcE2/Tv6+KYtf/kbsYR6IUVVYCf72f0WoVsGlWf2qaztNmhEjjbUKu3U1M5aTaCBUJjSlFMAKJuDRssslzLD+vEFASp5ESAIkn22kEo52TQ+hZxqaSObxxTecnThVRkaAdHP3rP6aE/AYZwIxwm7aL+sOiEgoQ6R3DBcIPj6F2SNZr867QVhlYUdKnUoHyKAnDASpry7FWGuXMG1BEeHVHiNR+5NNR47LIA11iI6VcLJipWvfSqNGKpzeUJFMsScGpgaWgL7UynjgijYmt/Zs9eSoqikPp8BcoHdHlQju8lSP/YdQgtwRdoVbxiGXZEWdsavSfXCGviQdoIWrKRVENcV3MFQkq3WIFpemLIzp9MznbwWnY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5630.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261022105027099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?enJBZkd2bStBZmFSTGhGN2RRQ2NpMmZSVVkyQ1h2SHZiQkhSMm9zZkQ4R0Mv?=
 =?utf-8?B?NS94d1Q0em5FdExETFl2ZDM5M3diYnlyVXN0cHhCNVFLMEVMUDZYYmpnWFRp?=
 =?utf-8?B?N1EvaWxlOWRaRUwyVVh5dUNJVmIzMVR1MWRkZXNLd0VEbm1HVlFFZDUwN0hP?=
 =?utf-8?B?WFZrMk9adE5RSEFlYWVNSm91M1lPcWhRZUFTSlB4VWNxSCtCOUYwWUQ5a0Nw?=
 =?utf-8?B?YU9tNW80MVRseXVHZkhqcVlSSkJnUGV3RFM5M2xiMFRlam44ZS9WYVR2UFBW?=
 =?utf-8?B?OXgrVUlheVZQSWowVkNBU2s0Y2p1SUszV1Z3YkxBeXlSZUs5NWdzUytjNk90?=
 =?utf-8?B?N3hNSlBXVFR6NGNxSGwzZFhVQ3lYQkNtaXoxS01Za2lkdXVubjl1YzE3cVdl?=
 =?utf-8?B?Z2NORGczZG40TEZXeDU2Y1VkdzZTdUVMRG9tRnN2VStTbEwwUW5PZE5LeDVl?=
 =?utf-8?B?N3RzSU9UQXlyaWF4Z2tYWmNlYldRQjkzOGdWMlZvYnN1ZmI0M3pnMElEVm1T?=
 =?utf-8?B?UXhVUmxkMlNpbVVsMUNGcDI0cUNUS3hadjdCN1pLL1VjRzJ0bFNHMTlGMjFx?=
 =?utf-8?B?SGJ5TzJYVmRicFovNW5zNFVpUmM5eVdlK2RZSDhROWh2dnhTQlByREM3VUpL?=
 =?utf-8?B?RGxSek8zWE9tZzg5UFp1MnhtdkNkU1orR0FuR0JWbFJROTlyS3NrMlhGQXEw?=
 =?utf-8?B?cnF1ZHpKRW5obEIzQ1JEWTlYVXFiV2Nlb0s1OHA4TDgrVGxBM2NGbUR4bW43?=
 =?utf-8?B?anl4aDhEUWtXaElFTTJlaVdjTTN3eHhkM2loU0VOeGFHV0lUZUJrWU1DMHk0?=
 =?utf-8?B?dFdJU21BUjQva2tWOFVaeE9NTERrcEREdGRvS1NkaXIyU1BJRUQ1clVNV1Uv?=
 =?utf-8?B?em5DeUtXTTVTU2tQdkY5dERkL1ZRbVY4YzNxSU92bzRORnd3WmVya0QvaFM0?=
 =?utf-8?B?eStJbndCdGxDVWtRaUd5VVdqeFpsTVZvRlhMZWs1VlR4OEpxcFVHUmlGdEM3?=
 =?utf-8?B?UmZqQm9yU1pxc2ZYWWxnNUliTmpTb2dhYnNKQitsV1Rrd3Z0ZThNT3JkUEJp?=
 =?utf-8?B?VVErS1VlNVVTaVUvdlRvR0t2S0VmQUVFOHRrQkN4UFdLWWtzZFRkMUN6WEN2?=
 =?utf-8?B?SmFtaW1Cb1o3eVorSmFMVVAxd1NFU2FxU3NTWmdXVGtBWWpLVlhmdVlnaFVB?=
 =?utf-8?B?MVc3aGY3QUdWR1pDSnZoUDBxSmtHb0Ruc0xTMFBkeVZwZitydERTUDAwVWVM?=
 =?utf-8?B?WnRCeTdHQUl4ZW81L3VHTTlvQnZlWnZ0ZjduVVhhb2tjQ1lha3NpMGtxa1lz?=
 =?utf-8?B?VHJBVGIrQTRKVWtsUTNmWDFOS1pxblNCa1ppL0l3SGRTZGpnSmVTemZkWUdO?=
 =?utf-8?B?RDVlY0ZyTVNjL0pPSlA1dTFjUDk3YlhLdEtiRWxoT2ovNlJSNzB3TTRrR3M2?=
 =?utf-8?B?TnhsN25VNVJYTDZOV0tyb1hPaEw3N09zT284NEVBaVdZWW0yWndQT3VHSThk?=
 =?utf-8?B?Vjc3b2h1UkhyalQwQzErL203b3N0bVNFRkVENTREZkhmQ1BaSGg4cUJUN1lH?=
 =?utf-8?B?bnFlR252bWdZRWpRVEsxOHExNVVyaVNYeWZudlZBNUFWU0hSQXMrVkkvellu?=
 =?utf-8?B?dXVqSXdVS05iMUpUVHZGSHFnTExkQm5ob3NKSTl1Z0F6VDZaZ2pSb2UxVkpJ?=
 =?utf-8?B?VkZTN0hvTEw5d2dMOWhPSVp2UzgvTHM0ajVOVkx3d2hkeWt3L1BtVFQySVEx?=
 =?utf-8?B?ZHIzeTF5dEc2b0RLUm52Q08xdXZSQnlXaHNVbXFoaUxIR3d3R3hXZkdIbndi?=
 =?utf-8?B?VDZJS1RUNTdLVkRzeUxyeG50YVJBeEFGNlowWm44SnRoREFPaDhmQzBaNElK?=
 =?utf-8?B?UTVIdk0xd2VtMlRpTWpLOElYNjlBTGE3dFZMRnBtQ1JFbStFN0JIMWc1ZVJ2?=
 =?utf-8?B?d2ZwakltbWFzejMvekRTNmdPUGZKYUFGalNBKzFtSG9zdURhY3A4TzErMVF3?=
 =?utf-8?B?QzdzSVdWS2JIZ3lMSTByZi9ZZWZYMVB5Q0tNOStyRHFpWHFIclJEYy96MEk3?=
 =?utf-8?B?VXphT1lPY29uSmNSL0ZESXVqRWY1MUZFbE1HeGdkNzIzRUxQb3h3U0hMUEdW?=
 =?utf-8?B?UGVoYW9xYXVyTnBza2dtRlJaZG1tY053N0pjKzY0ZWp3QjRVMHNXZ0IzbFEy?=
 =?utf-8?B?SnFINThDTllXTE1SeFR2Zk1LUWtQa3NpanRxRnpiZ3BpKzNzU2p5aHRiSnll?=
 =?utf-8?B?OGxIQ3UrYXZkRERZamxkK2ZENXQ2Uko1dTBJSlo3MTg5ZWo4d1k2aFNETlJJ?=
 =?utf-8?B?amlKdmZHazlmci9qaDFLMWRPY0x6SFJCSDNlc2t1ZE5TR1RoZDIyQT09?=
X-Exchange-RoutingPolicyChecked: MtJw9PffoZQTyoqXZjvzd+MWrpWtE9zkfKe8fqivJz2FZ0LeeHCcnL+UC6/MlvToyWy9mCogMjHLtz0Dk26Mx5ee06aw1q50ohvu9OXU+xNBhMtJDMYj1dtSboP/0k826irRKzoo3jKMKghqfIHU98fbEcTYt2SISgdV7/d2tmV0JcjbOlZgzTwckjjQeLyYwQfRXxEViEluznC3KANq4IuHf7l9Rcw0jfksmOMpyEzaKFT1B9Rf2QJ4HyuG2zmcPP/6p86UGg6codk0sUPaT6C99eHUdorUGckf6av66lehbqI2P/sJAwBsYLMTe7HdjR3bPI1QE0uKTNygNIQmDA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fa7b427-f26c-40be-6147-08df666599c1
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 11:11:06.8260
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gIN89qAOBfCBgPmSlkwu9WnxANfiVnq7zMvMfHk7kmU406DZt0wkrFEl226i53kMQDJyQuwmjc0NWeZCk1k9ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSSPR11MB9618
X-OriginatorOrg: intel.com

On 30/12/2026 9:53, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> [Severity: Medium]
> Should igc_configure_low_power_link_up() unconditionally set
> IGC_I225_PHPM_DIS_1000_D3 and IGC_I225_PHPM_DIS_2500_D3?
> 
> Previously igc never wrote IGC_I225_PHPM, preserving the NVM or firmware D3
> speed policy.  Forcing those bits on breaks Wake-on-LAN on platforms whose
> NVM enables 1 Gbps or 2.5 Gbps in D3, and the commit message only describes
> clearing IGC_I225_PHPM_DIS_100_D3 when 10 Mbps is unsupported.
This change is exactly for the purpose of replacing the static NVM 
policy, in cases where it is not applicable. The NVM by default disables 
all speeds but 10. We want to check dynamically and enable 100 if 
needed. There is no NVM variant that enables 1G/2.5G in D3.

> 
> This helper also writes IGC_I225_PHPM without checking igc_check_reset_block()
> or igc_enable_mng_pass_thru(), unlike igc_power_down_phy_copper_base() and
> igc_setup_link(), so it can alter PHY D3 settings even when manageability
> firmware owns the PHY.
> 
That is fine. Writing the PHPM in itself does not change the link. It 
only affects subsequent auto-negotiation in D3. Therefore the check for 
reset_block is not required in this flow. It should be checked before 
any PHY /link reset, which is indeed happening, and this code isn't 
touched here.

> [Severity: Medium]
> Can calling igc_phy_supports_10mbps() here stall rtnl_lock() for seconds on an
> offline PCIe device?
> 
> When the device is surprise-removed (for example, unplugging a Thunderbolt
> dock), rd32(IGC_SWSM) returns ~0U and igc_phy_supports_10mbps() reaches
> igc_get_hw_semaphore_i225() via igc_read_phy_reg_gpy() ->
> igc_acquire_phy_base() -> igc_acquire_swfw_sync_i225().
> 
> igc_get_hw_semaphore_i225() loops hw->nvm.word_size + 1 times calling
> usleep_range(500, 600) twice via clear_semaphore_once, stalling global
> rtnl_lock() for up to ~36 seconds and blocking all network control-plane
> operations.
> 
> Even on a present device, this performs up to four PHY semaphore and MDIC
> reads under rtnl_lock() when wake is disabled and supports_10m is discarded.
> Guarding the query with pci_device_is_present(pdev) and skipping it when
> !(wufc || adapter->en_mng_pt) avoids both.
> 
Notice that this change in v2 (put it under rtnl_lock) was made solely 
because an earlier review by Sashiko suggested it. Strange that it did 
not catch the same potential issue that it is now raising.

Potentially, any HW access under rtnl_lock can lead to the same stall if 
it races with a surprise removal, and we have many of those. I am not 
going to try to fix all of the possible bugs and corner cases as part of 
this, focused, patch, and I do not see the point of wrapping just this 
one part in pci_device_is_present.

Between the risk of stalling rtnl_lock for long seconds (global effect) 
and the risk of failing to apply the correct setting (essentially 
keeping the safe 'do not disable 100M' approach), I think the latter is 
better.

So I prefer to drop v2 and go with the v1.
