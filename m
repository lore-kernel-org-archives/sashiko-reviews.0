Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797829220;
	b=otxnG/FmDogGQvaOAAi1D675WZr89RQA3LB4PxH2KvIVyFUcPdCNUXfsulBPM18Rpbov
	 yWWEvScdgs7NZRk/0DvkD6fsAsY0Y9N4Wq2PjuwyLTnOXC9eVTtFCT/Mm40/juvwScj1p
	 0aDKVWdfd0F0A8sCNrLUyxiu2MFxcKclSTBdglZsnTyElTQWC41jlbO01dbKO3eqkV+hG
	 O9pm5ZS97f8uxXSnRcqX1qM4ZOtUfSFVy/716y4NhtLB+VRNQzmMcqKthEZ8gzPygbRNh
	 SfM5Tz20wTBPxK6giBKm+CaFK3v6gXUi8BQ1aTJaUkfJUKpxRvm9OSWskrfqsUxnl0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829220;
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
	bh=Knn0lguaxPNctx9ZOY95U5j1y7jhPOlXBf5LaH9z+K0=;
	b=I5+3rRoFUIqL/0RuPfQ8VxE5jE9rUr1ruuSvuvgBMUGFl0fxdSTsA09mCcdHPHH9lNTe
	 Dnj5X2LE4xJJQVGBcTX1O6ov2TtrLNGesgkZCJYX3Oeefd2kdaROGOLdZ+dSNa2AEeZfM
	 UtyodoBJSYf1n5nHlvbEAt8tVj1JoDuOtZUyMokOQ9ztyHw58yuAPbNkUNdoyRE2UjO0T
	 3dqa8zGX+3bK4Tw128ewztuaeBSgpXDkreU7+Xn57LlT3X/zcyw9Ep71+Oo+IptB2nyb7
	 tAKvBOv4YQP0ubHqGOsZ3oiVJgHT2SgHo849FKHRxhVnFlcee1iiJo/YnoWqQJdyLzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jOXMpISM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1E4606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 05:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jOXMpISM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797829221; x=1829365221;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=Knn0lguaxPNctx9ZOY95U5j1y7jhPOlXBf5LaH9z+K0=;
  b=jOXMpISMWMSu+0ka80S6pTISA7pVJXO2oANRFKP/xVSg7AOS7byRG4Ch
   WWNvn5NwBX8bQkiVauEM0dh4LohAWovv+nelgCEEqqXhPSNGtapNPMSiv
   yIjbuzzbyCv65yZyH/h1QlJukfqBfjV6P5VOtAbp9tzpziwqeyglMej9U
   CFMk9mnaFpqdkKMQPzjmDWt3+5Xmsf+s/PLRWkRFYahYTMhfdILQesObZ
   G5MfY7f+zuJ0ZxdrGazqlQZ748rUBGgyBY2cRIce4iXs1+qnUiaQhaBet
   oZOUl7zSFES7PdMrWXffvz36E7wJNaGxSLxJ5o8nwMrroZs96hCN85gGH
   w==;
X-CSE-ConnectionGUID: YOp70161QTK1kNUYUMQNfQ==
X-CSE-MsgGUID: l6YF94UCSNarIHDCa28xJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6909290"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6909290"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:00:20 -0800
X-CSE-ConnectionGUID: 9AAYVvzKQz6hL94vtdO3XQ==
X-CSE-MsgGUID: lIii3td3TMWCa9iyiwhSGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18512371"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:00:20 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 21:00:19 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 21:00:19 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.23) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 21:00:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=byWgNfN7/Iktjd9HJfBDQSjAtzj1O+lw212WFYYPemTyROkftPXHb5527kuRbKhq52r5a2J6AJAu++wzv/xY+m98C0dambYNlskcqA/3iy10fyg0HJ6zMkf7nECmg4Q/IFjZ7GYgEvukSTAfNn0xdSa/D40uZ78PZYx+D7SI/QL1LRqltOq0BU4+gQYF7yxaiLGX7ewtM+2udCWvtOvUyTHdRgnmPcFtjhIqeH4LedNYYgFgAyUMU8w8C/B1xdApX7wIblvdnDKOofUmkh8HgCQ+x5QdGoh5wBhUt/5udOEFpVZ70LC8wTzegZxOrU27086ylX10eCjOQ/d/pLdPVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Knn0lguaxPNctx9ZOY95U5j1y7jhPOlXBf5LaH9z+K0=;
 b=G556HYTfTGEKYLT1knhXtpPH6pbtwI9jUMTMXBW8rakb9r8SuiriFTOhoI88gGqn1MfTWa8BCZwloKLI4cCfvHMQZi56ImXlGtDjZeFI06+Xxz3q8JEg0Se5dXVfG7xCiSCRld7zv3dL7OPC6Gg6UNo6z+pW5pA5/IEKacLGGLYuIaOBWYajHFA/MuvFVuufCWLJSrZxMahb5TSbyQ8dI39L+o8zdt4e6tTmxsjs6/qWTTsRWS11oOF81BXtfZpt81eVC+D+aHKA/Zo4FylLrJef+TTeBoIiZhQyXORvzJk7QAGhfObOfip69GYZnWvd6IJylMaavWPN3hGsfCeeuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7955.namprd11.prod.outlook.com (2603:10b6:208:3dd::6)
 by SJ5PPF0D0CDCDB9.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::80a) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 05:00:15 +0000
Received: from IA0PR11MB7955.namprd11.prod.outlook.com
 ([fe80::6021:79ca:45d2:ae46]) by IA0PR11MB7955.namprd11.prod.outlook.com
 ([fe80::6021:79ca:45d2:ae46%3]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 05:00:14 +0000
Message-ID: <e0278dd3-738b-415d-b136-187b8ef0fb89@intel.com>
Date: Mon, 21 Dec 2026 10:30:07 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/xe/ras: Use firmware RAS config to downgrade USP
 AER uncorrectable internal error
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261216064452.2313944-2-riana.tauro@intel.com>
 <sashiko-outbox-272350@kernel.org>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <sashiko-outbox-272350@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0283.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:221::16) To IA0PR11MB7955.namprd11.prod.outlook.com
 (2603:10b6:208:3dd::6)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB7955:EE_|SJ5PPF0D0CDCDB9:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b3879c9-7efc-4dc1-2156-08df5f1f4c7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|5023799004|6133799003|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: WnL7lv15oNs6LDeLpEr+EOG3vDZejyqYFxVOwO7MvFLJFKKOrRiMSkPZh0Z37T2NNVFcVVmSmPiM18zg/qxH3xry/kHy9odS6j4lW/otjn6RiHVYShL8jhNYvy+H0v5xIOrzGqTn8X4WNvyf1D8RcnCU1vjazKR/vR2ixVE9OJccAYz9cQlyBEAcOA1MTaNlWj7jKuIBP0yCLUNRboqMyIosaz5TXCjZ/2NluFdTlC9PZ3bQIO0ggV8gRA1NWak2fzrzdDdmn48Bz+XU5nQIof9fVsJPrl1VGV0DiVRjyiMYpEwFbuH7WOsVLAqgVStQ4owQczyoHReoJqDoFuZ+DOQ7kghxM23VESUUONl4CWj+k9keZGYBVaNASC1NnlcFOjHmdq9KeyLwGYFA0A7cteZT5sXGpn0qdzgAf6zETrkrmgvGzEL4Ex3EFulBiddtLA2CJwlnOMGCZdXYoKCGS3PxUmLBVhI5e1xB/R+cp6pVWWUW8HW+YGPD8Tvyrp3J8vNaNuPyBzjoSq9gULd91vkn8/+qrENkiCkrEVuiWIvhPWciu8maKbJVhyAxXZ3bOTViph88E83xmYgmOLqVbf8D8EXU0iBySL9EBXZR1y90Uz55ugpavfZ2wJ3pr8vV
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB7955.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(5023799004)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Qzl1TWs3bDdBR0hRTXhLMW9YNXZ5ZTUwVWltZUltc2ZoRmxZRjNES0JXMW5M?=
 =?utf-8?B?aEdoOEJMMW9id0lRNmtnM3MwM1VhU0dkN001V216cWhyeTdaQmJJN1ErRklG?=
 =?utf-8?B?WmRZMXhhaHBMcjl5Um1wNzI4TDhQbllQc3AwenhsbVBvYmpwN3BoNXR6MCts?=
 =?utf-8?B?bzJGaEpRaE1tbW90ZkRLZG5RTlIwM25jSEc1UWhuMHBpRkJFTnZ0WDNZOHAw?=
 =?utf-8?B?S2NjdUVmSkpsZGtMWHg1dWVINjdJcjhjVmF1Sm1IZ1dtSXEwa0FuYnRCM2tj?=
 =?utf-8?B?cHl1UkJzcW9Hdlh2S0V0QjBZdSswNmEzMHRZdUNCT1NWZ3FZUHFBUEwrcTJC?=
 =?utf-8?B?bmpVVVhWM2U2SHlYT09Pc253Q3hyV3dTcjdtbTZkbC9XeEJMVGdQaUxqeEZm?=
 =?utf-8?B?YXIwRmFIa0dHVGNyUHJzbmJNcXc4OS9EU2FHZjVCTVV2QzBoczZyWkpzTVVv?=
 =?utf-8?B?ckZMWW1WSFpnL0FCelZ1VG5iV2k1bVBLZmxDdXd2Q01WcmN0czBhWFRwRmZM?=
 =?utf-8?B?QjZTSStmaUg1SEZ0K25nM1B6T1lBa09CVnV4bERNRDF0NkNCWUhrT0cyOXlr?=
 =?utf-8?B?a1NDZGVHR0IvcStiRDFFbE1qQkp0U0R1MHBqdGhOMnYrbEpDbS9FWnJiZkRI?=
 =?utf-8?B?WTdNMUpVUWduVnluRzA1V1RsVU9uZm5ZVkVUMDFibUt4NHErVDhEM1Fsa0lQ?=
 =?utf-8?B?K0xmSWxuc2dDM2ZBTUpLVndWNEFyZG1RR0srb1psKzJSalpSRTVQSW9sc0xJ?=
 =?utf-8?B?Qk5oeFpwSEY4UjR3ODVpVk1kb2dtbHc0RVlKRHJjN2RHb1lRVU9NM1ZGRTZy?=
 =?utf-8?B?Wk1XbjBmc2lKcGJJZU4wMEc2Mm1ta1hEQThtTmlVZ1ZIeThqOXZCSFNRT3lY?=
 =?utf-8?B?bzljdDNjWktTZ3B6cXgraG1IRWtxbzcyWkJvOGJvSEVvZDBLYjdwNE9uZUtD?=
 =?utf-8?B?STM2WG5jeTlKWmtIb0c5ZGFFOWFVa3NtcEJwTHQzV2JzSnlsS3lUMVJ1MHA4?=
 =?utf-8?B?eDNhWVpFcGJsb0s5eU5JNDlGT2xiSktCRTQrVDZBTDJFa2cxSXhKdEVvbGZ1?=
 =?utf-8?B?SWpqcDg4M2thR0xCZDBJdnliamtqNE0zblhINnpoUDVSTUpXNnd3MzRkcGFs?=
 =?utf-8?B?Q0ZjYkpHd2hUMmNuV3NXYXAvYnF5VXRkN04rMFEwVkcwN0xEL3VqRkc5UkN6?=
 =?utf-8?B?OUxiVGdJTUtLMHp2aC9uelF4QjNyVTh6d2Fwd0VKVDdGQnV2dGlqUjV2ekpV?=
 =?utf-8?B?K05yL0JjMXR6SjNibUFLODhJUndpZU9YQ3JqQW1PdmxLTFhHTUlPOHNGUmEw?=
 =?utf-8?B?VFpUN0lVTzk5MVZDZEJlV2tFbjlHS1lmZmJHaWpxRHZLT3FacVZjMnlpc0dD?=
 =?utf-8?B?NzV2UXdIVHZxODI5cjh5U09icjN6bGpqSVJ6eEpjRVFINFM2OVRMNU5GYjd5?=
 =?utf-8?B?eHZ5aWl4cXdTWlRjcXUydTlRRHlLTjQwVkNZNDloM2ZDaXJza3lXWDk4MTdS?=
 =?utf-8?B?ZEJCZzdxbFR4aFJwNEk4R0doZjlLVXc5M2M5b09xWTRPSUFib095Y2FZbzQw?=
 =?utf-8?B?bzlRbWV2YUhXNStrOWRKL0MyR2sreEFmVWtBeVpJTXFBRnpYcFExVFl4SXBO?=
 =?utf-8?B?V01jazBiK0dydlRLbU50dHplYk80TnVSWlN5RnNzZ1U3M2FwQ0ZuU3lFeWlp?=
 =?utf-8?B?bVdQVHZTdTg2VnBBS1d2clpOekhaZkJ5OEdxQjEwckM3TVNzVE5HMjFnNDFB?=
 =?utf-8?B?d0F6RTRrdGRBdDE1bHVOMVA1RWpWVkhTdTNVcjF1djQrTUlxRy8rMjFUR3da?=
 =?utf-8?B?OEtNSk5kTDA3Q0VaUVFIeHR3WTROcXlqRW95WXBnOFF2MnFyYkRCK2lpRnlD?=
 =?utf-8?B?azNjYlcrZFZqQmtxUzFabzBUNitUKzJ2NVdOVDVIWXlZOXJTdXVGOE1sT0VT?=
 =?utf-8?B?MWlyNVk2RWUvQXZKcFphWFQxQkRJTDA0dEtrNXQ5bmpxTWd2Y2g1dkQxd3ln?=
 =?utf-8?B?c1JYM3UyWHJ5cG9zN0RhZjhCclZONEdGQ2NCWHh4eUQ3TjhFbmp6Q0ppS01t?=
 =?utf-8?B?S3FXaW54MG5jdWpjbjFhZHRzd3NMOUI4VmEwMXNWdDFtZlhxb05BOUFFQUZo?=
 =?utf-8?B?Vzk1Z09JbTROY1R3MUlwNHJkWmdHaWhDWUwzcGpGTWwzSGNrRCtlRTFXSldU?=
 =?utf-8?B?bTNFd3JqaDZtczk4cnVVbGVNS3RFVnhtZlY1Q1FkU0tUeStGMjV3T2lXN2xV?=
 =?utf-8?B?a0E5M2NzZndWRlNzS1pydTcva2VSVUlXK0ZXL3cwVmZGc21ueFlyZC9ncVFI?=
 =?utf-8?B?cDZjWm52YVZ5bHp1MmVSVlR0eWNwczdtTFRmUWN1TkQ4blhNbytWZz09?=
X-Exchange-RoutingPolicyChecked: X9/az2qBmnkZa6d62rZRILA/g/qGbkNJ01SSj1jmpb5bN7+DWDQdxtYB1ufg6osrzACVbdQjxO4y1tNZcyz2bEONUUaRzeHdVmC3A7AjLeJR3fghlGEnrKGzMwLbCyO30KdWQKYdEFEBx/L0ano56QmPkW52j0APCRNS6K+t+T4/jXDu4ss6OZlxj8jl5xW9QwL5wCrBZlP6KS03B9r0PpLNRdD85pHHvtBiuErrhqWYMimGFRY3tJwzy3PGdGkeVFsy1SNCJnBX4cJ+teo+HGSFu65WG2lW8GpQcr7OEdUm5RZStfxZPcpVCZ7Fg13WtGZXMEujlWd10Z/ZC9Gm+A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b3879c9-7efc-4dc1-2156-08df5f1f4c7f
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7955.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 05:00:14.5792
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 85o+0+ImQxL1Si9ttbA5nvaQkiB8/YtGEa75cMezKiHPssXFsNb2rzqrFjxh53FRNCIzRfRAKro0o+FXGkRzwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0D0CDCDB9
X-OriginatorOrg: intel.com


On 16-12-2026 12:30, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/xe/ras: dropping direct USP AER setup breaks older
>    firmware
> - [Medium] drm/xe/ras: ras_usp_aer_init() skips FW config when USP is
>    hidden
> - [Medium] drm/xe/ras: removing pci_save_state(usp) leaves saved AER
>    state stale
> - [Medium] drm/xe: firmware USP AER config not re-applied after D3cold
>    or S3/S4 resume
> --
>
> commit 6766cc7b67f8382932b87f9311a6019833c43700
> Author: Riana Tauro <riana.tauro@intel.com>
>
> drm/xe/ras: Use firmware RAS config to downgrade USP AER uncorrectable internal error
>
> This commit adds support for the firmware RAS configuration mailbox
> command and switches ras_usp_aer_init() from writing USP AER registers
> directly to requesting the downgrade and unmask through firmware.
>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index a5c9879ad9c49..2ffb6c109dbde 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -496,49 +496,78 @@ static void get_offline_list(struct xe_device *xe)
> [ ... ]
>>   static void ras_usp_aer_init(struct xe_device *xe)
>>   {
>>   	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
>> +	enum xe_ras_config config;
>>   	struct pci_dev *usp;
>> -	u16 aer_cap;
>> -	u32 status;
>> +	int ret;
>>   
>>   	usp = xe_pci_get_usp_dev(pdev);
>>   	if (!usp)
>>   		return;
> [Severity: Medium]
> Should ras_usp_aer_init() still return early when xe_pci_get_usp_dev()
> returns NULL?
>
> With register programming moved to firmware via ras_config(), usp is only
> used for the trailing dev_dbg().  In VFIO PF passthrough topologies where
> the GPU endpoint is exposed without the card's internal PCIe switch ports,
> has_sysctrl remains enabled (only IS_SRIOV_VF() clears it), so this check
> skips the firmware command and leaves USP AER uncorrectable internal errors
> fatal and masked even though firmware can configure the USP directly.  If
> two unrelated virtual bridges sit above pdev, dev_dbg(&usp->dev, ...) also
> logs against the wrong device instead of using xe_dbg(xe, ...).


This is being handled in patch 
https://lore.kernel.org/intel-xe/20261203174452.1398280-6-soham.purkait@intel.com/


>
> [ ... ]
>
>> -	/* Downgrade Uncorrectable Internal Error to non-fatal */
>> -	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_SEVER, PCI_ERR_UNC_INTN, 0);
>> +	/* Downgrade and unmask AER uncorrectable internal non-fatal errors of USP */
>> +	ret = ras_config(xe, config, XE_RAS_CONFIG_ACTION_SET);
>> +	if (ret)
>> +		return;
> [Severity: Medium]
> Does dropping the direct PCI config space writes break compatibility with
> older System Controller firmware?
>
> On platforms with has_sysctrl enabled without require_force_probe, older
> firmware that does not implement XE_SYSCTRL_CMD_RAS_CONFIG (0x0E) causes
> xe_sysctrl_send_command() to return -EIO (or ras_status_to_errno() to
> return -EOPNOTSUPP).  Without falling back to the native USP PCI config
> writes, ras_usp_aer_init() aborts and leaves the uncorrectable internal
> error bit fatal and masked, so a subsequent error triggers a PCIe
> Secondary Bus Reset instead of driver containment and recovery.
>
>>   
>> -	/* Unmask Uncorrectable Internal Error */
>> -	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_MASK, PCI_ERR_UNC_INTN, 0);
>> +	/* Read the configuration */
>> +	ret = ras_config(xe, config, XE_RAS_CONFIG_ACTION_GET);
>> +	if (ret)
>> +		return;
> [Severity: Medium]
> Does XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL need to be re-applied
> after D3cold or S3/S4 resume?
>
> ras_usp_aer_init() is only called once during probe from xe_ras_init().
> Both xe_pm_runtime_resume() and xe_device_resume() call
> xe_sysctrl_pm_resume() and reload Ocode firmware after power loss, but
> neither re-issues ras_config().  When the OS lacks native AER control,
> pci_restore_aer_state() cannot restore firmware-owned AER registers, so
> unless firmware persists this setting across power loss, the USP reverts to
> its fatal and masked default after resume.

The GPU firmware changes the aer config space registers.  During runtime 
suspend/resume,
PCI core saves the changed state in pci_pm_runtime_suspend and restores 
on resume.

Similarly S3 flow saves in pci_pm_suspend and flr in 
pci_dev_save_and_disable().

For AER,  this is re-configured as part of slot_reset


>>   
>> -	pci_save_state(usp);
> [Severity: Medium]
> Does removing pci_save_state(usp) leave the PCI core's saved AER state
> stale?
>
> pci_bus_add_device() and pcie_portdrv_probe() save the power-on AER
> defaults (PCI_ERR_UNC_INTN fatal and masked) before xe probes.  During
> PCIe slot-reset error recovery, pcie_portdrv_slot_reset() calls
> pci_restore_state(usp) -> pci_restore_aer_state(usp), which writes those
> cached PCI_ERR_UNCOR_MASK and PCI_ERR_UNCOR_SEVER values back without
> checking pcie_aer_is_native(), reverting the firmware-applied downgrade.
> Keeping pci_save_state(usp) when usp is non-NULL only reads PCI config
> space and keeps the saved state synchronized.


Same as above.

Riana

>
