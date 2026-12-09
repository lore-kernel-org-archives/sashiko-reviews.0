Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816705;
	b=TYDR9fF0fkPNcqRFGJZwG2hVwN65mZMZ32jfUQ0MubA8Zth7tn3VdAXDNYOApHTxJKaQ
	 MkS9phq7+XudxiOVknNXU9A+Z/Kd7Hhk29xp/2ucuC3CezY0sJZCUgmtv9Y4lrMZGlqvz
	 0cue4ZhNRWsMNkkdTssojpJ11RvpLt6lRxACVqRm+VQezeDM3vLmVfFLfi72lqAKJrYai
	 GCuXLZawfHH7S6U34GprjyJVWyPKUXovvtXYYX5cEWPnEyQEiOxhHei9F/9vk/mRarRJc
	 ev7YihXJz7CckfcuZBb8lJhOIAhl7S6zK2WYH2MgUEexTOxf045pPvIakAqO9OTHoyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816705;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=p0NiYzmSrCdFg/EjKnkEshtDxKOnTD55zrRnNrsl4nM=;
	b=yYz2nUrr5S7vmibGZr++qJcK/DAdtYiSS3nnnJouTtJuljcGwqsCKWzpqOD6WBtD4Kg2
	 BO5R9B9bZCOZ+yuTXi9IsinsoYYKVk1LMEOU5xLRE6CB4qEeYivDIKetIBystHSS+Ijvm
	 XaetypL823mDIE9wA8olntJp4Ifq4osig9c75np0yDrkr56Q6U/nyphdQrRfJC+hJj6aN
	 lNhutw7znwOPUFEQBMVvx1c0g/qZTqdG8wQArC1U4F4n2uVBQsmwf9jQ/hM7j9/8JYYNm
	 3j4K2H+JDM80EiSBSSr1vsRfFpyxzdYsN9pxmt2lwNavwiAvxPifNRBVJDH+e5OJMiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CIZjNBy2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8D6606A330
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA8D6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CIZjNBy2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796816704; x=1828352704;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=p0NiYzmSrCdFg/EjKnkEshtDxKOnTD55zrRnNrsl4nM=;
  b=CIZjNBy2+X9EieG4VFm8Y4j1Xayrx6H786imZ80sNJFdvk+GqGs95NpL
   oRhxfzwHRMVXUUhlsXz+M59QezNJz6Ucv/xQHbaqBWQLZAAkYG7gl/4OH
   wQK+BzF1rFjAollt/wb22fCR2HgIP8MAuWoFn4KkqeWBXxL85g3apWtok
   CbAUg9naSAO72DkFnakvveleKg8k0M9jD/asJvc7t0o3ABCpf1+SC+KPV
   p9bk2z2UY1hHhDdJw4p5ejTpH8vf5SIN8gQIfbVh4poVJLBZWP23U0wV3
   APsjgeMgrzypxo5Ps6ar6IU4iCTpp42yVqiY4Ro33o2r9iS1M/hQAUY72
   Q==;
X-CSE-ConnectionGUID: jKeDEp0hT3y7kjJ2VFvxVA==
X-CSE-MsgGUID: 7loCRTqZT16uEu1ZoJMDFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5688737"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5688737"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:43:59 -0800
X-CSE-ConnectionGUID: DMnVu/dgROGIIMkRYwFEGA==
X-CSE-MsgGUID: UWukMX+0SbOR41x1kQXLdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15271089"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:43:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:43:58 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 03:43:58 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.57) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:43:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pi7Q/DiegLmrP5z3vc3Nz/94o4kozIT2eh2fnFu95v5Hybqo3XZq0eKvx6XtIzYA681+maLgnFeC3DF3h3GNjwPL2NWHni1My/4mfb7ri6dw9zEbXzC/wMplts3erjHPu46Raicv9x41sz/k7WjANi+By2yk/RTwGh1UX5kE5K66aeDLVaqNPIeRG3BTRJ4DluGdtBLsLRFyuINxLO8BC1lxIN9+kjaNnZrSNzbsMzrsAynboFWY+yg2qwbvhNZKRzwC8fH061MjWFGqeMdA+S9Mlns9eKkF+ItE70Iuh504usQckl4fDwCkP3spbvgrIhqBYkFQTAUSXAmaRI/m8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p0NiYzmSrCdFg/EjKnkEshtDxKOnTD55zrRnNrsl4nM=;
 b=Og3TEBC55s/2xScn+PnxoJo0NRcavuU+lHh+Wuc5z7gydi5oAd1Fn+ZiGHd22RWgd253q0l04hPiq41KoOIAyvspX2CspItTOyB5+AF9qpJLxSAIr6Yhkw9IpgYcXKX9VnEsCYEfAGpTQ02AELr5NJfqcQdnPN1j4RLyMNP9A8FjRAsRs2eRVdzEwpsNxgd2llW1ifLllbfUyXLOmTNF9oI+2YKVSju/bSFBjsZ4aDEmuf54sjUuC41nyDolUCFztU29gCWEJoBzhB3CNVxm0+ROnDwV1ze0+9dAnT66b9LbJejRKeKzzyqkan+86LZlx4uB7bNowFsoUzudnmbUOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by IA3PR11MB9110.namprd11.prod.outlook.com
 (2603:10b6:208:576::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 11:43:50 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 11:43:50 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v5 15/17] drm/i915/dp: Apply link training fallback to the
 whole tile group
Thread-Topic: [PATCH v5 15/17] drm/i915/dp: Apply link training fallback to
 the whole tile group
Thread-Index: AQHdh7y4+b8KSH8IOUKNNHqDkD2fBLdUkUeAgAAEO/A=
Date: Wed, 9 Dec 2026 11:43:50 +0000
Message-ID: <DS4PPFE901A304FD56AC96674C56FD6ABBFE3552@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
 <20261209090645.3316236-16-suraj.kandpal@intel.com>
 <sashiko-outbox-258584@kernel.org>
In-Reply-To: <sashiko-outbox-258584@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|IA3PR11MB9110:EE_
x-ms-office365-filtering-correlation-id: 5e80e3b1-f269-4c8c-c98e-08df55e9b175
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|10070799003|23010399003|1800799024|376014|261022105027099003|38070700021|261102123227099003|261022075727099003|261021121427099003|261026140227099003|56012099006|10067099003|261028144727099003|261026121527099003|261021123027099003|22082099003|18002099003|5023799004|4143699003|11063799006|6133799003|261009223027099003;
x-microsoft-antispam-message-info: 00nGO4Gu/nkfXj5/1A7eva9n5vEr5HNO3066VPF0gxBiFO0ojCdE1s59gt3FEJfXZgpyQzaNkwBeX16SdZg5egVVxVBMenVNMWEzOwdgGtGhutVpwAqdXiDQ1spyTlhWDh9m5coFRg+HtQwGKX5bhpNYz2wjneRFBghdI0BScXf4XJy7vrjhvRl6VEOXSa8Fo9meOXyjK1TOs1m1f5uPM+pH6vnHyjyTY4kqEl7Cwrfuo/Bp6F8KQCHdvt6L67/9IfUHAuV3kAPNVS0/mfkNSClv5DXobrRkamwgpqzdjuko4pefmIaQ8Kzo+XVE61XmydHw23CXs2U3mQU+VNgoS+fny6Z5HTyIo30PWhjAjmpjTVzqhimLutoL4MM1RI2OZtUDWl4wwjgMImwGu9O3TBsJxx4vl6pMhgOyxpk/tNcP2QQE0aGj/0T54G/9ArZajQ5IeeURATBxoAVCfXErpzt7Y7gXZK4VN19Kf3iPE3xstgfwqfu2701Yd4vt6QfGCDnd5jrC1RxKGQlXxXqODsnwmuQmPWNZps2ioNA/Zzeq1eM5qRrk3D20riBOUuqfCQzxSTSeMmeM0hEGc4j9cpMTf4YJ7hW0/KaeDqTocNx13VKb2i4nXochmwLofly95Fi52OhaxYMMSQyOL3pHa46y8jQyfq0iDyT4leTfJsk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(23010399003)(1800799024)(376014)(261022105027099003)(38070700021)(261102123227099003)(261022075727099003)(261021121427099003)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261021123027099003)(22082099003)(18002099003)(5023799004)(4143699003)(11063799006)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?enVHTHlGMWhKaEVXNHZVRmIrTzUvckVlc3ZaNjJFTVZwMUNsNmFCekx0WTI0?=
 =?utf-8?B?NFBVVGVteWcvYXAxVkY2OVNHeEd2bGREK3piTnl2V1FyR25jYm9TNnM0bzJM?=
 =?utf-8?B?TUU2M2d0aVYraW00UjhNeU5ERmNDR0ExNkwrOCtlcHJsc0lwNExQbEZEeDhS?=
 =?utf-8?B?Q29lS0twN1AwbzFqVVpTMDN0UUNtRFQzNmRIOHlLL3dRQlFmNFhMekZNSTFB?=
 =?utf-8?B?clZ6RjNZZWQ4aG9qQ1lwclcyYUJhVURzakhqd3d2OVRPUGZ0UmFYRkJocmhJ?=
 =?utf-8?B?RHN5SzBGSjZqRTcraFczSnpIZXgvTEoxQVRLNFRTdFQxTHBwRFpONTB5WjYz?=
 =?utf-8?B?Q0d6dnczRmd3V05Sb1dyZ0VPQWpmdjJGWkxuM1JSd0gySmNqcDJKZ1NKTmpB?=
 =?utf-8?B?eGxBZk56WXZuVEtockd2RyszdFJUMWdpbThGengvVjJQeWtWbHYza1F2Qi9L?=
 =?utf-8?B?Rk5zZ1ZiRWRlQWF3bWV6Uk9raXBjZnBFa3NpcDVObDhEaDBZcVg2YXI1VXRJ?=
 =?utf-8?B?WnQ3aTJVaUZSRHNvSkxrNFF1dURyd3EzZnZnYXZUREEyckdSTTNpb3dpbnRH?=
 =?utf-8?B?VGw3QTNSemk2dVZFNDdheC9yeFJ2RmdZSVBiZk1QeVBYellmdGFkQ0lrT3ps?=
 =?utf-8?B?N2ZxS1J3WWU4Zi9HQ3RvNEhTN2FZY3REcjBpUkhGa1ZLc0tpM3VmaXBXeHRw?=
 =?utf-8?B?RCs3UnhTbGZjWUNBTXB0NTUvTm9TU2gxemVBV1oxL3BHeXJIRHdsYXZDUndN?=
 =?utf-8?B?NGRIdHA2NW9VUUhkRTBCRHJsVHZMNU5qck0yWXlXcERCNGdqRmdmSnI4QUxw?=
 =?utf-8?B?engwTlMzaGpQd1U4ellXRzVBYm1IcUg3MlY3MXdsREF4eGxmQjJiNWdUVFZV?=
 =?utf-8?B?NFppS01nNkNsbHZFUkxnZFU2RnZaZHhKbzd6MUcyaEVuOWpsR1Q4TUlwU3Fz?=
 =?utf-8?B?b0VQZUpGek13NXlxaGtWYUFBVGpXT3hoNTcvUlVEOXYxZWx1cW90WDV1ZFpt?=
 =?utf-8?B?NG1WQjBJdWpWb2tRT29RQ1EwWjBtd0xUNFBBVjZCZC9yZW5yaHdIcjQvQUdu?=
 =?utf-8?B?WlA1SjNNNWZvYVkwcGoxMEdQU1RMZFY3RTRIelJzQjkxdkdzZzlseHptZjAw?=
 =?utf-8?B?YmEyVFNFNmNXMHdOWTMrR2liMWt6dDUzTFBEd0RVdnc1M1VUTEVsamc5VFRS?=
 =?utf-8?B?YmV2L2lrckxkUkk0MTRoS3dQcmM1aVEzMzdVOTVHUnczWHBPaStGT0k4UjQ5?=
 =?utf-8?B?ejE3aUYrRjB1UnQ3ZFN6T05EVzB5elhjdHBtOXJ5eXROTUwzSFlPQzIwcEl0?=
 =?utf-8?B?L3g4c2x1dngxNFF6UjhMYkFQWkdVckl4MWc2THlaMUxMZG5uVmowRmhpZE9S?=
 =?utf-8?B?Y1hZbk05ZytsYzMvcnFzeU4yZFNGTy9zWURHZ2dwTlV0V3BRaCttakJzaDR2?=
 =?utf-8?B?SnFUODNhQ09EcW9TUnZJd0VtSW5lOGRVSFh6N0Ztd1VtMEozRlhFbHVLV3FH?=
 =?utf-8?B?a3JQT3J6Mlllb2NPaDNwbTNiVjdNRnRtNjNBV3BwMWdDeUdqdFZ6aVV6MWpN?=
 =?utf-8?B?anExbjJZbUo1UzQvbXlxQ0pkTVRoMHI5KzAzcEJQSG5IUUN4MzFJMGphM29R?=
 =?utf-8?B?RHlnV3g3U3htWjNISCsvNEhibFplYWtGcmo3OGlhZE1DSlhEaERwN0d4Y2s5?=
 =?utf-8?B?NkNyMVM4d0JBWVdvMXhEeWFJNU1TMGVwMURaZmJjc0IwSEl1c045MHY5SXRn?=
 =?utf-8?B?TzA4MFJ6aGJuOUZoUXI1S0J5K0hPTk5kUWoyODQ2MkhLZDMvaXlXQXo3aEg5?=
 =?utf-8?B?TmNuRWE4T1B5Q20zZDcxTDAxOUFKTGpmcGlicUZyKzNBaXdRbjVQN2dXZWo5?=
 =?utf-8?B?Y3RXbCswbzE0RkgwMUdpbTZmaENSc1ZESUwyeis1MmZiOU5yMDdRL2xVTC9K?=
 =?utf-8?B?eGgyOTZBR21kcDN5eUIvUEpaenJNWjB3TVhvTmNkU2kwTmxVV0VMWmZpUzFw?=
 =?utf-8?B?dlBPMmtJdU1WZm1TcEpIRmRlazVnak0zRTJaZk9ORy9LQ09vMjY5UDdGTVp1?=
 =?utf-8?B?bkk2dXVra2NXZkFlb0JhVVdGckRaVEFIYm12Q2FIYXAwbzNVUkpzUzZUQmlm?=
 =?utf-8?B?bnNZQnJSbmJxakRnR1Q4bUFlSzFmS21DZXM3cFdUM3hYNjk2M3RwdXJ1d3Fj?=
 =?utf-8?B?Ym9VWG1qRzlTbTBvNWpxZ0E4TXl3Y0J4OVg2dUU3bzFEQ0NUMkdBUnVCcHBr?=
 =?utf-8?B?d21PeEZTaVBIaFBGRWliZW5oTVM3anJRV1ljWDF4aFZJTU5meXFoR0J2Mzk1?=
 =?utf-8?B?NFlEQ1FzYU10a1UxYTcvNERidjVKR25ObnVQMFg1QUR2REpyRXd2bzRnVzZM?=
 =?utf-8?Q?3VdgFF2gjwqoKbxP1QjGg8UtZJWk/QAvAj+O9sQYHbkqJ?=
x-ms-exchange-antispam-messagedata-1: uvEHGGh/Kl2dUw==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: BySsnopFJ2Z//1lfCElJWCroznFKTDfNH1oVEJnASWPwjyL92yZjoveTDR3rLLsMG+OQctmQJqxPD/sbmo/CN73EHdr4Yizr4FYv5Zd2V5wS40Mdi/vwywEWRwFDMznGaREuWMiVuoq1atNgjhnrWydKpbWKiyRJVe2/GzbQ5PeHrrOcpQTFvYAZ8eieGGX+hIkHlWgvGAYNApbwCTmDOWEhhlR92U1jZNI9HdViQtMdxpk636DvajJcbR79AuAhxYjPEPJDpUucMWQs9u3bzq+ab2UTACFjSxri7CXZK4+I2r8KwjNfgq9sHYmPgWm0mSmKzC/KDMG2SN4r8Yl9Xg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e80e3b1-f269-4c8c-c98e-08df55e9b175
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 11:43:50.2493
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Q3LgnbUnTJS22fdvikcVCrnngZljkKA+kSHIFcJoQL7QbYa+QzZZBJY9ZjY5wSsxrg/Zx313A/qTTcN28yXxpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9110
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMDkgRGVjZW1iZXIgMjAy
NiAxNjo1OA0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjUgMTUvMTddIGRybS9pOTE1L2RwOiBB
cHBseSBsaW5rIHRyYWluaW5nIGZhbGxiYWNrIHRvIHRoZQ0KPiB3aG9sZSB0aWxlIGdyb3VwDQo+
IA0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBm
b3VuZCAyIHBvdGVudGlhbCBpc3N1ZXMgdG8NCj4gY29uc2lkZXI6DQo+IC0gW01lZGl1bV0gZHJt
L2k5MTUvZHA6IGludGVsX2RwX3RpbGVfZ3JvdXBfZmFsbGJhY2soKSBjbG9iYmVycyByYXRlIG9u
DQo+ICAgbGFuZSBmYWxsYmFjaw0KPiAtIFtNZWRpdW1dIGRybS9pOTE1L2RwOiBkdXBsaWNhdGUg
bW9kZXNldF9yZXRyeV93b3JrIGluDQo+ICAgaW50ZWxfZHBfdGlsZV9ncm91cF9mYWxsYmFjaygp
DQo+IC0tDQo+IA0KPiBjb21taXQgZWQ2M2ZlNjcxMWYzNmI1YTVjNTZlN2Q4MDEyM2IxZDVjOTdj
ZDI1Mg0KPiBBdXRob3I6IFN1cmFqIEthbmRwYWwgPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPg0K
PiANCj4gZHJtL2k5MTUvZHA6IEFwcGx5IGxpbmsgdHJhaW5pbmcgZmFsbGJhY2sgdG8gdGhlIHdo
b2xlIHRpbGUgZ3JvdXANCj4gDQo+IFRoaXMgY29tbWl0IHByb3BhZ2F0ZXMgRFAgbGluayB0cmFp
bmluZyBmYWxsYmFjayBsaW1pdHMgYWNyb3NzIGFsbCB0aWxlcyBpbiBhIHN5bmMNCj4gZ3JvdXAg
KHBvcnQgc3luYyBvciBwaXBlbG9jaykgd2l0aGluIHRoZSBhdG9taWMgc3RhdGUgYW5kIHF1ZXVl
cyBhIG1vZGVzZXQNCj4gcmV0cnkgZm9yIHRoZSBwZWVyIHRpbGVzLg0KPiANCj4gPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcF9saW5rX3RyYWluaW5n
LmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBfbGlua190cmFp
bmluZy5jDQo+ID4gaW5kZXggMWVmYzc4YjMyOWE2OS4uNDJlNDYyMmQ0ZDk1MCAxMDA2NDQNCj4g
PiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwX2xpbmtfdHJhaW5p
bmcuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBfbGlu
a190cmFpbmluZy5jDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+ICtzdGF0aWMgdm9pZCBpbnRlbF9k
cF90aWxlX2dyb3VwX2ZhbGxiYWNrKHN0cnVjdCBpbnRlbF9hdG9taWNfc3RhdGUgKnN0YXRlLA0K
PiA+ICsJCQkJCSBzdHJ1Y3QgaW50ZWxfZHAgKmludGVsX2RwLA0KPiA+ICsJCQkJCSBjb25zdCBz
dHJ1Y3QgaW50ZWxfY3J0Y19zdGF0ZQ0KPiAqY3J0Y19zdGF0ZSkgew0KPiA+ICsJc3RydWN0IGlu
dGVsX2Rpc3BsYXkgKmRpc3BsYXkgPSB0b19pbnRlbF9kaXNwbGF5KGludGVsX2RwKTsNCj4gPiAr
CXN0cnVjdCBpbnRlbF9jb25uZWN0b3IgKmNvbm5lY3RvciA9IGludGVsX2RwLT5hdHRhY2hlZF9j
b25uZWN0b3I7DQo+ID4gKwlzdHJ1Y3QgaW50ZWxfZGlnaXRhbF9jb25uZWN0b3Jfc3RhdGUgKmNv
bm5fc3RhdGU7DQo+ID4gKwlzdHJ1Y3QgaW50ZWxfZHBfbGlua19jb25maWcgbWF4X2xpbmtfbGlt
aXRzOw0KPiA+ICsJc3RydWN0IGludGVsX2Nvbm5lY3RvciAqaXRlcjsNCj4gPiArCWVudW0gdHJh
bnNjb2RlciBwcmltYXJ5Ow0KPiA+ICsJaW50IGk7DQo+ID4gKw0KPiA+ICsJaWYgKCFpbnRlbF9j
cnRjX2luX3N5bmNfZ3JvdXAoY3J0Y19zdGF0ZSkpDQo+ID4gKwkJcmV0dXJuOw0KPiA+ICsNCj4g
PiArCXByaW1hcnkgPSBzeW5jX2dyb3VwX3ByaW1hcnkoY3J0Y19zdGF0ZSk7DQo+ID4gKw0KPiA+
ICsJaW50ZWxfZHBfbGlua19jYXBzX2dldF9tYXhfbGltaXRzKGludGVsX2RwLT5saW5rLmNhcHMs
DQo+ID4gKyZtYXhfbGlua19saW1pdHMpOw0KPiA+ICsNCj4gPiArCWZvcl9lYWNoX25ld19pbnRl
bF9jb25uZWN0b3JfaW5fc3RhdGUoc3RhdGUsIGl0ZXIsIGNvbm5fc3RhdGUsIGkpIHsNCj4gPiAr
CQlzdHJ1Y3QgaW50ZWxfZHBfbGlua19jb25maWcgaXRlcl9saW1pdHM7DQo+ID4gKw0KPiA+ICsJ
CWlmICghaW5fc3luY19ncm91cChzdGF0ZSwgY29ubl9zdGF0ZSwgcHJpbWFyeSkpDQo+ID4gKwkJ
CWNvbnRpbnVlOw0KPiA+ICsNCj4gPiArCQlpbnRlbF9kcF9saW5rX2NhcHNfZ2V0X21heF9saW1p
dHMoaW50ZWxfYXR0YWNoZWRfZHAoaXRlciktDQo+ID5saW5rLmNhcHMsDQo+ID4gKwkJCQkJCSAg
Jml0ZXJfbGltaXRzKTsNCj4gPiArCQltYXhfbGlua19saW1pdHMucmF0ZSA9IG1pbihtYXhfbGlu
a19saW1pdHMucmF0ZSwNCj4gaXRlcl9saW1pdHMucmF0ZSk7DQo+ID4gKwkJbWF4X2xpbmtfbGlt
aXRzLmxhbmVfY291bnQgPQ0KPiBtaW4obWF4X2xpbmtfbGltaXRzLmxhbmVfY291bnQsDQo+ID4g
KwkJCQkJCSBpdGVyX2xpbWl0cy5sYW5lX2NvdW50KTsNCj4gPiArCX0NCj4gDQo+IFtTZXZlcml0
eTogTWVkaXVtXQ0KPiBEb2VzIHRha2luZyB0aGUgY29tcG9uZW50LXdpc2UgbWluaW11bSBvZiBt
YXhfbGlua19saW1pdHMucmF0ZSBhbmQNCj4gbWF4X2xpbmtfbGltaXRzLmxhbmVfY291bnQgY2xv
YmJlciB0aGUgbGluayByYXRlIHdoZW4gZmFsbGJhY2sgc3RlcHMgZG93bg0KPiB0aGUgbGFuZSBj
b3VudD8NCj4gDQo+IERQIFNTVCBmYWxsYmFjayBvcmRlcnMgbGluayBjb25maWdzIGxleGljb2dy
YXBoaWNhbGx5IGJ5IChsYW5lX2NvdW50LCByYXRlKSB2aWENCj4gbGlua19jb25maWdfY21wX2J5
X2xhbmVfcmF0ZSgpLiAgV2hlbiBhIGZhaWxpbmcgdGlsZSBleGhhdXN0cyBhbGwgNC1sYW5lIHJh
dGVzDQo+IGRvd24gdG8gNHgxNjIwMDAgYW5kIHN0ZXBzIGRvd24gdG8gMiBsYW5lcywNCj4gaW50
ZWxfZHBfZ2V0X2xpbmtfdHJhaW5fZmFsbGJhY2tfdmFsdWVzKCkgcmVzZXRzIG1heF9saW1pdHMg
YW5kIHJhaXNlcw0KPiBtYXhfbGltaXRzLnJhdGUgYmFjayB0byB0aGUgaGlnaGVzdCBjb21tb24g
cmF0ZSAoZm9yIGV4YW1wbGUgMng4MTAwMDApLg0KPiANCj4gUGVlciB0aWxlcyBpbiB0aGUgc3lu
YyBncm91cCBzdGlsbCBob2xkIHRoZWlyIHByZXZpb3VzIDQtbGFuZSBtaW5pbXVtIHJhdGUNCj4g
ezE2MjAwMCwgNH0sIHNvIHRoZSBtaW4oKSBsb29wIGNvbGxhcHNlcyBtYXhfbGlua19saW1pdHMg
dG8gezE2MjAwMCwgMn0gYW5kIHRoZQ0KPiBuZXh0IGxvb3Agd3JpdGVzIGl0IHRvIGV2ZXJ5IHRp
bGUsIGluY2x1ZGluZyB0aGUgZmFpbGluZyBjb25uZWN0b3IgaXRzZWxmLiAgVGhpcw0KPiBza2lw
cyBhbGwgaW50ZXJtZWRpYXRlIDItbGFuZSByYXRlcyBzdHJhaWdodCB0byBSQlIgKGFuZCByZXBl
YXRzIG9uIHRoZSAyLWxhbmUgdG8NCj4gMS1sYW5lIHN0ZXApLCBjYXVzaW5nIG1vZGVzIHRoYXQg
d291bGQgaGF2ZSB0cmFpbmVkIGF0IGhpZ2hlciByYXRlcyB0byBiZQ0KPiByZWplY3RlZC4NCj4g
DQo+IElmIGEgdGlsZSBhbHNvIGhhcyBhIGZvcmNlZCBsaW5rIHJhdGUgYWJvdmUgMTYyMDAwLA0K
PiBpbnRlbF9kcF9saW5rX2NhcHNfc2V0X21heF9saW1pdHMoKSBmYWlscyBmb3IgdGhhdCB0aWxl
IHdoaWxlIHN1Y2NlZWRpbmcgb24gaXRzDQo+IHBlZXJzLCBsZWF2aW5nIHRoZSBzeW5jIGdyb3Vw
J3MgbGltaXRzIGRlc3luY2hyb25pemVkLiAgQ29tcGFyaW5nIGxpbWl0cyBpbg0KPiAobGFuZV9j
b3VudCwgcmF0ZSkgb3JkZXIgd2hpbGUgY2FwcGluZyByYXRlIGFnYWluc3QgZWFjaCB0aWxlJ3Mg
c3VwcG9ydGVkDQo+IGNvbW1vbiByYXRlcyB3b3VsZCBhdm9pZCBjbGFtcGluZyB0byBhIHBlZXIn
cyBzdGFsZSByYXRlIGZyb20gYSB3aWRlciBsYW5lDQo+IGNvdW50Lg0KPiANCj4gPiArCWZvcl9l
YWNoX25ld19pbnRlbF9jb25uZWN0b3JfaW5fc3RhdGUoc3RhdGUsIGl0ZXIsIGNvbm5fc3RhdGUs
IGkpIHsNCj4gPiArCQlzdHJ1Y3QgaW50ZWxfZHAgKml0ZXJfZHA7DQo+ID4gKw0KPiA+ICsJCWlm
ICghaW5fc3luY19ncm91cChzdGF0ZSwgY29ubl9zdGF0ZSwgcHJpbWFyeSkpDQo+ID4gKwkJCWNv
bnRpbnVlOw0KPiA+ICsNCj4gPiArCQlpdGVyX2RwID0gaW50ZWxfYXR0YWNoZWRfZHAoaXRlcik7
DQo+ID4gKw0KPiA+ICsJCWlmICghaW50ZWxfZHBfbGlua19jYXBzX3NldF9tYXhfbGltaXRzKGl0
ZXJfZHAtPmxpbmsuY2FwcywNCj4gJm1heF9saW5rX2xpbWl0cykpIHsNCj4gPiArCQkJZHJtX2Ri
Z19rbXMoZGlzcGxheS0+ZHJtLA0KPiA+ICsJCQkJICAgICJbQ09OTkVDVE9SOiVkOiVzXSBDYW4n
dCBsaW1pdCBsaW5rIHRvDQo+IG1hdGNoIHN5bmMgZ3JvdXBcbiIsDQo+ID4gKwkJCQkgICAgaXRl
ci0+YmFzZS5iYXNlLmlkLCBpdGVyLT5iYXNlLm5hbWUpOw0KPiA+ICsJCQljb250aW51ZTsNCj4g
PiArCQl9DQo+ID4gKw0KPiA+ICsJCWlmIChpdGVyID09IGNvbm5lY3RvcikNCj4gPiArCQkJY29u
dGludWU7DQo+ID4gKw0KPiA+ICsJCWl0ZXJfZHAtPm5lZWRzX21vZGVzZXRfcmV0cnkgPSB0cnVl
Ow0KPiA+ICsJCWludGVsX2Nvbm5lY3Rvcl9xdWV1ZV9tb2Rlc2V0X3JldHJ5X3dvcmsoaXRlcik7
DQo+ID4gKwl9DQo+ID4gK30NCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBDYW4gdW5jb25k
aXRpb25hbGx5IHF1ZXVlaW5nIG1vZGVzZXRfcmV0cnlfd29yayBoZXJlIHNjaGVkdWxlIGR1cGxp
Y2F0ZQ0KPiB3b3JrIGl0ZW1zIGFuZCBvdmVyd3JpdGUgYSBsYXRlciBjb21taXQncyBEUk1fTU9E
RV9MSU5LX1NUQVRVU19HT09EDQo+IGJhY2sgdG8gRFJNX01PREVfTElOS19TVEFUVVNfQkFEPw0K
PiANCj4gc2tsX2NvbW1pdF9tb2Rlc2V0X2VuYWJsZXMoKSBlbmFibGVzIHN5bmMtZ3JvdXAgdGls
ZXMgaW4gdHdvIHBhc3Nlcy4gIFdoZW4NCj4gYQ0KPiBwYXNzLTEgdGlsZSBmYWlscyBsaW5rIHRy
YWluaW5nLCB0aGlzIGxvb3Agc2V0cyBuZWVkc19tb2Rlc2V0X3JldHJ5IGFuZCBxdWV1ZXMNCj4g
bW9kZXNldF9yZXRyeV93b3JrIGZvciB0aGUgcGFzcy0yIHBlZXIsIGFuZA0KPiBpbnRlbF9kcF9x
dWV1ZV9tb2Rlc2V0X3JldHJ5X2Zvcl9saW5rKCkgZG9lcyB0aGUgc2FtZSBmb3IgdGhlIHBhc3Mt
MSB0aWxlLg0KPiANCj4gSW4gcGFzcyAyLCBpbnRlbF9kcF9zZXRfbGlua19wYXJhbXMoKSBjbGVh
cnMgbmVlZHNfbW9kZXNldF9yZXRyeSBvbiB0aGUNCj4gcGFzcy0yIHRpbGUuICBJZiB0aGF0IHRp
bGUgYWxzbyBmYWlscyBsaW5rIHRyYWluaW5nLCB0aGlzIGxvb3AgcmUtcXVldWVzDQo+IG1vZGVz
ZXRfcmV0cnlfd29yayBmb3IgdGhlIHBhc3MtMSB0aWxlIHdpdGhvdXQgY2hlY2tpbmcNCj4gbmVl
ZHNfbW9kZXNldF9yZXRyeSwgYW5kIGludGVsX2RwX3F1ZXVlX21vZGVzZXRfcmV0cnlfZm9yX2xp
bmsoKSByZS0NCj4gcXVldWVzIHRoZSBwYXNzLTIgdGlsZS4NCj4gDQo+IEJlY2F1c2Ugbm90aGlu
ZyBmbHVzaGVzIG1vZGVzZXRfcmV0cnlfd29yayBhY3Jvc3MgYXRvbWljIGNvbW1pdHMsDQo+IHVz
ZXJzcGFjZSBjYW4gcmVwcm9iZSBvbiB0aGUgZmlyc3QgdWV2ZW50IChob2xkaW5nIG1vZGVfY29u
ZmlnLm11dGV4IHdoaWxlDQo+IHdhaXRpbmcgZm9yIENvbW1pdCBOKSBhbmQgc3VibWl0IENvbW1p
dCBOKzEgdmlhIGRybV9tb2RlX2F0b21pY19pb2N0bCgpLA0KPiB3aGljaCBkb2VzIG5vdCB0YWtl
IG1vZGVfY29uZmlnLm11dGV4Og0KPiANCj4gQ29tbWl0IHRocmVhZCAgICAgICAgICAgICAgICAg
ICAgIGt3b3JrZXIgKHVub3JkZXJlZCkNCj4gc2tsX2NvbW1pdF9tb2Rlc2V0X2VuYWJsZXMoKQ0K
PiAgIHBhc3MgMTogVGlsZSAxIExUIGZhaWxzDQo+ICAgICB0aWxlX2dyb3VwX2ZhbGxiYWNrKCkN
Cj4gICAgICAgZHAyLT5uZWVkc19tb2Rlc2V0X3JldHJ5PTENCj4gICAgICAgcXVldWUgcmV0cnlf
d29yayhjb25uMikNCj4gICAgIHF1ZXVlX21vZGVzZXRfcmV0cnkoY29ubjEpDQo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBtb2Rlc2V0X3JldHJ5X3dvcmtfZm4oY29ubjEsIGNv
bm4yKQ0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzZXQgbGlua19zdGF0
dXMgPSBiYWQsIHVldmVudA0KPiAgIHBhc3MgMjogVGlsZSAyIHByZV9lbmFibGUNCj4gICAgIGlu
dGVsX2RwX3NldF9saW5rX3BhcmFtcyhkcDIpDQo+ICAgICAgIGRwMi0+bmVlZHNfbW9kZXNldF9y
ZXRyeT0wDQo+ICAgcGFzcyAyOiBUaWxlIDIgTFQgZmFpbHMNCj4gICAgIHRpbGVfZ3JvdXBfZmFs
bGJhY2soKQ0KPiAgICAgICBxdWV1ZSByZXRyeV93b3JrKGNvbm4xKQ0KPiAgICAgcXVldWVfbW9k
ZXNldF9yZXRyeShjb25uMikNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIG1v
ZGVzZXRfcmV0cnlfd29ya19mbigpICgybmQgcnVuKQ0KPiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBibG9ja3Mgb24gbW9kZV9jb25maWcubXV0ZXgNCj4gICBDb21taXQgTiBm
aW5pc2hlcw0KPiAgIENvbW1pdCBOKzEgc3dhcHMgc3RhdGUNCj4gICAgIGxpbmtfc3RhdHVzID0g
Z29vZA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBhY3F1aXJlcyBtb2Rl
X2NvbmZpZy5tdXRleA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBkcm1f
Y29ubmVjdG9yX3NldF9saW5rX3N0YXR1c19wcm9wZXJ0eSgpDQo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgbGlua19zdGF0dXMgPSBiYWQgIDwtLSBjbG9iYmVycyBOKzEN
Cj4gDQo+IFRoZSBkZWxheWVkIHNlY29uZCB3b3JrIGl0ZW0gdGhlbiBvdmVyd3JpdGVzIENvbW1p
dCBOKzEncyBsaW5rX3N0YXR1cyBiYWNrDQo+IHRvIERSTV9NT0RFX0xJTktfU1RBVFVTX0JBRCBh
bmQgZW1pdHMgYSBzcHVyaW91cyBob3RwbHVnIHVldmVudCwNCj4gZm9yY2luZyBhbiBleHRyYSBt
b2Rlc2V0IGV2ZW4gdGhvdWdoIENvbW1pdCBOKzEgc3VjY2VlZGVkLg0KDQoNCkFncmVlZCB0aGF0
IGl0IGNhbiBoYXBwZW4sIGJ1dCBvbmx5IHdoZW4gYm90aCB0aWxlcyBmYWlsIGxpbmsgdHJhaW5p
bmcgaW4gdGhlIHNhbWUgY29tbWl0LCBhbmQgdGhlIGNvc3QgaXMgb25lIGV4dHJhIGxpbmstc3Rh
dHVzIEJBRCBhbmQNCmEgbW9kZXNldCBhdCBsaW1pdHMgdGhhdCBhcmUgYWxyZWFkeSBsb3dlcmVk
LiBSZXNwZWN0aW5nIHRoZSBmbGFnIGluc3RlYWQgZHJvcHMgdGhlIHBlZXIncyByZXRyeSB3aGVu
IHRoZSBmbGFnIGlzIGxlZnQgb3ZlciBmcm9tIGFuIGVhcmxpZXIgY29tbWl0LCB3aGljaA0KIGlz
IHdvcnNlLCBzbyBJJ3ZlIGtlcHQgdGhlIHVuY29uZGl0aW9uYWwgcXVldWUuDQoNClJlZ2FyZHMs
DQpTdXJhaiBLYW5kcGFsDQo+IA0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczov
L3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDkwOTA2NDUuMzMxNjIzNi0NCj4gMS1zdXJh
ai5rYW5kcGFsQGludGVsLmNvbT9wYXJ0PTE1DQo=
