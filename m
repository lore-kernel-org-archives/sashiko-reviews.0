Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671478;
	b=MvW+vCuIJDqm+6s91gAvNosYA2gb3mkssFcvMspA0Rcc+N0D7Kge78pxyYVIJBu/669y
	 pOAzt5eplPDsZi9t3gkBrmleMnt9mY+5DzvajGRrFe+FQNQQLCpbe8oj+mUfTbzFKfOgL
	 SzkUmgFSMazuFvvGI9gtyYcwvQrHcs5AE7r5cqpEi/LQrwzyDKSQvC0J4TDETgJHNNf+k
	 6bKT2Rn+W91SwRkpjqyuyt4B6m0VR12ZJ/1XJAOO2IOoV6Slm30VjOaHBz4zaoFbkqEY7
	 sBVnASacmBsGU2bkA808Z7ST7EVUzZkeAYokGqC13IayOa6UsR8AZ0NOdUcU9VvWsbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:Content-Type:Organization:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=E5R4wd46BIjhkFvt6LvJI16gMSnDBgi9JiKPdbffbEM=;
	b=oE9p27k9583qwJb7wzbJPbTDWbpLze75a8L5BSDekH173xQLfHS/JdRAzNXKlCB920VL
	 D4APbZRi1jkteTlabNs76ORELNKAXwhQf8g/HyN6MsJujFp7s0zo06j1xBnm0b4rQSYyz
	 Q9jaegdG2D1+XGO8pLiw7+YvXv4JjqDv6QSm/P15hQw+8nU4779XIGafPEgJHBcQ4mYft
	 Be6oKGitA1f9jyjt4/2xyOE+efE6nwW3aC6Blpv3TGGvYJYhStYPu4JsrrolyGKmmJurI
	 RlDL2YN6GYZ5rPntBmqNRJ6i80gA9w1IVhRnXOk8Ob5A7MMqvJskN7r2lvEoTPbBJlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ath0soMv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF474606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 19:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF474606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ath0soMv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796671478; x=1828207478;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=E5R4wd46BIjhkFvt6LvJI16gMSnDBgi9JiKPdbffbEM=;
  b=Ath0soMv6CA1czkA78W6spFkIZtJzDnwCdt2gg/zalByT75tFm3PUCys
   kQ+up4PXT9Dn+h+yzTkPc/iuEW5EPKEZ9nqkAIOR73fzIhU3IwPm5+5kj
   b06CHrlTjxnei/wdkRcrtm9LTyb19aXfEFusoFzyo4M5rYVI5jRfUE56K
   QtJ5+y6QmT2EW0bHamjwUr4Gs8EPrDyvkJbuYZFiXIVdoi++yKdjzUqVS
   SIl205T4S9pgqsPTDnTqxtJBy80ucWtNbStnvpWdxwTokkvxHU1XrLcG+
   h16pTumg4Dcft6Kitje5nCI1XDdW+FF5MjgvGb3bGn7tghR+wBHoJxcLN
   A==;
X-CSE-ConnectionGUID: 7td4gT5OQomPb9Fqct9GEw==
X-CSE-MsgGUID: Evp/SO7xRXC5wI+iBvnyJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5512613"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5512613"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:24:37 -0800
X-CSE-ConnectionGUID: rp1EdlcCSoaqmudiY0QwFw==
X-CSE-MsgGUID: YLEgYNPrTg+xym+aUIdZJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16425612"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:24:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:36 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.24) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ulVx52H8t/xqj7I5ToaRVn1lDGCOe/NUZYVSeK27U40FXmL0R1M5DrNVJjVvFpw1t0ZGF7vdJWoKEH5TkHy+KEO4mZRiJ0NTLsjmGFI1vwgtDlNy7lJea3RrV3Yt+wmopNj4MYulI75qeSHiapV0I4FIYDX3XduNKxa74yLYiFHhbi2rX2cbw5MxVVptfs5AtbqXcFiRU6Wee+ryVGYhykhW16zkiBSZ3jjf+jGALtQtClF5AA5P9wgV1XcZno2B5NC3l2/CLpYCE8KppUH3p0LcdQ6wDXrVuQAHvGtNsRH6q7alqELWqBYbU7Nws0aAY7uUAh/rMX0MLLR8tfmPPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E5R4wd46BIjhkFvt6LvJI16gMSnDBgi9JiKPdbffbEM=;
 b=HKWaP9aqjqOC4xhm2arz3Q5KYGz2c/+qW6pVUk5wIYFS2zzv7CcW976LX/2DLQIm9i1WWNU29P8tHk9H/qUPJ0D7927LIJBW6GOcvZ5By0MWy5wj6+osO3ILmV9h0Fnjp/Bvc9/yeBVbMoIrmCr4p7KOYjvDsvFUNegfYZYrdgz6MIsfsn3iVmnZflb2S/zD99quRF4prf3nO2sZyvoujgfPN4Ex6T5OHbI9sTu+4bKPN5nkCqQCZwnzc8HYd8+IjB/z0gvenjVEjzXqD2CbcBEfkeZeV72x/72xaDM+U2FJu3kU0KiEqIokQ2dy+UKRTOd/Bk+zd9WzWyIDpcrf3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:32 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:31 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	<sashiko-reviews@lists.linux.dev>
Subject: [PATCH v2 00/13] drm/i915/ddi_mgr: Add support for dynamic DDI allocation
Date: Mon,  7 Dec 2026 21:24:02 +0200
Message-ID: <20261207192418.1584765-1-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: GV3PEPF0001DBC7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6b3) To IA3PR11MB9273.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 099d8952-f9b9-4df1-fad9-08df5497b802
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261009221227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: iN65sXynXjDlB4ZLvb83LLKhvYAfZgqC9KgCZSvb71qcCzSk5rl3Qix9ajqfhoEfZsdMNo8aY3d7JRo02JNzocr2MA+DCokxpVYtROq23JRyMM5twyJtGYsoj2VFiiMYuk985Zn8J1aP/PgqiDKmzaPhpOX7hSHP77qf/NOEOg8fsGdye4OzPsulmgtADf3Iqi2RBgRfffd/NbwGUEIL5O3K/fvzXLJNIv/EEanPiwkQPsA93V4aN8imZTY8zGk8XZrOMQ4TP5PVxzOmhFShY3kVIp5LE4ZBrShAxAErXrlP4QxsN6RSJPWPWQQV2p4Xu3WitEfK1ACiSdJwR9Js1MVR6CfLVZF/eUg6JrfstfxigqpyZ1PTtQOkdtUU+xRHNXAAzDSiy2Rn3VWEdQfzCLcoSa9CvQGJ6L1qmSp8yAZ+SKv45dy1gACjkscSOpu0it2pb1pO8NZY+b8CgPDobOT0fvrpLI+LYBSKFZ5M74XKFgvy4JRks/AyUIYEkxwuqB8lBg3zRzq5RTARNZIzuAmUBIq29qz9FZQ8jiHlED5dN27qHQRdHuC2Nk7Fevm7hdJ3r8bT8pxTmUErE5encfT8y1uPR7hRemgOt0AJ/hd3eXprg/shobhvL1heitrx
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261009221227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NzBINzhja0Y3VndIRDBPNVovUlBnNm5lQnQ1Z3BZU24yTzBoNGtnNlJEbk1R?=
 =?utf-8?B?Y2FHOEIxQmlVcXVNd0N4V3A0REZ4N2pEZ08wQXlEamJNRTB1Um8vd0JLYzVm?=
 =?utf-8?B?TlNvS2N6UFEzckJja1pMcHhTZGJ4bzBBbXFVb3ZtRmtSaTQ5WEUwWHVlVGQ2?=
 =?utf-8?B?YlRaN3Y1U0MvZ2VQRVk5TkRVTTNJbkNobjZrRWZkMHlZanpzY2JXd1cwRDQ5?=
 =?utf-8?B?UzBxZmgvYnByWmZGRVZGb0NOKzdpeVlzNGtMckxhV3gzWll0VU1VdURQUDRV?=
 =?utf-8?B?eGFjVnprazIrTHFjZFpsTHRhRWhXNHFXb2t3VENSZjZQNHR5Y3AzYnZoMTZN?=
 =?utf-8?B?NVdBRlVCTWcrazRvcG1iSTZMS2lwc3hZWG03TGd1TXYrUTFzYkJUK2NRT3BT?=
 =?utf-8?B?NVMxTE90NVZ0bk55NUlrb3o0bm5BRjhtQVRicmxMQi82QTVBd3d6K2NKUGRz?=
 =?utf-8?B?YWZWRlEvUlIzS2JxZG8rT0EraGhOUHhzUkN5QkowTkZuamZrTUJESGYvMDNk?=
 =?utf-8?B?blo3R0xuQzNoWXk3eExBSGtnbGxaY0lNQi9IeDN4V3BHT29rY3RhMW5LTUdU?=
 =?utf-8?B?UlU3MDFMOUJMVUpSczd3QnVXOFdhMDkvbExEWW5MazBQWDhjRnY5aWFnZkx3?=
 =?utf-8?B?dVdWcElGM2lLUndsTXpkcFlMVnB3ZFRrTFIwTldmalVQVldRY1hhS3I3T21p?=
 =?utf-8?B?aUNtTmVDM3dhK05zRmZwRFhiLzA5bzhEQnBSSW5UTDBmWG15em1lVzRTaGdK?=
 =?utf-8?B?ajZ2VkJBQ1pQUXlvSFF4aVhsT2J3a0R5Z0NFaURpbk4xTWtHSmZHMHFFc0Ro?=
 =?utf-8?B?UHhRVGhWNWU1YWl2a3drMzNSSVR4OTlNZFUybG5ZNGlkdXBBSlRLMDd3Njdx?=
 =?utf-8?B?WW5peWdhWk12QU5KTE5Pd1kycXRqOGFneStnTWpUVGYrMytxYVZRb3VQZjhn?=
 =?utf-8?B?TlJsR3dMUHdiNC9qV2pVRUZjbjkrYTU3YVNqQjVkU3J3djFuWXBmdWU5OTBt?=
 =?utf-8?B?T3ZSbzN3SmRtbjlGVjF2MXhXeklxeUhXNEs2TzdiUDNoMzl1ZzNrRWJyb1FK?=
 =?utf-8?B?VC81YmduUGwyZTNvTEx0cG9YMWd5TTJ4dEtKQmlYZUY0ZmNuaTBmMEUrdXJS?=
 =?utf-8?B?L2tsdWdGVG1aR0ExM0lPS3BmQVFadUhOL0dWMisxSlkrYjB3dXZCQllzcUc5?=
 =?utf-8?B?SjBoMk5FZG9INnhpRnNBRklOYXNUQ2YyS2lOVUQwa3N2WlpqRmVTeUVmSWhD?=
 =?utf-8?B?SlFJUUdnNzlrM3JCSWRYcE5SMXBMSVZKdHU2TENYZk0zdnM2b1M3U2U0RXhv?=
 =?utf-8?B?WHc5ZE9XVkYyL1o5THlxazVvekNzUitTSEZYM0k5cnhwS0hGNWsrNDNjN2R3?=
 =?utf-8?B?bmRWV0dTZGlYQjFFQU13SC8vTzRxUUE0a1FlTXVuS254U2MyWmo4Y2orV2Y4?=
 =?utf-8?B?YmFKZGNDeEFEZ2FpNTQrTGx1SmlGQnRtcTVDSWZGQytETTRFOHk2dEdDVS9n?=
 =?utf-8?B?dUZkVnBsYzVud2RCRTRlK3dSd2VQV3lvY2ordEY5NkVWTFMzaXNLQnEyeDJB?=
 =?utf-8?B?NEtmK3FjZDVza1FJa21lUXVXdlJDSnk2bksxN2hWdElsMEtTTVNTRWlOWUEz?=
 =?utf-8?B?SGd4QlhQWml6TGVjaHhpSE9jbUx4MTZOWU9seXJLVFcvaGpNOGp3VjA1bmtU?=
 =?utf-8?B?UkxnaWRWNW5xNWFiMmJpK0IyTDJtQ2orWkZBWUlyRG0vaWVNcmZuU005Q213?=
 =?utf-8?B?Q1lHS0s4UDJnS0t2cXB0eGtVczIzUFZtZGx5aExlM3FSYkprSFN4ZTB2UE52?=
 =?utf-8?B?VU02UlBCNkUvSzVpa3ZnK1hpdW83Q053eHJoKzB6UmFYd3pRS3ZMcms1UkFF?=
 =?utf-8?B?SEtBeHF2aXJJSlpSVWk0SmZxNjJnVTRVeDRpL1JDcG9rS0d6aE1KWThPc1I5?=
 =?utf-8?B?MlNHTEJsN3loSzliUXQ1MW9OQmoxTTc4VkJWaUVpZDd6TFhFdXRiR0hVTUJk?=
 =?utf-8?B?YUVLWnczUDcxNDlCR0UwWk9rSk5EdnozcEp0U1c3U1N3OW5LSmU2MDJvRTVT?=
 =?utf-8?B?cFNiZFhTUFVvVUN3bHFrdWdKbHliM3dvSGlxdHJoNVFjVE9jaEVzcCtaWTZN?=
 =?utf-8?B?eTlzdmJkVisyU2xqcEZrUXNnenUxdkJLNE4zM3lIYmtHbVp1citGVCt4QlVj?=
 =?utf-8?B?cU1UWFJQR2lTWkRseTU2ZnF5SmdYdWp5aGY0OVg0c3JFWmpvQVhNTExLempH?=
 =?utf-8?B?ZlYzRHorcXdqUlJ0ZGlrSDNHTVFERWJkTmRNQUFGb1NDQ3VQK2F3d1dEaVVr?=
 =?utf-8?B?YWRQa2VGUVJja0c2Qk1zUXBHQXIzOElIa3F3aGQwS2ptYzV6WEdsUT09?=
X-Exchange-RoutingPolicyChecked: LoE85nRf12aXdb69RlwSHPin+mLNdSEPntXTwUakeZwKG7GSuLelvvvEqiHgR/XSPTXkfkw8hjPAAUDIzlSUEXoQRupp444/6ahXT3X8+v3pgHAZP6ldNxl9AO9xxc7CHFr2gvIzmXIbi1kzqHWG7BS4mU6I/ZWpJSPiYl9n8Pnau5dUs9sOwlAoMTsGaT504hSXlOwXqp/DBBlc/NA6CiDZNtyE52+05wvImRp9ABd/WHJypJZfviuuPZ6ntstokzINCuzLuFzfVCn6hAtDxf/THnmjMAGCf36vQ1rKZuHtHOZdz8v3TKLWTTvWacdcjAgzdgdhhf1TWALUpS6Dsg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 099d8952-f9b9-4df1-fad9-08df5497b802
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:31.6928
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JjhrWkfa07445aos8j6nHEQAcWkBIUHLNv6qLaj39Gmba+eRXMLVBAqLw2qRhrRQqsASZrhRDJ0+gXlwHmH9FA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
X-OriginatorOrg: intel.com

This is v2 of [1], with the following changes:

- Replace the per-encoder GMBUS adapters with a DDC proxy for each pool
  HDMI connector. The proxy selects the existing GMBUS adapter for the
  assigned PHY's DDC pin. (Ville, patches 7, 8, 12).
- Add a DOC: overview of DDI allocation (Jani, patch 6).
- Document why the DDI resume code needs to be kept in non-display code
  for now. (Jani, patches 11, 12).
- Use a shared alt-mode VBT entry, when available, for pool DDIs serving
  DP Alt Mode or Thunderbolt sinks (Sashiko, patch 9).
- Refresh only DP source rates on resume. Keep the cached common link
  caps for modeset restore and rebuild them at detect, once the Type-C
  lane count is current (Sashiko, patch 12).
- Keep DDC available through shutdown so the driver can re-enable the
  TMDS output on Type 2 DP++ adapters for reboot (Sashiko, patch 12).

[1] https://lore.kernel.org/intel-gfx/20261126100755.1252635-1-imre.deak@intel.com

Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Cc: sashiko-reviews@lists.linux.dev

Imre Deak (13):
  drm/i915/dp: Allow rebuilding the source rate list
  drm/i915/hotplug: Set detector enable bits without a clear mask
  drm/i915/nvl+: Add support for remapping logical HPD pins to HW pins
  drm/xe/display: Distinguish failed system suspend recovery
  drm/i915/gmbus: Extract a helper for Type-C DDC pin mapping
  drm/i915/ddi_mgr: Add support for dynamic DDI allocation
  drm/i915/hdmi: Add a proxy DDC/I2C adapter for DDI pool connectors
  drm/i915/hdmi: Handle DDI mgr pool DDC proxies in GMBUS force-bit
    debugfs entry
  drm/i915/ddi_mgr: Register encoders with dynamic DDI support
  drm/i915/ddi_mgr: Keep AUX access consistent with DDI pool routes
  drm/i915/ddi_mgr: Verify and restore DDI allocations after runtime
    resume
  drm/i915/ddi_mgr: Handle DDI pool system suspend and resume
  drm/i915/ddi_mgr: Enable dynamic DDI allocation at load

 .../gpu/intel-display/dynamic-ddi.rst         |    8 +
 Documentation/gpu/intel-display/index.rst     |    1 +
 drivers/gpu/drm/i915/Makefile                 |    1 +
 drivers/gpu/drm/i915/display/intel_atomic.c   |    4 +
 drivers/gpu/drm/i915/display/intel_ddi.c      |   18 +-
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c  | 1266 +++++++++++++++++
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h  |   32 +
 .../gpu/drm/i915/display/intel_ddi_mgr_regs.h |   40 +
 drivers/gpu/drm/i915/display/intel_display.c  |   12 +-
 .../gpu/drm/i915/display/intel_display_core.h |    8 +
 .../drm/i915/display/intel_display_driver.c   |    7 +
 drivers/gpu/drm/i915/display/intel_dp.c       |    7 +-
 drivers/gpu/drm/i915/display/intel_dp.h       |    1 +
 drivers/gpu/drm/i915/display/intel_dp_aux.c   |   15 +-
 drivers/gpu/drm/i915/display/intel_gmbus.c    |   47 +-
 drivers/gpu/drm/i915/display/intel_gmbus.h    |    3 +
 drivers/gpu/drm/i915/display/intel_hdmi.c     |  202 ++-
 drivers/gpu/drm/i915/display/intel_hdmi.h     |    6 +
 .../gpu/drm/i915/display/intel_hotplug_irq.c  |  129 +-
 .../gpu/drm/i915/display/intel_hotplug_irq.h  |    4 +
 drivers/gpu/drm/i915/display/intel_tc.c       |   46 +-
 drivers/gpu/drm/i915/display/intel_tc.h       |    1 +
 drivers/gpu/drm/i915/i915_driver.c            |    7 +
 drivers/gpu/drm/xe/Makefile                   |    1 +
 drivers/gpu/drm/xe/display/xe_display.c       |   20 +-
 drivers/gpu/drm/xe/display/xe_display.h       |    4 +-
 drivers/gpu/drm/xe/xe_device.c                |    4 +-
 27 files changed, 1828 insertions(+), 66 deletions(-)
 create mode 100644 Documentation/gpu/intel-display/dynamic-ddi.rst
 create mode 100644 drivers/gpu/drm/i915/display/intel_ddi_mgr.c
 create mode 100644 drivers/gpu/drm/i915/display/intel_ddi_mgr.h
 create mode 100644 drivers/gpu/drm/i915/display/intel_ddi_mgr_regs.h

-- 
2.49.1

