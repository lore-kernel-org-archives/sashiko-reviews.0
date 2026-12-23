Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798068445;
	b=TZsuOTRHtRpXly56RfZWFaVPmgSw0MST8K+USKEFJjBX5ww/BVmw/ba3jo2IccjcSQmi
	 9X/qKRgT9/D5dNIOwk+kKwdT8aV1vGHmhSj6fw4XhUU2AFjtulqGhV+BMha6oknEin3Mh
	 zILIus+TFSYSjQekVihFWgIdSOaIiuxYZ7ncHIV2cWF6ZZ/gaV5FN4mvVlh5sAyHVvy3A
	 FZcT5vbT2P0L3B2vwA6vzechRCjPzj8ds1CT2MF0VskTTz8qstvZlWd4zuseO7DOu64kN
	 Z2QBP9Jt/UIDr+pZVCWVfyRAZdE42JjivSTE72yu4IdbeU2OrQQHBNs9w/Cy0x3gAlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068445;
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
	bh=NdeOGF76G6yh49K/E7GO18uWaRiOI5582QQLCVWqzD8=;
	b=AQae0krPyyVO7KC8xH6udPK0pCqZtne08LgojVqIwFKnkch3Js8GBPbRAXpVtCu1vtG0
	 4wToKVH0EwsAY0ISyBXRwHRL2dSHFZ1hfKpkKfuZZ9BOWl+5t1ZmQ3B5XgGRkXLZC5M+V
	 73hYvWnGu1GuqwhMHisAe3LCB0Wmn8ZnqqjZuaGqylr5XdQkOEAIdcg7jCuBrl5V0TT2v
	 RiZ6WCUQzCrXq+MyM1QiQh/NQ30Vus4nDkKwfwLgu/E+qt0kv1XnXdPrRMeT9mtUFsJ2a
	 FHci+wi+CpYtwzIs3/E5PDQccycILH5Im8HMK+2/NdlLUmxGu9Wrq4cHOktsX8ts3Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Og9xCraT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01560606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 23:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01560606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Og9xCraT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798068445; x=1829604445;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=NdeOGF76G6yh49K/E7GO18uWaRiOI5582QQLCVWqzD8=;
  b=Og9xCraTMvHVkboxkGO+GIz0272P7N7kHOhX/iCjn7ozeuPI4ogJspFz
   8F9HUdeCr8oJt2O+WnTh4I338Ljcik5yTVXcOJKJhlmquNoeCv3E1+8Au
   oH6NM/JSF17Y3NqkD9Q+v/j+ppGX1ACFPAfm89zUGn2Bu8WTM8SKUhRz5
   S5HKVosaWJE64gvVQVT1thVdTwKTsv496RgFThnxGKz90r/XP1lNxlEro
   RnLS0VkMkjxWCO6jZmBnS/HIeBSTE2RcgyFxehkuuffN0ersEmyc8QWtN
   Ya6E/TZnqyhKeI/lsxUCcsNUvw9ppf6bhu/p38YrixYpFdslzgUbfJsUj
   A==;
X-CSE-ConnectionGUID: iGUzjUNoQp633lqzRIb/hw==
X-CSE-MsgGUID: ftcLKPz0S/GUNxQVSC7kSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7187986"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7187986"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:27:24 -0800
X-CSE-ConnectionGUID: 7cgaTVaASsmrZwJjdjVR4Q==
X-CSE-MsgGUID: HafjQufGT0GL+yyFkBaoQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19732098"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:27:24 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 15:27:23 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 15:27:23 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.5) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 15:27:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RaKBhh3LaUA31gJHchZ+shViSFI1W7zk9xX9nxqQJF4aoXQdwx8lGbu9K5ZWGa/VA0vdAXNI0UGyEVAMyxoKu0w2jveDnXRxuhNmdb1XdflK4d2cJmsIaH7cuasuCEsk/mH2utNDCj5FfLzABW2/X7n7Dy2zqqUH0mX3zw+uCjsM9yjBdjNM8UA/qwfwhffMb5hNc6y+NKiwInKCXeV2Lj2tXNbD3ca9dNNevz+bVae65eoJvFhMEwpY4oWch+E2S5PKAUeowpTaAeyTny38xU/KpQwQxXF3U+jnO2gRQft6xnPI9JnP/obGVXO0lavPEy/HRVxPbpaWX+d2rt6fNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NdeOGF76G6yh49K/E7GO18uWaRiOI5582QQLCVWqzD8=;
 b=yDLW1Pl9q/k+Ay2J9qT7NdgW6cxA7U55PvsKBdNLw1pi7Kc7mQrkX6IEc1ka6wkBQx4VLQ+vrflWNmU3mhJc8MfT5LbmEQhMhluXlthW92XhD4gKzIGb4YUvTRVzsF54avvWel6lKUaolOCZzCSQb7C0Aa6WekKFTV2rTOnV0jk08QbwnG82yVGe6QQjoowC3RYfRtfPfy99dgefkBiTKpkzy+IHZzlifKoEKiyinRCT4daGyH039pCRKHzlFaENRFPCv7Jqt7ep0suHo0dvWtcR86+pkRf7nUINNBQbgeEi5Fta36rLao5GyIaeZ5H2qAljpnvbjfXFonuq5vvkWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB013943.namprd11.prod.outlook.com
 (2603:10b6:208:548::8) by PHXPR11MB9637.namprd11.prod.outlook.com
 (2603:10b6:510:3ce::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 23:27:21 +0000
Received: from IA3PR11MB013943.namprd11.prod.outlook.com
 ([fe80::1766:4eec:eeb0:13c2]) by IA3PR11MB013943.namprd11.prod.outlook.com
 ([fe80::1766:4eec:eeb0:13c2%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 23:27:21 +0000
Message-ID: <d55d4caf-9381-4948-bfe2-0184c41b36a0@intel.com>
Date: Wed, 23 Dec 2026 15:27:17 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/ggtt: Defer GGTT node removal across system
 suspend
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261223024102.3711778-1-zongyao.bai@intel.com>
 <sashiko-outbox-285308@kernel.org>
Content-Language: en-US
From: "Bai, Zongyao" <zongyao.bai@intel.com>
In-Reply-To: <sashiko-outbox-285308@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0358.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::33) To IA3PR11MB013943.namprd11.prod.outlook.com
 (2603:10b6:208:548::8)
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB013943:EE_|PHXPR11MB9637:EE_
X-MS-Office365-Filtering-Correlation-Id: 0772f8a9-405b-4235-6e1e-08df614c4ad9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|6133799003|22082099003|18002099003|10067099003|261009223027099003|261021123027099003|56012099006|4143699003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info: jrt5OGoa8VwRGWZ3zxS4aEwXkzeBSdZLksAs9xRVawh5O6QVg1fgzYlP7v93eQVjAVrZaRf2NDKKCJYN+Qv6D2KMjj0UD/xHoPt5dJH/flBBkP5Hu9ybhU8SAHln4JMXXwlMrmaZCpB8cDwOItEJ6aNgQOjsWhrSpCkCL7seoBQw7m60+JkaQo9BbgcB7ULYv9pK9xtawCrOkRjMN3L6MzMoytNwOvw0FhS0RPTx/wsl5nRy1fyc5kMBkUbU5VRjc4ggnq3ME29IvJJQSd3IkMYTi4OJLWxyK+N0wLE/K6CyIuw9LGI4TFdEhgOBr/xQtPWn9tSNBDT5UnOlp8gQVnlc7JANd5/Y1QDbpbyfaklQIFzvuADVxQJZi+5OE9gY9NjW/sROQXdPj77mRDUwMUjJCKZjIptpT6r1EXTAghGthkLg197uKeo5VefY3soT5m0LHXb3x62ygz/quMcIAR7B59GBz8UpI5PkuWsy/RLg+8a2OV54XelTmmXxZir+qE1bqw3vnp4DN9Jsc5YjDNjnhH8agPGcHufoxK1/AE9BUL/ymesjgSxn9BUvMPkZAFr4RK+GmFQgNnzebt+9CeuytitfP1Yb6xa3KLm6l+jCFtuGgz+YaqMNUS8Alsy56xi9nXFAEWr3ht6lz1119+d/wO7YtrwwJZhlS4HHDzY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB013943.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(6133799003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(56012099006)(4143699003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TEVjcFZleTdYUnJGMGZNNXZ5RG5lQkJKWFdYczhXbFErclEza2M3RFhINEk5?=
 =?utf-8?B?YXJsTjZUZjNzY2drR09UZ084OHo4SmRMcXFBV0pLNS9HQ1MyNk8zTE04RUg4?=
 =?utf-8?B?eUpoZEZHS3Vkc0hZM0ZLLzU1SUg4dGU0UTZwUDI0UkxLY2NFYVh1aGw2Nk1w?=
 =?utf-8?B?MzlJU2dIbEE1cXNTNmFMMWtRSUgwZzlVdDRHUG56TnFWN0dHU3BZQTdOaEN6?=
 =?utf-8?B?TUFqeFhsM0RMQVhWRjZBb250S3MxM2lQRVlTbFV4RDA5b1VKblloY2wrSGFr?=
 =?utf-8?B?c2g2VlFKMmxtSnYzT2dLRUNOS2QwS25hQ2lsQStwaUZLendwK2dQaEFLeHZn?=
 =?utf-8?B?TEE4clhQMy8vMmN5ajJUckM1WWZWTDZYY2c1NmhOcTlWZkZ4QVBJd05WcU84?=
 =?utf-8?B?cGNYR1VOMFpaZWVHREhoNGNuVklKM0Rnc211WkJrYlpsZ29LdGo2Smlsc1hk?=
 =?utf-8?B?TlNZZkEvVDJHVndITnZRZHQweHNDcUg3QkVSTlN5TXRUUVlNSytJM1dhTGlL?=
 =?utf-8?B?UHozR0lVemxxNjFENGxLYUhnb1BEK1FLUTRBUXhVbGVJcVdPeUh2ZE5RaUJo?=
 =?utf-8?B?blBLQWVsclE3L2pwNmpFZS9KMjgrc014N0FpazJ1MHdPUkozUXZhN2N4WWoy?=
 =?utf-8?B?emxsQUtrTXgweWlFdDY4M2ttejBTOG1EbjJrSXJSQUFLQ3F4TVJHdXlGWnNL?=
 =?utf-8?B?U0Rac05wVDFtL1NEdjdKaWN6bnFBZk9NREFqVmRGN3cvYUQ0YTZpZXpldFVa?=
 =?utf-8?B?djZiNWJ3KzNJelUvVWF5NGZrbFFaZFE3T292UUtxMUdnamY0OGhKSGN6eHdK?=
 =?utf-8?B?OXpNWlgraVhtTTBXYzNkMU1QTzVvVFZQdmpxK2E0RjhlbWJrclY4dHYvK2k5?=
 =?utf-8?B?MUdIZ3k2K3hwTSsxVWlZMjRRNDZVemhyeXlKT1JZcXV1QnYyYzh2T0lnMzRa?=
 =?utf-8?B?dlcycks2THFTeTN5TWgyV3FwYW83eklRMnYvWlZpU2ZrOURGc25CUm96NjYw?=
 =?utf-8?B?Y2hjc1diempaakRkc2l3aFYvZnhjMXpWQ3ZDc1BibnpYV0IrK1luNm9UNzU1?=
 =?utf-8?B?VCtIalNKWEpMUkR6VDFKaHUzQ3BiTjJwSFByTXM5bE5nay9vVThURW0wRXMv?=
 =?utf-8?B?WmgwVXF6a24vVkF3b0RVUllHNkI5S2VEUmpsYU9YS0ZhekZHVFM2aG9pcURt?=
 =?utf-8?B?TGFuYTYvNlEyQmY0WDJ1V3puTXp3clFjKzJtSnJMRzVnUkNYb0hRMVJMTkhP?=
 =?utf-8?B?dHlBMC9sWFZqeXl5WE14Zit4MHNZZUd6LzQ0ZElpUGdhemJMdWp3M1piSUx4?=
 =?utf-8?B?andkWENkazN2amFrYnFKa3JrUHRHdnROeVRDMGwwQ21XMXhkMEc1aXZXRmVi?=
 =?utf-8?B?QStPTzhGM0JzUnQxeEN6WVA5c1IyVzk2QXRhNmN6TVBUTnBNVUVYTnM2bEtZ?=
 =?utf-8?B?cngvdlIxeFFTTlBIRWRLTG0vSTZyckxHOFRyaXJtZC82WVd6UmExL2pudGZV?=
 =?utf-8?B?d1FTVXRGSUhRWVR4U0ZBUGx3eEUzNWtuRVBkcmVhRS82Ykt1eUNWZ3lPblJM?=
 =?utf-8?B?SVp3L3RWekNnS2ZSdCtsc2lYZHNXRGVvMnVxelJwYm9MdmlybkJzcjY5QUwz?=
 =?utf-8?B?N2Ivd3FiZkRSRlJZT2grZ3ZMSldQVklaWDRQL29Mc3J3ZTZSblZ2aTZpWTFR?=
 =?utf-8?B?WkY1UVZZc29qZlZCLzhIVVJYczZMczU3SVEzOGxDM0k4QU41Nm9XTGIycEZt?=
 =?utf-8?B?OGkzdmdJM1N4MUFmcnhTdHdQQnZXRDU3VEdJSDZSa0VJNTdZdkFRZlZRR1hV?=
 =?utf-8?B?LzNRMlJNMDk4cWgxWDVER0RMR1llVVBzK3VReWQwN2VZdlBoUHlVWi9SMHRD?=
 =?utf-8?B?SjJFZm1tT3RaQ201MThDOUVxYm0xM2p5TCtBVWQzUEJmVWliYURVOGNIV1By?=
 =?utf-8?B?SE9qOUdUdkJaNXdmYTBmUUFXOFd4ZHR4VW1aSmxRQ1ozWVFSMzJoSmxzckI0?=
 =?utf-8?B?MWhGZVdLWU16c0FuaXpvcEp2d0UzbFBxOGtFeTgxQit0Vm9WMTRXWmo3MVY4?=
 =?utf-8?B?NnMrblFPL0ZNRG5rYzBoY1g3eEVGblpmSWFyZTcxaUxVdEpQb1ZzcUl0Vmh5?=
 =?utf-8?B?K003UG5UM3lxNmhtNVdjT2wrYlRVUUFoK2M1bm1vRGVBSzRaS3ZkVHZzVVBm?=
 =?utf-8?B?WUF6cmFTTmV3Y2VwTW9FV05DWmR1SGJjdkk5RFNzYTBaQmRiaVJVMXZxa2FU?=
 =?utf-8?B?TVVhTE56MVFGcFN3dDQ5RGJFNmNIclh2bDJZZ2dWUEJ4WVpIenVzeWdnbXdR?=
 =?utf-8?B?MTFkUHVKV1laRXh0bGN1RUt4MEw3TTJxUCt6Um91ZEVwVUlwNTJEUT09?=
X-Exchange-RoutingPolicyChecked: Y8aMeC67WHr9o6eb81LKtwKlWFBfnLVl0a8ZJfE+DtmWYBBhnCTRBGQlnyzrWKzoj7JGOL5qZWiAGZHOvqUjCbcmwwXSfHQZs8V+GAZFZMcd9xB7UZ7Le8xuN2z16I0nkKBlGM/MetCG/CAzBU8uxUXK5WF9MsQzdahvrQMaAnZZk2mng2BsLu59F8GyP1SEyHpdJHSSiNxKxUG7OQX1pYg6igoGPI1sjw95GcotQP1c/Ln5Dfr6I4WlNdrIS5pcVYvmsN+aQIrtFT/Yp7JDcpXlZEhcdcH8Pblb1DJIn+BT0MiiMilUdZHdUumLdeoJMxje3l4LDGjyTrzob1ghYg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0772f8a9-405b-4235-6e1e-08df614c4ad9
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB013943.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 23:27:21.2427
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WE8L+ogasR2VonqnMeq8dzhFtKwxvu5+utyBu2KRP4L0x8/f5bE/ZjT6Qeg3OH52tbKA78jV7xArzrG6T/kNXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR11MB9637
X-OriginatorOrg: intel.com


On 12/22/2026 6:56 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/xe/ggtt: premature TLB invalidation in
>    xe_ggtt_resume_early()
> - [Medium] drm/xe/ggtt: direct_complete on iGPU bypasses
>    xe_ggtt_suspend()
> - [Low] drm/xe/ggtt: unlocked ggtt->flags read in
>    __xe_ggtt_insert_bo_at()
> --
>
> commit 9ef11b4a57c543c9bf630eb02359c22ca137ed5d
> Author: Zongyao Bai <zongyao.bai@intel.com>
>
> drm/xe/ggtt: Defer GGTT node removal across system suspend
>
> This commit defers GGTT node removals requested during system suspend or
> FLR until early resume so deferred BO teardown does not access a powered
> off device.
>
>> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>> index d1a6ed2d1500c..95922e8c73ba9 100644
>> --- a/drivers/gpu/drm/xe/xe_device.c
>> +++ b/drivers/gpu/drm/xe/xe_device.c
> [ ... ]
>
>> @@ -1467,6 +1468,13 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
>>   	for_each_gt(gt, xe, id)
>>   		xe_force_wake_assert_settled(gt_to_fw(gt));
>>   
>> +	/*
>> +	 * From here on the HW may be powered off at any time, while deferred
>> +	 * teardown work can still run: stop touching the HW from GGTT removals.
>> +	 */
>> +	for_each_tile(tile, xe, id)
>> +		xe_ggtt_suspend(tile->mem.ggtt);
>> +
>>   	xe_irq_suspend(xe);
> [Severity: Medium]
> Can an integrated GPU bypass xe_ggtt_suspend() during s2idle or S3 via
> direct_complete?
>
> xe_pm_runtime_init() only sets DPM_FLAG_NO_DIRECT_COMPLETE when IS_DGFX(xe)
> is true, and xe_pm_ops has no .prepare callback.  When an iGPU is already
> runtime-suspended on system suspend, device_suspend() disables runtime PM
> and skips xe_device_suspend(), leaving XE_GGTT_FLAGS_SUSPENDED clear.
>
> If an unfrozen work item then calls xe_ggtt_node_remove(),
> ggtt_node_remove_work_func() runs xe_pm_runtime_get(), which ignores the
> -EACCES from pm_runtime_resume(), and proceeds to clear PTEs and touch MMIO
> on the powered-off device.

True, but I don't want to touch this path in this patch, because:
1. I have ran 30 rounds test in igpu platform, but hit 0.  Because 
before suspend, it was waked up.
2. This is already marked as a TODO. Any necessary changes should be 
handled in a separate patch
      to avoid expanding the scope of this one.

          * TODO: Check HDA audio dependencies claimed by i915, and then 
enforce
          *       this option to integrated graphics as well.
          */
if(IS_DGFX(xe))
dev_pm_set_driver_flags(dev, DPM_FLAG_NO_DIRECT_COMPLETE);

Thanks,
Zongyao

>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
>> index 065247ed358b6..1ecc999f2b385 100644
>> --- a/drivers/gpu/drm/xe/xe_ggtt.c
>> +++ b/drivers/gpu/drm/xe/xe_ggtt.c
> [ ... ]
>
>> @@ -943,6 +996,47 @@ void xe_ggtt_node_remove(struct xe_ggtt_node *node, bool invalidate)
>>   	}
>>   }
>>   
>> +/**
>> + * xe_ggtt_suspend - Stop touching the HW on GGTT node removal
>> + * @ggtt: the &xe_ggtt
>> + *
>> + * To be called once the GT is stopped and before the device is powered off.
>> + * Node removals requested afterwards are deferred until xe_ggtt_resume_early().
>> + */
>> +void xe_ggtt_suspend(struct xe_ggtt *ggtt)
>> +{
>> +	guard(mutex)(&ggtt->lock);
>> +	ggtt->flags |= XE_GGTT_FLAGS_SUSPENDED;
>> +}
> [Severity: Low]
> Does modifying ggtt->flags here and in xe_ggtt_resume_early() introduce a
> data race with __xe_ggtt_insert_bo_at()?
>
> __xe_ggtt_insert_bo_at() reads ggtt->flags & XE_GGTT_FLAGS_64K before
> acquiring ggtt->lock and without READ_ONCE().  Previously ggtt->flags was
> only written at init and teardown, so live updates during suspend, resume,
> or FLR can race with concurrent BO insertions under KCSAN.
>
> Moving the XE_GGTT_FLAGS_64K check inside the ggtt->lock critical section
> in __xe_ggtt_insert_bo_at() avoids the race.

Accept, will modify here in next version

Thanks
Zongyao

>
>> +
>> +/**
>> + * xe_ggtt_resume_early - Complete the node removals deferred by suspend
>> + * @ggtt: the &xe_ggtt
>> + *
>> + * To be called once the HW is accessible, before restoring BOs and
>> + * reinitializing the GTs, so that a failure in those steps doesn't leave
>> + * removals piling up.
>> + */
>> +void xe_ggtt_resume_early(struct xe_ggtt *ggtt)
>> +{
>> +	struct xe_ggtt_node *node, *tmp;
>> +	bool invalidate = false;
>> +
>> +	guard(mutex)(&ggtt->lock);
>> +
>> +	ggtt->flags &= ~XE_GGTT_FLAGS_SUSPENDED;
>> +
>> +	list_for_each_entry_safe(node, tmp, &ggtt->pending_clear, pending_link) {
>> +		list_del(&node->pending_link);
>> +		invalidate |= ggtt_node_remove_locked(node);
>> +	}
>> +
>> +	if (invalidate) {
>> +		xe_ggtt_invalidate(ggtt);
>> +		xe_ggtt_invalidate_engine(ggtt);
>> +	}
>> +}
> [Severity: Medium]
> Is it safe to call xe_ggtt_invalidate() and xe_ggtt_invalidate_engine()
> here before xe_gt_resume_early() and xe_gt_resume()?
>
> xe_guc_ct_disable() disables GuC CT without clearing h2g.info.broken, which
> is only reset in __xe_guc_ct_start() during xe_gt_resume().  On multi-queue
> GTs after a broken H2G channel, __guc_ct_send_locked() returns -ECONNABORTED
> and triggers xe_gt_WARN() in ggtt_invalidate_gt_engine_tlb().
>
> Even without a broken channel, GuC CT is disabled here and non-VF resume
> takes XE_FW_GT forcewake and writes TLB invalidation MMIO before
> xe_gt_resume_early().  Clearing XE_GGTT_FLAGS_SUSPENDED early also exposes
> concurrent ggtt_node_remove() calls during resume to the same CT state.
>
> As xe_ggtt_resume() notes, TLBs are cold and GuC is not yet running before
> xe_gt_resume(), so TLB invalidations can be skipped during early resume.

Agree, TLB invalidate is not necessary here.
will modify here in next version

Thanks
Zongyao

>
