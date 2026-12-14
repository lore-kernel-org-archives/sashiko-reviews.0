Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797227510;
	b=HD5atsqnDYMNt1tOEEKtyz1a9crWw6mFzPkVkv1ChiWJjFPtzz9LxTkSM+3oKWJrtv7k
	 Un69MFRd6G296cqO57B20JeFxopsOw90gDH22YVPWEPG7a5wwT2iK0S3tUthKwdHQ9WUS
	 oLR3ijntBZzJx0tz3AXZNOPKmTiVP8eO1+e9FS/zca8a7M7VPyxqVDuszwdbE9b/LjF6s
	 OlrDJU2DfOfzNq4nZBiEKy/GBwN48CCoFlZ9DLfgUsJl8K4oppBRb5C8NSVJN3/56Yhr1
	 mS48M+5F4ac6M5X+SYPVpIforduMK0P8UEPBUEZEBHszfZwI4cBbyfwBYwLUjh7OvYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227510;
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
	bh=H8Pr0WccbtoFjj7EKogxpNqm32CjoQtNveEIE/S72VE=;
	b=CX76Hrhx6HrhiwOlFqs/Eq1A9Q9WyvgTO+6dMrwvMfc9ACcPa7igOKo9cgwNMNWyiDcc
	 H1hrxrcQ9/EsLXl8+Mvh65ZUudFWjJAodBMulmsyk9UuHkUmJ+uZ5tuJ9wK0TwpKiLIJ0
	 lv6AmQoG2v0msc5xhxCiJUPtGu7dHxFMlqz5Jz+3YOx4FPlGOvllI5oRr+52j8AkWt6j+
	 jEWDOIu1Zj8z2Klg1UqjlE4sE49cLLzCXBD5llm/43WfyAkIZQ+Mk0vQUKI5xJy90adOH
	 4qHWyagDvfaqaMls7yPVhvj/PkqWdgqVTPV6/4l0JKDqA8ggIrbGcs3ZYHY1RdF/A3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XtCo16Tn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98639606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 05:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98639606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XtCo16Tn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797227510; x=1828763510;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=H8Pr0WccbtoFjj7EKogxpNqm32CjoQtNveEIE/S72VE=;
  b=XtCo16Tn5pPbeaozK77HPjOsUgqlQb2wgW//5dtjuJpCC5ITfZtFyq6g
   Pxo/A2iQfSiur+6ZoUOCZlJ9bsWN2ITT7EmgZsUNQHkjhJedHVlbI3Zxh
   A20kHAXPaUjP24D3g1N1oYXvD42qa8sj2gLRGm8y/DzP9utbiYnZFmbZx
   jWtdM9N4nHXN528d0mlAIniyMdiUOcrMgmCDGxiu4Fzum/uBm6OCj+Qyy
   TdHCXG7uOmXXbCiIH9KTi48mNS0UxWgmdwCafx2vUKMxy4YpNGeYi+4dR
   ENGp0ABVt9/XZbY6cH/Iq0cz7+7sR5iLqb0+JWyyI9mxpqJtBTHQ3IkVE
   w==;
X-CSE-ConnectionGUID: LOuWlnHWQE6WZF6JPUPkZw==
X-CSE-MsgGUID: TvCR1EueQUSUq7Wwn0IQGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6236237"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6236237"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 21:51:49 -0800
X-CSE-ConnectionGUID: qKFfH7yjSZ6ZlRwwqPxmsA==
X-CSE-MsgGUID: NTUY1ShMS3mcvbENMIFtkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16549275"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 21:51:50 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 21:51:48 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 21:51:48 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.58) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 21:51:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rwQ53fb9PDKsB5Wly1sM2NZM/XRtoMShOs9V/2peQcJBHgajBCntJ3mJtbqUKeEvESStBRWfa+6hwTXwQ5JMNHbuIOXkYg30beQeuTBISwol7zFpxJ4OlYYno4P+gTI7AlOWbdOGUN4ZHms2Id7zpyHPOYNC620Kke5wt4b1foGGol4MgK46uQcdWu4cjpKhd3hyoi78SeKcq1IpInNl4kyXypkJWU22QuSZwDvkKtlv+T6DgcMJF8AEWNlpsuX6ZeZ1to2NX29YRX7ZSJ2K7iOKDMzDvzjecq7veoDbTrzgBALHc8UOc+xPqKAOoF+SMM7/PmeMxu8jiOnKEh4Hwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H8Pr0WccbtoFjj7EKogxpNqm32CjoQtNveEIE/S72VE=;
 b=rKRO3VN72kdPp/x2OO8H4/9qpsHVxZ4zXLt3ytBSp2SbTVWm3TAY6Hx+41XOQXr/Mnpkd5G8oVKAjuIib99WdVQD2doOxmI4RFiio+zEikVwzqI/bYHMG+7y0l2JE53hzGMKpr2A5dqCgElxycNpvdODV4VrPz1E6IsI90HZFg7ZGga/hgp5AlQwtRNWnooRp0QuMPzK47G/fcP2gEbPpzP4Ve9R6q/FWihcyXn8rFSW58fPBhOIQjZgV4zsxpqGiyhlJ6GAa/tnVnfUJL5pO96eBjw2dUmcLshlzAXhfhzykd1Z0kqTBTvnacIoCAaUbVyQawNu8Aro+Ji0AeVyVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28) by FT1PR11MB376285.namprd11.prod.outlook.com
 (2603:10b6:170:3d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 05:51:41 +0000
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9]) by PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9%8]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 05:51:40 +0000
Message-ID: <02dbcccf-1635-4864-a9c7-ba521568dd7f@intel.com>
Date: Mon, 14 Dec 2026 11:21:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/6] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-11-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-261062@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-261062@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0243.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ae::17) To PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28)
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
X-MS-TrafficTypeDiagnostic: PH3PPF67C992ECC:EE_|FT1PR11MB376285:EE_
X-MS-Office365-Filtering-Correlation-Id: 62f56263-56e8-49ff-0476-08df59a65350
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|4143699003|11063799006|56012099006|18002099003|22082099003|6133799003|10067099003|261022075727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: ZFYNvrp1dLZ2o3ordwm8yVlkJtWTjNpaNyTvipIMF7SpC673DXdoT4Hf7xxd49rYLqdq2n652P3YFE+pAcjRHbPHq8WRAWpb2VBOXbH+SG4vV7ZCsP9h3CA88dSR7yKhu89t1mgpXsHxi5n+POECUv4qfeFd+Q5Ioo74iU8yGiXK6Ff4qMGfnPe7s5gyLt+qiqv2my/9fys098sKhRbpz76DstplWmEJvAuGV/feUlO8PWIVPWx1boXRhNdKmrisiRkhdhkKteJRcxwewfFWkzZbvYMbpNLxwLt6MvkzWqqP7zpDHzmroue9jlsFTLWboF8GEkVRidfpKyX4xVkT4q78li1lwH/C5dW7yCDXot3zlc+UgwgJ5uvbCWHGPkAE97rVCvKXyOuocxtLcONkBDehSFZcWx/J+YwgJJQiI5AlIKNTjUmmsYoyf6tbZZ6wOsr9dndEkZupPaCsBKXoktu6UjZGe2jpXyv3w0lLb4K/qjKUC1JWj3tspppT4B4uEPuxKY00YJSo3Fvz3VM4E34Jm3JFN2CY4jOj0QhsPvEsvPXCDd5bm11b1G/lqTcyHgFKME7/bKIgoIdE9lb3jCc09AYL5L2x18Mil0/9yqFLLoZpZqS1bkz8bQG68guGvKFuKpB6MRS7iqoMpi/yY3yfWFQ5pKqd7NdoZA/sIZE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF67C992ECC.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003)(6133799003)(10067099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YnJsT0o3eG1rdG9ZTGhlRk1pbjY3TnA4bVdra0VIY1BLbFJQcEt6T0pKb0l4?=
 =?utf-8?B?T3U5WGkybnRLd2hvcWo5eFZQZ2Y4VmxhejloUHRMSUNPVTZIMlZZSlc3Y2hY?=
 =?utf-8?B?R2RRc1ZoZ040M1ZmWWVSckwwUjBWeE5mUTNLRkxtZnYxZXNzVTFWZjlHNDBt?=
 =?utf-8?B?LzVqNmJXbTV6UndJU3QrZE4vbzlhSGU3aXBRSjV0YXlTemFoMTZnQWF1Q0p0?=
 =?utf-8?B?YXNKQzZSTnVxdGFJWm5CUE5TYTlzUlFqcE5QOTBSb1NWd1hianFaUXhuOU9q?=
 =?utf-8?B?YzJjUHc4MTBpaU1nWXF4UUVyRTdXWU5FSW8zbW5WMWJOMzFOZEZIR3g4cFNv?=
 =?utf-8?B?bTl5NE11UDBMUFFoL0UzNHViSXhWU1lxbmZ0Ujd5blNjVkt4SFBUUjgzSVpS?=
 =?utf-8?B?RWR2N1gyTXJpWkEzVFNGbFBJODIwbWpmMXhwT0JQeUllK2hMS2pXSHBMOXFX?=
 =?utf-8?B?ZDJTTkFJZ1F3TEF5blRBUysxQ25ZSlhTVVUyOFMvMis5Vk1CeURSdEFqT2dG?=
 =?utf-8?B?OHEzWW1ETklCYWRCbnNMQzRuVXEwdENaeWJqT2pwcjVRV1lQWmtXVHRQQ1ZM?=
 =?utf-8?B?b0tJSXdZYmJ3OWRDYnJCUVB0eDVrLy9kU2x2ZjkzK3ZFcWkvUlMzbU1GdW5a?=
 =?utf-8?B?V1hQSDFsbFhneVdFZC8rRVlhSHJTVHQwaTMvd2lJOGV0aVpqQ3N0ck5xdjlL?=
 =?utf-8?B?dU5IYkFMa05PQmlPSzlGcVlNZjhTZGtka3NTanlaY2tLSXFNclhQVDZvQTZW?=
 =?utf-8?B?czRaY2xUTTY4S0czVlc5azZjNHJVVVBIczVPaWhyc1NLWittZXMyTmNvTWpO?=
 =?utf-8?B?QjkvUGc4ZjhCQ2wxOU40c1ZSclN3OS9QVjQzWXlQUEpsTGluaFZ0VW9xR2Zj?=
 =?utf-8?B?VGdDeTg1MEhlbnVEV2ZadHowVmkyOVU5Z2pUVE5sOXNSMSt3WkJ0OWFwb3l0?=
 =?utf-8?B?UWwyYkJ4VGk0eWlOZXhEcks1eXVjUDJiTkNMRllJOEo3TXpEQTl2bXJBeVBj?=
 =?utf-8?B?b0YyS1hBc3FNMjFaTjdPem5ld0gvQ2hBbUx2cDY1Y2FaUTRJMnBaMnRZenF1?=
 =?utf-8?B?a0VONmE4N3NCNFFlVEJMVVJ5Y1I0NHN4ZzRhQU1TTTBMZ0lIRThSaTFCdlJ0?=
 =?utf-8?B?eFhCckpyYSt3ZHljb1IzWWUyVXUreVd0aWVzMWtYR29sN210amR1dk1Dc3o0?=
 =?utf-8?B?VWZSYVFYTjEybWIwWGE2WlF3V29jTHdsMm55YzFHa0hNVXdyOTFKKzdxTGx3?=
 =?utf-8?B?ak5YQlpQWDVKZHZlQkZCR21pZElsOVFYdCt1b0g3dnlkOEd3b252d3BreW1N?=
 =?utf-8?B?NmkraTRsWDZJRkxZZmFlUmF1eUsyQnRoWXBRWmNreCtIRXRqYmdBUFhNSTlK?=
 =?utf-8?B?aFlvYW1NMmdaRzV0VkFKMVNrSUhnbXJTRng5WFN4akNxQUlINkMwRGVoM09a?=
 =?utf-8?B?NDBmc1Y5MTVTcTMvcHhGb0t1dFovcVBjSUlLdmRVZWJpdkFOdXZaNW5UV3Zj?=
 =?utf-8?B?WFhmN3BUdDlrWmxyMHBIVkE0cE5Fc2xLRUxIODlRdXI2Wnd0YWZYT2tTclRr?=
 =?utf-8?B?d3pZUTRUOEozZTFLR2FCZmkxY1VCcDRXZmpIVVBvOEV1Q1RiZTgrYU9odHBS?=
 =?utf-8?B?dU01RVlJVlRZVERZVmREWUxiTEhLcnhRcUFYVWQwc2lJR1BzdGFNdlVYR29k?=
 =?utf-8?B?dGRuWDIrWE9PRnhPbHN2cnkrMnJ2T3gycjcvRC9Cc09kR3pyL3BOa3VYTmhw?=
 =?utf-8?B?c3Z0U3A4ZGtTWnZ2OGVRVHdDK2lCRmI1SExjdHpTaUpZdnZBNUlIbDU2dVN2?=
 =?utf-8?B?djF2dCsrZnVOeUp5UTdHU0N6dk1JeU1ROU8yYlU1bXRnd2N6NWFtdjcvUkh3?=
 =?utf-8?B?a3NiNDQ3TkoyK3dTeGNXVVVrSDBXMURVN0hpSWJ2bmlPQjdiZFJOSjZjTnd5?=
 =?utf-8?B?dmxIamNWUlp0MEdvRE1PUHduWHhXejR4VEMzWDN2S2hLbjJKWDc0YWZ4Rnpa?=
 =?utf-8?B?VGI2V3NTVVNRODRIZDR4NlRqd0RIdG5KeDl3c2NZSW95TWRhL0daVE1EdWlR?=
 =?utf-8?B?dGdLbXBQUmNxOFNWV2N3RWZOZnFiOUFUUi9IcFdNR0ZKbWJmZEx4dnZZNVRW?=
 =?utf-8?B?ZTV3cVJjaytTeXhGTE9qSUZBWGQ3TldPWTJ4TkNIbG44ZEM0cUZBNHNySzFV?=
 =?utf-8?B?eDhGNGphbm9iRU5mb1AwOGo0TzdPTVg1VWFBN0JlVUVsUGVXUTBnejlwb1Yy?=
 =?utf-8?B?bzRKQ21wMFdKOXdsMTFTbU1ELzFWYjVib0dyclBoaTRON3IzaVF5UUVIUUla?=
 =?utf-8?B?SG54dWtsUk4yMGRCMU9GdTlUR1R4a3NzQzJEVXhNc0Q2Z2lyUUQ0eVJJc2wx?=
 =?utf-8?Q?84gPjf7hrQVDRFhQ=3D?=
X-Exchange-RoutingPolicyChecked: cVGsEPuAoFC7aMpDyN8ouS6ijqEsHaKeeZuOfcz0omJt9m70jXY1oOpJvw3RJYQRF3CrmupZsDaIU6THq/j4k06DAkSJxsGd2z80Jr1W4MGa0yCdlXF0Ue5Lgu0iMzEvAqQ5edjhy96fFx2MF7PShg4nEFl5Jd+53zud7tlGTzsSgOOjcC0kOMabc+3dIdS8Fv364sI9Z58t+NLv4in36jxgrnEmYn50zmqdqA47rDLKTiEteKg2//UtDD0+/5W9NMCCbrOACcntCZJ5kzD3KmGFtV7B5JGdqs9wmcTsFFGo7MJyUh+PJ7/+DoxK7G/8HsCiZN0bAZwjkJ3Pg5p8Dg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 62f56263-56e8-49ff-0476-08df59a65350
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF67C992ECC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 05:51:40.8759
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q0882zjauCOKRzqHjm3kzbIITrqmldDvcYJU4lfa5dbmrl0WMFkqJh8SNc9O4JSwsvNQmOJHSUwjsJNsIFCutcReD8ZNkwvY6eY4YqV2WSA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB376285
X-OriginatorOrg: intel.com



On 10-12-2026 18:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe: repeated TDR rearms in job_held_off_by_preemption()
>   flood ordered_wq
> --
>
> commit 35e210f9a77fae648af184ca8eb70574a03d2109
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
> drm/xe: Let the TDR wait out the preempt timeout before escalating
>
> This commit adds a preemption hold-off check to check_timeout() so the
> TDR rearms instead of escalating while an unstarted or timestamp-stuck
> job has waited less than the engine class preempt timeout.
>
>> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>> index 2eb2e9ca34641..8ebd2485e1686 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> [ ... ]
>
>> @@ -1472,6 +1473,35 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
>>  
>>  #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
>>  
>> +/* GuC may keep a context off the engine for up to the preempt timeout of another */
>> +static bool job_held_off_by_preemption(struct xe_exec_queue *q,
>> +				       struct xe_sched_job *job, u32 timeout_ms)
>> +{
>> +	u32 preempt_timeout_us = READ_ONCE(q->hwe->eclass->sched_props.preempt_timeout_us);
>> +	ktime_t now = ktime_get();
>> +
>> +	/* A zero job timeout would rearm the TDR back to back */
>> +	if (!timeout_ms)
>> +		return false;
>> +
>> +	/* GuC may serialize RCS and CCS, so either class can hold off the other */
>> +	if (q->class == XE_ENGINE_CLASS_RENDER ||
>> +	    q->class == XE_ENGINE_CLASS_COMPUTE) {
>> +		struct xe_hw_engine_class_intf *eclass = q->gt->eclass;
>> +
>> +		preempt_timeout_us =
>> +			max3(preempt_timeout_us,
>> +			     READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_us),
>> +			     READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout_us));
>> +	}
>> +
>> +	/* The job had already waited timeout_ms when its TDR first fired */
>> +	if (!job->held_off_since)
>> +		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
>> +
>> +	return ktime_us_delta(now, job->held_off_since) <= preempt_timeout_us;
>> +}
> [Severity: Medium]
> Can small non-zero job_timeout_ms values flood gt->ordered_wq with repeated
> TDR rearms here?
>
> job_held_off_by_preemption() only skips hold-off when timeout_ms is zero,
> while job_timeout_store() allows values down to 1 ms with preempt_timeout_us
> up to 10 s.  Returning false rearms sched->work_tdr at the fixed
> sched->timeout interval on the single-threaded gt->ordered_wq.
>
> Each firing in guc_exec_queue_timedout_job() stops the scheduler (or
> multi-queue group), takes XE_FORCEWAKE_ALL, and runs
> xe_engine_snapshot_capture_for_queue() before check_timeout() rearms.  Small
> job_timeout_ms values can thus flood gt->ordered_wq and starve GT resets.


Rearms only happen while the preempt timeout exceeds job_timeout_ms, so
with the defaults this is at most one extra TDR. A tiny job_timeout_ms
is a root-only misconfiguration. Would like to leave as it is.

>
> For large job_timeout_ms values (such as a 5000 ms RCS timeout against a
> 7500 ms CCS preempt timeout), rearming by a full job_timeout_ms also delays
> hang escalation by up to an extra job_timeout_ms.  Rearming the TDR for the
> remaining hold-off time instead of repeating at sched->timeout avoids both.


The DRM scheduler rearms with sched->timeout after timedout_job()
returns, so the driver can't pick a shorter delay (see the existing XXX
in the rearm path). Overshooting by up to one job timeout only delays
escalation of a real hang; supporting a per-rearm timeout in the
scheduler is better done as a separate series.


>

