Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842726;
	b=kVJL3qUnaywYxSTrBhcSBsi/V4ll0qMUhrndlLvbdt3l8JQ2Ge307HjTA6sL5p/siSwQ
	 6r7jmicXCxWpa893EgSgfQJQPFARRrMG6E4aAsk/QeGJdeMSs4Ep6fJE+ADcmunQiSY/v
	 io3K3FS8ufsn2ZTT2zibtYu/AuCH8HZsqxxMbhOkH/EA4oyBLGza//YvWAcaCxZ5WX4a+
	 OVBB+izMYx/JYUD5+2Ysdm98Py9f9lMI5hADd2JH8TK/JrGwu5AhGtsVY8fjdndcwft/x
	 0KYfxtklwhrFXmubAZpuP9n0tHSGSrpv+NqNv7VssgyJRjEDVf0Rw68j7rlQG5fGS7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842726;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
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
	bh=nZO2DvKyDxJs8epqOZcrrCt1BMUF6uRTW9J3L0Uc7og=;
	b=pxBNUvAC121UBWSCx0zv+6Yu0lfDQwUjzEA08CCSnCE2U/1670sAL/aL3f/u3Y7O8tLb
	 Hb0inBm8dY60lWY55JjlhGrRZC+jDBjLolrGIB05xKTAgipiaYHb0bhspYlokCobggt8U
	 8Yr/LbFgUUy6s9X6JMBBsbYtUUBWNi7aHQDoc3t+JbVuVXFfvW2yUlrcyla/SZN7BfYSP
	 gGieJFo/J/9j8p28ACsAYR1sgcABgp8/2wytD85XG4AILnoZoEeCJSjFzpdO40dAioMfp
	 iNo3vNX0dNBzZaBv+/9T5UE0Rl8Ha1jLfPFKIkXg6PfGyy9V3eq1AXoy/+B0wU/B4bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bvOPoU6U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6FD606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 18:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bvOPoU6U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796842725; x=1828378725;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-id:content-transfer-encoding:mime-version;
  bh=nZO2DvKyDxJs8epqOZcrrCt1BMUF6uRTW9J3L0Uc7og=;
  b=bvOPoU6UCcbzEhmu+EVKkQ/rXwkn3j8LBQrqpAVDpHzSsbN36HMAS8Yw
   KF5xYx9HYuNq5au59UjR1W5+KpXN43pyYrAiPGrkCMRdHFbHIU0fmdjit
   FOU8jb+hzwQhRXTIKhMqIJnx+twTlS9hxya/o8HH+698V5WHR+39+U3ww
   oB7a/XfgUoqQXICX2SSxX6qbrUOflYG3VIV9E26994PoELfUR8BFy/SBM
   ZDDHlGSyEXRWJLGNzRSEs6bM+z6celRj8f5lN/GjszNo5TZkmfwD7olJY
   uqzoyzrXyaZ6ayTgWesmmeeqga7v1eaeL2y5zITsYFhYaPa3WQbHUD0zN
   g==;
X-CSE-ConnectionGUID: 6XkXDCJfRuCzaIlgnJ8h1g==
X-CSE-MsgGUID: 0Hxtmdp7T7mZzZ32EKK7Tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5904128"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5904128"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:58:44 -0800
X-CSE-ConnectionGUID: f4EC/OPeT8aIafEXRID8/Q==
X-CSE-MsgGUID: DAwGJRZKScaS/CpHI4PK4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15385434"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:58:43 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:58:43 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:58:43 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.30) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:58:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q6ZVrcfu83gVLdOSyZwz5zKdIxg0XxDHfDaGVyp3oPsYS9M/LXpsKZ1avMNeyIYL8ZyO9RfclB5l8/0H0yDwkPe88WDJ/aa82BM7Jxn6/rUw6MCXRzUO4lMN/xoAdr7TFD9DozUnHQ0DR9L5bsKXcBVn1qEWgFIFlFbXC7WYnR8ZcWKZliJKxH5G5zStZV5DZNWj87MLoeGPFqesR0wqI5e6ySaf0QQTaY6itLPHcc8mXVD50pFF0MrqBXTXxfCCSW+sTrnle4lQyfrWiG3mP1enBChIpRpkx4PwusEQ+g9UpAcA4Aon6FnekFC5bNifYT5cHZIBbpTKYoZVk0Dn2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nZO2DvKyDxJs8epqOZcrrCt1BMUF6uRTW9J3L0Uc7og=;
 b=hANBVpCUAy2OMksi9Z4SqtVHbDxiuV3pajfbGAjE19sM/Gun5rSK/GLZQVxMXl5JEJOk6yDicPvJApga1PxJ7EYMIhYErjqYHOXcWJRAqp9R18+u5VqnoO1BCL67XnRAQwy1R5s/FAVjW13ttO3R4CRVlt3hmpl6u/AAUKW32Fm/tWjTly/0nZlrGG1hTXj7KEeNQ79dU9jYQhBBE2oFMuiaaRbnirZ6I+K7442hwSr/MDhe/W9VFCHFyBw4IG7YTPntvv7RIkueC3NF4fWzqGk3ycCgKRyzM7hgz3cCKLonCNH9nGnUV9K5ijyBJ6ZLOak/n3EdyNRS8+MFmb9Ntg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by SA2PR11MB5002.namprd11.prod.outlook.com
 (2603:10b6:806:fb::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:58:35 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 18:58:35 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"Ghimiray, Himal Prasad" <himal.prasad.ghimiray@intel.com>
Subject: Re: [PATCH] drm/xe/guc: Restore TDR timeout when resubmitting jobs
 after GT reset
Thread-Topic: [PATCH] drm/xe/guc: Restore TDR timeout when resubmitting jobs
 after GT reset
Thread-Index: AQHdgb3n9pTS834jNU2Mdm9MFgh0VrdIgNeAgAyaQQA=
Date: Wed, 9 Dec 2026 18:58:35 +0000
Message-ID: <af71c5e856cd4358b903ff6fbfc5c933fd65d0ae.camel@intel.com>
References: <20261201180419.3211018-2-himal.prasad.ghimiray@intel.com>
	 <sashiko-outbox-243971@kernel.org>
In-Reply-To: <sashiko-outbox-243971@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|SA2PR11MB5002:EE_
x-ms-office365-filtering-correlation-id: 7954ea55-b73f-4f8c-e4e1-08df56266d93
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: XHE17bIecoHQZz+eXSIuWhq3OKLRtwh/vcNSTYMmuOdZClY3uF5+vl6BH6t7DHcl8/yXnIknBsDJOG0whQqhiTecsd8ypztd2VSQ+xoA3Sh92qxBKhZqkri7pa4o2uyIa2vPYsxFD7oPKUwBma+jXBWGRx0UorkCsq+CfFNsATtg/RznaiEoOKp3ayWG4qaxXGdbgHby0iNmSBF7mRWwMstWHzgbWgGHNoVcZ4JFPSFJQGLeDZh1jM9TXd1XixymrTh9NVDPwwB4ZWZQwt4lck0505HPOuXc3BIIeM+v4HPjWsCirD+MW4CbUNfBE5o4McO9xqIaZm6WwWSNTbZBopOVHSLKOIB+x6h961wP7CnxS+XIYJOWbG3g3+NCz1rHYWurCkx+aYbUXQ+mqfrFHSn3JIt/19vL/bVHrBAgAgqGgminc0nuY19aF3e+ywpdOl07jkMAnF7R/vRPN5m58bA7/jQeCPY4qR+gnbNuGLVdqvdoj6gjk6GdSO4+u2qVykGTeTbzz2QcSEYSX3ntM53KXvcM/vdReLFyBOU3w/9r5zopGDySvJY6mapreXxq7GIyG9ZLN28JfESxLtYPyARsLlxbWj35MHvuSK2yJ/SgQJhIzySGv/UntO+lr9yco9cND2+tlFbCangegXhonhpAe0OnN3lkmAvJNkmgOZhWTGizMIKl6z0v2Wb4QVS4ijbS2M8JAh3Hhc4O/vKGpl3rNbR3I+fMxoGqrHOW090=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Mm14TkdQcGl1czgybFlCaXk2Q210UnEwd0ErVWZ2VEpGTDMvVmc1YjlIbVdw?=
 =?utf-8?B?dWhmcVcyckpocXhKTk01Mkh3WjIrNGdwUlR2bDJNVWh5aWRjS2JCamdkVDl1?=
 =?utf-8?B?U0pWRXlTSi95cUhSbHJ4MHp2dXcrVnE1VmhWb0taQm9XY3FHcmhDai9sYW16?=
 =?utf-8?B?d0RuK2dGbkNrRUluYkJ2TVlodEIrdDVEdU9kWFFpeVRxaVN2NkMxdkg3Yi9O?=
 =?utf-8?B?b244Vm9Na3cxcVVyRU9neVFYT1ZoNWpZYVJIaUhVdERkQjIzT0cwYTRrL1Iy?=
 =?utf-8?B?bTkzOTJIRi9QazUyM3JkWWt0MXRUemRKSzM2RW4rN1dBSThnV1dveHNOSDVY?=
 =?utf-8?B?Q2lVQng3c0xQeVpKRS84V2dHTy9nNk9QcGNLVWszUnIzelA2Y054NGJFbkNi?=
 =?utf-8?B?MUtiUVlFTGkzcllFMHBUL0Z2dE83c3hkYVFHUVlzd1pvekEzUG5RZFE0ZkxF?=
 =?utf-8?B?Tk1sT1Eyd3cvN1JsOWZjdkZtbmdnMVNySjEyMExEU2tIT0JmbE9sOVRVS3dT?=
 =?utf-8?B?Q2pWbnJyTDFIbTZaWGNneFh6MWI1TXcwVGZKVTd5MlAyenZZRzZtRm5QTks0?=
 =?utf-8?B?WjVWRlRPTzFCT1h4RGV1aTRmYUllQjI2Y3FNOVR0ODFITlR3MHpxOWF0cVdh?=
 =?utf-8?B?MWJ3aEtMSGFpTzhMOFphNG1FK1o4VnNIL3RxSE1JM2hVbVY0YWNUVk1GWFpj?=
 =?utf-8?B?dHprRUFEWVFOSGhHOUVEM21ud2hOcEh4OWJhQkV3eWN3SC8wSGNPZHdTZU5h?=
 =?utf-8?B?OFU2TkRjeXFZRktoMkhRc01SK0xZaTg4U2NPdnNleU5KS2poNjJvVjYya2Iz?=
 =?utf-8?B?MnI1VDdDcDRGSHliVFhmUW1CZVRKY0d4YTY4L2h4a2IydEhYVEFVZHg2NStC?=
 =?utf-8?B?RkMrcWNMRnVseWp2OUtsOXJjR1JXMTBWcEhRT0dGQ1lpMW1tVmZMMTZsNVpE?=
 =?utf-8?B?UlU5a1BzMzRXSFNuNGN6TDJEVlFVb2lHZjR1RWNuYlBrTmg4aUZrNGlqcERY?=
 =?utf-8?B?U1VWWG9mSWNjSEY3WXRCbVErTEhOdmRYMDkrcGpwOG9tclB1b1BNK1JoazRY?=
 =?utf-8?B?M3Arb1BzMHR4TnZ3MThCS29maEpRVllrN3lyYURmZ3RQTGQrVU9jL1Y1UDY1?=
 =?utf-8?B?Q2I2Mm9DRFdkM0duejY2elNZTW5jRTB0WTFmdTljVzlBSHhmZ2RMRTVmQTBi?=
 =?utf-8?B?MWtXVHMwWlU2eTdjcEZVSDdpWnFqc2owdFMreG5ad1FHdDYybU9ZelVqOU1l?=
 =?utf-8?B?SmdRMjZ2QzJrT0RzNE5mZGNydnZUb2ZkV1FLcnlsR3hsOXFkNUY5L1FMSFZX?=
 =?utf-8?B?WUZzZXZXcEZLY3lmR2pZRytHS1RrVGFVdTZ5eXVvTUFySFJOeStzMEJEUHA4?=
 =?utf-8?B?UFZXU3d1Q0NBYy82MmNPa3FDUzRYYnk1dWZOMWNIeVMxdGt1T2FZK3h2ZXUr?=
 =?utf-8?B?dlRKcXpucDFZSUR2M0g1K2hYM2JCK0tPa1VadHUzZGZHQzdTMFMwWlBYWU5i?=
 =?utf-8?B?RTJaaXNEejF4RmpMMlJkK1lnWlJMVDlFZmNMNWk2SHpSVTQrOVVLQXBHaGlB?=
 =?utf-8?B?NDZ3dVpMMERnSVRXOFdpeW9hMnRmMDViamlFbXUwOGdCL1VyYWNqVGU5Qi9P?=
 =?utf-8?B?Umowb3A5b0hBT29JQ0lmbndwNXpjTk5DNE9iYmxJNVA3MWRieGkvcUFQeTBP?=
 =?utf-8?B?aHVkREo2OXA4V1FBZDgxaHdoUEZhdTFxTm5MeERVaUJ6b3J2TERlQ0hUSTAx?=
 =?utf-8?B?bnQ4RlBhb3B2TjFmeTRVY056My9iTXJrcTQ5V3g3SHA3MVdWcjE0ZGV0cTlR?=
 =?utf-8?B?WDhxTS8xR0QvSkh4cTBuMkpVMmk0RUVOTmI4TVpwQW9KWndXSmlvaDlDS1dT?=
 =?utf-8?B?R2JPeEVMVlYvYXlQS2ZUSVVNajl1eExEL3VDc3ZpUHFxTnlGL05yWjBuVkVl?=
 =?utf-8?B?dWVkL1lMZE1hQVM4alBjbGxhMFl4cE4rUFgxaTNremdnZlFvSmQ3bDRBQWxi?=
 =?utf-8?B?TzdibUdNeEh4MVdoSjRFNk1YUFVvQU44TEhNYVJBUEhMeG5rVm12RlRDeFk4?=
 =?utf-8?B?T3lzZFQvd0FZRG1QUUpEQnprcjRnR2N0ZVBuQVBXS25yZlFEdWV6ekkyM0JO?=
 =?utf-8?B?TGpPUkswaFQzdVF2SEd3QVkrdzQ4QnIvM2ZPMUVhSGlaVVZKRTViMUhXa3VC?=
 =?utf-8?B?VGEycTNvNzNmM09FelhwWnlsRi9xNTJxZkVsMnp5NVJHR2pTYkZBY2I3SHpC?=
 =?utf-8?B?UHF4MFdRY2tzd1dXczJSdU5TdjFoSXBpWXJYS0ZZNXBvb0lTODBOc2txb1M2?=
 =?utf-8?B?SmtQbUVzbGQwbERETk9UMTdhaFhTUHp0aGtKSXlFRHcxUFZXc21zeTBBY2Ey?=
 =?utf-8?Q?MLJpcEf2SuiSicFw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <695FCE3392462E4286FC9A639942499B@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: YSLRa/SBIJnLe3M948zVkZVfkjhPC0Fcoi0G+tcNPyaegEIyqH7JiqSSzwxDa3Uu664y+scpaEUo8xud556ScoFfowwJJy8wY8whc0HNL5KmxxG0Hi0zPMWeSrWb0Jx2sB8dkK8L4sp+IUkOLfToiEbLplDVKmCOjH9724YhUrTXSuXRbi2vL+8S1nGWnZ/9MbHE2BNa3Q4cnaJ6s36BPNYupV+vmY3ubcUYiMGkAV4oTuEWw6wbt0au1vvjjDlqyEc6OERI4hZopbc11Y74KTVrZlX7Dllbng0HiYDquc/ae6oDsOJkbxu789+8iWuWqv6DOX4/4Ji5cx+sEGC49g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7954ea55-b73f-4f8c-e4e1-08df56266d93
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 18:58:35.6451
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EovkkUPxkYDHWh5aGIdxGD4VDx7H9b4aw4AjaOZ7zY2neHCr7NkebsDQGwBTykaItECoQXlFWw5z3wHT0mjE8S69rDx0kzo7M3xAnbGxqdw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5002
X-OriginatorOrg: intel.com

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDE4OjMxICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2
aWV3IGZvdW5kIDEgcG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTWVkaXVtXSBk
cm0veGUvZ3VjOiByYWNlIGluIGd1Y19leGVjX3F1ZXVlX3N0YXJ0KCkgb3ZlcndyaXRlcyBraWxs
Cj4gwqAgVERSIHRpbWVvdXQKPiAtLQo+IAo+IGNvbW1pdCAyZWQxNTE3ZWMwMzVmN2U3YzQ2MDA2
ZmZmZGM4OGFkNjYxNDhiNzcwCj4gQXV0aG9yOiBIaW1hbCBQcmFzYWQgR2hpbWlyYXkgPGhpbWFs
LnByYXNhZC5naGltaXJheUBpbnRlbC5jb20+Cj4gCj4gZHJtL3hlL2d1YzogUmVzdG9yZSBURFIg
dGltZW91dCB3aGVuIHJlc3VibWl0dGluZyBqb2JzIGFmdGVyIEdUIHJlc2V0Cj4gCj4gVGhpcyBj
b21taXQgY2FsbHMgeGVfc2NoZWRfcmVpbml0KCkgaW4gZ3VjX2V4ZWNfcXVldWVfc3RhcnQoKSB0
bwo+IHJlc3RvcmUKPiB0aGUgc2NoZWR1bGVyIHRpbWVvdXQgYmVmb3JlIHJlc3VibWl0dGluZyBq
b2JzIGFmdGVyIGEgR1QgcmVzZXQuCj4gCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJt
L3hlL3hlX2d1Y19zdWJtaXQuYwo+ID4gYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfZ3VjX3N1Ym1p
dC5jCj4gPiBpbmRleCBmY2UzOWRkNGUxMTc3Li4zMDE1ZDU1ZTg2ZGYyIDEwMDY0NAo+ID4gLS0t
IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d1Y19zdWJtaXQuYwo+ID4gKysrIGIvZHJpdmVycy9n
cHUvZHJtL3hlL3hlX2d1Y19zdWJtaXQuYwo+ID4gQEAgLTMxNDEsNiArMzE0MSw4IEBAIHN0YXRp
YyB2b2lkIGd1Y19leGVjX3F1ZXVlX3N0YXJ0KHN0cnVjdAo+ID4geGVfZXhlY19xdWV1ZSAqcSkK
PiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgCj4gPiB4
ZV9scmNfcmluZ19oZWFkKHEtPmxyY1tpXSkpOwo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgfQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqB9Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgLyogVW5kbyBhIHByaW9y
IHhlX3NjaGVkX3Rkcl9xdWV1ZV9pbW0oKSB6ZXJvaW5nCj4gPiB0aGUgdGltZW91dCAqLwo+ID4g
K8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlX3NjaGVkX3JlaW5pdChzY2hlZCk7Cj4g
PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlX3NjaGVkX3Jlc3VibWl0X2pvYnMo
c2NoZWQpOwo+ID4gwqDCoMKgwqDCoMKgwqDCoH0KPiAKPiBbU2V2ZXJpdHk6IE1lZGl1bV0KCkl0
IHNvdW5kcyBsaWtlIHdlJ2xsIGdvIHdpdGggdGhlIGV4cGxpY2l0IHZlcnNpb24sIGJ1dCBpZiB3
ZSBkZWNpZGUgdG8KY29tZSBiYWNrIGhlcmUsIGl0IHdvdWxkIHByb2JhYmx5IGJlIGdvb2QgdG8g
cmV2aWV3IHRoZSBzYXNoaWtvCmZlZWRiYWNrIGhlcmUuLi4gYW5kIG1heWJlIHJlc3RyaWN0IHRo
aXMgdG8ga2VybmVsIHF1ZXVlcy4KCi1TdHVhcnQKCj4gQ2FuIGEgY29uY3VycmVudCBndWNfZXhl
Y19xdWV1ZV9raWxsKCkgaGF2ZSBpdHMgemVyb2VkIFREUiB0aW1lb3V0Cj4gb3ZlcndyaXR0ZW4g
YnkgeGVfc2NoZWRfcmVpbml0KCkgaGVyZSwgbGVhdmluZyBwZW5kaW5nIGpvYnMKPiB1bnN1Ym1p
dHRlZAo+IGFuZCBuZXZlciBjbGVhbmVkIHVwPwo+IAo+IGd1Y19leGVjX3F1ZXVlX2tpbGwoKSBk
b2VzIG5vdCB0YWtlIGd1Yy0+c3VibWlzc2lvbl9zdGF0ZS5sb2NrLsKgIElmCj4gdXNlcnNwYWNl
IGRlc3Ryb3lzIGEgcXVldWUgb3IgY2xvc2VzIHRoZSBmaWxlIGRlc2NyaXB0b3IgZHVyaW5nIGEg
R1QKPiByZXNldCBhZnRlciBndWNfZXhlY19xdWV1ZV9zdGFydCgpIGNoZWNrcwo+IGV4ZWNfcXVl
dWVfa2lsbGVkX29yX2Jhbm5lZF9vcl93ZWRnZWQocSk6Cj4gCj4gQ1BVMMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBDUFUx
Cj4gZ3VjX2V4ZWNfcXVldWVfc3RhcnQocSkKPiDCoCAhZXhlY19xdWV1ZV9raWxsZWRfb3JfYmFu
bmVkLi4uCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZ3VjX2V4ZWNfcXVldWVfa2lsbChxKQo+IMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoCBzZXRfZXhlY19xdWV1ZV9raWxsZWQocSkKPiDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqAKPiB4ZV9ndWNfZXhlY19xdWV1ZV90cmlnZ2VyX2NsZWFudXAocSkKPiDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgCj4geGVfc2NoZWRfdGRyX3F1ZXVlX2ltbShzY2hlZCkKPiDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBzY2hlZC0+YmFzZS50aW1lb3V0ID0gMAo+IMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIG1vZF9kZWxheWVkX3dvcmsoLi4uLCAwKQo+IMKgIHhl
X3NjaGVkX3JlaW5pdChzY2hlZCkKPiDCoMKgwqAgc2NoZWQtPmJhc2UudGltZW91dCA9IHNjaGVk
LT50aW1lb3V0Cj4gwqAgeGVfc2NoZWRfcmVzdWJtaXRfam9icyhzY2hlZCkKPiDCoMKgwqAgZ3Vj
X2V4ZWNfcXVldWVfcnVuX2pvYigpCj4gwqDCoMKgwqDCoCAvKiBzZWVzIEtJTExFRCwgc2tpcHMg
R3VDIHN1Ym1pdCAqLwo+IMKgIC4uLgo+IMKgIHhlX3NjaGVkX3N1Ym1pc3Npb25fcmVzdW1lX3Rk
cihzY2hlZCkKPiDCoMKgwqAgbW9kX2RlbGF5ZWRfd29yayguLi4sIHNjaGVkLT50aW1lb3V0KcKg
IDwtLSByZXBsYWNlcyAwLWRlbGF5IFREUgo+IAo+IEJlY2F1c2UgZ3VjX2V4ZWNfcXVldWVfcnVu
X2pvYigpIHJlLWNoZWNrcwo+IGV4ZWNfcXVldWVfa2lsbGVkX29yX2Jhbm5lZF9vcl93ZWRnZWQo
cSksIGl0IHNraXBzIHN1Ym1pdHRpbmcgdGhlCj4gcGVuZGluZyBqb2JzIHRvIEd1QyBhbmQgcmVs
aWVzIG9uIFREUiB0byBzaWduYWwgYW5kIGZyZWUgdGhlbS7CoCBPbgo+IGxvbmctcnVubmluZyBx
dWV1ZXMgd2hlcmUgc2NoZWQtPnRpbWVvdXQgaXMgTUFYX1NDSEVEVUxFX1RJTUVPVVQsCj4gd29y
a190ZHIgbmV2ZXIgZmlyZXMsIGxlYWtpbmcgdGhlIHBlbmRpbmcgam9icywgdGhlIHhlX2V4ZWNf
cXVldWUKPiByZWZlcmVuY2UsIHRoZSBHdUMgSUQsIGFuZCB0aGUgcnVudGltZSBQTSByZWZlcmVu
Y2U7IG9uIG5vcm1hbAo+IHF1ZXVlcywKPiBjbGVhbnVwIHN0YWxscyBmb3IgdGhlIGZ1bGwgam9i
X3RpbWVvdXRfbXMuCj4gCgo=
