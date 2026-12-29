Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798532403;
	b=zpW5o09PGZ01d0BMvrTpO0RsWDoZYSYRmdf2ImnoZ4ny6FJqa881ZfxdZeAGPChpKPzk
	 9j+pIfzr42p2/XGsxc8Y40sM0FtqAR97BqNjXzk2OcWWakGAGGWGkO92UNoLkyEClVzsy
	 Js2vNKVKHWZ8lSMMspK2NrYi3tAUyhW0O8aJg/dLQ3q/4K81flNn2O5mh0lRj2CKCqnBY
	 CVIwkaT6MW0P5ZKsOy0MeaCPeerXCxVlpdduDU5uJjxLR7TupoUW5thBRIlgpbLG4KJGW
	 j9jH5BivxGgE+BrBLIpuuOrQe0J0+m7dYVWJRdKWgnZtnQ6CSqHpiFCx3Fybkc2ri8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532403;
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
	bh=eQ4oT6iISSOpyBWtAM9Np0wNXRxQqGFXwHkihJEueTg=;
	b=M4w+J1svgypOioV9dqgtyGpWFm2q8bTJB03wO+y138hrT+MKCUTv7cXDG3e04tMJGF+5
	 dxCPMIO20Ql5lB3Xpfye/PIKqJkh6cLHWgQuystWOF14MKhMjTmffdlIEaoC9+eNTPf/C
	 ziw2GYa8Nm388kxHz9kxiRKigFQElHP3EVv4OBZUccf2mFuotCDvvQz+a6OaT+CXBWAPi
	 ZJMrX+EX82YJls2EbAUaIPWBgNLz+eJktLvWOjHeZEXyxb4LCTfWqLg5ykC5zuCPXVrUU
	 R0JAE6/kAETicYUh7/pJ4SFwyi/yV5Z77ltl0y2hK1G2tN8WsFP8Cnjm42DVFJ+zUuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gT5eEnW8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B21606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 08:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gT5eEnW8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798532402; x=1830068402;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=eQ4oT6iISSOpyBWtAM9Np0wNXRxQqGFXwHkihJEueTg=;
  b=gT5eEnW8H+nWw9dSuagNHdPLTxRltvd4Q6vNbeS2ftS5LKpbzJ6l8HvA
   3lmR4QuNsHqnZE8ayiXthPIfdkKtgZsNVj3HBVqHDBzWrIkG+PP/oJdUK
   PHiqSBFCwB4lJI/jsra0zyiGG6gTL6UPMXQEv/T/punrshRRrVBpuAb3P
   GFWSItkDJBuxInJOjPbzy5GVAbOwMxw6KZgva1DQzECUPZ/0Qg4Cs3YpG
   OfdZFKoDudAPZo5spbg8gOgqLqSBMbrvhFntq1mTYiOjrRSNEJE6JX5E4
   TY1Sxx6BvCO575BJR6Uv9j1Bd5NlGlBdLb60BqvBKH6zXKXs8vx6/EYtU
   A==;
X-CSE-ConnectionGUID: kv55+fW4RQqt+6xzBklbiw==
X-CSE-MsgGUID: 8lIAP21mSVa4z4FDXNCN/A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7429394"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7429394"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 00:20:00 -0800
X-CSE-ConnectionGUID: ffQlex/SS1yxjw5t58GCWA==
X-CSE-MsgGUID: OKTKT/TLQ26PL4dXBtJ/6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22130667"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 00:20:00 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:19:59 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 00:19:59 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.4) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:19:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OW+tSo84knhBzuREhwQm052/LFcB2Z8ng/ToT8tp1GZZGNRiJpmbCtoLIY/jIC8AuhCnaXxx2YjXxtN5R7APeFMngxQnpIQJoYWg1laMuii/sZYI/icWqLSTfx5TkDUE427OQCxWNwitLBwHTonoIHXn2PriJOEh9wXJcoSVvW7C6jAO/6cH3fhhjgK6u0W/DRoBkLfYRaI5Har/LVKoevvBuYxxbp/mFSf/zcKx1YfrLBg+yXJqnolOlfvXbdUI+RZACoAVXbFHqW78JO48my6a4kIXbgTbMHhvOaSlwmTw9Jyas3XFXziWD1p75BIet65Lk6Ruhnkt31K2IuCU1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eQ4oT6iISSOpyBWtAM9Np0wNXRxQqGFXwHkihJEueTg=;
 b=YCrThh1b5GkAV9QeqorRoCEzl2Cd/Ow4zMryTuVCOQaocKqF17zMMkSrP+WL3g8vYodzU8bAvKfVrsy3UUITun8Rcm91cM8kgBK0zVk9CDA5bWUoOaiiooqPTYavMq5wBjm7woe5sv+ZBVdPiee04H6sLtVWCkU6BksVU15WbdOAtQ8JlLAkvvDeUcMZ0ylhNnKNjtt0Q2fNcP7eRuxWo8SGt9qh/nAcphSG9Kj6hQnubIO4SGcBf3q0+cLQvefjvIPysJuD6QMkD8UbawogPWABMqCLRa5/yqthoXBSV7BNqoM59b7byAxylYfDaHUSSLxHxXZM4XirqH28JaeuyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by LV1PR11MB8818.namprd11.prod.outlook.com (2603:10b6:408:2b5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 08:19:55 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 08:19:55 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 15/19] drm/i915/display: Program the DP symbol based
 timing generator
Thread-Topic: [PATCH v8 15/19] drm/i915/display: Program the DP symbol based
 timing generator
Thread-Index: AQHdk4WMNiVxGe7TfUyM2yV+crYb+7dr6iOAgAfJRDA=
Date: Tue, 29 Dec 2026 08:19:55 +0000
Message-ID: <SJ0PR11MB5039DE71DC1FE911DE6343E6BA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-15-c193173c6215@intel.com>
 <sashiko-outbox-287133@kernel.org>
In-Reply-To: <sashiko-outbox-287133@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|LV1PR11MB8818:EE_
x-ms-office365-filtering-correlation-id: bc3cd4e7-38b9-45b1-eb2b-08df6584850e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: cGP46KNmlEEMcB7m8v1042w5QW7arhsKFotupYdAdINIspfDA+SOpqGwmSIyZxRj4S0l0Nu4DI/GliLMWc0geqgGru7FloUYYIvawXNoBCyGxB/U7MVauQMtVA7XSlGNVKM/Tf9m2FbWEoUlOxii+oxYFp7AW0SeKQmI2tTiYDcd7yMluQoepFEtx01CiT5avBn2n1z8fJUJjVnQVcBtitivP6+1My2mAfbNKDBIKXYjw9GPgYb+GiNXTiJpaYU9O5jHoirvKnI8rqNbKAEoa+ZYws5uFWCsQd/H6Irejw2pBQJL/GqsXhjIMlhISyB+3X2Q7Th3zANflpXjXRGLgpZaSZTWUkWs0oeJ4qzjNld4Lqzds3T1CKgI1xRu1F4tKQCIGbiw7yi8nIoAcRvZl2oD9Po6KxAKaF9HAPSvHyCwhTB79oAPWZKKrJCYxp48JXvI/BkGF4ZCMpVeonJywHzA0XFYsYurOpcIb1apBoEMfKdXTQ7ZVCOQiODiPgPkgzj/Z0GcMS3OrsFpA1yiXzlsKCdxcppIpMoR/w+A1/EnZGeKiJMadD4qhr5t6at+2HeJwk9suPZQ/RvD6el7OqrI9hrAQ3nIYCm3hsWfw8j0WlC4oVQwBq+aE1vKfq0IJnBCBpKt5Tf//UJa17JNxelvfhU5niiNXp4KSpJ65c05VOV3W3NIdMypvLNCs2nXYSwihcYr/HYT5U0qPAFoQ2x+eI7U6nOSI8APt7OOCpc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5039.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cGxNYXRTaEhuNnNheTB3TVJ3M2NNa3VQRTgyRFU0WWJGUnBHQkI0YUJkb1k5?=
 =?utf-8?B?c3d4ZXlLOHZ6ZWdYMFVqYjViMkRqUE4zVWprV2NjVGlPTXBIRVp1ZjE0aFN0?=
 =?utf-8?B?N25lNXNXVzQvRU84YkFMcjBBOFlvMTd6OFNXVXd5M08yUU5NaXRkamZpaHFY?=
 =?utf-8?B?U0dQbHJGTnIzY3dqZEtZbkJZbmdwMkZMRlVjZFVFWTQ3MUo3UzhyMGtNaGs1?=
 =?utf-8?B?R1VTYWdBbmNhejFCYjhyckEyTDh6Y0p2UTBFdGNoaDJLamFsN2UzZ2pOK1hT?=
 =?utf-8?B?ck9Rb1dFRmMxcjlzRGxZcWlvcUxrYWREVGRYSEYvOGs0U2VWMStUS1ZLbFFv?=
 =?utf-8?B?MlJOVWpCTXYwODNzeW1xNlgvak5XY240QU5kNFZKLzBLMTdHRWFKODdHbmxy?=
 =?utf-8?B?cGZ4Zkc0ak9aazdoNEQ3U2JIZkltYUp0ZE9Dano1SUNsbVV6NjlzYTY1cHVC?=
 =?utf-8?B?bHd2cEcrN2tibjg3VUQvajdoTFFFVjZxbE1SQUx5aXNURkJIeFlCWDVUUTZa?=
 =?utf-8?B?OGpGaHJGY1N4MjhpYyt1YWZEOHFYUXRFMnBLOTB3Ykc4MEdvNmpJVkNwdHRV?=
 =?utf-8?B?VUdQbURvNWRjcXBCWnNhOWlmOGlKVWxwMUdkSlFGSjhmWGhueWpjOHRhZXlW?=
 =?utf-8?B?VGNsb2l0dTVHTnF4QXhrWTNmVEtHcmpYSFBNNFJPcDhLd3UwS2ZvRXY1UVpk?=
 =?utf-8?B?MytZSmhBa1NWV202dHFCY1M5bDVpbjJYbGRrZzJDU1ovV0FoZWkzMURmcjkv?=
 =?utf-8?B?blUzdnp1UlA2bDArRzR1bXNnS0FYVUthZyt1SS91WkVVRmRGTm03MlIvRC82?=
 =?utf-8?B?TUtKTUh6TTM1em13NmRNaHFHTWlsT0xPcWxyNkRxaWhqb3pFRGxXSDdLWDFM?=
 =?utf-8?B?SUVpbkQyaEh3RjNKNGNTazRJcGdhZ0lzdkhrcEl5c3dlQmw4QjVUYi9obkpS?=
 =?utf-8?B?MEl4enowbW9aT25ocEtVNTNvM0FxcUVrNEZsQ1BIaGlRNHZWR09IeTRxaHR4?=
 =?utf-8?B?TStHZmR5a1lkUmtvQ2hBNHgxbEJFRERPTFZMa0dEZFlHdmpnTnQ1cW1UN1RP?=
 =?utf-8?B?L2daQWwrMDE3T2srcSsydUVOWHZuL1Bzb2JpMk1CM0Z2SGJDbjNUcEY0eitv?=
 =?utf-8?B?K0FxQVVIZW80NjBLYjBCc05ueEhuYWg0SDIvQy9RNXVTZEs1cGxPSE9zbnFH?=
 =?utf-8?B?WFVCeXh1NURyUndMdzVjaElad2N3YUIrZTJkR1VoYll4N1QrYUdUTGlNTXkr?=
 =?utf-8?B?SlY4Z1QycDRMUVcyNlZiZERLNURTSmJZd0k0VG9aUTZSSlVlRmQ1emtDeXMy?=
 =?utf-8?B?SjBRSTFneFhldFFJVGplRkU4aGtGYmF1NjF4cExycXBVWi9zTURjN2Zod2x3?=
 =?utf-8?B?K0dWaTBTdEpyZHZ3ZHI3UjFPVHB4Q2ZUM3ljOWNHNUgwQ2RkYUtubzhCeVZv?=
 =?utf-8?B?Um5GeDlTSUhWOXRycUpwb2c2d2dUYTF0cEExeW9tTEFYd01zNkVDNEdaV2Ri?=
 =?utf-8?B?aSt4RWw4LzJUOGg3K21TS0hNVWc1ZmtuNmRJWDFOdnc4Qk1HM1NPUWxVd3BO?=
 =?utf-8?B?WUoyS0twT0t2dTY4MTJ6R0lEeHNHWGl3ZVI1elFDTEI3djE1N0MxdUg0ZmRV?=
 =?utf-8?B?bDJRbXl4VW0zbk44V0wvb05kUy9BY3czZnMrNFpkMVh2TnJFV3FnRi9XUU51?=
 =?utf-8?B?cG9sWk16NzJFMlF0L1ZVMWcvdzZIbGFOd0pqK1hoejMwWXhkL0Y3aFFpWWRt?=
 =?utf-8?B?WkV5Z1lWUkwzYjRtY3NjU3RIZjBuZDdiY1h4QjBqYVhsaXVmWmhBek1jY1VU?=
 =?utf-8?B?ai9USUthK2pFUlJxUXEwQjVFWHBmdHp2cmNkU2lRWkcwYlVBektkM0ZOYklv?=
 =?utf-8?B?WWpUZkxKeHNvN0NDdFNPQ3c1WWJnS1lteUN5M1dNOXJDVGRkcis4NVFRL1NG?=
 =?utf-8?B?WitKYmF4RVFRZzAwcWxLWUd5QkYxNWdMNFNtV1V4eEQwdElZRVFLTmxrQjho?=
 =?utf-8?B?UDZrNjJWVDRLZWtkcENxRi8ycVp2bUc4OFQ4bUcycUpKcFhkSWo5WnVINnBx?=
 =?utf-8?B?MHBXOFJlOHU5bzc1SzB2SWcxYVpJSUhDZ2tPQVlDSVB4SlJDL1NpQlV5VVpX?=
 =?utf-8?B?K0l1clU5aHBGUlUrcGs1em1vTGh6Zkd0dml4UVBqbmdZbktqSCt1dzJPeUtt?=
 =?utf-8?B?dTcyaS9JWmdrODZoSVM3cFVKejNLdUpYbWVPVTdTL285MXlvM2EzRFRiVENI?=
 =?utf-8?B?dkxZZ1RraWJxRnBOSHNmbXZXNWtXV1crVVNBOVJLQ1pTekc4K3JuRTEzY3J3?=
 =?utf-8?B?SmNuWE9SLzl6N29oYkNmMi9sWmNER2l4K3dMaEpiZHU2R2gxKzczZz09?=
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
X-Exchange-RoutingPolicyChecked: M9aRm70ahP2o0tUgUs5HK0hbibb6VHAwSWqWbLnwsi5skWn+j026X5IDnLb+g3hm9JYj+zHRsyp585NaE8/VHsn5vvtAG3SauI4cauAPgn2UGiKC9Yx2mA5KA3OB2omdq2FrEn9ksNVc6iSr5K1lzuK5lRL75qyP21seny50/GVG8cYYgddn3QRzeHB8aRLZd+XYGKvt2edQAZHi+n6VXhlEvk3HT+L/Bt694/Y4OdGbKrycjxSK2+irwPW2NpQRPaojSsIour3ovbOroO/nQi/J3687T+v5FPzyQJzujyah5fbn2ojEfB+iGeWXZ+8No/WMpPBlkZLFbaQyKzxgsA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc3cd4e7-38b9-45b1-eb2b-08df6584850e
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 08:19:55.2093
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3UiQbBgAjHccbb8iIIu8HHbYvRavqdPZMfLJGzcIEWrgMESDnKPDu34wrfYakky9nTuzpkYsQ6qtVTbCPcEYAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8818
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIg
MjQsIDIwMjYgMjo1NSBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMTUvMTldIGRybS9pOTE1L2Rpc3BsYXk6IFByb2dyYW0gdGhl
IERQIHN5bWJvbCBiYXNlZA0KPiB0aW1pbmcgZ2VuZXJhdG9yDQo+IA0KPiBUaGFuayB5b3UgZm9y
IHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbCBp
c3N1ZSB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTG93XSBkcm0vaTkxNS9kaXNwbGF5OiBpbnRlbF9k
aXNhYmxlX3RyYW5zY29kZXIoKSBza2lwcw0KPiAgIFRSQU5TX0xMU1lNX0NIVU5LX1NJWkUNCj4g
LS0NCj4gDQo+IGNvbW1pdCA3Y2Q1OWQzNTg1MjVjZTE1YWFkNjgxNTViOWZmNzc0YWY3NWI0OWEz
DQo+IEF1dGhvcjogQXJ1biBSIE11cnRoeSA8YXJ1bi5yLm11cnRoeUBpbnRlbC5jb20+DQo+IA0K
PiBkcm0vaTkxNS9kaXNwbGF5OiBQcm9ncmFtIHRoZSBEUCBzeW1ib2wgYmFzZWQgdGltaW5nIGdl
bmVyYXRvcg0KPiANCj4gVGhpcyBjb21taXQgcHJvZ3JhbXMgYW5kIHJlYWRzIG91dCB0aGUgRFAg
bGluayBsYXllciBzeW1ib2wgYmFzZWQgdGltaW5nDQo+IGdlbmVyYXRvciByZWdpc3RlcnMgKDEy
OC1iaXQgRGF0YSBNL04sIEhBQ1QsIEhUT1RBTCwgQ0hVTktfU0laRSwgYW5kDQo+IFRSQU5TQ09O
RiBlbmFibGUpLCBhbmQgZGlzYWJsZXMgdGhlIHRpbWluZyBnZW5lcmF0b3Igd2hlbiBkaXNhYmxp
bmcgdGhlDQo+IHRyYW5zY29kZXIuDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXkuYw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL2k5
MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5LmMNCj4gPiBpbmRleCBlNzExODJmNzljYWRkLi5hY2Uw
ZjBkODRmNmVhIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkv
aW50ZWxfZGlzcGxheS5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9kaXNwbGF5LmMNCj4gPiBAQCAtNTg4LDYgKzU4OCwxNCBAQCB2b2lkIGludGVsX2Rpc2Fi
bGVfdHJhbnNjb2Rlcihjb25zdCBzdHJ1Y3QNCj4gPiBpbnRlbF9jcnRjX3N0YXRlICpvbGRfY3J0
Y19zdGF0ZSkNCj4gPg0KPiA+ICAJaWYgKCh2YWwgJiBUUkFOU0NPTkZfRU5BQkxFKSA9PSAwKQ0K
PiA+ICAJCWludGVsX3dhaXRfZm9yX3BpcGVfb2ZmKG9sZF9jcnRjX3N0YXRlKTsNCj4gPiArDQo+
ID4gKwkvKiBEaXNhYmxlIHRoZSBEUCBzeW1ib2wgYmFzZWQgdGltaW5nIGdlbmVyYXRvciAqLw0K
PiA+ICsJaWYgKG9sZF9jcnRjX3N0YXRlLT5kcF9zeW1ib2xfdGcuZW5hYmxlKSB7DQo+ID4gKwkJ
aW50ZWxfZGVfcm13KGRpc3BsYXksIFRSQU5TQ09ORihkaXNwbGF5LCBjcHVfdHJhbnNjb2Rlciks
DQo+ID4gKwkJCSAgICAgVFJBTlNDT05GX0RQX1NZTUJPTF9UR19FTkFCTEUsIDApOw0KPiA+ICsJ
CWludGVsX2RlX3dyaXRlKGRpc3BsYXksIFRSQU5TX0xMU1lNX0hBQ1QoZGlzcGxheSwNCj4gY3B1
X3RyYW5zY29kZXIpLCAwKTsNCj4gPiArCQlpbnRlbF9kZV93cml0ZShkaXNwbGF5LCBUUkFOU19M
TFNZTV9IVE9UQUwoZGlzcGxheSwNCj4gY3B1X3RyYW5zY29kZXIpLCAwKTsNCj4gPiArCX0NCj4g
PiAgfQ0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IFNob3VsZCBpbnRlbF9kaXNhYmxlX3RyYW5z
Y29kZXIoKSBhbHNvIGNsZWFyIFRSQU5TX0xMU1lNX0NIVU5LX1NJWkU/DQo+IA0KPiBpbnRlbF9z
ZXRfdHJhbnNjb2Rlcl90aW1pbmdzKCkgcHJvZ3JhbXMgVFJBTlNfTExTWU1fSEFDVCwNCj4gVFJB
TlNfTExTWU1fSFRPVEFMLCBhbmQgVFJBTlNfTExTWU1fQ0hVTktfU0laRSB0b2dldGhlciB3aGVu
DQo+IGRwX3N5bWJvbF90Zy5lbmFibGUgaXMgc2V0LCBhbmQgc2tpcHMgYWxsIHRocmVlIG90aGVy
d2lzZS4gIExlYXZpbmcNCj4gVFJBTlNfTExTWU1fQ0hVTktfU0laRSB1bmNsZWFyZWQgb24gZGlz
YWJsZSBsZWF2ZXMgYSBzdGFsZSBub24temVybyB2YWx1ZQ0KPiBhZnRlciBhIERTQyBzdHJlYW0g
aWYgdGhlIHRyYW5zY29kZXIgaXMgbGF0ZXIgcmV1c2VkIHdpdGhvdXQgdGhlIERQIHN5bWJvbA0K
PiB0aW1pbmcgZ2VuZXJhdG9yLg0KPiANCkFjY2VwdGVkIQ0KDQpUaGFua3MgYW5kIFJlZ2FyZHMs
DQpBcnVuIFIgTXVydGh5DQotLS0tLS0tLS0tLS0tLS0tLS0tDQo=
