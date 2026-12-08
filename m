Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765983;
	b=AvRv4mw6cYwf3hobvrbXspfrkyWdJig5PmiJgclefK5+mMWi9c6fFOj92kB0Tm8xF+0a
	 yBrZZ/2JdNcBaiOvWF7suoFFfUFdEgkG6xkH4PCIOJgl9rcS6FgdVhG+KcPxOjGpK1stJ
	 uLaSQoVb/W1uO3BtIFDb5AhePYjP0S/akMmOPw/aYHEFKTUs5WBMDUAmRPJ2Og7dyP8VG
	 /iw4NEw5uBY1SinTM1vbTRx1oyA7J14zI/MW+7w9ytopanA67ZvHbOq3OkK7wIg41XB2k
	 iwBe93s9KrFX+nEIvEiARr5AJYXjy/Kw0M2X69oHLoxHDk/HIPjO/Hh58CP0h2n2z9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765983;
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
	bh=SGEqvNQXHe51/bqncqFZYftUt2v6Nw0f0qBeT822pxM=;
	b=twUbNrNIKmH84KF1q8EA7PJqmDYpwfG0BOiXHjlAy/780EgzmpUDWm0dfgyGRN4pn67n
	 YSFL43TpqUwWmDWbIRaHExYi2Vjr3hG6qHP5qTo002b8LNZNifaCjKTr19Gha2KuHvxyI
	 kgCBE0xrnjq5/rWwfQYx5FkbkAWJ/1TyP+ErVoaJ7r9TcnG2aPSep8c1G3FXuFoWRsdQ0
	 higodDg7Taw55n+ct6N+DOs5TmQLBGFe1regJQ+sdOWkvZuRfIXX7oalDnpvKt6qBbeB+
	 zjiHadsiJ0pfVHAOO9Y95vXLHY57saf/EAZA2TFsLLnABCpNjxDgjlZfuKg+cxWTp/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i1tDGwAB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352EB606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 21:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i1tDGwAB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765983; x=1828301983;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=SGEqvNQXHe51/bqncqFZYftUt2v6Nw0f0qBeT822pxM=;
  b=i1tDGwABwTdn4PiFqNbiLIlPruw/CTWQOE/l/WtDH7tBxbIlDB24oYDA
   8xQSeKvSVYahIDARbrwTdaeaweFhRAVHf4USkL1VCK8ut7nzVNsNhxXRX
   OSIs/BW9iX4/o6/hHPY+zZcMPmmLoEeqTXRVbTlsbxAWDRMFqRNjo66KU
   aCIB7QcGHZhzuDGtK0rbXc0BBYYL+dsG4DzeTTwxxgcLwZ7mwCek9WaNP
   t4VFsG/kNB85io2PtTEYe26SesvEPp4evKT8jV7SV1R1wT48hxDsaX77y
   VMsnU21CFXxePGbt0wOw7xcemSYQ7LGcSLJsUH8XTViDwwg1CYxFAlou/
   A==;
X-CSE-ConnectionGUID: oBosgdzORSOtm8WsZrRZOQ==
X-CSE-MsgGUID: xDo6qDaYQSma4ILMvCMwdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5637539"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5637539"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:39:42 -0800
X-CSE-ConnectionGUID: bqdSigT1QQ2DJusSrYU81Q==
X-CSE-MsgGUID: IPs5eCppQCqj8OvqT9ztMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15046882"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:39:43 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:39:42 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 13:39:42 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.67) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:39:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JowvSvbcVA5qTg28dbaSPRpuPZImwJR6rmXgOAGj8Es7iIlUboEQfrHK7jjdJfk/WDYylxdrDAz+d/z1iBCAwWEsFMj1oUUM6zyMuEaka6YiAzQbwN9E3bYveg2io4LV+rbM8rt/pHzg+8f/aGmXxDAPdtwebwVYgxgzn4/TabM5uYckLyMh3eH0ayQuJMxC5oR+3vc26PbHWd0pg8x+oyLUMjEfia2CIo59HpXd2E7GwOyCgU0F7YT2bNqtlhHG29a32LdszYZE7PwdU6YdTeDoGL6e7OvQmDLNytNlTiupMJ9h4zOrSCLxuJlWcjP6qXNiyUp/kzcl5LwEhKZuAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SGEqvNQXHe51/bqncqFZYftUt2v6Nw0f0qBeT822pxM=;
 b=LTIO1bL1Vd6mBY15nHBdo5hZKOhZWEJfjNaxOwhxQ9xGmJ+DaicMnEOWJhEZKvaWGTrE4TedjkUv2eFGwWs4gcFFpAZThYL60Nq9fiQJ9W6ir8BN92T5/JeD7vWtFcTLVLuuZ7nENMTBZOJAsoG77f9YfJQZOvByK5kj5J9EORO2epKHRvGaB5dyCWnTqZCK/Id0QmVN3B2pwSY5psLcaac+P6jphep+k+bV3f8f3UHPDO/ZD40nMEUF9vVVt+kpu7f7TA6HD4d/Umn/CQ/XdgAdOCtp7s1m2jGUzJjgqMYEV/YW33/K6r/Ezu5AC1J18imFGB5lyf83TT+zh2k6+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DM4PR11MB8203.namprd11.prod.outlook.com
 (2603:10b6:8:187::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 8 Dec
 2026 21:39:39 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 21:39:38 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 1/2] drm/xe: Add enable_media module parameter
Thread-Topic: [PATCH 1/2] drm/xe: Add enable_media module parameter
Thread-Index: AQHdh1QrNfZdvDqs40aj0KIFCeBElrdTn1qAgAALPIA=
Date: Tue, 8 Dec 2026 21:39:38 +0000
Message-ID: <5f7801e2788047e5f20333891ce61a5eb51b2d6c.camel@intel.com>
References: <20261208203850.236315-4-stuart.summers@intel.com>
	 <20261208203850.236315-5-stuart.summers@intel.com>
	 <sashiko-outbox-257462@kernel.org>
In-Reply-To: <sashiko-outbox-257462@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DM4PR11MB8203:EE_
x-ms-office365-filtering-correlation-id: 3ffe6b1a-a638-449c-366f-08df5573c2e8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|4143699003|18002099003|6133799003|261009223027099003|22082099003|3023799007|11063799006|10067099003|5023799004|261026121527099003|261022113327099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261022075727099003|38070700021|261021135927099003;
x-microsoft-antispam-message-info: 7g3NhEl/NN4Qvlie/E50U0qN5KZxDUhSGxVPu0xC5EUm5d3rTqDDXuC10GLEQSPdZN47xONFB67AUeL1kb/g+rVOhHyM1jPhQtkH6hJg/PmnvjlMjRsIVqBasOucBIFrUfeHwuKh3aBA9TwJ3NUniflP/dCrlW9MrAbDcMwHd/STigx27wCyZwhTn8eyOmw144M3qUj419DmhF9plJG6vCaQawA6wwyy/W2uq5kdYV9y4ChjDWJ2Xpz/nATEDO1zlTIHBGSmAr3kyJlf951rIEzkv4zh3UrWcO9mUEHBXMvn0AHPZ3Z3eZoIBF+LGBwVcmG44IQioTuoQzRHMzuBVJBYJV4gsZ0XKF4eG+D8UcgcZJ2I22p3BLZEMn0GtWVcQEfzM5IOZAdnv9erHpRrTrLp11fxCc4Cy0fePA7DCvOkxqBUd/exVfVW8E+BjGd9PzQTnh1FzmvQ7mCJxmcgHKs4oYVqipX02I6N2Teew22Dq4o2mc0BM0B0D/E4s5cM/tU8IkUnOaVyvAvHBO4cZ10fZ147emINH42JSpBW7MiL54eRLCGuTnK9JOwWUizsoNfwdpAxcfxkFtBsgTOhobXGCEMJ1csjuT0OFN5qWiR2crtf9Y9PPgQR3I8o9uDZOKbqMTqz9mBheYr7AziZO+qnP5eq6dAbNEUMyXBDjBT7jEHVDclPG9iB+iuUY1kaXPK/GRVe8mVFUIKzzMF5/ihVPoVyK00TM6pbCuIscq0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(18002099003)(6133799003)(261009223027099003)(22082099003)(3023799007)(11063799006)(10067099003)(5023799004)(261026121527099003)(261022113327099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022075727099003)(38070700021)(261021135927099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UzltTnN2aVlaaUJpV3NqY1ZHYUVOK2ZhVWR4RTJtUkNWVGY4U2M1SHNRSloy?=
 =?utf-8?B?UmRqVTFsdSszbGRtR0wvS0FjbVVuWnFPNXdXczJsSTdoM1VaeFdxWWJiWXUy?=
 =?utf-8?B?QXRYZmJsYWZRMUVDTytCcEJyNFBuRVdpVDB2UFBLczBWV3IySmkzK01yVnVR?=
 =?utf-8?B?UVhLNEtnVGtXaGY4VUNFYVE3aU1IdDVvYkh1RHo3d0NTdmlqZW1lbHF1R0gz?=
 =?utf-8?B?ckhLS1R6clg0T3MzT3BTajdLMXFYalZnR0VuY3Vza0JRd21laFUyYzVFZDB6?=
 =?utf-8?B?RWVuQVMwWHFQNzN6MzhVZ3k2YjJ5dFFjSHl5WWVVZi9HRmN6T1ZNNGVydFJW?=
 =?utf-8?B?eTcxVUZkREg4RTFLalFKaWUwNU95Z3d4c21ONS9ueVgvRDN0NjlQRUZoQWdk?=
 =?utf-8?B?RnRleW5nM0lwcmpsMG8rNHRBUm54TE1DdWxDbS9uQVg3UitNQnN2NStsTmVn?=
 =?utf-8?B?UUwyaEFDcFpXc2MxYjY3UWRLZ2liOXpheGNJMm16dnM5U21NdlIyR0JXYWht?=
 =?utf-8?B?aDAyMjBHZHZCTzF4Nys2TnRXeXBzdGd6YllnUEQzMHF5dklnQmp6bmlYNEtm?=
 =?utf-8?B?eFllVUwwbk14NUJFUE1DUncwNzRPWi82RTNVeUdISHhxVjZzNU1xR3d3NnFo?=
 =?utf-8?B?UnAyL1JudkNNUmF5YmpmckJZSmZmaEh1T1EraEV2Zy9zZEZxMVZBcXRiK2t3?=
 =?utf-8?B?L0xXdDVzMlhuRzlrOER4U1dBZmtJZVJ6ZW54ZVcwODlXR05pRVlvamYzUllS?=
 =?utf-8?B?UFhoOThoQnFkc1FRZHdZVFNlM05HQ3RKdDlpMFdObEl0elZORmlQaytGTkdj?=
 =?utf-8?B?UjJqUUxaVkVuTFlpb1VPb0owWnJ5SDJoUDZUN09SN2E1enBqZmpLSEpkQmJz?=
 =?utf-8?B?bHc5L0tLYXVsY0VDaGxZcDUzbUtMMERRNU0xY0FueTZqQm1ObW1Zc0pvQUJq?=
 =?utf-8?B?QVptSGN2SWFybmo0SXlZTzJZSmdGYmUwWXJUSnBnRmFTc0MvOENpMTJHeVJZ?=
 =?utf-8?B?aTdvMlQweU4vK3FzcytybXNia29OSnNyV2xBeWN5MVF3eHhVOFpaQmhjMExh?=
 =?utf-8?B?VkNEbDU4M3h3SmlTUG0vMko1RjRmMW5jRjhzRk1OODdnRng5UHMzVUFzcTlE?=
 =?utf-8?B?SFhYeFFkVU1PVGIycWtuVFd6dzRWR0c3QjRMdlRHdHQ0aHQ5ZFIySmxYUjlD?=
 =?utf-8?B?d0J5cjB4SG55aWlpUFgrVVRHdEJnQnZwODkyYkJiWXl0NFlaVjRFZUdDNWpv?=
 =?utf-8?B?bFY2dW1UOGJtSWFLVWhaR1M1cytzWEFTQ045V3phOGc2YTNFOUg0amV4WmJC?=
 =?utf-8?B?RFYyOFZiWmdxa2x0c3FmWmxNTVJoSDBxQlpWNmtxWUhUblI2UnEwZ0dJY1lq?=
 =?utf-8?B?RFEwTWl0dXIyd1lITzYrSzdpR2VRdlFnbVVoSnc4ZGIwSk15aStEZ2hIQk1V?=
 =?utf-8?B?bHAvZ3N4U0tqMzhQS1o4aTBPZ0JFbFdpeEdid2F5VXBBMk9DS0REVFRrWGlW?=
 =?utf-8?B?bmwzOGZQaEdYN1g2Sksvd05HZ1pNQ1ZhVGJjeE9CVE1YanFaekZnckdYUWNr?=
 =?utf-8?B?aVVMWk9qUUZVVmRwMStrUlUvYlJhTG5LbmwzU1hwUVVITlp1Tk5hMUttVys3?=
 =?utf-8?B?RktwcUJINHFKdWpzZXBLZWR4Yko5WWNiRksvMVNZMm96aXdpVUE1UHZ2OU5z?=
 =?utf-8?B?NW5PNzR5aEJSaHRrQXh4N3oxcVZPSmFHU3NVbWk1dG5rTDllQ1pySmJqd2hS?=
 =?utf-8?B?bFoxTEErd0RCRWpYeEpkMHhtZjUxUDVTQ1YrTi8wQUU2MlVCdHg5ZnBodEFN?=
 =?utf-8?B?TSsvR2ZMVVhGNXFNLzZMSXMvS2c4RExEaGhvNS9SWEthYnpDNDRYWExKbVJB?=
 =?utf-8?B?cVRKUkRMQTBpTnZsVGJ3d0k0SFhlcXZOTWJTQ0FTb21Cd1RFN1ZiajIzUy9n?=
 =?utf-8?B?Uzc3bmVTaFZzOHdxR2FLSUZDcG9ScmxVaTRYa1Ivcm9rR0pkblB3cHFUbW1R?=
 =?utf-8?B?aFVjLzBwdDJCSEVmWTEwZGJiQ0NnMWJUaTJISHpxeS9Od2Rjd0g4aDRkenNS?=
 =?utf-8?B?NXZRbUlkNnREejBta0dOMDBjYlNUMXB0dm12SmFiMW1EMjVNbGVPVjRmMVlm?=
 =?utf-8?B?OFRxaXBnWnY2YXNBeG1DNVZRZitnOVB2OVA5ZVl5VlFJbkFpckw5VHpWckVB?=
 =?utf-8?B?TytJTk5xdFI3Qy9HbXU5WnhMdnR3dDl6ZmNBVm1vdUdIRTZMVTExTE1adUNY?=
 =?utf-8?B?N2RYeC8rSVpjQ0RhTzlJM0dyekM2SGN6RCtvTUplZENNR2dVMzdFOHNZL0pp?=
 =?utf-8?B?MG1QYWgvSUovWUsvUmM5ZytTNVRVV3Q0cEhnV0ZoalliNFBpNy9ROG5XeGk5?=
 =?utf-8?Q?ECx5sq3Hc5MjK7v8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <AE27537D8A62334AB55FE77D0510E08F@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: U0JWPeWu0w4nmpwSxJg4ttWjYuSbeJ/w53K9eO59WVJsdpVbmuGieFcgKEP6yKb1gqN1osbWwYtA84wgmLVnJc59q5vuXM4MnaZcn2EhtRiQdqWzwKzKuCN7iOWKD4YzdwSTB0TIsDrUJYu3rRdp9FWJy1D5Sd4QmiLN0uH7L3bg6vUFf26Jr01uwUo3VjfyIPyqxusqpcFcYjpq1SKaWufuAjpuHBaI4RETfULnFD4d3S7FxXC/3AqeWbZDQMH/iTtxwe+/Zu3OjwNONKS9RzMND47KPSqtN7mm22YaotqBNzYGjRN5tfXexelIXzsikWn5AIxLlokKR4G5tDf+iA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ffe6b1a-a638-449c-366f-08df5573c2e8
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 21:39:38.9049
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: d4g4wzda2xgoclwBe+Qfs+BFsTC2uv2HFLU6cE0wIlYeF8qH/0MrTpLbysnx9BKr+DHd3m4J1OGrlDDmynfHTULEjTvdgnp2gHcIbi4acgI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB8203
X-OriginatorOrg: intel.com

T24gVHVlLCAyMDI2LTEyLTA4IGF0IDIwOjU5ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2
aWV3IGZvdW5kIDMgcG90ZW50aWFsCj4gaXNzdWVzIHRvIGNvbnNpZGVyOgo+IC0gW0hpZ2hdIGRy
bS94ZTogZW5hYmxlX21lZGlhPTAgY2F1c2VzIHByaW1hcnkgR1QgR1NDIGluaXQgY3Jhc2ggb3IK
PiDCoCAtRU5PREVWIGZhaWx1cmUKPiAtIFtNZWRpdW1dIGRybS94ZTogcmVhZF9nbWRpZCgpIHN3
YWxsb3dzIGFsbCBWRiBtZWRpYSBib290c3RyYXAKPiBlcnJvcnMKPiDCoCBhbmQgc3RhbGxzIHBy
b2JlCj4gLSBbTG93XSBkcm0veGU6IGFsbG9jX21lZGlhX2d0KCkgY2hlY2sgb3JkZXIgc2tpcHMg
VkYgTWVkaWEgR1QKPiBkaXNhYmxlZAo+IMKgIGxvZwo+IC0tCj4gCj4gY29tbWl0IGFkMDIyMTVl
NGIzMjE0YzRjY2Y3NWJlNmJkYmZmY2JmMjA4ZTUyY2EKPiBBdXRob3I6IFN0dWFydCBTdW1tZXJz
IDxzdHVhcnQuc3VtbWVyc0BpbnRlbC5jb20+Cj4gCj4gZHJtL3hlOiBBZGQgZW5hYmxlX21lZGlh
IG1vZHVsZSBwYXJhbWV0ZXIKPiAKPiBUaGlzIGNvbW1pdCBhZGRzIGEgdHJpLXN0YXRlIGVuYWJs
ZV9tZWRpYSBtb2R1bGUgcGFyYW1ldGVyIHRvIGFsbG93Cj4gZGlzYWJsaW5nIHRoZSBzdGFuZGFs
b25lIG1lZGlhIEdULCBvdmVycmlkaW5nIGNvbmZpZ2ZzLCBhbmQgZmFsbHMKPiBiYWNrIHRvCj4g
ZGlzYWJsaW5nIG1lZGlhIG9uIFNSLUlPViBWRnMgd2hlbiBtZWRpYSBHdUMgYm9vdHN0cmFwIGZh
aWxzLgo+IAo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9wY2kuYwo+ID4g
Yi9kcml2ZXJzL2dwdS9kcm0veGUveGVfcGNpLmMKPiA+IGluZGV4IDk2MjJkN2U1ZmYxYzUuLjBm
Y2EyNWI2NTNjNDAgMTAwNjQ0Cj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfcGNpLmMK
PiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9wY2kuYwo+IAo+IFsgLi4uIF0KPiAKPiA+
IEBAIC02NzQsOCArNjc0LDIxIEBAIHN0YXRpYyBpbnQgcmVhZF9nbWRpZChzdHJ1Y3QgeGVfZGV2
aWNlICp4ZSwKPiA+IGVudW0geGVfZ21kaWRfdHlwZSB0eXBlLCB1MzIgKnZlciwgdQo+ID4gwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqB4ZV9ndWNfY29tbV9pbml0X2Vhcmx5KCZndC0+
dWMuZ3VjKTsKPiA+IMKgCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGVyciA9
IHhlX2d0X3NyaW92X3ZmX2Jvb3RzdHJhcChndCk7Cj4gPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgaWYgKGVycikKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpZiAo
ZXJyKSB7Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oC8qCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAq
IFRoZSBQRiBtYXkgaGF2ZSBkaXNhYmxlZCBtZWRpYQo+ID4gaW5kZXBlbmRlbnRseSBvZiB0aGlz
Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAqIFZG
J3Mgb3duIGRlY2lzaW9uLCBsZWF2aW5nIG5vIG1lZGlhIEd1Qwo+ID4gdG8gdGFsayB0by4KPiA+
ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICovCj4gPiAr
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGlmICh0eXBlID09
IEdNRElEX01FRElBKSB7Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBkcm1faW5mbygmeGUtPmRybSwKPiA+ICvCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgIm1lZGlhIG5vdCBhdmFpbGFibGUgZnJvbQo+ID4gUEYgKCVwZSksIGNv
bnRpbnVpbmcgd2l0aG91dCBtZWRpYVxuIiwKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgRVJS
X1BUUihlcnIpKTsKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlLT5pbmZvLm1lZGlhX2FsbG93ZWQgPSBmYWxzZTsKPiA+
ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoCp2ZXIgPSAqcmV2aWQgPSAwOwo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgcmV0dXJuIDA7Cj4gPiArwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoH0KPiA+IMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJldHVybiBlcnI7Cj4gPiArwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgfQo+IAo+IFtTZXZlcml0eTogTWVkaXVtXQo+IFNo
b3VsZCByZWFkX2dtZGlkKCkgdHJlYXQgZXZlcnkgZXJyb3IgZnJvbSB4ZV9ndF9zcmlvdl92Zl9i
b290c3RyYXAoKQo+IGFzCj4gbWVkaWEgYmVpbmcgdW5hdmFpbGFibGUgZnJvbSB0aGUgUEY/Cj4g
Cj4gQW4gYWN0aXZlIG1lZGlhIEd1QyBvbiB0aGUgUEYgY2FuIGZhaWwgYm9vdHN0cmFwIHdpdGgg
QUJJIG9yIHByb3RvY29sCj4gZXJyb3JzIHN1Y2ggYXMgLUVQUk9UTywgLUVOT1BLRywgb3IgLUVO
T0tFWSBmcm9tCj4gdmZfaGFuZHNoYWtlX3dpdGhfZ3VjKCksCj4gb3IgLUVSRU1DSEcgYW5kIC1F
TlhJTyBmcm9tIHhlX2d1Y19tbWlvX3NlbmRfcmVjdigpLsKgIENhdGNoaW5nIGV2ZXJ5Cj4gZXJy
b3IKPiBtYXNrcyB0aG9zZSBmYWlsdXJlcyBhbmQgc2lsZW50bHkgYnJpbmdzIHRoZSBWRiB1cCB3
aXRob3V0IG1lZGlhLAo+IGV2ZW4KPiB3aGVuIGVuYWJsZV9tZWRpYT0xIHdhcyByZXF1ZXN0ZWQu
Cj4gCj4gV2hlbiB0aGUgUEYgYWN0dWFsbHkgZGlzYWJsZXMgbWVkaWEsIHJlbHlpbmcgb24KPiB4
ZV9ndF9zcmlvdl92Zl9ib290c3RyYXAoKQo+IHRvIGZhaWwgcnVucyB2Zl9yZXNldF9ndWNfc3Rh
dGUoKSdzIGZ1bGwgdGltZW91dCByZXRyeSBsb29wIChhdCBsZWFzdAo+IDUwMCBtcyBwZXIgVkYs
IHNjYWxpbmcgd2l0aCBudW1fdmZzIGR1cmluZyBzZXF1ZW50aWFsIHNyaW92X2FkZF92ZnMoKQo+
IGJyaW5ndXApIGFuZCBsb2dzIGVycm9yLWxldmVsIEd1QyBNTUlPIHRpbWVvdXRzIGJlZm9yZSB0
aGUKPiBkcm1faW5mbygpLgo+IAo+IFRoaXMgbmV3IFNSLUlPViBWRiBmYWxsYmFjayBiZWhhdmlv
ciBpcyBhbHNvIG5vdCBtZW50aW9uZWQgaW4gdGhlCj4gY29tbWl0Cj4gbWVzc2FnZS4KClllYWgg
dGhpcyBpcyBhIGdvb2QgcG9pbnQuIExldCBtZSByZXdvcmsgdGhpcy4KCj4gCj4gWyAuLi4gXQo+
IAo+ID4gQEAgLTk2MywxMyArOTkxLDEzIEBAIHN0YXRpYyBzdHJ1Y3QgeGVfZ3QgKmFsbG9jX21l
ZGlhX2d0KHN0cnVjdAo+ID4geGVfdGlsZSAqdGlsZSwKPiA+IMKgwqDCoMKgwqDCoMKgwqBzdHJ1
Y3QgeGVfZGV2aWNlICp4ZSA9IHRpbGVfdG9feGUodGlsZSk7Cj4gPiDCoMKgwqDCoMKgwqDCoMKg
c3RydWN0IHhlX2d0ICpndDsKPiA+IMKgCj4gPiAtwqDCoMKgwqDCoMKgwqBpZiAoIXhlX2NvbmZp
Z2ZzX21lZGlhX2d0X2FsbG93ZWQodG9fcGNpX2Rldih4ZS0+ZHJtLmRldikpKQo+ID4gewo+ID4g
LcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlX3RpbGVfaW5mbyh0aWxlLCAiTWVkaWEg
R1QgZGlzYWJsZWQgdmlhCj4gPiBjb25maWdmc1xuIik7Cj4gPiArwqDCoMKgwqDCoMKgwqBpZiAo
TUVESUFfVkVSKHhlKSA8IDEzIHx8ICFtZWRpYV9kZXNjKQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqByZXR1cm4gTlVMTDsKPiA+IC3CoMKgwqDCoMKgwqDCoH0KPiA+IMKgCj4g
PiAtwqDCoMKgwqDCoMKgwqBpZiAoTUVESUFfVkVSKHhlKSA8IDEzIHx8ICFtZWRpYV9kZXNjKQo+
ID4gK8KgwqDCoMKgwqDCoMKgaWYgKCF4ZV9kZXZpY2VfbWVkaWFfYWxsb3dlZCh4ZSkpIHsKPiA+
ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqB4ZV90aWxlX2luZm8odGlsZSwgIk1lZGlh
IEdUIGRpc2FibGVkXG4iKTsKPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgcmV0
dXJuIE5VTEw7Cj4gPiArwqDCoMKgwqDCoMKgwqB9Cj4gCj4gW1NldmVyaXR5OiBIaWdoXQo+IERv
ZXMgZGlzYWJsaW5nIHRoZSBtZWRpYSBHVCBoZXJlIGNhdXNlIEdTQyBpbml0aWFsaXphdGlvbiB0
byBydW4gb24KPiB0aGUKPiBwcmltYXJ5IEdUIGFuZCBjcmFzaCBvciBmYWlsIHByb2JlIG9uIEdT
Qy1jYXBhYmxlIHBsYXRmb3Jtcz8KPiAKPiBXaGVuIGFsbG9jX21lZGlhX2d0KCkgcmV0dXJucyBO
VUxMLCB0aWxlLT5tZWRpYV9ndCBzdGF5cyBOVUxMIGFuZCB0aGUKPiBndWFyZAo+IGluIHhlX2dz
Y19pbml0KCkgZXZhbHVhdGVzIHRvIGZhbHNlIG9uIHRpbGUtPnByaW1hcnlfZ3Q6Cj4gCj4gZHJp
dmVycy9ncHUvZHJtL3hlL3hlX2dzYy5jOnhlX2dzY19pbml0KCkgewo+IMKgwqDCoCAuLi4KPiDC
oMKgwqDCoMKgwqDCoMKgLyogVGhlIEdTQyB1QyBpcyBvbmx5IGF2YWlsYWJsZSBvbiB0aGUgbWVk
aWEgR1QgKi8KPiDCoMKgwqDCoMKgwqDCoMKgaWYgKHRpbGUtPm1lZGlhX2d0ICYmIChndCAhPSB0
aWxlLT5tZWRpYV9ndCkpIHsKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlX3Vj
X2Z3X2NoYW5nZV9zdGF0dXMoJmdzYy0+ZncsCj4gWEVfVUNfRklSTVdBUkVfTk9UX1NVUFBPUlRF
RCk7Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqByZXR1cm4gMDsKPiDCoMKgwqDC
oMKgwqDCoMKgfQo+IMKgwqDCoCAuLi4KPiB9Cj4gCj4gQmVjYXVzZSBYRV9HU0NfRklSTVdBUkVf
REVGUyBlbnRyaWVzIHVzZSBHVF9UWVBFX0FOWSwgeGVfZ3NjX2luaXQoKQo+IGxvYWRzCj4gR1ND
IGZpcm13YXJlIG9uIHByaW1hcnlfZ3QgYW5kIHJlZ2lzdGVycyB0aGUgTUVJIEdTQyBwcm94eSBj
b21wb25lbnQuCj4gV2hlbiB4ZV9nc2NfcHJveHlfY29tcG9uZW50X2JpbmQoKSBydW5zLCBpdCBk
ZXJlZmVyZW5jZXMKPiB4ZS0+dGlsZXNbMF0ubWVkaWFfZ3QgKE5VTEwpIGFuZCBoaXRzIGEgTlVM
TCBwb2ludGVyIGRlcmVmZXJlbmNlLgo+IAo+IEV2ZW4gd2l0aG91dCBNRUkgcHJveHkgYmluZGlu
ZywgeGVfZ3NjX2luaXRfcG9zdF9od2NvbmZpZygpIHJldHVybnMKPiAtRU5PREVWIGJlY2F1c2Ug
cHJpbWFyeV9ndCBoYXMgbm8gR1NDQ1MgZW5naW5lLsKgIENoZWNraW5nCj4gIXhlX2d0X2lzX21l
ZGlhX3R5cGUoZ3QpIGluIHhlX2dzY19pbml0KCkgd291bGQgYXZvaWQgdGhpcy4KCkZpcnN0bHks
IHRoaXMgaXNzdWUgaXMgcHJlLWV4aXN0aW5nLiBXZSBjYW4gaGF2ZSBtZWRpYSBkaXNhYmxlZCB0
aHJvdWdoCmNvbmZpZ2ZzIGZvciBpbnN0YW5jZSBhbmQgaGl0IHRoaXMgd2l0aCB0aGUgY3VycmVu
dCBjb2RlLiBBbmQgd2Ugd29uJ3QKZ2V0IGludG8gdGhpcyBzaXR1YXRpb24gb24gQ1JJIHNpbmNl
IGl0IGRvZXNuJ3QgaGF2ZSBnc2MuIEknZCByYXRoZXIKbm90IHRpZSB0aGF0IGluIHRvIHRoZSB3
b3JrYXJvdW5kIGhlcmUgIHVubGVzcyBzb21lb25lIGhhcyBhIHN0cm9uZwpvcGluaW9uIGhlcmUu
Cgo+IAo+IFtTZXZlcml0eTogTG93XQo+IERvZXMgbW92aW5nIHRoZSBNRURJQV9WRVIoeGUpIDwg
MTMgfHwgIW1lZGlhX2Rlc2MgY2hlY2sgYWhlYWQgb2YKPiAheGVfZGV2aWNlX21lZGlhX2FsbG93
ZWQoeGUpIHN1cHByZXNzIHRoZSAiTWVkaWEgR1QgZGlzYWJsZWQiIGxvZyBvbgo+IFNSLUlPViBW
RnM/Cj4gCj4gV2hlbiBhIFZGIGRpc2FibGVzIG1lZGlhIGxvY2FsbHkgdmlhIGVuYWJsZV9tZWRp
YT0wIG9yIGNvbmZpZ2ZzLAo+IHJlYWRfZ21kaWQoKSByZXR1cm5zIGVhcmx5IHdpdGggdmVyID0g
MCB3aXRob3V0IGxvZ2dpbmcsIGxlYXZpbmcKPiBNRURJQV9WRVIoeGUpID09IDAgYW5kIG1lZGlh
X2Rlc2MgPT0gTlVMTC4KPiAKPiBhbGxvY19tZWRpYV9ndCgpIHRoZW4gcmV0dXJucyBOVUxMIG9u
IHRoZSBmaXJzdCBjaGVjayBhbmQgbmV2ZXIKPiBwcmludHMgdGhlCj4gaW5mbyBtZXNzYWdlLCBz
byBWRiBsb2dzIGNhbm5vdCBkaXN0aW5ndWlzaCBwb2xpY3ktZGlzYWJsZWQgbWVkaWEKPiBmcm9t
Cj4gYWJzZW50IG1lZGlhIGhhcmR3YXJlLgoKSSBtZW50aW9uZWQgaW4gdGhlIGxhc3Qgc2VyaWVz
IEkgYmVsaWV2ZSBidXQgSU1PIHRoaXMgaXNuJ3QgYSBiaWcgZGVhbApzaW5jZSBpdCBzaG91bGQg
YWxyZWFkeSBiZSBjbGVhciB0aGF0IHRoZSBtZWRpYSBHVCBpcyBtaXNzaW5nLiBBbHNvIHdlCm5v
dyBoYXZlIGEgbmV3IG1lc3NhZ2UgcHJpbnRlZCB3aGVuIHRoZSBHdUMgY29tbXVuaWNhdGlvbiBm
YWlscyBzbyB3ZQpzaG91bGQgYmUgb2sgaGVyZS4gTm90IHBsYW5uaW5nIHRvIGZpeCB0aGlzIHVu
bGVzcyB0aGVyZSBpcyBwdXNoYmFjay4KClRoYW5rcywKU3R1YXJ0Cgo+IAoK
