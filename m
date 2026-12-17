Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797549201;
	b=PbISE0U+RhjcbIj8vUE0TsgCxKSp9VrVWNGRM1Plk/jkxZ+84jpZlNGtpDQrCVPCMGwe
	 lfqOOQmJiCzwu5Lcu8KesFHcNBwPR8oqm6ceZGEeXfubGbWLPDmk9eigKFmUjSwshJJPG
	 kmOu3w5f+M5d6RuX2ilK70Iqb6CTCX2FlH4+cYS8uLaZrP75ghY+zJLlBHnieYOg3fjC7
	 zK9IjtzcjtI2rc36kjPyXSQvthOJDFyaY6D4f9myb3NUHFmG7yCLxcf0PRTYIeaPamPci
	 kZBjG28MkV9XU/olILJQyzwh8zst0Y44XN3gLRr4Yn1bA109LMfmT8A6ji+SadBzWSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549201;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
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
	bh=KHJNRKDgkzahS0M/1Ht/XVbspeuwxeyo+F+U2T0D5B4=;
	b=BpZMCeTSHPOZtcZ447pMErAxqSwWX6+qg1AkWjY71emvnkQdyhHzgOifpgj4i0VgarFY
	 Fa/hc5mT+/LiJjY73gXECObnhwLoAN8K5+XMaxFg3qmzXDs8YmmcmhvzPUeL1unOT2Snn
	 L3StuChOnXAoZnyjgC9eu1NFoOxrjHR5p/eywFzktAJ2VCMTJliZWnzKz4exMaTw8PaPQ
	 DxuchLvJbYXgz+Pz3pZLsbgoS2p07oI1vS9p1G4d8yUzPBAMFGQhDxPnCHH+KNYaL30lm
	 EWzWWJlwwy67nf0R2h2eF/rg2CPH7iY9JuEX4rHtdq2swIxMCv4lNPzx8l2FggN2z+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I8XDsKvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0768E606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 23:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0768E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I8XDsKvj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797549202; x=1829085202;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=KHJNRKDgkzahS0M/1Ht/XVbspeuwxeyo+F+U2T0D5B4=;
  b=I8XDsKvjz0Up2JW4qZzuY4kUkul3jzYTGRkID+RpDFHGQXmsTR/dHET9
   PmESRF15OQX8EDt6MkcMQjJuyXe9/0yz8M8LuNFt8WnXVx0zVxtc5k9iu
   p2/Tpm0iyKq097IeLHkzT0rwlRaK/CgaVYd26cL9a+VKODDlG2yKy71x0
   sVZ4S4skFtL88PditCBHs6M81Y1Xq7cO15+9tK1Sz3v38Q8FjOJ6sZcw7
   xlupjvtjuyg7TPBjEfcInC3a2s+DCBFVm1RGYzK/L6nHcFyj8iP5nQQNI
   MUpze3Hb5Z+DbP8i6ilVlcRMQl3G3uMzOVe/K4Wms26/WpNZrdMLGCdH+
   w==;
X-CSE-ConnectionGUID: ueFd+YOpRs2Ez/qkU3KcmQ==
X-CSE-MsgGUID: I7fpSTtBTsWnBtqvhbN25w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6566100"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6566100"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 15:13:21 -0800
X-CSE-ConnectionGUID: NKVNz2IfTVmKVRVS4Cc06A==
X-CSE-MsgGUID: YfqckFBzTveGb/94oQkQrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17815811"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 15:13:20 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:13:19 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 15:13:19 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.13) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:13:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eZF2uEEvp7bt0hw59jWVMq/G/HDZ0MicKP0g4MYqfLFDKSd+OlBFUDcmkJD9AC/ffILI8dnXGurO6UwtpKdapRnclJ/qYX+fS9PfeEqrEM23s0o6DhyOzmbg9xrhtccKp7TVs2Bjnz5Fl4zDS0qYYO0wEILIf9BmVt6+0CD6sRnQwWK0RBTluv3zD1739C5XsmOuVtTCJ5YzXJPvVqxlXkr1B5bmtjvFVFkZzdNkkeGv6X2FjR88oS4sb1F2wHfqMhhCupw4ve3qazcLl32Dhv9zp1js2MNrwJPygRA870yMZfpQR+PVbgJi7JqaE1Fk5/cba1iMJIqN90AxUrouxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KHJNRKDgkzahS0M/1Ht/XVbspeuwxeyo+F+U2T0D5B4=;
 b=ODfhpy2xcPBkkWx7kM8eHXX19mDWA20fUP5/MWyhZ3gmB92ZxB4huCWCq8qXWzeLSH6FQ4RYqPbccgl0OOzbMxXtupa0+IOjmfHzmj80TcRksjaQ2uOH4gNRsdYDU5+oz+JHvKl9RYSfpCMeN8I79/xgzI61hNkg47bIKEI+1VJJZ6P0B12DL5zwshSFJnRn6pcEwa7sFVl9CAPwNbJzOGdJJqBiBsrP09p2qidVvoZ/j1w0ZIvfUE5YDCi3gAcSesUsIipGRQJgjhD5yJyENb5UHQXBnYOk1cqaw4VZQDZICc157+1axRtXI4POK9WwvH+oWqR7IRdLZhJ9Zz72Kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by MN0PR11MB6278.namprd11.prod.outlook.com (2603:10b6:208:3c2::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 23:13:15 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 23:13:14 +0000
Message-ID: <debe9ea2-a13e-4083-907b-44d274804fc1@intel.com>
Date: Thu, 17 Dec 2026 15:13:13 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v2] igb: report the EEE LPI counters in the
 ethtool statistics
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	<sashiko-reviews@lists.linux.dev>
CC: <intel-wired-lan@lists.osuosl.org>
References: <20261209081232.54935-1-maxime.chevallier@bootlin.com>
 <sashiko-outbox-260497@kernel.org>
 <a7afba88-2c2b-4a83-b8cd-47c1a7ef06de@bootlin.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <a7afba88-2c2b-4a83-b8cd-47c1a7ef06de@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0316.namprd03.prod.outlook.com
 (2603:10b6:303:dd::21) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|MN0PR11MB6278:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b700779-bdbe-48a3-5f3f-08df5c9353b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: wZNKyhYD8W63xSEYbTCogEJgoIfxHexCKsR7VbHtYZLLNSC+Sz6SO7cwI8YXie1C6hOVxQS+XHNtA9ByB3xvkZeaRDKAFFtfC5O96dyYDZw2AsV9rAyHUUP13JwAdfoWbhqI5IHA3Lk0yEmtzRpSomwPmkq2a4QWq0B33wHEn9pjf4Y5/6YFAg9Tli0qbphr7+ufEnEMj+fYz9ShnjWPU0KJPvfEqgRWglj5QXXWHWbqOyUW2ax+4A5WJey2GLB/DZVNw2fgfEuyI547UP1EfZ/6EaGdx+MxhdpzXDqiIuU2Zc/gY6bm8qJGZyGy/a7NeJO4Wmnb2Svwwg6fm4QbgvaP5GHqe03f/dz1oT0C4p7FEhk6RtIyxjvbWUt33vjejCV9Iii2Xb3mk5l/vSlYwzkcmOrP06ys4NAG3YnapRUiafMnA1RPoYgVRaSYJWGMtnHr4WY2OmLEwhb4kPSZqhK0z0lsK7ozA2zt0dK1/n2fs/SGFfkyb838dgWN3Gtp3eqi/KMVVKC5G+BqGSKF334epDLJpM6rsxzwVQjbpZP330wa+AhUVA/NRfjFACVeHbe7o/p0+px1Mx9Mlw2iWNYN6ZU6Fo4f3egZtnIU9ZvAGW1sfIvzvlqFvX89CA9L8cgRMv/sLjXcz2KKbo3dpry7AsWXWtLv9MpHNAEDUw0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZW50VXFoYkxXUSthS3N1d1VUVGMwZEpzTGRSZ05HZTliV3lkZHJDeGtWK2Z0?=
 =?utf-8?B?YStKdnU5cjQ1aVdTQWJXdklEY2VMSXZ2eS9ZQTNieEg0b0VXMFpvRG9uQVFQ?=
 =?utf-8?B?ckpZNnAvMElOSlg1VXFEaGx1WE5rZ1FUM3RRTVVHNzJkRDlibXlyNTNPbUpB?=
 =?utf-8?B?UEpPK05qK0lDUFVnOS9KcTMxQTFqdG9HNFYvb256T01YenoxSXk2YzE5dTdF?=
 =?utf-8?B?NndPb2poSEJFYnZrZEpKSDFGRlh0dzg0WEE4YzliUURTUk9WSG9NQXVWME9y?=
 =?utf-8?B?NC9wRmZ6YnF5aU90aFZEaUJ2YW8vVnRndWhWRk90cktGMVZMM1o5eXh2N2ZP?=
 =?utf-8?B?MExMZlRCZGhFOUt2UDRSWTNKczlHTG5MT1hLbmp0OTQwY05jSnFKY3c4cWlm?=
 =?utf-8?B?VUluOHlFWHVMYytqenB6UWYzTmN4R2VqR2E4amZndVV1QU9SSTN0R3YxbHE5?=
 =?utf-8?B?SnVlTjhicVJSTExYeS84YkdNR3ZSZ1pnUXFxVXV6dFBMalFKQUxhWWUvTzhK?=
 =?utf-8?B?Wk1vYkNBanZGRFpKRzhxaFJQc2pOWHdUSlpiOWFKTVF0bENHZ0lpY29HMmR4?=
 =?utf-8?B?RUlvODNLbEZ0SERqdS9mSGx3LzFvK1paU3pYZFR0cFdSSDJ6MzluOHlvdXF6?=
 =?utf-8?B?eHcvdUtNNS9RbkdlWFZpSjc1YXhETW8xTWVCY3l6MVNhTW8wRHlzRmtnQld6?=
 =?utf-8?B?Mk96c2YwVDVkNUx0cGh1S05meWhtS0g5L2Z3SVpEUDRQUGFUWTJZWDBDcWIx?=
 =?utf-8?B?dmNIOUYyTFpTelVuYnNuZDM4bUd2MWNnWGQrRlNueHlpMjZBU2ViT085R2ti?=
 =?utf-8?B?a2lDUUFLSGJIeTV2V1BDc0hnOUIyR3NtN0I5eWgrWUJOTmpicVBCNitpcFJm?=
 =?utf-8?B?czdFc2tBN0dDWmpiVlo1V1FjckJ2MjZDVTB1NVFRREVVbGc3d2drZm1XWnVD?=
 =?utf-8?B?WjY1ZEdLKzdHTFBwVDZZcUJNVGpQYk1KSWhVbHk3dGU3dUo3alhmaGhQVFd3?=
 =?utf-8?B?TU4yM2lrNnpmZlBxM0RpL2VnN01sNG8rMXJJL05VdlNtL0pZZjlLanJZNGt4?=
 =?utf-8?B?ZHU1SDJ4SCtqak4vMW5pMFg2b0ZXSnhVQ1YvWGsxcThma1M0ZGdYZW55VEdz?=
 =?utf-8?B?WlNGL1VmcjhnUFJOOGJuRVQ3dE5hZUpuWHhGNGNPZGN2ZlpGc0FzS1gwNVg3?=
 =?utf-8?B?dWZzdHRORkpPOTl2TGc2eDBtZExOQk03dW1wM2hsTzRDOW9sRTJOak1VcFJy?=
 =?utf-8?B?d29FVzFWTFhMTWpqaklxdjlSSkNzbWtlWGhLWDF0c3lMdEZFZHRtU0dOSk5O?=
 =?utf-8?B?T0JrSkVyTG1iZjFyTXBVUVB6SnRFTUwwcHFndy83YjVWYnlSTnVIWmxSZzZh?=
 =?utf-8?B?MnROUGpTSHFveTdyR0RQMnQvc1FyVFEvdDU2QWtWcFM0aDhJY1NwdzFkQm1H?=
 =?utf-8?B?V0l2c1VkN1JCY2dqVG1zUkdXV2Ywd3QzYzhJbXZ2Z2hyU0J0OUdYRklMVzBG?=
 =?utf-8?B?ZFZMTFZWMzRZK0RjZ09uL1BjRVpaS2h3Q2xRYkZ1YnJXMkJ2T1AzOTJmc0xw?=
 =?utf-8?B?UHIrQVRFVkY3NzBHM3JFZUxtM3V4OXVWWldHYWlzRjVmK0dadFl2anpyazl5?=
 =?utf-8?B?R3Q3UG94VlQwREJMWURZZzN6UlBLZWxrVVBhd2w0OURFNUlEb29MS1NhbDB1?=
 =?utf-8?B?aldzS3ByKzIwbG1tTkZQOFhKNWZMY2cvR0U2Tmp2MWtiMG9EYjNRNzNZeXZx?=
 =?utf-8?B?R014dThSbldJZkVxK09lMjNEMzBLOXE3WEJabEticHV0L1FnKzhpN2NuSHZk?=
 =?utf-8?B?QXhqUkhkM29kdmlINkRSNWZ6NFdVMW1IUzJzTVNrUkNZa2JIakVkRk9BdzJx?=
 =?utf-8?B?VDAveGJkQmo5Z2c5eFRscU53eFVqZTl4M2VYbnFxV1lQOE1neXJJcFU5L0V1?=
 =?utf-8?B?ZHRpTEVuT0wwZHZ6bHM2dkxSWmRlZWk4L2ZpTm1xRC9zdFBzeGRzYzVCbndD?=
 =?utf-8?B?UjVnR21SN01LejZ4aHBEV2pBWDN4cTNyYXprMks1R3RHL2RMOGhMOWtWY3Rx?=
 =?utf-8?B?TkJaY3FTZExBaHZrdlZlT0RtV3ZEYW1xRjFhY2NSUzNMUFpsMHVtcisyb1c2?=
 =?utf-8?B?eUwyb1BFNTdMcDI2UnFGNU1BVjRaYmtlSm85K0tDcE1zTTVYenlybzA2UUti?=
 =?utf-8?B?bDRFZityQVV4K1huQlB1Nlpvb0Q5dkV1emp3K3JYdnVVRHZ0a1NQOGxBanhS?=
 =?utf-8?B?eFJISWJPbzlvTXVyaHdldm1PMjlMQUN1YVZIOHBjQnpiV3U5Sm8rQ3JMMjlt?=
 =?utf-8?B?eFU0RmNuK09MUmxoNzhTdzZDemdkWkR2YktRVmRIV0lkWjRmN243bGMwNWpx?=
 =?utf-8?Q?GXrktxv9Gr3TRoNc=3D?=
X-Exchange-RoutingPolicyChecked: om+DJyZ+Eo/vb/n7oIopB1HQK+TmopYdsVfVqZ27W/x7hRkLDNADORu3gQmC/gEvV0HuE/Xpe2Wjtv/FsqTtPKBV1BgESoJeW+p5HZgWzJT51J+4JadDkUu4rP3V3QERzjK8G5TvxsQqRiCvVcuIJHqhEEoIepG6zkNIehsp5nL65UMIgOcV6zBNxCDBuPvBGiNToBQKLVfGLL7CsNe8VOwQXV6leXSBsNCP/KSRZTqYsTzG2/Xd1ESjlmIdkJXRnAh4aN1rkxkwJwxBWP1zY3KLywJaV+6bGcn2BEvXTJR0qxJfczMiZlqL0EpbM3hV1I1hIdaER6e2ueD1MpDMbQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b700779-bdbe-48a3-5f3f-08df5c9353b9
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:13:14.5847
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m3f9S4iUpNRzcup5+H1H+cujHOOX2Lb4uQJAyv2YCPV0raXoW3J1xdI8t/K8Zh1vwoA1uy6GHbqXR1xVkb5oIMD0wy1Xq8pl7AhoATeKPxM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6278
X-OriginatorOrg: intel.com



On 12/10/2026 12:35 AM, Maxime Chevallier wrote:
> 
> 
> On 12/10/26 09:13, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] igb: E1000_TLPIC and E1000_RLPIC not cleared in
>>    igb_clear_hw_cntrs_82575()
>> --
>>
>> commit 505a54dd1e0772009c8583f8d8cdb7a05a636ce8
>> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
>>
>> igb: report the EEE LPI counters in the ethtool statistics
>>
>> This commit adds the clear-on-read EEE Tx and Rx LPI counter registers
>> (E1000_TLPIC and E1000_RLPIC) for i350, i210, and i211 devices,
>> accumulates them in igb_update_stats(), and exposes them via ethtool
>> statistics as tx_lpi_count and rx_lpi_count.
>>
>>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>>> index 140013b96a833..32a5a532d5c2f 100644
>>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>>> @@ -7076,6 +7076,17 @@ void igb_update_stats(struct igb_adapter *adapter)
>>>   		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
>>>   		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
>>>   	}
>>> +
>>> +	switch (hw->mac.type) {
>>> +	case e1000_i350:
>>> +	case e1000_i210:
>>> +	case e1000_i211:
>>> +		adapter->stats.tlpic += rd32(E1000_TLPIC);
>>> +		adapter->stats.rlpic += rd32(E1000_RLPIC);
>>> +		break;
>>> +	default:
>>> +		break;
>>> +	}
>>>   }
>>
>> [Severity: Medium]
>> Should E1000_TLPIC and E1000_RLPIC also be cleared in
>> igb_clear_hw_cntrs_82575() for e1000_i350, e1000_i210, and e1000_i211?
>>
>> Because MAC software reset does not zero statistics registers,
>> igb_init_hw_82575() calls igb_clear_hw_cntrs_82575() on probe, resume,
>> and reset to flush all clear-on-read counters, including the
>> device-specific registers through E1000_LENERRS and E1000_SCVPC.
>>
>> Without clearing E1000_TLPIC and E1000_RLPIC there, stale LPI counts
>> latched before probe (for example across a module reload or kexec) are
>> folded into adapter->stats.tlpic and adapter->stats.rlpic on the first
>> igb_update_stats() call, giving inaccurate ethtool LPI statistics.
>>
>> Since igb_down() calls igb_update_stats() before igb_reset(), flushing
>> both registers in igb_clear_hw_cntrs_82575() under the same MAC type
>> check avoids losing active-link counts and matches
>> igc_clear_hw_cntrs_base().
> 
> Yes this is on purpose. Other i350-specific counters aren't cleared,
> if more needs clearing we should likely address that separately no ?
> 
> for these LPI counters, that would mean adding MAC type checks to know
> which counters to clear or not...
> 
> I'll let the maintainers be the judge on that :)

FWIW, I agree that a broader effort to normalize counter clearing should 
be handled separately.

Thanks,
Tony

> Maxime

