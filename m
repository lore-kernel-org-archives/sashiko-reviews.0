Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798526493;
	b=T7+Mq3rqzMOVOVzXSfJ8ANkelZs225oJjQOrx/Xj7eqrbwBvY/YlfZ28hPJKKEIp4qmI
	 6B2lTsyvWWuttMl8UdFr2oMPBsHH4vujBuMSN7jbgEhmlRn8kqBCKhIT5GwOsM9xMc20u
	 VjvHZJEC39YQRdCynsow5XnJdFYY9Puj0Twmwrpe6WufveV6D0AtDel4WaAh3InE0yQsN
	 PoGq5bnUOAhBzCAJlvJDONfud3SHOTQabpqZ1sNQDL2m4R1eZY//lq66/IlV+R/ssrr5o
	 3dHjWj5jkfgiAS2qJKG6haap98D51nrTzpFISJb02hZx+OV5dIPp5na03VVgHksNE7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526493;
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
	bh=lt14fpxYKD08DkxJL2GPndeEhk4iQ4A4kvR2gFukzV0=;
	b=aHOcZxzS738jlr0rBE52qxoKIbkPcaY1rYtZUxz4hUY8Lk2pYOoNwKdqQoY5vzxBWm/u
	 ahxikztQTlu4MLMQ46m5fBhDjZhpLL38VQzpJihaIM94nSKZYv/iJm6JSMj8l4yHhfhMW
	 BHGGdBdGH9kwOjjEKbn5Rib80gNF5D8EMOE/YXHcZiPPEyfSoFlmOphscNu4xJdY+qDuv
	 G1+qsP5b5dMecm26nFI8QcttiSi0gdvct2BNYCiLAIcvgid9XCKTiwhJjL59OkIzAm+Jh
	 A17JVJdmCe2cv/3GHYFp0kYkoEdx9Me1itWa707x1RxHzg+2IAM+38YvAGHXL8MLXvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FzH7JOqf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F4A606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 06:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F4A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FzH7JOqf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798526492; x=1830062492;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=lt14fpxYKD08DkxJL2GPndeEhk4iQ4A4kvR2gFukzV0=;
  b=FzH7JOqfSMf+IJedEArNXB03SiG6y0DvUDd4no6iIPEwgsid+cfGvfGY
   6GvGRkkO8opJeHnEUGFUQDw3YzI8erLU5ZIjGCyyWYgffcCCHaZhpN34w
   3ndy1XEbQI48Ap8HmswxnidfVoPvU5T9sAjPxNCii8nJvkqjL8XG5APpQ
   eVicN9ZFegW5fzAMXMdjWqa7e6WTIVb35VghNebeT76UFmVD5c6Lh84lS
   mwaqRISjwldjSMFxYkdQHhk8pa2CxntExN1tLI0Hh3iINptQU1LQdws7y
   +rjcAiCHQ6u40WovnNHlxwS+2fO0iB84IR2zaiyh55yGmHmPRT0vnMtGz
   g==;
X-CSE-ConnectionGUID: XkCGpXKBRumlK46ChxPwiw==
X-CSE-MsgGUID: b8WrlsAlQQytrRNDspuqFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7518010"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7518010"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:41:29 -0800
X-CSE-ConnectionGUID: J/oG2F52S1yg3njBLVQScw==
X-CSE-MsgGUID: OKz/b/vZTlSkyGkJpMqizw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22042978"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:41:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:41:20 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:41:20 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.45) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:41:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iV6MAHs0EQYi7O7VUyEpGO7oOghPEWAJDK7xsK3Gw12G7IpjzUAxEbt7CeUU2BrcWHq6J4kZbVvwxZDCfNMdMWvPsXd1mxbB7Ag6rI/RSCPvRW21RCVsoJqWQ7muibTuv71vZZ+RpVILX+osn/sRwBdM0irIW3X3wV6QkqyFc+KsgZQfZjX39S92FIjwjZhs3GLru1UKOFuMS6rcblQ1fHBjlZLW9kN+ildIAS+p2NpuWgMj84aRKhA2iT/rHqV2Tqu1joLK7uHVmnTtGrylQwp/JFM0v+t697ZqYbYfh9wH7PNE+RHEwrwuqw2jsKFbeK0otEdDNW4cQ/+I4gFZTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lt14fpxYKD08DkxJL2GPndeEhk4iQ4A4kvR2gFukzV0=;
 b=E7WVJTJFOvMk+fFB5PZihUuyiAaPz+jt8/aAQGyrCoMuwmHjrO/KZiwTWjoCfYKjQAuuDm5uZLXYkO8jMVbqE8PhftdusVNK4szS0h033nUwiTEp56VPAzlNMSdElNDRX8jGHnAIXEjoPG2ykJivdAQEQVMDHDf5U19fu4EOUWx5wWXkuVE4Xmxz7/I4+hklz13aBhsuld3XuLKlO1zK0sXQVnD5TNk0Hy26yevHLxdxqJ3mgLdaZ8FI0M932Ve/WSmlji4QypbiKoXojoDxwVSJ5kjXX49xc+fgzsBcFz6up3kfC3/SQcfst7fy25ZhKdZ0f4/COi43UWgnLYywDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by CH3PR11MB8707.namprd11.prod.outlook.com (2603:10b6:610:1bf::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:41:11 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 06:41:10 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 01/19] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
Thread-Topic: [PATCH v8 01/19] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
Thread-Index: AQHdk4V71Is3C+gnRU2859AeIudZj7dr5u6AgAexAsA=
Date: Tue, 29 Dec 2026 06:41:10 +0000
Message-ID: <SJ0PR11MB503967769207D9D98AD9587CBA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-1-c193173c6215@intel.com>
 <sashiko-outbox-287109@kernel.org>
In-Reply-To: <sashiko-outbox-287109@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|CH3PR11MB8707:EE_
x-ms-office365-filtering-correlation-id: 82e188b5-07a4-452f-adbc-08df6576b978
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006|3023799007;
x-microsoft-antispam-message-info: fda0p1AIwFjF0Qx6cyRJD3+xGN9oSUnLOt2KPb0xuSZ4iWwTAjdYj6RSqERXA21e/SxHT617gnvgQObg0Ta4b0TnanhCIk25xLQOcDoOTyXFESdhmiGBQWslK+C5YjSNK11N7QLtRzApoxlFTWoBTR91S4jMFofDTQ/ZYeW3Bn0Dd4zGb3uLYrPOKWfE2Gwiw5X9EhFAEXzlOoRjQH86KcGJanOAK5T+sGairzsm9VXwr0zks+k0OwcjtXtuHsviY7bjU7pzW0BTvAdhG1f6Bm8GiLQaBpFNAykmx9zt/a9B5aE/jBMmosXKVOuPpjV8J5vCJvkzhdfrzJbLbWSqnG/0swPYDFrUSI/S39PUfLeO73rhCBJvtwpOj0B23pLmWmi6nXbuK7V0UknkUEagDkXPzW3GtwnIJM3FV8oR63zQNRDAMxl7moaxQl2D+2za8M8iQYXvw5+u9fcj9Zu3L6i1TWFnXiGDozvHlqvQgDpg/RctdSR1I/pHZ5LO6DczZwUuDHOHAB6WqMJ1x6l/XK31qVzi+Fu2/+R9vnwuNvQGzP7zHmUxl3r4Sc2ZmdRr64kPe0tc9SpnVMYk+G9BuA0ycZKjXRmd0xja9PnUaOxpzWiq6VHTgjaJRmV0SyEJDzDvhkTxfbUUTJ3tl6uWJYvRrbhVCR8ltnSoJapUYx4mSMb5IesMM1wwgW4kRXodSwDOLIcSS1fCbnpwlZdKxNvh00pKo4n8HzB3y48/1aE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5039.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SUxMTE5Rd0RLbkp2ODczS0JZdVZnLzh1OGtabVZtWnU3MWo5ZGh3a205cDdX?=
 =?utf-8?B?Vk5wSEJlRzF5WjhaY3dZb3JJTnVBd1JDdjhyMXBQbzV0K3gxZCt4Rm53eXdG?=
 =?utf-8?B?dWpLZ0VrOWVBQllSSDdoaG51Z05TTDh6aWZDTW92RXJNbWdpSHNLSU4zS2l6?=
 =?utf-8?B?TEI4Vm1rL3BpK1NlYW9JUDdsZ0U2Y1R6a2xKRGxCQ0QyZmY0dzFPTk9KZGg3?=
 =?utf-8?B?T2dkVkZHQWdnRDNiZVIxYkF0ZXpMRmxWdWFVeGhLNzFVZlNGdmhDZU5LZmlt?=
 =?utf-8?B?SmgxZVFsRXVBbm80RDdud2RidkFmd2xQVUE1Z2FDRHBXNWVJcVZUbjFzWUlI?=
 =?utf-8?B?NFJzb1RiS3ROOHIyaVY4UTZOb0JHNllIVnN4NUllbVFmYkxFUzRJaWFObUgz?=
 =?utf-8?B?b000TXJ1R3NxUWRJQk9CWFVyM0JrbGJPaHJsK294dHFrR2cyRS9sdEVMWEd3?=
 =?utf-8?B?am9tQ0xTcnBQckMxSzBtWmFweENta1RDd1dpQ0pmZTd1b2lNNXJUTFIxNzJH?=
 =?utf-8?B?VW81MWxIRzVpWmtOaWRBSkVnOURROEFmUEZFajdSOE1sUVl1eHIvYm9BU09B?=
 =?utf-8?B?OXpBaFQ4N2FhOStocHlJclRPb3NTV1ZlYk1HRXYvY3NYWkxuakJUMUhUNER5?=
 =?utf-8?B?SER6L1VrU0tYM2JKakorVTk4NGJWWXRSV2pkWTNpK1Zndk9teGV6WTdHKzRl?=
 =?utf-8?B?Nm43bkVVMHhZOER5bmloTGJrTjhzTUljSEhSYnJFWGdkbDFidjBCenEzSmc3?=
 =?utf-8?B?Q3ppQmRLM0k4SmVmTjFMSFR6TVY3SkZ1TGxwWkhjWXRNbms4NzRmdkF0RXlP?=
 =?utf-8?B?Q1RLbiswWksvWVRrYTVMQVJxTmxoYVdUakZmMGQ0RHNNQXIxd1YzY3NuMnIv?=
 =?utf-8?B?U0Z1dldUK1Y1dDVDUDA2RHlyREQrVkx2NkwzbGxidVMyajczdHQvMSsvMU9p?=
 =?utf-8?B?UmMxcWNjU1o5QzdGWDM0WHdZMTBkSGFteHB1T2hlOGp4eFJaYlhCYloyU3pU?=
 =?utf-8?B?K3hpVnUvMHR2bzVDR25zc0k4Z1JUekJsQ0hVRGVYVzhjNWRQRURDb3NqeU9J?=
 =?utf-8?B?VG0yN252V0dFTEE0b2F5QnlxUEowWlFIeVNHdFV0YXlHb2JqQkJQYlBjYW9F?=
 =?utf-8?B?MzdSQmtkK05ENDJhYkY2L3ZkWHJxNnBFVS9pdHJpOVRyQ2J4RHFCYjJ3NVJh?=
 =?utf-8?B?WDJXNngySENkN1l2Z2QxVUZCL3BkWUtyY3hDNDljZ2oxbUcrSnJqTzdyRVNT?=
 =?utf-8?B?Y1U3cFA0eHR4bXpRdno1MlV3ZkZHOFppdHlGMkY1U0FCRWc4NjlFZWdhVnVU?=
 =?utf-8?B?VjljZnVyOU81Y0pXb1ZkZkFrV1B5bzlpTzh6eW5pZ0VEMzFzeFM0RkllNFFL?=
 =?utf-8?B?VUhnVVNCVXhnUWpPbUh1aDZlTmJydUZwTGI1cTdPV3p1V2U2QndpbUlFZmcv?=
 =?utf-8?B?RklVb3VUelkrOTBqaVIvNXhXb2ZBY0hmNU5sL3RlWGZaQi82YkhZYXZOOFdU?=
 =?utf-8?B?ZXlDRTF6T1MrYWg0QnBEL3JwV1NxRmVhY3cyMTB1NkxHM210ckx1akVkM1NC?=
 =?utf-8?B?ZkhTVFJNOVZPUWlwaCtQTjFNSDAvR2lXVFhHMHB1cXIwSmxOUEFWQk5Jdjcr?=
 =?utf-8?B?RGhoVVJEekFwZEFKdVpNZm5Gb3REYkxCTTg3RnFBZG84NjZUZ0NVd0NtaFRD?=
 =?utf-8?B?NFQ5R2hKWiswdEdUNmJaVTROdVhmWTlTOGVQZDZxR01wRzN3WURXbGk0RU9u?=
 =?utf-8?B?b0QzUmx5UDRyMXowRUVJeEtvS2tiSDA3VENtUjIxM1ZkVnhlejBEVWFUTDdz?=
 =?utf-8?B?WkJQV3lKaGc5emlpdXk5SGVkUy9HVHRyREFZUjNGb1orMDNNOVNONmdrZ0xK?=
 =?utf-8?B?MkVadFY4UkIwRG5vcWZOV01Xb0hzLzVhM2JsTGJWeFhGWnY2aDd0Nlk5K0l1?=
 =?utf-8?B?OTQrbWh0aHdQMklJeG5KNUtoN2taTnZ5UFJxVjd5eWlGeW9KZXFSblNvQnhD?=
 =?utf-8?B?STZWRVdaandoTTcyUUhRbTN5RFM3Q3lma09YNk1KOGVoRG9BL0w1bTNXa1Rk?=
 =?utf-8?B?TXpBcGJZd1pFMEJJeVhMQm1sNktaZTUveUViWWFqRG9nSTBYemhvMCtLOTFz?=
 =?utf-8?B?SU1oNTZqTGR5ektVZ2VoYnZoWXRQNVlDYmtWWlh3NDJhWjhNNlFyT0w0dXdY?=
 =?utf-8?B?eXdlZWx0RXR0SHlDbE5GNXNwTmVkRmJGUUp5ejFZdmNjeTJQWlRNSlRTcGw3?=
 =?utf-8?B?WnEzV3pjUGQ1UjMxNCtxcm9HcTZSZWx0dlI4dWM1NjRGMXdTekhUZUNnRVZO?=
 =?utf-8?B?L3ltUityRFd6YXNjVTJmOUdnUUM1VXdXRitvYmZOc20xNnNIVTBlUT09?=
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
X-Exchange-RoutingPolicyChecked: HYwFjTSYeiHiLg+4FOOGZFUJRhzWYg4VQupnXq1E+RgEFj6T8Zcm5GGba7mu5CftjpKqlEHyC9/CBfUoT4GIohc9yWfafXbIOp65ZZHitwgHkWiexDINDH6ttjWWal0Kr1MfBQso/1SzRnPZddGWEJL1xAm+NaHt7jt3H8PUTMxlB3zfbbp5benB4qzPrNvrECio4Gc4fvzcfNe/QfGHdisrH8fL8aWKvifOjPzwb0p/CrJV1OzBac7TA0DdeiI8RqV7iRjN1Q3EO45v84xBWFMOCZs1fZlKHKvPV1mUqEE02u2RRBhlZTI4b+tK8yhLApM+mgxXOjdnY33k8Q4CUg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82e188b5-07a4-452f-adbc-08df6576b978
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 06:41:10.0953
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: arAE4hNnBxxOwRDRFsR3OkiCCb96UleEx/2a7QezuSQ/A0zU+6NeSBibJBTzWrlixV9lKO/QTwkcVOcZhw0xSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8707
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIg
MjQsIDIwMjYgMjo0MyBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMDEvMTldIGRybS9pOTE1L2RwOiBGYWN0b3Igb3V0IHRoZSBE
U0Mgc2xpY2UgY291bnQgYW5kDQo+IGxpbmsgYnBwIGxvb2t1cA0KPiANCj4gVGhhbmsgeW91IGZv
ciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwg
aXNzdWUgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0xvd10gZHJtL2k5MTUvZHA6IGRlYWQgcGFyYW1l
dGVyIGFuZCByZXR1cm4gcGF0aCBpbg0KPiAgIGludGVsX2RwX2NvbXB1dGVfbWluX2hibGFuaygp
DQo+IC0tDQo+IA0KPiBjb21taXQgYmIzZjgyYmQ2NmUwOTcxNTRmYzJkY2MxNDgzNTViZTk1NGIx
YTk3Ng0KPiBBdXRob3I6IEFydW4gUiBNdXJ0aHkgPGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0K
PiANCj4gZHJtL2k5MTUvZHA6IEZhY3RvciBvdXQgdGhlIERTQyBzbGljZSBjb3VudCBhbmQgbGlu
ayBicHAgbG9va3VwDQo+IA0KPiBUaGlzIGNvbW1pdCBmYWN0b3JzIHRoZSBEU0Mgc2xpY2UgY291
bnQgYW5kIGxpbmsgYnBwIGNhbGN1bGF0aW9uIG91dCBvZg0KPiBpbnRlbF9kcF9jb21wdXRlX21p
bl9oYmxhbmsoKSBpbnRvDQo+IGludGVsX2RwX2NvbXB1dGVfZHNjX3NsaWNlc19hbmRfbGlua19i
cHAoKSwNCj4gcmVhZGluZyB0aGUgc2xpY2UgY291bnQgZnJvbSBjcnRjX3N0YXRlLT5kc2Muc2xp
Y2VfY29uZmlnIGluc3RlYWQgb2YgcmVjb21wdXRpbmcNCj4gaXQuDQo+IA0KPiA+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBiL2RyaXZl
cnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+IGluZGV4IGJjN2Q4NmQ4M2Nj
OTEuLjM4NTczMjY1M2FlMDMgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUv
ZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxh
eS9pbnRlbF9kcC5jDQo+ID4gQEAgLTM2ODQsMTMgKzM2ODQsMjUgQEAgaW50ZWxfZHBfcXVldWVf
bW9kZXNldF9yZXRyeV9mb3JfbGluayhzdHJ1Y3QNCj4gaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0
ZSwNCj4gPiAgCX0NCj4gPiAgfQ0KPiA+DQo+ID4gK3N0YXRpYyB2b2lkIGludGVsX2RwX2NvbXB1
dGVfZHNjX3NsaWNlc19hbmRfbGlua19icHAoY29uc3Qgc3RydWN0DQo+IGludGVsX2NydGNfc3Rh
dGUgKmNydGNfc3RhdGUsDQo+ID4gKwkJCQkJCSAgICAgaW50ICpkc2Nfc2xpY2VzLCBpbnQNCj4g
KmxpbmtfYnBwX3gxNikgew0KPiA+ICsJaWYgKGNydGNfc3RhdGUtPmRzYy5jb21wcmVzc2lvbl9l
bmFibGUpIHsNCj4gPiArCQkqZHNjX3NsaWNlcyA9IGludGVsX2RzY19saW5lX3NsaWNlX2NvdW50
KCZjcnRjX3N0YXRlLQ0KPiA+ZHNjLnNsaWNlX2NvbmZpZyk7DQo+ID4gKwkJKmxpbmtfYnBwX3gx
NiA9IGNydGNfc3RhdGUtPmRzYy5jb21wcmVzc2VkX2JwcF94MTY7DQo+ID4gKwl9IGVsc2Ugew0K
PiA+ICsJCSpkc2Nfc2xpY2VzID0gMDsNCj4gPiArCQkqbGlua19icHBfeDE2ID0NCj4gaW50ZWxf
ZHBfb3V0cHV0X2Zvcm1hdF9saW5rX2JwcF94MTYoY3J0Y19zdGF0ZS0+b3V0cHV0X2Zvcm1hdCwN
Cj4gPiArCQkJCQkJCQkgICAgY3J0Y19zdGF0ZS0NCj4gPnBpcGVfYnBwKTsNCj4gPiArCX0NCj4g
PiArfQ0KPiA+ICsNCj4gPiAgaW50IGludGVsX2RwX2NvbXB1dGVfbWluX2hibGFuayhzdHJ1Y3Qg
aW50ZWxfY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSwNCj4gPiAgCQkJCWNvbnN0IHN0cnVjdCBkcm1f
Y29ubmVjdG9yX3N0YXRlICpjb25uX3N0YXRlKQ0KPiB7DQo+ID4gIAlzdHJ1Y3QgaW50ZWxfZGlz
cGxheSAqZGlzcGxheSA9IHRvX2ludGVsX2Rpc3BsYXkoY3J0Y19zdGF0ZSk7DQo+ID4gIAljb25z
dCBzdHJ1Y3QgZHJtX2Rpc3BsYXlfbW9kZSAqYWRqdXN0ZWRfbW9kZSA9DQo+ID4gIAkJCQkJJmNy
dGNfc3RhdGUtPmh3LmFkanVzdGVkX21vZGU7DQo+ID4gLQlzdHJ1Y3QgaW50ZWxfY29ubmVjdG9y
ICpjb25uZWN0b3IgPSB0b19pbnRlbF9jb25uZWN0b3IoY29ubl9zdGF0ZS0NCj4gPmNvbm5lY3Rv
cik7DQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC0zNzEyLDIyICszNzIzLDcgQEAgaW50IGlu
dGVsX2RwX2NvbXB1dGVfbWluX2hibGFuayhzdHJ1Y3QNCj4gaW50ZWxfY3J0Y19zdGF0ZSAqY3J0
Y19zdGF0ZSwNCj4gPiAgCWlmICghaXNfbXN0ICYmICFpbnRlbF9kcF9pc191aGJyKGNydGNfc3Rh
dGUpKQ0KPiA+ICAJCXJldHVybiAwOw0KPiA+DQo+ID4gLQlpZiAoY3J0Y19zdGF0ZS0+ZHNjLmNv
bXByZXNzaW9uX2VuYWJsZSkgew0KPiA+IC0JCWRzY19zbGljZXMgPSBpbnRlbF9kcF9kc2NfZ2V0
X3NsaWNlX2NvdW50KGNvbm5lY3RvciwNCj4gPiAtCQkJCQkJCSAgYWRqdXN0ZWRfbW9kZS0NCj4g
PmNydGNfY2xvY2ssDQo+ID4gLQkJCQkJCQkgIGFkanVzdGVkX21vZGUtDQo+ID5jcnRjX2hkaXNw
bGF5LA0KPiA+IC0JCQkJCQkJICBudW1fam9pbmVkX3BpcGVzKTsNCj4gPiAtCQlpZiAoIWRzY19z
bGljZXMpIHsNCj4gPiAtCQkJZHJtX2RiZyhkaXNwbGF5LT5kcm0sICJmYWlsZWQgdG8gY2FsY3Vs
YXRlIGRzYyBzbGljZQ0KPiBjb3VudFxuIik7DQo+ID4gLQkJCXJldHVybiAtRUlOVkFMOw0KPiA+
IC0JCX0NCj4gPiAtCX0NCj4gPiAtDQo+ID4gLQlpZiAoY3J0Y19zdGF0ZS0+ZHNjLmNvbXByZXNz
aW9uX2VuYWJsZSkNCj4gPiAtCQlsaW5rX2JwcF94MTYgPSBjcnRjX3N0YXRlLT5kc2MuY29tcHJl
c3NlZF9icHBfeDE2Ow0KPiA+IC0JZWxzZQ0KPiA+IC0JCWxpbmtfYnBwX3gxNiA9DQo+IGludGVs
X2RwX291dHB1dF9mb3JtYXRfbGlua19icHBfeDE2KGNydGNfc3RhdGUtPm91dHB1dF9mb3JtYXQs
DQo+ID4gLQkJCQkJCQkJICAgY3J0Y19zdGF0ZS0NCj4gPnBpcGVfYnBwKTsNCj4gPiArCWludGVs
X2RwX2NvbXB1dGVfZHNjX3NsaWNlc19hbmRfbGlua19icHAoY3J0Y19zdGF0ZSwgJmRzY19zbGlj
ZXMsDQo+ID4gKyZsaW5rX2JwcF94MTYpOw0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IENhbiBp
bnRlbF9kcF9jb21wdXRlX21pbl9oYmxhbmsoKSBub3cgZHJvcCBpdHMgdW51c2VkIGNvbm5fc3Rh
dGUNCj4gcGFyYW1ldGVyIGFuZCByZXR1cm4gdm9pZD8NCj4gDQpEb25lIQ0KDQpUaGFua3MgYW5k
IFJlZ2FyZHMsDQpBcnVuIFIgTXVydGh5DQotLS0tLS0tLS0tLS0tLS0tLS0tLQ0K
