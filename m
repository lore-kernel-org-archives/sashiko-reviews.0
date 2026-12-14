Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239425;
	b=dc4el7Fdyd/rVUCeIzLt08RsI30s++wzd9WjH9kSLhSTkHweH5QKFTpfIp6BG49X01cv
	 Dtwly+TGLlkau8F7iaukqyZ1McY4xLeTWSr9zB6XLZGh2QnIfFQyt2KhiDzXyFVCgy7ZJ
	 7R4mI/IF3ortB4/W+C/Ia+igN5Nakk80NQNr8QomDc6sHZJtWBEKmyxrC5G4qO0ISwv0W
	 L/WRJW0X5Ik1uMLIm8cKIR+0e3sorsLtwXVReQvEaHTXQWEwjMVpZqduGhohjQrGq1Xzq
	 h+lldqZa10WpBiKQKwymCb77BtJqUudYV9V9miYkNgz20pvDQIvEja9qRw4VDfjj4Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239425;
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
	bh=WccBbJiRC8+Gd7OzVMgD5wORFhQYylllnCzmpaUeb+E=;
	b=Tu37bZVkICRKBH3YLT8BV5oChNH1hTdSpyJBFijDTu/QlLcipR2ICw+qniKkarrV5Xy1
	 tehnvKlL6lMjnxd9H5vfsod15QLzpnifLc8wV7KOYGUb8p9zLYeFn5xn0Ee5s8oJ9GlVs
	 HXdEjyEpnEIiDJHuzzzcfnlN7469nJmCrHBstT0rjjKTGw7+SOLvbPGfkmFNXy1PTk7rk
	 /QDTDF0oNQQ42+XVgJCgHi973yXF6MAj8d1mV75D3hU+xsKEM9zfD/OHYdNZ6rn1Agyze
	 VL+BmeHIOTWBp04uob3tsF2aLX52H09MdwkjvoVGD7kywguGkrJuMgoDQi2EWhQoXzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jAz66uDE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CA8606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CA8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jAz66uDE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797239424; x=1828775424;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WccBbJiRC8+Gd7OzVMgD5wORFhQYylllnCzmpaUeb+E=;
  b=jAz66uDEAB3vexFOYzvmLJ3BG8r3YacgBy/F7jm+1myVMVDq3mazjhQl
   /WewSfdRAPWTWxqA/LZjVfCFDLyjOHFl0IyRN+onbinyhz2XhC+EjL8+t
   njhm11TiHfVjZs1KnKkVvyOTHx3AZ1aIScE+2LdoJh6MSBircAqPOeKZl
   ZLX4qLvp7tZeUUnOvLIuy4lEmEo1t6+RPS7mIo7WWjlOdXF1pX4YVL2fB
   evz2S6pDjtoGABDr15wW9eTwVfwbBA92kZduHpNDu5wZpq/JzXY83z3rZ
   4xLf+FYrW3o2kZAEDF4vaTqTWOY8EgjdAXteHUivfyx/hhEbWtZ+44ks5
   A==;
X-CSE-ConnectionGUID: KW8cukcJTqKQlG9dhkkWAA==
X-CSE-MsgGUID: AnQwdfidT1CmKlMT9WMOsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6185335"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6185335"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:10:22 -0800
X-CSE-ConnectionGUID: pjWk663xTembOahFQ7L5KQ==
X-CSE-MsgGUID: eETsEIWfRMGg1Bw1d1agmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16466359"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:10:21 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:10:20 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 01:10:20 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.7) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 01:10:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mO6TZ3UA6fLWBfwBgcaqdE+VQG0w/8JoZMqTMvs/koZy1PXzAbOnYfbiR/OJj4EF/JxFenGtq+IHy1XlnGQE48gnYPs9x9W0xnZcrR8Kq8L+u3ZkeNGBV0pwWBYuwczuiv9nUwT2Hu+gcl72LWqXA40YY3nr/+JddwQaAxvSrx3+D23jzuGx9VKw4qffiQgLqlnswIKtDfhMDkaFIT1uPWDtRi+HG9CRK9ElmXsfkMEfMIoP4Aum9rTWhY0fDtRgx33cgkT/iGWArUJDNrMdbGGt41+W7PBUQYt8FyPYP61GksvL3aOe+bOKy3feEXnPq5lGzvKs7y8AA1m4U3HAsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WccBbJiRC8+Gd7OzVMgD5wORFhQYylllnCzmpaUeb+E=;
 b=pUKv3Tes5yZNMUTqtzCICdHwOrhOdZb5Fwxy80h9zGzeGaExs7O3u06PL521swkx07gbiOE0JgCb5NwkBIIGgHfTft30BPpofAB9B0SV+EGpYiZY668xHNwS3DrQqb4Y3y+SbkSRXqKhrHBYoSKlPHxdjHMrp0kuOPi/61UAYO04zHlz+hHt8vjBDRT3O1ysBQHOwg2Y5yM4CYZFJW0tPQtz3FspuQVK+a2oI2IZMUhF/9HFjT8gPqlSer4OqC0LZWbnoUzQtc0bzD61gRWc5KDtjdRc1SLcYzeBlaTJxQIUUkHGHsuj6b7Y1vePs60gQgOI1c/JAOX0mO80S7Efpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by DSVPR11MB9914.namprd11.prod.outlook.com
 (2603:10b6:8:45a::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 09:10:07 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 09:10:06 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: RE: [PATCH v9 09/18] drm/i915/pipelock: Document pipelock
Thread-Topic: [PATCH v9 09/18] drm/i915/pipelock: Document pipelock
Thread-Index: AQHdi4jGgLDwa4W8sEiYIK+eLMUtELdb/bkAgABA2iA=
Date: Mon, 14 Dec 2026 09:10:06 +0000
Message-ID: <DS4PPFE901A304FD100FD1E7E6C2E7DFF69E3502@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-10-suraj.kandpal@intel.com>
 <sashiko-outbox-267831@kernel.org>
In-Reply-To: <sashiko-outbox-267831@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|DSVPR11MB9914:EE_
x-ms-office365-filtering-correlation-id: f8af2f3b-d8cf-4e3b-d610-08df59c20be1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|261028144727099003|10067099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: oOFnL1EIWUn+GXYqhijtixq4e5y/dckIXqvCD9z5QVIrJSu7GRqbyowUIzikEF3rtolj47uqu0bi8NP7eaAWQ1dw2gKZHFZlVuFEjRlKLOTryJRJzsvv59V9z7Qgt5Q9F47ydVHxAlNYQJFht8WDe0IFQfYwSWPtKM0aeoNZEp4eJnDfag1F8RwAhNz7TcDfGbAfcJB67HuGyA+G0PtZFOdADvoXgVnRMoFXtK7RExIqF5qFEW4bxgZRwr1FjahSME/vdeFMBYRt8lNCgYkhWx5OaUL0pObD3x+tIzCf1X4dYNuqa7Ayu1bA7L/eV6XHg7fkh515915E21HnqdYFJ2dS4ACBohdwQyJ3fh6pocga8DFSYBhEUV0WRqjkklRUjrZm7ZMkvWXbOSC7QiyvN0uUTowZkhiANPuPtFDtRSxPx0hlxxJNGXpFtX5RbLjT0H/F11Qe8iIg2d0NovdsGOzPNT/DENzfMTQLA5ix7k4PnYkRZWcg5Gtbx5SO9qdKv4hjuf69amSuZ8R/5ThQYRM7wwMikdHpovMHcap5QJ+C4QH1EqOO5m4ozvOOeBFhO+Hi5KoTo8Vk2hk10I4ARCstdz0DjrM3bjfuEgsegzyCQ72onjXeqYmRMMK+e8gHefWG+U5In5GaxFlBe4GPj78pWrmfTZYr0JupaTPne5g=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(261028144727099003)(10067099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bGQ0a2VFUlVpaXNyN1RaZlY2UExVTUNVaHRvQmx0c0hPVXc5d0tYRWlRQW5p?=
 =?utf-8?B?Z1ZtRTloaS94aStpR0xFQ2lNT3c3d3luUVVRQ0hWcnBBT3Bab3BsMG9CQlFW?=
 =?utf-8?B?RndrU3kvdVh5aGkzcVV6dmMrdGptUk9QU2NzUU42dzhhMGd5dmhuS2lIUEE4?=
 =?utf-8?B?djduL0RjQmlPVktzREpGMWwvdXVZRXBMa3B6REpzVUMwbzUyRjl2dmtjOFUv?=
 =?utf-8?B?Q3hwM0VMN1l1ZHZ1NjRJT2RmVkkyZG90TGRHR3V6Tk54WkdDVXRnMHQ5OXNt?=
 =?utf-8?B?cFFvR2lHTkRkRFl4ek95Zk1ialhKekdxZUpCZHh0dHlVKzNPc285L3lCSGxQ?=
 =?utf-8?B?NFNSa1prY3UxS3p5VzdzTXBkT0VlOHFNK2x5NktQNnpkbUdnK1hrcU9IZHV1?=
 =?utf-8?B?NFN4NzEySjhqZjZhYUJuMTVBTEtKUWJmSGdqMjFDOHNzVDFSalh5RHVwaGlH?=
 =?utf-8?B?dXZ0MWJNSmJyUEV6S0d1MXFQU2hNU2x0TkFmdURGZTBQV29PYk1yN2dsUVkz?=
 =?utf-8?B?U09FYW5rRTlXMjdsdnJZRkZQSGw4b0pmV3dKNDlVNXV1TG04N0pYRmF6ZHZZ?=
 =?utf-8?B?Rm91SWhNT0ZKdUNiRjB4cTdVU3dTQUhSeXhvcnNLWEhVN2QveGcvaFBkWHhP?=
 =?utf-8?B?WTNnVzEwM1o2NWo5ZU83dThXYjlvK0VpRDNKRmVZTGZCeE9TTTJ2VXFLYXpi?=
 =?utf-8?B?RUdzOU5xZ3BOcVZLK3FGM05YZWpuSFNGWmdYci9GN1Y3c3N3MmMzZkFmMnVJ?=
 =?utf-8?B?aDBEeStuZFc0OTRQT0krYWg1Skw4UXRtR3pldC9uY1FTWURjRzVKZUFvOHBH?=
 =?utf-8?B?VUpyMm1Jd0JDcVlwNzRwY242eGhUQ1R1TERVaTF6Mmdzd3JiSzI5eDFjQU9z?=
 =?utf-8?B?dVNDZER6Njc2UzV3K1p5V0NjYllOZlNNU0I2dVJudjJoTFhraDU3N1Y4ME9p?=
 =?utf-8?B?WVhnUEpJZVBjaHQydHpFdzN0eGRvck1ZamhOMXlveUFMR3lDOTZhc1IyODhX?=
 =?utf-8?B?bFV1UE5WRGpwVjQxZTlrZmdJTHNiWGVQRXFVTzA3QmIzaGx6VTBycVV6MkZm?=
 =?utf-8?B?NHRnbzdNNDc4OVNsdTlObzJDVk45alZrRzJRV2xESEl3ZUFVYjIxNzViTmx3?=
 =?utf-8?B?TUVVdzVyNmErN3FEUXZKYmYzcVY3VXNOVGJHS1RsY29nWU11QWlTaTFGR2hY?=
 =?utf-8?B?N0gyVUhSbWYwOVZCby9zWXB0ZlEvQlMyVDYrU09CSjEwS2EwY3RRaW91ZktG?=
 =?utf-8?B?YWZYenZiOURGR3BBaEdFbFhYb0xWNnNwUXVxQXVBOFF5M1UveHlZWlRVY1dX?=
 =?utf-8?B?UldPcWpWNmt3aW41c041N2hhWDRTanROMkJ2dkViQ2tXYkg4bXF2OXNlTGlM?=
 =?utf-8?B?dmtSVDhQZUFzTUVuTkQ5UDh5c0ZpbUxwSkUwM09ycGZzSElnb1NydFhHeHU4?=
 =?utf-8?B?bVRkSXBiL0drRXVqSjVibDBlTmNET3o0bUFMUThYUU16Q1JjZFVFZVQ3NHVn?=
 =?utf-8?B?UTV3OEFWMFgyVFRaZkxKV01MNk1yN2pQR2pza3QwdzlGWGx0NkNMTWZkUmtU?=
 =?utf-8?B?Q2FoWXYrTms0b0lDUDY4cFZ0KzZXamxvMzlBeDd2bER4V09iNEdCblg2c2ZM?=
 =?utf-8?B?MXZNWUNOTWlXTnlKUXBib0JMTDhJWnhQUko2bGxEcExMa25RWlBFYXdrbEdv?=
 =?utf-8?B?NndyOEV6Mi9DVExwOFZVaWNEeUVkanJhUnRnUUlvSTRZMmFxbW5aRTNoRTh5?=
 =?utf-8?B?dEhHU3dNb3dNNVV5UDYyVGNUNzdEVVllQ1IwSmVxSUhTVDB6ckZ4K1pNMit5?=
 =?utf-8?B?S1B6QW9mMUhJcjVCSU1TWFZVUzNnN2ZhVUJsb05kNkFSRnljdERGVGNpTVJz?=
 =?utf-8?B?L21xYzZaRW5vdzNkTnN4T3gvMUgrbFcxTnRQK0FxSWVHbVpLZDJKaU9CWHRY?=
 =?utf-8?B?ck0xVWdRTEhZZEJDaXVoWmtlVE95NTQyQ2Y0OTZOTVFXWk1iNzQremJtZW5H?=
 =?utf-8?B?WHE5aVROQk1JVnZYdnE2ZU51U3FianBCckM5SDlrV1FNbFdFVEJWaE0vRUpX?=
 =?utf-8?B?MXRCRnpGWTFkMUFYei9tdWRXalFITWVJVmF3MWVCSG5FRDlWTUREckhMSmRm?=
 =?utf-8?B?L1FtOGt6ZEgyNnlUa0F5cWJoMk1oQmt1Y0JBMUlXVDdxd3Z3Y0RxdHIxR0t5?=
 =?utf-8?B?K2VSZXFEekFXOEs5ZDBBaU8wS3E5YjJ0bCs1Y0lOSzYxaDlMWTVNb0w4Sjk5?=
 =?utf-8?B?M1pjZW5ZKy9adStUUStmRGhUTkN1YUJzS3VVanpqNVA5aHFsOWw5K3lPMG5s?=
 =?utf-8?B?UE43dzhFTlQvbTU0N2xYK0V6aVgwZVVHTGo1TGIvQ0FZNFNVTEx2dz09?=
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
X-Exchange-RoutingPolicyChecked: Cv3ZbjMhqx3MIU+m9uHlLjRUrUu/rb5BNoOY8mvrZa9JsCML3ItenqQ3YoYw8pHzaZSyKXz9446Nf6AnvIZYLDwvDxpswlkCYRgDQU62XwKlca1Skd80kQa89CFTFVv5CSzPN9hP3gfutSvND0YYlq8EZd2JD/8wwqe1v/2TUN5S5W2Cdhnnz/vD/0gXAKcULXPTgyc1aBl2Fh1+bNfaITSylX+I8UJOc5Vl6cFoUkDwwVurO4LWifjBU5shuboSWAuPYrNL3f6iMWAerkhgY4IvuzpIzbP0xrzXwedRk31zztx/8aODPmR4oLPhp7k7r+q/KUS7o5joS52TArVyAw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8af2f3b-d8cf-4e3b-d610-08df59c20be1
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 09:10:06.7380
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3TbkZtg+uIM8jCz25YJz4e6sZSr1iuq2qurtAqkR2Ls4tMe3qnywXCLSzD+zI02i8pwPZswUrTVRFyYsXpmRiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9914
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBSZTogW1BBVENIIHY5IDA5LzE4XSBkcm0vaTkxNS9waXBlbG9jazogRG9jdW1l
bnQgcGlwZWxvY2sNCj4gDQo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hp
a28gQUkgcmV2aWV3IGZvdW5kIDEgcG90ZW50aWFsIGlzc3VlIHRvDQo+IGNvbnNpZGVyOg0KPiAt
IFtMb3ddIGRybS9pOTE1L3BpcGVsb2NrOiBET0MgY2xhaW1zIHBvcnQgc3luYyBkZWZlYXR1cmVk
IGZyb20gWGUzDQo+ICAgaW5zdGVhZCBvZiBYZTNwDQo+IC0tDQo+IA0KPiBjb21taXQgMzBlY2Fm
NTMyYWU1NGVlOGRlZjAwZGI0MTcyNjM0Y2Q5N2JhZGI4Ng0KPiBBdXRob3I6IFN1cmFqIEthbmRw
YWwgPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPg0KPiANCj4gZHJtL2k5MTUvcGlwZWxvY2s6IERv
Y3VtZW50IHBpcGVsb2NrDQo+IA0KPiBUaGlzIGNvbW1pdCBhZGRzIGtlcm5lbC1kb2MgZG9jdW1l
bnRhdGlvbiBmb3IgdHJhbnNjb2RlciBwaXBlbG9jayBpbg0KPiBpbnRlbF9waXBlbG9jay5jIGFu
ZCB3aXJlcyBpdCBpbnRvIHRoZSBJbnRlbCBkaXNwbGF5IGRvY3VtZW50YXRpb24uDQo+IA0KPiA+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3BpcGVsb2Nr
LmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcGlwZWxvY2suYw0K
PiA+IGluZGV4IDY3YzY0M2I2NjI2YzUuLjQxYmJkOTZlY2JlMDMgMTAwNjQ0DQo+ID4gLS0tIGEv
ZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9waXBlbG9jay5jDQo+ID4gKysrIGIv
ZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9waXBlbG9jay5jDQo+ID4gQEAgLTcs
NiArNyw1OCBAQA0KPiA+ICAjaW5jbHVkZSAiaW50ZWxfZGlzcGxheV90eXBlcy5oIg0KPiA+ICAj
aW5jbHVkZSAiaW50ZWxfcGlwZWxvY2suaCINCj4gPg0KPiA+ICsvKioNCj4gPiArICogRE9DOiBU
cmFuc2NvZGVyIFBpcGVsb2NrDQo+ID4gKyAqDQo+ID4gKyAqIFBpcGVsb2NrIGlzIGEgbG9jYWwg
dmFyaWFudCBvZiBHZW5sb2NrLiBJdCBsb2NrcyB0aGUgdGltaW5nDQo+ID4gK2dlbmVyYXRvcnMg
KFRHKQ0KPiA+ICsgKiBvZiBzZXZlcmFsIHRyYW5zY29kZXJzIGluIHRoZSBzYW1lIGRpc3BsYXkg
ZW5naW5lIHRvZ2V0aGVyLCBzbw0KPiA+ICt0aGF0IHRoZXkNCj4gPiArICogcnVuIGF0IHRoZSBz
YW1lIGZyZXF1ZW5jeSBhbmQgcGhhc2UuIFRoZSBkcml2ZXIgdXNlcyBpdCB0byBrZWVwDQo+ID4g
K3RoZSB0aWxlcw0KPiA+ICsgKiBvZiBhIHRpbGVkIGRpc3BsYXkgaW4gc3luYywgaW4gcGxhY2Ug
b2YgdHJhbnNjb2RlciBwb3J0IHN5bmMsDQo+ID4gK3doaWNoIGlzDQo+ID4gKyAqIGRlZmVhdHVy
ZWQgZnJvbSBYZTMgb253YXJkcy4gUGlwZWxvY2sgaXMgdXNlZCBvbiBwbGF0Zm9ybXMgd2hlcmUN
Cj4gPiArICogSEFTX1BJUEVMT0NLKCkgaXMgdHJ1ZSwgb2xkZXIgcGxhdGZvcm1zIGtlZXAgdXNp
bmcgcG9ydCBzeW5jLg0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IFNob3VsZCB0aGlzIHNheSBY
ZTNwIGluc3RlYWQgb2YgWGUzPw0KPiANCj4gSEFTX1BJUEVMT0NLKCkgaXMgZGVmaW5lZCBmb3Ig
RElTUExBWV9WRVIoKSA+PSAzNSAoWGUzcF9MUEQpLCB3aGlsZQ0KPiBpbnRlbF9kZGlfcG9ydF9z
eW5jX3RyYW5zY29kZXJzKCkgc3RpbGwgZW5hYmxlcyBwb3J0IHN5bmMgdGhyb3VnaCBkaXNwbGF5
DQo+IHZlcnNpb24gMzAgKFhlM19MUEQpIHZpYSBJU19ESVNQTEFZX1ZFUihkaXNwbGF5LCA5LCAz
MCkuDQo+IA0KPiBTYXlpbmcgcG9ydCBzeW5jIGlzIGRlZmVhdHVyZWQgZnJvbSBYZTMgb253YXJk
cyBjb250cmFkaWN0cyBib3RoIHRob3NlDQo+IHZlcnNpb24gY2hlY2tzIGFuZCB0aGUgbmV4dCBz
ZW50ZW5jZSBzdGF0aW5nIHRoYXQgb2xkZXIgcGxhdGZvcm1zIGtlZXAgdXNpbmcNCj4gcG9ydCBz
eW5jLg0KPiANCg0KV2lsbCB1cGRhdGUgdGhpcyBiZWZvcmUgbWVyZ2luZw0KDQpSZWdhcmRzLA0K
U3VyYWoga2FuZHBhbA0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTQwNTA1MDMuMTIzMTEzNi0NCj4gMS1zdXJhai5rYW5k
cGFsQGludGVsLmNvbT9wYXJ0PTkNCg==
