Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243112;
	b=U3tinAJH5hWlIuz4FlAUwy9gdyPdryQ+sIf4bZOJwRBvCR2LF2RkjTGNKP6hI8c9wSdI
	 osl8iEPPUC8+39Axss5IxHkKXyXONSlYKwORXcTGkawazn/kC8h5u4mVvnKtCXFHzpL3T
	 FeZKOvAKxK1YYeMZlPZrtsws+Lzc17u2fnbLNvEBUg1Nipu6MtjfIUBefMe7oT28yynKw
	 QtgVpPb0Q5jg78PbfMAGXrB5x9Dq7oP7BbVd9U6qmM6causpuR0rseez/qh0kA1TBe/Fk
	 TtLWaiU+NQ9isA7JkQC7l+J7/cvt1Xg9GNaDFPzN1DbMSo/w6Fmx2c5rrcAKLxPmMDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243112;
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
	bh=RO7epVakBH1CE8mCykcmuDxFwlmIOiD+IHYwsFOHISM=;
	b=o93Xi4h9lpIA6u7f2aj0EMWQq4hfLeA41DpaTKcD8mavwR2yOxnNCzdQxVQLZW7Hsm7E
	 uLiLboFHxQ4tNgdkehN9Lt8AsdTPAGuOYIouL8STYFzTIMTFBq9tp469TiaSHWWTXmsjv
	 0mcEFFXPL/KHBRCags6LY4tkJ+6LiRPHaeIdFUPIS0jwnYgSdzIRrDDt94DowJsB6gFzN
	 l8Z0RPYp/01cetMGobIndCWVRe9iN53NYe+oJel3YwOu6uxhRu0sr1tUBBWOGh+8IeVxV
	 YqI5/YY+WSC6Q4lbBSLpBAZO0Q8zmrHg6BzH/8p9AXbjzwHdhXm2tODN/G2aphRx8ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KYhHliiD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37552606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37552606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KYhHliiD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797243112; x=1828779112;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=RO7epVakBH1CE8mCykcmuDxFwlmIOiD+IHYwsFOHISM=;
  b=KYhHliiDxXvaXHyIC79TOHX1f3Kz9b0hrkmimxXFsUXWHndEFnVsbFOE
   2SXeNbxc1bksUUoJ+grc5NosXaNL/3O2Fodp8hIqwd9AjZI+659TQujEX
   Z/o6dMJjZTwCQTlLhzJTABFVVc2eyRX6rH1dX4a5hxFibshjYcSFXKkE/
   GkU7pA59nl+RIsbiGARswnVA2PxFiIppE6LcCc0kKEg1KOC3bBqyVf7Xl
   8e59KMJqPKgVk84oq7CLiUcVooRWk2iw0Sk2lpByc1CjrFdZ8h2usL1N6
   b4nzm4m+VHYrNvULu3RglPCeN1ozViCmtMjMcnqnd1IJC19rpKmcr5FpE
   A==;
X-CSE-ConnectionGUID: YqzfPSeiQwO31awHv2yYpg==
X-CSE-MsgGUID: tiVOI8KsS5KeG0RoVh5C8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6117313"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6117313"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:11:51 -0800
X-CSE-ConnectionGUID: 0D7Wp8C1TFSmNnfE+tHkig==
X-CSE-MsgGUID: dUN6M6eNTVmZGH2ddmEZPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16538670"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:11:51 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 02:11:50 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 02:11:50 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.56) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 02:11:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y9CPEyi2ouDMWRNd1mxt8z9MIKn2r1LNtYnI+pFsz37bFcdH6sPHXSO3FUmytTIvlhiHlwwJ1LeYly5pOpbnD6Hm3oF+wagXJ6nUu1KMFZ8Pj+ofDIIqGWHM0v9RqtSNWUXBWH8HR9H6oo8FG4ilWCfXfgRbhoRJ4vNMBFSD0t2bLpyuo6UxmuU4y5ilfbTXP5mNxzS+Hb9fOaGCPYO/AbjWMOLZIlzmz4OsMj68gm5+nK4iFQzCagOASSLwPwEDevth1F54cLq5rIr3eLIDJUxrV5DNhyAzjI+FOEbAydAOTOYRlVrCRe7Mo6JsXVkEA7FELA2h/H58PSmJraiyoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RO7epVakBH1CE8mCykcmuDxFwlmIOiD+IHYwsFOHISM=;
 b=IfB0ymtngTw8EteEIEYGa2oHEMzEfo21c1mMGFAYM1GhtDsLXHUpc+H7vI9BEfzKEo9R8VOY9VPpSUJ+4T7OtOYD5FB36GXOqOo/kA8fezqOSN6wzi/t8Vd8mSSsgNEdUSJ3Uc9FO8jzx42zeX6DAiPgAN6PxzTiOVYlCEh0iXz/xKKtDWg+pdkroTmPsoRLso2omQc9a+fBv2K6LjFxdErAMMyazzlGv86/wLUd6fmN/QqrQhSrmfIFSxj4OmwhZh41ntYJjgwuyZSaKfLzi6zi72S69XIwX69FH+s/v9hD9c1qYiXDi/6Zrw3LrwnSxjtzjwRmLLw+vjd/TcJPtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by PH7PR11MB8059.namprd11.prod.outlook.com (2603:10b6:510:24e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 10:11:48 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 10:11:47 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Deak, Imre" <imre.deak@intel.com>, "intel-gfx@lists.freedesktop.org"
	<intel-gfx@lists.freedesktop.org>, "intel-xe@lists.freedesktop.org"
	<intel-xe@lists.freedesktop.org>
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: RE: [PATCH v3 10/13] drm/i915/ddi_mgr: Keep AUX access consistent
 with DDI pool routes
Thread-Topic: [PATCH v3 10/13] drm/i915/ddi_mgr: Keep AUX access consistent
 with DDI pool routes
Thread-Index: AQHdiBUmV1pWR7pQKEK+ATwVYRaeWrdcVr/Q
Date: Mon, 14 Dec 2026 10:11:47 +0000
Message-ID: <MW4PR11MB657051598FFFE577284703AEEF502@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261207192418.1584765-11-imre.deak@intel.com>
 <20261209193931.32697-2-imre.deak@intel.com>
In-Reply-To: <20261209193931.32697-2-imre.deak@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|PH7PR11MB8059:EE_
x-ms-office365-filtering-correlation-id: c776e1e7-d6d1-46b3-d7ef-08df59caa9ad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: OFQVDCuvRhrMWHilaNOXJip2Vt3vjY5Xbxr8mTGR/JMM5CBNBwBymDsNn7UmSFe19GYggGhom1IEmxSjJmy3V6pqbfoj8EtX54z3Jn5agUCW9t0h1g3Ezpw4qHjMi90cbWIyJO7z7n1WarYPWVXFUd4HG8yWSxRQxNh37VE081b9kZjEH1p5G2e1O/CJkprw1FSei1PzX23EBrSCYBbB+RCvf9SdLQBZ8sgSPGjQNo99EroQWOZchw7z+NkxBHnESQEzFUNzIbv3w4UH2CAmI8uHdQKcufLc+Hda9t/uOfs5qleIKfG1nC3yuhozvGI/hi6HInWCRkT0/JzwJliGrpvlJk4XWsJ4cBUUpXVDWsZTyZuq40KXZVP108yexhPTxDoJZAbRap5plJFw1vs7yIdR97kbmGjDYiJ/pnuAlQNbs4Jd/Ter7e+4pcBI2t2xHrKLqsSZ3l8KmSF1n6O+jq6YPnfsjGIeTZknVbY5Knl0LRqE8sUgkAWzQDSoQ79Wi7uZXFS1izkYhEcdgfqSVY9T13F4aRUqk+nmHmEPVIWx9LVrxA5tECgWaDKRvH1ZGymEqsusj6QBl1j1QpqvrkTrEhKdFtZFQmoexTbu2YGaInrHjgyUcCRHV2wgAi601QqN/nKapNMGqxcrTgOC8kWHKoJYsSPWwABizpoHXSRDsZzAX+qTW8LDWYfUQjq5t4bkkVvxDvP9z/IrCfBhSnIdvMZlSfDCxkHKCGk/F/U=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6570.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RlhJYkNPSTR0aGdHNGliTnEvSVk1ZzZzalN4M1NlNlg2Z3QvRXJpQ2cvSHpo?=
 =?utf-8?B?V0VDTCtvbzZrNHQreUJBc2FSSkNWN0FjbE0rMUtXWkovZ3A5R0R6VVNUenhQ?=
 =?utf-8?B?WXpnR29XSGdQUy9BWmlEemZGbCtEMjVyaDdDUk9SUlE5RW9lVnJhdzFTNDdD?=
 =?utf-8?B?TGh2MXF3Q1Q2YU12RldHTU5NUWl0bC9WaHNzNUVnMnp2eDQ0OVVLOUlUdkFu?=
 =?utf-8?B?NEt2TDFhbHEra2hCQ1J2cDdTT2g3eFdnUHpLUE1GVDJtSUwwWFVOd0FIbitk?=
 =?utf-8?B?cXZPUFlPNzFmeHl4Tk1VRHEyQkkxaU5jdXZaYXNZYlN1ZWQxRCtDNUxrVUhz?=
 =?utf-8?B?ZXM4VU9sN2NvMGVXZDhiVWZvNjNIOFRML2dKZjFEbGxvYmZ5cXJmajJHbHRF?=
 =?utf-8?B?eVoxWUx6VlAwcE9xWnpEWFdCVUFVcS9hektPRVBDMVpTZGJOVlFndndEaExn?=
 =?utf-8?B?VVNFNVY2YVF6SFllYkxKM2tzalBLU3FtZ1EyR1Q0bjlLbFFBZmlsWXFuSEYw?=
 =?utf-8?B?UWZwdytMSExqUlB2cVpMckpZeWVRVytnRnNkRGkvNlJOUXlrRDBVZUxmNWJs?=
 =?utf-8?B?aDUwZzFCYm5vR0pTTlJSdzZnRGNjVW9kMWRiV0R1ZVN6TXlSWnhlcWM2RkFO?=
 =?utf-8?B?ZDlDYlVNTFZiMEc5Nks1VDdaVlc1Z2VsRTROd1FTKzNQaTd0MDV3Wm51OTBZ?=
 =?utf-8?B?L3hLVEduUmxwYThPaTdEZnV5bDhYeGVaUm8rSFQ5VjFDOHM5QVZkRWxKZ0VE?=
 =?utf-8?B?N1Q2QnZYcHA0ZHpDS1QvT01uVm1nUlhib09EMkdwbUFkUWlVOGFDSlQvVlBr?=
 =?utf-8?B?Wm1mRGhvWVRmUzYxWGZRcmxkRVJ5ekswTVdySEVaZ0JXaTlQdTQxZzJkbnZY?=
 =?utf-8?B?RFU0MzY2MTZVQi9jemdVRnQvOXNRSENTNlg2bUp1TCtMZlZqU3VxK0UwMmxF?=
 =?utf-8?B?a3RyeG13Z1djdkhOMzhjS2E5SWd5ZDhQY1orQk5NUXNUMnl6djhrbzlaK2ox?=
 =?utf-8?B?aXFIbmx5ZThsYisxT1dwR1JMLzk5WmRraEorSnZwWkswWitDN3M0eWU0K0N2?=
 =?utf-8?B?SThBMjY5SitVYTFsdTNBc2pvMXFFWVJSbWlDYldPeGc0NlI2bVV5QUxhT3B0?=
 =?utf-8?B?R1dzMm5wa3Q0VVhCSExlTHFVV2RqQ1dBZ3p6Q1JJMmNQUXcwZm43bnpXT2ZD?=
 =?utf-8?B?SXpnemR3WEgreDVGRVlGQ2NzdC9NU0c0N2R4b0FERmE3NnRWcjNWMHliV0Zj?=
 =?utf-8?B?aUF5VEhxQTNpZXNKY1NlY1paZHdCSVc4SnBIT0kwME9pMWFtVWhadTg0dm1r?=
 =?utf-8?B?aTIyckNOeEQ2TFhtOVNCYkhvNHU3d25BTUpwZkhESVZrNkZNbzFBWEVMMkJK?=
 =?utf-8?B?OGZOaDE4bEFaUVV1MzRRWWttbzhmOHE1cXJhOHlsN2Z2VzI3MGhpQ0hLaGVT?=
 =?utf-8?B?ZVBDdWxtS01nY3Y0TFplY0pUQjhuVERyRnp3NXdNUklkcDJ1SXVsTUdUd1px?=
 =?utf-8?B?VmlFWGp1S1Rqdi9uQVJCR2E5NGM0WDVUaDM2U1J1OVZnSVhDTlNINk1CUENj?=
 =?utf-8?B?QkZST3lNY0Q1UmpMZ1lwOHB2R28zQUdTb29VbWQxanVwNDJ2OWQyVmFwWnZQ?=
 =?utf-8?B?aWRnelpkWm5LdGlHRERoUWlZRWdiU24ySVZaWElxYk1HY2grSmNhem0yYXN0?=
 =?utf-8?B?UGZvN2sveVh5eXpRcmRrNGg1eWtrZVBKdk0wVmJ3MjlSaS9Bek5wNUpFYThY?=
 =?utf-8?B?L1p2QkdzQUJLemhlTWYvYk9WN281WlUvMVFUQ3RFRDhjUTJuQnJYUUhOU2da?=
 =?utf-8?B?WW9MeXdOeUxSOXFjVFgzUUpWNWRHaXFFV0J0dzZXb2N1c21DYmQ1YlJPVHFo?=
 =?utf-8?B?QUR0ZVBKSkRTTllQZ3RrcXRRVmx1N1hRdmtFMWl6V2EyeXdQajdic1lQdVR1?=
 =?utf-8?B?ZVR5VWFPQTFDbkdCVG9yY0ZuVUw4YnRBYzNZeVZHbWIvRFJkTW13Mm9hM2dz?=
 =?utf-8?B?SzE0OFRYYTBRMWkvOGErajE1Q1NSRE8zQkVNazdSclRuczNCcXVDYlBDQzhB?=
 =?utf-8?B?cDZwc0R4UU1yOUFBdEpsYmtXZCtFbVFHRFM1bHUyM0gvc1VNRlE5bmdIR2M4?=
 =?utf-8?B?cjRVMnBOWERHL2VyNStWNDdHUm5zREcrN0tSRGc2bmlhUEg3em9id29DSXg1?=
 =?utf-8?B?djIxemhmakpsL1RJRFdMSWxwQUplekVzdmUzbGhVVDFOejNCdEs1cjJ3YUtp?=
 =?utf-8?B?c01RWVFJNmJQTTRORTd2bFhhRmVwSDJrSzYwRTFncUFSM1R4NXRZSG1IWEMw?=
 =?utf-8?Q?o9K5GBxDTMdXlpAEoT?=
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
X-Exchange-RoutingPolicyChecked: WE1+ShL0ut0md97xRg2X59xhYbaG30yPjIOiq5GL/unp07RVRavtMQK6syHpHUztu9NL/VzDyHVTyuQJo0+/0rnsI814KKiFZGvo/0gsTn0w/VglUDtdUnwKE9lrH31qVV5Dh61A9rfBCYm7YIkPgMIjwT/LbUWpa/9lFjs1YSTX7CikgLjjLXlpFsxE7/mQFbtTefViIyvIg20lR9pTkhIHCtDydoWoR3piEvl9MIH7gEGbbVHjeDu/Ha5lSvRIaxk6VFWONPQxUmrROscDuExAAsJ2KulNPvgew22Cp+LjnZUKKAt83urFGTauStbMUxCHLCnYeAgB1WvSJBgOAg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c776e1e7-d6d1-46b3-d7ef-08df59caa9ad
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 10:11:47.4550
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lAlWv22I7tcm0vb379sqgXw2mIOVMC78zA9R+t6u5ahQtD1NbxAX7DSCBxi8F3j2DF0cH0weuJXrNmURCndQmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8059
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC1nZnggPGludGVsLWdm
eC1ib3VuY2VzQGxpc3RzLmZyZWVkZXNrdG9wLm9yZz4gT24gQmVoYWxmIE9mIEltcmUgRGVhaw0K
PiBTZW50OiBXZWRuZXNkYXksIDkgRGVjZW1iZXIgMjAyNiAyMS4zOQ0KPiBUbzogaW50ZWwtZ2Z4
QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+
IENjOiBzYXNoaWtvLXJldmlld3NAbGlzdHMubGludXguZGV2DQo+IFN1YmplY3Q6IFtQQVRDSCB2
MyAxMC8xM10gZHJtL2k5MTUvZGRpX21ncjogS2VlcCBBVVggYWNjZXNzIGNvbnNpc3RlbnQgd2l0
aCBEREkgcG9vbCByb3V0ZXMNCj4gDQo+IFNlbGVjdCB0aGUgQVVYIGNoYW5uZWwgZnJvbSB0aGUg
VkJUIGVudHJ5IGZvciB0aGUgZW5jb2RlcidzIGZpeGVkIERESS4NCj4gVGhlIG90aGVyIFZCVCBw
YXJhbWV0ZXJzIGZvbGxvdyB0aGUgcGh5c2ljYWwgcG9ydCB0aHJvdWdoDQo+IGVuY29kZXItPmRl
dmRhdGEuIFByZXNlcnZlIHRoZSBEREkncyBWQlQgQVVYIGFzc2lnbm1lbnQgYW5kIHRoZSBleGlz
dGluZw0KPiBwbGF0Zm9ybS1kZWZhdWx0IGZhbGxiYWNrIHdoZW4gbm8gY2hhbm5lbCBpcyBzcGVj
aWZpZWQuDQo+IA0KPiBSZWplY3QgQVVYIHRyYW5zZmVycyB3aGVuIGFuIGVuY29kZXIncyBEREkg
c2VydmVzIGEgbGVnYWN5IFBIWSB3aG9zZQ0KPiBWQlQgZW50cnkgaGFzIG5vIERQIHN1cHBvcnQs
IHN1Y2ggYXMgYW4gSERNSS1vbmx5IHBvcnQuIFRoZSBEUCBjb25uZWN0b3INCj4gcmVnaXN0ZXJl
ZCBmb3IgcG9zc2libGUgYWx0LW1vZGUgdXNlIG11c3Qgbm90IGlzc3VlIEFVWCB0cmFuc2ZlcnMg
dG8NCj4gdGhhdCBsZWdhY3kgcG9ydC4NCj4gDQo+IHYyOg0KPiAtIERyb3AgdGhlIHJlZHVuZGFu
dCBwb29sIG1lbWJlcnNoaXAgY2hlY2sgaW4gdGhlIEFVWCBhdmFpbGFiaWxpdHkNCj4gICBoZWxw
ZXIuDQo+IHYzOg0KPiAtIENoZWNrIEFVWCBhdmFpbGFiaWxpdHkgYWZ0ZXIgbG9ja2luZyB0aGUg
VHlwZS1DIHBvcnQgc28gcnVudGltZQ0KPiAgIHJlc3VtZSBjYW4gcmVzdG9yZSBhIGZyZWVkIGxl
Z2FjeSBEREkgZmlyc3QgKFNhc2hpa28pLg0KPiANCj4gQ2M6IHNhc2hpa28tcmV2aWV3c0BsaXN0
cy5saW51eC5kZXYNCg0KUmV2aWV3ZWQtYnk6IE1pa2EgS2Fob2xhIDxtaWthLmthaG9sYUBpbnRl
bC5jb20+DQoNCj4gU2lnbmVkLW9mZi1ieTogSW1yZSBEZWFrIDxpbXJlLmRlYWtAaW50ZWwuY29t
Pg0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGRpX21nci5j
IHwgIDYgKysrKysrDQo+ICBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RkaV9t
Z3IuaCB8ICAxICsNCj4gIGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBfYXV4
LmMgIHwgMTggKysrKysrKysrKysrKysrKystDQo+ICAzIGZpbGVzIGNoYW5nZWQsIDI0IGluc2Vy
dGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2RkaV9tZ3IuYyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfZGRpX21nci5jDQo+IGluZGV4IDcyOTRkODQ5OTRmMWUuLjNkYTc3Nzc2NTc5
ZjggMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGRp
X21nci5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGRpX21n
ci5jDQo+IEBAIC0yMjYsNiArMjI2LDEyIEBAIGludGVsX2RkaV9tZ3JfZ2V0X2RldmRhdGFfZm9y
X2RkaShzdHJ1Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSwgZW51bSBwb3J0IGRkaSkNCj4gIAly
ZXR1cm4gaW50ZWxfYmlvc19lbmNvZGVyX2RhdGFfbG9va3VwKGRpc3BsYXksIGRkaSk7DQo+ICB9
DQo+IA0KPiArYm9vbCBpbnRlbF9kZGlfbWdyX2F1eF9hdmFpbGFibGUoc3RydWN0IGludGVsX2Vu
Y29kZXIgKmVuY29kZXIpDQo+ICt7DQo+ICsJcmV0dXJuICFpbnRlbF9kZGlfbWdyX2lzX2xlZ2Fj
eV9wb29sX2VuY29kZXIoZW5jb2RlcikgfHwNCj4gKwkJaW50ZWxfYmlvc19lbmNvZGVyX3N1cHBv
cnRzX2RwKGVuY29kZXItPmRldmRhdGEpOw0KPiArfQ0KPiArDQo+ICBzdGF0aWMgc3RydWN0IGlu
dGVsX2RpZ2l0YWxfcG9ydCAqY29ubmVjdG9yX2RpZ19wb3J0KHN0cnVjdCBpbnRlbF9jb25uZWN0
b3IgKmNvbm5lY3RvcikNCj4gIHsNCj4gIAlpZiAoY29ubmVjdG9yLT5tc3QuZHApDQo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RkaV9tZ3IuaCBiL2Ry
aXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGRpX21nci5oDQo+IGluZGV4IDg4NzA3
NWUwMTk3NzAuLmRiMTBkMGU4YjNhOTcgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9p
OTE1L2Rpc3BsYXkvaW50ZWxfZGRpX21nci5oDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfZGRpX21nci5oDQo+IEBAIC0xOSw2ICsxOSw3IEBAIGJvb2wgaW50ZWxf
ZGRpX21ncl9pc19wb29sX2RkaShzdHJ1Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSwgZW51bSBw
b3J0IGRkaSk7DQo+ICBib29sIGludGVsX2RkaV9tZ3JfcG9vbF9zdXBwb3J0c19oZG1pKHN0cnVj
dCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5KTsNCj4gIGJvb2wgaW50ZWxfZGRpX21ncl9pc19sZWdh
Y3lfcG9vbF9lbmNvZGVyKHN0cnVjdCBpbnRlbF9lbmNvZGVyICplbmNvZGVyKTsNCj4gIGJvb2wg
aW50ZWxfZGRpX21ncl9lbmNvZGVyX2hhc19sYW5lX3JldmVyc2FsKHN0cnVjdCBpbnRlbF9lbmNv
ZGVyICplbmNvZGVyKTsNCj4gK2Jvb2wgaW50ZWxfZGRpX21ncl9hdXhfYXZhaWxhYmxlKHN0cnVj
dCBpbnRlbF9lbmNvZGVyICplbmNvZGVyKTsNCj4gIGJvb2wgaW50ZWxfZGRpX21ncl9jb25uZWN0
b3JfYXZhaWxhYmxlKHN0cnVjdCBpbnRlbF9jb25uZWN0b3IgKmNvbm5lY3Rvcik7DQo+ICB1OCBp
bnRlbF9kZGlfbWdyX2RkY19waW5fZm9yX2RkaShzdHJ1Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxh
eSwgZW51bSBwb3J0IGRkaSk7DQo+ICBjb25zdCBzdHJ1Y3QgaW50ZWxfYmlvc19lbmNvZGVyX2Rh
dGEgKg0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9k
cF9hdXguYyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBfYXV4LmMNCj4g
aW5kZXggNzFiY2IyNjI0MGZmYS4uOTMwNTljMzIzMjA4NCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcF9hdXguYw0KPiArKysgYi9kcml2ZXJzL2dw
dS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwX2F1eC5jDQo+IEBAIC01LDYgKzUsNyBAQA0KPiAN
Cj4gICNpbmNsdWRlIDxkcm0vZHJtX3ByaW50Lmg+DQo+IA0KPiArI2luY2x1ZGUgImludGVsX2Rk
aV9tZ3IuaCINCj4gICNpbmNsdWRlICJpbnRlbF9kZS5oIg0KPiAgI2luY2x1ZGUgImludGVsX2Rp
c3BsYXlfamlmZmllcy5oIg0KPiAgI2luY2x1ZGUgImludGVsX2Rpc3BsYXlfdHlwZXMuaCINCj4g
QEAgLTMwOSw2ICszMTAsMTIgQEAgaW50ZWxfZHBfYXV4X3hmZXIoc3RydWN0IGludGVsX2RwICpp
bnRlbF9kcCwNCj4gIAl2ZGQgPSBpbnRlbF9wcHNfdmRkX29uX3VubG9ja2VkKGludGVsX2RwKTsN
Cj4gDQo+ICAJaW50ZWxfZGlnaXRhbF9wb3J0X2xvY2soZW5jb2Rlcik7DQo+ICsNCj4gKwlpZiAo
IWludGVsX2RkaV9tZ3JfYXV4X2F2YWlsYWJsZShlbmNvZGVyKSkgew0KPiArCQlyZXQgPSAtRU5Y
SU87DQo+ICsJCWdvdG8gb3V0X3VubG9jazsNCj4gKwl9DQo+ICsNCj4gIAkvKg0KPiAgCSAqIEFi
b3J0IHRyYW5zZmVycyBvbiBhIGRpc2Nvbm5lY3RlZCBwb3J0IGFzIHJlcXVpcmVkIGJ5DQo+ICAJ
ICogRFAgMS40YSBsaW5rIENUUyA0LjIuMS41LCBhbHNvIGF2b2lkaW5nIHRoZSBsb25nIEFVWA0K
PiBAQCAtOTMzLDEyICs5NDAsMjEgQEAgZ2V0X2VuY29kZXJfYnlfYXV4X2NoKHN0cnVjdCBpbnRl
bF9lbmNvZGVyICplbmNvZGVyLA0KPiAgZW51bSBhdXhfY2ggaW50ZWxfZHBfYXV4X2NoKHN0cnVj
dCBpbnRlbF9lbmNvZGVyICplbmNvZGVyKQ0KPiAgew0KPiAgCXN0cnVjdCBpbnRlbF9kaXNwbGF5
ICpkaXNwbGF5ID0gdG9faW50ZWxfZGlzcGxheShlbmNvZGVyKTsNCj4gKwljb25zdCBzdHJ1Y3Qg
aW50ZWxfYmlvc19lbmNvZGVyX2RhdGEgKmRldmRhdGEgPSBlbmNvZGVyLT5kZXZkYXRhOw0KPiAg
CXN0cnVjdCBpbnRlbF9lbmNvZGVyICpvdGhlcjsNCj4gIAljb25zdCBjaGFyICpzb3VyY2U7DQo+
ICAJZW51bSBhdXhfY2ggYXV4X2NoOw0KPiAgCWNoYXIgYnVmW0FVWF9DSF9OQU1FX0JVRlNJWkVd
Ow0KPiANCj4gLQlhdXhfY2ggPSBpbnRlbF9iaW9zX2RwX2F1eF9jaChlbmNvZGVyLT5kZXZkYXRh
KTsNCj4gKwkvKg0KPiArCSAqIFZCVCBwYXJhbWV0ZXJzIGNvbWUgZnJvbSB0aGUgUEhZLXNwZWNp
ZmljIGVuY29kZXItPmRldmRhdGEsIGV4Y2VwdA0KPiArCSAqIGZvciB0aGUgQVVYIGNoYW5uZWws
IHdoaWNoIGlzIHRpZWQgdG8gdGhlIGZpeGVkIERESS4gVXNlIHRoZSBWQlQNCj4gKwkgKiBlbnRy
eSBmb3IgZW5jb2Rlci0+cG9ydCB0byBzZWxlY3QgdGhlIEFVWCBjaGFubmVsLg0KPiArCSAqLw0K
PiArCWlmIChpbnRlbF9kZGlfbWdyX2lzX3Bvb2xfZGRpKGRpc3BsYXksIGVuY29kZXItPnBvcnQp
KQ0KPiArCQlkZXZkYXRhID0gaW50ZWxfYmlvc19lbmNvZGVyX2RhdGFfbG9va3VwKGRpc3BsYXks
IGVuY29kZXItPnBvcnQpOw0KPiArDQo+ICsJYXV4X2NoID0gaW50ZWxfYmlvc19kcF9hdXhfY2go
ZGV2ZGF0YSk7DQo+ICAJc291cmNlID0gIlZCVCI7DQo+IA0KPiAgCWlmIChhdXhfY2ggPT0gQVVY
X0NIX05PTkUpIHsNCj4gLS0NCj4gMi40OS4xDQoNCg==
