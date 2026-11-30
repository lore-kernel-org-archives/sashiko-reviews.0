Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080622;
	b=Q6fKJ9tfoyFLddFh1P7zg1cC133aEcCIMlMBjn5v6OcFO5YUMzmUfors6AlAovfkJ+x1
	 I1/OVZeAYDq4vMYUSVKB1SrvcytmZB4GK5/kG34DJXvPGxkF57hHoDO7ZYG1ql1A6l2do
	 B2sMh+l7YY1TL2d3AXKmvVqyHMOdEPLeWwCpL3APaK+cf0072nvoDDXc6GVhwK5uNhciY
	 ZNFdyXtyMVvHrDPDF4K38g3jshJho2Wd3CZbCD1FOP/ISSuDxPwd5t6xItwQwWR1DWzuE
	 KvruDvgpbNWSTZ07P3DJmatPEded3RsHSc8vDKERJ+zUhCl4SgUjrMbhrkYzlwUybvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080622;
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
	bh=7v67/tAzG4lAr51cVcL9OmEaDU0AX4z3N5nJFfe7iYo=;
	b=Ew0zTlpM+fxEvq0fgxS+lkbNNYOJMxVms7qOXR7lz8BwUY6QsXhYPQO6Gf8BDohzv6D+
	 z4dncd81dli2jSFsvZxBfhn1XjQMJwO2JW8xFwmFyGsJyTqfLKIox2qn4vREKrPPyITWt
	 DS1kpcYF4M/EA38923ohEAOiJq+y/GpKLhdyORKdTaIDjZXJ5GCHylUdIkn+iLO94By9h
	 vajsggz8VyVf9UxJBjuthBMG04BtJFi/sRcpqeh1TsSZ99eondlHwkkusLHkQNKfrj+Sy
	 jFd/bx1Shf0YC/Lm16m3fwG+aXhq1X2L379tFDW9WDBmdRywuEyjGoPEzmDxoJ81szQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VZLODrLA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473D9606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 23:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VZLODrLA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796080623; x=1827616623;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=7v67/tAzG4lAr51cVcL9OmEaDU0AX4z3N5nJFfe7iYo=;
  b=VZLODrLAZHUcsQ/MM8Wrv2EkvzijVG8bc3zOPOx7S3NQ+o1szMbm+ZTd
   dIgN4/5/abKkK4h0IlDFvAmntC7ScSc+C9omw+6nwk7tq0pbyCqBRjPRN
   Wd5I3suuqXnqPdF5aUnsu5yZYcRKqbjQEFVOwsgACrI8k8Tq2CHsKkMH0
   iURkihow0MiZ2pv5LrLYjgYkHYTAuRusNSKtIC/eO7py8XS62rJnNappz
   5xlPJALrT4d+rECwd+vGTSul56MB1SulsEAmKX/Vl6Lgc+0xpGd1BWekB
   cGIAOLWYfGinURCiWKa0qlos/H3DGbfHVyOSUZ2L1wY9SxqdpHRgpIaC4
   A==;
X-CSE-ConnectionGUID: OqEJcFKoTbKltg33xzZAMw==
X-CSE-MsgGUID: NprF0bxsQmytV7aRPYt3Zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4952774"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4952774"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:17:02 -0800
X-CSE-ConnectionGUID: sG8tM7JlSxmQrukk91ZATQ==
X-CSE-MsgGUID: kj3zLE6USz2KqwG796slvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13070111"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:16:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:16:58 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 15:16:58 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.49) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:16:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZwlyYs66SOCmnfGiYqbEHmwlEQumY+kpI6zxjEiLnsunby58coxowSBD2X69T1wkvcmT6Dj0lmC0d1NPTRzwI6z5usR4m5who1SoSL5gNn90J4p5Azmh54pL80tmzUc59M3NbDynb8MVKWgHExUkvSb0I4CLywspsNTm6kP78N1OftY2GDevgiHlmK9mq0o428T02RRBgYqjOnvdi12qVLheIYIHfJrRVcqlCZK5PVnx8w+4C3BMmzhvYC51oSsrZTwKPIvP8mLtCf9l+lSGPeFTyTu698cssgh6geVPmUBRheqJFClVe9KCgB9nYo9ls4TATYh/a862rbG//qlzMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7v67/tAzG4lAr51cVcL9OmEaDU0AX4z3N5nJFfe7iYo=;
 b=zBhwsDT4JRtcfrLjBiNOVoGDYjI8ToZLhm7IezrQbAdUx6QC9253WR0+4MCE7icc5O5MWG/hKdU34w58QtEEiQEHplJChVaSB+Y+6GzcYo8296KnuX1m5U0qllUbSUNfYEoSsen7feS4fonhQ+0eDPGpwwr5kQebx76LR8iZbaEjos66EP2HRpfvtgr2WanaGkYLMxwM6YlJCnA6TM6UvzgKd0p4OP9lWfdm/aBgpsMu0P3Rtsirx/NjwRIs7F1PY11YAZLCP58QFOp21b3YEByl+QjwP13QEQLwPIhZ5eULHuqRX3pENcLeQXwa+m+10zqeYuhDbMKhxyhKyBg7Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by SA2PR11MB4940.namprd11.prod.outlook.com
 (2603:10b6:806:fa::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 23:16:56 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 23:16:56 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 8/8] drm/xe: Add a new debug focused configfs group
Thread-Topic: [PATCH 8/8] drm/xe: Add a new debug focused configfs group
Thread-Index: AQHdgR4iHT6VhtsjU0+Xk9ez+6spibdHPSwAgAACX4A=
Date: Mon, 30 Nov 2026 23:16:56 +0000
Message-ID: <903b1b6722d4c47115fea4516b91d402ab029aba.camel@intel.com>
References: <20261130225655.402159-10-stuart.summers@intel.com>
	 <20261130225655.402159-18-stuart.summers@intel.com>
	 <sashiko-outbox-242199@kernel.org>
In-Reply-To: <sashiko-outbox-242199@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|SA2PR11MB4940:EE_
x-ms-office365-filtering-correlation-id: 7c2d6c33-67fe-4968-c62a-08df4f3806c9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: jRwrzp7OqU12X4i/gt8sBiLB28w54LUR29b63lJHG9Vu1gmju1F3MxbIBgBAm+P50iR0/+cmR1u2Vw6mq+XzMl/VYh3ukAe/HoIZd9hlCJXEWlqgE9ya4B4P9Eq20iEIdQOiNF94Usm5ElhY4W0H5fn1KWRiskmvIGQ+c4PyoVLQGNR3oHsEuHnExda9c8BC4s8BydNMk5gD05j35LmmJksJFVhpG90uNIKLVe1UUkyEJaYwIKnLVTOfPxk4lljD9ipgKTJ3lx0miJHK1+71AHNcNBunkfKllSH6Xu7Qjt6YTUkXB+J0WRsSpw8QAPaSd2Bcf3qGH1ob7ljPDQpD6vK5rv/+XY0PMxPTq6800LxRR4K8ncLru0YILUhS+BiUPmPS31uXFSgYZydF0ERZVP1L449HcyUNGjsEZHoYBwBjCv7Ncu45mubxmFh5ZNmMT8kx2PV91doCup10VCHAtCoBQXUlI84ctJv7sXjgAkvlAH8xPIa4dD95bVWbb1KxKm+7/q9iqryv0ZDz5zTjHBtNfBCUdKQpaLKXa9Z788a+9huWFknpPCHWQis62+m88epAJjVkRG/tK38+YOFd2U0QnamR+3LFVUU6W3QFy6lD+YmRjlfyfNxvD4ISELmAV3AvFDVqaLObKBoJNw6KHxA3U2Hbm524gXjkMSu1YOeYPeGzi8Er5iM6syyiEInqpR1gY0JO12LEuUzhfK7hfQ==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?T2h6bEsyYURiRXdyTDhBaG5XZFB5RmZUcHo4aVArWDRRdFQrTmhLVjRTa1o0?=
 =?utf-8?B?YlNWdlE5NW11aUI3aE1udHFza0xvRzRXUU4yZko3NEhMN2FmQXdOdFhMT0F6?=
 =?utf-8?B?cnM3aWFJM2VXYUhwZ2tCNVdjMERxMFlPdm5TbjhhWWV6dm40UGs0Ym95bmNL?=
 =?utf-8?B?V1ZHNit3VkN4RE0wS0EzUEhRMUs4UU9GM0ZTTEpybTJ3dHExQjRqa2MzK0Jo?=
 =?utf-8?B?cDlpejJYQzZQQ0Q3WXpWWHg4QTNuU1h3c1JyOTAwZzJkZDNYaUJycE5tdTRa?=
 =?utf-8?B?MWRrUFJlTldZaDF4ZHJFMEd5eWlJajV2dEdqQnF3QlFqUGFIdUFobmNLdnZn?=
 =?utf-8?B?bzVUTm1UK0JCbVQyclNiY3VOQ0pkSjlManpoeXpOZElpNForMXNmQ0NVaXBF?=
 =?utf-8?B?RkdibUk0cHV3cFFVS00rbDVRUGd6dXJBaTU5YisxMzRzV1hwb1ZLMnRUbEpU?=
 =?utf-8?B?WitsL3J0SFVGK0JMTk0ra3FXZHlYVnAwT2pLZlJFM2NlanlyZTgvenJ6S0FD?=
 =?utf-8?B?cUlnVWRJTjJYSXhFUnhqYmJJcmdlaTZqN29WZzR1K3k2cjlmZ1MvUE11c21l?=
 =?utf-8?B?dkgvMGU0UE9XZXJpdWx1c0hDbmFlR01Hd1dIRk1hQjU0dUZCN0xVMVlndExQ?=
 =?utf-8?B?MTRPQ1l2UDlkckdpRms5aEs0aXpnem12aHJwUjgrTTZSNDExRVRUQ05yQ1l4?=
 =?utf-8?B?NTRCa045TFBZWm5XSzZwNk5EUW4vcVRYTnpJbFFMK2YxTUVzK3AzMkVldEh0?=
 =?utf-8?B?N1VaNG9hc2RrU053VFV5ZXJMTlhuZVBIOVBpcWw3ek8rWXk0VTNCemJZUlhz?=
 =?utf-8?B?V2pGd3hnZ3ZrOG5LOVpRbGNzM2ljZUlzTURSeXVZMUc0OHUybnh0TE8xSHJH?=
 =?utf-8?B?S3A0QjVWd1Y3Ty9hWnFqdi9vRzJGSVBaNFlFbjg2WGFTL3pHYUxQa0pHVWhj?=
 =?utf-8?B?VGxwZk5Gc1JLRmNCYnI2L3JXZlEvOS9xQWtDU2xnQlNXRVpEcC9LUkRnMnla?=
 =?utf-8?B?UTRiUUVzWEo0OVp2R2RYc1RUK3N0WktLQ1NTQUkyQjdKVFc4WmFwZEExbkZP?=
 =?utf-8?B?WVQ2WUs1eHd2d2NqaG9DWlZLWHVGYk5NN0RKVS81VXZLcytEWUxsRzV1MndY?=
 =?utf-8?B?MzErNnkwdXNBQk0yTUR3ZU5wRFd0c0YxTEZieXArcWJJY2labUJIRmRzYXo2?=
 =?utf-8?B?QzRIUlg1SDVBTG1oN29QSXRYdGN3TVU1d0o1MC9wVGRMaHNjdVFaQWJYK2Fr?=
 =?utf-8?B?eHZLYzU0blM4dlVGaWpmRVlHYnFCdFMrcXJrWVJCd2VMSlNMUlNWcTA5N3Fs?=
 =?utf-8?B?eG5tQ2dNdk41c0xzRDRMVVpKWUVOQVNGOHpOTm1DT24wT1VnazNsdXU4Wmtq?=
 =?utf-8?B?WFhicXdtaEVadnJKU3RrY0tSdk1BOXRQNkhMamZSR1Q5SlVPUDhkZHdiOXls?=
 =?utf-8?B?bzY0K2ZIallCS29Qdk5wNTVScUROWmxINUY4cVdHSkNkYnRXMWcxVVlkN3Bh?=
 =?utf-8?B?T2JUS29FVVAxN0VJbFBvRG55eGI5QWVuREhWd0F6THY2QlBJNTZZdzJOQnph?=
 =?utf-8?B?azRqeFl2bEtzREhSRFp6THZXdkNmRDcxTG5odE1zWHhaOC9VNGNNMWhVVEdX?=
 =?utf-8?B?UkNGdnp1Tnd2eGZ4bjZ2OG1YdWM4YVIwRElvb3VwT1U2bWxCOWlzaDBOYVJ5?=
 =?utf-8?B?RVVNdWkrWUdTQXZWRUhZcE5LOTVGTnl2andaWEJBR2FObzg2TVF2cGdmUWN2?=
 =?utf-8?B?bXBybENuV1BjOFd6ZVJLSXdKK1BRL3UzRE1YN2FoY01zY2diZkNaZzZmTy9I?=
 =?utf-8?B?RVp6Lzg0TFBSRWVxTFMwZElTcGpIeUJVQ1g0bndxNDNMZktxbjRvM2tIVkto?=
 =?utf-8?B?WUNRSzNpbHhLQVc5cUxlMWJVL1c1U09qaHNLUW9vMFgxaFpnNkMvRjhDYjJI?=
 =?utf-8?B?NlY5cDZCY2J5TXZLNU9VUVA1dnVLdGFqempDT3pjTEJEdVIrNXUwWHZaYTBE?=
 =?utf-8?B?UHBucCtFOG1jM1BUMzVRT2MyRnBqOFBtWVJiM1Y5RHZHUngwK1hkWDBCWjNh?=
 =?utf-8?B?SWR5Y2pjSVdtVU45OVJyV3A0eDBpeFZsdzdTMWVOaDZ0N0o4NjFsVmRMVDlX?=
 =?utf-8?B?Z2h2bEdFOFVtb0N0MGhsL0FOR0Fpbk1UajVYYU1RRWVhc2JZaDQ0UnBjeGR4?=
 =?utf-8?B?bXZNSEFNa1VsRWxhU0ZqMXNmd1Axc2Y2d01qbXZwSGRPQ01PdkRpaUVlUXFq?=
 =?utf-8?B?WEloUzFsSXJvZVJCcFI4cjRYRm1zYUljS3FmazVxbjcyTkEwNEV0MFVQeUE2?=
 =?utf-8?B?bllVTTlxa2E0TFhLQ3k0ZDFXM1RYeDVLVmtxck5KWDZlL2g1YmZwOTFhR2Ix?=
 =?utf-8?Q?6R1GaUZ6np2Az8uc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4CC44C058A01CF46B32AC930A1CFB218@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: DgyfrapOamfjTkdRDLr1yruY8H59LYIxuMMIXdTGQhwuGk5+Nd2nweIfVcvIU5EXrnnalq9SotqELsvrR1I1qjbipV+mWFPCJygHhxiAZq9EkqjC7N/ZLOYqic2GfapuJAdu+OTiLyIpqPoxA+HBMLgdwgwOzQeKyrKPVHA8HmQtXAV6r+JebARNE7Ri+a+o5c8uR40X4PPcdZm2MNefbZ4n/NXHaADs2QgH2vmdlC/DBfDtfYAzeB/adJTLTFH0CavnOn23jiPX4Ugqy8Coi4YzNQPvAHq96LWjVKAe4FgjHwcXWHirqcCH2+9DqEr3t+sG1B1QbP8SKtrK01sSGA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c2d6c33-67fe-4968-c62a-08df4f3806c9
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 23:16:56.0210
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZYQEkt9+pyqZiW7XbkDHCf336PZUdDiTTgSpfAWDluYZijmhX5iYBUNGZXQyV/f1/sHzmgKHcxnR4/HinvbZeZHhzh7tCqAFB6PAFd0kVRs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4940
X-OriginatorOrg: intel.com

T24gTW9uLCAyMDI2LTExLTMwIGF0IDIzOjA4ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAxIHBvdGVudGlhbA0KPiBpc3N1ZSB0byBjb25zaWRlcjoNCj4gLSBbTWVkaXVt
XSBkcm0veGU6IHVuZGVmaW5lZCB4ZV9jb25maWdmc19kZWJ1Z190eXBlIHdoZW4NCj4gwqAgQ09O
RklHX0NPTkZJR0ZTX0ZTPW0NCj4gLS0NCj4gDQo+IGNvbW1pdCAwNzVkZmNhZGFhZTk5OTZmNDU0
MTUzNTU2ZjJlMDEwZTQzODI2NzZhDQo+IEF1dGhvcjogU3R1YXJ0IFN1bW1lcnMgPHN0dWFydC5z
dW1tZXJzQGludGVsLmNvbT4NCj4gDQo+IGRybS94ZTogQWRkIGEgbmV3IGRlYnVnIGZvY3VzZWQg
Y29uZmlnZnMgZ3JvdXANCj4gDQo+IFRoaXMgY29tbWl0IGFkZHMgYSBza2VsZXRvbiBkZWJ1ZyBj
b25maWdmcyBkZWZhdWx0IGdyb3VwIHVuZGVyIGVhY2gNCj4gWGUNCj4gZGV2aWNlIGNvbmZpZ2Zz
IGRpcmVjdG9yeSB3aGVuIENPTkZJR19EUk1fWEVfREVCVUcgaXMgZW5hYmxlZC4NCj4gDQo+ID4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS9NYWtlZmlsZQ0KPiA+IGIvZHJpdmVycy9n
cHUvZHJtL3hlL01ha2VmaWxlDQo+ID4gaW5kZXggMzE5NTVjOTI3N2IyYi4uNDFhOTFmNDhmZTJm
NSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0veGUvTWFrZWZpbGUNCj4gPiArKysg
Yi9kcml2ZXJzL2dwdS9kcm0veGUvTWFrZWZpbGUNCj4gPiBAQCAtMTY3LDYgKzE2Nyw5IEBAIHhl
LSQoQ09ORklHX0hXTU9OKSArPSB4ZV9od21vbi5vDQo+ID4gwqANCj4gPiDCoHhlLSQoQ09ORklH
X1BFUkZfRVZFTlRTKSArPSB4ZV9wbXUubw0KPiA+IMKgeGUtJChDT05GSUdfQ09ORklHRlNfRlMp
ICs9IHhlX2NvbmZpZ2ZzLm8NCj4gPiAraWZlcSAoJChDT05GSUdfQ09ORklHRlNfRlMpLHkpDQo+
ID4gK3hlLSQoQ09ORklHX0RSTV9YRV9ERUJVRykgKz0geGVfY29uZmlnZnNfZGVidWcubw0KPiA+
ICtlbmRpZg0KPiA+IMKgDQo+ID4gwqB4ZS0kKENPTkZJR19VRUZJX0NQRVIpICs9IHhlX2NwZXIu
byBcDQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgeGVfdHJhY2VfY3Blci5vDQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gRG9lcyB0aGlz
IGZhaWwgdG8gbGluayB3aXRoIGFuIHVuZGVmaW5lZCByZWZlcmVuY2UgdG8NCj4geGVfY29uZmln
ZnNfZGVidWdfdHlwZSB3aGVuIENPTkZJR19EUk1fWEU9bSwgQ09ORklHX0NPTkZJR0ZTX0ZTPW0s
DQo+IGFuZA0KPiBDT05GSUdfRFJNX1hFX0RFQlVHPXk/DQoNClllYWggdGhpcyBpcyBhIHJlYWwg
aXNzdWUuIE5vdCBzdXJlIHdoeSB0aGlzIGRpZG4ndCBwb3AgdXAgdGhlIGZpcnN0DQp0aW1lLi4g
bGV0IG1lIGNsZWFuIHRoaXMgdXAgYW5kIHJlc2VuZC4NCg0KVGhhbmtzLA0KU3R1YXJ0DQoNCj4g
DQo+IFdoZW4gQ09ORklHX0NPTkZJR0ZTX0ZTPW0sIHhlX2NvbmZpZ2ZzLm8gaXMgYnVpbHQgaW50
byB4ZS5vIGFuZA0KPiB4ZV9jb25maWdfbWFrZV9kZXZpY2VfZ3JvdXAoKSByZWZlcmVuY2VzIHhl
X2NvbmZpZ2ZzX2RlYnVnX3R5cGUsIGJ1dA0KPiB0aGUNCj4gaWZlcSAoJChDT05GSUdfQ09ORklH
RlNfRlMpLHkpIGNoZWNrIHNraXBzIGJ1aWxkaW5nDQo+IHhlX2NvbmZpZ2ZzX2RlYnVnLm8uDQo+
IENoZWNraW5nIGlmZGVmIENPTkZJR19DT05GSUdGU19GUyBpbnN0ZWFkIHdvdWxkIGluY2x1ZGUN
Cj4geGVfY29uZmlnZnNfZGVidWcubw0KPiBmb3IgYm90aCB5IGFuZCBtLg0KPiANCg0K
