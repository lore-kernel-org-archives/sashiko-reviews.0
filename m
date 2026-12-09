Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796788145;
	b=ntxHOF1DZjmKhqkIdFj5IQdrp8X15dGfltCQfRI/X5pT67ToMKl71D88tpemWL17ZFGL
	 nJ3cs2ZcJd6EyZ0fQQ9MBenuyA31t5Yuh7HEhBvU2/9pGm4w6xqhbHksMqq70GeBwB+vY
	 Z6ZiBNlgR2Fc26m7hyw8IoIVwdzK45ZTg7cGwr/hBRGMBcn39Ve9sdkdD/AEoZdB4SrXF
	 H2eQ62XpsqYMLBlDUHHXTPpJ/4NY0f3tGEWBwIBI9FV/sVAv3dJEyYxULIWHtLxrWAxS2
	 L5qJ53rjr7MSd+jNbLzFcq2yPUrA3h8hQkVXedda2X3DSjPo2YV33JoYpU/CVXM72mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788145;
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
	bh=YU/nr8Biub3RK0h2b7hOU3DWy+Z8b29Vcupr3Cd/R0U=;
	b=H8rSBK9rdP1L3LX0yqtHxVXsVGfvvBjRNpRnIK5pnscd5hTCyjDOVyGIiHTIHU8oRjd+
	 WbgwB48E4j0ExTonnqdFWd/dtExXlDSSzcyQbQOvmLQDLqt2q8bhprengQv/umFXdKsiF
	 Oi7sVyP4kbOZnOsVnVTYA0YABY2e82KrxnRz5moz9x4j0AcWlv7b11EkRQmWe2tqTkwAX
	 dZZ3YL7Cinxdvr6+/Y2UEaE1T9B3MtMbmdTTRvEvvbZORFgZtYxm5rc5UR4SP2I6cpLm7
	 CoOVY2YAyIyysFRaVmzVNXlOmbnuipCCSgPkkkqpnYpH/LPXGv1bQhOFRheLf4kMzdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MFkDx8Qs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B01606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 03:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MFkDx8Qs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796788145; x=1828324145;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=YU/nr8Biub3RK0h2b7hOU3DWy+Z8b29Vcupr3Cd/R0U=;
  b=MFkDx8QsZxsmsNVpW2oPEC9Lf7XwYm4HOjsg08k004BvJz7CQZ9LHKCO
   8sv6tO2BACdurorILm9kuSyLKKHTCaGoZi9/NZZ0N/9pN6BrL/dvqGbcM
   qgg9J4Lu+gxjf/ga+qt7ypwsHhWdc1nxj8rpvG99160j4+G+QDwZnhdjD
   Lf5nmWM+NbmA/Z61AjF1fIqd1du4pnRgpDCg7+S3z24hTmwvYZ7a6Wxh8
   pYy8ViK0ZMk3Bdv1VYVYEACrzlJj9SsRRh9hVXDeYdezI9kNfWHxDjb5X
   cYBOSwV6P/JNyoanlxNPqioddmm2viMhanBkYQaNozFqyHT2LFylWMfY6
   Q==;
X-CSE-ConnectionGUID: uIJnGJctQGS+TOBTKCMz7A==
X-CSE-MsgGUID: x5pYMESQQnO99RLne3IORw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5672646"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5672646"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 19:49:05 -0800
X-CSE-ConnectionGUID: GFoDjwjVTM2sQ6gDvW+OWQ==
X-CSE-MsgGUID: qv8US097SQeYkHhcsDYQqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15547123"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 19:49:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 19:49:03 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 19:49:03 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.34) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 19:49:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BCvIQIu+bG5zURG7L0+CqzLmURvNAkdkc0HDfeS99S6OwDTlCd4jydX8B7d6THgSJHtQNEm/GIOcV0nPfK4nj6QCOn/8kw8QdAbtKKVWlseHJ7jN14O1Wbixu1x4ipP6Xl+GEWo/5s8Jpeeykn4AgAFffHwr0XESFRiIgQWExtiz2vCVIMVTmz++lge9vlcI1EvdQ6J9YY8cWMejI4LXbS7S8ukLRFXIUX8/NRrOxxNp2aI+2lwB72bAdRs3P5WxlT5OVF317nsS+bCfyN22nL+NxZeuo963k2bUo90QMLcRPRnVMrKgbJfB2koR5wYxobl9LPuTb/ubyav/SXooZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YU/nr8Biub3RK0h2b7hOU3DWy+Z8b29Vcupr3Cd/R0U=;
 b=MKlqKIIFmukSsHsEfJWwDxOqAFBeY3fwREiZrs/Djthqdy7/xCR/9exjTZ18DwMdP5hOy/jfouZhcIRup3I54lpXkDO/KbruElEjGJwig0ed8AEmaWU7hYhAYxj5pznzgtI6RkQ3lPpnSMvjN9lmHuaUGW4a8Y06G/gTnZLCVu4ZLb9z/yI2BMWOCBhj88BdH+UX9hyAHZR2JXAOxxmUPRBV0zgfZ05Ee+Ox2laVwrPgqNjYDvZzTLIvQzXV4c5okwVUqr9RH6BXAgN1sXhY9zMDrBfH2016DvsV2MXuILMZlbO/VEq4vKRIvUxqG7NWyNuyZEOVmGBfsmu3PGc6Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SN7PR11MB7538.namprd11.prod.outlook.com
 (2603:10b6:806:32b::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 03:49:00 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 03:49:00 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: RE: [PATCH v3 08/17] drm/i915/pipelock: Keep SSC and CMRR off on
 pipelock tiles
Thread-Topic: [PATCH v3 08/17] drm/i915/pipelock: Keep SSC and CMRR off on
 pipelock tiles
Thread-Index: AQHdh4isETFjlPijhEqlw9NJgbnrZbdUB8kAgAAJYAA=
Date: Wed, 9 Dec 2026 03:49:00 +0000
Message-ID: <DS4PPFE901A304F9246BD99653AB4F4BDF1E3552@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
 <20261209025429.2998691-9-suraj.kandpal@intel.com>
 <sashiko-outbox-257965@kernel.org>
In-Reply-To: <sashiko-outbox-257965@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SN7PR11MB7538:EE_
x-ms-office365-filtering-correlation-id: 6f0743a8-c63e-4bfc-1c5d-08df55a75c1a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|11063799006|5023799004|4143699003|3023799007;
x-microsoft-antispam-message-info: u5FUHkcQXMFQaVagoS6jDeTjunH6+ROQtXHu11STcGpo0cCF9ccllapxdpsc/rTfTI3cdQP10sez3sTvlCE95LIycLzxshguLDst+5nnSCyfqTYJJhXLWW0TUjCjTQQJbxsgK7WazC4XAOZfaDilaftqQUH+Vgn58ugqHf3i0h69pndT+k9Ujg+CCv7XtHgG1hJmumsMqdWWi1xWnsm2P1lweiNqkKmjCDq/kVcoL7vhW7ckbh8S8zWUlBbg6SYsPoLI6FR51zvPuJTm8WhmbGW5kxIWsp5h8NQTMFi7msfveP2CJS+I+p6jFb1EVovgM2QJzcy8saMlzwZpVpGrUjJhu5pkWkEtu09wHGsKEP02EGPRfmKmXdf+U/p+IudT+3D4/o5ZaMLY2Nhu6aoXFpmCwuBGVOht1p+f6ZAKaztl50dSw8IRn/h4kdIJj/FRfknCDRA7HB3YtdjmDtbVC142+kYEpmh1eCmqYSwSgqZL4zqyaggcoBcqaPp5RYctY/RxtrMgUQArzrFrwM3w0yB+QxUAqODNZ2tteVJajwfQ2UkwHQLlCY1MT5rBAkSMCuH1DB8L3SoMAoun91Hw+qPnOfoDdnkWTG7CyQa4URz2L7oyuc0TzK9v4dfOGPpndm+kg+auG0q7bGE5cdWqJbYpn/kgixAilM2r/I2bWYc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?b3hUakxPQ3JUZXRhanQ4S29iZTdvYTZSbit0YmhIYmo1VC80TUxodHdDMGVW?=
 =?utf-8?B?K2V5SlNWMjBIcnpTc3ZEYmhGZjFvZXRkczV0UzZtck0rSXA5STVLRTJPRzMx?=
 =?utf-8?B?V3h2QUxIVzFrb3JqVEZsYlA1WFU0TzRXcGcwQXVFZUE2RS9yRXhYbFpjZnpZ?=
 =?utf-8?B?dkE4clZBUUNiUUpBaUprUHJzRFp3dHNvcDd0dW9LYk1PYXpUNHNLcVdvVWV3?=
 =?utf-8?B?VExTTDhxcDJ3QnI0YlVqejUvai9zLzVZQ1g3b1JQQXdNKy8xdzVKWldnN3RD?=
 =?utf-8?B?LzlTeVBNNTdaZHYyM2RWWjNVV1Z3Q3MwY2lGUHEybHptVW1GSUlmRDhKN3FJ?=
 =?utf-8?B?SnZvY1RZcTVTSWZoakV5VHlEQ3QzZ0ZyeG1pRUkvZm14ajB4VzJCcisyKzFQ?=
 =?utf-8?B?ZFlPSzh1Mm42QXZ3dkphWmxFZUJTUVh3NzAxKzBvQzBiT3o2SVlIVGlaQnN5?=
 =?utf-8?B?SmlENUJLZ0lRRjYwTHovVTZUbGdBV2lyaGU2czRNRE9qK0c0akNwazYrMUM5?=
 =?utf-8?B?dkNVTGtFSWR0azVGTE5JSUpvK1VET25VdDUxK09yYnB0ZVZOM3FjdnhXNWhi?=
 =?utf-8?B?dEluS3d3aGQyOHZwYXZoQkthcGdwcjNSZnc0OUZ1WGdIQ05ISFQrb3YwcW9N?=
 =?utf-8?B?Vy83QXp1dStZNTJUNDVoaUxyMVBlbG5CTHFFZHJCQTZVZ3VaL05pOXlYTU0r?=
 =?utf-8?B?cUQwVU9FUGNscmU4d05JczZzMTJTSVYvQXBtWTZVN0RvL0NPWVlRZlFCMmZG?=
 =?utf-8?B?eGI5VWlHWVZ1N29OSmxBTTA2clY4Zlk4K2FBUkFlcHJPMkZZV3Z4QnpuaUM3?=
 =?utf-8?B?RkxVUEtDY042WHJwSGUwbVprTkd4UDczYmYwT1B4b3BZSmlxN0xsbzVmdlZK?=
 =?utf-8?B?TExXaVZkd3JXbVRvY2dIbk80aDBYd2tFeFVyWDNjWGFxZW8rd1JaQis4ZHo1?=
 =?utf-8?B?SkxwNE9wYytTUlFaeElmU2RHa09XbUlUUjQvK25NMmtkMTQ5V1liUUkxckJC?=
 =?utf-8?B?eHc1N0d3Qmsva1o1Y0cwbExZVzJ4RDNOTWhZMFpxMWhTTWs2WWNKVHpoWThq?=
 =?utf-8?B?eGRiRU1BS1pHN0RNRkh2NGlYQWJhb3JjY2Fud2NJd0I0TUhnQ3FjTW85djY5?=
 =?utf-8?B?V3NNZGEyeEFOS3k5U3Q5OGFwL0JkVVlXSThnTmhnOGx3aEpsZU52VmRRVnBs?=
 =?utf-8?B?OEVjbmhKMzNmbzczMzBXa294QWdaNDBkNkw0S1kyTElscUJCK205MU0xb044?=
 =?utf-8?B?VEF3WXdDamtDWHYwaUxmNjByM2pscWU2TUM3TkV0V0RzMjRjbkdiWWdmTG03?=
 =?utf-8?B?VElReEU1ZVVWWUlsQ2w3c3lGWkRnSmFsQ2RCSjhFRHplWGQ3S21SdDZmcHIx?=
 =?utf-8?B?aGpZcFcxK1VFVzBFeDRyNzh5Q2IvQVpUbGJEMFN3ZkFVSmVwZGVmUFBXN0hO?=
 =?utf-8?B?VW9ndTFQOGZxeVdRd1JGVEV3dldMVU9KYzRmUDUxblN3V282VHRWT0hwdUEr?=
 =?utf-8?B?b25JWTg0YUJNeUR0TndsaUw5N2NWVUJUQmZtS0RsckVqcVBPc3RZMWxGS2tr?=
 =?utf-8?B?WEhDamtLVzRNZzgwd3VOQ0hzZGphNjcyMmtVbW1vTHJheHg3NE1mb081QzNL?=
 =?utf-8?B?MUk3cHM0eUpFZ21SSjNmYlBQaURRWEJRaXNWdElpaUsxUUpZdm9OUTh1ODM2?=
 =?utf-8?B?WHd5ZkRzWlRtdEpvMUxkUFVKdU50V3JpdkEwcFFQN0JUbmdsa1drS3VqZjIy?=
 =?utf-8?B?L1hsNDd4ZEFKMXRvbjd2RmlMNmxOZzRFQ2M1WHVldlQvdEN5eGRDWlBVUDJ0?=
 =?utf-8?B?TCtWV2ZQa0JydEY1RnA2bnowblJGLzdkY2wxSDNkTnRwZTNtV21oelV4NVNL?=
 =?utf-8?B?NXdFTVpSekNEcEhUSFdzbEI5bXV5ejVhYUxlT1hRdGNTUTlPQ2g2SGVpOStV?=
 =?utf-8?B?c0NMWFl1WlVjS1FDQ2VrOVZQWWtmLzZVOWRSRW9DL2JSSnV0dGNpKzkzeVRj?=
 =?utf-8?B?L2xPYWdsU0xVS0o1Y0hpdGpBSFJYREQrdXZMcll3RzdFQlk4YkJDQTV6REtW?=
 =?utf-8?B?RC9vMy9lb25HV0svUEJQSGNMWDdFTjRzdVUram5hT0VRYlRRM2RTTGxXd1c3?=
 =?utf-8?B?dHI3S0ViUzYxM2dSbWhmTVR0YjNtdXFRNVFOZmlvT3ZZOFRPOW13RUFrSXJK?=
 =?utf-8?B?UjViNERMTXNOZDU1U202QVRnT1BoVjNJclJnTWdNTzlOL01mRFZuaG1acUhs?=
 =?utf-8?B?RXQ1QUY1V1pBUEsyTld5akRacXFIdnBzSmM5QlZPcTNxejJzQnFzakEvb2VS?=
 =?utf-8?B?T29OakJxbkFZMlh3TzdrejdFekRxK1lVKzFkeXRhckZ6NlY2d3Q5UT09?=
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
X-Exchange-RoutingPolicyChecked: RcnXIZdkQJo8diZn0do/frD3sEmWPdAip6l3AoHPZW1Fp3EjlfhgQcgvElbaDhEAaCIWYbbYBUeRNFXzpBsSFr2i7pbzlFynXSSR05i0zijxrcP4FZWibI53FA6/JriPG5n0A1OrZNGm3rcg+bLGk86AIVT+KyL/WDIRxjGIsE/qq64oqleDvxCQw0ZQqd8iJ9Pvo3+XUKT93zzyE/3LMD4Tnslf48eDgyQhFxqk7S4fz4oil3o7lkyf5TKO9ttHF7zrbqXJ9uXnCPOFIlQw4CLPFoHVrCaqZfT9vCdAlOkg2zX2HJs53bXb8l7U93c3+WaqSwgP3aFiWEPp9SirEA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f0743a8-c63e-4bfc-1c5d-08df55a75c1a
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 03:49:00.2832
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: P/ShdEj7RMouWMo5tiu6/CCG3TcPNVioMzsO7o1dGDTOV3q37SbAFSkJHeVgUSxiNoGpoT7O807KK/u+BUm/4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7538
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMDkgRGVjZW1iZXIgMjAy
NiAwODo0NQ0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjMgMDgvMTddIGRybS9pOTE1L3BpcGVs
b2NrOiBLZWVwIFNTQyBhbmQgQ01SUiBvZmYgb24NCj4gcGlwZWxvY2sgdGlsZXMNCj4gDQo+IFRo
YW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDEg
cG90ZW50aWFsIGlzc3VlIHRvDQo+IGNvbnNpZGVyOg0KPiAtIFtNZWRpdW1dIGRybS9pOTE1OiBp
bnRlbF9sdF9waHlfcGxsX2lzX3NzY19lbmFibGVkKCkgY2hlY2tzIFNTVCB0aWxlDQo+ICAgc3Rh
dGUgZm9yIERQIE1TVA0KPiAtLQ0KPiANCj4gY29tbWl0IDVkZTFmMzEwYWJkY2I3ZDBkOGYzNjhj
ZjNlNWQxMzhjMGEyNzk2NGQNCj4gQXV0aG9yOiBTdXJhaiBLYW5kcGFsIDxzdXJhai5rYW5kcGFs
QGludGVsLmNvbT4NCj4gDQo+IGRybS9pOTE1L3BpcGVsb2NrOiBLZWVwIFNTQyBhbmQgQ01SUiBv
ZmYgb24gcGlwZWxvY2sgdGlsZXMNCj4gDQo+IFRoaXMgY29tbWl0IGFkZHMgaW50ZWxfcGlwZWxv
Y2tfY29ubmVjdG9yX3Bvc3NpYmxlKCkgdG8gaWRlbnRpZnkgRFAgU1NUIHRpbGVzIG9uDQo+IHBp
cGVsb2NrLWNhcGFibGUgcGxhdGZvcm1zLCBhbmQgdXNlcyBpdCB0byBkaXNhYmxlIFNTQywgQ01S
UiwgYW5kIERDIGJhbGFuY2UgZm9yDQo+IHRob3NlIGNvbm5lY3RvcnMgZHVyaW5nIGNvbmZpZyBj
b21wdXRhdGlvbi4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfbHRfcGh5LmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkv
aW50ZWxfbHRfcGh5LmMNCj4gPiBpbmRleCA4NjQ5MjY1MWIwMWQ1Li4zNWZhNzAxZWI5YmVlIDEw
MDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfbHRfcGh5
LmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2x0X3BoeS5j
DQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC0xMzM4LDYgKzEzMzksOSBAQCBpbnRlbF9sdF9w
aHlfcGxsX2lzX3NzY19lbmFibGVkKHN0cnVjdA0KPiBpbnRlbF9jcnRjX3N0YXRlICpjcnRjX3N0
YXRlLA0KPiA+ICAJCWlmIChpbnRlbF9wYW5lbF91c2Vfc3NjKGRpc3BsYXkpKSB7DQo+ID4gIAkJ
CXN0cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHAgPSBlbmNfdG9faW50ZWxfZHAoZW5jb2Rlcik7DQo+
ID4NCj4gPiArCQkJaWYgKGludGVsX3BpcGVsb2NrX2Nvbm5lY3Rvcl9wb3NzaWJsZShpbnRlbF9k
cC0NCj4gPmF0dGFjaGVkX2Nvbm5lY3RvcikpDQo+ID4gKwkJCQlyZXR1cm4gZmFsc2U7DQo+ID4g
Kw0KPiA+ICAJCQlyZXR1cm4gKGludGVsX2RwLT5kcGNkW0RQX01BWF9ET1dOU1BSRUFEXSAmDQo+
IERQX01BWF9ET1dOU1BSRUFEXzBfNSk7DQo+ID4gIAkJfQ0KPiA+ICAJfQ0KPiANCj4gW1NldmVy
aXR5OiBNZWRpdW1dDQo+IENhbiB0aGlzIGNoZWNrIHRoZSB3cm9uZyBjb25uZWN0b3IgZm9yIERQ
IE1TVCBzdHJlYW1zPw0KPiANCj4gaW50ZWxfY3J0Y19oYXNfZHBfZW5jb2RlcigpIG1hdGNoZXMg
SU5URUxfT1VUUFVUX0RQX01TVCwgd2hlcmUgaW50ZWxfZHAtDQo+ID5hdHRhY2hlZF9jb25uZWN0
b3IgaXMgc3RpbGwgdGhlIHJvb3QgU1NUIGNvbm5lY3RvciB3aXRoIG1zdC5kcCA9PSBOVUxMLg0K
PiBQYXNzaW5nIGl0IHRvIGludGVsX3BpcGVsb2NrX2Nvbm5lY3Rvcl9wb3NzaWJsZSgpDQo+IGJ5
cGFzc2VzIHRoZSAhY29ubmVjdG9yLT5tc3QuZHAgY2hlY2suDQo+IA0KPiBJZiBhIHRpbGVkIERQ
IFNTVCBkaXNwbGF5IGlzIHJlcGxhY2VkIGJ5IGEgRFAgTVNUIGRldmljZSBvbiB0aGUgc2FtZSBw
b3J0LA0KPiBpbnRlbF9kcF9kZXRlY3QoKSBsZWF2ZXMgYXR0YWNoZWRfY29ubmVjdG9yLT5iYXNl
Lmhhc190aWxlIHNldCB1bnRpbCB1c2Vyc3BhY2UNCj4gcHJvYmVzIHRoZSBkaXNjb25uZWN0ZWQg
cm9vdCBTU1QgY29ubmVjdG9yLiAgQW4gTVNUIHN0cmVhbSBlbmFibGVkIGJlZm9yZQ0KPiB0aGF0
IHByb2JlIGdldHMgbHRwbGwuc3NjX2VuYWJsZWQgPSBmYWxzZS4NCj4gDQo+IEEgc2Vjb25kIE1T
VCBzdHJlYW0gZW5hYmxlZCBvbiB0aGUgc2FtZSBwb3J0IGFmdGVyIHRoZSBwcm9iZSB0aGVuIGNv
bXB1dGVzDQo+IGx0cGxsLnNzY19lbmFibGVkID0gdHJ1ZS4gIEJlY2F1c2UgaW50ZWxfZmluZF9k
cGxsKCkgY29tcGFyZXMgdGhlIGZ1bGwNCj4gaW50ZWxfZHBsbF9od19zdGF0ZSB3aXRoIG1lbWNt
cCgpLCB0aGUgcG9ydCBQTEwgY2Fubm90IGJlIHNoYXJlZCBhbmQgdGhlDQo+IGNvbW1pdCBmYWls
cyB3aXRoIC1FSU5WQUwuDQo+IA0KPiBHYXRpbmcgdGhlIHBpcGVsb2NrIGNoZWNrIG9uIGludGVs
X2NydGNfaGFzX3R5cGUoY3J0Y19zdGF0ZSwNCj4gSU5URUxfT1VUUFVUX0RQKSB3b3VsZCBhdm9p
ZCBjb25zdWx0aW5nIGF0dGFjaGVkX2Nvbm5lY3RvciBmb3IgTVNULg0KDQpXaWxsIEZpeCBieSBv
bmx5IGRvaW5nIHRoZSBwaXBlbG9jayBjaGVjayBmb3IgU1NUIG91dHB1dHMsIHdpdGggaW50ZWxf
Y3J0Y19oYXNfdHlwZShjcnRjX3N0YXRlLCBJTlRFTF9PVVRQVVRfRFApLg0KDQpSZWdhcmRzLA0K
U3VyYWogS2FuZHBhbA0KDQo+IA0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczov
L3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDkwMjU0MjkuMjk5ODY5MS0NCj4gMS1zdXJh
ai5rYW5kcGFsQGludGVsLmNvbT9wYXJ0PTgNCg==
