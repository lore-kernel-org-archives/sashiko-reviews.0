Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413300;
	b=k3lFJl4pD3dLrG4fpKgjVd51myM2PlLDZROwCeyKQVEwzMjgwN/v+pEr7EHD5fAH7fcR
	 6AdebQDlVYrkUaYmdVNfqBszB7F9M00jHJGhKvTnYZpp9M2XigPvwJZ3vQ9sUKb/M1+tW
	 clknk7poavYjDqkmFvYD4Sa3ywZt/WKWt4VzSspNGvEeiOBj1AsBn3IU7TNq5ugUd25vi
	 X9OggRBz3MO7lQf+iy8hm1GLByAJm5sK+LX136P/ic9o4PURn+RnAdik0NzIcAt7y1A6A
	 TwXpG8NVb0BTFIa8I4HOT6GRSY41d1/c3hlHs632PkmkJo02nyZ3jNHlI0yTkHKFbmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413300;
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
	bh=7VuyJKlX+K7B4VddYhq/At0YgGI3mnyDQ7IMY0h24bo=;
	b=p23FhBqKE0KIZnyPZ4ysf978ISxIaNnOAciAgXaOzymSlyPvtFxtDYeP5Gtc6+8Ebii5
	 i60lxB7tpeLZ9lueeERfuLiDKuJXCo3aH/UOkqCvqOjYogDTCe3w/7ncXuTxdEWiOeM/f
	 VQXr1uR99hSNXkiEDDfyeIabIiWEyxRGzcHDCn1DVQhCXdNkyRrccBcRIJB1o0aST3bWZ
	 HCPoFaUdiSA4851tKX05POX9TxXwUOcFE6P/ISCBWf6cA3wffpPCm0ShQkyifMawzxekZ
	 YeQGIxJFvGK+SZ4HfkD7+I7RwzIqG1HtNzJF0TaQlvG34LiOHyQSPNcc55Bo1ycy9Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Q1/pjNR0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B347D606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B347D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q1/pjNR0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797413300; x=1828949300;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=7VuyJKlX+K7B4VddYhq/At0YgGI3mnyDQ7IMY0h24bo=;
  b=Q1/pjNR0eJmErTnSCRK/AFviyl+TvwI/NohuLkqnBTc+oHJfMoJD0JW4
   96FMuUhL3HhXfmOLoB+Ed1hoW4WxaOsc1dVfKZWcK5yvawaUhlUSy+JHd
   2h64wNbSIlz5lqQMYKkn4esnDC4Iem//zlbcn2/JAJy30P2xlshq1ZUju
   WUInLEwnmkwJm2NK6ceye2PCPCnbw2DboitHzAAV1F3X6FBXKmHgqm23u
   BTd3cyWXYwgGdcR+i8Yeffo34VRmCiUw7if3ckQdv7R2kov62K4TKpxsX
   Gg6Wi8vHlWv9aGl1A8TEDYti9awNdtLFfojbzfEOr9+G6ZsZJPCcz7aBU
   w==;
X-CSE-ConnectionGUID: jeiMelZrSlapha5MYdHrVg==
X-CSE-MsgGUID: g4nUcvg6Q2SyTq3p+6zQVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6449033"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6449033"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:28:05 -0800
X-CSE-ConnectionGUID: WVO6fL31TJeeC3fp6tdcWg==
X-CSE-MsgGUID: MJEYZdfNTXCwXnwLrpLWLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17505821"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:28:05 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:28:04 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 01:28:04 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.9) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:28:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nnL6Ve48RaFvz04K74eKRXPRvDrCgancd/yBnsRUptckv6VfJG0cvRMRCdaeFeQQvXg7GGcbbEe3pxu3Z+j2NKjw2rvouIfiOonunHdzhKN+PqciVyioZBCTzq86tIBq9MkVcYMz3phpnhIJTUt6A6i7nDJxwtWl3MTEunTv6dBie0IBj/5RrD3C6dJvOUBVIGqjIUdkvAwLmYyYcyDGJXiU4GsIZX5JGWNWTYWpFr2SWZ01vgiE9/o+dj9d2VuIGknAzwH4kE0p1ZDkpOco7LIEvavdNOLT94+W5qkTdrZjT0ftoJmtekOgClphXt6G9S2aL39eY19OEzfT2bR7iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7VuyJKlX+K7B4VddYhq/At0YgGI3mnyDQ7IMY0h24bo=;
 b=nz3TrIydkTOBJNO7OC6HZRLXefkVCRJW0BO99oeOBq+8aoc4lIgeN9SDF2t4aHbgtx6X9AesbDDV0cJe5TQHsUoDq9b364uzkffTrY6wnFVDWjbyfMoSSznValFvBnGAx1+Gf4Si+nvJSKalr/TFckQLizy8u+xXyyR6VUPFrt+sXXerVR8XqhgvDr0EDYXL0brbtxMfhaaU5jlLRb5Gdhdbh1u3f5MQKjzcZyGkpO3+uhFprDQ1m3XZoSr/RtHIcB2uJRzY5JDT5fodjb6jErR5mxGosS4yvvHaN78ENWYZVd9h9jbDY/uhgI+/Avvy5Vexfp8GF4/TPgTExP2gxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by CH3PR11MB976373.namprd11.prod.outlook.com (2603:10b6:610:364::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:27:57 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 09:27:57 +0000
Message-ID: <37bb8688-65f8-4d11-8959-d0ba08e78b21@intel.com>
Date: Wed, 16 Dec 2026 14:57:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 3/3] drm/xe/ras: Fail probe if page offline list is
 full
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261216063732.922450-5-soham.purkait@intel.com>
 <20261216063732.922450-8-soham.purkait@intel.com>
 <sashiko-outbox-272334@kernel.org>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <sashiko-outbox-272334@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0178.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a9::11) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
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
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|CH3PR11MB976373:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f3f572d-1b79-445f-a4f5-08df5b56dec8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|56012099006|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: x0ebjSJ8C7JjTPEx88i+kRxdxotgwFgDe44c0KRaElqSS6M8BkPCXcaOpGjskgRtniCNNaOBnoe8jCwPmxLa8yukIyChJsLVaCf2DtMNY9BJXkfLg0Iu3QsTmKmu2FLEvGZ7UyMyis9vI5hNZhZAgGrLkCmhlkJUxc2kPx+nuS0yotXwEVC6/9PZQlgyPSrpQpFi5Q5iGi/29DjtJ+z6GuCgeJTgoesbg/FQoX3PE8QszPSatDoszKEeh/zoQE7b6bSNL3QaJpJIe4QK+DdkbY7W4Gy3jh4wU7iO1O7tFQqpOesIQfMO8qVRPCqUDvv6GLCLM+ugMyAl0dMf9rTFzTp7TLPBimcx8hYYDJtqZV7wQzFoqs3BXzGQR3YaXfmSUAMk2ZAwgGiAmkhnXtRxX4/udGEEN4diAEhB1/q8zfyPji5pwniCZPLc4osG1nU4oIVL67UV3WKOmXz6V7jt29ox4EoHYhJkRXBunxVKhlSIcKAcV/P45sar2MCnJhXrEhqLDXQ4VUZUtlfZ+KT+u5FsqP5/jxhDdHaYLat/IYoz+WmAgx13g7MLrOWelZ+YpvOucSHNTw9UulyKUYa9tvrqSDFWvuWey+4Gtlxu/KyyZ1+irCe1kwGUgfIKCr1Q/dZ3O9DxzO+sBJrCmMBuHLRiGkqunqCVtNE5aOtq0OQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB087165.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cGE1Z3J1VUFuNnFoT21WNlUxRWlHU1gvamhxVmp2VExRRmUxaHQrOWZTMi9j?=
 =?utf-8?B?R1hYcGhIWUc5RjZQcmV0bGN3bmpzejh6Rzh3M0NVd0ZtWW5YODZmSjhxdDlB?=
 =?utf-8?B?eW12TThYMkpPZ20va3ZVK1pIUUZZak1Ga0pzb1g2UDRibSt0Y2ViQU1GWm02?=
 =?utf-8?B?a1VwaXFuY3FLOHZuajNaNExRTDhvYmkvc29jbUhMTWVtb3RMcjUyc0hEUUNG?=
 =?utf-8?B?MmFNMThhcXVRRzBwalBhM1FWaGlxT09BV3N0QXE2U3BWOEtBTEpOUUs5bW1w?=
 =?utf-8?B?ZEFyZ1N6eHJxQy9maU9UdEFNeXBtYko1ZkJkRmhScU9tdnZlUGx4Z0FpeHhk?=
 =?utf-8?B?bzRWQjY4dlJUYWNlNzlCWXpabnFMcEpMbW1zVkp3RjVIZlpIMmlzd2l5T1lH?=
 =?utf-8?B?Y2NCTzZlTTBQbWl3MnFiV2t2NENpUVFPc255OHhGSVhyT2ZDYUxnNGtnaVox?=
 =?utf-8?B?cVRQREJYL0ZJQ0hCUXJzanRNbHFiYlU2YXRldEJiOWhWcG5RT1p5WnU5QXRK?=
 =?utf-8?B?d1BhWUJnZkhINXdxd1NRR1RGckVUSC9lTTZndDZ0aGVYLzNYWnZxdjNUU3ZI?=
 =?utf-8?B?Skp5TVpJZVBwbXNNdUNYM0x1Ti9scXVqZ2dqYllaTGozb21aQXJBYUl0SGtV?=
 =?utf-8?B?RXB1M0xJK1psVWhyeVFSQ01DQWFqMGxRUklLdm1wUUEwMjhvMWlBdEErQyt1?=
 =?utf-8?B?TDdzYmZIdWdXcUkrQlRsR1VZL3dLc0hRYngyNHh1VHg2Tlo2Q3JDMGw4bWs4?=
 =?utf-8?B?MHMyRXlaV1pVZGpPVGxkNDdHMElEVVpkNzlla1F2eXJJcVRxaHN0REpSWU1Z?=
 =?utf-8?B?YVhEL1B4anpibm9MKy91YS9MWnVIUjlYMEY0YTR3L0JKd1RNTDVjTUdZa2xa?=
 =?utf-8?B?S01EaUZ4QXpzS01qcWIwUHljRkdRWUl5NjMreG55YnBQUzJQY0pqRVlXMUht?=
 =?utf-8?B?ZmFXQUdKNkhJd0xZaDNYK1VFVlZKbFJUaHpTKzJqd09oVHArSzJ3RFoxVEJz?=
 =?utf-8?B?RmdSK1RBblRienBQYTBZMEd6eDZWSWpuVjNDcDk4WmtWeUNhbHdldEk3NHZp?=
 =?utf-8?B?UWJqMFRLdlFJVnRja3pVY2R5K1RxUEorTjBoNmJ4b09xaWVjSDVXY2J5Q2Ir?=
 =?utf-8?B?aUlmZ0RBNVFFRmNyWWh0NzJLeXQwWEpNT09TTzdwVGFwdWZlUy83QklNa2Yw?=
 =?utf-8?B?a0dPNGp4QTJYVG91KzB4eEI1SzlVQTdKL3NnYVB6R21LQml0MFFRakRaRGNO?=
 =?utf-8?B?ZjhxZTh0MnNEQ3FQWmU0NWJKbUQ3VWExYXhhWWdKUEN6dTFXTjZJMlBvQUx6?=
 =?utf-8?B?UmNhOUVNS1RkOXVkR1gzQ1RJcjkxdVVMalNVRmhJN2lRNWJTTDJWdGZtNjdI?=
 =?utf-8?B?bXFPWGoyZnBSTUZjblZZU0VoM1hYSy9jRXozNWt1d2J1WVlJdUZnT3ZXWVlk?=
 =?utf-8?B?V3pseG9NV1RETERIcWVab1NIRDJ2TFBzMFloeXVUWkhYNEtGc2tPL29QdVp4?=
 =?utf-8?B?Y0lwWEc3VkhpVkxJWWw1RGhsZDNRcHBGSmhTQjJPVkVjVURtQmtRcVZTRU5B?=
 =?utf-8?B?SG1ZUTJqUVI4SmFoKzhxTFVaQjhtbEQ2SWV0UXVuUEUxVTNudEVGbi9FZTdL?=
 =?utf-8?B?SUo5VUozMnFtZEgzNHZoUzkvMkIvQ2hXMXhrcjEwL1puRzFlVkUrR1U2UjQr?=
 =?utf-8?B?ZEsvcUhobnZXYXFJa0d3Y0lUVXBxaE9wK0tVRlRZRTk0a0creE9QRmh6eHZ6?=
 =?utf-8?B?ajZrRlZvODlJN3VBYVRDMDEzWHdqSnRjRCtRNWgyVDE4a3pIYTk2U1ZxWENx?=
 =?utf-8?B?UDd0b2JTV2Y5OGtBbzZqTzZ3cENFVWg3cjEyaU9JS1k4VkdYUGJ3ZFZPeE4y?=
 =?utf-8?B?TTF5UTZvV0p6YzlBd3h4RkRsN1JCV1VDVGdPdXg4TlI3LzRHaFU3Mis0R0h1?=
 =?utf-8?B?bjE5cVhiZ0YyQk9GTDdKQkl1WEVTRGZLbHVTSHFUZlpnYWpWZHZUaXZmMU9D?=
 =?utf-8?B?S2I5QmtMdVplY0tLMWFxYmFwZFBSVjJ3TExRczBqMkhLZ0FrTERZN0tkbHRX?=
 =?utf-8?B?REoybXMyUVhMRWlOQUQ4TXJEeFpHWWhNT3RxOHFYaDZBNGJham9kNkhzajhz?=
 =?utf-8?B?V3lKN2l6NW1ZTlZDWDd3SGxrRXVKNGc1ZmF3ckMySk5ndlhuV0R1dkJyV0Rr?=
 =?utf-8?B?YUpKZXpFcUcvWVFJRGpaRmo3RkF6V0lyVURQTXU3V2ZkKzgwdVhLaC9LaHZW?=
 =?utf-8?B?bGpCT0U2Y3Q1T0hDNFd2QmZBaDhrbzgzUGNBUHE1Mkx3Y3c3OVFUZWh1VTR5?=
 =?utf-8?B?REFnaXZMb1Vka2pDRU40UVhjYXI4dDgwTSsyd2xvQThFb0Nlbk5uQT09?=
X-Exchange-RoutingPolicyChecked: XiNl+1GB68NczJZQwsQ/zVo6QSRXdgpCKqqBCh9LDb1RcOMgiM44HLt59oQ1p9niY/F+BAfisYzEOrLsVnXJSchpnV1lBvEvVwZqeEDfQJVtjMC/pVnTHP0eRFOUtGPoiGnfAumiKMV4snD6OclDgoss6zvXHFK9k33DlHYs8LCj+vH9OEUPv0Cx6f2seSRcpZnB9gHngziXSJf79pJnyiWl2OOTn1apIa0u8hIDiDoV638lAL9bmmDUaMlDXKvWP3ILc+Npvv54EgSMXmdLUgvR/Xce16F6GCclh6y5UUqUjr3cybKoXpkIsYEg5We5P8G4SZQXMbwSeyX9fT3DIg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f3f572d-1b79-445f-a4f5-08df5b56dec8
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:27:57.5763
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DGEho2fU0vRPPWiPuFO9qayorrH/E1j1neLvLD77vyjQ2JfCAv/NjRmbJqMU7vDh6TeM668a5ehLiZ9tnB1q9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB976373
X-OriginatorOrg: intel.com


On 16-12-2026 12:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe/ras: get_offline_queue() misses full offline list on
>    final slot
> --
>
> commit f2976f146ed1a367a61080f91b04e546d21eb457
> Author: Soham Purkait <soham.purkait@intel.com>
>
> drm/xe/ras: Fail probe if page offline list is full
>
> This commit propagates -ENOSPC from process_offline_pages() through
> get_offline_list() and get_offline_queue() so that xe_ras_init() fails
> probe when firmware's page offline list is full.
>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index 7760a0d778041..e4630b1b690b8 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
> [ ... ]
>
>> @@ -456,8 +456,17 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>>   			state->max_pages =
>>   				((struct xe_ras_offline_list_response *)resp)->max_entries;
>>   
>> +		if (!total_pages)
>> +			total_pages = common->total_pages;
>> +
>> +		if (list_req && state->max_pages && total_pages >= state->max_pages)
>> +			goto list_full;
>> +
>>   		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
>> -			handle_page_offline(xe, common->page_addresses[i], notify_fw, NULL);
>> +			ret = handle_page_offline(xe, common->page_addresses[i], notify_fw, NULL);
>> +			if (ret == -ENOSPC)
>> +				goto list_full;
> [Severity: Medium]
> Can get_offline_queue() still let probe succeed when firmware's page
> offline list becomes completely full?
In this case it will be handled at the runtime.

Soham
>
> The total_pages >= state->max_pages check only runs for
> get_offline_list() (list_req != NULL), while get_offline_queue() only
> checks for -ENOSPC from handle_page_offline().
>
> If flash holds state->max_pages - 1 entries and get_offline_queue()
> promotes a repeated unlisted bad page into the last slot via
> XE_RAS_PAGE_ACTION_OFFLINE, firmware and send_page_offline_cmd() both
> return 0 without checking state->max_pages.  Probe then succeeds with
> zero free offline slots left, even though an immediate reload fails in
> get_offline_list().
>
> Separately, xe_ras_init() ignores the return value of
> xe_ras_process_errors(), so probe also succeeds on a wedged device if a
> pending double-bit ECC error hits -ENOSPC there.
>
