Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796328141;
	b=NQ4cQN9QU5TZP0yWFdS7TuQXytfmVZYKbkgLh3Sp8KnQZUSfE85vHVx3/3PFaoJ5HRWo
	 aeVDOJDcHWSQAXFuWMlhzJBnEDW/RZop66fnTQW0FR6KlTluPoXGlgLawgjCoEC6oE6HO
	 +bT5hOibW2nxJQ7bkQAv1zVartZDg7qYaXJ81g8OKnDqbEyZKwTnX3ymCeaiXKMXm3Pkd
	 OWh8rP+V4al0W5D/EjNomC8lkk0apohjaW0CH8Ua5ZEHp7jMDvmfxWuVRcTUpErQ/V48I
	 iIcTgEXiosXCFm3r69Tldq7ADdAKNU7COKy+Kb0sfaQAnSzEQ4elSv20XvQELox2oLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328141;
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
	bh=HnwaSgiXpBcQ1kuQSsTtR91GK8OYi+8DKPTF4XCFaVs=;
	b=ydCpxY1iXRpISj2Fqw4FzYdhImI5j33AxA24DiFjqfhBoJCIGT57v4/FbViWQOy27hg6
	 iCd0SrTfjaVuZGXBlTa+fsNxHipa90cjfwfH+rkeCJrar29Ij5vs8Gc4+uslkWFRirFRJ
	 sSMjkZXszl31c4yIL6w06sC9pJktAC/vHc0r9HqU/xJ9u+AUzVagKN/7fTnHDXIWs3fD8
	 3CcrQhSWzdtBxTWFNmwBgPmeau+LVdPMAxTrXBhzP/ZaRULtVyh2pz2RczG9/7ATCrM4w
	 ndWDWBkt5h8abWi9NDPZCEhCuTtZJx70ANNPtanWOO+97WGBYSggaWVqcGmQOy104bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="RATO/0oz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77EA606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 20:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C77EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RATO/0oz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796328141; x=1827864141;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=HnwaSgiXpBcQ1kuQSsTtR91GK8OYi+8DKPTF4XCFaVs=;
  b=RATO/0oz8GMt3V3rtC2vkXVoYlOQJAOAGZ+q0UQ4XVBMj6Qw/wNedKas
   HOaUbHrq3nEAcMuoGyO0S+fk0fNH57xWZWYd4W3gQZeT6PpaldvQjY+VM
   wO8PfhLafAEAUuDGWgCcP6W1+qRLJdTz77lMUNyFFkXEVTWjkNVbf2QQf
   jZxqoaFB3p/FMI8/Q+7VsVgff8ZzzEEQVq17mnh5PRXrSOD4Rw/bQwYph
   wgF6Y4fMM2lafvDznYpPuoKlQdfSTfIaMAOgIHzzJoys3sCOeGPgwDjP4
   pV13Wc3HOX0wRC1QBvFYgTQJtNkhV22c2gyrpFQdqGfuXjT3ikEBPmsR/
   g==;
X-CSE-ConnectionGUID: 2dP5rPebTJu3rOCp2GSBKQ==
X-CSE-MsgGUID: fOwJ5wURRD2spk/YtXbcVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5406341"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5406341"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:02:21 -0800
X-CSE-ConnectionGUID: TTBSdh1SQ4yWuwRS1+Ftfg==
X-CSE-MsgGUID: njbNc2MaSPyefJZJ+yPPUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13722228"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:02:20 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:02:19 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:02:19 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.25)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:02:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dP5b7ZkyMlmuI/aCLM2C4p+q3mYRe/FJplfLs0ubEudUbLtHwQW/u/omh57F/B/yd37OxsrJg77QfAvFuAlfPEcJS6MiTcpe2UTwj5K90xWdN+aowGYAyvKvOhn4LndyvmVHx67xk1Jyh6idLbNTYWSTrF6974YmT+Dw7fut++VV+t5S5dyP8BwXJTypomEunVCLOp95OjImUsZw9jHbFbcBs51Puy6FOHW355NJC1nQORvUqsf3MQjZhjwdTedQBp1qrFSlQchyx0Xm8J4suY5LnclwSd0zFfc4JcupPfl8u8ISjkB0b7h+heUqCEo22p3GtNb+xflc/DJARIWZ9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HnwaSgiXpBcQ1kuQSsTtR91GK8OYi+8DKPTF4XCFaVs=;
 b=tItZjb0RGCU0VpHWCzLqHpUHSk3iwptdTlUDTajTxuEJw90G8WmXVsZL7CNqEyOmJQT8e25hq4I1BcV8RtS6orXWLQsHxQoTSmKLizwgep4r/Gst576JjSJVHhyAsQXxyXEz5EV3wZKbf1/CsigoPRM9s028LU1ORCGJC8wMYbTUhLdvA7776JUIkJFpggBF+/QXRsp2JJhJWklGd9GEs/IZOn5H1KCvOKp0VZeViv9JCW2LAi+bUuK/wcv4lwo6qXHkrZuQL/C8ncwB9MxEkuSi2Y2Fq25JNYITemQlFUfHYVblJ2Kcfidw5/jErQjOOP7+wWdnOaFNIAjhkM9g4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by CY5PR11MB6163.namprd11.prod.outlook.com
 (2603:10b6:930:28::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 20:01:55 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 20:01:55 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 1/2] drm/xe: Add enable_media module parameter
Thread-Topic: [PATCH 1/2] drm/xe: Add enable_media module parameter
Thread-Index: AQHdg1naxsprr5cuIEa7D70dJZfYWbdLs+QAgAAHsQA=
Date: Thu, 3 Dec 2026 20:01:55 +0000
Message-ID: <7da80c86d43afe5757d0d33575d326743d281f6f.camel@intel.com>
References: <20261203190926.249488-4-stuart.summers@intel.com>
	 <20261203190926.249488-5-stuart.summers@intel.com>
	 <sashiko-outbox-248519@kernel.org>
In-Reply-To: <sashiko-outbox-248519@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|CY5PR11MB6163:EE_
x-ms-office365-filtering-correlation-id: da482e5b-0c81-4918-5691-08df517847eb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|261026140227099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022113327099003|261022105027099003|261021135927099003|261026121527099003|261022075727099003|10067099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: uVMKXV5vLjk4NHKCTKR7cll2mQZzscre6PV71i3YlkL05vf2TQDPTBllYyf43m5Qj2/WdcVJBKvMMrtbMNT9lAlBMRplRN7e01r5UCbDxCIzu8iv1BSm0bhHDL4DZPtdt2TLzZCaYOQuPks6E5KU3ec/CnTFw9Tc5k7+XrD8QWgA04vZ6gjl6Ifq4XOgrtu9/Ds0FQU6c0G3cr60br5PCCDlpjjAFjObSpbeHHCS8rUd3iJHQXsqONicUaKsXFQOTGSlpiShflizV7YV9wZfYjGLKcDWrA49sRmWMHJ4eAK0fdMr0/OiJpC0ZniOUSLToNP2aMcaLxtwjvctHEpN7B9bgaV3LjjVqO0T2NmyPxkdu5k9XbhLQVuGz0eRIGCdKczeClAMZfniFfoNJdKCELvxKtD1+gUmiec7oZzUIpAy2yDTrYdp5v+FbsUrcInuDaU+6lrGtGT1iysvCK5VXWKgLQbp2awWL5weCfmMGydt3ksnm/MStyGzQIKqQfpGrCfXIpAXE++WAmdO60Hbd9GyodNwlo0Opa+aHOQ6+LJYv79F1WiyQbU1rHlbnHkJYeICoYZ8Do7xn40YenRVXGavhai1uHScp354EdCQObJAgv9VBDg4OaJnyzfEgcBU3Bb6OVG+qamtyZZt7b8FIKj+IZoUxkS01R0nyqw+o+uGD13y8MhZoxIKBO3ZpJTKLDhVEHjLpn4+1LA2nqKKTiXPVd0Jfo3MEuvyrH2O8Qs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(261026140227099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261021135927099003)(261026121527099003)(261022075727099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UUpnUkc3MGtNSWtXalZKL3Z2ZHR1QzZlWW9mWHN6UHFaRmMyS3A3RVd0Nng2?=
 =?utf-8?B?YlRwRnk4bGp3YmN3bGVXdVN2TzZUSnlvc2ptRFZ3d2VwRWRBT0pFbm9PUXp2?=
 =?utf-8?B?SXU1ZDR4eW0rS2RjakY4cGJTUS9PL2hHZXRtRXhmV0NxUDVTK0JEUnBhME1x?=
 =?utf-8?B?cHFtbWM5TTcyS3hCL3BScmIyR21zaEx6OU9NTjlHSDRENEZZTSsyT0p3RUdi?=
 =?utf-8?B?eHVDNFFlQmQ3SlpSekFlTHZBRVJ6ODJFN1dYOXJWMzVtUHZ4RkJ2UTExcmdE?=
 =?utf-8?B?WW9ycDgxSjUzN3V5UGZUT242ZEJxTERmUnVoVnJLWW5EcjFPMmFGc2FMeUU0?=
 =?utf-8?B?TVkvRXJZOTVqY3ppVG94NlEwczVJNjBXZVpvUVMwcklqTnNZQncyK0xtTWl0?=
 =?utf-8?B?c2hkS1lWd3I0QUlvdUV2Qlpzd1BYbDd0aC90WS91YVI1SDFON2hmY0NvVWRE?=
 =?utf-8?B?a2FwdVRTMDVnL3VYQ3BqaVpUY2hyeTgrWHZ2TzRUVmFoWGRyTm9NcFJmWDZ0?=
 =?utf-8?B?V2RUamtiNGw4Yng0b2d0R1poYXFXQjJBTGl6OVVVVzBHOFhlMXhiTis2WjZZ?=
 =?utf-8?B?R2I3NjdVUFAvNW8wTTArWnZJdnJUT3Zmcm9GY05QTk8xQ3JTNnJaaXpTMDdo?=
 =?utf-8?B?NyszNkhrQVlESnkvRkFab0thOG9qOTdFcWFPZE5nZDE1cmJhVlJnSkVQRzdB?=
 =?utf-8?B?alhvK3F4bEdIU3ovc0Q3Um9KOEI2cTZCQWVRUnFxdjgwMEdTdm1UK01DbG5m?=
 =?utf-8?B?Sk9wczQ3Njl1bVBHUzlKQjNPLzBQWE9TQVB1dGFmcjBNQjh3YkRMUmVUOWNR?=
 =?utf-8?B?aGt2NXFnbjVJY1F0V1VOSnZML0V4bVorWGFxcG1ra3UrTVdwWFhKNGpvd05a?=
 =?utf-8?B?bFcyWnMvVEp3VU9uLzF1elYzMVJWcGhuWlZrbGZkZUIvLzdxd1hsNVk1VkRs?=
 =?utf-8?B?VnpLWStsQ1lxdlV2MmNJYXkzYnlwd25tQ3MxTlR0SmVxNFJMTlJteEVVc3Uy?=
 =?utf-8?B?QyswUno2OGFRVGU4NndOTTJZSndsUlJHSElTVG1WUDZMTWNNa1lZQ21RVmJR?=
 =?utf-8?B?SjJZN1pxNUpxbmI4cUdoNXpicDZqK3RZMHhiNy8vdVQxS3hYNXlscDM2bXow?=
 =?utf-8?B?ZGJEUjZuUm55MGJxRzl1REkxTkcyT1gydGdEQlJHckxHa1Q1QjJDbThzbFpZ?=
 =?utf-8?B?VGZRcmtONTFSWkwwc0w1bDc3elJGcG8xSW82U0MwV01zSmQ2Z3VBTEhZOHls?=
 =?utf-8?B?UXVqSlNNOHJibkwxQ2Fjb0NuU0pGcnV0MUhaWURwZkszTC9ZTmcyUmQxTStm?=
 =?utf-8?B?WVZWSkNhVVhqdXVkMmdJT0JJcGQ3WEZuZDhvWDcxb2FYUFJBRGZhdC9zeW5o?=
 =?utf-8?B?NkdqaDlmNFloNlRRUEp4UEJ5cVdMRkJTcDVjZWp1azR5UjFWTEpVaTNTNGFj?=
 =?utf-8?B?amZQbHEvanpER1JjbkZCYS83ZW96S0dOVUJjMVcrRFkwOWRBREc0TDlSNUUv?=
 =?utf-8?B?Q3hNQVZZTGNuSlpJbDJoYjBvWVRrYlcrQ2xodTZobGhzYisrTzFka2VJVU1k?=
 =?utf-8?B?bTBvb2lHSE1RVVdsK3ViL1Z5OFh4MHFwR21aTzZZbzB0eGx2R1BPL1d4S29n?=
 =?utf-8?B?MnY2YVNrVnJ3VjBRWFdtYkxyejdCTDdPYXZuL0IxNzZOYVJndWNEMnJzbXAz?=
 =?utf-8?B?Q2Y0WjZYQytnVC84Qmp6QTlzNUZCb0xjWStvL1F6RXArU3dOS3MxVlhjNUtz?=
 =?utf-8?B?NjQ1OWlhWTFmRXBuc2dPMjM1VjNGcUhES29kdE80ay9sNmd6K1R1MUFzZTdm?=
 =?utf-8?B?bWNFdkFxaHVVV0hYNmRDK3BWL01YWVdGc1BTdGxBVjJ1b25hOFU2REgyY0xH?=
 =?utf-8?B?T1NtTFh4bHkxZ0xrQ2I4UWxKRjVBNEM4TjI4UzhoZS96QTBDMWtueGNsVzFC?=
 =?utf-8?B?ZzQzU2dHY1BYc1p5VFNxenRJaU9YSXdKR3RyZHdiZmhhc1VJYlRGUFVOaEdG?=
 =?utf-8?B?OE8ycUhrRG05K2xydURFbmd4YWpSY0FrMmsyTkJCczM3aDdDUmVPbVpCRk9j?=
 =?utf-8?B?NnBjN1krV3JKaEdWdjZZVDhYU1dkWThRRWo3TThhbEdrWDlOdlpTeGR2bzNl?=
 =?utf-8?B?R3AzQXVTcWJZNHFxbDhPUHhucGdTUXdxSEZ0THladGRFZzQ3aStMWnJDcGxL?=
 =?utf-8?B?WHFqbWQwMkFRa1orRTJoTE1NVWw1VVZzVWVvSWg3K2l6Vmg2eEtnOFYzVnBp?=
 =?utf-8?B?KzQrTGVzS3VZMVFuOFl4ay9Yd213NzBHY3VoNGFtV2JqeWJWbWxUSExLbFk2?=
 =?utf-8?B?aE1XdTVvdmQzOVVaQnI4Y0lqOVQyVGFHM0NIUlFWNjJjYXMrYjFjQnFzUXJy?=
 =?utf-8?Q?1NcGbubSlE8beeXI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <26DD75F054A5EC4A92435CE64332E325@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: GUvztLKYdAYDNNvPvCzHjTs7Z13GLp4DlwZeNxLaHIWbhbqULxuSCNYEGr77MqBZ6E3wcqTnr66eQNCcDSVRzrxGNSSWD+8C8lNOTQQmn0BYThbZv23SC8nBJs5ASmGn86uO0evUegCz2kczv1RmGvX7/HBTKHUBNQrAi2G4UNe7lqIzDBZA9TgPWDQD/w75MI9IEwGfKaCghQfkdmkjSqjCFvzARwPmt5DOVbLk+BUZ+fwu3irwI1oNfhTBRdpB2zZ6CFCDy/o+94+xrbfWLhAEKxEkUOrcySYYSDf6ytK60soM5ZeDapgO2pqmdv7X54lUC6g2x/Il/Aov7zpZqQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da482e5b-0c81-4918-5691-08df517847eb
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 20:01:55.4152
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vGHN2FsmvFFAEcBp1UEsRz3FfROOHGUXleclNQkwmT8OyFy0NmFoi2N/PUIRIy2mdSluCin5gAOY7CrLq8X800ExF7FROngSLXY263Z3U50=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6163
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTEyLTAzIGF0IDE5OjM0ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCA0IHBvdGVudGlhbA0KPiBpc3N1ZXMgdG8gY29uc2lkZXI6DQo+IC0gW0xvd10g
ZHJtL3hlOiBiYWQga2VybmVsLWRvYyB4cmVmIGFuZCBtaXNzaW5nIGNvbnN0IGluDQo+IMKgIHhl
X2RldmljZV9tZWRpYV9hbGxvd2VkKCkNCg0KSSdsbCBjbGVhbiB0aGlzIHVwLg0KDQo+IC0gW0xv
d10gZHJtL3hlOiBlbmFibGVfbWVkaWEgMDQ0NCBwZXJtaXNzaW9uIGNvbnRyYWRpY3RzIHdyaXRh
YmxlDQo+IGNvbW1pdA0KDQpIbS4uIGxldCBtZSByZXZpZXcgaGVyZS4gSSB0aGluayB0aGlzIGlz
IGNvcnJlY3QgYW5kIHdlIGp1c3Qgd2FudCB0aGUNCmNvbW1pdCBtZXNzYWdlIGZpeGVkIC0gYmFz
aWNhbGx5IHRoaXMgaXMgcmVhZCBvbmx5IGFmdGVyIHRoZSBwcm9iZSAoeW91DQpjYW4ndCBlbmFi
bGUgbWVkaWEgYXQgcnVudGltZSwgb25seSBhdCBwcm9iZSB0aW1lKS4NCg0KPiDCoCBjbGFpbQ0K
PiAtIFtMb3ddIGRybS94ZTogdW5tYXRjaGVkIGNsb3NpbmcgcGFyZW50aGVzaXMgaW4gZW5hYmxl
X21lZGlhDQo+IMKgIE1PRFVMRV9QQVJNX0RFU0MNCg0KSSBkb24ndCB0aGluayB0aGlzIGlzIGEg
cmVhbCBpc3N1ZSBidXQgSSdsbCBkb3VibGUgY2hlY2suLi4gVGhpcyBpcyBhDQpzdHJpbmdpZnkg
aGVyZSBzbyBpdCdzIGV4cGVjdGVkIHRoZSBxdW90ZXMgYW5kIHBhcmVudGhlc2lzIGFyZSBhIGxp
dHRsZQ0KYmFjayBhbmQgZm9ydGggaGVyZS4NCg0KPiAtIFtMb3ddIGRybS94ZTogYWxsb2NfbWVk
aWFfZ3QoKSBsb2dzIE1lZGlhIEdUIGRpc2FibGVkIG9uIHBsYXRmb3Jtcw0KPiDCoCB3aXRob3V0
IG1lZGlhIEdUDQoNCkkgZ3Vlc3MgaXQgd291bGQgYmUgbmljZSB0byBnZXQgZmVlZGJhY2sgb24g
dGhpcyBvbmUuIFRoaXMgc2VlbXMgbGlrZQ0KbG93IHByaW9yaXR5LCBidXQgYWxzby4uIG1heWJl
IGl0IGlzIGJlc3QgdG8ganVzdCBjaGVjayBpZiB0aGUgcGxhdGZvcm0NCmhhcyBtZWRpYSBiZWZv
cmUgbG9nZ2luZyBhIG1lc3NhZ2UuLi4NCg0KVGhhbmtzLA0KU3R1YXJ0DQoNCj4gLS0NCj4gDQo+
IGNvbW1pdCA5NTYzZGEwNWI2OGFmNDM5OGIzMDA2NDVmMjAzNDE3ZjIyZjgxYWU4DQo+IEF1dGhv
cjogU3R1YXJ0IFN1bW1lcnMgPHN0dWFydC5zdW1tZXJzQGludGVsLmNvbT4NCj4gDQo+IGRybS94
ZTogQWRkIGVuYWJsZV9tZWRpYSBtb2R1bGUgcGFyYW1ldGVyDQo+IA0KPiBUaGlzIGNvbW1pdCBh
ZGRzIGEgdHJpLXN0YXRlIGVuYWJsZV9tZWRpYSBtb2R1bGUgcGFyYW1ldGVyIHRvIGNvbnRyb2wN
Cj4gd2hldGhlciB0aGUgbWVkaWEgR1QgaXMgZW5hYmxlZCwgbGF0Y2hlcyB0aGUgY29tYmluZWQg
bW9kdWxlDQo+IHBhcmFtZXRlcg0KPiBhbmQgY29uZmlnZnMgZGVjaXNpb24gaW50byB4ZS0+aW5m
by5tZWRpYV9hbGxvd2VkIGR1cmluZyBlYXJseSBwcm9iZSwNCj4gYW5kIGV4cG9zZXMgaXQgdmlh
IHhlX2RldmljZV9tZWRpYV9hbGxvd2VkKCkuDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L2dwdS9kcm0veGUveGVfZGV2aWNlLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9kZXZp
Y2UuYw0KPiA+IGluZGV4IDg2ZGU1ZjE4M2MwYTAuLmRlMWIyOTA3MWJiODAgMTAwNjQ0DQo+ID4g
LS0tIGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2RldmljZS5jDQo+ID4gKysrIGIvZHJpdmVycy9n
cHUvZHJtL3hlL3hlX2RldmljZS5jDQo+ID4gQEAgLTM3OSw2ICszNzksMjAgQEAgYm9vbCB4ZV9k
ZXZpY2VfaXNfYWRtaW5fb25seShjb25zdCBzdHJ1Y3QNCj4gPiB4ZV9kZXZpY2UgKnhlKQ0KPiA+
IMKgfQ0KPiA+IMKgI2VuZGlmDQo+ID4gwqANCj4gPiArLyoqDQo+ID4gKyAqIHhlX2RldmljZV9t
ZWRpYV9hbGxvd2VkKCkgLSBDaGVjayB3aGV0aGVyIHRoZSBtZWRpYSBJUCBtYXkgYmUNCj4gPiB1
c2VkLg0KPiA+ICsgKiBAeGU6IHRoZSAmeGVfZGV2aWNlIHRvIGNoZWNrDQo+ID4gKyAqDQo+ID4g
KyAqIFJldHVybnMgdGhlIGRlY2lzaW9uIGxhdGNoZWQgZHVyaW5nIGVhcmx5IHByb2JlLCBzZWUN
Cj4gPiArICogQHhlX2RldmljZS5pbmZvLm1lZGlhX2FsbG93ZWQuDQo+ID4gKyAqDQo+ID4gKyAq
IFJldHVybjogdHJ1ZSBpZiBtZWRpYSBtYXkgYmUgdXNlZCwgZmFsc2Ugb3RoZXJ3aXNlLg0KPiA+
ICsgKi8NCj4gPiArYm9vbCB4ZV9kZXZpY2VfbWVkaWFfYWxsb3dlZChzdHJ1Y3QgeGVfZGV2aWNl
ICp4ZSkNCj4gPiArew0KPiA+ICvCoMKgwqDCoMKgwqDCoHJldHVybiB4ZS0+aW5mby5tZWRpYV9h
bGxvd2VkOw0KPiA+ICt9DQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gU2hvdWxkIEB4ZV9kZXZp
Y2UuaW5mby5tZWRpYV9hbGxvd2VkIHVzZSAmIGluc3RlYWQgb2YgQCBzbyBrZXJuZWwtZG9jDQo+
IGdlbmVyYXRlcyBhIHN0cnVjdCBtZW1iZXIgY3Jvc3MtcmVmZXJlbmNlP8KgIEFsc28sIHNpbmNl
DQo+IHhlX2RldmljZV9tZWRpYV9hbGxvd2VkKCkgb25seSByZWFkcyB4ZS0+aW5mby5tZWRpYV9h
bGxvd2VkLCBzaG91bGQNCj4gaXRzDQo+IHBhcmFtZXRlciBiZSBjb25zdCBzdHJ1Y3QgeGVfZGV2
aWNlICp4ZSAoaGVyZSBhbmQgaW4geGVfZGV2aWNlLmgpIHRvDQo+IG1hdGNoIHhlX2RldmljZV9p
c19hZG1pbl9vbmx5KCkgcmlnaHQgYWJvdmUgaXQ/DQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfbW9kdWxlLmMNCj4gPiBiL2RyaXZlcnMv
Z3B1L2RybS94ZS94ZV9tb2R1bGUuYw0KPiA+IGluZGV4IDg5NzcyNGNiNWNmYjguLmQ2ZjNkZDU0
NjEzZTQgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX21vZHVsZS5jDQo+
ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX21vZHVsZS5jDQo+ID4gQEAgLTM4LDYgKzM5
LDEyIEBAIG1vZHVsZV9wYXJhbV9uYW1lZChzdm1fbm90aWZpZXJfc2l6ZSwNCj4gPiB4ZV9tb2Rw
YXJhbS5zdm1fbm90aWZpZXJfc2l6ZSwgdWludCwgMDYwMCkNCj4gPiDCoE1PRFVMRV9QQVJNX0RF
U0Moc3ZtX25vdGlmaWVyX3NpemUsICJTZXQgdGhlIHN2bSBub3RpZmllciBzaXplIGluDQo+ID4g
TWlCLCBtdXN0IGJlIHBvd2VyIG9mIDIgIg0KPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgICJbZGVmYXVsdD0iDQo+ID4gX19zdHJpbmdpZnkoWEVfREVGQVVMVF9TVk1fTk9USUZJ
RVJfU0laRSkgIl0iKTsNCj4gPiDCoA0KPiA+ICttb2R1bGVfcGFyYW1fbmFtZWQoZW5hYmxlX21l
ZGlhLCB4ZV9tb2RwYXJhbS5lbmFibGVfbWVkaWEsIGludCwNCj4gPiAwNDQ0KTsNCj4gDQo+IFtT
ZXZlcml0eTogTG93XQ0KPiBTaG91bGQgZW5hYmxlX21lZGlhIGJlIHdyaXRhYmxlICgwNjAwKSBv
ciBpcyB0aGUgY29tbWl0IG1lc3NhZ2UNCj4gaW5hY2N1cmF0ZT8NCj4gDQo+IFRoZSBjb21taXQg
bWVzc2FnZSBzdGF0ZXMgdGhhdCBib3RoIGlucHV0cyBhcmUgd3JpdGFibGUgd2hpbGUgdGhlDQo+
IGRyaXZlcg0KPiBydW5zLCB3aGljaCBpcyB3aHkgdGhlIGRlY2lzaW9uIGlzIGxhdGNoZWQgaW50
byB4ZS0NCj4gPmluZm8ubWVkaWFfYWxsb3dlZC4NCj4gSG93ZXZlciwgMDQ0NCBtYWtlcyAvc3lz
L21vZHVsZS94ZS9wYXJhbWV0ZXJzL2VuYWJsZV9tZWRpYSByZWFkLW9ubHksDQo+IGFuZA0KPiBn
dF90eXBlc19hbGxvd2VkX3N0b3JlKCkgaW4geGVfY29uZmlnZnMuYyBhbHJlYWR5IHJlamVjdHMg
d3JpdGVzIHdpdGgNCj4gLUVCVVNZIG9uY2UgdGhlIGRldmljZSBpcyBib3VuZC4NCj4gDQo+IElm
IGVuYWJsZV9tZWRpYSBpcyBtZWFudCB0byBiZSBydW50aW1lLXdyaXRhYmxlLCBtZWRpYV93YW50
ZWQoKSBpbg0KPiB4ZV9wY2kuYyBhbHNvIHJlYWRzIHhlX21vZHBhcmFtLmVuYWJsZV9tZWRpYSB0
d2ljZSB3aXRob3V0DQo+IFJFQURfT05DRSgpDQo+IGludG8gYSBsb2NhbCB2YXJpYWJsZSwgd2hp
Y2ggd291bGQgY3JlYXRlIGEgZGF0YSByYWNlIGFnYWluc3QNCj4gY29uY3VycmVudA0KPiBzeXNm
cyB3cml0ZXMuDQo+IA0KPiA+ICtNT0RVTEVfUEFSTV9ERVNDKGVuYWJsZV9tZWRpYSwgIkVuYWJs
ZSB0aGUgbWVkaWEgR1QsIHdoZW4gcHJlc2VudA0KPiA+ICgtMT1hdXRvLCAwPWRpc2FibGUsIDE9
ZW5hYmxlKS4gIg0KPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgIkRpc2FibGlu
ZyBvdmVycmlkZXMgYW55IG1lZGlhIEdUIHNlbGVjdGVkIHZpYSB0aGUNCj4gPiBndF90eXBlc19h
bGxvd2VkICINCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJjb25maWdmcyBh
dHRyaWJ1dGUgIg0KPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgIltkZWZhdWx0
PSIgX19zdHJpbmdpZnkoWEVfREVGQVVMVF9FTkFCTEVfTUVESUEpDQo+ID4gIl0pIik7DQo+IA0K
PiBbU2V2ZXJpdHk6IExvd10NCj4gVGhlcmUgaXMgYSBzdHJheSB1bm1hdGNoZWQgY2xvc2luZyBw
YXJlbnRoZXNpcyBhZnRlciBbZGVmYXVsdD0tMV0gYXQNCj4gdGhlDQo+IGVuZCBvZiB0aGlzIGRl
c2NyaXB0aW9uIHN0cmluZy4NCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvZ3B1L2RybS94ZS94ZV9wY2kuYw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX3Bj
aS5jDQo+ID4gaW5kZXggM2Y2MWQzZWVjMmUyYy4uN2FmZDIwZDFkMjk4MyAxMDA2NDQNCj4gPiAt
LS0gYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfcGNpLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9k
cm0veGUveGVfcGNpLmMNCj4gPiBAQCAtOTYyLDggKzk3Nyw4IEBAIHN0YXRpYyBzdHJ1Y3QgeGVf
Z3QgKmFsbG9jX21lZGlhX2d0KHN0cnVjdA0KPiA+IHhlX3RpbGUgKnRpbGUsDQo+ID4gwqDCoMKg
wqDCoMKgwqDCoHN0cnVjdCB4ZV9kZXZpY2UgKnhlID0gdGlsZV90b194ZSh0aWxlKTsNCj4gPiDC
oMKgwqDCoMKgwqDCoMKgc3RydWN0IHhlX2d0ICpndDsNCj4gPiDCoA0KPiA+IC3CoMKgwqDCoMKg
wqDCoGlmICgheGVfY29uZmlnZnNfbWVkaWFfZ3RfYWxsb3dlZCh0b19wY2lfZGV2KHhlLT5kcm0u
ZGV2KSkpDQo+ID4gew0KPiA+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqB4ZV90aWxl
X2luZm8odGlsZSwgIk1lZGlhIEdUIGRpc2FibGVkIHZpYQ0KPiA+IGNvbmZpZ2ZzXG4iKTsNCj4g
PiArwqDCoMKgwqDCoMKgwqBpZiAoIXhlX2RldmljZV9tZWRpYV9hbGxvd2VkKHhlKSkgew0KPiA+
ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqB4ZV90aWxlX2luZm8odGlsZSwgIk1lZGlh
IEdUIGRpc2FibGVkXG4iKTsNCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJl
dHVybiBOVUxMOw0KPiA+IMKgwqDCoMKgwqDCoMKgwqB9DQo+IA0KPiBbU2V2ZXJpdHk6IExvd10N
Cj4gU2hvdWxkIHRoZSBNRURJQV9WRVIoeGUpIDwgMTMgfHwgIW1lZGlhX2Rlc2MgY2hlY2sgcmln
aHQgYmVsb3cgdGhpcw0KPiBydW4NCj4gYmVmb3JlIGxvZ2dpbmcgIk1lZGlhIEdUIGRpc2FibGVk
Ij8NCj4gDQo+IFdoZW4geGUuZW5hYmxlX21lZGlhPTAgaXMgc2V0IG9uIGEgcHJlLU1lZGlhLTEz
IGRldmljZSBzdWNoIGFzIERHMiwNCj4gYWxsb2NfcHJpbWFyeV9ndCgpIHN0aWxsIGFkZHMgbWVk
aWFfZGVzYy0+aHdfZW5naW5lX21hc2sgdG8NCj4gcHJpbWFyeV9ndA0KPiB3aXRob3V0IGNoZWNr
aW5nIHhlX2RldmljZV9tZWRpYV9hbGxvd2VkKCksIGFuZCBhbGxvY19tZWRpYV9ndCgpIHRoZW4N
Cj4gbG9ncyAiTWVkaWEgR1QgZGlzYWJsZWQiIGFueXdheTsgb24gbWVkaWEtbGVzcyBkZXZpY2Vz
IGl0IGxvZ3MgdGhhdA0KPiBtZXNzYWdlIGV2ZW4gdGhvdWdoIG5vIG1lZGlhIEdUIGV4aXN0cy7C
oCBUaGUgY29tbWVudHMgb24NCj4gaW5mby5tZWRpYV9hbGxvd2VkIGFuZCB4ZV9kZXZpY2VfbWVk
aWFfYWxsb3dlZCgpIGFsc28gZGVzY3JpYmUgdGhlDQo+IGZsYWcNCj4gYXMgZ292ZXJuaW5nIG1l
ZGlhIElQIHJhdGhlciB0aGFuIHN0YW5kYWxvbmUgbWVkaWEgR1RzLg0KPiANCg0K
