Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798087043;
	b=LmSOW1bMp5Op7HdTU6jtYMaLFv3NLMqMl4awuiDNfDi3UvL3usCdRVLRlvGi+4ou92Xf
	 xrdDZJirQkh1D6Id+mf8RsxvYMvmNzagYIJLjNpCdwGpZubQcj0DzZlnhPfAXidRUdm13
	 brD349sQaDkyrAAzKZ2kv8TUeS8XiV0rHHmKke3D7Ag3EOmoP8oyZYJ/EThxAAAJdi9dq
	 tBbbW7x13gT8fXz+HdDLOkbSVS3nhIc0reOgDsY3KENPb+39pqFfv/+zdbnWu+awXykXR
	 vBv/Apx8+8fnuV1+Vsh5S0iljkdtvR3zxHaiBCnSdbWiSTbwOu0dlzdhrhce9uh6HnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087043;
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
	bh=J/Qd7gZSW4uEz6dy9lWWQjoGK4O6lDB+ON5Qrw8ExjI=;
	b=Mj90BUIs+lEkZhpLCgljQehiTaTbCyP6/jQIXPSiohNEI4Prb39tUmh8CWceyjDrSYZB
	 TfspcirzjoWFFB6n9goYtsG+AhyZhXbdfhcpNec7htx3jQM17kirh6rLtwiQC1tvxz6tS
	 y1hq2K1f/1dcJBVpO7zKqORwgsFgsrbMl4dwm4v631sk6YcideoRtZ2s3VSNOgFRcw1jl
	 AXE/CcVBzfefI2LY+ydYLbpsvqH3SUU/JHipDa9p/lIT7jzSFfbDLzSjFV9gk+rEITCbi
	 BCkwf3i9Our5mXkh5XMNFJey78tUNI2lx+nV3R+m804YzmaoSmNEgZKLyEG6/HHOMiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jz5QGJg8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BE6606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 04:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jz5QGJg8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798087043; x=1829623043;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=J/Qd7gZSW4uEz6dy9lWWQjoGK4O6lDB+ON5Qrw8ExjI=;
  b=jz5QGJg85C2P3BWe39/Q46tC1tWtM170xDqaDN81Au5n2OlXdNeInruC
   5XKJ6UkVKsM+78Cj1m+b57whKze0+dpmuWtP807M+2bkJBEwXCvzmpaaX
   MC7AhO9J2/qacq6zVjGzOSgaK+A6K94XPaebrIBK6kYFkUqdan5mrX1Hv
   RCFuvmP41hDlCPOlYK/mOIaIPUAHvhR5jrqllg31ZZLNSvDW7/p72dsfj
   4wt7Bc6Y1AuzROmoyEgxygCPxyVdrANNFQpz7kJymNnxhHqAuxZEpPStd
   zh6W5WcEhHLyjDr1ADzQzc9hLQgSNDYsQM+2AwBoLY4iTHqUGwC2QwmIp
   g==;
X-CSE-ConnectionGUID: DmRkblRKSUW0PXMC8s1LVg==
X-CSE-MsgGUID: W71QZOOCQ5iDA23IsOuHVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7116955"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7116955"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:37:23 -0800
X-CSE-ConnectionGUID: BENTZeazTk2gKM6196ZjcQ==
X-CSE-MsgGUID: +sueXgHbTnmqLxRH9RHOXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="21168587"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:37:22 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:37:21 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 20:37:21 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.10) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:37:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I4a9z+krb7LMd7YQ0DT+6Bddz5073y/PXOSKSCMEmZ1YG1Hi241u4fUCpWGNXOFExOkrCqrt6QZSn1jg7t0vWetaclfMwa687kW+4W2ax7dORc4OvRI4cn0yDlY+DnLPx+FHcKt97Hk9gY5kd3yWIFeSHljVAsKAh+1IjTQJQrsoqdF6pmacN0PkQz+FVRB1XziAetkZdef77kwoG06RvVJky/WSlbwJm7SpwuxZ7ZlKksyYpDcIztR3bBSKP4/DIw8RRfqSrPNEqc5H3Sc7astTcZLwkj0GyG9GQIN+G5vUKwvwiKR/FGjoFGp7nLM31ENyTwkb/0Irwq/NSExOCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J/Qd7gZSW4uEz6dy9lWWQjoGK4O6lDB+ON5Qrw8ExjI=;
 b=tRuD79PO+lBs/VfKPNRQV9/oeqTKFqF1kjARXe2Wp8kJbI/XEEnJKKRgofNEkeZSsbHeivkPZoWGhb0LKXIE3L9fKvXgfpYEZGM5EkO3MfM5Jryazb3ydj8ZWFyovsBKzi71q8H6C7W22743GcyMD8W7Y0zUNO7NNaJf6d+WQcXhMIcYAsdq0Vatbyv9wKe1u6oVccEt2JlMGVVEugEcYpfJc/i8sAE+p+p7UGwXjC120RyL/ZXWh6c3mdj/4e9pkeg1qGpN7Uaj6A0TR1MNeHJnT9kPttKUE4EF8mMddkufRnyxc/44JX2oRYE6bJRCSeFBUn4sDkk/hUK6eUbhrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SA9PR11MB587430.namprd11.prod.outlook.com
 (2603:10b6:806:a5::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 04:37:19 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:37:18 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v2 4/4] drm/xe/display: Don't bind the initial FB over the
 firmware's GGTT range
Thread-Topic: [PATCH v2 4/4] drm/xe/display: Don't bind the initial FB over
 the firmware's GGTT range
Thread-Index: AQHdk1qBO1wHwz73mk2BRcwGG1SDlrdrkbCAgAAHBsA=
Date: Thu, 24 Dec 2026 04:37:18 +0000
Message-ID: <DS4PPFE901A304F36B2E903C04B3D205D92E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261224035412.3035032-1-suraj.kandpal@intel.com>
 <20261224035412.3035032-5-suraj.kandpal@intel.com>
 <sashiko-outbox-286841@kernel.org>
In-Reply-To: <sashiko-outbox-286841@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SA9PR11MB587430:EE_
x-ms-office365-filtering-correlation-id: 251517b7-6dd7-4ace-364d-08df617797f6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|261223233116899002|23010399003|366016|1800799024|56012099006|11063799006|4143699003|5023799004|38070700021|22082099003|18002099003|261022105027099003|261009223027099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: MY6CwyLM45dccd1v0m9sgygnOA9mjWreXu4ppaJ3xl4Mgn8uXw5XexVkaf5ou+MZxW+We3cs5oatRA4NRCInFR43FcQkVvUL3C+RPeyt8VLw/xP/KdHsEeRuXqKKZweV/fHC+cr4r2XeZXzzpprFlUBuaOswrH5a9+mtCCD3YP2TGguY3+eolcP/66WXbdYs3/JdJ2EJIjfJGRsaryWM9Zx8cl5jMB8wtgM2RHA2y7NOMDXA3LuxSXB9TAUPL8frnFulh83ildPOvCtlw5zoawFQSo5oTU96G6waMojY391/XEaQns44PANu1eaBCG1NdSad6nl5KdkDc23p+AG/0NswEIPN6cWGke4HavGtIj4tMsHNWPyqABlr2OGQl7YmnZPyTmwG24G1Ks9HhGwvlhgVMW6pRjFfw1oFlgw3jG4A8zuoDkRKvNhaEQK8Wf00ehZKsfKu9QP3KrS8Wlz69J3/k4NioOLPZFx10E6yD51nlskX94r+mJIXJqmLkZjcNrRp4c/OT9HH9l8pz8V6jvOusOK0LC/PITdX0gGjJgJbLuaQtCshLqRWFFN3jKrCsYqxhXFHd+N0aQiJmRJFBffOQFPlfQxwMLWld+MzuDaeCR3SLhtdqkmtavuDyDNcasV2J8pGz/v5z3MpzB1rtnlf+LTLhcSEix+Tn/Vs7g8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899002)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(5023799004)(38070700021)(22082099003)(18002099003)(261022105027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N0s3aG5ZRHo2WE5NNUVGYUNzcG9xZ2hOMnVvdHgwWmJ6b083Z3Vmcm1pRUt2?=
 =?utf-8?B?Smkzcm1pZ3hLSlFhYm1tZlpra0M5T0xwUEFVUUhWSEFGS3B0eW14bjFiQVlN?=
 =?utf-8?B?dkhtVk5ucHFad3hKUzJCMU5EZFN3UVUzVGNZRkdubDViQVlOOWVzR2g0Q1ZI?=
 =?utf-8?B?SEpCRzNUZGY5eHFiRktaTy9QZHhGc0IxQmZIQnBDYUwxa2FBeTRtUTN5RzJq?=
 =?utf-8?B?WE5ZM2RLeDlQRVpCeGg4R3o5eE4yNVVyblZjbnB4dlVPRk5NVUJucFQvcUlF?=
 =?utf-8?B?cCtncXJBSWRiNm9xOHA2Z09rNWplVFkyQ2tTNkI1UXc1L3hZQllQSmoySkRl?=
 =?utf-8?B?ZFlram9VNTV2UkMzTnpDS0RRTEpKQUtPRUR3UWt3aVpiZjlTUExTOWJaWUtn?=
 =?utf-8?B?ckhaeVBEU3QrdGJrQ2ZCQ2JQeEZ6VFNoWk85T2dxZ2VxM3N2cmM4MkoxSkMv?=
 =?utf-8?B?SlRhN1ZaT1laNjJxeDJxOGR5L2lwYWlhYmtER3dKQlJSQnFvT0RoUkVSMTQ5?=
 =?utf-8?B?eW1lWTdLbm1MSGl0TlVUTzhvazVrQ1VBRTV5Y2FRdW9qaFdEMjRUdFN2cXEr?=
 =?utf-8?B?OTNTK2xEL2ZBQVgwSnBZN1U3K2Q2dTU4YjdpNERUSFpEbGIvYnNYeGFaby9R?=
 =?utf-8?B?MGp0Y05mRTlhcWJ5TmZ5YnJPMi8yd2xvSDFtV0J4Yzc4S1Npb1BlbnJKT2tQ?=
 =?utf-8?B?SHl0Q1VLSkpFeGI3K01GSlJLRzdyUmdlRDFkV3V4OCt5TlRqTmJkandoazV5?=
 =?utf-8?B?TjBSd3VOL09ZU09TVUJPaW9LMmVHK29tTXFzRTRCbTAzTFZJek9FNGtGY1h0?=
 =?utf-8?B?K2owQ045REk2SFJ6b0tXaHBucUh1elZkcjRqR2w1VGRRb2xLTDd0M0NxUHBC?=
 =?utf-8?B?Z2xEL2ZncGIxVzh4Yk5HcDUyTXF2SmQwcVhERGE5MWVkL2FuRG5TQUZtMkR5?=
 =?utf-8?B?eFVEdmk3Uk1YYTZGNmFhRVFGQW13NHZTdVVoVzR0OTN3ZExOaWJZVG1qUVIz?=
 =?utf-8?B?UjI4azkxR0tKd05hN2JtYVRpVTdSTjZMQ2JtSnMrcmsrRzJMMW84VFBzcXVQ?=
 =?utf-8?B?Mkd3QTBDcEpORHl3V0dkOGFvVktFSURJU3ZCK1c1OER3bXVETXR1UTZyTU9H?=
 =?utf-8?B?Y3ZrOFpiRGoxbjFFWVBGNW85Y29yU2dyaW1MU0RuVkwvTVFtSFJpVm1nSUd1?=
 =?utf-8?B?T2xNd0lRajRXcTlkV0JZN3hEd0lIa1ZkVXovTlR2amsvQ3oyM3ZMTk96TW8x?=
 =?utf-8?B?a1hmVWo0QzF3TFFtWWM1RElDcUJvRURCUTFIUDk5MWc4YzlRR2dZVWU1bTVY?=
 =?utf-8?B?YkhUcVMyN0E0dWxMcTRTWkIvQk1LNnVaN3haNm5OSXNuM3RRT1drVkpBYk02?=
 =?utf-8?B?WkVoTXFTY05qUzVkMDdLNDNmSVVCT3hzYVc5bGpUbmhBTVBpQ0EvMFQ0aVUz?=
 =?utf-8?B?Y2puc1FFNVhCV0JYeEF6cWdtbStGcXBpSVJhR2ZwdmMyWGJrbFBMcUQvWjQv?=
 =?utf-8?B?NEpjWUJOMVZmb0xIcUVNMC91UmNucHRnSkZRNDVueEZnVGdwUGppbk40Q1p2?=
 =?utf-8?B?ckplZEQzVGM5clFsdEJmNzEvS25GMzJUcWtNSVhqNSsvRWJvSHgwc1pHY29M?=
 =?utf-8?B?bnZoMm9TTnQ3eXVxeUhTQ0JzSWhveStYaDZPdVRjTXk4OG8rTzZ2YXF4WUV4?=
 =?utf-8?B?dFBFRVNhcnNMRFlIc3pxVERDSVc5MzFNQ2M0REFuMHhDM05uQlQyR2Q0YW1r?=
 =?utf-8?B?L2pkZ1J5Ky9KcUlzUjZIUVdlOW0vdnBGdTVkQ1ZTVGpPMGkwN2F3YzdDeUN2?=
 =?utf-8?B?VW5mTjFIQ3hvTEpwdStPODJqUjg4SnZNeXlzdjVDcmQ2V3NNNDJYS0NRQXUy?=
 =?utf-8?B?VVhUQUpwRDBoTmpDUnkxQ3J6ay9zdU9OZmYrUlFKcEpjZTRKYThiUUg4dG1R?=
 =?utf-8?B?UGVDaEYzVHd0L05UL0Q1OXFIYnk2dG9maVBYUnhVWHRnRUIrMDVvQ05PVXRo?=
 =?utf-8?B?T2xjajYvWWVTQXRVa1laWCtERHlIdExhcm1WTWdJeXA3NVdCaU1lMkdjVVpY?=
 =?utf-8?B?MENuS2NHVzY1UE1NM3RhbVd2c0NNdjFRNU10azZFUUFWRVU3VFhmb2ZWK1Fm?=
 =?utf-8?B?V3B6by9GTjZhbjdqUUZ5TzhCTHdMcW9XbkxkTnpvcGVjQm15VDB5UE5OeEpq?=
 =?utf-8?B?b21ieEhvMDRYNmFhSjBURkMrNjRmaVdXUUd3QTJJTUdjZ3JZWHZMRjMrVlpV?=
 =?utf-8?B?dUo1R1hsOGp1OG9uWHNlbml6N2QwU2o3Ni9jK093TnNoa3J2ODNHbVFpRTVh?=
 =?utf-8?B?VmhHbFVUWTVKUGw4Q3kxOWxFYVBUbW1vWW9GYjRrNjZCNVV1VlJrUT09?=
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
X-Exchange-RoutingPolicyChecked: jtAa+Q3k/tZ5/S6u+08pyZdXBuD9F3DF9K3QCMNA9e+EV5w9pMLPqFfy7xUijn59orORRGfCDQB/nHj0g8vD/L/f40EXVCyfSMkfUxUpahvMAfsHuaIgJanPFsJDsqEz5XzBQ0ciXc+TXTXYesLyQP17QGiG+pRnTZMNdU3oZ6glKG2BPymQ4RYbbv6oGfV2+kQAZ3xWYvg/pY9SoSHnZvRkiZ3J5LXkqrzPNR52zPPulxVLuabmhz3/D631uw+tchkQvjdmvI3uMxmDYrYGIvn1O3LFXaijukH7yVBUrtyOZ8LPtlwaKNxtinCJkUk7i/W8SN9vx64W02osHrRFxw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 251517b7-6dd7-4ace-364d-08df617797f6
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 04:37:18.7545
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PkIL5gLRjtH7fU/yrqeQoD6lSkF4B3OYWhcrdjspMA3/SxOmLlRdocV4dK/BgCQ1Od6gg7Z5ikUwBhqTAv5X/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA9PR11MB587430
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMjQgRGVjZW1iZXIgMjAy
NiAwOTozNw0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjIgNC80XSBkcm0veGUvZGlzcGxheTog
RG9uJ3QgYmluZCB0aGUgaW5pdGlhbCBGQiBvdmVyIHRoZQ0KPiBmaXJtd2FyZSdzIEdHVFQgcmFu
Z2UNCj4gDQo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2
aWV3IGZvdW5kIDEgcG90ZW50aWFsIGlzc3VlIHRvDQo+IGNvbnNpZGVyOg0KPiAtIFtNZWRpdW1d
IGRybS94ZS9kaXNwbGF5OiBpbml0aWFsX3BsYW5lX2JvKCkgY2FuIG92ZXJ3cml0ZSBhbm90aGVy
DQo+ICAgcGlwZSdzIGxpdmUgR0dUVCBQVEVzDQo+IC0tDQo+IA0KPiBjb21taXQgNjg2NDEzNzhk
ZmI0Nzc0ODJhZGQ3YmI1Yjk1YWM0NWI2ZmQyYzI4Nw0KPiBBdXRob3I6IFN1cmFqIEthbmRwYWwg
PHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPg0KPiANCj4gZHJtL3hlL2Rpc3BsYXk6IERvbid0IGJp
bmQgdGhlIGluaXRpYWwgRkIgb3ZlciB0aGUgZmlybXdhcmUncyBHR1RUIHJhbmdlDQo+IA0KPiBU
aGlzIGNvbW1pdCBzd2l0Y2hlcyBpbml0aWFsX3BsYW5lX2JvKCkgdG8NCj4geGVfYm9fY3JlYXRl
X3Bpbl9tYXBfYXRfbm92bV9hdm9pZF9nZ3R0KCkgc28gdGhlIGluaXRpYWwgZnJhbWVidWZmZXIn
cyBuZXcNCj4gR0dUVCBiaW5kaW5nIGF2b2lkcyB0aGUgZmlybXdhcmUncyBHR1RUIHJhbmdlLCBh
bmQgbG9ncyB0aGUgY2hvc2VuIEdHVFQNCj4gYWRkcmVzcy4NCj4gDQo+ID4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hlX2luaXRpYWxfcGxhbmUuYw0KPiA+IGIvZHJp
dmVycy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfaW5pdGlhbF9wbGFuZS5jDQo+ID4gaW5kZXggOTVj
MDdiMDMwMzk2MC4uNWZkZmI3MWNjODZhOSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9k
cm0veGUvZGlzcGxheS94ZV9pbml0aWFsX3BsYW5lLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9k
cm0veGUvZGlzcGxheS94ZV9pbml0aWFsX3BsYW5lLmMNCj4gPiBAQCAtMTIwLDggKzEyMCw5IEBA
IGluaXRpYWxfcGxhbmVfYm8oc3RydWN0IHhlX2RldmljZSAqeGUsDQo+ID4gIAkJCSAgICBkbWFf
YWRkciwgJnBoeXNfYmFzZSk7DQo+ID4gIAl9DQo+ID4NCj4gPiAtCWJvID0geGVfYm9fY3JlYXRl
X3Bpbl9tYXBfYXRfbm92bSh4ZSwgdGlsZTAsIHNpemUsIHBoeXNfYmFzZSwNCj4gPiAtCQkJCQkg
IHR0bV9ib190eXBlX2tlcm5lbCwgZmxhZ3MsIDAsIGZhbHNlKTsNCj4gPiArCWJvID0geGVfYm9f
Y3JlYXRlX3Bpbl9tYXBfYXRfbm92bV9hdm9pZF9nZ3R0KHhlLCB0aWxlMCwgc2l6ZSwNCj4gcGh5
c19iYXNlLA0KPiA+ICsJCQkJCQkgICAgIGJhc2UsIHR0bV9ib190eXBlX2tlcm5lbCwNCj4gPiAr
CQkJCQkJICAgICBmbGFncywgMCwgZmFsc2UpOw0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+
IENhbiB0aGlzIG92ZXJ3cml0ZSBhbm90aGVyIGFjdGl2ZSBwaXBlJ3MgbGl2ZSBHR1RUIFBURXMg
b24gYSBtdWx0aS1kaXNwbGF5IGJvb3Q/DQo+IA0KPiBpbnRlbF9pbml0aWFsX3BsYW5lX2NvbmZp
ZygpIGhhbmRsZXMgYWN0aXZlIENSVENzIG9uZSBieSBvbmUsIGJpbmRpbmcgZWFjaCBwaXBlDQo+
IGJlZm9yZSBxdWVyeWluZyB0aGUgbmV4dCBwaXBlJ3MgUExBTkVfU1VSRi4gIFBhc3Npbmcgb25s
eSB0aGUgY3VycmVudCBwaXBlJ3MNCj4gYmFzZSBhcyBnZ3R0X2F2b2lkIGxldHMgeGVfYm9fZ2d0
dF9pbnNlcnRfYXZvaWQoKSBiaW5kIGxvdyBpbiB0aGUgR0dUVCB3aXRob3V0DQo+IGtub3dpbmcg
YWJvdXQgb3RoZXIgYWN0aXZlIHBpcGVzJyBmaXJtd2FyZSByYW5nZXMuDQo+IA0KPiBJZiBmaXJt
d2FyZSBoYXMgYSBzZWNvbmQgcGlwZSBzY2FubmluZyBvdXQgYSBkaXN0aW5jdCBmcmFtZWJ1ZmZl
ciBhdCBhIGxvd2VyDQo+IEdHVFQgYWRkcmVzcywgYmluZGluZyB0aGUgZmlyc3QgcGlwZSBvdmVy
d3JpdGVzIHRoZSBzZWNvbmQgcGlwZSdzIGxpdmUgUFRFcy4NCj4gV2hlbiB0aGUgbG9vcCByZWFj
aGVzIHRoZSBzZWNvbmQgcGlwZSwgeGVfZ2d0dF9yZWFkX3B0ZSgpIHJlYWRzIHRoZQ0KPiBvdmVy
d3JpdHRlbiBQVEUsIGNhdXNpbmcgdGFrZW92ZXIgdG8gZmFpbCBhbmQgdGhlIHBsYW5lIHRvIGJl
IGRpc2FibGVkLg0KDQpUaGlzIGlzIGFuIGlzc3VlIHdoaWNoIGFscmVhZHkgc2VlbXMgdG8gZXhp
c3QgYW5kIGhhcyBub3RoaW5nIHRvIGRvIHdpdGggdGhpcyBzZXJpZXMgb3Igc29tZXRoaW5nIHRo
YXQgdGhpcyBzZXJpZXMgYWdncmF2YXRyZXMuDQpPbmx5IHdoZW4gdGhlIGZpcm13YXJlIHNjYW5z
IG91dCBkaWZmZXJlbnQgRkJzIG9uIGRpZmZlcmVudCBwaXBlcy4gDQpBbHNvIEFGQUlDUyBHT1Ag
c2hvd3MgdGhlIHNhbWUgRkIgb24gYm90aCBwaXBlcywgYW5kIHRoZSBzZWNvbmQgcGlwZSB0aGVu
IHJldXNlcyB0aGUgZmlyc3QgcGlwZSdzIEJPIChwcmV2aW91cyBjb21taXQpIHdpdGhvdXQgYSBu
ZXcgYmluZGluZy4NCldpdGggZGlzdGluY3QgRkJzIHRoaXMgaXNuJ3QgbmV3OiBiZWZvcmUgdGhp
cyBzZXJpZXMgdGhlIEJPIHdlbnQgcmlnaHQgYWJvdmUgaXRzIG93biBGQiwgd2hlcmUgYSBzZWNv
bmQgRkIgcGxhY2VkIGFmdGVyIGl0IHdvdWxkIGJlDQphbmQgaTkxNSBwaW5zIHRoZSBCTyBhdCAw
IHdpdGggb25seSB0aGUgY3VycmVudCBwbGFuZSdzIHJhbmdlIHJlc2VydmVkLiBLZWVwaW5nIHRo
ZSBiaW5kaW5ncyBjbGVhciBvZiBldmVyeSBwaXBlJ3MgZmlybXdhcmUgcmFuZ2UgbmVlZHMgYWxs
IHBpcGVzIHJlYWQgDQpvdXQgYmVmb3JlIHRoZSBmaXJzdCBCTyBpcyBjcmVhdGVkLCBpbiB0aGUg
aW5pdGlhbCBwbGFuZSBjb2RlIHNoYXJlZCBieSBpOTE1IGFuZCB4ZSwgc28gdGhpcyB3b3JrIGlz
IHRoYXQgY2FuIGJlIHRha2VuIHVwIGFzIGEgc2VwYXJhdGUgc2VyaWVzIGlmIHJlcXVpcmVkLg0K
DQpSZWdhcmRzLA0KU3VyYWogS2FuZHBhbCANCg0KPiANCj4gLS0NCj4gU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjI0MDM1NDEyLjMwMzUw
MzItDQo+IDEtc3VyYWoua2FuZHBhbEBpbnRlbC5jb20/cGFydD00DQo=
