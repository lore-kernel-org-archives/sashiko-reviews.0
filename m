Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260376;
	b=Is4yGhm31HgvwZ11rWq37LYYsHhu35z5/U81b4ApKk05s/sKN+estza6Izh9z7CpjAAk
	 mKwhRjjWyWs4/yPQtv2U17wyJJjAe8BYGzjtJf0/p+XJg9vcJBaJrozmU68fTegywSz7Q
	 jdVKFr4JR8oIK/1FpZdX5kAYmJevPXx2zTHmzYnkudo2iQEOG6W6E7+3WFwC1mU/10thz
	 iEtdWNBooc9zV5jBwAsTveYuABjzhoMZoSxb3mwJ6eDk6qp4vD6wgKzA18RMOh1NFCELG
	 PjI+FPDYYse7X5AitAIH3IavCstL9vKATB3t/zdEf6eYqX5en+scs9SXpjyricLThFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260376;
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
	bh=FEm0FGVoPRcA0qQ0vPGwg058L4Q1/OVlM1bwjSELCbo=;
	b=TayAlEJdADKHDADrysRO/f+h0dfHgNGSIRZVl8Dv1sujBes83vFfdwivNsNsiO3HLrdV
	 nqB6QIiZfEjZBm5DxlMVILF5pqTCmfbgtBa796Oj24NF+TdEPJwKxfiDJy8nU7LJKyktL
	 djsTwDTuS09S+0zuACa5wB2tlITpWDhNQK+TPVduaHY3Lr0mDH5af1EK/PhrUvWBxA8Oe
	 JSdcizifCkZyNFlWpWZeFwEHDajeSApIHK9pYO13hIRLo1z446E/kgOynRhD2IH0z/NKQ
	 6eXEQWcawtxpiMdnZ59po533jCKJFBR8z/06cxXGGuZ6jyjgaAnaYdNm+30tbrAMY3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DuMwzyyn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DB6606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 14:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DuMwzyyn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797260376; x=1828796376;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=FEm0FGVoPRcA0qQ0vPGwg058L4Q1/OVlM1bwjSELCbo=;
  b=DuMwzyyn2RSJUXM8KytxA7eL8zuvkpMwAHyt2fHAWWZ6P6l+gJJQ9Nq3
   teyatGv0adMHxESGANAL/EHBwu2eOeP7Ae5V9zgNaeLJCeAPZlHquY7QH
   BplJcsH31GwUCL9Wh1VLfSHFO/AEP0vwH3doVT71lf0IntNZqy+i67tps
   JsDOYQd4XQfhUMLD+L0nJeiyTozmKn1Ga2sHVJ+HGGeFwAshC2Il3OF5m
   KBXKrd+9D6Gi0rvBYvlXVW5Oj7KOVnUaGq0vTX8T6JK4MWMUSnv8cEdYm
   miiDOaS/Rd52LByRVe+7xWoO0y8T1NlbY7+WpsWHvuL+xwfi2vyNgMGMM
   A==;
X-CSE-ConnectionGUID: +3Aul9eFQE6LhEobTIehow==
X-CSE-MsgGUID: 20uZMVtjTiKrXO04P6Si9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6301885"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6301885"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:59:36 -0800
X-CSE-ConnectionGUID: NQLy/L6UTuurFI90xFSE5w==
X-CSE-MsgGUID: LhFpvIRtTaK9NUB2dh7Xnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17273596"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:59:36 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:59:35 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:59:35 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:59:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SasexOq8qqhROz9MfIVTV04yrFXCYwG2+6/dtQkOjPXU8qLLS5CbUcMN/Cv5f/qqrKn6aW/uu6XIXYctzpM5z1HWIp8DhZU++8gvwg3X1KZgUHKfIssn73j29abEHT7ByrHYf2m1FMQkBCQBGpVl3b6cf5e1UFxwm9fVTBjoDLKqi1XxBPMXkxK5z4iBvXI09iMx0favn3Wd6TmWahsK9LGVj/IB9V3NGm3W4rBiYKEq6PzuJNYRJQd5jpTacsQnbKHSC5NsIWiObFc4+zchq3EJTgwfWUCIadUZrLEGnM8p4IHnvWCZVAnW5PPjIOLGdZ8NvvQhVuUD65JnG7Ahbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FEm0FGVoPRcA0qQ0vPGwg058L4Q1/OVlM1bwjSELCbo=;
 b=QBigfgpbhBv5TBIIXUCrG8qZ0NGbUspwmi/J6yLF4lwyt3LWWr/ESYLnubFk/JGwdvhDpPYdP6GpRrO6UJYzOw7DuJ/zenCMZjpxOUYfIkFzIRfGyTFE4jHohGQ8p9opidmBEC/tsyzKZcsZE/CoEwUszC1lR19I2xJ9w2Mgr+rePovss2Cmum0xP5y83BnOhaVo602I2qvlVPAQavaYgZLII8Qp6Ew0qq/e/YuGQWWOZ4yT9E7wKUObBmotVEoPjKzHxsGn4iExTnr0Vit61O0dwbYjzDU8zG6jYzQfitshQsidaCwAMTKBkIsIVTepxyiKiAUiu4bTgkzw/0MLig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by IA3PR11MB738705.namprd11.prod.outlook.com (2603:10b6:208:61e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Mon, 14 Dec
 2026 14:59:32 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:59:32 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Deak, Imre" <imre.deak@intel.com>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v2 01/13] drm/i915/dp: Allow rebuilding the source rate
 list
Thread-Topic: [PATCH v2 01/13] drm/i915/dp: Allow rebuilding the source rate
 list
Thread-Index: AQHdhoGwrNubTagZrEymqDb3btaeQLdSApuAgAK7KwCAB+yFkA==
Date: Mon, 14 Dec 2026 14:59:32 +0000
Message-ID: <MW4PR11MB657038CAC0D31AF041F9EB0CEF502@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-2-imre.deak@intel.com>
 <sashiko-outbox-254989@kernel.org> <axlekJoZeIdT9DXM@ideak-desk.lan>
In-Reply-To: <axlekJoZeIdT9DXM@ideak-desk.lan>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|IA3PR11MB738705:EE_
x-ms-office365-filtering-correlation-id: 92fb1d4d-08a4-4f22-9145-08df59f2dc6e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|38070700021|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|4143699003|11063799006;
x-microsoft-antispam-message-info: CX8W4AuQijzRRq4gw/fkABDwr2AGrPruJLUN23QaQ+6uA2WoUkGkxF6VQkwfqFnFvEqlpIUqWAweEzI/o8uTwDDv+cWnVu9uxPJs/U4UN1q/NMyfiDdnIWBWU+GioNBdgOaPVAADJKIgv4/vTs2qPlIgpTkAPMxvfZBnx0rgj9HhZf6lQjPeIsYaR+ht7Ba5mHTEPXeNji0ulVkpPF3q7d709gA6/BDlFpqQZiimooWTtkRpcXGKbTqq6nBeegF2tmW8IWVgVSfWy7XqApvlZoOl7XFhGP+UZ2bfv+LnYzWP59T2hUtS9nmzk/i13swIP8D+is6+y4GCF0jhk6YZYU0OuyssBTXuMLzJRSij3z0XbP85Kl2J1YFUHEpjSMl8NH5w9lNlUWotiBrs6BM0plEvucbVeZdZX2JQ/8l8jY+sw92O1sg15wTIR+WfbjXTShUxYio48yzgA0DxUKS0o3YjpYdqAwWToiNxzktlHMMVvT/PTkmZqpkKC/gpPjbBvI8uBUo1C4EuDXCYnagW7dSHEzi2Zdw4UBRnPLPKbLoo/cs5nhjC52RrJ9ffr2ACTq3YjU2G1mv/xHRGwnYCCd+gUNa3qBRn6rPI0r32hcaG25uIoWRsty7EzkmQ+I78IVbI7UysNGPP0X5LE9kmYi/ARcerh4skhGveKzMZFHo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6570.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(38070700021)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?amRWSStIcmdDNG5xQ29OYVZ3S09XNi9zSHZicDN0QXl3MjErbzJKS2lrQW5i?=
 =?utf-8?B?YVZqMVBNcnpPeXJ6YXBEL0ZVZnBMS1JPcHMyc1JBQlZyS0ladmNnRXdnMnI2?=
 =?utf-8?B?SGo3RkhORit4VmkwdDludUZFYXUxSHR0dHlYWEtlSXpyR2ZpbS9xV0lLYVBG?=
 =?utf-8?B?ajV2aGN6OE0yMjlKVEg2WCtFVTFpK1BhWDFFMnQvWmloM1RGeURGanZCTzB5?=
 =?utf-8?B?M2NkVld0c0dqY3AwVFZBOVN1OUEvbHB0Q0lEOWJLMWxrRWN5ME5jcUMvb1B4?=
 =?utf-8?B?b0NCelpTcUpPV09CVmlLSm9TMXp6Q05RdzNSMzZsZFA5OHJsOHpOSmVlNTN5?=
 =?utf-8?B?NHdpcklNeTI1a1plMXQ1Ym1NWG5RY1pBaXc3YVgzMXhmS3JFN2tVaElIL2Vj?=
 =?utf-8?B?dFVBYmpmTWIxclVubGtMc21QODFDSG9NZVRDZmJBVTJHSkJaZ1FEOHpsS3U3?=
 =?utf-8?B?cDVzdU1GNThpb0RQczlsWUd6UTVSTGVRSGVtellvbVlXVzQzNzNLa2wraTZS?=
 =?utf-8?B?ZHpvRVhlTVJPYVdQM1VCRzR2Rmk5SEh4Z21QMVgwMWJZTVYrdUYwU2VDUEJi?=
 =?utf-8?B?eEZ6VzBwSEMyenJlYjRLRk9BczhHRUdnWHVXRHpFbElFbTU1U05SNk1uMXZ6?=
 =?utf-8?B?dFF2bnJTbzM5SGx4YjF6RnJ6RVBrNDRGTE50N3VBKytkS01KdnpOOEZ0MVJX?=
 =?utf-8?B?QVpTckpFTis1Y0Nvb3BPbzhYcUUvSkc1eUFFcktRZjhGcGFoMjBBMUxnRXdu?=
 =?utf-8?B?cjk2bnRKbmhzcFF6V3J4alV5OEhpa2M1MlBtNnhpaG1uR2FwemFuYzVjTVpC?=
 =?utf-8?B?THp1eEM4SHFIK21jdFgrQWVISlRBUnBTbWd0aFJGM1ViUDV0eS9EbUIrRnIy?=
 =?utf-8?B?dHZnYXBFdzlkZ1hEVUhWbUxIL012cTlvVW0wWXlBVmpGa25vZm4zRW0vSTVq?=
 =?utf-8?B?c2lHK2wxSmg4dmh4b2JsKzUrT0VtczFzUEYyaG9yMDc4aGxOWjAwRlRuZ3pz?=
 =?utf-8?B?Nnp0VUlzelNzakpVV25VcVVLOS9Ma2Y3N1RuMWtJc2U0b25rS2k1bkEzM3lW?=
 =?utf-8?B?eXZHOVlncVhwdGxQT3h4Y3RSTGJ2bnNzNnpGK3p6MDM1VW9xZ0lOd1diY2NX?=
 =?utf-8?B?cUtXQkJUVGtCRkNGbFhMRDNIV2RMTW5XQmtQY2I2QnFIbzFpVDl2VzJVc2sx?=
 =?utf-8?B?UG9wSjV2TjUyaTEwSlBVTHVQdTBrR0lTMm05NjhiWUlHYmNFYXExN2UzcWZQ?=
 =?utf-8?B?TnNqdVgyd01LeE4xM1d0WXpNUnZ3ZTBaazh1b1ZrNXZzMVhFZ0d6NERUdFNF?=
 =?utf-8?B?RWFMVVZmRkp0V0NlYnZGdXdidnR5WDdVMHcxMDY2b05FeHIrNXhhcUQxNEhL?=
 =?utf-8?B?N2toR21XV05ISDhkWjVJa3dnaHJJQ3NBUmRST2J6Tnl3Y1FGMEVaamlkMG0z?=
 =?utf-8?B?TEswSjBOR2pBa3VmdkxjN1c4R2JWWExJVWhqSm5RcDBvaFVSTzUrQlVCUG0v?=
 =?utf-8?B?Z0Q2Z3Q0VDhlMkFPN0VXMGJPdWN6MGh1VitRcjl5a3dMODZPOTVpS3hxQ1Zh?=
 =?utf-8?B?MkphUzhybUZjWmVmMGVTUzBDaVFMb29WNU9qcjJtQkxPS0h0Q2JqNnlKdTBL?=
 =?utf-8?B?bUVoSlFnYzkvZ1poV3hZNk1GMlZvUGc4cm8wKytFQmt2bzJsMWZxMFY5d284?=
 =?utf-8?B?YTh1R0d5U0drL3ZRc202SWoyVi9wdWQ4ZFMydEthbUNEY0Q1NnFhSXhzek1F?=
 =?utf-8?B?OFppUVpEU2xsb1dMOSs0cTFoTlprNTVjcy94c1ZOUkkwOE5TTnBuZ01ic3pp?=
 =?utf-8?B?eU5qZ0NMdGdudkU4dHlDSlRBcnJOYUZTQkswUjRuZklsV0tlYVkyRVFWRmoz?=
 =?utf-8?B?L2ZTS3crZmVuUGxlNDRpajk3NkpTOGJjU1Rjb3pnRHlSYVE2TTJJZE1CMk5Y?=
 =?utf-8?B?MWZKL0xLVk90UTZ4VE05dHBDQW5SeCsvSmkrS09wS3ZNdXZWamhLRFdzRU1S?=
 =?utf-8?B?bVgyQlg5TzB0Zm1kaUFXZ0Y4THMvamg2UFNjVVkrdDlSREo5aXcyb1lPc2hF?=
 =?utf-8?B?L2tDemVyWG1YYmdXL1VBUzZiUkhhb0xON1lzL3ZhU21xSVh3UXVPSXBHcE9J?=
 =?utf-8?B?eUQ1bGh0UFFJN2ZJVEtRekQwQTA2WTNuZ29Pc2wrd3VuZFFTRzhUWmVRS2RT?=
 =?utf-8?B?L0xYWThJV3MwRUVIelVhemk2alc0U21wWFUySVlGckwxdFY1REhYNkFNc3RJ?=
 =?utf-8?B?SUtyWGpUdFJCVXdhUDFKMFg1NE93TmVNUEtGMnFrdmp0alg1bms1QTMzZEhU?=
 =?utf-8?B?dnZtWUNlajB5cEZ1N3FibU5ka3RCSG5NcTkwOWxhM2JjSXZTbEtQQT09?=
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
X-Exchange-RoutingPolicyChecked: F9p/zuQiekvrYJGmmjQ6pVGVv076JblGM0a466znlAGpxWItnn7X6m82ca9Uuzkz+bA76Siz8l53Z6WYBfbzhWGLH9ay2RrfwCkeFiGVpOPhc8HcqjzqODIGXIXtTE3ND8DXq+wi62Hf2nUPc8yAQxazSyD2d6E4S0U4s3N26WnEn9Ev7EokWOfVH852MaF62NSQDA0s35vQOeVGbZH9dDWM6MS7crE0HnO5xyFf5om/uJx9FXIx+ApdnY7qO9ei/PVRDjbietfmVvH9SLwTzQtar+IekWA04exxVq+obcLGB9ZrfY60+q4EsnZ/+IWthgmOEX0KKGFm1BiNUrMqUQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92fb1d4d-08a4-4f22-9145-08df59f2dc6e
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:59:32.4437
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VBVAmJBzPFwy0xyEwXdjhJJ7n62ip/si4CeLLuoHnRAxxiUcUXSdQkYwxuNT66J+FVIT78NlFWmqtKUnN7K1og==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB738705
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC1nZnggPGludGVsLWdm
eC1ib3VuY2VzQGxpc3RzLmZyZWVkZXNrdG9wLm9yZz4gT24gQmVoYWxmIE9mIEltcmUgRGVhaw0K
PiBTZW50OiBXZWRuZXNkYXksIDkgRGVjZW1iZXIgMjAyNiAxNS41OQ0KPiBUbzogc2FzaGlrby1y
ZXZpZXdzQGxpc3RzLmxpbnV4LmRldg0KPiBDYzogaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9w
Lm9yZzsgaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFU
Q0ggdjIgMDEvMTNdIGRybS9pOTE1L2RwOiBBbGxvdyByZWJ1aWxkaW5nIHRoZSBzb3VyY2UgcmF0
ZSBsaXN0DQo+IA0KPiBPbiBNb24sIERlYyAwNywgMjAyNiBhdCAwODoxNjoxNVBNICswMDAwLCBz
YXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3RlOg0KPiA+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250
cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDEgcG90ZW50aWFsDQo+ID4gaXNzdWUg
dG8gY29uc2lkZXI6DQo+ID4gLSBbTG93XSBkcm0vaTkxNS9kcDogY29tbWl0IG1lc3NhZ2Ugb21p
dHMgdjIgcmVzdW1lIGNsYXJpZmljYXRpb24NCj4gPiAtLQ0KPiA+DQo+ID4gY29tbWl0IDg1MjE4
NzljOWE2MDUwYWU1YjVlMWVmMDE0OWVjZTEzNWZjZTYyNmUNCj4gPiBBdXRob3I6IEltcmUgRGVh
ayA8aW1yZS5kZWFrQGludGVsLmNvbT4NCj4gPg0KPiA+ID4gZHJtL2k5MTUvZHA6IEFsbG93IHJl
YnVpbGRpbmcgdGhlIHNvdXJjZSByYXRlIGxpc3QNCj4gPiA+DQo+ID4gPiBGb2xsb3ctdXAgY2hh
bmdlcyB3aWxsIG1vdmUgdGhlIGhhbmRsaW5nIG9mIGEgbGVnYWN5IFBIWSB0byBhIGRpZmZlcmVu
dA0KPiA+ID4gZW5jb2RlciwgcmVxdWlyaW5nIHRoZSBzb3VyY2UgcmF0ZXMgdG8gYmUgcmVidWls
dCwgYWxsb3cgZm9yIHRoaXMuDQo+ID4gPg0KPiA+ID4gdjI6DQo+ID4gPiAtIENsYXJpZnkgaW4g
dGhlIGNvbW1pdCBtZXNzYWdlIHRoYXQgb25seSB0aGUgc291cmNlIHJhdGVzIG5lZWQgdG8gYmUN
Cj4gPiA+ICAgcmVidWlsdCBvbiByZXN1bWUuDQo+ID4gPg0KDQpSZXZpZXdlZC1ieTogTWlrYSBL
YWhvbGEgPG1pa2Eua2Fob2xhQGludGVsLmNvbT4NCg0KPiA+ID4gU2lnbmVkLW9mZi1ieTogSW1y
ZSBEZWFrIDxpbXJlLmRlYWtAaW50ZWwuY29tPg0KPiA+DQo+ID4gW1NldmVyaXR5OiBMb3ddDQo+
ID4gRGlkIHRoZSB2MiBjbGFyaWZpY2F0aW9uIGdldCBkcm9wcGVkIGZyb20gdGhlIGNvbW1pdCBt
ZXNzYWdlIGJvZHk/DQo+ID4NCj4gPiBUaGUgdjIgbm90ZSBzYXlzIHRoZSBtZXNzYWdlIGNsYXJp
ZmllcyB0aGF0IG9ubHkgdGhlIHNvdXJjZSByYXRlcyBuZWVkIHRvDQo+ID4gYmUgcmVidWlsdCBv
biByZXN1bWUsIGJ1dCB0aGUgYm9keSBtZW50aW9ucyBuZWl0aGVyIHJlc3VtZSBub3Igd2h5IG9u
bHkNCj4gPiB0aGUgc291cmNlIHJhdGVzIChhbmQgbm90IGludGVsX2RwLT5saW5rLmNhcHMpIG5l
ZWQgcmVidWlsZGluZy4NCj4gDQo+IEluIHYyIEkgZHJvcHBlZCB0aGUgcGFydCBhYm91dCByZWJ1
aWxkaW5nIHRoZSBjb21tb24gbGluayByYXRlcy4gVGhhdOKAmXMNCj4gd2hhdCB0aGUgdjIgbm90
ZSByZWZlcnMgdG8uIFRoaXMgcGF0Y2gganVzdCBtYWtlcyBpdCBwb3NzaWJsZSB0byByZWJ1aWxk
DQo+IHRoZSBzb3VyY2UgcmF0ZSBsaXN0LiBUaGUgZm9sbG93LXVwIHJlc3VtZSBwYXRjaCBnaXZl
cyB0aGUgcmF0aW9uYWxlLA0KPiB3aGljaCBJIGRpZCBub3QgaW50ZW5kIHRvIHJlcGVhdCBoZXJl
Lg0KPiA+DQo+ID4gLS0gU2FzaGlrbyBBSSByZXZpZXcgwrcNCj4gPiBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDcxOTI0MTguMTU4NDc2NS0xLWltcmUuZGVha0BpbnRlbC5j
b20/cGFydD0xDQo=
