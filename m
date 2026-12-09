Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796788338;
	b=O8G9ix4NrlkZIEkOHBdfi0fIT4IwDwFX+GJKAGZ30cfkBJtWuA0h5aOQGkiz2BpSh86f
	 sV4TKNNJDTpfXke2jAnPk+q9WiiQ6HDWmU/HR4yDTXBFcf7GvjtyvT9o0Ur8/3E/ycI9a
	 XSmuYGYU9OOnp9AJg9maVHrUMWJ9s2xynvleTRN6t7fQZYLMSN1GbZXGp+r/l9Vk84wLo
	 Rf6mo/on1uhutdS7A3tCJmQP/OkQUorCNT3X8VlAkjzizhNj6ZkylV1MeOkNH2y+duWaR
	 EK/UStHYfIYrY45Oymv/vb20GsBEgUpwVpWpCYQZtAIpU/T8pqzk8HCYjUylzm5qEWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788338;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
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
	bh=S+3/e8lwnMF7WFC7TdBkvTThWe2T02d3vdQfYNVvuDU=;
	b=4w0yoVoP9zUFPfhcKBar954jciiZhKhiu4e7O04/EESWKANgMez0iFLIKQDa20c4C+QL
	 MkDwoKEPoZVX/ZKVJGlnbENkD+FpzWyQj7qHRiaGb97FIOLV5mrRIbd+QSw8T9R1htE75
	 EOzPokMF3PnIJ3Kcv0oixUaEKdnYyjUv7zBWPxIlKfpljxR/axr9zuVk4TU65OsbmbpnH
	 H+2K56u+ysin603VabP8MJ2fBwZKFlikRVftHu8fjim81sub94FQle4dGNcczuIeHabc5
	 NpipK0Mo3rU6u8IDjDxWQaBVlcud/AMnfECrCQNbC2AroPNetlhMw1bA82+442x+UJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XPTuw8WX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71F9606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 03:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XPTuw8WX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796788338; x=1828324338;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=S+3/e8lwnMF7WFC7TdBkvTThWe2T02d3vdQfYNVvuDU=;
  b=XPTuw8WXI+zVTuESgL91Mr3hZZbmabLOfNSg6zpUvyIdERRsgVjsnWvL
   2O1oHeKxG+M2OV+SRcJB20Qr/MfJccDEf5zluDlzRzhE1xBFkWG3DLMyn
   1sTeHTjaMx1zLtUnQbDoqkwJCiHlA4GmJWVbwYxd0kMDd+HamUY4htShc
   tvVwjvZVPuEOkMSAoeS8SB7FnOYtK3BzdAywSHp9JR0G+4tvBlI/1sHpw
   pQInHLPcTZ1W+gn71ZQztDMGLQvL/ZWI3qSVQ9k0PljG7+59/YQlVT2Md
   iGRS40xYPGWlxUQ9S5KwKwKyMFvHsRXkluyuzK28gGvJ0ipbTdvcr25wj
   A==;
X-CSE-ConnectionGUID: SBauIAiLSFGeuJIg4Ggk9A==
X-CSE-MsgGUID: iVf8v0ZtRGaJCdXF02qj6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687376"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687376"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 19:52:17 -0800
X-CSE-ConnectionGUID: VwzrLVPXR5ee9DE1RY2RiA==
X-CSE-MsgGUID: cyuQPHkSRqqwWOCnH6wtbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15275045"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 19:52:17 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 19:52:16 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 19:52:16 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.68) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 19:52:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xt/puUlS3D/sG8DEulN9TCI6dHLTy+1/Hj+3T137tBq8DwfzKm3r6k/0ARZ5oZnswjcMb1IkZSpWFuFNoIV35C/gjJ50R+4Pv+IqkGKu4FQF6h4has1w79sdnq+0qQWjHGkW9QtMQgteausks2kiqukwhzhCUdEpkMG/HRc+32QnMzpIc2cmiflia1Z/n9HYtCq13LjjG0McoXeqK4qV/K48tgogwR3i9ZDdvIJQ6O1TCIL6pWKvzcNngU1AFP4rpLsxCrgnxABcGulKvbIAFh2y5+94FWcIZM1lGWfQ6gvcI720JT2XaGX84hfYTCKu5jQYgbWgfzBZtOGIs4DFWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S+3/e8lwnMF7WFC7TdBkvTThWe2T02d3vdQfYNVvuDU=;
 b=ClyWiOVlqunW7Sxh802UsMIDVg9CDbDhwef56RvUYUsli453J+FYhfKNKw8T/5oRImWng1Y9b4nKSrVfZHTMFpSfcQ36ShGCDR44kimJmJlSuvwCjFarL6PTjr4JqS7nCOY3xCOc94EsGR+8Q/y0OGkURUJ1TmmAU5/oKmS6T/TuN0k2RVBC83+MJMEbSd9aSKDUsKEZdOR10eXg98dunYi0NmG+RUsYyLZqFTPSP+ok7yXuZkOfQXu3/+HA2ynalARoPHm7YZD3iuyu70drst7nBhGtPn3R1fQvTtq2DasQEXcslhvYI/AIx5fVyhPbL/yiX/IKpSW37wDGqg1D0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SN7PR11MB7538.namprd11.prod.outlook.com
 (2603:10b6:806:32b::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 03:52:11 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 03:52:11 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: RE: [PATCH v3 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
Thread-Topic: [PATCH v3 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
Thread-Index: AQHdh4i7g77ITMEZGEKpdF8+PLwMQrdUCsGAgAAGyXA=
Date: Wed, 9 Dec 2026 03:52:10 +0000
Message-ID: <DS4PPFE901A304F0A405C61021693B50B6DE3552@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
 <20261209025429.2998691-18-suraj.kandpal@intel.com>
 <sashiko-outbox-257972@kernel.org>
In-Reply-To: <sashiko-outbox-257972@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SN7PR11MB7538:EE_
x-ms-office365-filtering-correlation-id: 5fac991e-b8b0-4efc-127c-08df55a7cdcf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: +CTkhr/aAqr4pHPU21IIDxLMzyWHaICjSNbz03a74yBUCAqcs9vlhqkhlKAFKFxzbXNKPidibapgzhEXXxWDZBFaWY/i71ArgKN3wRQ2alb1RFNO1TFbIwXttSscsuY6gDJK2RjGIfRBhVQ38Kwu8pi27DuD+cvbKFElELMxck+eyaEHe2MtvkdxiYzbwrSQAaMgpxsoUmnS6S52P7zBV8y3mPLtvyDPde5NHphfb6eWAsbxTf8oimpkWmkiU0s+C/GNiri6ig+tEKajUMXDKAL+18cMb2tIwb6tvokeJRyWYQgMf/SAvUd8YZyIsdL6f7H3ZKwCgEvbAdxZzhJXgNkqUpmQo8kTBIP8g4Xw36zFuZVrcMZvPvRtWteVhgRsZyOu6tIdcTPO1bLYHmP+U/f9PYFcbQ4Ug7yGc4+j8zqpLydUZDTfdQtlOv8CtIeEMHNzncEAy9j31hcb/TW/fs+4xmARs0abba0tooZJA+pdaYzjHEb0sN3TI1n5lL/tgoPpBkuhiRcq1ZXpX9RojLP8ZuvPwk2Nx85k0nAJG3xbapRFEut/U53iS8xkC2wJSaNLnVRAaklLpPp9a9HJVMALoLoAK9mJl5ut5sIB0qCrJI+Z0X2oIsjJvxBtMs0CjtH10RJrm1+VujDHLOcvYP66nY4LaiCaD9yB/ltcXEA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?anNjdGttQ2dWOUdlNGppc2RPbjlxQ2ZIT0N5R2lWMUdncTVCQjFLSnZCYmQ5?=
 =?utf-8?B?SXY2UXQzZDhlNnRxQURreXUwbkpYWkJLN2lqbEhGb1ducHQ2L0JEWC9pZmQv?=
 =?utf-8?B?NDRXaWJ6bFBVVFNaWlA0WGZnVTBtSXNUSFd4TGZDc1g2dVVzUUVaRzJ3RUJI?=
 =?utf-8?B?VHhqN1VvbDhSY09HQldhdkVLZjU4V0pGMDFTS0FwWEp3OEFkTjdLTUNtWk9N?=
 =?utf-8?B?WTE4TVJoM3o5dWNDQStTbDVOVFp6VXlkMmdraHJKR3NBVXkycmRRNEJIY0Fz?=
 =?utf-8?B?Tzd3cEJGRzFqMEJxb2ZLc2tGOHp0TjFtSHQrWE5SamFSNlJyTE5xQ1ZGTXhj?=
 =?utf-8?B?bjdMZit5bUNOV2YzVlhYQWg4dk05bitEOStSdklkd3JLQlFxcE4vZUxQNktj?=
 =?utf-8?B?bStUOFNMVFlqQTBGVzZONEZxbmJPUFppNVIwcGhuanVDUkdxbzE1OEVHT2t1?=
 =?utf-8?B?eHZxN0h0REFETnkyalNkanBuSEhRZmNiM2pDQ204bjEwRGtjWEkyNUg4UEsr?=
 =?utf-8?B?VEZOVVUxa2RCbzEvc1R4d1hDcWR2a2F5R0dCZmFyWTRmRURuekUwTmZqYmpy?=
 =?utf-8?B?VGJNSm9LNHBLeHdoZ1ZzdTNEVWd2eExLc3owRWZna1M0aTRyblVzWWhLK3ZY?=
 =?utf-8?B?SzJaQ1J1TmlxV241SHNOM01maFl2M3BpZU96SXgrK0VHVGt5bmxPbXVTczdq?=
 =?utf-8?B?Ykx1WDFzdWQ3Q2YzZ1NQc0RPZWJjTVVTV0pGdTEwQWNRekFadERFbUN0RnIz?=
 =?utf-8?B?Zy84NDRmbEZiVkVvOFFtRzdDVDVlOVA1VkF4OXIxT3pUR1JHRTc4WDNua0NK?=
 =?utf-8?B?K3ozR3ROY281VWF6aS9Day9PVzVub1JWUzVYV0V2MlNtai8xaWhtVlp0Z2xY?=
 =?utf-8?B?dVpoNDJEekNCWE00YWwwRU1NRnFBcmQxWFhLY0FlaU4rai9PUVMwa1hZNm9W?=
 =?utf-8?B?dEJoMDBjNDhmdnE2ckpCUml1MUZta3dPbkdjMmpSWGFOZ2pPWnBUNS9lZFIw?=
 =?utf-8?B?bXZDdXJ1NWpQL0pMK2pHa1Rvbm5Xbm9Bc3NkSlI3WnVWQ21WcU1WL3BIQlBJ?=
 =?utf-8?B?S1B6ZExTKy9YMWNsbm5weVIzcmh0Q1RSYUduZm1JQlhZMUZlbTBUZ0t5Nndu?=
 =?utf-8?B?QlVKUlFwSVlpRFF2NVE3eDZtb2JZSE9KaGdGWGVhaDl0VGQvYzNLSGk5V3lr?=
 =?utf-8?B?c2szWXYzR0JBdGdoY3g3VGt4c2o0bEZiODhJVUp6TitFejloUmE3cmQ3UEV1?=
 =?utf-8?B?TVNsZDZ0YXAxeHhLNHc5OUZlVFVkRXU2d3NZY1JocXRvT3NMcGx6MG1sU0JW?=
 =?utf-8?B?dTVOejJIOHRoVnpIZEhGQW1VQmFVeFkwcU1NdFZ1WnNMUWZBc3V2MHR6V0pW?=
 =?utf-8?B?c1o5OEtBeFhyci9wNVdtci9oNmtFWGxsTnREcHp2Rmk1d1pZSzRMZHFGUk5I?=
 =?utf-8?B?L0tocTViV3NGaGM1bXVNWkU3K3ExaFA3VlVjcFdXNmFqZVo3SVVsNmZldmow?=
 =?utf-8?B?WGt6L2hpR2hNa0lRZHkvNEhPSHNTTHpGYm5zNXpJQ09FeEN1WndEL1JSRFcr?=
 =?utf-8?B?Y1lwTVcxSC93cTQrbk50OHVtRmhEOEMzMXlrMEFjWi8zZTdxclp0Vk9uVzZp?=
 =?utf-8?B?a3R3a2c2NjhVbFhQMHg3N0gxZHpUdFRkZEZpanR4NHVFQlh4ZW5LQkFZTE9i?=
 =?utf-8?B?V3liak43d1VXS2paRmNHVERleERnMDRnK3h2djFBWTFKOWgyMlFlREpocGZq?=
 =?utf-8?B?S09FUE82dkt0amNoNkNtWm41bnhpcG8zRUxac3R1SG9RZG5yQ2cyOGZXN2ZO?=
 =?utf-8?B?cUtETG94R29DcXA2bkJSc0hRdDV0bVBKWHE4L3A1NThPTTArdW9JN3F4V3cv?=
 =?utf-8?B?QUNwWVpRdDRHc0E4N3pjeXFBOW1HcnV5WUFDS1J3cFRQK051bEw4NWM2Vk13?=
 =?utf-8?B?bU9ZZSt4MFNqNHI5TVN5R3pSRzE3RXlYQXZRbmpxSFp1UDIvR3BaZllpSDQz?=
 =?utf-8?B?ZUxHcFJ3dFFNVTNzOGVyNjhMNHhmUzM3bjVNdGJ5bmJ0cDVwMkpvSzVlWU5Q?=
 =?utf-8?B?alNuVEQ0L2J0NDZaZmk2YndCTldiUXRnc0RzbSt1aDJTZVZmU1NsaHNCNXQx?=
 =?utf-8?B?NnYzRkI5N0RLcjZUTDdjc251eUY2L0o2SWQ1WmxDWG55ODhpYjk2S01ZaDhW?=
 =?utf-8?B?OUZKVTZrUlhwdHpVZmhISmxZN3Bxb1F1cFRnaldtcjA1QzNiWHNROXYzYWFj?=
 =?utf-8?B?YUJJZWZtbmJlZ283WXBKMS8wRW9MbHR6NUc2dVVkSjJhUi9aWlFRNHl5aTBq?=
 =?utf-8?B?Q0tzZC9FYzQ4N1Vjd3BEbWpjL1NxV2VDUGxLRVIrdzhrVDhNTmhLZz09?=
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
X-Exchange-RoutingPolicyChecked: gYPI6C3rAQohC8+JCZZ5Vgoz7EdkBkqAhGRZGsONxTkeRzbBf66lykjAWfqBMdsCsgtgyoOZRrXgxIP38nSHdUOQN4i/dl3D5RDIaHwCGmxVEyLrf8476T9Eo69vN6rhvaJMnE2Zmrp3Fc92KWAOQYAU25VY3txcCO1tEQNA/n/kIPhnm6ShBsO5HKFjAbICmc+wogarSZE6OISQrLE8aH6fmmWgcIaho7c3AaDyryNUPEcz2k/qQTUl4AEqN4YsAnWOwRK/CQ8vmcu3o6Y9OSZ9gqylFTJJl/xityyPbcA1q8JbYxLCoyKBISldx8F1xGlnIxW2+xFAQsFfRngqPg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fac991e-b8b0-4efc-127c-08df55a7cdcf
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 03:52:11.0334
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AfanBA2CTrmpURGB1bygU7cDBSO3U+1eN22RPZBh3j/qYcxsvCwqXbhtyyTK0H4X5DGUzxcpMCw3qrouJDFYBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7538
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMDkgRGVjZW1iZXIgMjAy
NiAwODo1NQ0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjMgMTcvMTddIGRybS9pOTE1L2Rpc3Bs
YXk6IFVzZSBwaXBlbG9jayAmIGRpc2FibGUgUG9ydA0KPiBTeW5jIFBUTA0KPiANCj4gVGhhbmsg
eW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMyBwb3Rl
bnRpYWwgaXNzdWVzIHRvDQo+IGNvbnNpZGVyOg0KPiAtIFtNZWRpdW1dIGRybS9pOTE1L2Rpc3Bs
YXk6IHBpcGVsb2NrIGNhbiBncm91cCBtaXNtYXRjaGVkIFRCVCBhbmQgUEhZDQo+ICAgUExMcyBv
biBQVEwvV0NMDQo+IC0gW01lZGl1bV0gZHJtL2k5MTU6IGludGVsX2N4MHBsbF91cGRhdGVfc3Nj
KCkgY2hlY2tzIHJvb3QgU1NUIGNvbm5lY3Rvcg0KPiAgIGZvciBEUCBNU1QNCj4gLSBbTWVkaXVt
XSBkcm0vaTkxNS9kaXNwbGF5OiBpbnRlbF9jeDBwbGxfY29tcGFyZV9od19zdGF0ZSgpIGJyZWFr
cw0KPiAgIEMxMC9DMjAgdGlsZSBzeW5jDQo+IC0tDQo+IA0KPiBjb21taXQgZGE4MjJiYzU3ZDEy
ODE4MzYyNWY0NGM2MDVmMTRmYTg5OTg5MDZmNA0KPiBBdXRob3I6IFN1cmFqIEthbmRwYWwgPHN1
cmFqLmthbmRwYWxAaW50ZWwuY29tPg0KPiANCj4gZHJtL2k5MTUvZGlzcGxheTogVXNlIHBpcGVs
b2NrICYgZGlzYWJsZSBQb3J0IFN5bmMgUFRMDQo+IA0KPiBUaGlzIGNvbW1pdCBlbmFibGVzIHBp
cGVsb2NrIGFuZCBkaXNhYmxlcyBwb3J0IHN5bmMgb24gRElTUExBWV9WRVIgPT0gMzANCj4gcGxh
dGZvcm1zLCBhbmQgc2tpcHMgZW5hYmxpbmcgU1NDIG9uIENYMCBQSFlzIHdoZW4gcGlwZWxvY2sg
aXMgcG9zc2libGUgZm9yIHRoZQ0KPiBhdHRhY2hlZCBjb25uZWN0b3IuDQo+IA0KPiA+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2N4MF9waHkuYw0KPiA+
IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9jeDBfcGh5LmMNCj4gPiBpbmRl
eCBkMTNiYjNiMjc1MGE4Li4xZDg5MDZiNWJjZGZkIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfY3gwX3BoeS5jDQo+ID4gKysrIGIvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9jeDBfcGh5LmMNCj4gDQo+IFsgLi4uIF0NCj4gDQo+
ID4gQEAgLTE5OTIsNiArMTk5MywxMSBAQCBzdGF0aWMgdm9pZCBpbnRlbF9jeDBwbGxfdXBkYXRl
X3NzYyhzdHJ1Y3QNCj4gaW50ZWxfZW5jb2RlciAqZW5jb2RlciwNCj4gPiAgCWlmIChpc19kcCkg
ew0KPiA+ICAJCWlmIChpbnRlbF9wYW5lbF91c2Vfc3NjKGRpc3BsYXkpKSB7DQo+ID4gIAkJCXN0
cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHAgPSBlbmNfdG9faW50ZWxfZHAoZW5jb2Rlcik7DQo+ID4g
Kw0KPiA+ICsJCQlpZiAoaW50ZWxfZHAtPmF0dGFjaGVkX2Nvbm5lY3RvciAmJg0KPiA+ICsJCQkg
ICAgaW50ZWxfcGlwZWxvY2tfY29ubmVjdG9yX3Bvc3NpYmxlKGludGVsX2RwLQ0KPiA+YXR0YWNo
ZWRfY29ubmVjdG9yKSkNCj4gPiArCQkJCXJldHVybjsNCj4gPiArDQo+ID4gIAkJCXBsbF9zdGF0
ZS0+c3NjX2VuYWJsZWQgPQ0KPiA+ICAJCQkJKGludGVsX2RwLT5kcGNkW0RQX01BWF9ET1dOU1BS
RUFEXSAmDQo+IERQX01BWF9ET1dOU1BSRUFEXzBfNSk7DQo+ID4gIAkJfQ0KPiANCj4gW1NldmVy
aXR5OiBNZWRpdW1dDQo+IENhbiB0aGlzIGZhbHNlbHkgZGlzYWJsZSBTU0Mgb24gRFAgTVNUIHN0
cmVhbXMgYWZ0ZXIgYSB0aWxlZCBTU1QgbW9uaXRvciB3YXMNCj4gdW5wbHVnZ2VkIGZyb20gdGhl
IHNhbWUgcG9ydD8NCj4gDQo+IEZvciBhbiBNU1Qgc3RyZWFtIGVuY29kZXIsIGVuY190b19pbnRl
bF9kcChlbmNvZGVyKSByZXR1cm5zIHRoZSBwcmltYXJ5DQo+IGRpZ2l0YWwgcG9ydCdzIGludGVs
X2RwLCB3aG9zZSBhdHRhY2hlZF9jb25uZWN0b3IgaXMgYWx3YXlzIHRoZSByb290IFNTVA0KPiBj
b25uZWN0b3IgKHNvICFjb25uZWN0b3ItPm1zdC5kcCBpbnNpZGUgaW50ZWxfcGlwZWxvY2tfY29u
bmVjdG9yX3Bvc3NpYmxlKCkNCj4gbmV2ZXIgZmlsdGVycyBvdXQgTVNUKS4gIE9uIHVucGx1ZyBv
ciBTU1QtdG8tTVNUIHN3aXRjaCwgaW50ZWxfZHBfZGV0ZWN0KCkgZG9lcw0KPiBub3QgY2xlYXIg
YXR0YWNoZWRfY29ubmVjdG9yLT5iYXNlLmhhc190aWxlIHVudGlsIGEgZnVsbCBmaWxsX21vZGVz
KCkgcHJvYmUgcnVucw0KPiBvbiB0aGUgZGlzY29ubmVjdGVkIHJvb3QgY29ubmVjdG9yLg0KPiAN
Cj4gT24gYSBDMjAgVHlwZS1DIE1TVCBwb3J0LCBpZiBzdHJlYW0gMSBpcyBlbmFibGVkIHdoaWxl
IGhhc190aWxlIGlzIHN0aWxsIHN0YWxlDQo+IChyZWNvcmRpbmcgc3NjX2VuYWJsZWQgPSBmYWxz
ZSkgYW5kIGEgbGF0ZXIgcHJvYmUgY2xlYXJzIGhhc190aWxlIGJlZm9yZSBzdHJlYW0gMg0KPiBp
cyBlbmFibGVkLCBzdHJlYW0gMSBwYXNzZXMgZmFzdHNldCBiZWNhdXNlDQo+IG10bF9jb21wYXJl
X2h3X3N0YXRlX2MyMCgpIGlnbm9yZXMgc3NjX2VuYWJsZWQuICBTdHJlYW0gMiB0aGVuIGNvbXB1
dGVzDQo+IHNzY19lbmFibGVkID0gdHJ1ZSwgaW50ZWxfZmluZF9kcGxsKCkgcmVqZWN0cyBEUExM
IHNoYXJpbmcgdmlhIG1lbWNtcCgpLCBhbmQgdGhlDQo+IHNlY29uZCBzdHJlYW0ncyBtb2Rlc2V0
IGZhaWxzIHdpdGggLUVJTlZBTC4NCj4gDQo+IENoZWNraW5nICFpbnRlbF9lbmNvZGVyX2lzX21z
dChlbmNvZGVyKSBiZWZvcmUgY2FsbGluZw0KPiBpbnRlbF9waXBlbG9ja19jb25uZWN0b3JfcG9z
c2libGUoKSB3b3VsZCBhdm9pZCBpbnNwZWN0aW5nIHRoZSByb290IFNTVA0KPiBjb25uZWN0b3Ig
Zm9yIE1TVCBzdHJlYW1zLg0KDQpXaWxsIHdpdGggIWludGVsX2VuY29kZXJfaXNfbXN0KGVuY29k
ZXIpLCBzbyBNU1Qgc3RyZWFtcyBuZXZlciBsb29rIGF0IHRoZSByb290IFNTVCBjb25uZWN0b3Iu
DQoNCg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9kaXNwbGF5X2RldmljZS5oDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX2Rpc3BsYXlfZGV2aWNlLmgNCj4gPiBpbmRleCA3NjlhNjM0ZjVhN2U0Li4zNGFlZTlh
Nzc5MTAwIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50
ZWxfZGlzcGxheV9kZXZpY2UuaA0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3Bs
YXkvaW50ZWxfZGlzcGxheV9kZXZpY2UuaA0KPiA+IEBAIC0xOTMsMTAgKzE5MywxMCBAQCBzdHJ1
Y3QgaW50ZWxfZGlzcGxheV9wbGF0Zm9ybXMgew0KPiA+ICAjZGVmaW5lIEhBU19PVkVSTEFZKF9f
ZGlzcGxheSkJCShESVNQTEFZX0lORk8oX19kaXNwbGF5KS0NCj4gPmhhc19vdmVybGF5KQ0KPiA+
ICAjZGVmaW5lIEhBU19QRUFLX0JXX1RIUkVTSE9MRChfX2Rpc3BsYXkpDQo+IAkoRElTUExBWV9W
RVIoX19kaXNwbGF5KSA+PSAzMCkNCj4gPiAgI2RlZmluZSBIQVNfUElQRURNQyhfX2Rpc3BsYXkp
CQkoRElTUExBWV9WRVIoX19kaXNwbGF5KSA+PQ0KPiAxMikNCj4gPiAtI2RlZmluZSBIQVNfUElQ
RUxPQ0soX19kaXNwbGF5KQkJKERJU1BMQVlfVkVSKF9fZGlzcGxheSkgPj0NCj4gMzUpDQo+ID4g
KyNkZWZpbmUgSEFTX1BJUEVMT0NLKF9fZGlzcGxheSkJCShESVNQTEFZX1ZFUihfX2Rpc3BsYXkp
ID49DQo+IDMwKQ0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IENvdWxkIGVuYWJsaW5nIHBp
cGVsb2NrIGhlcmUgZ3JvdXAgYSBUaHVuZGVyYm9sdCBUQlQgUExMIHRpbGUgd2l0aCBhIEMxMCBv
cg0KPiBDMjAgUEhZIFBMTCB0aWxlIGludG8gdGhlIHNhbWUgc3luYyBncm91cD8NCj4gDQo+IGlu
dGVsX3BpcGVsb2NrX2NvbXBhdGlibGUoKSBjaGVja3MgUExMIGNvbXBhdGliaWxpdHkgdGhyb3Vn
aA0KPiBpbnRlbF9kcGxsX2NvbXBhcmVfaHdfc3RhdGUoKSAtPiBpbnRlbF9jeDBwbGxfY29tcGFy
ZV9od19zdGF0ZSgpLCB3aGljaA0KPiByZXR1cm5zIHRydWUgd2hlbmV2ZXIgZWl0aGVyIHN0YXRl
IGhhcyB0YnRfbW9kZSBzZXQ6DQo+IA0KPiBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX2N4MF9waHkuYzppbnRlbF9jeDBwbGxfY29tcGFyZV9od19zdGF0ZSgpDQo+IHsNCj4gCWlm
IChhLT50YnRfbW9kZSB8fCBiLT50YnRfbW9kZSkNCj4gCQlyZXR1cm4gdHJ1ZTsNCj4gDQo+IAlp
ZiAoYS0+dXNlX2MxMCAhPSBiLT51c2VfYzEwKQ0KPiAJCXJldHVybiBmYWxzZTsNCj4gCS4uLg0K
PiB9DQo+IA0KPiBJZiBvbmUgdGlsZSBpcyBvbiBhbiBhY3RpdmUgVHlwZS1DIFRCVC1hbHQgcG9y
dCBhbmQgdGhlIG90aGVyIGlzIG9uIGEgQzEwIG9yIERQLWFsdA0KPiBDMjAgcG9ydCwgdGhpcyBz
aG9ydGN1dCBhY2NlcHRzIHRoZSBwYWlyIGRlc3BpdGUgaW5kZXBlbmRlbnQgY2xvY2sgc291cmNl
cy4NCj4gDQo+IFRoZSBzYW1lIG1pc21hdGNoIGhhcHBlbnMgb24gYSBjb2xkIG1vZGVzZXQgZnJv
bSBvZmY6DQo+IG10bF9jb21wdXRlX3RjX3BoeV9kcGxscygpIHByb3Zpc2lvbmFsbHkgc3RvcmVz
IElDTF9QT1JUX0RQTExfTUdfUEhZDQo+ICh0YnRfbW9kZSA9IGZhbHNlKSBldmVuIGZvciBhIFRC
VC1hbHQgcG9ydCwgc28NCj4gaW50ZWxfbW9kZXNldF9waXBlX2NvbmZpZ19sYXRlKCkgYXBwcm92
ZXMgcGlwZWxvY2sgYmVmb3JlDQo+IGludGVsX2NydGNfYXRvbWljX2NoZWNrKCkgLT4gaW50ZWxf
ZHBsbF9jcnRjX2dldF9kcGxsKCkgc3dpdGNoZXMgdGhhdCBwb3J0IHRvDQo+IERQTExfSURfSUNM
X1RCVFBMTC4gIFByb2dyYW1taW5nIEdFTkxPQ0tfRU5BQkxFIGluDQo+IFRSQU5TX0RESV9GVU5D
X0NUTDIgYWNyb3NzIGluZGVwZW5kZW50IFBMTHMgdmlvbGF0ZXMgdGhlIGZyZXF1ZW5jeS1sb2Nr
DQo+IHJlcXVpcmVtZW50IGFuZCBjYW4gY2F1c2UgdGlsZWQgZGlzcGxheSBzeW5jIGxvc3Mgb3Ig
dmlzdWFsIGNvcnJ1cHRpb24uDQo+IA0KDQpUaGlzIHdpbGwgYmUgY292ZXJlZCBieSB0aGUgVEJU
IGFsdCBtb2RlIGNoZWNrIG5vdyBpbiBpbnRlbF9waXBlbG9ja19jb21wYXRpYmxlKCksIGluIHRo
ZSBwYXRjaCBjb21wdXRpbmcgdGhlIGdyb3VwcyBpbiBuZXh0IHJldmlzaW9uLg0KDQo+ID4gICNk
ZWZpbmUgSEFTX1BJWEVMX05PUk1BTElaRVIoX19kaXNwbGF5KQkoRElTUExBWV9WRVIoX19kaXNw
bGF5KSA+PQ0KPiAzNSkNCj4gPiAgI2RlZmluZSBIQVNfUE1ERU1BTkQoX19kaXNwbGF5KQkJKERJ
U1BMQVlfVkVSKF9fZGlzcGxheSkgPj0NCj4gMTQpDQo+ID4gLSNkZWZpbmUgSEFTX1BPUlRfU1lO
QyhfX2Rpc3BsYXkpCShJU19ESVNQTEFZX1ZFUihfX2Rpc3BsYXksIDksIDMwKSkNCj4gPiArI2Rl
ZmluZSBIQVNfUE9SVF9TWU5DKF9fZGlzcGxheSkJKElTX0RJU1BMQVlfVkVSKF9fZGlzcGxheSwg
OSwgMjApKQ0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IERvZXMgZHJvcHBpbmcgcG9ydCBz
eW5jIGFjcm9zcyBhbGwgRElTUExBWV9WRVIgPT0gMzAgcGxhdGZvcm1zIGJyZWFrIHRpbGUgc3lu
Yw0KPiB3aGVuIGEgZHVhbC1TU1QgdGlsZWQgZGlzcGxheSBzcGFucyBhIEMxMCBQSFkgcG9ydCBh
bmQgYSBDMjAgUEhZIHBvcnQ/DQo+IA0KPiBCb3RoIFBUTCAoUE9SVF9BIG9uIEMxMCwgVHlwZS1D
IG9uIEMyMCkgYW5kIFdDTCAoUE9SVF9BL1BPUlRfQiBvbiBDMTAsDQo+IFRDMS9UQzIgb24gQzIw
KSBtaXggQzEwIGFuZCBDMjAgUEhZcyBhY3Jvc3MgZXh0ZXJuYWwgRFAgcG9ydHMuICBXaXRoDQo+
IEhBU19QSVBFTE9DSygpIHJlcGxhY2luZyBIQVNfUE9SVF9TWU5DKCksIGludGVsX3BpcGVsb2Nr
X2NvbXBhdGlibGUoKSBjYWxscw0KPiBpbnRlbF9jeDBwbGxfY29tcGFyZV9od19zdGF0ZSgpLCB3
aGljaCByZWplY3RzIHRoZSBwYWlyIHdoZW5ldmVyDQo+IGEtPnVzZV9jMTAgIT0gYi0+dXNlX2Mx
MC4NCj4gDQo+IFByZXZpb3VzbHkgSEFTX1BPUlRfU1lOQygpIG1hdGNoZWQgbWl4ZWQgQzEwL0My
MCBwb3J0cywgc28gdGhpcyByZWdyZXNzaW9uDQo+IGxlYXZlcyB0aG9zZSB0aWxlZCBkaXNwbGF5
cyB1bnN5bmNocm9uaXplZCBhbmQgcmUtZXhwb3NlcyB0aGUgcGVyLXRpbGUgdmVydGljYWwNCj4g
c2hpZnQvd3JhcHBpbmcgZml4ZWQgYnkgN2IzMDhkOWQ0OTZkICgiZHJtL2k5MTUvZGlzcGxheTog
QWxsb3cgcG9ydCBzeW5jIG9uDQo+IFBUTCIpLiAgRm9yIG1hdGNoaW5nIERQIDEuNCByYXRlcyB3
aXRoIFNTQyBvZmYsIEMxMCBhbmQgQzIwIGRlcml2ZSBpZGVudGljYWwNCj4gY2xvY2tzIGZyb20g
dGhlIDM4LjQgTUh6IHJlZmNsaywgc28gZWl0aGVyIHRoZSBjb21wYXJpc29uIGlzIHRvbyBzdHJp
Y3QgZm9yDQo+IHBpcGVsb2NrIG9yIG1peGVkIEMxMC9DMjAgbGF5b3V0cyBzdGlsbCBuZWVkIGhh
bmRsaW5nIGJlZm9yZSBwb3J0IHN5bmMgaXMNCj4gZGlzYWJsZWQuDQo+IA0KDQpUaGUgQzEwIFBI
WSBwb3J0cyBvbiBQVEwgYW5kIFdDTCBhcmUgb25seSB1c2VkIGZvciBlRFAsIGFuZCBwaXBlbG9j
ayBvbmx5IGdyb3VwcyBEUCBTU1QgY29ubmVjdG9ycywgbmV2ZXIgZURQLiBTbyBhbGwgdGhlIHRp
bGVzIHRoYXQgY2FuIGJlIHBpcGVsb2NrZWQgYXJlIG9uIEMyMCBwb3J0cywgYW5kIHRoZSB1c2Vf
YzEwIGNoZWNrIGNhbid0IHJlamVjdCBhIHZhbGlkIHBhaXINCg0KUmVnYXJkcywNClN1cmFqIEth
bmRwYWwNCg0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2
LyMvcGF0Y2hzZXQvMjAyNjEyMDkwMjU0MjkuMjk5ODY5MS0NCj4gMS1zdXJhai5rYW5kcGFsQGlu
dGVsLmNvbT9wYXJ0PTE3DQo=
