Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797857939;
	b=cCLuu855HfN+00uDQnEeeRyyXS9qBWeDRfGAEUx34fGDf89u/dg8aCT83ZkRco1IGixV
	 /WZJmKDM5ItvE9yw4BGfRZQ8DfHvgBr5esC25/+kIQhe+Yu11MBuBfSMSwA69j1WeqBlG
	 VNyFYG+p1WEFvUrBmP8B/zTHrDlLFLvVFvqJABTVdDzt78WUzC2w4Rgcyymq1qHZqPS8R
	 tqr6y+K2cg5YCu8xLp2GYOB4ED0eMTrUs4PdT9KaY2scTh4KtZoOfYW/+j+n9nhFfZIHN
	 u7xdm2xPMydQ0feROshTXNuzPHmbdxRb31xxnI1/8gprGwjgHRA9GAHi+qx3ZEkLOjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857939;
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
	bh=8Iyiz4VCVCUNkgYni3WP8RcKAjBBZsJW56EB5fvqXO8=;
	b=wTP1aJgkbh/+dwCM9tnUIqIju2LIC+ERoLziq5WxGc0+TEUvSjx+qJ66VeE4tDqMCS1f
	 BSYoMsfpIpjSeTrNfWEEGMAFmzwnDoYVWHt4SZc5wcig58ExiBFP05mHCF0mjAYTnCDES
	 iaSq1G8i3Nxg/QnWeiO3UkLDvCsYy8E6HmE4WmdYeXWEfysyiTF+ZYdS0Pi762gmwnfgZ
	 sdZQA81NCNG0RMMU1HGqRITA1IC013sxbJrMDqh2HsdnUiHSKck6kjdTBpaHMg6lay9/X
	 bjEufymgqbgPwSXDRqiAb3JaJjwosrAtdUIc+GQFZMHYlBcKjW2ZViN1KIUE9eCjSWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LqeDf6EX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA53606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 12:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA53606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LqeDf6EX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797857940; x=1829393940;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=8Iyiz4VCVCUNkgYni3WP8RcKAjBBZsJW56EB5fvqXO8=;
  b=LqeDf6EXOQeBAWQ8aHrBA8uLVKO5XQq2mZ5gHZ9vFpjER5n+vv6v8f3B
   30ZjXuCTGvlkc1Hs7eD3rxvtrYEf31vrGBorCo5JCDHOIRsFELLCIkDRP
   BJiY3T5VHdD05eNJBushQtXtYBgQ45a6f6iYBh2lukLPC8KFKSOYlDj5x
   O8kli2Vme7qeJL8kB32Jb3F2Q8S3NGq01nfQfZ8xnm6BlUh1LeqSoMh9V
   hM3VZSPjWuIswfp4RJ0/zRCMtxBsvIlwW4ohsmFXAItPrkUVffHSep4rZ
   ySZTbfInx6fmUFuJxwENGSh78YGuQqGwWBT4bAxTNpKlSX6UWxznz8s9t
   Q==;
X-CSE-ConnectionGUID: y0lLpZ3RQiCPGAIR7Xph1w==
X-CSE-MsgGUID: Nj/qqtz1Rh2FAbK9FLW/1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947519"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6947519"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:59:00 -0800
X-CSE-ConnectionGUID: PJZtdYXXSSyiL2aeuj89ww==
X-CSE-MsgGUID: ijJpelGNSDuXj6ZPSfdjjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18511000"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:59:00 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:58:58 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 04:58:58 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.34) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:58:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EF9yrTN8D0nv+Vxxvs2E/hRoK8FK/Ql9opm1hNs8QG+sFAP5ziTPZyhfl1ZboZiP6n14qIa6SwaouAT6KE8Q+xqSy49WPp515rM/LgtukdttYndTEWC76dQ9sPExcQwRigKX5I/Ltgrk/xVJP1cy6XBoxEKbr1fWoqEzYGTt/2Cl5TZBVvFhCUqNT/Bc6ufCYobGIU0vyghDeoq3q/D5YFfZI967OK0mnun6omGo3LWwM0i4yPJsMsX8WxIyJOv8mqlfIEKYXkEOqgJ5nXg17jQ3cDfYcsT4Umui0vMQzAcVnEWrP1oqMA5CKjRzyhYYUsqbbYE6LOc+WDy4n7e77w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Iyiz4VCVCUNkgYni3WP8RcKAjBBZsJW56EB5fvqXO8=;
 b=Ll+HG7WCBz2TXLir28WEKo5jVFNsVrd8pDvsTeV4bWJ0pln1uCZmoarbcN5YR1yt3IVK5MmTi7bw+AbF01bj/EtZYCIWv+fM9Z/JrFDKXv781NoikxyIPiOblpI2+E2UeoZ9kEheBjhjJuSMF35IuVbp1CEvJ+BrP+EOojsyUJkLdrIBarKhpfNEJO5xxRJE+8rXdGDdvxmsM2jFVfqfq7eVJP/AidZWFeZ07uu76aca3JNhQ1uL+pZi5s8WRa978rF0Bvom3vaygmg2BC2gfHfm5xf+GdtQKU5L1rMAyUKQ/sHsNoBX3cpMOI+gAt2T81/Vt3eRB8LLS7lYp5eXNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by PH0PR11MB4918.namprd11.prod.outlook.com (2603:10b6:510:31::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 12:58:56 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:58:56 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v6 3/5] drm/i915/wm: Add all planes of a selective fetch
 pipe when the ddb changes
Thread-Topic: [PATCH v6 3/5] drm/i915/wm: Add all planes of a selective fetch
 pipe when the ddb changes
Thread-Index: AQHdkTj4gQzbkg+wV0mKHgKrJTagr7dnVZoAgAAdxpA=
Date: Mon, 21 Dec 2026 12:58:56 +0000
Message-ID: <MW4PR11MB6570AC8ACB27D394FDEE4C93EF592@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-4-mika.kahola@intel.com>
 <sashiko-outbox-281525@kernel.org>
In-Reply-To: <sashiko-outbox-281525@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|PH0PR11MB4918:EE_
x-ms-office365-filtering-correlation-id: 0138909d-0d04-4a11-9a92-08df5f622c1f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|56012099006|11063799006|261009223027099003|38070700021|18002099003|22082099003|261022075727099003|261022105027099003|261022115727099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: ZIYn3Ert1I525+9FQSbEYesrdq5y3ZtJxNgNM4gd5j2cz66zdqhzDgwOoN2NAHuq3H6opKJEgQ0RJmEDia+yGtC12kC8JKdo8/MmdCMwy+c1EAHyVwK/bvCXU8J8HRPiN9S8QFB46Wk93o04tXTNaWVkdeGK6TfDXntNMW0s98NULW3tkPQLjg2mzRjjKNwZN6L0T372k33b2hHwHc1rAZUAf4N0P9LCfaTLABfwf+YXTe1VklY6JpSK2ZVa0dRGkmM5fk0P34j1/yEbSypnri2wA22iysgG2wlmvwzXEBZXVMq0bjWRyx5qQZ0CMLrjFKZkElVywdXY+n4XOW6AgANCO9RlWTRBMIrK4e3Y4WI6EzDli1OUXR8FG3tKU3BKB30FVODZiBe6cPmzWblW6C9/pjTN+meMRhQ0vHuafMCfQ5HkK40/JjHs/WH1ud8HHRGzkTpfC7lLaBPgkeYCaXK2nOZGvqX+Wz+KHuGINfn4s5VhQ+04I+1rHbltS9CZQ/jPIOM32BJedr6wllh7nWxkK+z7EuQxYm47oom84hQP45Amkac4jlAEAWBMQeMxH6fYOVIZ40e2TuAZO99TWajvEBjLV6TO6dXnohwkF8RTYvF9g28LtVp/w7fXGbooPSB/tsNw9ddAKV2BwIxuceVNUfRJj0T89F04wb9RVf0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6570.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(56012099006)(11063799006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261022115727099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aFBiUW9ZMEhNa2pQVTRXaUJCTG9zQktLbnoxTjBQSWNqdU5sdW5NUzh0c2NS?=
 =?utf-8?B?VUFob25pbml3cmtNTENJK3hVYjVwRDZFdmg2akdxM3NpU1N2cGh2dHBPUnNL?=
 =?utf-8?B?MERZYzZlR2lPekNkMVVQSTVIUWYvWXRTNEYzWHRybmFPcEFmdXlMMGZUUVdk?=
 =?utf-8?B?Rk5wVXVGbE8xVzJGeXdPZlVvc1VBVWRrTlB2enFyV3p0RC9UcWZYK0hieG5Q?=
 =?utf-8?B?Z3BUZi9pOVdZQUt4ODliekhJYTU1clBEc2hJQ0FYaHZySVRRa251YjBPZWV4?=
 =?utf-8?B?ZlNyYk1jcm83byt6RFgvMktNMEp6UVNHOUhvUDFuTlJMSGZrYkl1OWtYUWVZ?=
 =?utf-8?B?M1g1YllhN1ZLYytWWVpzajRjWXZrTXpxNnMyVytEdy9qVXRGbzZ3STJYR3FV?=
 =?utf-8?B?a09mbmtVdzFHODdjanNJMUtGU0ZFYkhjRkpqbFUwM3l2d2JGajZVZWtrN0hh?=
 =?utf-8?B?ejQ3MVVLT0RNQTNhcDdpZSt0b1FRS21VZG5xbjI5RWtKRXE0ZWFkNXhlaDlS?=
 =?utf-8?B?VHJ4NmJnVHd0bWpmQU9jUGQ2TEh3c0lEc1Y1SHhGd2VwSkZwVi8yTVd1ZDhm?=
 =?utf-8?B?NmJmRGxMRGhNTlpPczRqcUNKVk5SSjlCUHpPank0NEpNVFVTUUxZUXRBcXdq?=
 =?utf-8?B?TDB2L1BhSERoNTNPQW5RMUNLRDVXOUFQYjRhYXJnY2pCM1dYQXpJT1JVclAx?=
 =?utf-8?B?Zy80YmY1VWVhV0czc3EvcllGUVk4Ym9wUXlMQXAzNlNyaGZ5bU54TDkwT01l?=
 =?utf-8?B?S29TRVU0TGYvb1I1d0FiaDROaDNvNExucTRZaFFnU2Iza0FPT2lYVkk3Ylp5?=
 =?utf-8?B?S3VOVmZGaWdBZ0tkMm5QbVZlam9iNkloaEN6MnNRQ091NmM5L3ZzRXRZK0Nt?=
 =?utf-8?B?b0xraDgxV1ZhNkl3UkY4STFVL1J0RDE5MHpUbU50Z0RRVThpWStZOUwrbEpY?=
 =?utf-8?B?TlpkU0kyMUYwOU53cGp2RXFrU0dZdXZqUlpoRy90ZFcxeTkyRnFUNGNuSWc5?=
 =?utf-8?B?R2JQMWlIUkZRZ1lWRHdkTEYzZjlZRXBVVFRlZTU2dE5CUjMyVDdxQ3I0cWwv?=
 =?utf-8?B?VzYrbzJoRGwzdm41Z0NIY0dYenJ4Uk1FRmU3T1pZNmVCZ0NaZk1EUlpnalFZ?=
 =?utf-8?B?cllWdy9CQmdheUpVdVIwbFNNWUVZMGFQYlZWTERwOTlDZzBkOE53NWk4RU02?=
 =?utf-8?B?R2lwS0tTN1pRbXJkNmJlSEliYkw3aVh6MHBiYkxvUmszOUJSNWdldTZxc3VZ?=
 =?utf-8?B?UzJjaURkaldXb1c2dGxCQWFMeTloKzUxRUM5R0VMNE1SMDJ6NVBuS0Qzc0w4?=
 =?utf-8?B?WExBMzY1RDFLVFBESlpRYjdrOC8vUC9tTkIzVitpZDExUVp3TWdTYnl3SHMv?=
 =?utf-8?B?QmplRlp1a3hsTjFBQml2QWlNRFJrVkhLSEtyV3MwOUNDM1NxdUZ0ZGVKVjdI?=
 =?utf-8?B?TmJIVHFkZ2hkeWtYNkI0allSZ0dtUnVYVXVGU083SjA2bnVvUmNhSm1MYjNM?=
 =?utf-8?B?S2VTQ0hHRU9FbkFXbldWTVFqVVpiUjRpa1ZzU2N2M1I4OWYyYlcweGI2ejA4?=
 =?utf-8?B?MHdRcDFHdzRWWUtqNEVPdmtwVis3VEJzYjNCU0l6T3hWamRyWHA4TzNuWkRx?=
 =?utf-8?B?R1R4M2ZQNFpDSEFpYkVKUjQxeFhRY0FnbnBnSlhEZHY5RFVRV3JteGRhcjRt?=
 =?utf-8?B?RzdHYUorVTg5cGkvRzJOWmJVRUQwVzQ2bHQxZzVTOC9aZlFvUzZreWRFL0tI?=
 =?utf-8?B?WDBqVG83bUFIZ2hpT2V6eUN6SGF4bTdNTDlYRXFIcUtBY3RjR0dtQURjR0Ur?=
 =?utf-8?B?S05MS3Q1ZS9JTHViVGxGM1ZHTUlLNTFJb0djQ28zTnd6MS9RSWR1Vi8xK3d0?=
 =?utf-8?B?S1JSODF5bk81Zm1PRU1kYlVPSHJ2U3c0NDExVVNtSDRYNnRkUWpZRGRSM3JT?=
 =?utf-8?B?RUJ6a0lRZ3lUbHk2d3V6Z2tySlVsb1JwN2FGNGQ1Q2VlV0ZHZ3c4bHFNdk94?=
 =?utf-8?B?UGxQUVF1ZDJnMGFaazJ3WFJ3YUF6T3pWd1F1ajR2RTJLTnc3bTdhVUVWeFdF?=
 =?utf-8?B?bXh6TDErdTdTYWI2ZC9KYU1STGJPN3FheUJBVS9jaU5jRDFQUDJPNys1Vzdy?=
 =?utf-8?B?ZzJrZlNtK1IxU2lwQWVsb2ZTSlNNN0JqMFVybTdJRHJEazM1Z0ZvOEdVdlJI?=
 =?utf-8?B?cTBnUXJhWm1ITStkZnhnakRHREkzN2VUVXR0RERIVmVVUWVJRURBeC9mODVE?=
 =?utf-8?B?bDdKeEMrblQwSk83NDFXWWRIQnA4SG1TaGIwY2Z5UjBDLzhhTVlWRnFjbnY2?=
 =?utf-8?Q?a0lTRuGV3eWCmL25Ca?=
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
X-Exchange-RoutingPolicyChecked: anILNAPylcgSz0kMjfcqX+Oj3xP5s+9O3CYua4d913PB4XP1Dx6KnkctGvWZ+GSLbbd2olQV6hTVOwpQhDRZ81ITTL+55Ifgelp4LtsC+UZ3bTTugEp/UcZBUZ+BhI693hTCJYPii7YFwE9/YXyiS89fOBpTquVoBWRHcBj2GaHGTGHsTnfl+LIWyeTB4fVPZhtN+Pbgw3f2R+FllopzuZ7FOJEO1K0JibwBgDdq0LGk7ayLTHgThvo6L20Ii7++UXgimw3TkzhWNeXuAlitEbTD9t/ZWM6kmqvAr6Rxfr9p69KBqgDnFkx4N4aor/z2fMVoXGAAuD4WVvmqOVf/pQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0138909d-0d04-4a11-9a92-08df5f622c1f
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 12:58:56.1299
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0E5+v3tY3U9jdFlSeWImyuoS9mA/JtxabCEG2sIP6+Lll36/aNmIxoHZ6X7Pz6ttxi1Akxvm1GwlURNm61CHtQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4918
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBNb25kYXksIDIxIERlY2VtYmVy
IDIwMjYgMTMuMTENCj4gVG86IEthaG9sYSwgTWlrYSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0
b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjYgMy81XSBkcm0vaTkxNS93bTogQWRkIGFs
bCBwbGFuZXMgb2YgYSBzZWxlY3RpdmUgZmV0Y2ggcGlwZSB3aGVuIHRoZSBkZGIgY2hhbmdlcw0K
PiANCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcg
Zm91bmQgMSBwb3RlbnRpYWwNCj4gaXNzdWUgdG8gY29uc2lkZXI6DQo+IC0gW01lZGl1bV0gZHJt
L2k5MTU6IHN0YWxlIEVhcmx5IFRyYW5zcG9ydCBwbGFuZSBwb3NpdGlvbnMgYWZ0ZXINCj4gICBz
a2xfY29tcHV0ZV9kZGIoKQ0KPiAtLQ0KPiANCj4gY29tbWl0IDc1MmYxM2NiZTYxYzlkNjJmOWUz
YjU4MDcxZTY1ZTNiOWEzMzI5NDINCj4gQXV0aG9yOiBNaWthIEthaG9sYSA8bWlrYS5rYWhvbGFA
aW50ZWwuY29tPg0KPiANCj4gZHJtL2k5MTUvd206IEFkZCBhbGwgcGxhbmVzIG9mIGEgc2VsZWN0
aXZlIGZldGNoIHBpcGUgd2hlbiB0aGUgZGRiIGNoYW5nZXMNCj4gDQo+IFRoaXMgY29tbWl0IGFk
ZHMgYWxsIGVuYWJsZWQgcGxhbmVzIG9mIGEgc2VsZWN0aXZlIGZldGNoIHBpcGUgdG8gdGhlDQo+
IGF0b21pYyBzdGF0ZSBpbiBza2xfY29tcHV0ZV9kZGIoKSBhZnRlciBza2xfZGRiX2FkZF9hZmZl
Y3RlZF9wbGFuZXMoKS4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvc2tsX3dhdGVybWFyay5jIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9z
a2xfd2F0ZXJtYXJrLmMNCj4gPiBpbmRleCBjODUxYTgxMTMyOWIyLi5lMWVjMjIxYmYzZWY1IDEw
MDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvc2tsX3dhdGVybWFy
ay5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9za2xfd2F0ZXJtYXJr
LmMNCj4gPiBAQCAtMjYwNCw2ICsyNjA0LDEzIEBAIHNrbF9jb21wdXRlX2RkYihzdHJ1Y3QgaW50
ZWxfYXRvbWljX3N0YXRlICpzdGF0ZSkNCj4gPiAgCQlyZXQgPSBza2xfZGRiX2FkZF9hZmZlY3Rl
ZF9wbGFuZXMoc3RhdGUsIGNydGMpOw0KPiA+ICAJCWlmIChyZXQpDQo+ID4gIAkJCXJldHVybiBy
ZXQ7DQo+ID4gKw0KPiA+ICsJCS8qIFNlbGVjdGl2ZSBmZXRjaCBpcyBjb21wdXRlZCBmcm9tIGFs
bCB0aGUgcGxhbmVzIG9mIHRoZSBwaXBlICovDQo+ID4gKwkJaWYgKG5ld19jcnRjX3N0YXRlLT5l
bmFibGVfcHNyMl9zZWxfZmV0Y2gpIHsNCj4gPiArCQkJcmV0ID0gaW50ZWxfcGxhbmVfYWRkX2Fm
ZmVjdGVkKHN0YXRlLCBjcnRjKTsNCj4gPiArCQkJaWYgKHJldCkNCj4gPiArCQkJCXJldHVybiBy
ZXQ7DQo+ID4gKwkJfQ0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IENhbiB0aGlzIGxlYXZl
IEVhcmx5IFRyYW5zcG9ydCBwbGFuZSBwb3NpdGlvbnMgKFNFTF9GRVRDSF9QTEFORV9QT1MgYW5k
DQo+IENVUlBPU19FUkxZX1RQVCkgc3RhbGUgd2hlbiBhIHBpcGUgaXMgcHVsbGVkIGludG8gc3Rh
dGUgaGVyZT8NCj4gDQo+IHNrbF9jb21wdXRlX2RkYigpIHJ1bnMgYWZ0ZXIgaW50ZWxfcGxhbmVf
YXRvbWljX2NoZWNrKCksIHNvIHBsYW5lcyBhZGRlZA0KPiBieSBpbnRlbF9wbGFuZV9hZGRfYWZm
ZWN0ZWQoKSBieXBhc3MgaW50ZWxfcGxhbmVfYXRvbWljX2NoZWNrX3dpdGhfc3RhdGUoKQ0KPiBh
bmQgZG8gbm90IGdldCBtYXJrZWQgaW4gbmV3X2NydGNfc3RhdGUtPnVwZGF0ZV9wbGFuZXMgKGlu
aXRpYWxpemVkIHRvIDANCj4gYnkgaW50ZWxfY3J0Y19kdXBsaWNhdGVfc3RhdGUoKSkuDQo+IA0K
PiBJZiB0aGUgcHJldmlvdXMgY29tbWl0IGRpZCBhIHBhcnRpYWwgRWFybHkgVHJhbnNwb3J0IHVw
ZGF0ZSB3aXRoDQo+IG9sZF9jcnRjX3N0YXRlLT5wc3IyX3N1X2FyZWEueTEgPiAwIGVuY2xvc2lu
ZyBhIHZpc2libGUgY3Vyc29yIG9yIG92ZXJsYXkNCj4gd2hvc2UgRERCIGRvZXMgbm90IGNoYW5n
ZSwgZHVwbGljYXRpbmcgdGhlIHBsYW5lIHN0YXRlcyBjbGVhcnMNCj4gZmJfZGFtYWdlX2NsaXBz
Lg0KPiANCj4gcHNyMl9zZWxfZmV0Y2hfY29tcHV0ZV9zdV9hcmVhKCkgdGhlbiBjb21wdXRlcyBh
IG5ldyBwc3IyX3N1X2FyZWEgc3RhcnRpbmcNCj4gYXQgeTEgPSAwLCB3aGlsZSBwc3IyX3NlbF9m
ZXRjaF9hcmVhIHN0YXlzIGlkZW50aWNhbCBmb3IgdGhlIGVuY2xvc2VkDQo+IHBsYW5lLCBzbyBw
c3IyX3NlbF9mZXRjaF9hcHBseV9zdV9hcmVhKCkgbGVhdmVzIGl0cyBiaXQgY2xlYXIgaW4NCj4g
dXBkYXRlX3BsYW5lcy4NCj4gDQo+IER1cmluZyBjb21taXQsIGludGVsX3BzcjJfcHJvZ3JhbV90
cmFuc19tYW5fdHJrX2N0bCgpIHVwZGF0ZXMNCj4gUFNSMl9NQU5fVFJLX0NUTCBhbmQgUElQRV9T
UkNTWl9FUkxZX1RQVCBmb3IgeTEgPSAwLCB3aGlsZQ0KPiBpbnRlbF9jcnRjX3BsYW5lc191cGRh
dGVfbm9hcm0oKSBhbmQgc2tsX2NydGNfcGxhbmVzX3VwZGF0ZV9hcm0oKSBza2lwIHRoZQ0KPiBw
bGFuZSwgbGVhdmluZyBTRUxfRkVUQ0hfUExBTkVfUE9TIGFuZCBDVVJQT1NfRVJMWV9UUFQgd2l0
aCB0aGUgb2xkDQo+IHJlbGF0aXZlIHkgb2Zmc2V0IGFuZCBzaGlmdGluZyB0aGUgcGxhbmUgb3Ig
Y3Vyc29yIHZlcnRpY2FsbHkgb24gc2NyZWVuLg0KPiANCj4gU2V0dGluZyB1cGRhdGVfcGxhbmVz
IGZvciBwbGFuZXMgYWRkZWQgaGVyZSwgb3IgbWFya2luZyB2aXNpYmxlIHBsYW5lcyBpbg0KPiBw
c3IyX3NlbF9mZXRjaF9hcHBseV9zdV9hcmVhKCkgd2hlbmV2ZXIgZW5hYmxlX3BzcjJfc3VfcmVn
aW9uX2V0IGlzIGFjdGl2ZQ0KPiBhbmQgcHNyMl9zdV9hcmVhLnkxIGNoYW5nZXMsIHdvdWxkIGF2
b2lkIHRoZSBzdGFsZSBwb3NpdGlvbiByZWdpc3RlcnMuDQoNClRoZXNlIGNvbmNlcm5zIGFyZSBh
ZGRyZXNzZWQgYnkgdGhlIHNlcmllcyBodHRwczovL3BhdGNod29yay5mcmVlZGVza3RvcC5vcmcv
c2VyaWVzLzE3OTE4Ny8NCg0KPiANCj4gLS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6
Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIxMTA0OTE1LjI4OTMzMC0xLW1pa2Eua2Fo
b2xhQGludGVsLmNvbT9wYXJ0PTMNCg==
