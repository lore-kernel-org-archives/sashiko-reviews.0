Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877421;
	b=dUZ6+Vjy3mwVcFEx/SQS6CclJBmnN5ZP1jNeUl0UCabGGXvywSoRVFpTNdwSYb8pkPfO
	 pl8zK/BUCg2cqS7g8dHwWAGRo/J+oCICxf68g5ofM/xNlMTrTcQxWx1as81+YucPRXell
	 DPcaynHOB4ja9+lnTMQ8SD5jp3iq6I+tWI0PmuW0xYymzy9xUzgkR+g5n+wC2GFWm0WeR
	 IXGB45BEY80AFXhj7j+g+DfY9pznlGVIeqP8lCzGYLy80nMwHkLV6lzYxygpFP1bCdP+K
	 m5gnPhmKTvmGdRINuMiFjIKhj0lLGKQ9XpiHNsBgY+mP4gxvf6yNtQDE9fZp9lhOO1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877421;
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
	bh=sAdA1ZKMEcLmoe8LtajL4+Zf6Jj8LZWEwpZnEspwU/U=;
	b=wDNiO9JCIzl3CkhN9H3Hn2yc6Cu0FRUlKjYE3GPG6ozZLjcRTJiWd02FqCuLYSBa83TC
	 DWLy3Uzh8c+O4O+cInDdlZfQoodMknzrH0gfGu1OOgzBmuSysaIJh28JnEsRsij01S0Lj
	 wJjbLAPFZGS1yqHUHLZUbnV/fCMEj1kc31IgWDluIRaLglAUhiXPf9+umVMLnFRKrt0Rq
	 xM6Jk/zaRhRK6cXfcMsvHfwHBU0iGxHZiG4E3/71X+jWG53kMGVDFnWPa0McS2XxRGSar
	 BBsLJ7qsFRV9lYRl2txIzCdLQF3LNEQlv05TEaiERx8Bx3HDw0sD62F/Exc7LWzHDew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bMohLmGo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA02606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bMohLmGo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796877420; x=1828413420;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=sAdA1ZKMEcLmoe8LtajL4+Zf6Jj8LZWEwpZnEspwU/U=;
  b=bMohLmGo6QacwzXSkA71tpBnPMfnux4MvZCpRlBzgc/rM8WQolKFtpmy
   gIULWArT+HNHVeTLzeWljyJ8WwJ2cz9VJ/LYn5xApKuY7/jaszml0d5mN
   B6RaduI++JBTuhUNvCsDbuKpjDO6csAMzM94OH4H69bZL6RQh0bDKIeMd
   zOfLuV2GDxv/ayD5FxtrkE90Ahca7wFwZQWPIGvqEsrYxYDDIrIRnHb/I
   SQVA4BHZ3gzQA/EYQVB8CKy6UKAK+i9Wagqmh7BfatK/XufSKoQzAGuQP
   MLXIpQOBCO6Wnm6Q8gmpB2M+r2I7zjD74C6LkSupF5t+WqfD6VSDkbXRw
   w==;
X-CSE-ConnectionGUID: EnefTiGsS7m/3mfaHaSJCA==
X-CSE-MsgGUID: ZTtc7+PLSG2IY7NbhWuY9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5786238"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5786238"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:36:59 -0800
X-CSE-ConnectionGUID: VzePNhgvQ2WjgdSu9tHS+w==
X-CSE-MsgGUID: 0O502natT0O/sFDqWP7EiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15280505"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:36:59 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 20:36:59 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 20:36:59 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 20:36:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HegTrXT723UScqPrh2uU+/fry1sJfngghNHeY5UXrE3F9YWnYwRR+2jfJSnKIrEj1B/Yw5fVbzYximlEeWkWfz3qz/fpX+JE5OylehJRVrsX2cCrFuhUemytUdwNNQ3VFdgt2tSr0C25EJ6+m8iyyDBPHd9wC0U6+9n0RzM0O+P1t3GH2OhGKfl9v2wbhZ8xyLQTMSTeeAhRriu+7nf4t+rSrwNdFTXXBBcc3ryw6xzsvRt7FnCgoldD/CAw1sKldO3PtSInyQXnixA6IOUe3yyObGmubIk2T6WL4I0MkvuChpAfO31u065p4Mld3UzequbokG6LX/sAE+m92/90Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sAdA1ZKMEcLmoe8LtajL4+Zf6Jj8LZWEwpZnEspwU/U=;
 b=m7OKiGNHvyZiZX1r7BMA/oD9K4LMscRfbw94nmDhIHaZugyykenNFG064bSCRHjJZbrDMNNQ+esQ69PIqy9PuW6y1PY+j12qEUkGkX38CtnnX+hVQpmq7AlxYP7k6xMs3Qg0I5Ss/HS79Nszz+QSdGsRH/Tg0PohRuY7d+Rfel24XGyvP7LVwkM/bJ2280g4uq4pWdo+WoaM2Lq5o8SmSn1gAT43vDAwm9QVBkWjLqreLWvXT3TY/awv0QT2r7TLFXbQ4BoWKjI33ka7Gm4PaXUSSvm8teUNwC5Nu+ELWmdOPLkdzie5HUhA/ErcSfSaR94W7dbILV7JWt0aCdCcTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SA3PR11MB347531.namprd11.prod.outlook.com
 (2603:10b6:806:52d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 04:36:55 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 04:36:55 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: RE: [PATCH v6 15/17] drm/i915/dp: Apply link training fallback to the
 whole tile group
Thread-Topic: [PATCH v6 15/17] drm/i915/dp: Apply link training fallback to
 the whole tile group
Thread-Index: AQHdiFwLaFdBrdBgYUylZUOVbmwEwbdVrUoAgAABvwA=
Date: Thu, 10 Dec 2026 04:36:55 +0000
Message-ID: <DS4PPFE901A304F4D6434E7D307D167CE7AE3542@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261210040711.3662842-1-suraj.kandpal@intel.com>
 <20261210040711.3662842-16-suraj.kandpal@intel.com>
 <sashiko-outbox-260180@kernel.org>
In-Reply-To: <sashiko-outbox-260180@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SA3PR11MB347531:EE_
x-ms-office365-filtering-correlation-id: 2d5034a0-dc97-476a-1184-08df56773826
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261009223027099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|4143699003|56012099006|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: r9804HsPpwsbCUwC8HEj4eONt8M463yr/U6ZdF2Mq/aX9OjFUuEPly6qWAKWvJ4PRLqc8w+tB0IZBlJDpXLvu/tbfpypMoiXgXOff1WlAM3tZsK96B9fNMGvpKj/qGdqb3LneXNecE6uEVHaTT3CCLPoh2xImH6iBLoFk67ZdYnk1v1PZgAnMGzdi6R7OvPXkxF4EnhsrDNdBwIZao48js9OfDBHEfskjXN+0LZQA6Rwc+hUDAEeysegaWs7guyA1BIUOals+WCSeMkwmKVc/wDVCzm+6+1ByEZVZyis5iCsHkY9yeLVhi5a2R94lgtvjUj6rQgYQZJwsS22LMiI/uUTXSHwuWuQFAmPKxdX6cS+ThMqePHI7HKLCv6r/2KDT3SfinQ2rF/hM+cJqMYT+c+1MshKLlP9ZaWTH+Aqc3KD21PJoswcjBhcEtLMmbcnI0aiApUqlLiPMNa8i/eqpsa/sPkJxfOqmqy4u9qsUITxUKw8EzbCQ3bmyj7EEmE90cKtXgegBboqysku7v15ZvLEWF+5wx7zMQr1+YbjVqtMfBnmAUjPC3CwCwJ/uwQPHUGaJ3t4fG05NWwGrAS4m8Gse17o6Z7vBU6LxNQ79rt+ztzhltlel3ip16kT9r9v8Dw/W/VSn/Yc0nlWAsaigz3UijMhRuL+vQe41fIYkt4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(4143699003)(56012099006)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aFBYcGx0TERWdnp0UjlvYXVHSUNvWmFpMjFxQ1FQWDhtclFkcURWV0QvSVhW?=
 =?utf-8?B?S3VTc1N0bHA3UnNMb2Q3WnZCTHNuVUJKeEFZeTRBcklCNlpZRnJmMkpQaHJq?=
 =?utf-8?B?YU9UOStFY2x3RXFoQ0NCdStTTTUvSVduK0RsdUl4WDcxUlZBU1U2V09ldzdv?=
 =?utf-8?B?c3hLbXMyRmVabCtxV3UxRHY3eC9HZnl1K0FhbmlHR0NXL016RjJJUUUvTjZG?=
 =?utf-8?B?em5vY2ZwM09KRUxZNk91NTI0bkgxSDlYNUNaVmpTQ1VtQlhOdWdXWmRaNStM?=
 =?utf-8?B?blVJRFQ5ejdxaEJiSFYrdDFnRVZVZ2VmWUpNN0wvVVpMbzVSd205REQxeStw?=
 =?utf-8?B?MXZQM2lhS05tTCtRU2o0WWNXZHdUQ1REVlZaYW5JT0V3cW9PNVd6cHJSK0o4?=
 =?utf-8?B?aS9Vdmt6NmNiZFU5bXpmSlp3dzdJZktYOFdpeTV1ZGZNbmtoMDJsWVVROENG?=
 =?utf-8?B?YlZjWWt5OFFTL2tLVmg4LzJNQU1DYUZkQzhjRXpxWEZKQ0ZPUWZid3lvS1JY?=
 =?utf-8?B?anB5c3p2OEptRFYyQkVFK21FdDByQVErQU5BVFAvZlcwNjgyWXN4WldDK0Ju?=
 =?utf-8?B?WEdNSUpWSmVpSzgxZFI1UENDUmp1dEs2dDcvWGtwcGYvUUlzei9ZbGd2MEl4?=
 =?utf-8?B?cDYrUFNnNTZ2UXlWT1RPY0FnN0sxc0FwUElOMjRoN20xTDBoNGRLd3dZRk9K?=
 =?utf-8?B?Tk8xZlVtL3YvZHlFcjFDNmpRb3djbnMvaXU3b0V1VXoxc3dVZTdRa0x3bU5U?=
 =?utf-8?B?aENQZ1NBNTRhanN4N1NYbVFuUHFXKzRIMTdqTzZPMk94bE1hU1JWelBKalVn?=
 =?utf-8?B?d092RTFtdzk1UEtCS1B4aUtMcnVGcEFWdlBjbXBnR0R6WVNKUlZTRmR4c2J5?=
 =?utf-8?B?OHorNGdyYUQyNjZzMDNnN1dhSEpHd1IrMVdQUTE3SUpDNnUvdGxNcVVvZ1pi?=
 =?utf-8?B?dSsyQk4vbFV3OXBXRk05Y2RaTUNsTXNrczBNQnNicGRjWndlQ3NmRTBlRldu?=
 =?utf-8?B?VXJyZTRDN2NKTytud3ZHT3Q1ZTdwQkYwUFZJMlpvMGRUSGZEZW4xak4zaE9L?=
 =?utf-8?B?QWxXYktveTVmblZFaHVsK05DS1RwOVdvaG11NFhtSFllNm1GWjdJM1NWY1BF?=
 =?utf-8?B?YXBZZUE1YkkrY0pwa042TGVTd1hDbkRDNFRraEExNldSMXF0OW14YktDaGVs?=
 =?utf-8?B?WHJoZ3VrWmRMUzNjendxU0NaY1dMZFpzcEUyQkVsZnU5ZjJTbVJ2ZEhjbldB?=
 =?utf-8?B?ZXppK1NGVUdtVG12Q29US2tGdmwyTDhvL1YzL1kvSS9FbnVNTndHalkrNGtU?=
 =?utf-8?B?KytLcmlSR2tpVmY0M0VlZWhnS2FiSTB1Umsydkp2elBvY3N5aitYZXdieTZN?=
 =?utf-8?B?Y0lpcFBtUTczSnpySGQxUlRmNDZBd0tPYjRVRWU0R1RaNzBNZUdyd3NiTkkx?=
 =?utf-8?B?S3NZSHhnT0FkRElRNDg1RU1hbTJJZEVVNHNoQnBkdDcwQnNsVUlWQVpMdzR6?=
 =?utf-8?B?L0JkYklSb2htazVOT2RwWkdZT0twRkhIK3hVODdCcVQyUGtmcVFHZ29VNGtR?=
 =?utf-8?B?V2dwUHdhdE0rRHZoaUEvQldzTmJUekRqSnNmbmc0UXBlMWxsN1BCbG1OUjZu?=
 =?utf-8?B?cW1CdzZVb1d0RmEyTHlYVTR6bGc2RWc5RSttL1NSNnVsOWV3LzVqWTZ6RnZ2?=
 =?utf-8?B?SHNlUHRVaEk0YXpmRDBFdWNSVnczK0dHUS9iNnFjT3pxVG9YRW94RVV5bkhD?=
 =?utf-8?B?RHJhb09qS2prdDlHbmtxWmJqYWdRaHNWTktNOGdTNUx4NytGNU1iWklxOWlM?=
 =?utf-8?B?NXRQVTVHRklDOFhlY1loRG03TTZzY01JVklzQ1YxbThrcXhaWHVmeEpackV2?=
 =?utf-8?B?aHVRaEFKc2tCZzNkWXlDMzgxbVBkU3ZSZGRPR1NzYklISGtRYVdnZlpVM2Zs?=
 =?utf-8?B?VGxyOVVaN0tTdlhUQk1GekhxZTBjejhlK0Vld3kvbzRzQ0pSa1B0VzBEYmRS?=
 =?utf-8?B?ZGJlVVdmQmdCb2YxQ2xtQnhSSUpHa2ZrTC9XeUQ3cHN5T1VxWEprZ0FQcXBX?=
 =?utf-8?B?UlZVVzJRTUx4c1RqUVlEc2JoWm1yZHdrSjlsYVBRUUlHL2o3SnZxaVhJVERq?=
 =?utf-8?B?VjRId2tHL1ZBeVdTakY0YlJtdUdaV0cwRXdNZVJ4OUpLMTJ6eHBJRWpieTdG?=
 =?utf-8?B?K1BhWE56aHlpQWY4UFIvaEF3VllmSWpHS3F4ZjdSUjN0a0tMZUEySE1TZGRS?=
 =?utf-8?B?Tmd4NjBMK1JLRDlKRElMc3c1MWFkeFNCTnF0KzhVTVk4ci8zcVcvc3dKL0VL?=
 =?utf-8?B?NHo2NlZtZnJLR1dwN0lWUWtxVmYwQWJXL2UzZUZWcHhrdnJFNm5TZz09?=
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
X-Exchange-RoutingPolicyChecked: Wa8HPPEIxqbRzUMMsbMQU6m1bLpCqJINZmi8j2nkcbP+PaE4DFh6huiT6C9V++JpqzhIMoXoYHXJ9Ojt4GvC52XmdmimwTzqP1NcrbxqT/7o/UDigv6ZHFIo28DNQsYwcFVfcQ8APwAqlyMLQ0WzojL2Zxq3+O0HXYvBGz9y4qv/l0kAu8g3XxtTriJZP3lrR8yMQaHKMyuLu4uTPGqQCbwrwra+VwvpAIRlFSSogUwYHp1jfwkvl4bSFLneuFDBqOo2IpJ5RvvgwxZEzq9fuatbgCsBzmMRB8FqsiO3rxzRaKe+lupzMdDTn5Ibq/CZsEEYnZSQ1d4AKxW03V3aQA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d5034a0-dc97-476a-1184-08df56773826
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 04:36:55.2977
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: V/VdnPeUaqFPfipcryNu++FT50AWO0avsB2Knok+NjzscTAC850L9a09EwwTSaEGJahrBEZwII7xa5o3jwvC6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB347531
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMTAgRGVjZW1iZXIgMjAy
NiAwOTo1OQ0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjYgMTUvMTddIGRybS9pOTE1L2RwOiBB
cHBseSBsaW5rIHRyYWluaW5nIGZhbGxiYWNrIHRvIHRoZQ0KPiB3aG9sZSB0aWxlIGdyb3VwDQo+
IA0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBm
b3VuZCAyIHBvdGVudGlhbCBpc3N1ZXMgdG8NCj4gY29uc2lkZXI6DQo+IC0gW01lZGl1bV0gZHJt
L2k5MTUvZHA6IHVuc3luY2hyb25pemVkIGxpbmsuY2FwcyByYWNlIGluDQo+ICAgaW50ZWxfZHBf
dGlsZV9ncm91cF9mYWxsYmFjaygpDQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvZHA6IHZlcmJhdGlt
IG1heF9saW5rX2xpbWl0cyBjb3B5IGFjcm9zcw0KPiAgIGhldGVyb2dlbmVvdXMgcG9ydHMNCj4g
LS0NCj4gDQo+IGNvbW1pdCBlMmYzZTlmNDkzN2M0NGQyZDk5ZTU0OWY5NzQyNjYwMzZhNmVmNDA2
DQo+IEF1dGhvcjogU3VyYWogS2FuZHBhbCA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+DQo+IA0K
PiBkcm0vaTkxNS9kcDogQXBwbHkgbGluayB0cmFpbmluZyBmYWxsYmFjayB0byB0aGUgd2hvbGUg
dGlsZSBncm91cA0KPiANCj4gVGhpcyBjb21taXQgcHJvcGFnYXRlcyBsaW5rIHRyYWluaW5nIGZh
bGxiYWNrIG1heCBsaW5rIGxpbWl0cyB0byBhbGwgdGlsZXMgaW4gdGhlDQo+IHNhbWUgc3luYyBn
cm91cCB0aGF0IGFyZSBwYXJ0IG9mIHRoZSBhdG9taWMgY29tbWl0LCBhbmQgcXVldWVzIG1vZGVz
ZXQNCj4gcmV0cmllcyBmb3IgcGVlcnMgd2hvc2UgYWN0aXZlIGxpbmsgY29uZmlndXJhdGlvbiBl
eGNlZWRzIHRoZSBuZXcgbGltaXRzIG9uY2UNCj4gYm90aCBlbmFibGUgcGFzc2VzIGZpbmlzaC4N
Cj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
ZHBfbGlua190cmFpbmluZy5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX2RwX2xpbmtfdHJhaW5pbmcuYw0KPiA+IGluZGV4IDFlZmM3OGIzMjlhNjkuLmNiMTQ5OTg4
MDBhMjcgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRl
bF9kcF9saW5rX3RyYWluaW5nLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNw
bGF5L2ludGVsX2RwX2xpbmtfdHJhaW5pbmcuYw0KPiA+IEBAIC0xOTg0LDYgKzE5ODQsMTAzIEBA
IGludA0KPiA+IGludGVsX2RwX2dldF9saW5rX3RyYWluX2ZhbGxiYWNrX3ZhbHVlcyhzdHJ1Y3Qg
aW50ZWxfZHAgKmludGVsX2RwLA0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiArCS8qDQo+ID4gKwkg
KiBUT0RPOiBUaGUgZmFpbGluZyB0aWxlJ3MgbGltaXRzIGFyZSBjb3BpZWQgYXMgdGhleSBhcmUs
IHNpbmNlIGFsbA0KPiA+ICsJICogdGhlIHRpbGVzIG9mIGEgbW9uaXRvciBhZHZlcnRpc2UgdGhl
IHNhbWUgbGluayBjYXBzLiBPbmNlIHN5bmMgZ3JvdXBzDQo+ID4gKwkgKiBzcGFuIGxpbmtzIHdp
dGggZGlmZmVyZW50IGNhcHMsIHRha2UgZWFjaCB0aWxlJ3Mgb3duIGNhcHMgaW50bw0KPiA+ICsJ
ICogYWNjb3VudDogcGljayB0aGUgbG93ZXN0IGxpbWl0cyBpbiBmYWxsYmFjayBvcmRlciwgY2Fw
IHRoZSByYXRlIHRvDQo+ID4gKwkgKiB3aGF0IGVhY2ggdGlsZSBzdXBwb3J0cywgYW5kIGhhbmRs
ZSBtb3JlIHRoYW4gb25lIHRpbGUgZmFpbGluZyBpbg0KPiA+ICsJICogdGhlIHNhbWUgY29tbWl0
Lg0KPiA+ICsJICovDQo+ID4gKwlpbnRlbF9kcF9saW5rX2NhcHNfZ2V0X21heF9saW1pdHMoaW50
ZWxfZHAtPmxpbmsuY2FwcywNCj4gPiArJm1heF9saW5rX2xpbWl0cyk7DQo+ID4gKw0KPiA+ICsJ
Zm9yX2VhY2hfbmV3X2ludGVsX2Nvbm5lY3Rvcl9pbl9zdGF0ZShzdGF0ZSwgaXRlciwgY29ubl9z
dGF0ZSwgaSkgew0KPiA+ICsJCXN0cnVjdCBpbnRlbF9jcnRjICppdGVyX2NydGMgPSB0b19pbnRl
bF9jcnRjKGNvbm5fc3RhdGUtDQo+ID5iYXNlLmNydGMpOw0KPiA+ICsJCWNvbnN0IHN0cnVjdCBp
bnRlbF9jcnRjX3N0YXRlICppdGVyX2NydGNfc3RhdGU7DQo+ID4gKwkJc3RydWN0IGludGVsX2Rw
ICppdGVyX2RwOw0KPiA+ICsNCj4gPiArCQlpZiAoaXRlciA9PSBjb25uZWN0b3IgfHwgIWl0ZXJf
Y3J0YykNCj4gPiArCQkJY29udGludWU7DQo+ID4gKw0KPiA+ICsJCWl0ZXJfY3J0Y19zdGF0ZSA9
IGludGVsX2F0b21pY19nZXRfbmV3X2NydGNfc3RhdGUoc3RhdGUsDQo+IGl0ZXJfY3J0Yyk7DQo+
ID4gKwkJaWYgKCFpdGVyX2NydGNfc3RhdGUgfHwNCj4gIWludGVsX2NydGNfaW5fc3luY19ncm91
cChpdGVyX2NydGNfc3RhdGUpIHx8DQo+ID4gKwkJICAgIHN5bmNfZ3JvdXBfcHJpbWFyeShpdGVy
X2NydGNfc3RhdGUpICE9IHByaW1hcnkpDQo+ID4gKwkJCWNvbnRpbnVlOw0KPiA+ICsNCj4gPiAr
CQlpdGVyX2RwID0gaW50ZWxfYXR0YWNoZWRfZHAoaXRlcik7DQo+ID4gKw0KPiA+ICsJCWlmICgh
aW50ZWxfZHBfbGlua19jYXBzX3NldF9tYXhfbGltaXRzKGl0ZXJfZHAtPmxpbmsuY2FwcywNCj4g
Jm1heF9saW5rX2xpbWl0cykpDQo+ID4gKwkJCWRybV9kYmdfa21zKGRpc3BsYXktPmRybSwNCj4g
PiArCQkJCSAgICAiW0NPTk5FQ1RPUjolZDolc10gQ2FuJ3QgbGltaXQgbGluayB0bw0KPiBtYXRj
aCBzeW5jIGdyb3VwXG4iLA0KPiA+ICsJCQkJICAgIGl0ZXItPmJhc2UuYmFzZS5pZCwgaXRlci0+
YmFzZS5uYW1lKTsNCj4gPiArCX0NCj4gPiArfQ0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+
IENhbiBjb3B5aW5nIG1heF9saW5rX2xpbWl0cyB2ZXJiYXRpbSB3cml0ZSBhbiB1bnN1cHBvcnRl
ZCByYXRlIGludG8gYSBwZWVyDQo+IHRpbGUncyBsaW5rLmNhcHMtPm1heF9saW1pdHM/DQo+IA0K
PiBpbnRlbF9kcC0+bGluay5jYXBzIHRyYWNrcyBjb21iaW5lZCBzb3VyY2UsIFZCVCwgYW5kIHNp
bmsgY2FwYWJpbGl0aWVzLCBub3QganVzdA0KPiBzaW5rIGNhcHMsIGFuZCBjcnRjc19wb3J0X3N5
bmNfY29tcGF0aWJsZSgpIGFsbG93cyBwb3J0IHN5bmMgYWNyb3NzIHBvcnRzIHdpdGgNCj4gZGlm
ZmVyZW50IHNvdXJjZSBsaW1pdHMgd2hlbmV2ZXIgdGhlaXIgYWN0aXZlIGxpbmsgY29uZmlnIG1h
dGNoZXMuDQo+IA0KPiBPbiBhIHBsYXRmb3JtIHdpdGggQzEwICg4MTAwMDAga0h6IG1heCBpbiBt
dGxfbWF4X3NvdXJjZV9yYXRlKCkpIGFuZCBDMjANCj4gKHVwIHRvIDIwMDAwMDAga0h6KSBwb3J0
cyBzeW5jZWQgYXQgNHgxNjIwMDAsIGEgQzIwIGZhbGxiYWNrIHRvIDJ4MjAwMDAwMA0KPiBjb3Bp
ZXMgMjAwMDAwMCBrSHogaW50byB0aGUgQzEwIHBlZXIncyBtYXhfbGltaXRzLCBzaW5jZQ0KPiBt
YXhfbGlua19saW1pdHNfdmFsaWQoKSBkb2VzIG5vdCB2YWxpZGF0ZSB0aGUgcmF0ZSBhZ2FpbnN0
IGNvbW1vbiByYXRlcy4NCj4gDQo+IElmIGJvdGggdGlsZXMgZmFpbCBpbiB0aGUgc2FtZSBjb21t
aXQsIFBhc3MgMiBhbHNvIHJlc2V0cyBtYXhfbGltaXRzIGluDQo+IGludGVsX2RwX2dldF9saW5r
X3RyYWluX2ZhbGxiYWNrX3ZhbHVlcygpIGFuZCBvdmVyd3JpdGVzIFBhc3MgMSdzIHN0cmljdGVy
IGxpbWl0DQo+IG9uIGJvdGggdGlsZXMsIGxldHRpbmcgdGhlIG5leHQgbW9kZXNldCBwaWNrIGlu
Y29tcGF0aWJsZSBsaW5rIGNvbmZpZ3MgYW5kDQo+IGJyZWFrIHN5bmMgZ3JvdXAgZm9ybWF0aW9u
Lg0KPiANCj4gWyAuLi4gXQ0KDQoNClRoaXMgaXMgdGhlIGxpbWl0YXRpb24gdGhlIFRPRE8gYWJv
dmUgY292ZXJzOiB0aGUgY29weSBhc3N1bWVzIGFsbCB0aWxlcyBzaGFyZSBsaW5rIGNhcHMsIHdo
aWNoIGhvbGRzIGZvciB0aGUgdGlsZXMgb2Ygb25lIG1vbml0b3IuIFdpdGggYSBDMTAgYW5kIGEg
QzIwIHRpbGUgdGhlIHBlZXIncyBtYXggcmF0ZSBjYW4gZXhjZWVkIGl0cyBjb21tb24gcmF0ZXMs
DQpidXQgbWF4X2xpbWl0cyBpcyBvbmx5IGFuIHVwcGVyIGJvdW5kIGFuZCBpdHMgYWxsb3dlZCBj
b25maWdzIHN0YXkgbGltaXRlZCB0byBpdHMgb3duIHN1cHBvcnRlZCByYXRlcy4gVGhlIHdvcnN0
IGNhc2UgaXMgdGhhdCB0aGUgdGlsZXMgcGljayBkaWZmZXJlbnQgY29uZmlncyBhbmQgcnVuIHVu
c3luY2VkLCB3aGljaCBpcyB3aGF0IGhhcHBlbnMNCndpdGhvdXQgdGhpcyBjb21taXQuIEJvdGgg
dGlsZXMgZmFpbGluZyBpbiB0aGUgc2FtZSBjb21taXQgaXMgdGhlIG90aGVyIGNhc2UgbGlzdGVk
IGluIHRoZSBUT0RPLg0KDQoNCj4gDQo+ID4gQEAgLTIwMDMsNiArMjEwMCw4IEBAIHN0YXRpYyBi
b29sDQo+IGludGVsX2RwX3NjaGVkdWxlX2ZhbGxiYWNrX2xpbmtfdHJhaW5pbmcoc3RydWN0IGlu
dGVsX2F0b21pY19zdGF0ZSAqDQo+ID4gIAkJcmV0dXJuIGZhbHNlOw0KPiA+ICAJfQ0KPiA+DQo+
ID4gKwlpbnRlbF9kcF90aWxlX2dyb3VwX2ZhbGxiYWNrKHN0YXRlLCBpbnRlbF9kcCwgY3J0Y19z
dGF0ZSk7DQo+ID4gKw0KPiA+ICAJLyogU2NoZWR1bGUgYSBIb3RwbHVnIFVldmVudCB0byB1c2Vy
c3BhY2UgdG8gc3RhcnQgbW9kZXNldCAqLw0KPiA+ICAJaW50ZWxfZHBfcXVldWVfbW9kZXNldF9y
ZXRyeV9mb3JfbGluayhzdGF0ZSwgZW5jb2RlciwgY3J0Y19zdGF0ZSk7DQo+IA0KPiBbU2V2ZXJp
dHk6IE1lZGl1bV0NCj4gRG9lcyBpbnRlbF9kcF90aWxlX2dyb3VwX2ZhbGxiYWNrKCkgcmFjZSB3
aXRoIGNvbmN1cnJlbnQgYXRvbWljIGNoZWNrcyBvbg0KPiBwZWVyIHRpbGVzJyBsaW5rLmNhcHM/
DQo+IA0KPiBGb3IgYSBub24tYmxvY2tpbmcgbW9kZXNldCwgaW50ZWxfYXRvbWljX2NvbW1pdCgp
IHF1ZXVlcyBjb21taXRfd29yaw0KPiBhbmQgcmVsZWFzZXMgbW9kZXNldCBsb2NrcyBiZWZvcmUg
c2tsX2NvbW1pdF9tb2Rlc2V0X2VuYWJsZXMoKSBydW5zLiAgUGFzcw0KPiAxIG11dGF0ZXMgcGVl
ciBsaW5rLmNhcHMtPm1heF9saW1pdHMgYW5kIHF1ZXVlcyBtb2Rlc2V0X3JldHJ5X3dvcmsgYmVm
b3JlDQo+IFBhc3MgMiBmaW5pc2hlcyBhbmQgYmVmb3JlIGRybV9hdG9taWNfaGVscGVyX2NvbW1p
dF9od19kb25lKCkgcnVucy4NCj4gDQo+IGt3b3JrZXIgKGNvbW1pdF93b3JrKSAgICAgICAgICAg
ICAgICBDUFUxIChhdG9taWMgaW9jdGwpDQo+IGludGVsX2F0b21pY19jb21taXRfdGFpbCgpDQo+
ICAgc2tsX2NvbW1pdF9tb2Rlc2V0X2VuYWJsZXMoKQ0KPiAgICAgLi4uIChQYXNzIDEsIG5vIG1v
ZGVzZXQgbG9ja3MpDQo+ICAgICBpbnRlbF9kcF90aWxlX2dyb3VwX2ZhbGxiYWNrKCkNCj4gICAg
ICAgaW50ZWxfZHBfbGlua19jYXBzX3NldF9tYXhfbGltaXRzKCkNCj4gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIGludGVsX2F0b21pY19jaGVjaygpDQo+ICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGludGVsX2RwX2NvbXB1dGVfbGlua19jb25maWdf
d2lkZSgpDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaW50ZWxf
ZHBfbGlua19jYXBzX2l0ZXJfc3RhcnQoKQ0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgPC0tIGRhdGEgcmFjZSBvbiBsaW5rLmNhcHMNCj4gICAgIGludGVsX2Rw
X3F1ZXVlX21vZGVzZXRfcmV0cnlfZm9yX2xpbmsoKQ0KPiAgICAgLi4uIChQYXNzIDIpDQo+ICAg
ZHJtX2F0b21pY19oZWxwZXJfY29tbWl0X2h3X2RvbmUoKQ0KPiANCj4gQmVjYXVzZSBpbnRlbF9h
dG9taWNfY2hlY2soKSByZWFkcyBsaW5rLmNhcHMgd2l0aG91dCB3YWl0aW5nIGZvciBod19kb25l
DQo+IChzd2FwX3N0YXRlIG9ubHkgc3RhbGxzIGFmdGVyd2FyZCwgYW5kIHRlc3Qtb25seSBjaGVj
a3MgbmV2ZXIgd2FpdCksIGENCj4gY29uY3VycmVudCBjb21taXQgY2FuIG9ic2VydmUgdG9ybiBv
ciBhc3ltbWV0cmljIGNyb3NzLXRpbGUgbGltaXRzIGFuZA0KPiBjb21wdXRlIG1pc21hdGNoZWQg
cG9ydF9jbG9jayBvciBsYW5lX2NvdW50IHRoYXQgYnJlYWsgcG9ydCBzeW5jLg0KDQoNClRoZSBm
YWlsaW5nIHRpbGUgaXRzZWxmIGFscmVhZHkgd29ya3MgdGhpcyB3YXk6IGludGVsX2RwX2dldF9s
aW5rX3RyYWluX2ZhbGxiYWNrX3ZhbHVlcygpIHVwZGF0ZXMgaXRzIGxpbmsgY2FwcyBmcm9tIHRo
ZSBjb21taXQgdGFpbCwgYW5kIGFuIGF0b21pYyBjaGVjayBjYW4gcmVhZCB0aGVtIGNvbmN1cnJl
bnRseSwgc2luY2UgY2hlY2sgZG9lc24ndA0KZmx1c2ggcGVuZGluZyBjb21taXRzIHRoZSB3YXkg
ZGV0ZWN0IGRvZXMuIEEgY2hlY2sgcmFjaW5nIHRoZSB0YWlsIGNhbiBzZWUgdGhlIG9sZCBvciB0
aGUgbmV3IGxpbWl0cyBvbiB0aGUgcGVlcnMgaW4gdGhlIHNhbWUgd2F5LiBJZiB0aGF0IGxlYXZl
cyB0aGUgdGlsZXMgb24gZGlmZmVyZW50IGNvbmZpZ3MsIHRoZSByZXRyaWVzIHF1ZXVlZCBhZnRl
cg0KYm90aCBlbmFibGUgcGFzc2VzIG1ha2UgdXNlcnNwYWNlIG1vZGVzZXQgYWdhaW4gb25jZSB0
aGlzIGNvbW1pdCBpcyBkb25lLCB3aXRoIHRoZSBmaW5hbCBsaW1pdHMgb24gYWxsIHRpbGVzDQoN
ClJlZ2FyZHMsDQpTdXJhaiBLYW5kcGFsDQoNCj4gDQo+IC0tDQo+IFNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMDA0MDcxMS4zNjYyODQy
LQ0KPiAxLXN1cmFqLmthbmRwYWxAaW50ZWwuY29tP3BhcnQ9MTUNCg==
