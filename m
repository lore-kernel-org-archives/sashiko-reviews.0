Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341928;
	b=gKBkMqyjEQl+Bu/kQrRQ2kUpzDGgVyT2CtjMvKo5fIPwWZAIom0BTMDamWnTkVeOyYXY
	 QYucJLbgujzZc4UHr4YNdFDd6TdJsoK6BezPVQmSHFkjg/kDxHiCfGlirl0wfwhRu8Dub
	 MSKb0mgdXDXV/AgYjGVD6+ZDfNuMMn2ewOWjzmy+PTbsq7T3CSzPDwdxVQpkJQurkt2Li
	 ZrY9vGolQdAiXInivACkNLqk3kECp5f8MlrqqhkwTKXQoB3tK8VCeGxrpvEnKZyCNmKhl
	 0EcedGKmgAxS6a60w8mc91MYkWJ454Ax1bvGEceutXMK0vO7ZRBR1qGrBaAiAWQIp7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341928;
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
	bh=W2+39QFqXtfEt1TZ72P7NcequvU20RvlFTBrWkHdf9w=;
	b=WMxf9HFMKXWwaA8lpVBw2PayixyDRVZhoe3cmtsM1puJdVVRj+lPs1CKbld/A5TelSNi
	 KsIAWGVrto3vqtSC6ryszcTvRTn9XLF2Bq1MGSaPl+srmUZQI14F+uyOJTeEBUMFAd7JL
	 MB2vSUj3VJI0qKwqLSS8eWhfKcHfN2WEHwdPuzghbiAz2AHfH+6CwUsUJudLQe4PE5dzi
	 NyrehavLa33dJbBWpx8WJEAyWLoEGnqc6woweT9ft9EiFGsy9RM2yv2SiCRK1JACS79MY
	 CqcuUbR8IRaoJkVmngb22DLdCNXPym9hqFHS9cPWKDvmG398CzLx1eF8HFbzgQHgzDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C3rvZ5cy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58B6606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 13:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C3rvZ5cy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797341928; x=1828877928;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=W2+39QFqXtfEt1TZ72P7NcequvU20RvlFTBrWkHdf9w=;
  b=C3rvZ5cyJsBxso/WIcD2nQXYBZaagAqXb51R03MvWJntnbmgmea2+oqJ
   hKgtlGAhZaqtIHqOVak2ahcYrpgDx+Aq3y59nvkB3z1haCyKk83jyMFcV
   8m4OMcogyFE+shWcI1dDOVJu16l3csy8gOUXU40agiGxB2kjlUqLLi1Ba
   U1Tqfa0g9Dyr8mO0lofGbBs+ghV85HrN39wot6Slc4G15E/Pt6nRaPmSz
   fdiaBJZDaIVY0KOB4CngUHIH2acLa578nEIoAlMRQlWRGLVvsRq+TipPk
   rA+bPvoFuFhgYbTBoxLEwnwVSNiNckecA3BMDfE61PFEdQ/vgWuY58bW7
   w==;
X-CSE-ConnectionGUID: QUfh/zinSn6bEugiN8BMkQ==
X-CSE-MsgGUID: dNyqBBfGSQ6UHkHRnHVSgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6393984"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6393984"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:38:46 -0800
X-CSE-ConnectionGUID: C+6+N8cUTTCp8eo/BDogFg==
X-CSE-MsgGUID: cRqB4pohTPGdlTEMD3WfEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17252753"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:38:46 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:38:45 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 05:38:45 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.62) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:38:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VYfh8FwdeVT6pmLHSgGKcEdY1Lv2/voSuuiO4cHzXpsQkIcsJZ7e7+MqNJs49pPSmERqIwuF3RNaw3fWzCOFyhV318p1dlz2VhD/YX2zXWRoTQ7+lXylHNlLLIIXgVk/WvHxcxsB8F7PARLSMRDi8xw2qTWWtr28pbY5nsLEiHUj82m8lVYyXY9bsTxOvy6uhEuG4cDB2eoJaJy5mRQOAVtVx9Fsx95JuJq43889/7wJ1HojM2Qc2IzSgU5f1Sfy2lNzasB+yazZ1UjWp8pXFY+yov6qqbrreIZlvdGVo+c6OrGy19rHZ834f0y5BluFblqEOYpUvKY9r43wKPOTQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W2+39QFqXtfEt1TZ72P7NcequvU20RvlFTBrWkHdf9w=;
 b=L/x486XRuyB2QxzfjkIVRsHiZ2wHVi5+d7TbmH6BGsJB12ukQUoeIZz4Bo81y2Cf8Dwu53XSWoeNfoQIVVxMPK7vnwsngCW8w8tEHyYjmlvyMLuVMl4Rtk0Xu7h5C62SSte8J4TLo/h2TBqWWSgUECtxYWhpX0d/iM9rjP1K5paGT1RwJb+5mfsm+LfCf+OhKNOuamVCtXIGUD6T/jmE81sGsfvl2gMxvNvlx3El661HhiLWEeZKEvUUwB9kNKty6CWXh8x80B8iU6mnkunMHOcyO4MRTh1mPGdIZveyKMClQ7P7GrLl4Oyy136rVPzZErlegyeqPpueoMGK2Dt76w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by CY8PR11MB7828.namprd11.prod.outlook.com
 (2603:10b6:930:78::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 13:38:43 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 13:38:42 +0000
Message-ID: <29161c1d-6dcd-4b5e-9310-a98048248eaa@intel.com>
Date: Tue, 15 Dec 2026 19:08:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 17/18] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: <sashiko-reviews@lists.linux.dev>, Suraj Kandpal
	<suraj.kandpal@intel.com>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-18-suraj.kandpal@intel.com>
 <sashiko-outbox-269961@kernel.org>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <sashiko-outbox-269961@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0202.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1aa::8) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|CY8PR11MB7828:EE_
X-MS-Office365-Filtering-Correlation-Id: d593db4a-4ea7-4015-5cb9-08df5ab0bc17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|56012099006|4143699003|5023799004|11063799006|6133799003|3023799007|22082099003|18002099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: G/LJ06twuCfCt0GiCoVNxqaHcwAl30uOwFHSSoXrUQq4zt78ZeqhCuL/OzzVKk8Xs2sNyRVkjFqX+jdre68UqlyEA01hRj6dt+p2iRUvW09BbAEJJ+WLHix0Ys+svLFIFG2jW2pYx7+RecYfNOeLmv8EKiOehRO+yFNCI6vtV7Smx1OVJADyvCQCcVDudjH1FHp1ALsq2pqbhYbgzgmmvhP7bciRWSMbm5oWGHjC+58zBs72nkiuSCo+wHPuF4ALkRaYis1RhZGBpZ5nDIZ/nfajIS1GkeMSL/BcXIPz4HMJ6K37E31lnf0dKiPM+TFZ/m/qY97VsE/X51nLiYX2Iw0ViqTQIb/wuZ9sMIXuWrlkN8MZhCpBn165xXhAf1IJc9HuIkIX88tHQbCOyP3gJNBSxvjKM+tMbGNHUz/9wBz/8FA3/tpnUBon/TAwJ8I9iKd+Q6fEMa0YunNwtTwphsGmxA5iBw3FtnTavkvlduqBehF3WlQM0oHdBgCbMSWLRNYe2L+J8zRaPlvlCvFR7Fz9OEQJb33BqUiqJYJbZlWgmiXZFj7rDvfN9kzWDtc3AT9Uq03PPWQsMqXMtQQd5VvtDzvG0yvXfi6swFQyS4AXiqz0grISfGmY+uxp3RT7htVyOS5g/b+qTBirie1SHJ2ow443RTd/paQNRKpMXoE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB148960.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(4143699003)(5023799004)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eWVTV0lRL3hZNEdsZE85RlZ2azNLZVFIYWZtZU50cXRlb0xnaDBsMEwwanpQ?=
 =?utf-8?B?Z2l3amJMM1RYVnRxSlhFa21KVGFRYVJCMjdnRFFaYWJKQURlRjc0WVdLa0xE?=
 =?utf-8?B?TklRUWRVazNpYXdDc1lxSjBxdlU4b2w2MU1NRUZ3K003OTJ0UDY4Uit3dlFM?=
 =?utf-8?B?Vm5ZcHJiM1ljWTJ0cnZXSmFhMjVKWjJJc2lDTHhaOUlUWjZYcyt4N0hPRktk?=
 =?utf-8?B?bW5YRHVtQmk4Wjk1c3Z0djBhdWJxazRQaDlFOWoxYmZJb1REcExPN0lUUWcv?=
 =?utf-8?B?eXZLMkxsb2R3NzdpUVVRWnBNZ0U4VjZOV0dUcFpsWmxSZ3JPSWJjNUZKNTYv?=
 =?utf-8?B?QzJpZU5pTEJCZGtwaWtNbUhSOUVWeGM5MjAwL2ZBUmk2WS80dmtrRjJhYUlX?=
 =?utf-8?B?cnpzSXhkbVVpcnlGTHB3SVNxVnFuNU5yam5ZbTNydFR2ZjlSRVN0RHhBTUwr?=
 =?utf-8?B?a0xtM1lnZktZRUI5dVIxejlCcmNGaitkb3VMYjhuN0JwV2c4RncvRG9WZmVX?=
 =?utf-8?B?WGkrbmxKSElWWnYwUjlYZWZvWnluOWg5NktRRHdtNDk4VzdFY01jdm5VN2V0?=
 =?utf-8?B?bXc0c3NNaTJOcHl2djFTWUEwZ3BQaW5zRVMyRmVYOXdEM2RoZDh0TXN2UzNh?=
 =?utf-8?B?UEJOMEYzZHRyL0JCVCs0K0l1Nmd2U2tZaW9vWlFRNGNibk5yckdlWTkyUEM3?=
 =?utf-8?B?N0pFeDdwV3ByVEVGZWNRdC9uc1RKNlhETitnSitIVVYxeWQvZkRvQjZIc1FO?=
 =?utf-8?B?OFNPQWJoNmU2N3NZNVdvRG4waEc2Q0ttdXVHa1dJR3Nqc1krTGZiWkcrNTE3?=
 =?utf-8?B?ZUFjVE9iVk5qdUk2S0JUTFJQRnBMdWZWUGRQL2hSb2haMm0rRER2aHIrVkJw?=
 =?utf-8?B?R29HZG9KY0lQVXpGUFNJYS83ZzFmNFZ0TE1wdU54VTdJZDVGU0dEUDhuNHc1?=
 =?utf-8?B?SDV4WXpQbWgvVWFnUXhIak51NDd5UHhlUDF6OTdGTlNhY2JGZzBjanhsNVo2?=
 =?utf-8?B?U1BlY0hLQURFTVhuanRMbDV0NHpBWFNCaXBDWW9uN1dTQnY0UE84Y0RZMUYv?=
 =?utf-8?B?NFNiT2JNR3VJRk1VZ2hJZ3dxY2xvSkV4R1RRMVYybFRkdjZsaVNhSHZkazY1?=
 =?utf-8?B?blRlZTY1WmxkM0Z2MW1FVEZRVEN5aURwL3RrdExHckpsTThncmdyTzM4M0JH?=
 =?utf-8?B?MHdvbGw3UytCVktaQk1TaE5TWGR1S3YrYnRISSsvbmJNRFdzOVZ4MWRwREV4?=
 =?utf-8?B?eHRiYmovTjEyYVVJdXNxNU5VZlRlem1SY0pDd1N5Q012cXJ0bEpxZVVUdGdx?=
 =?utf-8?B?aGhKL2wxUGlmT1pPUGdyRDAvNFNWZUVyZ2JUYkVTUGIvWHBlbDZraVhiUVl1?=
 =?utf-8?B?azNOdVEvNzl1a3JsSEhTcW9KZi9XMWhCbnVlekJ1SWU4L2hkMmxlSUtjVmY5?=
 =?utf-8?B?SE4zaHNFS2JuT1pGYU5NSWlLSnNFYlZURldzRldVU3NaM0ZJYS8reGFtYzBD?=
 =?utf-8?B?R0pFTUtYcFpnbUM3MjNyb3dMK1dCNjgyN2UyeGJFSUdmZ1lrYjVoS0Jid0pQ?=
 =?utf-8?B?akFVVWZDbkw3NTlPRlFpMkwyeWlWZFhubzNienhOczhpRWhVWXYyaElHbnBC?=
 =?utf-8?B?TEdFcUVEWTVJQWRpd3FQL3lNeFZQeXBrWDdEQi80ODZWU2JFNmFtZ0ZjSEtl?=
 =?utf-8?B?LzFjVCtSMnNlcitha0t4OFl2V00rT2FUNUhaQThJTzY3SW9scHBETG8zOHFu?=
 =?utf-8?B?R291T1V6S0F0WEhndVlLcll4b2hrK2poRERBWEx6WVY5ZG9MRm9rQnFVSFhu?=
 =?utf-8?B?NS8vVit4MS9ua2tyNFVrZkJZaXRsZTlUNUhCQ3o0bFB0TGFnZSswVnFpOEVJ?=
 =?utf-8?B?WlZMOHpXUVZSc2plSVdUZnZsZEFxZWlZRHdtVGNPL1R2TUwwSno3UzFLNjdN?=
 =?utf-8?B?ai8zMm41czRXVElQazdkRlcwVXZtcFljMVRCUUVXSDNXS3B4cWY2MFJRNEtO?=
 =?utf-8?B?MHVQRTdtNzU0eEMxak5HM1hXVFVHWVlwS3c1V0cwZmducWxvR0ROTkMyd1NU?=
 =?utf-8?B?cU91VDFqOW53QlJmSG5UdnlDaXU1SkE3VkVIUUcyNnYwMmV3dDFsc2ZsMzh0?=
 =?utf-8?B?Q3RtTEltWjVFV0NwcE83WVZzMWp5bkxrUVZXeEVMMmxNNUIyVnFteCsxSGQ1?=
 =?utf-8?B?T2hTait5c1VGTmF5MUZBenExLys2Q1dRcEFGSElReHFXckc0NGVJNXIxMzRz?=
 =?utf-8?B?dnhSMitpeGNMS0NFNGpRTW9aTkdPbVBrc0RjY2RJMUt6OW0vcHhGWmViYzZZ?=
 =?utf-8?B?NGlMQWxsSDRiNGR3UTlVeXFvY1lsR2pKQ2psQk5ndHQxaVBkM0hzTXJhdTJN?=
 =?utf-8?Q?EvpLaUm3rdhxr+O8=3D?=
X-Exchange-RoutingPolicyChecked: IzdnzFDdcQcin0sY3nLRsn52DgVMoq0APInvEytLJSjxjbojome8EJ/kCdLdoarj/IyTaRs0mFD+A9cI8Dqo5AKo9+V4l/siSXBLas6G0wpVEoONBXjIJ1mehUzXPuKgaFMlrzvzJ2Xl9yirpcQIKHaDCO7+VTbVlvnQtvq7ToMZtF3P8bWkLj6Z7VAkcYMNJjFxDYJUVv+XYEknMzuokVHopPU1c4nE5S0LdScunLoN2caaD2UyPR4MlqCGgQ7+X3m+iu69DEZgQ5Qz83ByC2YmsCpZCW4mVf7PFQbq8qff5gdjBz6qrzfZ+Z+IOvxUv6MB6yvUgejSZjwPcBRKeQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d593db4a-4ea7-4015-5cb9-08df5ab0bc17
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:38:42.9469
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YoyxXA/JzDtPAlqZvxVHUfz12k2SLPqVBgreVOVsTassXy1GlIbkcYuPUbvf5GRppfzcLUd7bxTAQKPZ+teYx6nvJH71Pxwpp/ogpzScFRk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7828
X-OriginatorOrg: intel.com


On 12/15/2026 9:25 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/i915/dp: data race on peer link.caps in
>    intel_dp_tile_group_fallback()
> - [Medium] drm/i915/dp: intel_commit_modeset_enables() omits sync-group
>    retry queuing
> - [Low] drm/i915/dp: intel_dp_tile_group_fallback() copies
>    max_link_limits unclamped
> --
>
> commit ce8d86a90eafc984a354abd68c3733bacbdeccc6
> Author: Suraj Kandpal <suraj.kandpal@intel.com>
>
> drm/i915/dp: Apply link training fallback to the whole tile group
>
> This commit propagates a failing DP SST tile's fallback max link limits to
> the other tiles in its sync group and queues modeset retries for all capped
> tiles after both modeset enable passes complete.
>
>> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
>> index 1efc78b329a69..094aeec4328f0 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
>> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
>> @@ -1984,6 +1984,108 @@ int intel_dp_get_link_train_fallback_values(struct intel_dp *intel_dp,
> [ ... ]
>
>> +	/*
>> +	 * TODO: Copying the limits assumes the tiles have the same link caps,
>> +	 * i.e. they are on ports with the same source capabilities. When sync
>> +	 * groups span links with different caps, limit the link configs to the
>> +	 * ones supported by all the tiles at the time of modeset, so that the
>> +	 * fallback is consistent later.
>> +	 */
>> +	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits);
>> +
>> +	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
>> +		struct intel_crtc *iter_crtc = to_intel_crtc(conn_state->base.crtc);
>> +		const struct intel_crtc_state *iter_crtc_state;
>> +		struct intel_dp *iter_dp;
>> +
>> +		if (iter == connector || !iter_crtc)
>> +			continue;
>> +
>> +		iter_crtc_state = intel_atomic_get_new_crtc_state(state, iter_crtc);
>> +		if (!iter_crtc_state || !sync_group_tile(iter_crtc_state) ||
>> +		    sync_group_primary(iter_crtc_state) != primary)
>> +			continue;
>> +
>> +		iter_dp = intel_attached_dp(iter);
>> +
>> +		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_limits))
>> +			drm_dbg_kms(display->drm,
>> +				    "[CONNECTOR:%d:%s] Can't limit link to match sync group\n",
>> +				    iter->base.base.id, iter->base.name);
>> +	}
> [Severity: Medium]
> Can this intel_dp_link_caps_set_max_limits() call on peer connectors race
> with a concurrent atomic check?
>
> Non-blocking modesets run intel_atomic_commit_tail() asynchronously on
> display->wq.modeset after releasing connection_mutex.  A concurrent
> DRM_MODE_ATOMIC_TEST_ONLY or modeset ioctl runs intel_atomic_check()
> before drm_atomic_helper_swap_state() stalls on prior commits' hw_done:
>
> kworker (nonblock commit)         CPU1 (atomic ioctl)
> intel_atomic_commit_tail()        drm_atomic_check_only()
>    ...                               intel_atomic_check()
>    intel_dp_tile_group_fallback()      intel_dp_compute_config()
>      set_max_link_limits()               ...
>        link_caps->max_limits = ...       get_allowed_config_filter()
>                                            reads link_caps->max_limits
>                                            <-- data race
>    drm_atomic_helper_commit_hw_done()
>
> This violates the documented serialization contract of
> intel_dp_link_caps_set_max_limits() and lets a concurrent atomic check
> observe torn (rate, lane_count) values or asymmetric limits across tiles,
> computing mismatched link configs that break sync-group compatibility.
>
> [Severity: Low]
> Can copying max_link_limits verbatim overwrite a stricter peer limit or
> store an unsupported rate in iter_dp->link.caps->max_limits?
>
> If both tiles fail link training across the two enable passes and have
> differing enabled_configs (for instance, when
> intel_dp_tunnel_uhbr_lanes_wa_apply() disables 1-lane and 2-lane UHBR
> configs on one tunnel), pass 2 resets its max_limits in
> intel_dp_get_link_train_fallback_values().
>
> Pass 2 can then pick a higher fallback config and overwrite pass 1's
> stricter limit back upwards, causing the retry modeset to select
> incompatible configs and lose sync-group formation.
>
> Across heterogeneous ports synced at a common config (e.g. a C20 PHY up to
> 2000000 kHz with a C10 PHY capped at 810000 kHz), stepping down lane count
> can also copy an unsupported rate into max_limits.rate because
> max_link_limits_valid() does not check peer supported rates.
>
> That inflated rate is then reported by i915_dp_max_link_rate_show() and
> accepted by intel_dp_link_params_valid() in
> intel_dp_autotest_link_training(), returning DP_TEST_ACK instead of
> DP_TEST_NAK.

The race exists already for the failing connector, whose limits are also 
updated from the commit tail, so this just extends it to the other tiles.

The copied limits are covered by the TODO.


> [ ... ]
>
>> @@ -2003,8 +2105,14 @@ static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *
>>   		return false;
>>   	}
>>   
>> -	/* Schedule a Hotplug Uevent to userspace to start modeset */
>> -	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
>> +	intel_dp_tile_group_fallback(state, intel_dp, crtc_state);
>> +
>> +	/*
>> +	 * Schedule a Hotplug Uevent to userspace to start modeset. A tile in a
>> +	 * sync group gets it with the other tiles, once all of them are enabled.
>> +	 */
>> +	if (!sync_group_tile(crtc_state))
>> +		intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
> [Severity: Medium]
> Can this skip drop the modeset retry permanently on Broadwell?
>
> On Broadwell (DISPLAY_VER == 8), intel_ddi_get_config() calls
> bdw_get_trans_port_sync_config() during hardware readout, populating
> sync_primary_transcoder and sync_secondaries_mask.


BDW case needs port sync enabled in HW, which is never done on BDW

Regards,

Ankit

>
> If a later commit flags an active BIOS-inherited pipe for modeset via
> intel_modeset_all_pipes_late() (for example on a CDCLK change),
> intel_crtc_prepare_cleared_state() is not called and that readout sync
> state survives into commit.
>
> Broadwell uses intel_commit_modeset_enables(), which never calls
> intel_dp_queue_sync_group_retries(state).  If DP link training falls back
> on that pipe, sync_group_tile() skips the retry here and nothing queues it
> later, leaving the display untrained after link limits were reduced.
>
> Calling intel_dp_queue_sync_group_retries(state) from
> intel_commit_modeset_enables() (or gating sync_group_tile() on
> DISPLAY_VER(display) >= 9) would avoid dropping retries.
>
