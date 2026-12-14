Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797252062;
	b=1wIDSWqzFWcF91D4jp1/kMr5nCGSS0nweczSblS9PFs2D1RYdhRIJUFU5huyYIZ3g9io
	 u7213eVpWsL2EKBqhgZj2wnqD3HoSdY/lrM64/rkNGC0btgNLWIkwwu5d4HVeilZ7ZUBb
	 +LLcX8/S02tfIvdxn5tUtqiLOxrDlTbV7MNDbCezhUamNUZ4iDQr9aaXtMAgGLzQ07uXf
	 lus1c5cskYRNnajO2VrzDT8rFMpsRDvGwllUgGhAvY+/OBYaK4k7M7jKeN5rsAYncz5Eu
	 8k3UJaO4WnKbO538svvQ0CBZsCzmwKAdR9suHy586tIo3FwnEKYbHkh6f/89GKolCAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252062;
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
	bh=PuG50+1oULK2wxD0MoSfz/uK5TYw2nhTnfdffQmWK90=;
	b=bkOjxEG1PwjtPQJND4JfumbNP6Ooxyws5A+kZgPzaiRiyDpFH+rtYO8F4fbWS6Ge6eFF
	 iDitRG6Rt1FNCY4Dab3f8W+m4FRM4GPLdkUTCssMDIdfqt4ZeTp9JipWyXp0aUnz7/Swl
	 MTv7G0TwcQjYna6+ztiT9UBHwxzUloRUSgwouhknhK7Mm1vGWkhid/PSD/9uhxyOuSyol
	 WmCE0qzUSq4TSDRn2RKpf1tke9XPaMCMc56ENvheT3a695RJGRYU7fBt0EW8OMIwLH7/H
	 XWIEIi/0IAOGh1xeRMQU+Mg9yK408LJ9Jhz/m8iiDgS0RBNLJ6gJLB3FoLdwROL8g8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AR8yxKdL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C3B606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 12:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C3B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AR8yxKdL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797252062; x=1828788062;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=PuG50+1oULK2wxD0MoSfz/uK5TYw2nhTnfdffQmWK90=;
  b=AR8yxKdLsuY/zVrAZafasnKVXOuaJwNw5ClscnrAA2qwpNDCzhRKdOYd
   AFJGTJWgPn3nd1oHy68ODn1JNM1UFBVvojB2QT8X2vv+Cz3/gPDpa0c8E
   r5d8kZ8KdfVE+Ys9u7SMjU7fXx/bSNqP0PimFPWe+Yy8JWZ7p/CNLa6fw
   sQzgq6VoPtVSphx97++1l3C/Aw8QxpaL6cf1LQndHFiaQBTHXSw0v+oI4
   OTYbkz2hmRYZ64ltSbLyiM/+Q30yijd5wWCHE0HhyCrilmXBFRwbAtSRg
   BH3a1T8pFo0FeTqvwEZbZAzzCN1sNidf1Pk+W0Fpt+47uYJ4BFogmjY/J
   Q==;
X-CSE-ConnectionGUID: CmqYunxDR/OabBB8WQviPA==
X-CSE-MsgGUID: zTaJad24SteR3kCiFWfcgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6194229"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6194229"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:41:01 -0800
X-CSE-ConnectionGUID: U5xH9ub4RQ+GX8412E5fhQ==
X-CSE-MsgGUID: l5rK54qrSS60qtQoWIrw0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18355484"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:41:01 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 04:41:00 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 04:41:00 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.40) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 04:40:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K3xfu/CYAEA4TbyUVk830HY0obq6+hGw/b4u+bLbQqI6ciNKysAxmuggvLXphaudcDeGSpJPZc7y9d+7/yt3BAjiAbzt/REMZdD2GVU8PC0/z8DLeIIMTb+cR2OvWkxamIzbLZxnxFebLFmpyhC/1/rwnFV20uGGl+ZAHmKwumTINosvI3xH95IUdU6Ujng5MBRw4hsxa+05TmgwRsKMbI+SFyEXiPHNMRtx2aLXbeBKZYj7w/lfKonVeMn63fAh1msNqsxd94G4sPKN4YMkFhmj4NiKqAg0xZ7pT3zeo6Geh3RtQEzQhUybFTTXUBYQSRZkD9JKDaRmHU7DkiW43Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PuG50+1oULK2wxD0MoSfz/uK5TYw2nhTnfdffQmWK90=;
 b=Mk/Muw+eyKkHiaQW/wfK7942jKuCUnau3Ne96xo1Fq/g73af8sfGbXLh7ic9OYye+/Fczvi8KoFMbyl28GUurA0p+VM/FMdiiEJZfVXtLNtrJeoXX1pJQF7oAXg3hr0BfW/lFEcxkeS2UHXXXc8WyzgbYnbSPZ9ciXxjuHPKsOHnD6KSZUDT7b1mShIDQD854SBRfhnFKYGFypx6ula5vszIdYXZtQZcvByToMp7YfWXibNZv226MilbPm+baJpjKbHhdmD4ukf3v+zRqdgFT7SM91pLe0FRednecyy/rxIcwpovQ4U9KQhABVBY+8q/UF+kyEDnL99b4opL6mTwdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DSVPR11MB414511.namprd11.prod.outlook.com
 (2603:10b6:8:379::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 12:40:53 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 12:40:53 +0000
Message-ID: <dcce8790-484c-49c0-b1ec-98895e2b62f4@intel.com>
Date: Mon, 14 Dec 2026 18:10:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 13/18] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: <sashiko-reviews@lists.linux.dev>, Suraj Kandpal
	<suraj.kandpal@intel.com>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-14-suraj.kandpal@intel.com>
 <sashiko-outbox-267846@kernel.org>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <sashiko-outbox-267846@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN3PR01CA0170.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:de::12) To LV2PR11MB148960.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DSVPR11MB414511:EE_
X-MS-Office365-Filtering-Correlation-Id: 76d0cdba-8ba1-437b-b4bc-08df59df7d8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 79RZY9f18CCBlAV8oyuYEYxOHoE4Y1a87Vr1dV6ZXxefAYYEHrTulNdrXGjUn28P59DEG+96wDtfbHLJ4k5WoDgurI0DIem78UTPOGaxTOPpeg0fAmmC1aIEWKA/C+5EMmf2cUhtUruzoO/9qVoTchGAraSOca+bxpK2g+WO9TwjdGc00TO0hX+F8iGjagqxmwNKJf7i6BAgTw9OebnRba0GqgMM8/xOAhLKm1sbQ3le7diqjkVNXs7/vcZXbB8Bb16SBUCjFfQTmhlwBXNXqiT0wCOTinSRy2MgBCZHOny7v7PPSmrRGF38Ei+Pkelw0kXAiHJNQoyHUHPvtSxqoJ+5hy/T9ZXNef9x9qdA8SIO7r5K2er+RdArxJlVVJKuLNJtpC9mQxOngI8IbabIXX+vBUnOpXb6s9bJ0MiUFSgLwwUMkqV7tEeqJRa81y6txxAuXM6Lb+kEQO71VB069T1Ks9lUhdMFLivYnGIPmEN3F59pu0orG+IxxuSccYwdXvt6IRmrp+HWEODTJ210kyQ6DG9mdQkUeXhkmvi8efHztlV65QociGDvaLJoEUrd1siLDrTR2E21ZUC4N52FUEZB6B7dVGRp44axzgB2QNfNMlqp6t9u4tF20gSk+ycFAugK2ZRlvLLv/02CO4+DfUcG1buJo1HiJnY3QOM3BGw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB148960.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MGo4c0tJcExFYlpKYklRQjY3UEJHNnJIVWdrYmhVMVdocXU2UXIvTDd5ZnNy?=
 =?utf-8?B?ZlpUczB2MUF3RlV2NW54bHY0UHplaXA5YVBTWXRZVkk3aEdNLzJQZkxZaFVI?=
 =?utf-8?B?OXdpV2xPRDJHT3lPRjgyZ0duaFJSZHNSMVFzVndkbG82REs4OWV2ZmlDQTND?=
 =?utf-8?B?REdqMjRQWUJ3ZHhLS0FNbkRHZS9QV2JjOW5xOGpJRE9zaTFWL1Z5Qm5XK3JT?=
 =?utf-8?B?UWhhdmN5VGFXcEdzNFEyL2ZucUhxWEd3Ky9NZERvUnlXcm5jVE8wQi82bkg5?=
 =?utf-8?B?NCtCbTNFR2dhR3E0RDR3K1dDWU13NThWOEsyaHBLUWtVeGJHK1NseWNiZVk0?=
 =?utf-8?B?VnI4M1JtRkpCaTg4OWZoUW1pMUpWR3NOVHpQN3hKcVZzL0N2b0hPRklzYit6?=
 =?utf-8?B?UVk0SWFtL3M1WVBXakZreFFrM2diUld1K2hjeUE3RTdKRk51SHFTdllZdUE5?=
 =?utf-8?B?ZnhHWDZtUWJPZkp2VFlobTJyZFVBWkNpc29IMTlNY3hTdnNsTHJhNDB2N1ZD?=
 =?utf-8?B?U0J0S21xUmEvRjYyTDYrbFBBTnRJV3piMno2Wnk1Z3Zjc1BVOEFmanNXNFd5?=
 =?utf-8?B?M3craXRSb2xnekQvVlREbFJWZkUrT0NxM1RDR0JCOGFWdE94aXprT0FVa0pa?=
 =?utf-8?B?Y1RidDQwSy9RbGhXWm9VdEJyaThtbVozbTNNVkpmNlpFeDM0R1Y4Z0lKSUNq?=
 =?utf-8?B?RXQrTXdEMU90Nmx2dk4rbUpTQ1RHNW5xQ1hmM2dPL1QxVmpWbmpBNHBjQkQ3?=
 =?utf-8?B?bDFKWkFLWlBBMU11NzRzWnJwWTFNZ0FLK0pTbHVLTkN0cDMvOHY3MGI1UUVi?=
 =?utf-8?B?bmcyd1pybW40cjl0QWNxOURTQ1FYbWNiRWVFeDY0SGR3am9Vb3NPRFRyeGRU?=
 =?utf-8?B?VTI2OWZHQUh4emFyRFJCY2hBYm1nWU4xZVFWd3I2cTIzd2JuSC8zbHlVa0tU?=
 =?utf-8?B?aTJtZ3RmWUhqUnZMREtrOHZKU2JQSkhFVUhZQVlsV3JjOFl3alI4S1NkSUVK?=
 =?utf-8?B?WDQ2WWFVaUlxek1hL2ZkZEZZcFp6MnhiSm54VmM3WUtaS3VKVnBDcXFSNTlG?=
 =?utf-8?B?S3lwYlZDeCs5T0lLcDBmbnFZa1p3R2krS2Q3U0Y0MkxOVWFMeitwQlBHbm52?=
 =?utf-8?B?MURwVC9qOGxzUnR1NmwxcHpCY0dFSUo0czNpUWtDU3hTbitEQjV5bUNqQWZC?=
 =?utf-8?B?K2g3MnhyV2pDU2xmOWVnNUJRV1BMMU12dEg5a1JaZFZSd3Y5SUsyMnNhZVJz?=
 =?utf-8?B?dkJabTNqRE1peXhiZmp6Y2ZtVE5EZzk2T28ySkpuM3R2SFdKemczY05WNHUr?=
 =?utf-8?B?dElsNXFHYnJGZzliZVJramJEWG1LT2V0NWlRY0dxZ3NPbk9maTQ5WGJQZFRn?=
 =?utf-8?B?T3ZobXZUVVozVlRJSXJwLy9EZG1GaDF2aVJMc0x0QlVsRmJ6N2kreDhGKytu?=
 =?utf-8?B?TXV0cmdxbjBQZ1p0MWl4cXNjaDM1SmdkbUY0dEJGKzlsUlZCMTNYRWJFOCsw?=
 =?utf-8?B?U3ovT210OVZ4Q2ZaSEhMRk44ajlxUWdxc2pQNUhoVE45ZkM5aTArR05PU1Jk?=
 =?utf-8?B?VnRJcFJOeThEajJDL2h5RUpDSHh0bkMvWmNINTJnK3E0ZGJpaDc2UWhKNkFy?=
 =?utf-8?B?TDA1UzVvazVWRXZRL1ZTTXhkRWhkMC9OOUZwUnNlbHZYVFBnNVhxMFpnN0Zj?=
 =?utf-8?B?WGJLSlVUYk1rSHJqeUMxYWNwOFZmVE8vNkw0L2wzdFZlZ1BQMWw3bDlRMkpK?=
 =?utf-8?B?ajk2dmlyQXJQMGRiTGp0Z3JaaTBGTHNPa3pHWFRRdExiZGtkK21TV2FEdzky?=
 =?utf-8?B?VW9MTkJmY0hzNzk1QUwwZ2JIeElpdzYrTmp4ZzFoOFVQRERKazdKVzdpSDVM?=
 =?utf-8?B?U3pLdVhHK0p5ME04Q1kvR0tOYWtUUTl5TjBjQVRhTFRqeisySnYyKys5MDVB?=
 =?utf-8?B?YVJrZmowdTRBaWVaYkFIQjVQQS9aaHNZS0dwOXFjcjZ2Nk1oQXhMUVgyZGRX?=
 =?utf-8?B?akdxMDY1MGRVc0FFRUFjTVZtSHFBVUkwT1cvSXNKd0ZOTWcvWEc5U1k2akha?=
 =?utf-8?B?VmdDN2xOVG1sbkkrd3FET1lSWFdTcThpQjdlT3ozTm9PSE9pMnloRSt6QUdL?=
 =?utf-8?B?d0RYUDQxY0dYQXpiQXJ5K1QxWWszTzRlWjJLbVdrOUIvSDNmeXdQeWJtSDQ5?=
 =?utf-8?B?S2I1Nm5vWlQvQlFUcUt3NTN3MmpMVG9iWGJDRXA3RWRnQUtYRmxzeU5LbjBk?=
 =?utf-8?B?TmZsS3RGalBCeWM0QzhWWEV1RWtyZ0ZmZHNqM0xvR3JNdnZRVnRzTS83alVL?=
 =?utf-8?B?Wm1VRGdLc1VsU05peEdlSzJnS3R3Zk9XaERTaU1idXFzUjlOR3VVYUVkTDYx?=
 =?utf-8?Q?DTR9gOQJ68dXmSjc=3D?=
X-Exchange-RoutingPolicyChecked: Cr6raVdIANNFXa8bn7TjfBjqQx7sy3Qimh8MuRSJGR8XL2tOz1mHrsRtnn2uEC6BEW6dpJZurqDQkywI3/mWL7LjD8T79zwTStIk4UwZdbaf0SJYMQc2MqqiCtmADJOkFEhc7C6aqzXTnK0Zf5snnL1caeZUdjdGvXtVdqzcBhqtlfpD3utooh8u2SGDwI+xMQZK8eBRKDcwjcW9sYmKmLjiVf8VQsf/ENyXtemkGOz2rEsAUiT6yXvGrDfqwkeAN9H367lQvWU0oa/9y4kVlpbmYWEgCXqgM3RSHnUJsscOXmDRgOF4UEeLsOVwwHD9hXGvQpT4NWfVzJygwtBhtg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 76d0cdba-8ba1-437b-b4bc-08df59df7d8a
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:40:53.1370
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9+qI18oTVtY7hCQjGWSNJWQd1peyxONe2n7VALHvRqMNDkj1sSj5wG8CQG+V0NK+I+QOm8B62oePQhwMwzuPApPBIhpC2w0IZ7muRPz9BBQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB414511
X-OriginatorOrg: intel.com


On 12/14/2026 11:03 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/i915: one-shot pipelock allows LRR fastsets that break
>    tile sync
> - [Medium] drm/i915/pipelock: non-modeset sibling tiles desync pipelock
>    groups
> --
>
> commit a678fc1b4243852607552500acb57498559cf4c4
> Author: Suraj Kandpal <suraj.kandpal@intel.com>
>
> drm/i915/pipelock: Compute pipelock groups for DP tiled displays
>
> This commit enables pipelock sync group computation for tiled DP displays
> in intel_ddi_port_sync_transcoder_mask() and intel_ddi_compute_config_late(),
> and adds helpers in intel_pipelock.c to check tile compatibility and compute
> the timing generator start delay and per-frame sync mode.
>
>> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
>> index a4831f2d5f161..8fdfea85f5ceb 100644
>> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
>> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> [ ... ]
>
>> @@ -4677,7 +4678,7 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
>>   	 * From, xe3lpd onwards we have defeatured this with reference to
>>   	 * Wa_16024710867
>>   	 */
>> -	if (!HAS_PORT_SYNC(display))
>> +	if (!HAS_PORT_SYNC(display) && !HAS_PIPELOCK(display))
>>   		return 0;
>>   
>>   	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
>> @@ -4699,9 +4700,18 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
>>   		if (!crtcs_port_sync_compatible(ref_crtc_state,
>>   						crtc_state))
>>   			continue;
>> +
>> +		if (HAS_PIPELOCK(display) &&
>> +		    (!intel_pipelock_possible(crtc_state, to_intel_connector(connector)) ||
>> +		     !intel_pipelock_compatible(ref_crtc_state, crtc_state)))
>> +			continue;
>> +
>>   		transcoder_mask |= BIT(crtc_state->cpu_transcoder);
>>   	}
> [Severity: Medium]
> Can a non-modesetting sibling tile end up desynchronized from its pipelock
> group here?
>
> When a DP tiled display uses DP tunneling, __intel_link_bw_reduce_bpp() can
> force a modeset on a single tile pipe via intel_modeset_pipes_in_mask_early()
> without pulling in the sibling tile or its connector.  If the two tiles are
> already pipelocked and Pipe A drops out of the sync group at a lower bpp,
> Pipe B skips intel_modeset_pipe_config_late() and keeps its stale
> sync_primary_transcoder.  Later in intel_atomic_check(), Pipe B is flagged
> for a modeset without its connector in the atomic state, so
> hsw_crtc_get_dpll() -> intel_get_crtc_new_encoder() returns NULL and
> mtl_get_dplls() -> intel_encoder_is_tc() hits a NULL pointer dereference.
>
> Similarly, if a non-modesetting sibling's connector is in the atomic state
> (for instance via intel_dp_tunnel_atomic_add_group_state()),
> intel_ddi_port_sync_transcoder_mask() still includes it in transcoder_mask
> even though intel_atomic_check_config() skips recomputing its pipelock, sync
> mask, and PSR/Panel Replay/LOBF state, leaving the tiles out of sync and
> triggering a state readout mismatch on sync_secondaries_mask.
>
> Should intel_modeset_pipes_in_mask_early() pull in sibling tile CRTCs and
> connectors, or should intel_ddi_port_sync_transcoder_mask() skip
> non-modesetting CRTCs?

As mentioned in V8, the underlying issue, 
intel_modeset_pipes_in_mask_early() not pulling in the tile/sync group 
siblings, is a pre-existing port sync limitation, not introduced by 
pipelock.


>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
>> index 4f8facffc0605..a2d5394e22508 100644
>> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
>> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> [ ... ]
>
>> +	if (crtc_state->vrr.enable && !pipelock_per_frame_sync(crtc_state)) {
>> +		drm_dbg_kms(display->drm,
>> +			    "[CONNECTOR:%d:%s] No pipelock, start delay too long for VRR\n",
>> +			    connector->base.base.id, connector->base.name);
>> +		return false;
>> +	}
> [ ... ]
>
>> +void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
>> +{
>> +	if (crtc_state->sync_primary_transcoder == INVALID_TRANSCODER)
>> +		return;
>> +
>> +	crtc_state->pipelock.enable = true;
>> +	crtc_state->pipelock.tg_start_delay = pipelock_tg_start_delay(crtc_state);
>> +	crtc_state->pipelock.per_frame_sync = pipelock_per_frame_sync(crtc_state);
>> +}
> [Severity: Medium]
> Can a seamless LRR fastset permanently desynchronize a one-shot pipelocked
> display?
>
> intel_pipelock_possible() only rejects dynamic VRR (crtc_state->vrr.enable)
> when per-frame sync is unavailable, so a VRR-capable tiled DP display in
> fixed refresh-rate mode (vrr.in_range true, vrr.enable false) still forms a
> one-shot pipelock group while intel_vrr_compute_config() leaves update_lrr
> enabled.
>
> When userspace changes refresh rate via vtotal within the VRR range, both
> tiles pass intel_crtc_check_fastset() and skl_commit_modeset_enables()
> applies intel_pipe_fastset() -> intel_set_transcoder_timings_lrr() to each
> CRTC in separate vblank-evaded updates.  If a vblank falls between the two
> commits, one transcoder switches to the new vtotal a frame earlier than the
> other; without per_frame_sync, the secondary timing generator never re-locks
> until a full modeset.
>
> Clearing update_lrr on both primary and secondary CRTCs in a pipelock group
> when !pipelock_per_frame_sync(crtc_state) would force a full modeset and
> keep the tiles synchronized.


I agree. update_lrr is set in intel_vrr_compute_config() whenever the 
mode is within the VRR range. With pipelock, let's avoid LRR altogether.

set update_lrr = false for both the primary and the secondaries when the 
CRTC is in a pipelock group. So seamless Refresh rate switch will be 
blocked for pipe lock for now.

Although, with per frame sync LRR could be allowed, but I think that 
needs further validation.

With that addressed:

Reviewed-by: Ankit Nautiyal ankit.k.nautiyal@intel.com

Regards,

Ankit

>
