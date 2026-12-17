Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797536254;
	b=qubezGwUKb9Rn/zf5Xl/GkWgwojWejz+C2e2p6pHbeiFUo6dN0kWMcobwtUNWp7geUw4
	 O4UukidLcHYH1bLuqDwGz3rx1+TUOOu7KfbPDpimCV8IbCQJMxh/pABSmv3PE4Y7gx3Yj
	 ZGHxsNGjIRpMp2iNXv8m+5g/ZsMeeC7YXRWP2eD/mAIBaN9Ou6eIN7x7o12JeutS5IsKV
	 G6ayzIbxzjZkRRLb5BIKEgLV4y1qcVeL2+wFptY/hjy0f4jENDNXZ2HeOPG1vFwt9u79z
	 a4H9tUp428iIiu3is7pL2oUM9vM7sVRLDSTmA02yL1jAQEfmO6odHPHWqgEuSWgooiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536254;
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
	bh=gPWu7+4JV1mwLd/6/zdZhvTUfBfaieBtJNbJsKUn+sM=;
	b=k6Ws5uHPhcjAQejXhbqTQiYERoHJy17wfQ5qasss1+DvMGGKKZfbf1tx7lKOf2kZJaS4
	 LDNjmuYxqpOY80BmZ06x5OF1CrqRVN/4zoluXq63i4gG1B+Qn2HRjN8qxdiBtgCIe7ol4
	 3abIVcDXgKIzuyLsNhI3ET4nPE8/niiMcZGUSEtOXwb7CCFscOJroUgSK11kBzvodG6OL
	 tP+WQzlUjA6ATWbNTcplNjdtNyXrnoF/cobRP0CQvalImn13QJiJt0nSbfIRKaA6rQX1p
	 x4Z2ivSCuAWeJQt7xYul0OHf6eMLPF9zOiNqZESzOaym6/lYyVqLJ04dGiBA0Mu/tOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUWAX7EN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B69D606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 19:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B69D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUWAX7EN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797536254; x=1829072254;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=gPWu7+4JV1mwLd/6/zdZhvTUfBfaieBtJNbJsKUn+sM=;
  b=jUWAX7EN90deTGx+q60/u5sIBrpcvRZoIY63MhnjkipHro16+3CQJuPq
   HXELpDkUmNoAkfmZZDt+LKIDZx7cO58weOukfY5agLAHvxy0CdjURT4OU
   cHgWYzvh1TZuJ56eWKOgrYHbLRMFR3MsNiUiR9IkxopC0CRuMhXt+8q3T
   ORK2ScI1ZrXrCUPaHu+tAlILgz4M/apHY3frkzUTLsk1OYkdmhGrwiOdU
   80+U/gBWTUjvFTUoMnIKeJ8mKwk5pgQUU3SealnI9EJKQBxr3KPm7bwP6
   0xA86q9eGuTAiWQaKAemJxTiZP0r2SjGR4juE1D2QAVA2Fufk7BA4/5a6
   Q==;
X-CSE-ConnectionGUID: CUAnWMRsQaS36jHzeN4iLQ==
X-CSE-MsgGUID: FTX4nK/WSg2x+PJhppKaDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6671726"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6671726"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:37:33 -0800
X-CSE-ConnectionGUID: xJoPlIKRSk6blxREudlnSQ==
X-CSE-MsgGUID: 1WSaHXlCQRCLDsNzO6rr5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18048336"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:37:33 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 11:37:32 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 11:37:32 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.31) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 11:37:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dBsR4TehyIWhAO6MobMbecrcdJrsAgw+zgbQqEefS30TCc8cHt6Kd1GmjJRjNn+WsKSXw9qEXgErsioey5nzsIfVP9fhlNfnnry/f7NSVzXefZvCdL9HDnIaUAxr56ny4Las3XYuP6G6XPbaJ8wq6Twm+OJo4j9kApLm0KNgTwcuPF8I42Pj1mmGfxKlPcDEGvTVkyzZrGtr+Uk9Y33C1BTJ2rli2Bf4fDROlbTrMSIf4IHhEr5fnIZ/3luz11yfT2S/yjy/VCzJwOzf+6WHx4bBZGDZYrEJ1R673bKZ69Ldfn1a0p36k6WZdE2VQeIrQpcDnXtMoX6B8jEXKhzGsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gPWu7+4JV1mwLd/6/zdZhvTUfBfaieBtJNbJsKUn+sM=;
 b=br9tYQeMKJb2uT+S09R/LQKU/A2GBDDSMgt59bGajkbqHaJv6mNbCBLP+ikTWOvDdDRZ8WLTS9bW/x6x4vUO3MyDaKnq8mmoiOGw3dAzGC/SZGS+JM6ddfBV1QJPPDM5SBdBFtS+jPHaYKzXm98MjeK3jxOfpfatFSAuCLuZzVcqCpzvUssRo1Wxhfj3LjbJfmF11zKrWwxwlLGxkWTTjYBq30Q2jn61pCjkTlgOFzEB3Ohrca5EKNqVxP7GbnoP7GFk2YjvGbp3Tyo4+TJWCbiJxal8Il8DT2nd6Ju18yVuI0qYVSXNYYC0v/1keSj7+eUVrvDvfcZ9xpYAPQ5WTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DS0PR11MB7311.namprd11.prod.outlook.com
 (2603:10b6:8:11e::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:37:11 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:37:11 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 3/7] drm/xe/guc: Add configfs support for guc_log_level
Thread-Topic: [PATCH 3/7] drm/xe/guc: Add configfs support for guc_log_level
Thread-Index: AQHdjb0fMvwip/1Al0unEWFetXqgt7dgYSgAgAE/YQA=
Date: Thu, 17 Dec 2026 19:37:11 +0000
Message-ID: <c98a2d91ea95d4f49f19a151aa1f58502b6f23cf.camel@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
	 <20261217002505.916684-12-stuart.summers@intel.com>
	 <sashiko-outbox-274263@kernel.org>
In-Reply-To: <sashiko-outbox-274263@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DS0PR11MB7311:EE_
x-ms-office365-filtering-correlation-id: d8836d46-033d-4fd2-3b5c-08df5c752524
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|38070700021|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|10067099003|261028144727099003|261026121527099003|6133799003|11063799006|56012099006|4143699003|261009223027099003;
x-microsoft-antispam-message-info: iN8jZ/JDaCSqyWYTWAdrICOUpxaNvDMRnm+a17EBph5579+2/D9t9hBq9tz1t8RRy8C0phnfghw+wAAWeuCpDg6uMapG6Ur8AyVGgFT6QLj+066yrAcGO7xntUMplfK+FAmjG85NuzxHWR0x7PZklO7+/NY7b51UjtUDqnqmK7puggsOd3Be6RtPWIL860HEGBgqiaMbpBj88uID4I3sCxNVLaCgXSU/ZHRgxoPx1un7A3Hp/R7Hm8lkudifkpHPM2U6V0Zc8FE8M8rfv/NcqLZU7wrR9RKUqOnJcJYf0nwZGRJfUvVZp9F1X9QetuAKJhTpMsYwrBHBpifNsyD3qdLmCrJ/fkjuM0cB0mWPaqmgVCC0ggZlyyS6ocVqbdLv5kd9d6gx0X03/AhShUwnQIJTUEXO7vQMgaOS4T063JtE99b/L2xle1gVoUgZh55Yss0qCGq389Ly+CNHwRy2ffcm09b8qIOtn0Q7qhSW32jRtvpAq34RAQWQeoAAKEgFPmh9Y/hsHONalkvGbJinfHW+kRKw4wx++LfB+arjdIam8XPB+jFXZMdDaxwrrOMXIe4atE3zklRXUBIbfzr+ze9anC9e5QeZPPbB0CA2p9+JaqHtQJh47FqaEAVYSY4ki4zLHGiQnI5jGeA1gI67UqAdn/dVgG4qWHkNctr61Tktq/0vqgzsKm68eByVV7CftByBpjsybaqeNZRx/p6nVluD+xL5dkdKePZbKr2NEzQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(38070700021)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003)(261028144727099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?R0J6cjI1bGNUU2hUbURaVHZ4eEllem54WTArM01YRXBvdWgvRnczYit4bVp6?=
 =?utf-8?B?UFdZNlNFMXgvWjB6eUN2bERja3JVaWxiT1hUYldVK2NMMk0yZ2ZjMUU4WWh4?=
 =?utf-8?B?cVBLZ0ZHYjNVUVJVQnA2S0dsRmlSN2pMVHkzdWYrbG5lTUUyV282YTJ1UnB0?=
 =?utf-8?B?WVBGK01Ic3h2OXFLOHBNSXpSZEZXWjA5WnV2TVBiUVErVXhGb2xIS2FHczF0?=
 =?utf-8?B?bzhTclcrRGI0WHF6QW5GVSt5bE5Da0YvN2RqaWw2ZzQ4VU81TzBCY3ZBTmdY?=
 =?utf-8?B?OVcvMjdYUXdydE5TVUFuMXdNWEMwYWxpWEZHbkZoYjhKclVOaTJVNUJBZEJL?=
 =?utf-8?B?U1B6Y254Ukc3U3paKzY5L0YvaldEcjB0dnBuRjlUQ0tJOGs2aEhEb0diY1px?=
 =?utf-8?B?Uzl5TVRJZDF0T1RWM0treG5walc0ZjE2SnF2dlRBYmNXMEx4SDVpdTJKNkxI?=
 =?utf-8?B?ZE9aMUN3THlvNG1RT1h3QTEwb3VyWkNjUVd6di9mSEVHNjdCTGZhVDg3dWdz?=
 =?utf-8?B?K1lraTdFTncwaGM3R25La0FnRXAwdk9JbFRGU0VhTmZFWGRrc0R6SWdsOXMz?=
 =?utf-8?B?Z0l2cnlRVW1DSDlxL3Byc0luaGt2dVhZZjRLbUdmaTg0alJGaW9ac3p4S0xX?=
 =?utf-8?B?OGc1NUlSV05MWWhvOUN0R0RiRHVtVXVna3JTS1UzSGZUZWZuZVc5ait2TzJK?=
 =?utf-8?B?d1ByZkxib2RzN3loZHFQanlSNHFBYjI2Qk9jakcyblF6WnRQdTdnSHlvcjM4?=
 =?utf-8?B?NC96OXB3RFVxSUNzUFFTczdHdi9EbkJ3SG1FSHpTTzJsZE84UzVUczQydUVO?=
 =?utf-8?B?dDhKLzUvMkt0dzBPczJzQ1hJRHhoOWJRZDdaWXJnUzJsM0RXaTlhWTdnNVh4?=
 =?utf-8?B?U3I1NG9vUmZveFpLd2ZYNW5xYlorMTB1TzcwejBxZDlzZVA5MmpyYzV2Um5N?=
 =?utf-8?B?K1F4d1F6VUtPbFhZVU1ZckZJS0J5YXRMZ0RCMTZqYnJLeEx2cW92QkZPZXNy?=
 =?utf-8?B?Wll6VkFwVStIY0FMTWhqUStpTC96RDVBNHkzT1VBeDFjUnF5WGNxV0w0YkZ1?=
 =?utf-8?B?V1VORjRNQU1MVFIwMzVScm1FTVhkZ21paDc0UGV0N2llL0RJY253VHB4bVlM?=
 =?utf-8?B?L0ZaVTZCTlQvWGZ5eU9yOGNpbS9YOTA4REVEVnRMMEJBZW5FeWxzZy95RmQ5?=
 =?utf-8?B?Rnprb21qTC92cDhpcTJsM0p0eGhkWDFscm1yZzEwWVU5LzVWZHIvV3c3U1hZ?=
 =?utf-8?B?TmZBSk5odkpNT1RVVExXQ0lXY3c0WmJ4dmZDWHg5emxqUGlzSWRKN2twVmp6?=
 =?utf-8?B?Mm9nMWJHU3dWZlZQdkNTdS9Mc2tpVXJjSllxd1RXOFRJUGpDUUJmb20ycDc1?=
 =?utf-8?B?NmZqM0RyU0xZL2tiNEI5UWd6bURqcW5ZU2hxaUw4ODVnQ3ZjNjRiOHVub09V?=
 =?utf-8?B?bklqdGZ3bGczYkxscHVva3lta2hlTEhaUWpvNGt3M2pZRzNqMDdhck5hYzcy?=
 =?utf-8?B?eHIxS1dNc2tFS2ZaMXFoK2VKT2t5cXZhdFFQZEVwN0dSdlFsRlM4WTFqY0tS?=
 =?utf-8?B?Ym1vTjNPbXR1ZTRnbGNZaGFaK3pGQUJKRXRnMlAydEMzakZEV1c3WVcranRr?=
 =?utf-8?B?dDNtRHNZWlpiaUhoVlZ6a01KVXF3WVljVm84N1MvUmxweTZSV0FGcjlEOW9N?=
 =?utf-8?B?MWsyNzFHTU1odjNIRkxJRDZTckJWRHZpRU5jR1pnZU10MlJObkpqVGxpcEt3?=
 =?utf-8?B?bWx2cng4ai9ibUFoWGhCNDZRNjEyYW50VUh2TlZPa1NpdEgvblBzUWM4amVz?=
 =?utf-8?B?VFJTaThMSTcrYW9KKzFFWmFqZU13cEFoS2ZFcnFBQkV5TzlYTW1XWDFubXJH?=
 =?utf-8?B?SWRndlZ5V3hjUzJlRkxqSkVrVFpMc0JoQWdVOC9HVzd6ZVM2dUtXUUprYTlv?=
 =?utf-8?B?RkhjdlVkMExnQkFldGgrTTU3TjlZV3RpWWcwMkdKNWtDWHhtTHVOMVJxeThT?=
 =?utf-8?B?bmxUaG0yRkh0bUZRSTNLbVNwUTIySTd6TzlBRWNtZE9WMzF6OGpjajREbks0?=
 =?utf-8?B?OGFIbmhQL2pLKzl0VERnNU5oTTkrc3l1Q0pJVkNxQ3kyS2NTWjIva2JYbitG?=
 =?utf-8?B?ZXBkK3Y2SGhRS21odjFYOHlMeFNlNjN2bC9LbVRPdVZyWU9BZ09SRXV0YXVl?=
 =?utf-8?B?Y2pJSTA0QzJWZzFEclpJbVVmYXBKb0xMQVhtM1duY3BsZTJjL01RYmdMSzk0?=
 =?utf-8?B?enVHS2djQXpYVXM3cytHSGpLWkZ4SXhIYTN6M1ZPckZEeVdlSlBkcGR2VXph?=
 =?utf-8?B?THluT1NXMzhUMml4b1pveEV2bXY4U2QxMHBTR2Jld3FvRFRzZUxpU1d5Z2tC?=
 =?utf-8?Q?DE90o1r1Rr0LEEZc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E4F271F3B0B3574AA67F14FAE2958C21@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: RWYl+DTDRpuQJsq8j4jFclpIbilwTwAgPKjFR0wH/v4aqB9vDIgRQ8wzWBaNBoZVm0FlvfN5caFduwRG9OM8j3QsiqueEr4y74NKeQWIRj0+8+MUbDYF4HKXYboRcCEG1DXGt7JrX+CqvKExWCdEzpP9n3/bc+03Tt28c58z+oSFh5TXNTRLEClFsgEu6RiC9gl/kHb5InJKNAQjCepbTFAOLT0CEc3MmZ8Mou0GAv9lp59i/XPBm/ZMU9wW6hUlX+6AI6u/n72vr+l19ZVMDUGsBVERYXMTJrqjHtBP9HGJ4Dp/mT8xxqbwJQhdUDz1zUgJsIGT1rd5LeSV8uCqIQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8836d46-033d-4fd2-3b5c-08df5c752524
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 19:37:11.3437
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tvzFzhs7tEVedGwDFww4C8PaXAb2JVwRykfFRS5KNBXYPgC4ytOikSU6gTfKMPcdqET/eqmRQm+rcUp5HQvjORNTWWj69oVzvXl+0VR+hjo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7311
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDAwOjM0ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAyIHBvdGVudGlhbA0KPiBpc3N1ZXMgdG8gY29uc2lkZXI6DQo+IC0gW0xvd10g
ZHJtL3hlOiBtaXNzaW5nIGxvd2VyLWJvdW5kIGNoZWNrIGluIGd1Y19sb2dfbGV2ZWxfc3RvcmUo
KQ0KDQpJJ2xsIGFkZCB0aGlzLiBJIGRvbid0IHRoaW5rIHRoaXMgaXMgc3RyaWN0bHkgbmVjZXNz
YXJ5IGhlcmUsIGJ1dA0KYmV0dGVyIHRvIGdldCB0aGlzIGNsb3NlZC4NCg0KPiAtIFtMb3ddIGRy
bS94ZTogdW5sb2NrZWQgcmVhZCBkYXRhIHJhY2UgaW4gZ3VjX2xvZ19sZXZlbF9zaG93KCkNCg0K
DQpJJ2xsIGFkZCB0aGUgYXBwcm9wcmlhdGUgbG9jayBoZXJlLg0KDQpUaGFua3MsDQpTdHVhcnQN
Cg0KPiAtLQ0KPiANCj4gY29tbWl0IDZlMWEyYTBlMTczZGIzOGVlMzFlMDE3MGVjYjUzOTAyMDRl
NTgwOTMNCj4gQXV0aG9yOiBTdHVhcnQgU3VtbWVycyA8c3R1YXJ0LnN1bW1lcnNAaW50ZWwuY29t
Pg0KPiANCj4gZHJtL3hlL2d1YzogQWRkIGNvbmZpZ2ZzIHN1cHBvcnQgZm9yIGd1Y19sb2dfbGV2
ZWwNCj4gDQo+IFRoaXMgY29tbWl0IGFkZHMgYSBndWNfbG9nX2xldmVsIGF0dHJpYnV0ZSB1bmRl
ciB0aGUgZGVidWcgY29uZmlnZnMNCj4gc3ViZGlyZWN0b3J5IHRvIGFsbG93IG92ZXJyaWRpbmcg
dGhlIGd1Y19sb2dfbGV2ZWwgbW9kdWxlIHBhcmFtZXRlcg0KPiBwZXINCj4gZGV2aWNlIGJlZm9y
ZSBiaW5kaW5nLg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2Nv
bmZpZ2ZzX2RlYnVnLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdmc19kZWJ1
Zy5jDQo+ID4gaW5kZXggMzhjMDU2Mjk2YjY0Yy4uZDNkNWE3YTc0NmI3ZSAxMDA2NDQNCj4gPiAt
LS0gYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfY29uZmlnZnNfZGVidWcuYw0KPiA+ICsrKyBiL2Ry
aXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdmc19kZWJ1Zy5jDQo+IA0KPiBbIC4uLiBdDQo+IA0K
PiA+IEBAIC04MDUsNiArODI4LDY0IEBAIHN0YXRpYyBzc2l6ZV90IGd0X3R5cGVzX2FsbG93ZWRf
c3RvcmUoc3RydWN0DQo+ID4gY29uZmlnX2l0ZW0gKml0ZW0sIGNvbnN0IGNoYXIgKnBhZ2UNCj4g
DQo+IFsgLi4uIF0NCj4gDQo+ID4gK3N0YXRpYyBzc2l6ZV90IGd1Y19sb2dfbGV2ZWxfc2hvdyhz
dHJ1Y3QgY29uZmlnX2l0ZW0gKml0ZW0sIGNoYXINCj4gPiAqcGFnZSkNCj4gPiArew0KPiA+ICvC
oMKgwqDCoMKgwqDCoHN0cnVjdCB4ZV9jb25maWdfZGV2aWNlICpkZXYgPQ0KPiA+IHhlX2NvbmZp
Z2ZzX3N1Ymdyb3VwX3RvX2RldmljZShpdGVtKTsNCj4gPiArDQo+ID4gK8KgwqDCoMKgwqDCoMKg
cmV0dXJuIHNwcmludGYocGFnZSwgIiVkXG4iLCBkZXYtPmRlYnVnLmd1Y19sb2dfbGV2ZWwpOw0K
PiA+ICt9DQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gQ2FuIHRoaXMgcGxhaW4gcmVhZCBvZiBk
ZXYtPmRlYnVnLmd1Y19sb2dfbGV2ZWwgcmFjZSB3aXRoDQo+IGd1Y19sb2dfbGV2ZWxfc3RvcmUo
KT8NCj4gDQo+IENvbmZpZ2ZzIHRha2VzIGZyYWctPmZyYWdfc2VtIGluIHNoYXJlZCByZWFkIG1v
ZGUgZm9yIGJvdGggc2hvdygpIGFuZA0KPiBzdG9yZSgpLCBzbyBzZXBhcmF0ZSBmaWxlIGRlc2Ny
aXB0b3JzIGNhbiBydW4gdGhlbSBjb25jdXJyZW50bHkuwqANCj4gQmVjYXVzZQ0KPiBndWNfbG9n
X2xldmVsX3N0b3JlKCkgd3JpdGVzIGRldi0+Y29uZmlnLmRlYnVnLmd1Y19sb2dfbGV2ZWwgdW5k
ZXINCj4gZGV2LT5sb2NrLCB0aGlzIHVubG9ja2VkIHJlYWQgaXMgYSBkYXRhIHJhY2UuDQo+IA0K
PiBBY3F1aXJpbmcgZGV2LT5sb2NrIGhlcmUsIGFzIHNpYmxpbmcgc2hvdyBoYW5kbGVycyBsaWtl
IHdhX2JiX3Nob3coKQ0KPiBkbywNCj4gd291bGQgc2VyaWFsaXplIHRoZSBhY2Nlc3MuDQo+IA0K
PiA+ICsNCj4gPiArc3RhdGljIHNzaXplX3QgZ3VjX2xvZ19sZXZlbF9zdG9yZShzdHJ1Y3QgY29u
ZmlnX2l0ZW0gKml0ZW0sIGNvbnN0DQo+ID4gY2hhciAqcGFnZSwgc2l6ZV90IGxlbikNCj4gPiAr
ew0KPiA+ICvCoMKgwqDCoMKgwqDCoHN0cnVjdCB4ZV9jb25maWdfZ3JvdXBfZGV2aWNlICpkZXYg
PQ0KPiA+IHhlX2NvbmZpZ2ZzX3N1Ymdyb3VwX3RvX2dyb3VwX2RldmljZShpdGVtKTsNCj4gPiAr
wqDCoMKgwqDCoMKgwqBpbnQgdmFsOw0KPiA+ICvCoMKgwqDCoMKgwqDCoGludCByZXQ7DQo+ID4g
Kw0KPiA+ICvCoMKgwqDCoMKgwqDCoHJldCA9IGtzdHJ0b2ludChwYWdlLCAwLCAmdmFsKTsNCj4g
PiArwqDCoMKgwqDCoMKgwqBpZiAocmV0KQ0KPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqByZXR1cm4gcmV0Ow0KPiA+ICsNCj4gPiArwqDCoMKgwqDCoMKgwqBpZiAodmFsID4gR1VD
X0xPR19MRVZFTF9NQVgpDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJldHVy
biAtRUlOVkFMOw0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IFNob3VsZCBndWNfbG9nX2xldmVs
X3N0b3JlKCkgYWxzbyByZWplY3QgdmFsdWVzIGJlbG93DQo+IFhFX0dVQ19MT0dfTEVWRUxfVU5T
RVQgKC0xKT8NCj4gDQo+IGtzdHJ0b2ludCgpIGFjY2VwdHMgYXJiaXRyYXJ5IG5lZ2F0aXZlIGlu
dGVnZXJzLCBzbyB2YWx1ZXMgYmVsb3cgLTENCj4gYXJlDQo+IHN0b3JlZCBpbiBkZXYtPmNvbmZp
Zy5kZWJ1Zy5ndWNfbG9nX2xldmVsIGluc3RlYWQgb2YgcmV0dXJuaW5nIC0NCj4gRUlOVkFMLg0K
PiANCj4gRHVyaW5nIHByb2JlLCB4ZV9jb25maWdmc19jaGVja19kZXZpY2UoKSBjb21wYXJlcyBk
ZXYtPmNvbmZpZyBhZ2FpbnN0DQo+IHhlX2NvbmZpZ2ZzX2RldmljZV9kZWZhdWx0cywgc28gZHVt
cF9jdXN0b21fZGV2X2NvbmZpZygpIGxvZ3MgdGhvc2UNCj4gdmFsdWVzIGFzIGN1c3RvbSBzZXR0
aW5ncyBldmVuIHRob3VnaCB4ZV9jb25maWdmc19nZXRfZ3VjX2xvZ19sZXZlbCgpDQo+IGlnbm9y
ZXMgbmVnYXRpdmUgdmFsdWVzIGFuZCBmYWxscyBiYWNrIHRvIHhlX21vZHBhcmFtLmd1Y19sb2df
bGV2ZWwuDQo+IA0KDQo=
