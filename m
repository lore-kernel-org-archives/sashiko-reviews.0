Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797536121;
	b=C4NY2RsV7KSFakB8PRzf02ZMbb4NCUjzsQfkelmac7xasnWgpvNXVFve4GJepwpO2IVr
	 nLy4NyQWPO2eO0ZXfAfHcnSjBszebZmV0RXFlYYAzA32X9heNgfC4QeM+kbAslhLztACH
	 Ju7HxbGR7suNYwfpGkNCCbwk8BzzsZKVmBV6hYKvkOSC2F30LdsnBGsDuqKr6LqfJkKoI
	 rnCot8hU1eYCqpqTu+43bWpdstNz5XndnkaX2i++aK/+o4dLLEsDI0iY7MWjO5Zyt58s9
	 it+xzTt2t5MxVUY7d09/zI8FL/ersd7E9NqIYhB8rvls49XbOUeqDi8YaolDzqnGbHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536121;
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
	bh=UNkmo6DKgG3Y/ogMT7DGfgEgkQ0OF9MS+Gc+S2x1HuM=;
	b=1vMfDtng2UbQYN4MwDd22XPbo9kv4gECbgKFEnKu37M+fgtWs3hML/8wIc742VvWgrIo
	 Vw8ApuBk4k5t9TWbo15Osh7ryQurENaxCSGNJKmNcwxwvjukV8fA9rF3oG6ztubZoH5sm
	 PAd81QTNSwnmuYEcOPrXmiWLCRk3W9Witl0LlKqmUOSCVgPNjbu+pvc79H4H/JNLnAMvZ
	 +n+cbynqQoVludj6FZ35KcwOziWNMfGNN67JaqPME649TD5Ewa6Btrs3BnJiyI0Cbck8T
	 QDz2gv/xkhmAwolzEEr8YsfmgckfeugPsfVkRYMEFCHYR37yiwJXCPgZbLxm5HxQLdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QIUF8DAI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EBC606A336
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 19:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EBC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QIUF8DAI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797536120; x=1829072120;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=UNkmo6DKgG3Y/ogMT7DGfgEgkQ0OF9MS+Gc+S2x1HuM=;
  b=QIUF8DAIvUp+wbIljHjoYrVo1O5YpgXhn6qfnhq/IG6UaD3Oy+GM6OA8
   NNi29xn64nFJGi+76L7FRrETZMw/lcai4yoi4mj25dwes0XbOgQupmTbQ
   DwuAFPRnc1l+bQN3Xl2vTbqHU/IafI4hOnkbrYLAdif0EfsaURjG/n7Nk
   6/ou0rypjcQClZWRQU1jTQo38PoFvYaLWdS1ZHJCXf1g/2ZXgg+Rmx4wR
   rLKgMaSb8z8czmGVhms4ow9fSAlO4JeB09lgm8PDBau5znJXqu/zeWUXN
   u/Z/S4fwYOEY+4MdNYan/IGmkdDPajKgrBb+dqNFq1KhMyjJi5uljHAvX
   g==;
X-CSE-ConnectionGUID: ZD4Vgt5uSxmzdCODEDUj+Q==
X-CSE-MsgGUID: JbOzBbVAQR6/EiYJz2BOSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6650792"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6650792"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:35:19 -0800
X-CSE-ConnectionGUID: oQ596HkmTwmBhO526yGKkg==
X-CSE-MsgGUID: 1oqO6uwwRP+gFujrLIN5Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17507095"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:35:18 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 11:35:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 11:35:17 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.38) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 11:35:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YCpAMQyIfL5w10mLBsjxXvMQlx96BtIN6t9q/bleJXQN93S21145uiA9eKnTcUkCqCTGEqBufd00v1jFgxqGv3FBfZwGOavBh2h9HLKQ3EeKoYlnalw3VDEEJbf8rSIEqCUcPdLthRjpr0MjzUGAOjDg4koBrhLcwKHp7f054RaymqLXEpfu8VXmVBodUA1iLavmBcP2o5IaMsLjOHHVSIP9DSRTi3n8ZFDFTg5dhi1WyaUNZBGJTreeaKQNQEch878OtQDc4Kdpt/T8tRGL8d6bxgrhx7vswuar0QsACc9+P0yGQcSBziWuMnrVl/IdxuFi1722PVioVPVK3JfIQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UNkmo6DKgG3Y/ogMT7DGfgEgkQ0OF9MS+Gc+S2x1HuM=;
 b=ui12ZAQHK22Fl4cadTc1PWWvU6NihlelKzs6IOb9WIg3KwuD9eOA56rQsNFNP4x81GkMCpoxplt8/aMc+QGXSArHDZQi4ZWEQwyKNhepVNUPQD9IuGROKNEau1XEs9DxyOV6oFxKa2KKlz17CSw8VGWU29ebLra9FpdVW3zhx9ilq6VuijMzo7uIOe+DCovTh419a9fv1NxcNEiCzIoPdv2KegECNOtsys4ba1o9Dd68evoDpDL9MHXaRwc7m22B7nl52kHiQloor4SNdBXRWF1qfnEcB0aIDDx0/hvtE/gYOOpEPLqON1k2YlkqYdeHYiahrGQFB45KtCaC7tRTBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by IA1PR11MB7920.namprd11.prod.outlook.com
 (2603:10b6:208:3fc::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 19:35:09 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:35:09 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 2/7] drm/xe: Move debug configfs entries to
 xe_configfs_debug.c
Thread-Topic: [PATCH 2/7] drm/xe: Move debug configfs entries to
 xe_configfs_debug.c
Thread-Index: AQHdjb0fnjS5lZDCvEuRgjmfQdAhw7dgYbcAgAE+P4A=
Date: Thu, 17 Dec 2026 19:35:09 +0000
Message-ID: <6c516fdccefb8f4598d91c15a18f8527a68adb8d.camel@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
	 <20261217002505.916684-11-stuart.summers@intel.com>
	 <sashiko-outbox-274270@kernel.org>
In-Reply-To: <sashiko-outbox-274270@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|IA1PR11MB7920:EE_
x-ms-office365-filtering-correlation-id: c9e0cc56-413e-4cad-a1c9-08df5c74dc66
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|4143699003|5023799004|11063799006|56012099006|6133799003|3023799007|38070700021|18002099003|22082099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261022113327099003|261102123227099003|261009223027099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: YBt7/dcL4dnxy4Yfjtzd1PO0EbTFRzeRUXIGxJ975Qv3uYFCbRNczGle0w1d82ZPi95iOVB8J4HDVVC6MLarZc92wtSatPVTgnfw9aXqiaLKxB0Ooog2jKGpJgSJbEa+KVxaV5NOnECeDWpJtURWoCMZdjWVzpILVpwYEyxUIFOwqsWy77XKnu2Z5p2qyeuj2I6KPPklD0C38x3N8yDB+yplCUTfZUSFEz93ZHJA+NOiV44RiXcmJB/6iwKzAHrjteE/m8eoW+nFOZt4fNGNjBZ3yaybntdyAVIK2Bah8Wmw0rAWGBnU6XU3/O6Q4+d24rAdmqzXNOcFFZr5BLD6O9FrnSNTcdA0wRZIbpyxHnB221TLeThezh8NR9rLO7qFoMjN5C7U72RqtJGGtNAj0v2o1IHQYOY9x6//Rnhm7diMl56HkXGk/eqb4EFwLTCILsGSp+9qhw8/HhvW7LEAGqyHgBzEJiS8l9mvUq4ISCdDd9wn9cBzy+HxR8HFQk0rzAWlFNNvcrNa2xvOvoOO4MiRqV+FPgEL6wbrqsQ08g4sY4c+anQC745e2K7GTlQtr80IiXxBl1pTUFJZT+Hyuqb5hOU6acB44TF5PXJ6KNwvOzTVg1cmFxPw4q4/x4dH4GJKs3Ji5z+u59lu9iBNfCwthbNuNrmbd/eAO0eljZ6HMH2GlpHnQyEsw888VzxXkEjPzZ6RKtcrQl1KPVuHsJFncSozPA7wCkAn8oXbpmE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(5023799004)(11063799006)(56012099006)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022113327099003)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YUExZEZHSlRtVEcyVG5seFdCZC9tZlZhcG0ra0p2TjdDMFZFaWkxRnB2S0t3?=
 =?utf-8?B?RzZpTkVQcExyY1VBSjhPUGhhbEhCQy9XTnpkTjg5VjdBK29wQ0xqcHRYQWtE?=
 =?utf-8?B?V2kzRTZRV0h0ZVVJM0NuVmtIYnlobk1mNlNoQnNXbmRGOXFUR1ErOWxpTEZF?=
 =?utf-8?B?SEhYMHNkdWVQc2VOMkttcjZEK09DRzVNaHgwV3NGaTc3NnFBSDVFS2xLcjRl?=
 =?utf-8?B?MEdWMUFtclRpTnBvK0s5Nnh6RUV4TFQwVW9LRzNraWlTOVdQY21JVW9xbE4w?=
 =?utf-8?B?eTlRbThMV012L3FTTHZBd1AzRDVhb3R2cEVOWThRZGVseFlqcU91TlJqUHNK?=
 =?utf-8?B?VklYczI0NVZ3TXFBZjJ6VHlHWGxDRURvcWVOdS9NYkY4a05LL2NGS1JDcmov?=
 =?utf-8?B?dG1ZV3l0dmFSSWpTQlE4K1N3RzQ1akNhWG9VODJaM243M1B5RVVNQ2JEQmhv?=
 =?utf-8?B?UmRMNGVNUnd3eklSanZrWW56anhKdEJjeC9sMjBMaUpPVUJCd2pHdllrdEY1?=
 =?utf-8?B?OWZtOHZrNk1UaWVzL1g4cENqUmJmeG1zcm44bi93RHd3Y2JOMVE2bStMQm9p?=
 =?utf-8?B?czV1SVU2MDZZN0ZIS0tXYjNNT0kwc3RGS3RYbmRjQUt2SmF4SVBTNVZnamJJ?=
 =?utf-8?B?NGVsZkkvUnNwamhCSDBBNWlVQmNka3YwSC9QUys0RmNGakV5a1djdXdrMEw1?=
 =?utf-8?B?MHVXT2tCNVhhbG0zc0d5TkFrZXpJRnlHRVYrTi9lbUhsVTV3WmY1OXA2SUkv?=
 =?utf-8?B?bG1jQm41amZHNEVSV1hOTmdMdWs3ZUwvU1Z5cFhyVDE1MEFDSTZCRmRiM3Iz?=
 =?utf-8?B?blRrQlhldndzUGZJQ2JlcDJ6ZnhvMXg4S1lOZkE2NEgvRURIb3lHRzJrSVY1?=
 =?utf-8?B?aXlOK29FclVQeGNoR2NCOVlvbU9Zb1hKVkZLdmcxUHRkL1RMSC9veEQrNkh0?=
 =?utf-8?B?S2hPa1VieHhhSEVpRnJNZk9qQjlJdlBPRWViK3FaNGdBdzZMem9VT0pDR0Jv?=
 =?utf-8?B?a0djRGRyYUNFUGZyTnVGWUdVZXVidlM0akUvdjF5dTEyRUJxc2FZc2xoVmhW?=
 =?utf-8?B?SjVvQ0xNS0tUMUk5czVNWm52L0Q5bVJGSXByeGQxZjFib0lEMWNhSmxYZnMw?=
 =?utf-8?B?Ti9RSVcyTXJwMmZ3Qk9pcm1Ya2RESHNxNkY2eGsycXR6Z3NWSmthSnU1bDIx?=
 =?utf-8?B?NkRSWk93WG9QY2R2YjJtaCtGcmw4Rm9xQSt5TVdZc2VUR1NnTlB2dEFJTFJz?=
 =?utf-8?B?Y3FReDM0RzJHYmFFUVY3a29ReEw1aE54aE1pelFhN0ovaFQ3cXJKL3ZBbnox?=
 =?utf-8?B?WFp3cWZPSm4rODI2V0hid1U0TUhFM2RzbUp0VFlQaEhySTNwSEdOTFJBMVRv?=
 =?utf-8?B?ZDFPMHpBbllpNHIzSjdQYnFnUWhGNUt0UlBKaTVBWVNSMnpsVEZJRnU4OEZR?=
 =?utf-8?B?TU51eTJUZFByZlJSYUtJMlVzNXVFVjVXaldGS3VZc3oxY2hXTC9vbXp3bHVS?=
 =?utf-8?B?OExRVENSWDMySTBtVjBWK0M4NDhsWjdBbHBkT0drY1dGVmtHVy8xOGlBVU9o?=
 =?utf-8?B?ZHhFckJPaklRM3UrVjByRVovSkkrQ2xOTGpSS0crSEVCbytDb1c5S055VjM3?=
 =?utf-8?B?OXIwSjJ5eGgyaGVCY0h1NUFGQXlBS1JzK3oybXhJVDJsd1BEcnZ2d2UrbUNW?=
 =?utf-8?B?cHB3LzQ2QkhuK3poaGV5NkxxZjVnMjZja2JqVnAzUFF0Yk9OMlppVnRzN3RY?=
 =?utf-8?B?ZzRya2J2aFhpNnJCT3piOGZvWTZRb0xreTh5b3lnWFBsVC9ZU3BkeWg5TE5C?=
 =?utf-8?B?RjM2NE9SNTJ2L1lKMTdrMGlCZjhpNWFRdEQ0R3J0aTh0QTR6VnNYL2c5YmFa?=
 =?utf-8?B?QUVJbm10T1RsblF6NDVvQUl2Zk9IckcrdFBSUHg3eTBHWUZXeTRMVUtweE9X?=
 =?utf-8?B?NUY5anBBejdVKzZqM2RWY1FFM3kwejJ4cVc0RVJFQ2p4YndHWGhCOXE2K1lr?=
 =?utf-8?B?b0NLb092VENEY0tCLzRHcUsxcXBIQ0hBNlZldHBVVDcwZDkzR0ozR0FsWm9Q?=
 =?utf-8?B?MUtMalRTN1dieC8vSFBaYXBTRzlLeVN6cVh4NDV0SktUSDBRZ1ZocXdiOXhC?=
 =?utf-8?B?aVF3MDZibEROY1I3RnVVZmpEcnBsRjVzakY0SG5jd0N3QU9iRGVpSjc1Yzc2?=
 =?utf-8?B?OU5zRGpTZnBOMVlsNG51a2RhMjFHSEJqcko1aG0ySWR4MFBOaVlPbkxIMnNS?=
 =?utf-8?B?YktoWUhQRUhOODZzclVvdXQ4NnRjcmpIYmN0bThUR1pxMG94dFArZ0xEaWF3?=
 =?utf-8?B?Z1d2Mm0vd3Axb3lqVXdDVkRhSzR5OUwwdGU2TkFUd1FUUlZ0V2dodnJDQ1Fr?=
 =?utf-8?Q?rL+1FBWe5HxBfQFI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <BD873BF19C47F74E9000D07A2908E894@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: E4yuexz1JZ7++mHyi3lTtEDsYDw+kuuOyyzK14WFQbfqZrgdAC9wCIONn26RZ0szOpz+Y2CdDNG4Tvy5GYRnm1oerSMsBveqfMDfMuHfUCcwGgqG4KMSUvHBe2IEPxfDpePfLeM370iqk5raEU6CGDF/clKQFQGaTcMFBxqNHpwLzYPQkPSVBcozsQl2qzVuOFwpirDQeGhs1oOuEILlQX3jlyLnU0qtFtY3UCmSoP5I9Jdv/Ke6921RecQNNv0mOno1U+7UyNHI/LvaDpA4/lk0rwTsogT/gd/VHGIY1TmrHKfyRPVJejqilPRONdFJ9J+ZXBikSGQ4+ozs815MEA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9e0cc56-413e-4cad-a1c9-08df5c74dc66
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 19:35:09.3118
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: inuypJaYNz23VmxgxkZkQya4vjPDpQqesUm2Eaxk17qQaThiCaHWdhfnlBV3LqAsC8tyToG9jdJYzB5KC7kyeXNFeZLXY7izvLyWhy9DR6M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7920
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDAwOjM2ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCA0IHBvdGVudGlhbA0KPiBpc3N1ZXMgdG8gY29uc2lkZXI6DQo+IC0gW0hpZ2hd
IGRybS94ZTogZG91YmxlIGZyZWUgYW5kIGludmFsaWQga2ZyZWUoKSBpbg0KPiDCoCB4ZV9jb25m
aWdmc19kZWJ1Z19yZWxlYXNlX2NvbmZpZygpDQoNClRoaXMgd2FzIG15IGJ1Zy4gSSdsbCBmaXgg
aXQuDQoNCj4gLSBbTWVkaXVtXSBkcm0veGU6IGJyZWFraW5nIGNvbmZpZ2ZzIHBhdGhzIGFuZCBn
YXRpbmcgYXR0cmlidXRlcyBvbg0KPiDCoCBDT05GSUdfRFJNX1hFX0RFQlVHDQoNClRoaXMgaXMg
ZXhhY3RseSB0aGUgcmVhc29uIGZvciB0aGlzIHNlcmllcy4uLiB0aGVzZSBhcmUgbWVhbnQgZm9y
IGRlYnVnDQpvbmx5Lg0KDQo+IC0gW0xvd10gZHJtL3hlOiBvcnBoYW5lZCBkZWJ1ZyBjb25maWdm
cyBrZXJuZWwtZG9jIGluDQo+IMKgIHhlX2NvbmZpZ2ZzX2RlYnVnLmMNCg0KWWVhaCB3ZSBzaG91
bGQgaGF2ZSB0aGlzIGNoYW5nZS4NCg0KPiAtIFtMb3ddIGRybS94ZTogdW51c2VkIGhlYWRlciBp
bmNsdWRlcyBpbiB4ZV9jb25maWdmc19kZWJ1ZyBhbmQNCj4gY2FsbGVyDQo+IMKgIGZpbGVzDQoN
CkknbGwgcmVtb3ZlIGl0IGluIHRoZSBuZXh0IHJldi4NCg0KVGhhbmtzLA0KU3R1YXJ0DQoNCj4g
LS0NCj4gDQo+IGNvbW1pdCA2MWM5NDFhYzUwOTcyOGJjZWFmNGJkMTIyNGZmNTY5ZjIwNDkzYjc0
DQo+IEF1dGhvcjogU3R1YXJ0IFN1bW1lcnMgPHN0dWFydC5zdW1tZXJzQGludGVsLmNvbT4NCj4g
DQo+IGRybS94ZTogTW92ZSBkZWJ1ZyBjb25maWdmcyBlbnRyaWVzIHRvIHhlX2NvbmZpZ2ZzX2Rl
YnVnLmMNCj4gDQo+IFRoaXMgY29tbWl0IG1vdmVzIG5pbmUgZGVidWctb3JpZW50ZWQgY29uZmln
ZnMgYXR0cmlidXRlcyBmcm9tDQo+IHhlX2NvbmZpZ2ZzLmMgaW50byB4ZV9jb25maWdmc19kZWJ1
Zy5jIHVuZGVyIGEgbmV3IGRlYnVnLyBzdWJncm91cA0KPiBnYXRlZA0KPiBvbiBDT05GSUdfRFJN
X1hFX0RFQlVHLCBhbmQgdXBkYXRlcyBjYWxsZXJzIHRvIGluY2x1ZGUNCj4geGVfY29uZmlnZnNf
ZGVidWcuaC4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25m
aWdmcy5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfY29uZmlnZnMuYw0KPiA+IGluZGV4
IDNhMDVlMWNkOWRkYWQuLjg5ZWE1YTk0YjM4MTYgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9n
cHUvZHJtL3hlL3hlX2NvbmZpZ2ZzLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0veGUveGVf
Y29uZmlnZnMuYw0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiDCoHN0YXRpYyBzdHJ1Y3QgY29uZmln
ZnNfYXR0cmlidXRlICp4ZV9jb25maWdfZGV2aWNlX2F0dHJzW10gPSB7DQo+ID4gLcKgwqDCoMKg
wqDCoMKgJmF0dHJfY3R4X3Jlc3RvcmVfbWlkX2JiLA0KPiA+IC3CoMKgwqDCoMKgwqDCoCZhdHRy
X2N0eF9yZXN0b3JlX3Bvc3RfYmIsDQo+ID4gLcKgwqDCoMKgwqDCoMKgJmF0dHJfZW5naW5lc19h
bGxvd2VkLA0KPiA+IC3CoMKgwqDCoMKgwqDCoCZhdHRyX2d0X3R5cGVzX2FsbG93ZWQsDQo+ID4g
LcKgwqDCoMKgwqDCoMKgJmF0dHJfbWlncmF0ZV91bGxzX3BlcmlvZF9tcywNCj4gPiAtwqDCoMKg
wqDCoMKgwqAmYXR0cl9zdXJ2aXZhYmlsaXR5X21vZGUsDQo+ID4gLcKgwqDCoMKgwqDCoMKgJmF0
dHJfZW5hYmxlX211bHRpX3F1ZXVlLA0KPiA+IC3CoMKgwqDCoMKgwqDCoCZhdHRyX2VuYWJsZV9w
c21pLA0KPiA+IC3CoMKgwqDCoMKgwqDCoCZhdHRyX2VuYWJsZV92cmFtX3BhZ2Vfb2ZmbGluZSwN
Cj4gPiDCoMKgwqDCoMKgwqDCoMKgJmF0dHJfYmFkX3BhZ2VfZGVjYXlfc2VjcywNCj4gPiAtwqDC
oMKgwqDCoMKgwqAmYXR0cl9mb3JjZV9vY29kZV9sb2FkLA0KPiA+ICvCoMKgwqDCoMKgwqDCoCZh
dHRyX3N1cnZpdmFiaWxpdHlfbW9kZSwNCj4gPiDCoMKgwqDCoMKgwqDCoMKgTlVMTCwNCj4gPiDC
oH07DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gRG9lcyByZWxvY2F0aW5nIHRoZXNlIGF0
dHJpYnV0ZXMgdW5kZXIgZGVidWcvIGFuZCBnYXRpbmcgdGhlbSBvbg0KPiBDT05GSUdfRFJNX1hF
X0RFQlVHIGJyZWFrIGV4aXN0aW5nIHVzZXJzcGFjZSBzY3JpcHRzIGFuZCB0b29saW5nPw0KPiBB
dHRyaWJ1dGVzIHN1Y2ggYXMgZW5naW5lc19hbGxvd2VkLCBndF90eXBlc19hbGxvd2VkLA0KPiBj
dHhfcmVzdG9yZV9taWRfYmIsDQo+IGN0eF9yZXN0b3JlX3Bvc3RfYmIsIGFuZCBlbmFibGVfcHNt
aSB3ZXJlIGFscmVhZHkgZXhwb3NlZCBhdCB0aGUgdG9wDQo+IGxldmVsDQo+IHdpdGhvdXQgcmVx
dWlyaW5nIENPTkZJR19EUk1fWEVfREVCVUcuDQo+IA0KPiBHYXRpbmcgb24gQ09ORklHX0RSTV9Y
RV9ERUJVRyAod2hpY2ggZGVmYXVsdHMgdG8gbiBhbmQgZGVwZW5kcyBvbg0KPiBFWFBFUlQNCj4g
YW5kICFDT01QSUxFX1RFU1QpIGFsc28gY291cGxlcyBwZXJmb3JtYW5jZSB0dW5pbmcgdmlhDQo+
IG1pZ3JhdGVfdWxsc19wZXJpb2RfbXMgKGFkZGVkIGluIGNiODVkZGRmZWVkZiAoImRybS94ZTog
YWRkIG1pZ3JhdGUNCj4gVUxMUw0KPiBwZXJpb2QgY29uZmlnZnMgYXR0cmlidXRlIikpIHRvIGV4
dHJhIGRlYnVnIG92ZXJoZWFkLCBoaWRlcyB0aGUNCj4gZW5hYmxlX3ZyYW1fcGFnZV9vZmZsaW5l
IFJBUyBjb250cm9sIHdoaWxlIGJhZF9wYWdlX2RlY2F5X3NlY3Mgc3RheXMNCj4gdG9wLWxldmVs
LCBhbmQgZHJvcHMgeGVfY29uZmlnZnNfZGVidWcuYyBmcm9tDQo+IGFsbG1vZGNvbmZpZy9hbGx5
ZXNjb25maWcNCj4gY29tcGlsZS10ZXN0IGNvdmVyYWdlLg0KPiANCj4gWyAuLi4gXQ0KPiANCj4g
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2NvbmZpZ2ZzX2RlYnVnLmMNCj4g
PiBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdmc19kZWJ1Zy5jDQo+ID4gaW5kZXggNDU2
MTcyODJjZWM1NC4uMzhjMDU2Mjk2YjY0YyAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9k
cm0veGUveGVfY29uZmlnZnNfZGVidWcuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94
ZV9jb25maWdmc19kZWJ1Zy5jDQo+ID4gQEAgLTMsMTIgKzMsMTA5OCBAQA0KPiA+IMKgICogQ29w
eXJpZ2h0IMKpIDIwMjYgSW50ZWwgQ29ycG9yYXRpb24NCj4gPiDCoCAqLw0KPiA+IMKgDQo+ID4g
KyNpbmNsdWRlIDxsaW51eC9iaXRvcHMuaD4NCj4gPiDCoCNpbmNsdWRlIDxsaW51eC9jb25maWdm
cy5oPg0KPiA+IMKgI2luY2x1ZGUgPGxpbnV4L21vZHVsZS5oPg0KPiA+ICsjaW5jbHVkZSA8bGlu
dXgvY2xlYW51cC5oPg0KPiA+ICsjaW5jbHVkZSA8bGludXgvZmluZC5oPg0KPiA+ICsjaW5jbHVk
ZSA8bGludXgvcGNpLmg+DQo+ID4gKyNpbmNsdWRlIDxsaW51eC9zdHJpbmcuaD4NCj4gPiDCoA0K
PiA+ICsjaW5jbHVkZSAiYWJpL2d1Y19sb2dfYWJpLmgiDQo+ID4gKyNpbmNsdWRlICJpbnN0cnVj
dGlvbnMveGVfbWlfY29tbWFuZHMuaCINCj4gPiArI2luY2x1ZGUgInhlX2NvbmZpZ2ZzLmgiDQo+
ID4gwqAjaW5jbHVkZSAieGVfY29uZmlnZnNfZGVidWcuaCINCj4gPiDCoCNpbmNsdWRlICJ4ZV9j
b25maWdmc190eXBlcy5oIg0KPiA+ICsjaW5jbHVkZSAieGVfZ3RfdHlwZXMuaCINCj4gPiArI2lu
Y2x1ZGUgInhlX2h3X2VuZ2luZV90eXBlcy5oIg0KPiA+ICsjaW5jbHVkZSAieGVfcGNpX3R5cGVz
LmgiDQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gSXMgdGhlIG5ldyBpbmNsdWRlIG9mIGFiaS9n
dWNfbG9nX2FiaS5oIG5lZWRlZCBoZXJlP8KgIE5vdGhpbmcgZnJvbQ0KPiB0aGF0DQo+IGhlYWRl
ciBpcyB1c2VkIGluIHhlX2NvbmZpZ2ZzX2RlYnVnLmMuDQo+IA0KPiBTaW1pbGFybHksIHhlX2Nv
bmZpZ2ZzX2RlYnVnLmggYWRkcyBhbiB1bnVzZWQgaW5jbHVkZSBvZg0KPiBsaW51eC9iaXRzLmgs
IGFuZA0KPiBuaW5lIG9mIHRoZSB1cGRhdGVkIGNhbGxlcnMgKHhlX2d1Yy5jLCB4ZV9ndWNfYWRz
LmMsIHhlX2h3X2VuZ2luZS5jLA0KPiB4ZV9sYXRlX2JpbmRfZncuYywgeGVfbHJjLmMsIHhlX21p
Z3JhdGUuYywgeGVfcHNtaS5jLCB4ZV9yYXMuYywgYW5kDQo+IHhlX3J0cC5jKSBrZWVwIGFuIHVu
dXNlZCBpbmNsdWRlIG9mIHhlX2NvbmZpZ2ZzLmggYWZ0ZXIgc3dpdGNoaW5nIHRvDQo+IHhlX2Nv
bmZpZ2ZzX2RlYnVnLmguDQo+IA0KPiA+ICsNCj4gPiArLyoqDQo+ID4gKyAqIERPQzogWGUgQ29u
ZmlnZnMgRGVidWcgQXR0cmlidXRlcw0KPiA+ICsgKg0KPiA+ICsgKiBPdmVydmlldw0KPiA+ICsg
KiA9PT09PT09PQ0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IFNob3VsZCBEb2N1bWVudGF0aW9u
L2dwdS94ZS94ZV9jb25maWdmcy5yc3QgYmUgdXBkYXRlZCB0byBpbmNsdWRlDQo+IGRyaXZlcnMv
Z3B1L2RybS94ZS94ZV9jb25maWdmc19kZWJ1Zy5jP8KgIFJpZ2h0IG5vdyBpdCBvbmx5IHB1bGxz
DQo+IGtlcm5lbC1kb2MNCj4gZnJvbSB4ZV9jb25maWdmcy5jLCBzbyB0aGlzIG5ldyBET0Mgc2Vj
dGlvbiBhbmQgdGhlIG1vdmVkIGRlYnVnDQo+IGhlbHBlciBBUEkNCj4gZG9jdW1lbnRhdGlvbiBh
cmUgb21pdHRlZCBmcm9tIHRoZSBnZW5lcmF0ZWQgU3BoaW54IGRvY3MuDQo+IA0KPiBbIC4uLiBd
DQo+IA0KPiA+ICsvKioNCj4gPiArICogeGVfY29uZmlnZnNfZGVidWdfcmVsZWFzZV9jb25maWcg
LSByZWxlYXNlIGRlYnVnLXNwZWNpZmljDQo+ID4gY29uZmlnIHJlc291cmNlcw0KPiA+ICsgKiBA
Y29uZmlnOiB4ZSBjb25maWcgZGV2aWNlIHN0cnVjdHVyZQ0KPiA+ICsgKg0KPiA+ICsgKiBGcmVl
cyBhbnkgbWVtb3J5IGFsbG9jYXRlZCBmb3IgZGVidWcgY29uZmlnZnMgcGFyYW1ldGVycy4NCj4g
PiArICovDQo+ID4gK3ZvaWQgeGVfY29uZmlnZnNfZGVidWdfcmVsZWFzZV9jb25maWcoc3RydWN0
IHhlX2NvbmZpZ19kZXZpY2UNCj4gPiAqY29uZmlnKQ0KPiA+ICt7DQo+ID4gK8KgwqDCoMKgwqDC
oMKgaW50IGk7DQo+ID4gKw0KPiA+ICvCoMKgwqDCoMKgwqDCoGZvciAoaSA9IDA7IGkgPCBYRV9F
TkdJTkVfQ0xBU1NfTUFYOyBpKyspIHsNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKga2ZyZWUoY29uZmlnLT5kZWJ1Zy5jdHhfcmVzdG9yZV9taWRfYmJbaV0uY3MpOw0KPiA+ICvC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBrZnJlZShjb25maWctPmRlYnVnLmN0eF9yZXN0
b3JlX3Bvc3RfYmJbaV0uY3MpOw0KPiA+ICvCoMKgwqDCoMKgwqDCoH0NCj4gPiArfQ0KPiANCj4g
W1NldmVyaXR5OiBIaWdoXQ0KPiBEb2VzIHRoaXMgbG9vcCBjYXVzZSBhIGRvdWJsZSBmcmVlIGFu
ZCBpbnZhbGlkIGtmcmVlKCkgd2hlbiBhDQo+IGNvbmZpZ2ZzDQo+IGRldmljZSBncm91cCB3aXRo
IGN0eF9yZXN0b3JlX21pZF9iYiBvciBjdHhfcmVzdG9yZV9wb3N0X2JiDQo+IGNvbmZpZ3VyZWQg
aXMNCj4gcmVtb3ZlZD8NCj4gDQo+IHdhX2JiX3N0b3JlKCkgYWxsb2NhdGVzIGEgc2luZ2xlIGNv
bnRpZ3VvdXMgYnVmZmVyIGFuY2hvcmVkIGF0DQo+IHdhX2JiWzBdLmNzDQo+IGFuZCBwb2ludHMg
d2FfYmJbMS4uWEVfRU5HSU5FX0NMQVNTX01BWCAtIDFdLmNzIGludG8gdGhhdCBzYW1lDQo+IGFs
bG9jYXRpb24uDQo+IFdoZW4gcm1kaXIgdGVhcnMgZG93biB0aGUgZ3JvdXAsIGkgPSAwIGZyZWVz
IHRoZSBidWZmZXIgYW5kIHRoZQ0KPiByZW1haW5pbmcNCj4gaXRlcmF0aW9ucyBwYXNzIGFscmVh
ZHktZnJlZWQgb3IgaW50ZXJpb3IgcG9pbnRlcnMgdG8ga2ZyZWUoKSwNCj4gY29ycnVwdGluZw0K
PiBzbGFiIHN0YXRlIG9yIGNyYXNoaW5nIHRoZSBrZXJuZWwuDQo+IA0KPiBGcmVlaW5nIG9ubHkg
aW5kZXggMCwgYXMgeGVfY29uZmlnX2RldmljZV9yZWxlYXNlKCkgZGlkIGJlZm9yZSwNCj4gYXZv
aWRzIHRoaXMNCj4gcmVncmVzc2lvbi4NCj4gDQoNCg==
