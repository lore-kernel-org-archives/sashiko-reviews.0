Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407423;
	b=CYud0KTH0ZBXx2/EYgvfEHCpUwAgzV7N5PZ2sCfdLAv/4gBYFF+DbNFxhpdRyeHbl0Xj
	 MEFC2RTMEkMzmskLcQkMw+4MjT9kv+3uxZdWiKtYzFOEhvn+d1wLC8XIXqDFJJkhneQch
	 fCO8R9UNt5aWV3ugrjcABDzf2RGCfcjNuMg564KWqcwRhwnFZAVNfTnYyDcYtjVvQs2Xl
	 v2EdfKEWIbCPYxrIuY1Yc9U2SdU00ZE2q5Qde87lyXNzFCgNBjPFfd7u2Yn4FyO9gViAZ
	 AkgGoERkr5XjbKmgjEkK7Yr+1+Ff6L6ZENZGtfc4yd39mIjY5YRtU64gmpsXhC3ljnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407423;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=69QPwZnh9L3yWD2Iqt2IFV+TOQW7N6Bxb3XPna3MSn4=;
	b=uof5y3NsbhhtlCZ1qkJuD7c/K8yDKoaqraf3xFnUbdqyaJTCdxI9o6Ga5IXbRiiYEKdF
	 1Lvlh1vUJwPeDCfiPYm1DKHMxdzsBKlxvhMJzB8V8ReS7HtZBJhu3OVaTZ7wqSMixe2Wz
	 X4DWqMSShsm3mBh/jtrkrH/Iax7CN3V9rTvW5dkaG74RZ2cF4gBLaLfzfCRddDXd9JOsP
	 tfpow87hVfapyNxtnX0XUcasztALcLOWKGoWiAdzOUliuZwaYlE19/KyhfgXyyL4wo6T9
	 +abLe7sLppjY9gk233LxpOwOyVmP6DyNTy8dKlmEUtR4VD06WWu7omGc27FcgAbQL9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h71bEVY9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34F1606A33F
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 18:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34F1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h71bEVY9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796407422; x=1827943422;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=69QPwZnh9L3yWD2Iqt2IFV+TOQW7N6Bxb3XPna3MSn4=;
  b=h71bEVY9bx06+z2g5kn+ug6gvfTKXLbaMgfSGoFiti+Y7aKKX5PleA+F
   9BlKZakG0so+vJXpECAlM+XyIm/I4nmze2UvuDJYJD/uPD478jGIBi495
   YwzFXARxQ4kbujuBLRHTFS2nkrudQOFGqh6GO3nLUHrzLBoXyyzH/cwvZ
   32WTjlaSGJgP0S+m6nq6XymMb2+wKDcbF9zmv6xunaucWVeI+f0IrOSLU
   LmEpcqePZLh/YNiXqoLG8Ll3g2llVBxHe2Bp+i2aj/hc2fSxdT90M12vM
   K6Xp/Sa3JVR5kvdK92atIqQ7xl01bi/BYXHAOq0VOikxsd06FRF63yOxV
   Q==;
X-CSE-ConnectionGUID: YAmLqDZNQwO+EdpWv7SJWg==
X-CSE-MsgGUID: m5cD2MkOQh249aWhv3T3+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5282125"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5282125"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:03:30 -0800
X-CSE-ConnectionGUID: 5k0eSbr4T4C5A1fu0vTYvQ==
X-CSE-MsgGUID: smpOvaujTRq9zHEvhajvXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14039499"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:03:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:03:29 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:03:29 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:03:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQ6v1nYX3Dxo1LqkymiEJgJunuZhpxtW4d881wPt97yKFCQQZ9fohn42NPrhbu4zlGRzZ10raiDmT8hgU4V8yrFCxK/KA8lbvprKfAxEE7BcE2TXgwgpZUJyl2t3l3Ui8kyr3Vq1vkU7FMEbBPAgNyknWxUHjRY5f48mOPtXUhg92iD9kRZyCK6KLZGE4uY1tgHFB8a67mAqMkQnji1PPaBQBGe6z0/Q4mKCexDnNvaOX9EEJU3mUUavmg7G17kWROsJISA1DX4SGHU+bHwH4Yk6vL/hW5cHoRbWLFStZE4gvcCpHpmnlecsXlDmnn9BJhMhrfXWAIR5lO2Q/Aaf/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=69QPwZnh9L3yWD2Iqt2IFV+TOQW7N6Bxb3XPna3MSn4=;
 b=UY6D1aeTXyP3QdGw8Ar2SYZouSIsxvnzBI2QF0TS/r9Cogahqmdf8PTmnFKQ+P2qlzXJLKFNfjAHk3BIpZv7NFXQf1JGaacQH6WeiU3OxUoY95xKh7dTQ0V/CGtOLHvwAt23+b/yI7hKF8xtOs1TmUehPGBL1o7ik0i0vNxsa0iLjuki6L9QRbcb/d5gQFTEmU2lg/wTB5fuEpCOW4e0JdmpDg00PrdSd9wMF3huMs0BOCzlO1bJxpmVpkHaFi45wu2GxCJWfxQAwpbROAeTKrXB+41Zg+D6A1mWNRzLcCxKpQ26x+OWTilxicAc4wpBG6zS+vFH3JndSe2W1NCygg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by MW5PR11MB5881.namprd11.prod.outlook.com
 (2603:10b6:303:19d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:03:26 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:03:26 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 1/2] drm/xe: Add enable_media module parameter
Thread-Topic: [PATCH 1/2] drm/xe: Add enable_media module parameter
Thread-Index: AQHdg34a86ddTfaf5kG/lVTwpRmM7rdL/YYAgAEvAAA=
Date: Fri, 4 Dec 2026 18:03:26 +0000
Message-ID: <ea5bf01ef7a02a9aeb6fa9d15a3c2ed1f8a5adbe.camel@intel.com>
References: <20261203232859.321380-4-stuart.summers@intel.com>
	 <20261203232859.321380-5-stuart.summers@intel.com>
	 <sashiko-outbox-248796@kernel.org>
In-Reply-To: <sashiko-outbox-248796@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|MW5PR11MB5881:EE_
x-ms-office365-filtering-correlation-id: 85592794-961a-470b-e90d-08df5230e4f3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|38070700021|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|10067099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info: mrEANRbE9oEvImUWLQf3gqRK7JfFzg3dxF4fyIjY0M2CUxclqFxOqSHnkpSWii6hGJmqTaqQIsKYfrLheoOFds9pnRq9hvthoNmlJggDOYECWML0jwsh7eqjRjqJUSI1p0HTqRp6C6PTWTHrNiw4UmM80IRXJQeacqundgJ6Zpcl/C2q/XLsOskOtTR87FpqhdY6174EQVl0p9bCqFWsJTsLXNS2RkXzqHE/7xa9lqHAOyUpsDld12p2RpOzRH+ao+GbFZwuehbYzAXUkyvWprMy4wAvEDp61U03fdgFv58MtuC8wsckuprs/WzJ4J70sLWe++GM4U/D76WkpPBYS8qndj+3eHhearGqlR42kYM8izzhgvBymFSbY/6wuLI5CfjPUlGnMurLGrkaAL24PNvYnDQ8C6XCYqtMWPvxb5dTX+e+EvUTqB3IaBwkqRgSZ44dmLi0Fj0GnyJfqd2Esp+8EHJ+ebVv0AsqVyzVS0SGR8GuemNtOzDjh2GYrKsWXa6DMAeBBfVN5iP56uUq+LDMso8cLjY+BXcS1yVcWbe8wFroei3GlMkLLm1cfsNYIlxwuYl7x5DcCkLWPAu3BJ/Z4EeiTcPA2bNHmH0hDG2gDyzJ9en08pkcWjssgc0DW0ihixTib7Cd/cQXBs0gx0hX/aG5xNyYqDtxXJvLAr4VwjM6Oo58/7GK+4sBYDXbfxylWTrOTQwkxNc3bOwiNTLv9Bj00c/Y7jSPS1rDSIM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(38070700021)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(10067099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RFVOZTE5ZVErNFJ2UVg3QzV0aVhDN0l0M1RvQ3RYcGczMGZuZks0c1pFMmN0?=
 =?utf-8?B?NXZycTluNUpYcGFGK0lHSHcrYWpUVXg3UXZ3NWxoMXd6WWJ4QUt2N3htMGJt?=
 =?utf-8?B?bGdJUkdPNnZWbVIzMzB0OUt1eWV0Y2JBOEJ5VFFSbUczQ1kwM1dRZWlISnd6?=
 =?utf-8?B?TFp1Y2FvTXJ6V3ZPMTltcCtwZGxTbkxjdzB2Qm5ld2VrR2dWL3J6aC9yTkM3?=
 =?utf-8?B?RHVrdkVHdDk4UmYwZnpFMXFRRTg1Vml6WXVVN0lxMUs2dE1VWVhPL29hUkdQ?=
 =?utf-8?B?d3g4L1JNY3Vpd3lKQVFrdzdkOEhCRnh1bUV3NWRla2hJUzAwT0FlYmZxZ0sz?=
 =?utf-8?B?Sm96TjEvUTZ5YWJ2WktSWDhBYlcwNUIvMjlBWjVvbnMyclJ1dTBUSWtzRlVl?=
 =?utf-8?B?RDNzN2JYUkFCRWVCWE9McERlNVhqaGx6aXlJaHdMTU5GaUlHQ0JoMGFWNk5n?=
 =?utf-8?B?MFlMaUxMamRGb2VFZkQvSlJoZlhRYU5ZVHpmVksxRkxMdENjaVh4cWFEOUtE?=
 =?utf-8?B?aUwvTVpkMXBVWUxmRjkreEtqM3djSjF2U3VaSTZTNHJmYlRnejkwR0FJcDk2?=
 =?utf-8?B?YzhFOTkxVzNXZGt2UFJWdFZhNnhhTStLd01LY2ZSdCtYY2xiWW91RjdwbnpC?=
 =?utf-8?B?NmMvSWtHVzJxakp4MTNKalVNbnNlaG4vaEFVMFlYa0huMEVOOGZPUU9vMEtS?=
 =?utf-8?B?YlN0TDhBQjlKU1NvNGNYank4ckk4My9vTktJd0FRR3o1WmNadmpoZDdvcXcw?=
 =?utf-8?B?cWtYMytuUEE5bHJ2dTQ0K3VMQmNFKzJIaXRNa3MvelkzMXRiODBqdGVrVnNk?=
 =?utf-8?B?WUtoK1JEeHh6bGFYajdaTnlaZEtNOWdzRXlzWXE3UWZuQ0NucEdpRHVPRk1B?=
 =?utf-8?B?Wk1WV3hIVTFrT2tUVDRrZHdWVXNORG9TYm5JTFlkNUVlbm9yWG56cWU5MTcx?=
 =?utf-8?B?N2M4WWI0czE1dVhCSEd6TCs0SmU5T1hLaFRSWmJMRTBZWG9JcGlQbms3cHRQ?=
 =?utf-8?B?RThzZkhENmlvQWMwdGJWWVlWaHprZ29VcWtjUTR3dFB0Q25CWUhyZHcreWcr?=
 =?utf-8?B?WFBsb05nRjFvdm1CTit0MDRmNURNMnkzTE54bVN5cmJkd2ZudUZSSXZhWUFw?=
 =?utf-8?B?bkdXNURUTVRFN0JVK1Qyc2piRmlNYldXUlhyNjVReDUycFBBdy9Wa3FNdUty?=
 =?utf-8?B?Tmo0Zi83R1FZcklKRGFkWGlId2VhK3hqbHRPODZxUWRFOHh3b1RSQlBaYWZV?=
 =?utf-8?B?eFIxOTVsdkhqYkdJQmVWL3ZhdU9NN3lXRTAreXEvRkR1NHJKNXZseHYySnFo?=
 =?utf-8?B?b0JQeEFDTG55dXZxVGkvc1hIaWtmYlE1MWgzMkN2QTA4RVdlM242dytrN2tI?=
 =?utf-8?B?OTZhOU5PQzgwOGNSZHdMekRYWnl1eE43NkNtWHJYNnpTV3JtMTFkd3FDSVpC?=
 =?utf-8?B?Z2p1M1ZiaWpaR1JPNTBJK2t2dFU5S2p1dHBWcnQraTNtSlJ4MjJ5dzhMZ1dC?=
 =?utf-8?B?akc1ODRSREJKdVBWZkwvQzQrNHFxOFhWeGZLQktSNTRpN0FiKzFSRm1wSmxy?=
 =?utf-8?B?aXJVSGZwS3o1QWZ2UkZvTE52ekR4c3Z5clZuSzhUQlpoVnVVV0ZWRXgyVkxy?=
 =?utf-8?B?eDQ0bjJ2UmlMMno5ZG9TZlpNNlM2SHZwL2d4dm5TMjFxWVR1Ykh1aDdmRmtJ?=
 =?utf-8?B?a3QwRzNvejhQTWVZYytJRzE0c3lCdXF6aXpRUXZVQjZOOEJoaUNVdnZjYzRL?=
 =?utf-8?B?RW9sZ0dmb0VLVms1TFROMjJCV1V1QkQxbWZDZGJxQSt1ZzNxZ21XV1d2MVhv?=
 =?utf-8?B?TVR3VDd2eDZZRjVFQlhEMG9Yc2w4cE51RHZzak9hVDg2M3pZRmt6azA5NVZ4?=
 =?utf-8?B?WVQvZWhTb3NFdFBPWDJ3SmZjd3dOQkFPNEE2UG5NL213MzF1R1ZoblhJbHBv?=
 =?utf-8?B?Q3AvRlFkYWxIZU5naUdzY0FPYXIvdTAzQnFvM2M0ckprL053RHNubFh4MnZw?=
 =?utf-8?B?b0p4cUxNOXgrV3FhTWNDNzc4Ty82Q2hLbk9ySDdVd2pNSWFURUs3d0orNVJj?=
 =?utf-8?B?dWNQbGFqMTZ1K29xTFZUUDJQNnAzVTVNeVRjVDEzVzMrb2NqT2lFMWR3NlYz?=
 =?utf-8?B?NndSU2htZUkwYkNHMXgrSEVBb3BUVVVWUExHMVRnaWlpd3U3UFJaengzSHRk?=
 =?utf-8?B?MFFrQjJWUjBaMVRaQmVDSjV0YWFWMWtDY2JuYm1DK1dQcnh4bUhQMUJHTnhS?=
 =?utf-8?B?cUpaZldPc3kyODEzRVR2MnozQU05MVFINDB0NDdCMTAvcmZrUi93Yi9hZkhw?=
 =?utf-8?B?aEw3SkU0N3NLdkplVUd2SHZGMmQyemJPaGY1bldoazlCOVo0VUN1QUFtVTZ5?=
 =?utf-8?Q?7OSTjLhh52t3QAhA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F34FE9C4DB4DC64B9E90384B0F86C8B2@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: PrQ7I6L2cZ4jBuvyAppJZYbxonDp+0lHGi80pIHC8//JZlHeEkAxL6NaYWAMdEawIql+Sa1YW8/9pD7JbeNyNKkQ1rxErJGh2+UbXWcf6BJ39NbdGLfOQvl6Wh9ebRregxWe1nohJ/8Pki80AEw1fkJcK+KsRN6BU9/7V4YPiom10r5xKyKAoexSUOuvIWCh4B4YNSB61FTcEbXzRNmC/NJmxmg0GEU8Qc/TQFzKnWEC6w/AtIeliDRN4oV4Xt0tX/yy0/YM/n8rIlba05lEWA9xaXnsJrNjWQBAe1P3GXdd8TJhfwH3v0CAwgRG90P/sK8jACkljnlgWg1C3D0INw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85592794-961a-470b-e90d-08df5230e4f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 18:03:26.1940
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LV4BSM7GOF0osrYLXTdLbSEyFM2yn5MRuzixZmKik4GEXsjdyWfXUDrWR1u8qrn7i2j5wkWz6V8JRD1bsGk1hWLXoYFDNQjw3yFKqb+bzz0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5881
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTEyLTAzIGF0IDIzOjU4ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2
aWV3IGZvdW5kIDEgcG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTG93XSBkcm0v
eGU6IGFsbG9jX21lZGlhX2d0KCkgc3VwcHJlc3NlcyBNZWRpYSBHVCBkaXNhYmxlZCBsb2cgb24K
PiDCoCBTUi1JT1YgVkZzCj4gLS0KPiAKPiBjb21taXQgNzBiOTIzZTAyZTAwMjY5MzQ3OWY1Nzc4
NTE2YjJiMTJhYmU1MzJkNQo+IEF1dGhvcjogU3R1YXJ0IFN1bW1lcnMgPHN0dWFydC5zdW1tZXJz
QGludGVsLmNvbT4KPiAKPiBkcm0veGU6IEFkZCBlbmFibGVfbWVkaWEgbW9kdWxlIHBhcmFtZXRl
cgo+IAo+IFRoaXMgY29tbWl0IGFkZHMgYSB0cmktc3RhdGUgZW5hYmxlX21lZGlhIG1vZHVsZSBw
YXJhbWV0ZXIgYW5kCj4gbGF0Y2hlcwo+IHRoZSBjb21iaW5lZCBtb2RwYXJhbSBhbmQgY29uZmln
ZnMgZGVjaXNpb24gaW50byB4ZS0KPiA+aW5mby5tZWRpYV9hbGxvd2VkCj4gZHVyaW5nIGVhcmx5
IHByb2JlLgo+IAo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9wY2kuYwo+
ID4gYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfcGNpLmMKPiA+IGluZGV4IDNmNjFkM2VlYzJlMmMu
LjRlNDY0YmEzYmJlZTggMTAwNjQ0Cj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfcGNp
LmMKPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9wY2kuYwo+ID4gQEAgLTY1Miw3ICs2
NTIsNyBAQCBzdGF0aWMgaW50IHJlYWRfZ21kaWQoc3RydWN0IHhlX2RldmljZSAqeGUsCj4gPiBl
bnVtIHhlX2dtZGlkX3R5cGUgdHlwZSwgdTMyICp2ZXIsIHUKPiA+IMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgaW50IGVycjsKPiA+IMKgCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoC8qIERvbid0IHRyeSB0byByZWFkIG1lZGlhIHZlciBpZiBtZWRpYSBHVCBpcyBu
b3QKPiA+IGFsbG93ZWQgKi8KPiA+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpZiAo
dHlwZSA9PSBHTURJRF9NRURJQSAmJgo+ID4gIXhlX2NvbmZpZ2ZzX21lZGlhX2d0X2FsbG93ZWQo
dG9fcGNpX2Rldih4ZS0+ZHJtLmRldikpKSB7Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgaWYgKHR5cGUgPT0gR01ESURfTUVESUEgJiYKPiA+ICF4ZV9kZXZpY2VfbWVkaWFfYWxs
b3dlZCh4ZSkpIHsKPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoCp2ZXIgPSAqcmV2aWQgPSAwOwo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgcmV0dXJuIDA7Cj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoH0KPiAKPiBbIC4uLiBdCj4gCj4gPiBAQCAtOTYyLDEzICs5NzcsMTMgQEAgc3Rh
dGljIHN0cnVjdCB4ZV9ndCAqYWxsb2NfbWVkaWFfZ3Qoc3RydWN0Cj4gPiB4ZV90aWxlICp0aWxl
LAo+ID4gwqDCoMKgwqDCoMKgwqDCoHN0cnVjdCB4ZV9kZXZpY2UgKnhlID0gdGlsZV90b194ZSh0
aWxlKTsKPiA+IMKgwqDCoMKgwqDCoMKgwqBzdHJ1Y3QgeGVfZ3QgKmd0Owo+ID4gwqAKPiA+IC3C
oMKgwqDCoMKgwqDCoGlmICgheGVfY29uZmlnZnNfbWVkaWFfZ3RfYWxsb3dlZCh0b19wY2lfZGV2
KHhlLT5kcm0uZGV2KSkpCj4gPiB7Cj4gPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
eGVfdGlsZV9pbmZvKHRpbGUsICJNZWRpYSBHVCBkaXNhYmxlZCB2aWEKPiA+IGNvbmZpZ2ZzXG4i
KTsKPiA+ICvCoMKgwqDCoMKgwqDCoGlmIChNRURJQV9WRVIoeGUpIDwgMTMgfHwgIW1lZGlhX2Rl
c2MpCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJldHVybiBOVUxMOwo+ID4g
LcKgwqDCoMKgwqDCoMKgfQo+ID4gwqAKPiA+IC3CoMKgwqDCoMKgwqDCoGlmIChNRURJQV9WRVIo
eGUpIDwgMTMgfHwgIW1lZGlhX2Rlc2MpCj4gPiArwqDCoMKgwqDCoMKgwqBpZiAoIXhlX2Rldmlj
ZV9tZWRpYV9hbGxvd2VkKHhlKSkgewo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oHhlX3RpbGVfaW5mbyh0aWxlLCAiTWVkaWEgR1QgZGlzYWJsZWRcbiIpOwo+ID4gwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqByZXR1cm4gTlVMTDsKPiA+ICvCoMKgwqDCoMKgwqDCoH0K
PiA+IMKgCj4gPiDCoMKgwqDCoMKgwqDCoMKgZ3QgPSB4ZV9ndF9hbGxvYyh0aWxlKTsKPiA+IMKg
wqDCoMKgwqDCoMKgwqBpZiAoSVNfRVJSKGd0KSkKPiAKPiBbU2V2ZXJpdHk6IExvd10KPiBEb2Vz
IHJlb3JkZXJpbmcgdGhlc2UgY2hlY2tzIHN1cHByZXNzIHRoZSAiTWVkaWEgR1QgZGlzYWJsZWQi
IGxvZwo+IG1lc3NhZ2UKPiBvbiBTUi1JT1YgVkZzPwo+IAo+IFdoZW4gbWVkaWEgaXMgZGlzYWxs
b3dlZCBvbiBhIFZGLCByZWFkX2dtZGlkKCkgcmV0dXJucyAqdmVyID0gMCBmb3IKPiBHTURJRF9N
RURJQSwgbGVhdmluZyBNRURJQV9WRVIoeGUpID09IDAgYW5kIG1lZGlhX2Rlc2MgPT0gTlVMTC4K
PiBhbGxvY19tZWRpYV9ndCgpIHRoZW4gcmV0dXJucyBlYXJseSBiZWZvcmUgeGVfdGlsZV9pbmZv
KCksIHNvIFZGIGxvZ3MKPiBjYW4KPiBubyBsb25nZXIgZGlzdGluZ3Vpc2ggZGlzYWJsZWQgbWVk
aWEgZnJvbSBoYXJkd2FyZSB3aXRob3V0IGEgbWVkaWEKPiBHVC4KCklNTyB0aGlzIGlzbid0IGEg
cmVhbCBwcm9ibGVtLiBUaGUgUEYgc3RpbGwgaGFzIHRoaXMgaW5mb3JtYXRpb24KYXZhaWxhYmxl
IGFuZCB0aGlzIHdhcyBhbnl3YXkgYW4gaW5mbyBtZXNzYWdlLiBUaGUgdXNlciBjYW4gY2xlYXJs
eSBzZWUKbWVkaWEgaXMgbm90IGF2YWlsYWJsZSBmcm9tIHRoZSBWRiBzaWRlIGVpdGhlciB3YXku
CgpUaGFua3MsClN0dWFydAoKPiAKCg==
