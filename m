Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796787310;
	b=cIUz/Or5j72BYEGVCGN/T7W0erJMD9nM2U+/bl/QvwaEA9PgMhh3AG49delABRDfO8+3
	 /ObwwCobDBAXUjFIzhVWYj+FOa+s92qc1zuSItLFvhjt592af2ZHENjd+H8aEc5i8apyW
	 wCoFJ0DQjymaHGEPrTTyEQ3goCSjbpPjoqWnnvSRKAuVKBJv+rB4RxhzYR1xpg3L8b/of
	 /F6Twf1jiEgoUrJl1UhhhCWdUZ4NpmrlJiuD8QWBR15bgbfRbLRsIWMHfu/3t38jJXduK
	 5A4uMkOsIJjDYmYwhtA2grh4gAnsKk7RAXCMT2CMl1KTeD6GLLJFk5V/w0hy4CCbjug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787310;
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
	bh=7SgWqw0+QmpGjAIoNB3HqBzxEqEEh9FTPP+Y8uNF0Gs=;
	b=NDwVVQ2yrktjiqKkQXIH4NzV5yud/ecLPrPxGcRCiMBSPHJ8g12HDDoP6J3myebvycj9
	 dp5gYbdVQUWwpCQXgHqr+BtRjCdU/BQnQevTPau/AS3CjEGGIsDbDroldnR4TVdfe0kU9
	 uJMu71JSW2fmmlP56Geolb6yOn3cO+v7LaobVJpipB7bLe1hQgEBBChldYRGdcUIrIjCR
	 3KxtF8A1ijlPxFmmqxAMzsTqAQ/Ae/nua58F7FK9q/MBEIawrtW1oyO92GmayeB4fvzsT
	 epb5EdR7zNySUrHjIWhyZdiR5EjrESUT8qQSZA4gWqu56tEHb6Z2f7xb+vnytxbeLWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dY4xFQ53;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0C6606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 03:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F0C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dY4xFQ53
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796787311; x=1828323311;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=7SgWqw0+QmpGjAIoNB3HqBzxEqEEh9FTPP+Y8uNF0Gs=;
  b=dY4xFQ53eMW4m7nC0b+s9GsNsO6w7lmVg/6cdwrttS41oWfX/hHy3bQ1
   hdpb0ji6chTxk6tnSZdj0Xm+EEvYpYVK+PT4qZTHGYBFpUsHlPqyTCyiu
   w0FCF24BbOfNWM2+uvpnT2WLYbbcg7Je5xJHXWBD36dZEmbZ1pnYHZ4Y7
   eQVPsH5Tp3iThbWyXTZo9B7EN1Dyc60klpzy//YMCnSq2XQ3Ll6Pr93zv
   69lF7o5FAOPJlVmb+jyR0GNqmF0rh2kn/q0ymPdNZg1sLyedLrEG6vdt8
   YY9pNMFnRvTgp3sYjmURoBHPpZ79fY4h7+MqCy5ti8xUu61UfiWpJYdfK
   A==;
X-CSE-ConnectionGUID: /oQWie1xQ5WpUqWls1zZ0A==
X-CSE-MsgGUID: Rr2rC+q1TGW7fpKx5Xez2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5647552"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5647552"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 19:35:10 -0800
X-CSE-ConnectionGUID: +3DhmBDBSFuV1IV2l4cK5Q==
X-CSE-MsgGUID: WUmpG7pXQE+RW0omraqaOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14975970"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 19:35:08 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 19:35:08 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 19:35:08 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.18) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 19:35:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v+QESmBFpuDv8oBHgwgqBLJ1SpwrfczXqARssisc0n1gzhk9fy1oVamSck7wRB+4dECh2R0hTIPtdERuLIdzpVCF4BRJO/G1x8DwfMg09EWeqsjmPPIoprVz37MNdWCWAS1c3lvFvhyWEJm/Ct67L6VljfUsdpa52y3IWobzQcDvLBg0oEfMAe5H4+q6K3Soqlp27EdY3jA5IclBcdz69d6/bhfzkjgxkD0O44D7hQZULZVrtIrmMI+pkstEo4zdSVFhx0jMNj7CicPGSMWyI8NikmtROPX5Kf2jIRlZwmh3gcQw53qSeqwMLupdt8d2VJkEJtq8OQHOgV9grDoT7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7SgWqw0+QmpGjAIoNB3HqBzxEqEEh9FTPP+Y8uNF0Gs=;
 b=j/oH2L/b/XIWVXt93Xg/R39WWu99pT9j8aiDZ9kbgQiXQ4woT6MD2P8PEFddKPAEIY/4ZFk3+y6ayHiq8/3I4h37Kdizp8LxXD5ClzGIFm5nwFOq2wgxpJw252wVOAfFlqmGu9DzvgxsCgIYoFOBdzrPP+MzaamoR4jECATqSkPxn8xgrvOw9OI/ApTZzupv35A8QF3KAbUkBF33yohwvKWBL5sf8E1iWNsm8WooQ64Z+ZBT867uHeq75v9N7BqX346v/NAvv3m+zoGL1qlRKr995PvNCBVt/PlQhona3ruPJXYEgFjn/jbHP5eVk5Y4wcnrAsl4OFFJgW5gqts6NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SN7PR11MB8042.namprd11.prod.outlook.com
 (2603:10b6:806:2ed::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 03:35:03 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 03:35:02 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: RE: [PATCH v3 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
Thread-Topic: [PATCH v3 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
Thread-Index: AQHdh4i1BbEC2w3z10umXAiBVjFQzrdUCTyAgAADjWA=
Date: Wed, 9 Dec 2026 03:35:02 +0000
Message-ID: <DS4PPFE901A304F18812480E9CD6DAF6934E3552@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
 <20261209025429.2998691-13-suraj.kandpal@intel.com>
 <sashiko-outbox-257968@kernel.org>
In-Reply-To: <sashiko-outbox-257968@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SN7PR11MB8042:EE_
x-ms-office365-filtering-correlation-id: 88478f20-074c-469d-e05b-08df55a568ce
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|22082099003|18002099003|10067099003|56012099006|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info: a9waIPHw5HgcHejXScj5O86GHKwZ7Re0yqaqyyuS6fWevJ9RZOazSQiHeV0dY86+z4p7GyZxVmXALjxd06MxsZlLtWVGNmipjLDgOL0nwz/wDecYIhJ2hfUh0+50Wi/7dyzvbNRYRCTxCKMA/2+iORcDKK87pG2yQUa73i75qyfR3KLODP7F7+6IvTkeRMkbMsytxiabm8GV4gh63+GpVPLnYR6RncRPu5Qdi232+/FAu+K4zUSaY0E6F7DBXlWsGwL5MXpchdi8QlzBFHwN+dv2ab0YTmLIi6PEg2CDX8n2UDdfI4IKb7HVMJu7T0Ush9wTgHfOAPoPHFMJ2UqzTVuuPOs+ZTZw+ZnrrtPV1IqXGgz+NN3ZjpVfnOqUrQSFgsmCEgXMkg9z5V0xR98Z8cdXtbzbDkZY8bzL5CFXQpWnq2Fi73MqFEkFVnTVGxSJsPnIH8GkhREOSju5MSlKpdk++1LJBpgR5Mc1rj6jtjfB23TQQR1amVLv0bLmSjapOOpajz3B/+7ZMsmAWzjIqtubB9QjoxawdszyVifIjJOYkigjHxfHuH+FM1vACcGXIxne3Fs+zzjMsQ8W8JmfCzVY6967WEKlaQKQkga5KVRQvmbaF8mlgOqur8hY/Xjng7TGFaavsMFGP0fGFAGRjCmbWHIJKo15drmCVxdJX48=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ODV5OEw0bmZoYzUzVjBLWXF3VVhFNWlmSmV0OFdkT2k3MlBNc3dRNHYwTk1C?=
 =?utf-8?B?V3hCV2RHY0J6cGNSbEwwRE5uWmNmZGYwTkVrcjhMQ0V2Q014ZU1FZFZuUFcy?=
 =?utf-8?B?MDNCYVc1MERFWkxNTHpIWnF1djJzNmJQeDRpeldqSEw0VVltelZjYndsU3lU?=
 =?utf-8?B?NktranovaGprVFB5aDF4bWR6dmNTMjNGUkNjUkpFbGIvUE9CbktPa0FCVnpB?=
 =?utf-8?B?ZkUxZ2lPdk5xdkZtMnVuWG5lVFlxVjExQnJVZld4eENRWGE4NWpNbDNsSGZK?=
 =?utf-8?B?NEhnNHpjU0dGYjh2NS9jYXZxcENyUlNlYk5OU0k1dHM3enE3QWhlcUhxVHY5?=
 =?utf-8?B?YWJJR1ZkTXZqWEJhNC9qTDhHZWlkUkpONUFEK1I4VkZoa202K05hUnZycjVq?=
 =?utf-8?B?YTZZUWJqTnNGdXhlUEpzNDA1REN0Nm5oMHlEV2xrc3dUSG5Iamp1eW5oZlE5?=
 =?utf-8?B?by8zKy9JNUE4ejVXKzVWQiszWUQvb2FOUnlsTTA5MmY1R1FaR2oyNEhiSTRx?=
 =?utf-8?B?TnIvWTdlYkViODNjQVlVRmEySFlPalVoc3h0MWpqVEV1RUFIZUIrQXdYN29v?=
 =?utf-8?B?ckt5c3kzV3cyQ1NJZExGbzFtSGtRU1krMjJLT1lObFdQdFFTM2xPYUxyYXJ3?=
 =?utf-8?B?T2U4Ym96b0R5eWV0NUg4ekZWRzV4SVp1Yk5ORzd1TUhla2NRYjFsbmtLc3dS?=
 =?utf-8?B?Q25oS1I3ZXJ2aWtHMFhTbkloSEJwU2NUTlBYU29LZXBGNXNRWlBpejVaZDJt?=
 =?utf-8?B?elRYWHhQeFV3QTFPd2l1Nis0U2JaK0gzVTYvQm9ZYU5mQVRXVlkvYnQySkg3?=
 =?utf-8?B?RkRpRHkycFpNT2pLZmVlZUxnc3h1U3BrWDNWYmNiOGozblJuZE1mdi8wYklK?=
 =?utf-8?B?SUtsU2NqbnkyWlRYbVErU3hMWnorUkdyL0ViQ05aSHhUL1c5U1U5bjNSQndD?=
 =?utf-8?B?TjJVT2E1OWxoOURSaTNSQXYrc0hhUUZuRmc2T1pSVWs2QzJvMEhYejdGNUM5?=
 =?utf-8?B?T2NWNlM1ekN5VU45S2VEaXgwODJYSG5ud042VGpUNFZFSUxnRTlITVNQNFJk?=
 =?utf-8?B?N3kxNjZRaGhpQTZGOUdKcjZuWnNXZFVSVzN4N1dHYm1LVlhZU1pLYTVjKzI5?=
 =?utf-8?B?a280MDczeEd4aG9zT291MzNLdDBxQ1FpeSs4OEJ1S3NkNjJlM29qQTY0SnV0?=
 =?utf-8?B?VE5SRGhoY0VWK1A4bXBNMDluVXFlYkJwcmNGbGlqc3VaNnR3bURWM0VvbUM0?=
 =?utf-8?B?eDR5QXBxY1NJYXZsczJjemdiQ1o5ZndKNXJCeWhpcUJQNHE2V2ZnSUhzL0Iw?=
 =?utf-8?B?aW5odmp0d2NKWHRPSFNkQTdNV2o2aHlyaGMvYWZrWXc2dTVWSVRoeHJUcWZo?=
 =?utf-8?B?SVNLaHhzUk9MaHdrYzVNcXFiNnhDVUYycW5SaS9GTlpMRFlxeXRhV3g1VDEy?=
 =?utf-8?B?aHcxUW92M21lYW5UZ2JhUTF4aWwvWVVaeHNwOHFHWlBjWkFFWUZJL0I2SXlo?=
 =?utf-8?B?NmlkVEY5SUtRNXFDdGFXUklGY3RaTUM2dDhiV1lZQko2TVBBSURrZVFKZUhl?=
 =?utf-8?B?cEVUYk1mMWFZNzF4dStrQXltcjNSTFptWU1rL1NaVWRWZkJSbXVGVzJpeWY0?=
 =?utf-8?B?MWd3VjhnbnBDK2lOb2hEVXhoYTA4Ykt1aTA5N2ZxVFpTaUMyQXVhMjhTRC9a?=
 =?utf-8?B?QjROUE5mL1hPc1Nyb0NKbTQwUFZ2MWllZktDNFJGYm14ZUp4VWtkUVE2Z2Ev?=
 =?utf-8?B?ZVB6eEtpcmRnL1IyUU5leWdGU2dPU1o4TE1PMDVCVVRCVGdFNE9NTkMrTzlL?=
 =?utf-8?B?T015MUR6d2JtWUNpMWdWU0FJSCtnZkp0Z2lCTWpEU2EycE5DaXVWc0pQeVVM?=
 =?utf-8?B?TFBzdTkzbEI3bVhWNmpVQTFGRTJkUDE2TGFaM3oxcnpRVXduK3RoZE5KYmNQ?=
 =?utf-8?B?N2IzQ1NXTmNqaUIvK3NTazFlU2RYM2hHSUltZFFyYWg4ZENMaXc1UFYxZVJV?=
 =?utf-8?B?NEoyUGtUTEk0MEZJbUxGRi9QdnNvQmViYVNRZElqN2xNNmZybHh1T2J5ando?=
 =?utf-8?B?bHVGN3FRZnpUdHo4Nm5yNEU2akJrUG9pRlcyT3NSWW8rMU9rQVRUeEt1QlhL?=
 =?utf-8?B?RG82Q25hUTNXUGhzSlRuMkpFUlgyNkhZeThtZUswaVZIQzVHU0x4dmRVbkIr?=
 =?utf-8?B?OU5rZjM2WHhYKzJQWmlFdzU2UU94d250WVFEcFVsN29CRWs3TjVTVkpweGRO?=
 =?utf-8?B?S21YWDhNNGlkQ0lpZEYyYWRHeENWbUVoZEZXTTZVNVNTdHQvaGFGMEV4L0tF?=
 =?utf-8?B?Szg4byszWjM2T2ZoU3h5ajF6S09wR3BuTXI0UzZVOUlMRU1XNERUUT09?=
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
X-Exchange-RoutingPolicyChecked: f3QiSZz6H9/27w05O5MauYg4yIUEDq84VO7ZIctNmLtMgr1nW0/c9JxO12pFQjmci2pVk/UdAoFjytqOYJnxGA1GVEy/NdedTyq+RxhIRF0TMKwB2kkbRK6pWL9IoRRTsV4nL0P/WOVArdjB/IuwdYGdQt79aPh67PUQm/0oYgO1VaJqAMR+kdS1XdaW+gUXM5Kh6oxjq+dRUKzTdi3gbynvk5d3/+CtuHbdY+Wgt/jIa4hrCwRTzgEXLPTCdnf2yR11TuMU1L0ZU1xPGScN/jZerYJEAgtfcoFP4599rmpTlTvvrdQO+vPBqO0ybFMTA3BXEJb43OkoV97CCAZ0fg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88478f20-074c-469d-e05b-08df55a568ce
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 03:35:02.5739
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HdJmrSp7PonBMt4Icfb0r85CAmYg3yhKFstwMX7YbIdvSDZ/icxktvgsoiJWjINdr4d+0qapR8ZAF7z1gy7oqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8042
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMDkgRGVjZW1iZXIgMjAy
NiAwODo1MA0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjMgMTIvMTddIGRybS9pOTE1L3BpcGVs
b2NrOiBDb21wdXRlIHBpcGVsb2NrIGdyb3Vwcw0KPiBmb3IgRFAgdGlsZWQgZGlzcGxheXMNCj4g
DQo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZv
dW5kIDIgcG90ZW50aWFsIGlzc3VlcyB0bw0KPiBjb25zaWRlcjoNCj4gLSBbSGlnaF0gZHJtL2k5
MTUvcGlwZWxvY2s6IGludGVsX3BpcGVsb2NrX2NvbXBhdGlibGUoKSBtaXNzZXMgVEJUIFBMTA0K
PiAgIG1pc21hdGNoDQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvcHNyOiBkaXNhYmxpbmcgUGFuZWwg
UmVwbGF5IGZvciBwaXBlbG9jayBsZWF2ZXMNCj4gICBzdGFsZSBWU0MgU0RQDQo+IC0tDQo+IA0K
PiBjb21taXQgZjI1MmFhY2MxMTcxZDEzMjViMmRmZDA5ZjNkZWU3YjIyNGUyNGU0NA0KPiBBdXRo
b3I6IFN1cmFqIEthbmRwYWwgPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPg0KPiANCj4gZHJtL2k5
MTUvcGlwZWxvY2s6IENvbXB1dGUgcGlwZWxvY2sgZ3JvdXBzIGZvciBEUCB0aWxlZCBkaXNwbGF5
cw0KPiANCj4gVGhpcyBjb21taXQgZW5hYmxlcyBwaXBlbG9jayBzeW5jIGdyb3VwIGNvbXB1dGF0
aW9uIGZvciB0aWxlZCBEUCBkaXNwbGF5cyBvbg0KPiBwbGF0Zm9ybXMgd2l0aCBIQVNfUElQRUxP
Q0soKSwgYWRkaW5nIGNvbXBhdGliaWxpdHkgY2hlY2tzIGFuZCB0aW1pbmcNCj4gZ2VuZXJhdG9y
IHN0YXJ0IGRlbGF5IGNhbGN1bGF0aW9uLiAgSXQgYWxzbyBtb3ZlcyBEUCBsYXRlIGNvbmZpZyBh
ZnRlciBzeW5jIGdyb3VwDQo+IGNvbXB1dGF0aW9uIHNvIFBTUiwgUGFuZWwgUmVwbGF5LCBhbmQg
TE9CRiBjYW4gYmUgZGlzYWJsZWQgZm9yIHBpcGVsb2NrZWQNCj4gQ1JUQ3MuDQo+IA0KPiA+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3BpcGVsb2NrLmMN
Cj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcGlwZWxvY2suYw0KPiA+
IGluZGV4IDUxZGNhNzEyYzA0YWEuLmY1ODRhNTk5NmY1NTggMTAwNjQ0DQo+ID4gLS0tIGEvZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9waXBlbG9jay5jDQo+ID4gKysrIGIvZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9waXBlbG9jay5jDQo+IA0KPiBbIC4uLiBd
DQo+IA0KPiA+ICtib29sIGludGVsX3BpcGVsb2NrX2NvbXBhdGlibGUoY29uc3Qgc3RydWN0IGlu
dGVsX2NydGNfc3RhdGUgKmNydGNfc3RhdGUxLA0KPiA+ICsJCQkgICAgICAgY29uc3Qgc3RydWN0
IGludGVsX2NydGNfc3RhdGUgKmNydGNfc3RhdGUyKSB7DQo+ID4gKwlzdHJ1Y3QgaW50ZWxfZGlz
cGxheSAqZGlzcGxheSA9IHRvX2ludGVsX2Rpc3BsYXkoY3J0Y19zdGF0ZTEpOw0KPiA+ICsNCj4g
PiArCXJldHVybiBjcnRjX3N0YXRlMS0+cGlwZV9icHAgPT0gY3J0Y19zdGF0ZTItPnBpcGVfYnBw
ICYmDQo+ID4gKwkJY3J0Y19zdGF0ZTEtPnNldF9jb250ZXh0X2xhdGVuY3kgPT0gY3J0Y19zdGF0
ZTItDQo+ID5zZXRfY29udGV4dF9sYXRlbmN5ICYmDQo+ID4gKwkJY3J0Y19zdGF0ZTEtPnZyci5l
bmFibGUgPT0gY3J0Y19zdGF0ZTItPnZyci5lbmFibGUgJiYNCj4gPiArCQljcnRjX3N0YXRlMS0+
dnJyLnZtaW4gPT0gY3J0Y19zdGF0ZTItPnZyci52bWluICYmDQo+ID4gKwkJY3J0Y19zdGF0ZTEt
PnZyci52bWF4ID09IGNydGNfc3RhdGUyLT52cnIudm1heCAmJg0KPiA+ICsJCWNydGNfc3RhdGUx
LT52cnIuZmxpcGxpbmUgPT0gY3J0Y19zdGF0ZTItPnZyci5mbGlwbGluZSAmJg0KPiA+ICsJCWNy
dGNfc3RhdGUxLT52cnIuZ3VhcmRiYW5kID09IGNydGNfc3RhdGUyLT52cnIuZ3VhcmRiYW5kICYm
DQo+ID4gKwkJY3J0Y19zdGF0ZTEtPmluZm9mcmFtZXMuZW5hYmxlID09IGNydGNfc3RhdGUyLQ0K
PiA+aW5mb2ZyYW1lcy5lbmFibGUgJiYNCj4gPiArCQlpbnRlbF9kcGxsX2NvbXBhcmVfaHdfc3Rh
dGUoZGlzcGxheSwgJmNydGNfc3RhdGUxLQ0KPiA+ZHBsbF9od19zdGF0ZSwNCj4gPiArCQkJCQkg
ICAgJmNydGNfc3RhdGUyLT5kcGxsX2h3X3N0YXRlKTsgfQ0KPiANCj4gW1NldmVyaXR5OiBIaWdo
XQ0KPiBDYW4gaW50ZWxfZHBsbF9jb21wYXJlX2h3X3N0YXRlKCkgbWlzcyBhIFRodW5kZXJib2x0
IHZzIG5hdGl2ZS9EUC1hbHQgUExMDQo+IG1pc21hdGNoIGJldHdlZW4gdGlsZXM/DQo+IA0KPiBP
biBYZTNwX0xQRCwgeGUzcGxwZF9jb21wYXJlX2h3X3N0YXRlKCkgZGVsZWdhdGVzIHRvDQo+IGlu
dGVsX2x0X3BoeV9wbGxfY29tcGFyZV9od19zdGF0ZSgpLCB3aGljaCB0cmVhdHMgdGJ0X21vZGUg
YXMgYSB3aWxkY2FyZDoNCj4gDQo+IGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
bHRfcGh5LmM6aW50ZWxfbHRfcGh5X3BsbF9jb21wYXJlX2h3X3N0DQo+IGF0ZSgpIHsNCj4gCWlm
IChhLT50YnRfbW9kZSB8fCBiLT50YnRfbW9kZSkNCj4gCQlyZXR1cm4gdHJ1ZTsNCj4gICAgIC4u
Lg0KPiB9DQo+IA0KPiBDb21wYXJpbmcgYSBUQlQtbW9kZSB0aWxlIGFnYWluc3QgYSBuYXRpdmUg
b3IgRFAtYWx0IExUIFBIWSB0aWxlIHRoZXJlZm9yZQ0KPiByZXR1cm5zIHRydWUgYW5kIHBsYWNl
cyB0aGVtIGluIHRoZSBzYW1lIHBpcGVsb2NrIGdyb3VwIGRlc3BpdGUgdXNpbmcNCj4gZGlmZmVy
ZW50IFBMTHMsIHJpc2tpbmcgdGltaW5nIGdlbmVyYXRvciBsb2NrIGZhaWx1cmUgb3IgdmJsYW5r
IHRpbWVvdXRzLg0KPiANCj4gV2l0aCB0aHJlZSBvciBtb3JlIHRpbGVzIHdoZXJlIGEgVEJUIHRp
bGUgbWF0Y2hlcyB0d28gaW5jb21wYXRpYmxlIG5vbi1UQlQNCj4gdGlsZXMsIHRoaXMgd2lsZGNh
cmQgYWxzbyBicmVha3MgdHJhbnNpdGl2aXR5IGFuZCBwcm9kdWNlcyBhc3ltbWV0cmljDQo+IHN5
bmNfcHJpbWFyeV90cmFuc2NvZGVyIGFuZCBzeW5jX3NlY29uZGFyaWVzX21hc2sgYXNzaWdubWVu
dHMuDQo+IA0KPiBJbiBhZGRpdGlvbiwgaW50ZWxfcGlwZWxvY2tfY29tcGF0aWJsZSgpIHJ1bnMg
YmVmb3JlDQo+IGludGVsX2RkaV91cGRhdGVfYWN0aXZlX2RwbGwoKSBzZWxlY3RzIHRoZSBsaXZl
IFR5cGUtQyBEUExMIGF0IGNvbW1pdCB0aW1lLg0KPiBPbiBhbiBpbml0aWFsIG1vZGVzZXQgZnJv
bSBvZmYsIHhlM3BscGRfY29tcHV0ZV90Y19waHlfZHBsbHMoKSBwcm92aXNpb25hbGx5DQo+IGxv
YWRzIElDTF9QT1JUX0RQTExfTUdfUEhZLCBzbyBhIFRCVCB0aWxlIGpvaW5zIHRoZSBncm91cCBi
ZWZvcmUgc3dpdGNoaW5nLg0KPiANCg0KUmlnaHQsIHRoZSBMVCBQSFkgY29tcGFyZSB0cmVhdHMg
VEJUIGFzIGEgd2lsZGNhcmQsIGFuZCBhdCBjb21wdXRlIHRpbWUgdGhlIFR5cGUtQyBQTEwgc3Rh
dGUgaXMgb25seSBwcm92aXNpb25hbCwgc28gYSBUQlQtYWx0IHRpbGUgY2FuJ3QgYmUgdG9sZCBh
cGFydCBmcm9tIGEgRFAtYWx0IG9uZS4gDQpJJ2xsIG1ha2UgdGhlIFR5cGUtQyBtb2RlIHBhcnQg
b2YgaW50ZWxfcGlwZWxvY2tfY29tcGF0aWJsZSgpLCBzbyB0aWxlcyBvbmx5IGdldCBncm91cGVk
IHdoZW4gdGhleSBhcmUgYm90aCBpbiBUQlQtYWx0IG1vZGUsDQpzaGFyaW5nIHRoZSBUQlQgUExM
LCBvciBib3RoIG5vdC4gDQoNCj4gWyAuLi4gXQ0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiA+IGIvZHJpdmVycy9ncHUvZHJt
L2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiA+IGluZGV4IGQzYzdkMThmZWZmNDYuLjQ4M2E0
YmQyOWQ0YjYgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9wc3IuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
cHNyLmMNCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gQEAgLTQ3MjYsNiArNDcyNywxNiBAQCB2b2lk
IGludGVsX3Bzcl9jb21wdXRlX2NvbmZpZ19sYXRlKHN0cnVjdA0KPiBpbnRlbF9kcCAqaW50ZWxf
ZHAsDQo+ID4gIAlpbnQgdmJsYW5rID0gaW50ZWxfY3J0Y192YmxhbmtfbGVuZ3RoKGNydGNfc3Rh
dGUpOw0KPiA+ICAJaW50IHdha2VfbGluZXM7DQo+ID4NCj4gPiArCWlmIChpbnRlbF9waXBlbG9j
a19lbmFibGVkKGNydGNfc3RhdGUpICYmDQo+ID4gKwkgICAgKGNydGNfc3RhdGUtPmhhc19wc3Ig
fHwgY3J0Y19zdGF0ZS0+aGFzX3BhbmVsX3JlcGxheSkpIHsNCj4gPiArCQlkcm1fZGJnX2ttcyhk
aXNwbGF5LT5kcm0sICJQU1IgY29uZGl0aW9uIGZhaWxlZDogVGlsZWQNCj4gZGlzcGxheSB3aXRo
IHBpcGVsb2NrXG4iKTsNCj4gPiArCQljcnRjX3N0YXRlLT5oYXNfcHNyID0gZmFsc2U7DQo+ID4g
KwkJY3J0Y19zdGF0ZS0+aGFzX3BhbmVsX3JlcGxheSA9IGZhbHNlOw0KPiA+ICsJCWNydGNfc3Rh
dGUtPmhhc19zZWxfdXBkYXRlID0gZmFsc2U7DQo+ID4gKwkJY3J0Y19zdGF0ZS0+ZW5hYmxlX3Bz
cjJfc3VfcmVnaW9uX2V0ID0gZmFsc2U7DQo+ID4gKwkJY3J0Y19zdGF0ZS0+ZW5hYmxlX3BzcjJf
c2VsX2ZldGNoID0gZmFsc2U7DQo+ID4gKwl9DQo+ID4gKw0KPiA+ICAJaWYgKGludGVsX3Bzcl9u
ZWVkc19hbHBtX2F1eF9sZXNzKGludGVsX2RwLCBjcnRjX3N0YXRlKSkNCj4gDQo+IFtTZXZlcml0
eTogTWVkaXVtXQ0KPiBEb2VzIGRpc2FibGluZyBQYW5lbCBSZXBsYXkgaGVyZSBsZWF2ZSBzdGFs
ZSBWU0MgU0RQIHN0YXRlIGluIGNydGNfc3RhdGUtDQo+ID5pbmZvZnJhbWVzPw0KPiANCj4gT24g
YSBEUCAyLjAgUGFuZWwgUmVwbGF5LWNhcGFibGUgdGlsZWQgZGlzcGxheSwgaW50ZWxfZHBfY29t
cHV0ZV92c2Nfc2RwKCkNCj4gYWxyZWFkeSBzZXQgRFBfU0RQX1ZTQyBpbiBjcnRjX3N0YXRlLT5p
bmZvZnJhbWVzLmVuYWJsZSB3aXRoIFBhbmVsIFJlcGxheQ0KPiBWU0MgcmV2aXNpb24gMHg2IChv
ciAweDcgd2l0aCBjb2xvcmltZXRyeSkuICBXaXRob3V0IGNsZWFyaW5nIG9yIHJlY29tcHV0aW5n
DQo+IGl0LCBpbnRlbF9kcF9zZXRfaW5mb2ZyYW1lcygpIHN0aWxsIGVuYWJsZXMgVklERU9fRElQ
X0VOQUJMRV9WU0NfSFNXLg0KPiANCj4gSW1tZWRpYXRlbHkgYWZ0ZXJ3YXJkLCBpbnRlbF9kcF9z
ZHBfY29tcHV0ZV9jb25maWdfbGF0ZSgpIHN0aWxsIGVuZm9yY2VzDQo+IFZTQyBTRFAgZ3VhcmRi
YW5kIGxpbmVzIGZvciB0aGUgc3RhbGUgRFBfU0RQX1ZTQyBiaXQgYW5kIGNhbiBzcHVyaW91c2x5
DQo+IHJlamVjdCB2YWxpZCBtb2RlcyB3aXRoIC1FSU5WQUwuDQo+IA0KPiBCZWNhdXNlIGludGVs
X3BpcGVsb2NrX2NvbXBhdGlibGUoKSBjb21wYXJlcyBpbmZvZnJhbWVzLmVuYWJsZSBiZWZvcmUg
dGhpcw0KPiBydW5zLCBQYW5lbCBSZXBsYXkgZW5hYmxlZCBvbiBvbmx5IG9uZSB0aWxlIGJsb2Nr
cyBwaXBlbG9jayBvdmVyIGEgVlNDIFNEUA0KPiB0aGF0IHdvdWxkIGJlIGRpc2FibGVkIGFueXdh
eS4gIENsZWFyaW5nIGluZm9mcmFtZXMuZW5hYmxlIGhlcmUgd291bGQgYWxzbw0KPiBtdXRhdGUg
b25lIENSVEMgYmVmb3JlIHRoZSBuZXh0IENSVEMgY2hlY2tzIGludGVsX3BpcGVsb2NrX2NvbXBh
dGlibGUoKS4NCg0KVGhlIFZTQyBTRFAgc3RheXMgZW5hYmxlZCwgdGhlIHNhbWUgYXMgd2hlbiBp
bnRlbF9wc3JfY29tcHV0ZV9jb25maWdfbGF0ZSgpIGFscmVhZHkgdHVybnMgcGFuZWwgcmVwbGF5
IG9mZiBmb3IgdGhlIHdha2UgbGluZXMsIGFuZCB0aGUgc2luayBpZ25vcmVzIHRoZSBQUiBmaWVs
ZHMgc2luY2UNClBSIGlzbid0IGVuYWJsZWQgaW4gaXRzIERQQ0QuIEl0IGRvZXNuJ3QgYWRkIGFu
IC1FSU5WQUw6IHRoZSBndWFyZGJhbmQgd2FzIGNvbXB1dGVkIHdpdGggdGhlIHNhbWUgVlNDIFNE
UCBlbmFibGVkIChpbnRlbF9kcF9zZHBfbWluX2d1YXJkYmFuZCgpDQogaW4gdGhlIG9wdGltaXpl
ZCBndWFyZGJhbmQpLCB0aGUgZ3JvdXAgZXF1YWxpemF0aW9uIG9ubHkgcmFpc2VzIGl0LCBhbmQg
aW5mb2ZyYW1lcyBhcmVuJ3QgY2hhbmdlZCBoZXJlLg0KVGlsZXMgcmVwb3J0aW5nIGRpZmZlcmVu
dCBwYW5lbCByZXBsYXkgY2FwcyB3b3VsZCBpbmRlZWQgbm90IGJlIGdyb3VwZWQsIGJ1dCB0aWxl
cyBvZiB0aGUgc2FtZSBtb25pdG9yIHJlcG9ydCB0aGUgc2FtZSBjYXBzDQoNClJlZ2FyZHMsDQpT
dXJhaiBLYW5kcGFsDQoNCj4gDQo+IC0tDQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8v
c2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwOTAyNTQyOS4yOTk4NjkxLQ0KPiAxLXN1cmFq
LmthbmRwYWxAaW50ZWwuY29tP3BhcnQ9MTINCg==
