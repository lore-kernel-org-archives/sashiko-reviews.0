Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798084333;
	b=MaJgSwm8dvon0lEnPUZOJ19tXHDQG/vwg0Lx6JTz/6W6Infai01YBSj/mZnLNBBWW3NU
	 7vfviBsaUXI39mHY2qkxA6KQIPaHfHzlfdsajvTUIHXRXhzrlg9elB60EP0iOeZtQAkcC
	 Tz5rWEHmCjBKhxpv6t+UNtBUescLdT21qGslBQ0huUF/ZWCkp1fZ6Jd/dNESeOSu/0wnb
	 NK75/AWsYC+/0d4McyegPG0HmVVs8cn8g9yemQzeUzCf740jFnGsKV4odOK0zI1fUicTt
	 18RyW8DpREwbXg1MILYOiTjUN7BYrowMw8q7Zix7Y0TXM+lrskPyXrlvuM5HMXArGiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084333;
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
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=14zRC6HlfamXVcs+j0fh517BUpTbuUHmdudnnZ1wXbU=;
	b=DEGZnFy6HuX3qEyqAWzWtkUL8Jq3Bef+y/a1lkUU8+7VwG4lQc1SclUvXA7A6HcUttkY
	 X4oHN+HvO+yVaGTOgapqxzdn4xTr4z+Zj4fboYb5CzJ+TvWbr5AhIOTrqx6ESIeGl5oba
	 FDVBVGAPJXJZXUmbiSYJvQRp1NJRXu4g23RRrraPcZrvRqE/IkfaBpeTXYjdLVSHRovVr
	 HEgz0bKWWfBK75LkM0w9VOfvcS0npvmGs/CoprB6bLZlVmmDBHOFPajK/wwsWqf9PngYN
	 Nt2EqrW1vaBL3StWurPoG1cTkgM3fHbF2u+W9URU5TbWiWJL8GtxZXfumCoCxdTgMHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BOv5QXnD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4B6606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 03:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BOv5QXnD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798084333; x=1829620333;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=14zRC6HlfamXVcs+j0fh517BUpTbuUHmdudnnZ1wXbU=;
  b=BOv5QXnDKwLeYgCAFmmzzUNg8MkmNNP9cZZlFnr8O7PAnZjX94atNqgK
   YM+vYuf+ZDWoZHc6Ptbsn/rEiOETdmOsuwehfodvFz0NcEYUQjoxbdTLm
   OoidO5Y4i82cDeseDqgXv9Ujwpj+OixqpOrVtEV8VAA8FAlsDWF2WG389
   /pif8S54gc4RO321Wf6UxCzQW1OYwwqRw2QyP/qlJWhY9hkOnz6zcbTwA
   H2b/MOZzxtfgmF11XTN/jP3JLAu+vlCLMC1YDbIu6IL/g1Vlh5vTLybyT
   ziw2qbXj/qjATVMVkcD2QeEcbodfhwBnAz311SjNhhkZTzR7jrgyAVJuU
   Q==;
X-CSE-ConnectionGUID: SOIQfZVVSbiGPvyFumG+FA==
X-CSE-MsgGUID: bk2fJNhvRI2hBEst85pCEg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7264007"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7264007"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:52:12 -0800
X-CSE-ConnectionGUID: A+B7PzBLTROXte1cDTYcBw==
X-CSE-MsgGUID: bUacSCCCS/mXNg7L2yLlLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19342893"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:52:12 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 19:52:11 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 19:52:11 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.69) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 19:52:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zFN3qjTazZqKHkYe6u0mtOTezw0IqJBoIKVuib9vxQwQsLrJ3H29A5rJoj0bpef0pQqhYNPLirXRlJW9Qc711MoVC4FIjI/mcM6GCegOdf6zs/fkT7GzDniQIEQLXGSCU02uDLpJeA/SVsLbEOqQbcf0VNC4TLbfgHtXONCwHRIYAsHks0mqB6AL/AkK1ZUOKeN64PzcbtlvgqtWtAa8QHhH7vKlCMWa35T2A6VtVwGbLvNRaCNrNArlP1Pn6lYGuKHJN6anSBc7xvieuZSx8AMxs1YiTTQKokAJaa5UXZMYvnkz1Wg9uzds1SbggVQgnv1lpaUErDXuPs5TuhLdVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=14zRC6HlfamXVcs+j0fh517BUpTbuUHmdudnnZ1wXbU=;
 b=V/KAifQOpUgQo6eo6fHEWTeA5LpcQZCOtck73jLD4k4yX7opxO49n1rhGB/XoAteg1Z567Nms7d0L7iyHUPFXkymxpOEXJLTNNlDaRHGkmysCC3PjAp0QoXfmHERoacBvKS9jl1vfHOV3nII+cgEYirPRYIEVeeqaISPog5v8BigTSKNYyH+pTqqOd/5HMDjnlIE9eDfeO8gEe/PCGB2L4brDfQ+Ufi+fAOzjlC8crxXfW0xhWiPj39c/RiYAw0XhbP2lHeAgeE1E8j7URVpW96rwfYc+R4m0bxJCyl/LnceUUmZe7SaQFMkLVeKIs5Evs8os5WbFIL0SYtFutVlyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by SA1PR11MB6710.namprd11.prod.outlook.com (2603:10b6:806:25a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 24 Dec
 2026 03:52:09 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 03:52:09 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v7 03/13] drm/i915/display: Add the DP symbol timing
 generator crtc state
Thread-Topic: [PATCH v7 03/13] drm/i915/display: Add the DP symbol timing
 generator crtc state
Thread-Index: AQHdiH6FlNsT6SeZ5kCfJ5uHVbfHRrdV7xiAgBWySIA=
Date: Thu, 24 Dec 2026 03:52:09 +0000
Message-ID: <SJ0PR11MB5039E0460BE55A8EC92CC3C6BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-3-3565f5ad9bf3@intel.com>
 <sashiko-outbox-260523@kernel.org>
In-Reply-To: <sashiko-outbox-260523@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|SA1PR11MB6710:EE_
x-ms-office365-filtering-correlation-id: bee2dcfc-2086-44b2-c0ea-08df61714907
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|38070700021|10067099003|261022075727099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006|6133799003|3023799007;
x-microsoft-antispam-message-info: fvZ5H5+Q5vsxz7yIzEx8W1LT9DHE/ulvGjV05uBlU8rtju5xqa+6deYkA5MfG8x25ykhORq60a6zFYDjrYOI0i5sTPpyA3PA2XGnCWlIDgg3/tmiveEj6wfTNYPW9yz9SQEYWYwSftL955cuhstljD6D0Uq/2n/+8UBgs4YK7dGB0cnC6fvQu7MA/KXvoTnTJY2ivsMIq0P42l4VeVzvylzj22BNtV/eTXheWX/ujlGsSgxJ3IZzrYDWAYaQhNP6rVK/SjId0P2gkKtk1O9ViGIGWqLucQT4eUswT0dRVWtBDJmKa69KCZ2BXnIE98mUn8kYM5bHwVtxJy661AaMnrz+pdokKvcaQmfHD+AUEIJcA/s+SFVHXllrolC3D0rC1wZfBlB5ASF3TKplEJo2CC0kD8o0donl6IFZ/omDhIpBW8/OvioR8rKqQnYjWPqEVeAG3Dl+3HqGW08xoyrfhvd4sqerPLyIlH/l8o7VExXDpFE0mKRlomYChZIAuM2QcoLktP9Oilau+hR5EGSpSIMM8FoUXvVMltKXBdf4vmt2NM6kC9aNXf3913obMAISt+EJpAu3Ne0AbeMOzztLScHUbREsMKuqlCT56y2Zxa+EXmGbNDMWqLim9zn/RZT6UYrNLuPDt/eLZySo6+M90aXuO8G71wBtwn+WUJTVGrM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5039.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NW1RcmovZXliMFU4NnNGM2E2eWJoekdodElWbk5hdnRQNUlSSWhtbWFhaUZT?=
 =?utf-8?B?MFJtTFZXUDFFWkNrSU03ZWVFSklocEtDKy9mVDNWN081RUlBQndUeGI0Z2JF?=
 =?utf-8?B?VkxtWUM0RjQ0bE5WVlhTN0ZReEFxZU05K2hwa0g2dkkrMktpRGJDYXlxN2U5?=
 =?utf-8?B?VyttakYzRU5EcnUvT1RDUnR4ZHBBd1pmZkZ2cEdrUk1ER2ZaRFNjcWxqdXdj?=
 =?utf-8?B?QVVHSmFZNFJpbHVUdytSYUxCd0Y2UDRNOFJMR0tqaXY1RENCYnMwTEM2bUJG?=
 =?utf-8?B?VE1uUFdUN2k1R3crbFo2S0pSK09vVTdZWk80NlVLV3lKOW1UQU15YmU2Zkwx?=
 =?utf-8?B?d0dBbEUyMlRtdEtRL2lJeXBJWEdIVFpXQkxSejFCbXhpM2lDY20xWWZHMFRa?=
 =?utf-8?B?S2Z1M3BQSlRSM05JUnRLdDJIY1djTHBtaTNqOG5CUDhnVFRoQ0xxMkY0V2M3?=
 =?utf-8?B?SjdzS2pLWXVQelk2UGduSXVqWkxCWWl4b1Bma1ZYb1g0ZTBoTHUxQzVQYzhT?=
 =?utf-8?B?ZmpDeGlTVjlEZXlNTEJseldWTjFySU9ZcmJYSW0xL1JPWmZOOXprT2JDZFZ6?=
 =?utf-8?B?MjJ1MDY4aklsL21GNGlKL09Nejl6YnY0bUl4RUFkQ21UQUxxd0xEenF6dEts?=
 =?utf-8?B?WFRYM2xzWUY0RjdQeTd6KzJmRVd0b3ZRK0xzeGQ5ejg5T0JrNDhPbkg1L0dh?=
 =?utf-8?B?UkdyMHBFRTM3NFd2RC81NFVySEJEdHZIamxaZnY5NFcwMld0MEgzenk3aDBa?=
 =?utf-8?B?a216YWpyd013ZFJXWmZwc2lCUkRPdzF5R3NaT3pmQnBtSXFVVzBudUxFQVpN?=
 =?utf-8?B?ckdPWjJvOUhiYmJhUGkrODdRekFEZExVZkx2R2tidjJhZy80QVlJd0kvQjlq?=
 =?utf-8?B?YkNIcUZCK2NSSk1WQ0VmMkdnWUtDQS9RWEJxVVA1NjUrelJEajBOZlNRSUwy?=
 =?utf-8?B?L0hydVlNeHFtcGI2d1NFTHE2UVVkbnVhSVBRaU4xeWtiOUhhMXY4c3htQjVa?=
 =?utf-8?B?WXZ1T2lZTlIzK09VU2V1V25pL09ZNit5bFVQaHk2bVlKdmhrVmhydncxK051?=
 =?utf-8?B?cFRkbWNQakxHWHNDaHRaWDV2SGhqTVpZald1ZWg1Y3YxaTZBT0lnTjhaTzlp?=
 =?utf-8?B?aVJDc3RDOUtzWG5yUVRiMlpIVkxNSjMxTXlDT2lWOXdlaElVSGdOaTJRSUpN?=
 =?utf-8?B?clM4RGJ5ZGNiM0dhYlp2czZVUGNDWGJEREpoY0tvS0pWdVlBWklYVjVRL3cw?=
 =?utf-8?B?dk9oOGtmRDVOSGlEY3ZLRzNOVmpMTXNHM2FJcVFXY2Rzb3ZnSjFXS2k4d01V?=
 =?utf-8?B?THd6YWdVUmlQL1VQa0k5SGhlS0hnYlFBT3dwTDdPTk1wdWNrc0RzOGU4cVpS?=
 =?utf-8?B?ckc3ZWlPd0NuR0E0WjJRMzI0alkyUGVHYUxKenhhTXM4UFN4elhOQlN0UzJh?=
 =?utf-8?B?cE5UaGg0OUN2ZXUwVDBjMFl5YVYzMWpxY2E5S0VyeGV4VWtIOFRrbG12d1NM?=
 =?utf-8?B?VW1PZElNS2ZqUmFYOWdKbHp5OVpQUlhMRDdkK0k0WGwrdXZ2dGdhYVFIOTVt?=
 =?utf-8?B?Y2xqdkVOZ0dwSUpzUk54bGRxMkhEVFVlaVg1OVBqQXpjZTlyMS9QMEFVUHZL?=
 =?utf-8?B?djB0cWVrdG1Bb1UraDRDODdRZHlBOFZ6Ri8wUWpsVEp2cEJTWVpMcEZKTlcr?=
 =?utf-8?B?SnBkdXlWSExZYnFBUlJJdG9JTHZvdlFlMGIzaklNR3U1eTR5a0wraWZUSVNl?=
 =?utf-8?B?dFNOUUM3Tms1eDc0azFudDBTY0NuMldKRVdxOHBuTlBSelAwVERwMlplZFNI?=
 =?utf-8?B?WStEOGwrdFFJRG1HUUh3V0o1TGNLcnV1NEtyU0R0TWliOVpLOVduUkxZWnNS?=
 =?utf-8?B?RHRnQ2p4cFkrUzVVVGpWVS9aNFlGZFhMaDBSdjlRWmFQUzhZTkN3VVI1T3FW?=
 =?utf-8?B?TzUwNlZwSlV2Nm8vbFVSNUNReUU4NTUranV4ZStsTzV4eTJXN0NOcUtBSmZ1?=
 =?utf-8?B?MjllUW15d3lvNkEweWRkSVFOYk1idFNDZ3AyRFVtODFVZjdOYTNKZU5nOFNi?=
 =?utf-8?B?aURzOTRGNHVIVUtTZUJnWDJjd29RNDRXK1MvT3l4QTBTd0tKeTY2dnhDR2Rt?=
 =?utf-8?B?cUxxNys0OEovMTFuTi9lL1pBWjRidG84Z2lzd0dKc1Vhaktra1NiSEJ1Ukl6?=
 =?utf-8?B?MXpjc1JUd3ZQdS9Ta2xKazlhOWZhWDZmenNKcVNkNWNIbUxmWGZwWE9pem5G?=
 =?utf-8?B?dEtQV3VWYk1aQXVXWG1vMXdXcVI4azFZTVVZTWJGb2NtcjlNSnNOYmhvUVQr?=
 =?utf-8?B?eTUvSnFPS21LWEJFVE5OY09BTE1hV3oxUUxEaTdyNEJMRTE4bmgvZz09?=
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
X-Exchange-RoutingPolicyChecked: UgftQAlBjNHgf6sr1WhrfFKGKiYbHtqbEf1zsYeWU1PzLvqMUOPAtTKZrMXfVVnLBqBHQ/6gCNBcNOOwmqDRK509DCuddOtRZppjw1jQPoOy5xs47ep0kTYSsDfqmfR9EITXj7zJA3vZdVdAAKPqexqQP3xyr/0NawNRV/+s+kVmIRvdsur1gdJdQRDg6et1OVumP/URPHJVgJ8bNVCSv9pCWMu+6/ULNDY0WoFEt6nOf8cJkSlYpaWu+04eEjgnqaieTkZIUzOEdpNA26r+1nNlJHxrG0ORUSNcbeIsxnlXzeqFkxMu9sYoLvtBgU0Klt08feli383ZudRmUMVoxg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bee2dcfc-2086-44b2-c0ea-08df61714907
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 03:52:09.3935
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 87namX7KK/gQSBtjeB8Sc3KUJYUjlb3xPXYG04ALBl5/8IwXsKaaXvnInd5rqYgSlAWZ5YS0DyBCrCIZ0Uc6Vg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6710
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIg
MTAsIDIwMjYgMTo1NiBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjcgMDMvMTNdIGRybS9pOTE1L2Rpc3BsYXk6IEFkZCB0aGUgRFAg
c3ltYm9sIHRpbWluZw0KPiBnZW5lcmF0b3IgY3J0YyBzdGF0ZQ0KPiANCj4gVGhhbmsgeW91IGZv
ciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwg
aXNzdWUgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0xvd10gZHJtL2k5MTUvZGlzcGxheTogc2lnbmVk
ICVsbGkgZm9ybWF0dGluZyBmb3IgdTY0IGRwX3N5bWJvbF90Zw0KPiAgIGRhdGFfbS9kYXRhX24N
Cj4gLS0NCj4gDQo+IGNvbW1pdCBmNzlhNGQwYTE1YTQyNzIyYTY2NjlhMWE0NDZlNzQ5MzM3NTI1
ZmUwDQo+IEF1dGhvcjogQXJ1biBSIE11cnRoeSA8YXJ1bi5yLm11cnRoeUBpbnRlbC5jb20+DQo+
IA0KPiBkcm0vaTkxNS9kaXNwbGF5OiBBZGQgdGhlIERQIHN5bWJvbCB0aW1pbmcgZ2VuZXJhdG9y
IGNydGMgc3RhdGUNCj4gDQo+IFRoaXMgY29tbWl0IGFkZHMgdGhlIERQIGxpbmsgbGF5ZXIgc3lt
Ym9sIGJhc2VkIHRpbWluZyBnZW5lcmF0b3IgcGFyYW1ldGVycw0KPiB0byBzdHJ1Y3QgaW50ZWxf
Y3J0Y19zdGF0ZSwgZHVtcHMgdGhlbSBpbiBpbnRlbF9jcnRjX3N0YXRlX2R1bXAoKSwgYW5kIGNo
ZWNrcw0KPiB0aGVtIGluIGludGVsX3BpcGVfY29uZmlnX2NvbXBhcmUoKS4NCj4gDQo+ID4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheS5jDQo+
ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXkuYw0KPiA+IGlu
ZGV4IDE5Y2FhZTYzM2QyOWYuLjVhNTgyMjJlN2I0ZjQgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5LmMNCj4gPiArKysgYi9kcml2ZXJz
L2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXkuYw0KPiA+IEBAIC01NDgzLDYgKzU0
ODMsMTcgQEAgaW50ZWxfcGlwZV9jb25maWdfY29tcGFyZShjb25zdCBzdHJ1Y3QNCj4gPiBpbnRl
bF9jcnRjX3N0YXRlICpjdXJyZW50X2NvbmZpZywNCj4gPg0KPiA+ICAJUElQRV9DT05GX0NIRUNL
X0kobWluX2hibGFuayk7DQo+ID4NCj4gPiArCVBJUEVfQ09ORl9DSEVDS19CT09MKGRwX3N5bWJv
bF90Zy5lbmFibGUpOw0KPiA+ICsJaWYgKHBpcGVfY29uZmlnLT5kcF9zeW1ib2xfdGcuZW5hYmxl
KSB7DQo+ID4gKwkJUElQRV9DT05GX0NIRUNLX0koZHBfc3ltYm9sX3RnLmhhY3RpdmUpOw0KPiA+
ICsJCVBJUEVfQ09ORl9DSEVDS19JKGRwX3N5bWJvbF90Zy5odG90YWwpOw0KPiA+ICsJCVBJUEVf
Q09ORl9DSEVDS19JKGRwX3N5bWJvbF90Zy5jaHVua19zaXplKTsNCj4gPiArCQlQSVBFX0NPTkZf
Q0hFQ0tfTExJKGRwX3N5bWJvbF90Zy5kYXRhX21bMF0pOw0KPiA+ICsJCVBJUEVfQ09ORl9DSEVD
S19MTEkoZHBfc3ltYm9sX3RnLmRhdGFfbVsxXSk7DQo+ID4gKwkJUElQRV9DT05GX0NIRUNLX0xM
SShkcF9zeW1ib2xfdGcuZGF0YV9uWzBdKTsNCj4gPiArCQlQSVBFX0NPTkZfQ0hFQ0tfTExJKGRw
X3N5bWJvbF90Zy5kYXRhX25bMV0pOw0KPiA+ICsJfQ0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+
IFNob3VsZCB0aGVzZSB1NjQgZGF0YV9tIGFuZCBkYXRhX24gbGltYnMgYmUgY2hlY2tlZCB3aXRo
IGFuIHVuc2lnbmVkIGhleA0KPiBtYWNybyBpbnN0ZWFkIG9mIFBJUEVfQ09ORl9DSEVDS19MTEko
KT8NCj4gDQpXaWxsIHVzZSANCj4gUElQRV9DT05GX0NIRUNLX0xMSSgpIGZvcm1hdHMgbWlzbWF0
Y2hlcyB3aXRoIHNpZ25lZCAlbGxpLCB3aGlsZSBkYXRhX21bMl0NCj4gYW5kIGRhdGFfblsyXSBo
b2xkIHVuc2lnbmVkIDEyOC1iaXQgdmFsdWVzIGFzIHtsb3csIGhpZ2h9IDY0LWJpdCBsaW1icy4N
CkRvbmUNCg0KPiBXaGVuIGJpdCA2MyBpcyBzZXQgb24gYSBtaXNtYXRjaGluZyBsaW1iLCBtaXNt
YXRjaCBsb2dzIHByaW50IG5lZ2F0aXZlIGRlY2ltYWwNCj4gbnVtYmVycyBpbnN0ZWFkIG9mIG1h
dGNoaW5nIGludGVsX2NydGNfc3RhdGVfZHVtcCgpJ3MgaGV4IGZvcm1hdC4NCj4gDQpDaGFuZ2Vk
IHRvIHByaW50cyAweCUwMTZsbHgNCg0KVGhhbmtzIGFuZCBSZWdhcmQsDQpBcnVuIFIgTXVydGh5
DQotLS0tLS0tLS0tLS0tLS0tLS0tLQ0KPiBVc2luZyBhbiB1bnNpZ25lZCBoZXggbWFjcm8gc3Vj
aCBhcyBQSVBFX0NPTkZfQ0hFQ0tfTExYKCkgb3IgYSBkZWRpY2F0ZWQNCj4gMTI4LWJpdCBNL04g
Y2hlY2tlciB3b3VsZCBrZWVwIHRoZSBtaXNtYXRjaCBvdXRwdXQgY29uc2lzdGVudCB3aXRoIHRo
ZSBzdGF0ZQ0KPiBkdW1wLg0KPiANCj4gLS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6
Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEwLXZsay02NDAzNi1kcC0NCj4gc3ltYm9s
LXRnLXY3LTAtMzU2NWY1YWQ5YmYzQGludGVsLmNvbT9wYXJ0PTMNCg==
