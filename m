Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797417616;
	b=aXW1dnS+li5xAWlfI40Mt6dl1EuJDpFWiAJTR+pLWcTta/D/jBAaL3Tkr61jjatyJ16E
	 Vp3FC+EZcBBYmWgra5xIq9umoi0Xu2LcgEL+REqt5MuR1scjdBZe5tuIyxSWlFnQKLDL1
	 El0bYM17xs44N7MOn1c5mBjL/ECL+O6a3tQFR+bw0m26V1Vzo6583JDlJLkl0p6SHiOVJ
	 kCvn6kbDLDMAuwKT+wKzZSoLkcfYPo5zObZRmMYfI1NB1a0A+BGjn+YvUrlfOcPD3+zGH
	 6Wyf8cENC2DQfKT+By3n2VxHrPUTlR9FvqH/DXsTJDBtceMU4957ewPJKtwpscoff3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417616;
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
	bh=Tu4LX9OS4lXWjNB+IibD5JtAfbozCKKbCmK6dV1Lupo=;
	b=Z68o3u2deOoYHopQNQuOUblv/lh1lJsi0NwGE6mb6AvCWEi72FA8qi7qRwiBO8Rqk4sH
	 g/DDUgAilBMt5J1k5fXVu8Gzt0LyaL4Zagr5TCKfMCyJXwoQsF6TU8zBfL/GcjlTRH0lj
	 zi8Td4DlfmOb1cz3oQJ4AQvWf+/bKsiwlfSAJvy4cxBar7HEyztTFaUN6sLZ+t5KqNwcF
	 A36Y5CiRjapowe4h0EDfKgjuZNKdJWUIVZe3+zkbC5IwqTlr8xXB5RRqFTuoCOt52807E
	 kP65RXmKN/Xbm0E4NiFVapw2AB7r+LGj+LnXcnBrPXFiwWHwO1S+8t3ffeeqQCbZEPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EATFocX1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3627260A2605
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3627260A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EATFocX1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797417616; x=1828953616;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=Tu4LX9OS4lXWjNB+IibD5JtAfbozCKKbCmK6dV1Lupo=;
  b=EATFocX1mrMyUACwXQpbBHiLBlY704FMpOu7jFqdo7Ke2xaEDkmqi/mI
   OoF3lCqIfyFXdT63EkqDfSMeWxIB6QmhdqL18DK8c//QEB2m7S/kFH/QC
   zlZX2ed3XFsWgMRmvioARAd/u+aV3eY24TmY07dS2GnPSNViUS9rFQJP7
   LCXc6Uh6bp7dijhlWDpkSAQgOFFYAbXH6PDRC/SRiNzs8KVFUSnRVuO00
   YDI07fO38c2epSkk/GPEVKhehmQD7BbDcgGTcSAw8Gd95zglH5T8QBh1c
   DrmUgdFj20aa9New2zJxe0ooCYipzQvzDJcBB+dsxcDXZSLh5WJUWC1v9
   g==;
X-CSE-ConnectionGUID: B/SEo+6uR06rDh9fX3OTiw==
X-CSE-MsgGUID: TTZIJk2cTNies4Y6bDPo/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6432708"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6432708"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:40:16 -0800
X-CSE-ConnectionGUID: D6qb9ASgQrmw9gC7yyLSYA==
X-CSE-MsgGUID: LiKhbTqXTtegWkL9pKOYSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17066700"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:40:16 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:40:15 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 02:40:15 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.25) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:40:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZdbfjPzMrdn0tXhbfPWXX4Vdiun886/iztV2pHMtoJMjNCN9S3htn7uN2vc8tGSwTpzUg9tcPQgr6zn3ZtLSj3FpIhH4+wd+OSFmcYhqm7xJlalgilmYoaJVcN5L8FNVN3VUwPZIoE3spj7MypfTmBDTZao9Xo8nx69OJemg38y0BnkuCqSJ6rV4j00FfvpBkjVZKvE3NP137gNI+hYDJj16EK5/oMWIkHTRuqSiQqnCv4NatWx4LE4Hkl/TfPdLemDS/UY+lgaF8MMfacdeyBC7ZlqVhj889R8V31H56nilGfFyjuPK14Pz0jGLF5r0AEai/+g+G1ATlELfDdAB1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tu4LX9OS4lXWjNB+IibD5JtAfbozCKKbCmK6dV1Lupo=;
 b=R23RRJyA3xlS8d+PasVIJy6PaWPPLi1mhgiwqYNBO/DVvRnjtptAwPNOmCzbI+W7kZVLrct9yEtPQ4jI7G2QUyan1olKlKcN1NxUljPVYacqk9s+U+YTGZeiBIKAXY8GjhGqu7vnUjO6w4YMQQgeONb9TFShPwOOX9RY9stlDNgT8PClK31UUUR5Eh5Ndn+aLOZC2+xbKxC2JSlVz/OPY9HvcTLBCzQfSKYI8hECJDyP8aYzof69J9NT/HTVZR4eN752tTY7pSh+o3BPNpREO/DKSiXso7Af7KeftMDYLmcUI2YkAEDQ6TOFbemN2gPCvEn9gZwh93gv6l0qJY327w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 10:40:10 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 10:40:10 +0000
Message-ID: <9a9a69a5-b3d5-4ce8-be9f-9c5053c6fda7@intel.com>
Date: Wed, 16 Dec 2026 16:10:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/1] drm/xe/cper: Add KUnit tests for CPER GUID
 mappings
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261215083235.2577669-3-mallesh.koujalagi@intel.com>
 <20261215083235.2577669-4-mallesh.koujalagi@intel.com>
 <sashiko-outbox-270233@kernel.org>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <sashiko-outbox-270233@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0047.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:175::9) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|PH7PR11MB6427:EE_
X-MS-Office365-Filtering-Correlation-Id: 15b26078-549e-4176-9500-08df5b60f552
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261009223027099003|261009221227099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 3YPYOUaGh4LNjOw+KoP4nEhQAp/yidhGIJd/RZW9xpjwCuIMAB6T8ObwOm3spGwdp0a+MGtvTYoQ4iR7WV7VZnR5OvwcyUMXdgrcS52t3qYfNayZcKe9b6Pu1pCRhAfgarwfUNXPPIo3oejVTeLbUDRRfKYkzZWNOSYRCitKDGv+rU4x8/LuWHVFx23OnX8kE7y2aqu6UQkcxqn3XTX32fc3R8+M1c+uIoVO75Ekqhio3LTEYZbPMDtQEYCNm6TNFQ/Lm3Y4PxpPaf1w7rxJPkyznxQ1YiiY9CWQLN5Rxe3tLh5zxiU7kbubzN5qW0+dlKCCh4ORZ90ZKZF3M8JAQLxia25QAJV+CyUKShnOvhy8tx52AXyYzHyNuxrNtr5LvTZiPM4mj2AGnxq8gkD9tAy6xQ5TL06hmwKnZgYMhTVkb73JAWSbfeA85FpC5sDLgssmf3RbEpQbap8Y7IbbADuX+Q7GNcM01bMB1KFVpm4uQJCTTU6LuoA5+7eEtw8AvUuNGpjy+bQIZkZ/cpUrxCOLAXn+IZyp6TOUJDxQpogvgKpRf2V1zqVAD5YNxx+N4Mf9HYmzSXf1J9bEi8WxS2OXv7V+MBTAE13B0PKmmNOELFTulZpY7zOwyE/C7rB22SmICWtd63nM39QT/K0InB9sGKD4MLNg4MyIMtTd/Ws=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB7862.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261009221227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UDNkSmFDNmM5Umd1aXdoSXl1bCs0SU1UTTgrQThKVnJCTHA0ZWtSem12NVYz?=
 =?utf-8?B?bHFIQW4vbC9KTkN6WEMyUjNuZncxQ3JYS01VbWUvbjZhdFJ6SGVzaG1ORGls?=
 =?utf-8?B?TzJ0NTlhWms3eUw3OXVtdElNcW1xdnJMNVNDYy9qZmZ6UXFRQ25xOFFTajE3?=
 =?utf-8?B?bjYvU0dOR0N6OFFSTnV6UDNnc3huZzI2MlEzUk1URTg1R0lRNmNKeG1oTXVo?=
 =?utf-8?B?dmdmL1FyUjhHT04wMkJYOWs3dzEwbWZUSTJpcm9KRDE5a2hiTDNWQ1JqZytI?=
 =?utf-8?B?VHhPdms4Y2RBR2dqZjJMWUEyTHpyL2poZndwcHhGVFBtSFc3bzlQeVNadEJx?=
 =?utf-8?B?aU5wVEwrcFpwQTl1b200eERtWmFkWnM5eG1hNlhXUzNvQzVZVllKRUd3ck1i?=
 =?utf-8?B?bzhCQVpwUGhEYWx0cFhGMXQyV3hCQ0dod1dSSXV1a0FJWkdrTVdiR3BUbzlD?=
 =?utf-8?B?K3RicURaODQzQjZFdkFZZkN4S2VjUjFhVTNVVzlYaE1EelViUnc0VHpUR25w?=
 =?utf-8?B?MUpWV0VSUUc1R0tFd2ZvRWUwM29uLzhKWEdvUVhUNFRML1J3Wkk0aUZuK2oy?=
 =?utf-8?B?aEU0OE50eFBidnNrT2tWUUs0RFB2S2hZS2hDcC81bGdIZVB5ZkVpd0F5eDhj?=
 =?utf-8?B?ZTgxOW1PL0tTaHZEMklVQS9yV2RWVUpwNUZ5U0lDTGIzNC9jRFVrTld3d2oz?=
 =?utf-8?B?OG1Ic0Z1UWY3Q1RRbHVnQ1JGeTErNXdLMklPY1g1cU5qUXEwNjZ5T1Q2Rnhw?=
 =?utf-8?B?UmZLMTRLbXFVVEg0UGpVbVk1UGRJbjhZSXlmNm9HYTgzYjNCa1NyRElOSVY0?=
 =?utf-8?B?SnFYemRsZlQ2bEpPTVkrczNOL0N4MzU5T2sybTFOdXNKa2lNQU1TbXBBRUZ2?=
 =?utf-8?B?c3pCS3dmVU1ncG14ZlVGVGl6YnB5ZmpOWjJYdUU1cUtSY0NqU3pQd1pKYmVx?=
 =?utf-8?B?RkMvRytCOWNLZG13N1Q3Z0xMN1pTTTU3dVRlSm5YdEtuOGtDbmFkeEdCeisw?=
 =?utf-8?B?S29sNnppeExqRERhTEcrbXk5MHljUXBJSlV2TDZscDlSU3lCanlPUVk0cExF?=
 =?utf-8?B?dlhkeUFZaDVFRVpYU2V5aDhwcjRoUUNjbkxicVpGMjVzUVFKbmxXSnRyekgx?=
 =?utf-8?B?M1pXMUxIdVRkTE56L0NxU01VZUZVQjFHZ0ZwU2NvRlp2UUNBZ2JyS2hTVzdH?=
 =?utf-8?B?aWlEMEFqbXJ0MEhZNE5EOWV2OU9KYW8xMVk2N1hHanBxVCt0QXhGN1NwWnph?=
 =?utf-8?B?QVZyRVo0Y3dBd051OU81U0F6b2UrRlU4bHJBRDZ4QnVxZ1FhREp3TWkzOW0z?=
 =?utf-8?B?bGFCNEM1cEpqUDdOcktBSTB5ZHEvOFpwWEp4SlBiWC9KSWR0Wk9reHZiT0xu?=
 =?utf-8?B?ZHRzVkMwUE5KRE5oTWphTlJ4bzJHUEJmN3Z5YjZ5UWdLeTloSlRFald3cU9i?=
 =?utf-8?B?a0I0ak9iSnBXc0syOGRnK0JUWHRqQlRIRGplaDRWaGVXbGV5MUJTMU56b1hX?=
 =?utf-8?B?RzRkMEhQMmEzTmZBemhhRmUzdnU3a2xLeUxUN0k5MStGdmR5STJOcnIrS1c2?=
 =?utf-8?B?ZjNveHJaM25QTXJtZ0doc2ZEMDg1c0F4VnVyTmx1ZWtLdTlpS3NaYzlFTVg3?=
 =?utf-8?B?Yzk3dzNIT2FyK0tCSUhhaUdkTm9HNFQyUkhtRVZnMjdkQ1JYM0loTGRWUjZY?=
 =?utf-8?B?dXBpbUM5UTBsSGc0clBhUUVnS1pOYnFjOFd3UnhPc2JkMWZ5OWpIWFhkMnJq?=
 =?utf-8?B?cHNCN2gwQjIrdFNZczgxMjBmL0VoWXM4aXdZS2Y3R2hyd0VaVCtSS0dVUHh3?=
 =?utf-8?B?M0J3WlFrd3Fvb2YzU2FKQXRLTzFUQ0J4NnZUM3JZOFhjOVBSWE1xUlRYN3dj?=
 =?utf-8?B?U2Z3aWdxZWthWTdYSnBYWnpyL0JqeXZoUjBEVmpjbGM3MDJ4RCtwMGtYWE9h?=
 =?utf-8?B?UFpCU3BQRVRTNVM5a29ROXpHRENHNGxPcUZ1ckdwRUo2U3NDb2VGWTBvTVhp?=
 =?utf-8?B?bFRNUzlkMEFOQkFwVDJ1MVJoQUtNd2ZFd0NINTc0VUhIaGRlcjhvSWNUcEJC?=
 =?utf-8?B?Z0tIV3VWNndTN3ljamlIbzRiMHdadlFZM1F5S0RrYjBzNCt3dWlxQlZLamVK?=
 =?utf-8?B?TVp1bjJQMXpNdHpkaEIxTTh0eTQ1TUZkRjhkZjBYL0l2dnhyQUZwUUZ4a2lO?=
 =?utf-8?B?YXc5Q3U2Vi9ZSUFxSUF3Q3ZITFRYcXpLYmFFK3RSamloUW5TbS9Zb2tlUEE4?=
 =?utf-8?B?bjhZUi8zdTJIakpGaFpJekVZSWNkSVQ0aldhOURVQnFDU0ZwTmRrejcxUjhl?=
 =?utf-8?B?aEluVG12TTZKSVNCSEwwM1p4YTZxak9yYVV0YUswd1JpbVFjQzQyYjFiT0lk?=
 =?utf-8?Q?1yan9AYUka9t6pE4=3D?=
X-Exchange-RoutingPolicyChecked: FXdTrD0shMV7V85cPj7nx8G//XYeRx393xz+5vrKthfPKW+O+kA4i995X5OaOuXmcTVj++WH2gF90K0WPRY2dm4TWbPxBvt05jcyC3259OxSLfb5yOVRTjS5gAAIW5JyzGqghGS4scwEwPU2O6xaLrf7dCrI6hBG7lVngj3jOK/dzCNo5+N4q8WFRbDMtshtlNfor02XdxBnwJUvtlq+JOujWgtAMr9L6GxLIJ4mtl1dNUPprjagn2eaIGTtMuVpTdi4Xs1GcS3gF23+/ceoePzuYlG7qiOQ2YoRd9pF9APAjfxEiWmroQwZjKs8L4kwOIjTqc04Sg9mPZCQwdvEqQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 15b26078-549e-4176-9500-08df5b60f552
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:40:10.4711
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4peLfez2dyAnj7fWT/Kz7bToBIS51qQwFgSSuyBM+4GIMNCjcWcmJ61h17+PLUbWw03fzLdNDTNpeRAOAI88PuqwDIKO2fqZ6lGzEZ3fq+4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6427
X-OriginatorOrg: intel.com


On 15-12-2026 02:16 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe: xe_cper KUnit test unreachable due to UEFI_CPER and
>    IS_BUILTIN gating
> --
>
> commit 19f618c94f9762081abf278bbc37e976b49fbd47
> Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>
> drm/xe/cper: Add KUnit tests for CPER GUID mappings
>
> This commit adds a KUnit test suite to verify that CRI PCI IDs and
> xe_device_guids[] entries stay in sync, and includes it from xe_cper.c
> when CONFIG_DRM_XE_KUNIT_TEST is built in.
>
>> diff --git a/drivers/gpu/drm/xe/xe_cper.c b/drivers/gpu/drm/xe/xe_cper.c
>> index 10a4085d47f0a..3dcbceb04c469 100644
>> --- a/drivers/gpu/drm/xe/xe_cper.c
>> +++ b/drivers/gpu/drm/xe/xe_cper.c
>> @@ -620,3 +620,7 @@ int xe_cper_sysfs_init(struct xe_device *xe)
>>   {
>>   	return devm_device_add_group(xe->drm.dev, &cper_group);
>>   }
>> +
>> +#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
>> +#include "tests/xe_cper_kunit.c"
>> +#endif
> [Severity: Medium]
> Will the xe_cper KUnit suite ever be built in standard Xe KUnit runs?
>
> drivers/gpu/drm/xe/Makefile builds xe_cper.o only under CONFIG_UEFI_CPER, a
> promptless bool selected by ACPI_APEI, ACPI_EXTLOG, or EDAC_GHES.  None of
> these exist on UML, and they stay off under drivers/gpu/drm/xe/.kunitconfig
> on x86_64 as well.
>
> On x86_64 or arm64 kernels where ACPI_APEI=y enables CONFIG_UEFI_CPER, a
> modular CONFIG_DRM_XE=m build prevents CONFIG_DRM_XE_KUNIT_TEST=y, making
> IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST) false there too.
>
> As a result, xe_cper is silently omitted while KUnit reports a passing run,
> leaving PCI ID and CPER GUID drift untested.  Since xe_cper_kunit.c only
> checks xe_device_guids[] against INTEL_CRI_IDS, could it be built without
> depending on CONFIG_UEFI_CPER?

hmm, this is intentional. The xe_cper KUnit tests are only built when 
CONFIG_UEFI_CPER is enabled and xe_cper.o is compiled.

Since xe_device_guids[] is static to xe_cper.c, these tests are not 
expected to run in the standard Xe KUnit configuration.

Thanks,

-/Mallesh

