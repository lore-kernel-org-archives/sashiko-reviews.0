Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430657;
	b=fBi7BxJXcMAyIY8jIrPNOpNrzVBadQd8SCqmcQQnQaA4KDjEJjXqC+XKZPFAYjJxI3du
	 jWDaRF+7ta3ZvlnXMHfZmDradbCvQ7rH9SVDfNU7xoB6GShCFW0wGYshAZb7adI0TS2c9
	 ZgD9eLfjwAj/k9AekpAi4h0IDdelLRokWUfvR3rnmFKYh/1Ojdn/qgw/BRxfYwtU66P18
	 AH4BZ65mBuWMmGoKZh6FtXDiqcKwbFpKOu1QLNxFqOyHqaX9+u3oggs8mdoa/L8rNrhGN
	 DjkJQnSEmVU2tmILCe6ICpuxast1Ci34xMgOhz/q/xyF+olC4CNnIIEyAfjk33ilZwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430657;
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
	bh=l21k/MaHvLIZPapvNMHHxRv3jMXaZeoa3R1DTx858DY=;
	b=vMDXAuslgte6C2OVuLtSpN8OJqTBL3eNAmBBFOiElFo+nvegtCmMSNCtf3QjsDrwakKz
	 b5FoH43T929a6FW0TaMCDzBBTAqa/9u0RF26XcmHjIeLKLd/gJUrrz9KKDIejKqbIXSn/
	 MOLgMZdZ9ZtdWhb01MGi6NKSXvUU91WNHhpgBxwhAHj6MwRgajyF+B4e9IWda5TbM0vg6
	 ZFo9Zxg/bTSOMAKD0b659qIFU4zjFaUSEayKuy3Llhslg8znUscXoQ9icvRXTTXkP2JQj
	 p61/w4BrIJrav22WRxKmmeNBVye33ixN8ahCJ7I6ZkduJTAiSS301i3VH+adfJDyVeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FwC5zNfm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15B8606A68A
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 14:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15B8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FwC5zNfm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430656; x=1828966656;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=l21k/MaHvLIZPapvNMHHxRv3jMXaZeoa3R1DTx858DY=;
  b=FwC5zNfmDJMCZcbY5R9MlugnlIQii0KNrvMxyN5o/QhpyLB1SssoAXg7
   Ah5Z66KLObgZWgp0UbZi31XMCsbXluy9RqvZn5Z+fi41/vQNIJs+E38Ut
   YXL131FBIdMUsrNAMUOp+h/XgF3VawgKx/SveWo60AFbi8PHytAdvap8k
   1pLeCnySCyh6+9Rk/VVuEofIkKHt+D82Wl72dBr6apWs/mqFvzPo134CA
   IuH55I7SsZBsDk8Wtcg6qkg8VKwPc3QVRz0cg0d4Kn4VOe65wwBNmZpIt
   /gLpuMPKp+1G7oe4GUk93RtE+lO8S2ebLxefgb2EQz1qt1PM/nddx3Ee6
   Q==;
X-CSE-ConnectionGUID: 1p7Rt2jHR7umUE45DZchNg==
X-CSE-MsgGUID: fQYV4TJUQ1eAAhgz4ml6rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="154358"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="154358"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:36 -0800
X-CSE-ConnectionGUID: X8H1B33IR0K/TbyAeYmrOQ==
X-CSE-MsgGUID: bMVLn7OxQJahdstAd1y5IA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17304297"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:17:33 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:17:33 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.11) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:17:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cH7SkHolIbmqalxPP8dprY7YQYXraYa3XlQy9E+p46qMi0pOHbuQQvLyaNELc7b8eBxCb5RM4OK4FKNrwW6Dpp6/K6X9pj/8t5pVNUIE6eXXf1Py/lVbzgEjFG+lkHthjyv4ZuUCQyG49AcjFVlRPsM7GS+/ep0OyZc/DhQUGFhb2xFGHKpOwK5yQ3j37s/VqvL8kRBLTJ+Vn/SGkkCefnQdAR9+ftEyPcZNtqkj62BVLEt3oz4ImWeGCCOeli/qZybMSo/w6GHMAaqXb49ntFduRizYcb/yHYfCQl/K0gOYDk6KyweFp3gnWhzMRfLoFiaS68RR00PduiFaYIuS1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l21k/MaHvLIZPapvNMHHxRv3jMXaZeoa3R1DTx858DY=;
 b=a44Ai5WyCc5l0s5EHGT4nZiDfcr/TfyckZdhYJxl7rW4kjdz51tjHrffzkHnhi5CqFAyAukvKYXcpz+V+YLkc4zGJWqTOK7V19didXFrg7ttTBUsK+x8aMkmuhOWG+xt4a7qklIs2DfUAHvJIVJI0B9/g4yppSrJcPP6e7PyJMpWmaz8R5JXnB84aQ2Tt3YHfx+5/wur3ZbpScSxThpW2AMpgEmogz1ZzrrJ2Z14AQdU3ytnhQa+CCKVViFMsG4Qq4dmeOKHYiefnPL6AfEK/DosrvLqm2wk9QDIFTu5J3LR1X6y4MUO1bV63XmlHbQbUFs8QGGwyErox06o/OozEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by DS0PPF260C0B3B2.namprd11.prod.outlook.com (2603:10b6:f:fc02::505) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 16 Dec
 2026 14:17:24 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 14:17:24 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Deak, Imre" <imre.deak@intel.com>, "intel-gfx@lists.freedesktop.org"
	<intel-gfx@lists.freedesktop.org>, "intel-xe@lists.freedesktop.org"
	<intel-xe@lists.freedesktop.org>
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: RE: [PATCH v3 13/13] drm/i915/ddi_mgr: Enable dynamic DDI allocation
 at load
Thread-Topic: [PATCH v3 13/13] drm/i915/ddi_mgr: Enable dynamic DDI allocation
 at load
Thread-Index: AQHdiBUxV79dKkmhhUatDLZklUTZabdfwBhw
Date: Wed, 16 Dec 2026 14:17:24 +0000
Message-ID: <MW4PR11MB6570B95B0B5ED97850D7C1D3EF5E2@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261207192418.1584765-14-imre.deak@intel.com>
 <20261209193931.32697-4-imre.deak@intel.com>
In-Reply-To: <20261209193931.32697-4-imre.deak@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|DS0PPF260C0B3B2:EE_
x-ms-office365-filtering-correlation-id: 5a17d1b5-e190-485d-77c0-08df5b7f4e6d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|22082099003|18002099003|4143699003|11063799006|5023799004|3023799007;
x-microsoft-antispam-message-info: MX3fLtz4ukBhqk35JMX4FBTgHS4VQaOeg8zSb4IJOE7NgDdXKYauJzUmoTR6+8CzHTbBKExy/cBZ8U/uvjFXo7Y7XI6tyVDCAuke5qMVWtHU+QOsnAEQCIrtB20xMA3N144YaN/mUP+XPXHx1Zi0DY9OVCwqCRn5umBr2SpXWEsVW6IIReUhU7eJsIG7KobChHSJ4KYOcYv7QC5KP9qzua2EieD+1yXZYcgSOCyOztcc43Xa1Y1+huh3yyi09WAZllxmoNl+b/J0aA6Wrh2yIIjAZxjnfD+XVMaAz0FDcuOyxbA/xt5awL/kS6n77PxBflufG3LEWXhJIxrC/JWBpzyCNPwnKwTG0FH5PwReg2QJV9Q6l7iOugN4VyuGZ9cFtr9UPvUID+LC9Z0+Ef2ldKBLMrs7+TinPfk+KfhEiDZYub6f710ABqNKHgcsiWb9pv9TJAaUtIBgqJk6YbbgqvR8V/s0Ew5IJRKwT4/BUDPn32h7kkwWcTyNK60udAwz8S+JwcX6y7bdDwnqdM3rrAhVj4riRf8ZSMARcgU/tEAUbfow1kiTg/4t0PFuJyHUXw9ffgNWNaaImghge7Zaaxcztrs0j045Ct8NAm2s8GHbGuEJ+zkfbotTGXgAULc9ALmUM8MRdKPiut5xgQLSoTgdNYEYK+9aSfeaPiBBLr7JwXOkzCV+EbF3Br4H0QVmKpuJwFYLYv3T6TV2bPVAXNrOKDLCqkaSKNTwQbOZ4KY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6570.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(22082099003)(18002099003)(4143699003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NS93anMzM0N3akQ1ejR6UkZyTjJ1VzI1bmtjR2NGL21MTHdjT0FmR0tESXlU?=
 =?utf-8?B?U1ZGL1QyemRGdmYzSDZIY3pMRC9YOVdvRjlVYTdwaXkvbk9sODZRSXBNWS8y?=
 =?utf-8?B?UUo0WGg2Vi91TFpWNE9kM2pqRWlJa3JIb0pIU2FFV2dSZVBzc09PdWdQMXM3?=
 =?utf-8?B?SXVhcDc5RG5naVZIRU1BbVpzbTRnbDBzNkZFQk93d0R4b0dxWVR2V25UQld0?=
 =?utf-8?B?SXlCY0JTTFZJaTdIcFFwUzZzbEQ2Q29uSHI3cE5JWnN1TU1pdGlBVHJ6NTFW?=
 =?utf-8?B?QU5GYUppUStyU01KeFdlVHJkN3QwTHNFN2dZYUlmN1pTZ0E4WHExY3AyekpC?=
 =?utf-8?B?V1JoemQ5V3BaVk8yZ1c3bjdydHdJWU1qWXpxdFl5MHl2SjFkbVhlek0wRmkx?=
 =?utf-8?B?MGVxQVViL1BPcDVKZWRaa0dMVHlNTEN0Tjc3RjJEREloVjhnN21pMDU0OVE2?=
 =?utf-8?B?dlNoTldOUGNJT0VTcDFoQTdleGd2SjFBWlJSMS9KTW9IdVd4ejdvam9IZGMx?=
 =?utf-8?B?SW9OcWN6dXRDV0VNbWN6NVJiZDk2UGlQbml3SEZVR0FjQk9zWXVlWWUwQTBM?=
 =?utf-8?B?cXBwYUJ3aERoSkl4eVBXMlR4aVg3a29OUFJ6Qk5oc3dLNlEvY2tmamhhci9T?=
 =?utf-8?B?L1NXeHhrSy9rcWJjNFlqTTM5UFMwRm16cVJlRXRkSXpQMnhFTkhjUzhIVnE5?=
 =?utf-8?B?QWljOEs1ZVZiN3pFKzRBVVFZc1V6VWlBMHV1eUxUMndLcFQ2VUtsNHFBOENj?=
 =?utf-8?B?SFdwY0VOdWFONm5CU0ZJNEdlUFBLdVpkL1pqS0Fia25VdTJqRm5aY2JoRG5w?=
 =?utf-8?B?VGtIb3FrYlg1bi9hNXB0eGdVaTdsaXFHdUVCOTlRK3pxV3E5VVRzbDc0RmxH?=
 =?utf-8?B?WmlTMEJKaVE0cjlxMGRIU1pDcVZWS0JiMmJnbjBEZEtGbFQzWU9vNTJoZVl4?=
 =?utf-8?B?eEZObU5wWTkrK280OVNnUjc0YTV6enBxNkRpZDVjVXNLeXBMSXhJOFJ0VHhH?=
 =?utf-8?B?eHdVdnk4aG1NZ1o3UGMvVDJRdkdUamxFUDJxUzh4dUxIQmEzNGVSK2lYeHY1?=
 =?utf-8?B?RitCUzhtNU8wNHlSVWdGaXpGa0FtclFabXUraDFTTG16TDRTZmk4TWpnelov?=
 =?utf-8?B?SDZiRVpML1VYNmsvbGdHNFpHV0lIOU1RT00xaTF6aitqODVmTHY3SHl2TTI4?=
 =?utf-8?B?dmEzb0dsS3lGN1Z5VlM1czJ1M1NRVkNGSFdCQ0tzMXhrbHNYSXJKcE9CTzRP?=
 =?utf-8?B?QzlRWEpvbWNvQU9aM1BwNVFTWkwweEU4SU5vTU5OV2VFbWJ4MWFBYkZBYnJM?=
 =?utf-8?B?bGlYZk50RHVyL2NUdzJPRWpPQTlybW1aSE11U2ZjZkl2cXZWSWljazJTTUZ6?=
 =?utf-8?B?QXg2TlA2UjYvc25TY0FiTWYzcXdEeHJMdEhTKzFSVi96WXd0OUpuZ09pV1g0?=
 =?utf-8?B?OTBSTXM1MGJESGhmd1BBSENnOEVVRTJSVzE5REJVTVRISDF2ZXZaSnMyQUtu?=
 =?utf-8?B?TlBWRmdpeTdXc1pLNENCZ0dMVVhySnJCcHRSR2dlZkkvcCt6UDRtOHovWjN0?=
 =?utf-8?B?UlhlYlI0ZkxiWDU1SHdpWWtYRUNFYnlxTHhrdllzMDhPbjIvckNSV2hjaWxT?=
 =?utf-8?B?QVNNSHZ6RTFJMDlSVENndlVwVUpVYzdkcTRKMEdhUlNxaHJWNkEzZUFwQW5i?=
 =?utf-8?B?N28rTUhJZTBMMHU1ZXY0YnRYL2tmVUVpRnRwNUcrdys4SmFJMVBHcWd6WHpy?=
 =?utf-8?B?L2ZHUzFIOUlwWjBUSUc0ZTRlYWFxVnJJNGpQdERONFNXUDF3eVIxTk5KbGlX?=
 =?utf-8?B?am5kZnVhUUN0N2lDaDdrTVNIWTVqanBBdStZWVB2MnZDbHBTcDN0M0tpVUhj?=
 =?utf-8?B?eDVtWkQxTGZjZy94eG5SMlpkVnU4K2tnVWUybUlDZFJSZmV3WWE1ME9HRktD?=
 =?utf-8?B?czE0M29URFo2eUlZelFuNGFNUTBlbFVqeGcvT2xsSTQwT0E2Vjg1NUhhbHp6?=
 =?utf-8?B?Y2pEYStwT0F1MmdpaUk0UFIzT1Rja1lTdHlKd05VUTBCU1lpVXk4SDdQblcx?=
 =?utf-8?B?ZW1HL09uZGlkRkVqTU4raDd3aVdEM243RGkvaHAra3U1L1U5QytIb0NGQ09o?=
 =?utf-8?B?YlBQdDJFWmtuM2tNM2NMYVlNVGM2RnRGWVJHV05Ccjl2VVpHaEZLM3hyV2pE?=
 =?utf-8?B?OE9TalVzTkpBODFFV3kyWlZkam01dlJTcWNUMVgvcmtLTU1MbkVjTm1QNUE3?=
 =?utf-8?B?TmJZNXM1TFI5N1dYZWVKRnpYL0ZPcW9lem1hc0FxVlZlQXBmR3hUejJvOENJ?=
 =?utf-8?B?UldNU3NJSHNBOHN6MXE4Qko5YTk5M1F6Sm0rOHhtUjM1M25saTRoQT09?=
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
X-Exchange-RoutingPolicyChecked: gU4FmPwg67QaZTMigVsaTrzVDgF/ru1kK79UGdkQQQ/sdkmCW7+RNxtFg6UzL2ih+Mep35LNxJaBB1D1g2V2A+WJFAjfKSBVdtKHm6zEZuVihjA6/ZdHWiP4c2gHNf93nzm+2u7oBT8DLNpJXnXPf3W4hWkUj8swrXMUaioiTDVB9naK+wzEmjM+kGbW7AKERSNbqCZGFuhj00Lr+UeFrpks2Asl7xIKZ5C3RqN1nNlEUN3GPzZ20UPoV8wNgxht1xXMZBAIm+E0bO4NskTZV5dkrAtaOZWI8vGIJeP9hlz8bH2/RnxXumuGcWMp/B9mBUsXDKB33szbS8zBBKQ+mQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a17d1b5-e190-485d-77c0-08df5b7f4e6d
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 14:17:24.4253
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: o6Wfaxsn7bxSRpEmrwXWvK9DzG6cSqCG8SF3OqsF3eQXamOb/KEijkwUYlKRTTWEoXYIKq5mpnSRRq37yZm/xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF260C0B3B2
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC14ZSA8aW50ZWwteGUt
Ym91bmNlc0BsaXN0cy5mcmVlZGVza3RvcC5vcmc+IE9uIEJlaGFsZiBPZiBJbXJlIERlYWsNCj4g
U2VudDogV2VkbmVzZGF5LCA5IERlY2VtYmVyIDIwMjYgMjEuNDANCj4gVG86IGludGVsLWdmeEBs
aXN0cy5mcmVlZGVza3RvcC5vcmc7IGludGVsLXhlQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBD
Yzogc2FzaGlrby1yZXZpZXdzQGxpc3RzLmxpbnV4LmRldg0KPiBTdWJqZWN0OiBbUEFUQ0ggdjMg
MTMvMTNdIGRybS9pOTE1L2RkaV9tZ3I6IEVuYWJsZSBkeW5hbWljIERESSBhbGxvY2F0aW9uIGF0
IGxvYWQNCj4gDQo+IEVuYWJsZSB0aGUgRERJIG1hbmFnZXIgYmVmb3JlIHNldHRpbmcgdXAgdGhl
IG91dHB1dHMgc28gdGhlIGxlZ2FjeSBEREkNCj4gYXNzaWdubWVudHMgYW5kIEhQRCBtYXBwaW5n
cyBhcmUgcmVhZHkgd2hlbiB0aGUgZW5jb2RlcnMgYXJlIGNyZWF0ZWQuDQo+IE9uY2UgZW5hYmxl
ZCwgdGhlIG1hbmFnZXIgYWxzbyB1cGRhdGVzIHRoZSBhc3NpZ25tZW50cyBvbiBzeXN0ZW0gcmVz
dW1lLg0KPiANCj4gRm9yIG5vdywgdGhpcyBlbmFibGVzIG9ubHkgc3RhdGljIGxlZ2FjeSBEREkg
YWxsb2NhdGlvbi4gTGVnYWN5IERESXMgYXJlDQo+IGluaGVyaXRlZCBmcm9tIEJJT1Mgb3IgYWxs
b2NhdGVkIG9ubHkgZHVyaW5nIGRyaXZlciBsb2FkaW5nIGFuZCBzeXN0ZW0NCj4gcmVzdW1lLCBh
bmQgdGhlc2UgYXNzaWdubWVudHMgcmVtYWluIHVuY2hhbmdlZCBkdXJpbmcgcnVudGltZS4gUnVu
dGltZQ0KPiByZWFsbG9jYXRpb24gc3VwcG9ydCB3aWxsIGJlIGFkZGVkIGluIGEgZm9sbG93LXVw
IHNlcmllcy4NCj4gDQo+IHYyOiBVbmNoYW5nZWQuDQo+IHYzOg0KPiAtIEluaXRpYWxpemUgdGhl
IERESSBtYW5hZ2VyIGp1c3QgYmVmb3JlIHNldHRpbmcgdXAgdGhlIG91dHB1dHMgKFNhc2hpa28p
Lg0KPiANCj4gQ2M6IHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXYNCj4gU2lnbmVkLW9m
Zi1ieTogSW1yZSBEZWFrIDxpbXJlLmRlYWtAaW50ZWwuY29tPg0KDQpSZXZpZXdlZC1ieTogTWlr
YSBLYWhvbGEgPG1pa2Eua2Fob2xhQGludGVsLmNvbT4NCg0KDQo+IC0tLQ0KPiAgZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X2RyaXZlci5jIHwgMSArDQo+ICAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dw
dS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXlfZHJpdmVyLmMgYi9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXlfZHJpdmVyLmMNCj4gaW5kZXggZWUwMjdhOWQ3
YzNhOC4uNjBlYTY2OTU4YTJjNiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUv
ZGlzcGxheS9pbnRlbF9kaXNwbGF5X2RyaXZlci5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9p
OTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV9kcml2ZXIuYw0KPiBAQCAtNTAyLDYgKzUwMiw3IEBA
IGludCBpbnRlbF9kaXNwbGF5X2RyaXZlcl9wcm9iZV9ub2dlbShzdHJ1Y3QgaW50ZWxfZGlzcGxh
eSAqZGlzcGxheSkNCj4gDQo+ICAJaW50ZWxfaHRpX2luaXQoZGlzcGxheSk7DQo+IA0KPiArCWlu
dGVsX2RkaV9tZ3JfaW5pdChkaXNwbGF5KTsNCj4gIAlpbnRlbF9zZXR1cF9vdXRwdXRzKGRpc3Bs
YXkpOw0KPiANCj4gIAlyZXQgPSBpbnRlbF9kcF90dW5uZWxfbWdyX2luaXQoZGlzcGxheSk7DQo+
IC0tDQo+IDIuNDkuMQ0KDQo=
