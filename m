Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796883915;
	b=qM5OBxslvTxXbQ6ruX1itib6yCZSj7SA6haIpCBW/12BqSqGU4uUm3rZ7748TrqK/gxV
	 2+Yh8Oz05/dyPgwiFHf2ov0KXxNUOc0z8bnZVYbKsruVeHUSgtmW8riCPGk4yljK8ZuFn
	 qYI9fXD2JHL7eXXNb/8ddfNma0Iw56cmOi/e72oMpv0swjRnASTsAY6sCf7EfMi9HWxjX
	 b1f3WaPr+t/BMrjDht7fCfGLnFEMv7+vIlNEoXT0PNPVWPlRlYkG5qkVkIQ7jrq2H3K7I
	 If7vTjaVOceAnKriHTu+7Rw8SsR46nTGtKQ6x9N8XgedWl5kqRsRp10uT8hMfA0y7sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883915;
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
	bh=X4QASGvygHXulUjMv6Qmwo6XbPY8+Mu4qPdtHQhMbc0=;
	b=E8vsi+5yHIBO/paVlV9UJO0YDH/C55/fvnlLuSH7eOsikyxlHOdZs9IWTmknclbc9UEf
	 H5w8yrg4BVJQCovuZ5kHZPkWQMuQvXvkSz1jVx8LcsN26AbYYcMuNK+VoiBMmPwuRXxE1
	 m8CKFVovLlk8h8gjTx0pRQFixtZeiPFMGZZMgNjbvWjouDI69rcD90S3xe4f2xZMsTVyk
	 mY0jFlfnAZj5X/DwWrRipUl3iVpR5YvAVSPSfl/KPqK9se7r4dUiCI6InXsm+BftaZMob
	 EoxOoUYeRbYcVthwDNi4W9TeVsKmTiVkx65Lw6/cvYS8i9BCVjbAyLE82lpt0On5MUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S93wdyx+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A6F606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 06:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S93wdyx+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796883915; x=1828419915;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=X4QASGvygHXulUjMv6Qmwo6XbPY8+Mu4qPdtHQhMbc0=;
  b=S93wdyx+csDG5w6lDs9WF/8M164DBDeeFtm9cS6oDjJZy1Bu6yWiq8p4
   w1/PF2SlPmEjVwl8ZhU+EgJTFlrCyY8OI7MPoQdmN9upfxar2CVAUdUgD
   42XzE9byEaMzhINIYh9O7mXhZ4hwWU2dk3qXyXoIF8HCUvK2CUfaYhKoX
   ztjnZSGO2kVmLKGGsmoTJ3DHgOiogDBQ1zibibTinkslRetKR78xNsX0d
   0AeqphPbG06AYTJKsWVia/DMWm8xKLYrGR8FDXsvzIWVkmxKzKHr/3BC0
   VAwKNjgq50w2twbvjP0TadFoUTwY4jbXm9UEBDCWecxC7h0akn2ceQiVa
   w==;
X-CSE-ConnectionGUID: jXbz0u2tQUqvgWMK9Xbk1Q==
X-CSE-MsgGUID: DOgeMI+hQJatbyBTnn6xOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5872573"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5872573"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:24:39 -0800
X-CSE-ConnectionGUID: ckcMNV/+TMWBaQVG1hW1Zg==
X-CSE-MsgGUID: rEo23h27QseW6a7RHqNOwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15459006"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:24:18 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:24:17 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 22:24:17 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.27) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:24:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mgl3hU33xKQhDnO+aAAxJ/fItOWr0UV8+9lTP68k9E4+of+BeMY7wBOtA0c7jgRwi6ADgPj4KCOL8fj7f7EIC/unbi5S9mODHQL4bPS4x6Ob9+LS7w5l/828tPx3JeUNC4ZMFKp5C+T2Goui0AmStFxQSMuTMEIN9NJhLM1NJDWHxaP3Wd9wef3HdgD61FPkAQMxSpSTK70fWZBWCbN44/fa0vK1maMvcoCDomt5agJ6zqfagRNttX01+OplC1rmwO/2YU7WRwBnumfZ1Tqn0FvOVbao4rceBfvANvzLTW9r+8k7H9tHxyorn94kLVfim9XdJiecsVxRXFcRVgjKIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X4QASGvygHXulUjMv6Qmwo6XbPY8+Mu4qPdtHQhMbc0=;
 b=W7ybAOQlZDhXEe7p5RhNm8gQxbPbGikYFek6TvhLFw7QWXEcMwDFqDX1zEVa1u1uyQNJ0K5psSMbzTIL5Maps/aYlrWw0cZc/t3JLylGClFrkJAUURYn0gwl7qhmdjlm8nQAElOJ5c/o9f1w0w7BK4lQauzi4+i0/sJ8PAv6ghNfR4h7Vw/EOgSU6yZ8QGx54Bi+M4r5lZaQTjAKwfT+YdM5/8bniAgLCjjaRrlbpjpkb+n0dUd8dJ27ixfJJus8zUXPkqEIsBi5mlcytJGED4KyFGVKE0Wz7OV+M6mGAKUkwA0/PKKXlIPE2UqerUHtjaQSVKjoUzY/VYrrrD63RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by LVUPR11MB9787.namprd11.prod.outlook.com
 (2603:10b6:408:39b::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 06:24:14 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 06:24:14 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v7 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
Thread-Topic: [PATCH v7 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
Thread-Index: AQHdiGXNVBrg/+ZfckCfpxELEm9tObdVwp4AgAAKSsA=
Date: Thu, 10 Dec 2026 06:24:14 +0000
Message-ID: <DS4PPFE901A304F089F7C0FBFD2303FBEF2E3542@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261210051705.3694851-1-suraj.kandpal@intel.com>
 <20261210051705.3694851-18-suraj.kandpal@intel.com>
 <sashiko-outbox-260273@kernel.org>
In-Reply-To: <sashiko-outbox-260273@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|LVUPR11MB9787:EE_
x-ms-office365-filtering-correlation-id: 15e1ab38-aae9-4f6c-4da9-08df5686362a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|261009223027099003|4143699003|11063799006|5023799004|6133799003|261021121427099003|3023799007;
x-microsoft-antispam-message-info: fTVCb2tfyXs9+jR7aBSE6LKrMZwdmSs7ygtagZwIOKIuno0xMf9KIx4cneisTNPi+tAbwX+OoqCsg6G9hgrp5OHefKNTADVOHz451z7KpsRPCRg+Wmw3xO20hzLN8+4onJuXHiy37wWaFakeDWue9zmpgc8sDtaXit0X3wOnxif7BX57k72jbpX1/jJVo8KkYOwCqqENQ8+oMntzDz99JroWBo0eEMiwsnkemMpFhCrK8CoPQF6HSgV8RcihG6P0APuA4kOHytr+6fHHLbGJYftQxGs89+oDYIVQ4TKTNTcOcAoLW2EP2J41Udu94MBV1n8ScAGKKA0f50CfHpz5HEighSIXuC0bsq/CpF++EofKBc5cYBdLV+uNZ9jc0y8VDV5nZwg2DO2ZIoAIc4P3sMw76zEkJRLQv9yaws9xKsq/aILEb+TZiQUtu7e7f939ISFd3w++NCsGvWpts9oVW+gxTjaCLne9NR8iK9Pff0g+Hs0WJdfWKBeoC+uTYk0E7/E1FdpXzN30VzK1G9521oE/Q41VrtuCgkOT7UVO0zqp2+/MC4ArpV9Khp43ztRIrbuRNfEv8YCF9/N1Wgl8zFDkmrMpo22yp0ByoeVgI1MFypz6crO6rAz8eCm2mdeG6OXEOKrhvyJQs6w+y3GlWtO8q50XZsSjiiM9YQANTw4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(6133799003)(261021121427099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZldsZ1M2aWtvSWhvM3Y5eFAwMjdxL1hCdjRTQVRVN0kwdnlRUTlMejNwVkVq?=
 =?utf-8?B?Y2RFRnMxdE9ET1RRbFRiSW5aTUs4eGdwYlBtOVp4a1VPQ3F6aEtkZnhPbnAv?=
 =?utf-8?B?N0U0U1JNNUhmdE5leDN4bTh5aU1nTFc1VGU0ajA5ajY2L2dxbTlhWlZnckNK?=
 =?utf-8?B?NHQyTmlwS1NpME5aQkg2RzRmbU5vVk03N2R3a3BhRjUzTTNwRTl6WHRQMmVH?=
 =?utf-8?B?aEhqMEVudXdpcVk5TnJqZU5XdHpuenJPQStYWERhTXQxbnpSY0F6SFczb01j?=
 =?utf-8?B?MWFvZXhzUEh5RS9nT3hoZ3laaFl6RStMNm4yTXlkUlZybHFjbDgrQkJKRkJP?=
 =?utf-8?B?S1hOTlhEQTJzUXN2NEtzZXRYTFYyK0syVW8zV1l6NFJTL0xZcDd4Q0Q1d3kz?=
 =?utf-8?B?RDVaeWhrK2p2Q3ZZeEdxcUo1bm5oWUpNQm1wZUIzN2U1dFNac3RLYkJiV09Y?=
 =?utf-8?B?MUhWaGFlNG9uQlRhaHpnOVdiS2pVSlBrTUhSMFpRMmpEUHlQRGN4ZzNCTWoy?=
 =?utf-8?B?ZUJNcUhEbXlmTEdUdGZzNVFqZ2U0emkrQllnWlNVK3YveE5IVG85SjBwSHBi?=
 =?utf-8?B?Vjh2aXpob2dHTHRhaVVFRFpZdHRvNGRHZ280VTNKREdIdXd6bWFqYUxCRGkw?=
 =?utf-8?B?bmdPMXhKcmp1V3hpQmUydi9nUFplaG9xTElUK1NZZlJpRU1ydnVUMTlWUnJp?=
 =?utf-8?B?dTJBb1RvSE5nbnVEMzFvTU1Vd1JNdHZjdk1HdWNNSFNid296eU1XaWpUQmxL?=
 =?utf-8?B?Q1JlMjhoUVVjS1BtaS9ZczJ5MDBVd08ydlVMOGhGU0FJZ2JMQVZyR2RRYTJw?=
 =?utf-8?B?M1o5UXVzWW0yKy9sR3Y5V1Jpb3dkeGRvdVowUnRTSnNsQ1R2SFRNcjhUNEtM?=
 =?utf-8?B?K1RXa3IrRDI2VmlTNy82cHovQWdORXRSQXgxVHp3bzdlbXA2eklTR2lYdlFK?=
 =?utf-8?B?UkxPQzVuaWZyYmZrR1paVStyUWlQNEJuYU4zNGJmdHJ5dG5KNTMzKzJOcXdn?=
 =?utf-8?B?eWc2RElWcEZjMUkzMUlaSEtlU1dCQTN6cVZDOUpUZ1p0VzF0VkdQaGJBU212?=
 =?utf-8?B?THhWdDdWY01zc1FxczlFVFJwS0VUdnVlU0N1WVBOU0hEWW03TEhTZFRidlgv?=
 =?utf-8?B?aE9MU0dTU3JXd3Y5MHo2eGZrenRMODkxc1pMaVliQ2FwYUdaK2hRTGdaSHdr?=
 =?utf-8?B?YjZPQWt2TXNPZ0dDb2FiR3R6eXZtc2VCcXZBb1c1NnFJekxCQTVHeCtPa0Jx?=
 =?utf-8?B?Uk51WjZlRElOU1MvYm9uVWJKeTdoWDNDbXo4Vk1GK3BhMmh5eWoxd2RvWHVj?=
 =?utf-8?B?ZXN4bjBjZDI5bmVhRmpzU0hjSFpZSytmMmJDeHdyLzhtM0x0ODVFQ1lUNzI4?=
 =?utf-8?B?TSt1T0FiUFRacXVvdTdYazA5MFpoWHZ0dHQybEoza3RrRG02TUk0L1d5bjQ5?=
 =?utf-8?B?REVoeGREUXRyZmt3UGdBK3VYT0ZEMkExT3VUTGVoSVBpNmpCUjVBVmljME9Y?=
 =?utf-8?B?RCt2MXYzZGw0Y21tMmVJR2NRUjd1dkxzSXFuV1Z4RkxtUHJTak92V3JpdzVK?=
 =?utf-8?B?a3JOTGd6R3VDSll3WkxxWng4N1YwMnU5Mml3dmpQY0tacFUrSzZUUEQ3bmtl?=
 =?utf-8?B?MVV5UnZNUDZ0VnBLamowU29BRXpacHRaY3dGeS8rRUF1d0RlYURpNkwyWmRT?=
 =?utf-8?B?TTVoVHdQaTdhb1J1MnVBNFNKQnM5RG03djdPQ1ZBZlFsTkdvMVRRMEpLdjg0?=
 =?utf-8?B?WW9DTUREZkRQWllwVEh6SURMN2t0dUZicGxqLzd4ODljc0dzbytSMzV2KzM3?=
 =?utf-8?B?Mm55SUNhdEIzSHMrZ3lLdVdtMWhWZXUyVFlDank4MWpFZE9EMDB0WlU1TXZo?=
 =?utf-8?B?ZGFLK2VsVnNJQStkOUhlVHMxa1ExRGJYb1N2WkwzZEFXOTkwWE5LS0kxSU1l?=
 =?utf-8?B?MElyenc5SGxVV0tENm9ycktseTIvRWt6MC9QdWhMejd3K2NpSVVsT0ptd1JF?=
 =?utf-8?B?UkRlc1EwT21WemtnaWZNd2pkZXlrZWwxMDV6ZnIxa2RmUE5sRThDblN0S3BG?=
 =?utf-8?B?UGp5aFZHY214UnlncjlqbUdEUDdGMldVNlFCSE5mMk1XQjg5aGY1bHhKMmZW?=
 =?utf-8?B?SG1rcncva2FVdzlBTjA3bU5TVitXKzNKYmtDMk8ycjJqVGNRbjlvdllQUW9u?=
 =?utf-8?B?ZFNjY2hFRnhyQVhCN2preTNRcDJKd2dpMGlWM0JaK29FVE9DZG40V0FDRjFr?=
 =?utf-8?B?RTRFS1V6aEl3NmZFbGxxdGhLY0c1a1AzN2ZpU2UvTE04eS8vOG44OHdmdkZF?=
 =?utf-8?B?UTVpMzJJbXpIYk5tTzR2V1J5WXYxZDFad1pGU1V2QUxzVzd0OHVvdz09?=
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
X-Exchange-RoutingPolicyChecked: N8aUIMd84uJrxNWHvzqKNRKTDyhmjA5GSFzyH1JjZs218+VrgJYQXBE3nxhvgL0fE0+ooGtWNv9+2Qv+z6SlgdqW75Ek+5tSTqvJKrnBv2xq3iVTPP3a4HOZieetZXLrzzgQ9Vd+SkecjAOQ9OUOMdX91g/eatlItKzb16mrjEScpm/mrjb71Nn0vUlSTlYR/HbTtbII1nVBCczdS6lF/+7fheV0/9+zNefl90vht/HFpIlhS4HoGN+mMDQYOKGVdlrWIqOJnPVC6OlviR3uh+h+wDKk44iZ5cheZZgPPb0SxU2YRxkza5h3NyRUDNdMIw0o1Q6EnYcw7uKNZvZCGA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15e1ab38-aae9-4f6c-4da9-08df5686362a
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 06:24:14.4109
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WxXjhfnrWnhmrKzjY1X12fN9Xa5SH+d2d/XpjanjztSNUPci21ORBsEMPmFwXC4ChQBy2BzgW7GRs+Fmk4RCDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR11MB9787
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMTAgRGVjZW1iZXIgMjAy
NiAxMToxNg0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjcgMTcvMTddIGRybS9pOTE1L2Rpc3Bs
YXk6IFVzZSBwaXBlbG9jayAmIGRpc2FibGUgUG9ydA0KPiBTeW5jIFBUTA0KPiANCj4gVGhhbmsg
eW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMyBwb3Rl
bnRpYWwgaXNzdWVzIHRvDQo+IGNvbnNpZGVyOg0KPiAtIFtNZWRpdW1dIGRybS9pOTE1L2Rpc3Bs
YXk6IHVucGlubmVkIFRDIG1vZGUgaW4NCj4gICBpbnRlbF90Y19wb3J0X2xpbmtfaW5fdGJ0X2Fs
dF9tb2RlKCkNCj4gLSBbTWVkaXVtXSBkcm0vaTkxNS9kaXNwbGF5OiBiZHdfdHJhbnNjb2Rlcl9t
YXN0ZXJfcmVhZG91dCgpIGlnbm9yZXMNCj4gICBwb3J0IHN5bmMgb24gUFRMDQo+IC0gW01lZGl1
bV0gZHJtL2k5MTUvZGlzcGxheTogaW50ZWxfY3gwcGxsX2NvbXBhcmVfaHdfc3RhdGUoKSBicmVh
a3MNCj4gICBDMTAvQzIwIHRpbGUgc3luYw0KPiAtLQ0KPiANCj4gY29tbWl0IDMxOTZlMGRkOGM2
MWNiMmE5NGM5ODQyNWRhMjE1MGZmY2I1ZWFlYmINCj4gQXV0aG9yOiBTdXJhaiBLYW5kcGFsIDxz
dXJhai5rYW5kcGFsQGludGVsLmNvbT4NCj4gDQo+IGRybS9pOTE1L2Rpc3BsYXk6IFVzZSBwaXBl
bG9jayAmIGRpc2FibGUgUG9ydCBTeW5jIFBUTA0KPiANCj4gVGhpcyBjb21taXQgZW5hYmxlcyB0
cmFuc2NvZGVyIHBpcGVsb2NrIGFuZCBkaXNhYmxlcyBsZWdhY3kgcG9ydCBzeW5jIG9uDQo+IERJ
U1BMQVlfVkVSIDMwIHBsYXRmb3JtcyAoUFRML1dDTCksIGFuZCBrZWVwcyBTU0MgZGlzYWJsZWQg
Zm9yIHBpcGVsb2NrLQ0KPiBjYXBhYmxlIERQIGNvbm5lY3RvcnMgaW4gdGhlIENYMCBQTEwgY29k
ZS4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50
ZWxfZGlzcGxheV9kZXZpY2UuaA0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9kaXNwbGF5X2RldmljZS5oDQo+ID4gaW5kZXggNzY5YTYzNGY1YTdlNC4uMzRhZWU5YTc3
OTEwMCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVs
X2Rpc3BsYXlfZGV2aWNlLmgNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX2Rpc3BsYXlfZGV2aWNlLmgNCj4gPiBAQCAtMTkzLDEwICsxOTMsMTAgQEAgc3RydWN0
IGludGVsX2Rpc3BsYXlfcGxhdGZvcm1zIHsNCj4gPiAgI2RlZmluZSBIQVNfT1ZFUkxBWShfX2Rp
c3BsYXkpCQkoRElTUExBWV9JTkZPKF9fZGlzcGxheSktDQo+ID5oYXNfb3ZlcmxheSkNCj4gPiAg
I2RlZmluZSBIQVNfUEVBS19CV19USFJFU0hPTEQoX19kaXNwbGF5KQ0KPiAJKERJU1BMQVlfVkVS
KF9fZGlzcGxheSkgPj0gMzApDQo+ID4gICNkZWZpbmUgSEFTX1BJUEVETUMoX19kaXNwbGF5KQkJ
KERJU1BMQVlfVkVSKF9fZGlzcGxheSkgPj0NCj4gMTIpDQo+ID4gLSNkZWZpbmUgSEFTX1BJUEVM
T0NLKF9fZGlzcGxheSkJCShESVNQTEFZX1ZFUihfX2Rpc3BsYXkpID49DQo+IDM1KQ0KPiA+ICsj
ZGVmaW5lIEhBU19QSVBFTE9DSyhfX2Rpc3BsYXkpCQkoRElTUExBWV9WRVIoX19kaXNwbGF5KSA+
PQ0KPiAzMCkNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBDYW4gVHlwZS1DIG1vZGUgY2hh
bmdlcyBiZXR3ZWVuIGF0b21pYyBjaGVjayBhbmQgY29tbWl0IGxlYXZlIHBpcGVsb2NrDQo+IGVu
YWJsZWQgYWNyb3NzIG1pc21hdGNoZWQgUExMcyBvbiBQVEwvV0NMPw0KPiANCj4gV2l0aCBIQVNf
UElQRUxPQ0soKSBlbmFibGVkIGZvciBESVNQTEFZX1ZFUiAzMCwNCj4gaW50ZWxfZGRpX2NvbXB1
dGVfY29uZmlnKCkgc25hcHNob3RzIHBpcGVfY29uZmlnLT5waXBlbG9jay50YnRfYWx0X21vZGUN
Cj4gdmlhIGludGVsX3RjX3BvcnRfbGlua19pbl90YnRfYWx0X21vZGUoKS4gIFRoYXQgaGVscGVy
IGRyb3BzIHRjLT5sb2NrIHdpdGhvdXQNCj4gdGFraW5nIGEgbGlua19yZWZjb3VudCwgbGVhdmlu
ZyB0Yy0+bW9kZSB1bnBpbm5lZCB1bnRpbCBjb21taXQuDQo+IA0KPiBtb2Rlc2V0IHRhc2sgICAg
ICAgICAgICAgICAgICAgICAga3dvcmtlciAvIEhQRA0KPiBpbnRlbF9kZGlfY29tcHV0ZV9jb25m
aWcoKQ0KPiAgIGludGVsX3RjX3BvcnRfbGlua19pbl90YnRfYWx0X21vZGUoKQ0KPiAgICAgX19p
bnRlbF90Y19wb3J0X2xvY2soKQ0KPiAgICAgbW9kZSA9IHRjLT5tb2RlDQo+ICAgICBpbnRlbF90
Y19wb3J0X3VubG9jaygpDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBkaXNj
b25uZWN0X3BoeV93b3JrDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHRj
X3BoeV9kaXNjb25uZWN0KCkNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIChU
eXBlLUMgbW9kZSBjaGFuZ2VzKQ0KPiBpbnRlbF9kZGlfcHJlX3BsbF9lbmFibGUoKQ0KPiAgIGlu
dGVsX3RjX3BvcnRfZ2V0X2xpbmsoKQ0KPiAgIGludGVsX2RkaV91cGRhdGVfYWN0aXZlX2RwbGwo
KSAgPC0tIHBpY2tzIG5ldyBEUExMIGZvciBsaXZlIHRjLT5tb2RlDQo+IGludGVsX2RkaV9lbmFi
bGVfdHJhbnNjb2Rlcl9mdW5jKCkNCj4gICBwaXBlbG9ja19jdGwyX3ZhbF9nZXQoKSAgICAgICAg
IDwtLSBlbmFibGVzIHBpcGVsb2NrIHdpdGggc3RhbGUgY2hlY2sNCj4gDQo+IEF0IGNvbW1pdCB0
aW1lLCBpbnRlbF9kZGlfdXBkYXRlX2FjdGl2ZV9kcGxsKCkgc3dpdGNoZXMgYmV0d2VlbiB0aGUg
VEJUDQo+IGFuZCBDMjAgUEhZIFBMTHMgdXNpbmcgbGl2ZSB0Yy0+bW9kZSB3aXRob3V0IHJlLWNo
ZWNraW5nDQo+IHBpcGVsb2NrLnRidF9hbHRfbW9kZS4gIGludGVsX2RkaV9lbmFibGVfdHJhbnNj
b2Rlcl9mdW5jKCkgc3RpbGwgcHJvZ3JhbXMNCj4gcGlwZWxvY2sgaW4gVFJBTlNfRERJX0ZVTkNf
Q1RMMiBmcm9tIHRoZSBzdGFsZSBjaGVjayBzdGF0ZS4NCj4gDQo+IEVuYWJsaW5nIHBpcGVsb2Nr
IGFjcm9zcyBtaXNtYXRjaGVkIFBMTHMgY2FuIGRlc3luY2hyb25pemUgdGhlIHRpbWluZw0KPiBn
ZW5lcmF0b3JzLCBjb3JydXB0IGRpc3BsYXkgb3V0cHV0LCBvciB0cmlnZ2VyIHZibGFuayB0aW1l
b3V0cyBvbiB0aGUNCj4gc2Vjb25kYXJ5IHRyYW5zY29kZXIuDQoNCmRpc2Nvbm5lY3RfcGh5X3dv
cmsgb25seSBkaXNjb25uZWN0cywgdGhlIGNvbW1pdCByZWNvbm5lY3RzIGluIHRoZSBzYW1lIHRh
cmdldCBtb2RlIGZyb20gdGhlIEhQRCBsaXZlIHN0YXR1cywgYW5kIGENCiByZWFsIGNoYW5nZSBp
cyBhIGhvdHBsdWcgdGhhdCBicmluZ3MgaXRzIG93biBtb2Rlc2V0Lg0KDQo+IA0KPiBbU2V2ZXJp
dHk6IE1lZGl1bV0NCj4gRG9lcyBlbmFibGluZyBIQVNfUElQRUxPQ0soKSBvbiBESVNQTEFZX1ZF
UiAzMCBicmVhayBoYXJkd2FyZSBzdGF0ZQ0KPiByZWFkb3V0IHdoZW4gbGVnYWN5IHBvcnQgc3lu
YyBpcyBhY3RpdmUgYWNyb3NzIGEgaGFuZG92ZXI/DQo+IA0KPiBQcmlvciBzdGFibGUga2VybmVs
cyBjYXJyeWluZyA3YjMwOGQ5ZDQ5NmQgKCJkcm0vaTkxNS9kaXNwbGF5OiBBbGxvdyBwb3J0DQo+
IHN5bmMgb24gUFRMIikgZW5hYmxlIFBPUlRfU1lOQ19NT0RFX0VOQUJMRSBvbiBQVEwuICBBZnRl
ciBhIGtkdW1wDQo+IGhhbmRvdmVyICh3aGljaCBza2lwcyBwY2lfZHJpdmVyLnNodXRkb3duKCkp
LA0KPiBiZHdfdHJhbnNjb2Rlcl9tYXN0ZXJfcmVhZG91dCgpIG9ubHkgY2hlY2tzIEdFTkxPQ0tf
RU5BQkxFIHVuZGVyDQo+IEhBU19QSVBFTE9DSygpIGFuZCBtaXNzZXMgdGhlIHBvcnQtc3luYyBn
cm91cC4NCj4gDQo+IER1cmluZyBib290IHNhbml0aXphdGlvbiAoaW50ZWxfY3J0Y19kaXNhYmxl
X25vYXRvbWljKCkpIG9yIHRoZSBmaXJzdCBtb2Rlc2V0DQo+IChpbnRlbF9jb21taXRfbW9kZXNl
dF9kaXNhYmxlcygpKSwgdGhlIHByaW1hcnkgcGlwZSBpcyB0aGVuIGRpc2FibGVkIGJlZm9yZQ0K
PiBpdHMgc2Vjb25kYXJ5IHdoaWxlIFBPUlRfU1lOQ19NT0RFX0VOQUJMRSBpcyBzdGlsbCBzZXQs
IGNhdXNpbmcNCj4gaW50ZWxfZGlzYWJsZV90cmFuc2NvZGVyKCkgdG8gdGltZSBvdXQgd2FpdGlu
ZyBmb3IgcGlwZSBvZmYuDQo+IA0KPiBPbiBhIGZhc3RzZXQgc3VjaCBhcyBpbnRlbF9pbml0aWFs
X2NvbW1pdCgpIChiZWZvcmUgRURJRCBwcm9iaW5nIHNldHMgaGFzX3RpbGUpLA0KPiBQT1JUX1NZ
TkNfTU9ERV9FTkFCTEUgc3RheXMgc3R1Y2sgaW4gaGFyZHdhcmUgYW5kDQo+IGludGVsX21vZGVz
ZXRfc3luY2VkX2NydGNzKCkgd2lsbCBub3QgaW5jbHVkZSB0aGUgc2Vjb25kYXJ5IENSVEMgd2hl
biBvbmx5DQo+IHRoZSBwcmltYXJ5IGlzIG1vZGVzZXQgb3IgZGlzYWJsZWQuDQoNClJlYm9vdCBh
bmQga2V4ZWMgcnVuIHRoZSBkcml2ZXIgc2h1dGRvd24sIHdoaWNoIGNsZWFycyBUUkFOU19ERElf
RlVOQ19DVEwyLCBhbmQgYSBrZHVtcCBjYXB0dXJlDQprZXJuZWwgaXMgbm9ybWFsbHkgdGhlIHNh
bWUgYnVpbGQgYXMgdGhlIGtlcm5lbCB0aGF0IGNyYXNoZWQNCg0KDQo+IA0KPiA+ICAjZGVmaW5l
IEhBU19QSVhFTF9OT1JNQUxJWkVSKF9fZGlzcGxheSkJKERJU1BMQVlfVkVSKF9fZGlzcGxheSkg
Pj0NCj4gMzUpDQo+ID4gICNkZWZpbmUgSEFTX1BNREVNQU5EKF9fZGlzcGxheSkJCShESVNQTEFZ
X1ZFUihfX2Rpc3BsYXkpID49DQo+IDE0KQ0KPiA+IC0jZGVmaW5lIEhBU19QT1JUX1NZTkMoX19k
aXNwbGF5KQkoSVNfRElTUExBWV9WRVIoX19kaXNwbGF5LCA5LCAzMCkpDQo+ID4gKyNkZWZpbmUg
SEFTX1BPUlRfU1lOQyhfX2Rpc3BsYXkpCShJU19ESVNQTEFZX1ZFUihfX2Rpc3BsYXksIDksIDIw
KSkNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBXaWxsIHJlcGxhY2luZyBIQVNfUE9SVF9T
WU5DKCkgd2l0aCBIQVNfUElQRUxPQ0soKSBvbiBESVNQTEFZX1ZFUiAzMA0KPiBicmVhayB0aWxl
IHN5bmNocm9uaXphdGlvbiB3aGVuIGEgZHVhbC1TU1QgRFAgbW9uaXRvciBzcGFucyBhIEMxMCBh
bmQgYSBDMjANCj4gcG9ydD8NCj4gDQo+IERJU1BMQVlfVkVSIDMwIGNvdmVycyBib3RoIFBUTCAo
UE9SVF9BIG9uIEMxMCkgYW5kIFdDTCAoUE9SVF9BIGFuZA0KPiBQT1JUX0Igb24gQzEwLCBwbHVz
IHR3byBDMjAgVHlwZS1DIHBvcnRzKSwgYW5kIF9pbnRlbF9kcF9pc19wb3J0X2VkcCgpDQo+IGFs
bG93cyBWQlQgdG8gY29uZmlndXJlIHRob3NlIEMxMCBwb3J0cyBhcyBleHRlcm5hbCBEUC4NCj4g
DQo+IFVuZGVyIEhBU19QSVBFTE9DSygpLCBpbnRlbF9kZGlfcG9ydF9zeW5jX3RyYW5zY29kZXJf
bWFzaygpIGNhbGxzDQo+IGludGVsX3BpcGVsb2NrX2NvbXBhdGlibGUoKSAtPiBpbnRlbF9jeDBw
bGxfY29tcGFyZV9od19zdGF0ZSgpLCB3aGljaA0KPiB1bmNvbmRpdGlvbmFsbHkgcmV0dXJucyBm
YWxzZSB3aGVuZXZlciBhLT51c2VfYzEwICE9IGItPnVzZV9jMTAuDQo+IA0KPiBNaXhlZCBDMTAv
QzIwIHRpbGVzIHRoYXQgcHJldmlvdXNseSBzeW5jZWQgdW5kZXIgSEFTX1BPUlRfU1lOQygpIGNh
biBubw0KPiBsb25nZXIgZm9ybSBhIHN5bmMgZ3JvdXAgYW5kIHdpbGwgcnVuIHVuc3luY2hyb25p
emVkLCByZS1pbnRyb2R1Y2luZyB0aGUgcGVyLQ0KPiB0aWxlIHZlcnRpY2FsIHNoaWZ0IGFuZCB3
cmFwcGluZyBjb3JydXB0aW9uIGZpeGVkIGJ5IDdiMzA4ZDlkNDk2ZA0KPiAoImRybS9pOTE1L2Rp
c3BsYXk6IEFsbG93IHBvcnQgc3luYyBvbiBQVEwiKS4NCj4gDQo+IEVpdGhlciBpbnRlbF9jeDBw
bGxfY29tcGFyZV9od19zdGF0ZSgpIHNob3VsZCBhY2NlcHQgbWF0Y2hpbmcgbm9uLVNTQw0KPiBj
bG9ja3MgYWNyb3NzIEMxMCBhbmQgQzIwIGlmIGhhcmR3YXJlIHN1cHBvcnRzIHBpcGVsb2NraW5n
IHRoZW0sIG9yIHBvcnQgc3luYw0KPiBzaG91bGQgcmVtYWluIGF2YWlsYWJsZSBmb3IgbWl4ZWQg
QzEwL0MyMCBjb25maWd1cmF0aW9ucy4NCg0KQzEwIFBIWXMgb24gUFRMIGFuZCBXQ0wgYXJlIGVE
UC1vbmx5LCBhbmQgQnNwZWMgNzM1MjEgcmVxdWlyZXMgaWRlbnRpY2FsIFBMTHMgZm9yIHBpcGVs
b2NrIGFueXdheS4NCg0KUmVnYXJkcywNClN1cmFqIEthbmRwYWwNCg0KPiANCj4gLS0NCj4gU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEw
MDUxNzA1LjM2OTQ4NTEtDQo+IDEtc3VyYWoua2FuZHBhbEBpbnRlbC5jb20/cGFydD0xNw0K
