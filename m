Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817534;
	b=oXCNcrLJKkvvlsZcw/k+K66j+gLqLtJosqx73IJ0kJ0cZR0Jw9WGehr/hNn1PFtAhjkz
	 RlRQQ1PfmtEjyJEHr+8aLXeAV8kwneNOdI23JKg7+yCnkV4sTf6ZpfKRmGYwP/AGzle0k
	 P0OhA6tk4mC9XxXZ4NxUmkX6dfSqsiZbzvOjkTFckL97iQdVVjMXxiS13X3Wg3o6j+jPq
	 fcwkp4xNw7zP6EmBaSjfMHmoWNMJ4DRlQ7ihZ2A4+YNZNSDaaaMmiBKt/CdmAKsyLiw1/
	 wLke0x7SM0OrXafJ3Xu72qEog9O01dnxZuhmC2Wc20D8pJClLlD41r9Q5amqeOe+jxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817534;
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
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=sp9k8mfLTx8FVAu52eYmOyvR6KZoajYE6dI51gLV0nQ=;
	b=g2dssGK1RMp3xM5KkkNap09q8vJJncBPn1H4PypF9iyp7K/ba0cILgybzbIzlRYvKcUc
	 if0vYPULw7N5HBTFUakTmak/b1lSA5x+4BIVecbWycHWRoM2BseOsflb5oQz2TATB96C2
	 2EkoVNFcMJTlkrlS+t8uzucvC6Nn6lM8lQfdJAAB7CcQcQ3MUzp7LVIqQI4qlhwzwHMCp
	 OjsNTq6GS7BqfMqBb+1UrOjuY7QlP0asZHzuCzWjIJ4N2O97zdGjGbha5phaaF/7ejBNQ
	 I7HNHLAAFxAyTCvaF/PmtaOFXCdqltrrg48a6NacTgejukg90dvtcQGSTqu2EPBA+Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QnRyAUV4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D8E606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QnRyAUV4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796817535; x=1828353535;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=sp9k8mfLTx8FVAu52eYmOyvR6KZoajYE6dI51gLV0nQ=;
  b=QnRyAUV4hW+rubqeA2nyHA3cLEdNtl9MJ95vSPYwprSsjHM9kf5wjRZx
   bHhHjwsgLaPGIEhmj6HqILg8J6NY01WLc7XSK4JTSzeslc2AtUmFSCGiu
   8hT/o+pfy39yp46Ct+Az5EPkMOsQSM2LNbvZPWxy8dBVDqHvNGtlT74PL
   h6REvlKUbeI2FABvbM3P32t4A7IOK9p8BPzalVjLrmOF6FrTvedlHKOgP
   2UgFEQP34aOeWDo+dSckFRnykdaT0hGcs79SuWUfuTO0IKzqCK4D3kKU1
   DxokmYvU0aZAWHM5mN1PQ7sbPvv8lLsLJKuoWah71fJ0QfaKayCFI+ZAf
   Q==;
X-CSE-ConnectionGUID: RRblGyTnSsqlxI1crllPgA==
X-CSE-MsgGUID: rnE1MyzjTMejCmuaBFY16g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5700702"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5700702"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:58:48 -0800
X-CSE-ConnectionGUID: i2N5ltEESpSonP/dNq+2HQ==
X-CSE-MsgGUID: erHdM6r+T6K6bYDNTGe/+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15383441"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:58:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:58:44 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 03:58:44 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:58:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GCq7lFx59L1wHLKjSRl8ESg6CdnOpkTxvoSXh86TsVldQ3PQzQpupep15G7tREBWknDz8H3foYEWFusYpOZlOqWoIzWWrIu8qvt8Qj3Lm3AD7O5JdJDE03zbp2Q5etp9K7t5o0qowxDaJViLd1dLZjhJIIXAOtdYtz7z7TmY4dh2ZJYAq2YrJc8qVH5MEBK0n69O91xhJzZi1q7L/qj/lCOvQEKQ5trjpp7zQGHaDI1bOtcqB7iRzZ4pnltLMfzUTH6IuFYUQ+Lj8FLwVjcV0vOCjdSJqlBua2WXPDBZ3h7XtgdL5Fx8UaTgAeaoMS5uIQM2Faen6loSFY67k0a2dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sp9k8mfLTx8FVAu52eYmOyvR6KZoajYE6dI51gLV0nQ=;
 b=gc6gJfWQddveOsgI74M/xAcDdypocmPkCrqkXyLCACuNmBOJAz7To6AH5Quv9BmfrA40VZuoXtuosLRj3TO7rt9Oz6kYcBCynhlcRLlUhifqrcdARj1UjoEoEnGPyvXn5ad/IyKqbtP5Pe9J3pQbjTguIZjSuDXqcSJsszCwypZAskbBzV5KwI7ObFfVvue8XQwp37wlUGpsyVhSfAgzW0FYrRE2aONsm1e9Fw8CWqx2hG6HQwd4Hc9hPg5JvmodjUiCEY8pEg2MuFQ4psXscs9DLio3Id4hCZ/CbbAHEhkHp6suE+AX08osq1zQgccn1nOEWQyrOKz6/G+QyIppQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SJ2PR11MB7669.namprd11.prod.outlook.com
 (2603:10b6:a03:4c3::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:58:36 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 11:58:36 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: RE: [PATCH v5 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
Thread-Topic: [PATCH v5 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
Thread-Index: AQHdh7y4HO3EixUmEkmc0ULtB5/mOrdUmAqAgAABPrA=
Date: Wed, 9 Dec 2026 11:58:36 +0000
Message-ID: <DS4PPFE901A304F0391CAAF7EB8334D2E96E3552@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
 <20261209090645.3316236-18-suraj.kandpal@intel.com>
 <sashiko-outbox-258638@kernel.org>
In-Reply-To: <sashiko-outbox-258638@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SJ2PR11MB7669:EE_
x-ms-office365-filtering-correlation-id: de1df934-869c-42e9-36c1-08df55ebc1b7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|10067099003|261009223027099003|5023799004|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: uNZrN41ewglymFEDTwTiUq6yQNwxaF90bLt8jr89F8bTRvGZ5h2DLEHfCkQaKJLJeReajhQeYEJ4jq5i4OIfC/UfYVtXfuScW8GkpC0xD3zNd++OkWItp+HLE0n9rLT33MUxxD/YphsXbUVFpSSHutME0AVFRyjm2NPkQMD3pxT92v2Us4JworWvvQIqEcAnQvB3zmABx9E4fn4eAJs/HrmjeLHR8F0Tjmg8roeFcsZxMktLMVkdMMxVDLsZJwhEW+qbDYKDfonTAL/c28Mc/rPOmZTsyU/nyolVogzfwHoifWxqRKG+Up7xt5NbDFge1AFBzKEzJuwJNgEVeXGphSqpSvWocjKuSkhHDRe/qgiTn4+3iq8HL5+wunZen+76n62RYlNUhZZMsYLmLFQenAF0egWUPZmExG3+Nq1AOurivCDte3tSE+GKkPthjgaSIzLjjCgNv6LK5SAcwaTf1e6t9BIJDnisbHKhvSyDHtx72gqUthde7bPFBWSbNDmQ5nXNlHcARr3l7re3j9RMKOLPFP8CiW4wzL0eBXHdDRfEyev2SQ5v8wNyPfQ1Rl5eEcp5cTgSiuALs9lRZ9hvM1XNgtmfl5vGBlezn376XhnYhenPU/1cilc0q/WfOXgpYqB5pjMO1UGqD74IYYgT09+pWpz9e+p+7osezU5MBGc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(10067099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?K2xIVDNjWmJOTG54cjI4djFSVEZEVmh6WVBOcVMyZlB3MkNaemMrL3pqRjFW?=
 =?utf-8?B?aXVXOXJjU0NNejQzWEVUdkpJSzdTK3hVQ0RKZUFodlVCZFp5L0F2MzV6cmN3?=
 =?utf-8?B?SkM2bWVXdnh1NEh2UVRCTDl3aUhha2l0WW9vLzl4WTdtTlNMamdZNzdoTS9L?=
 =?utf-8?B?MzhKbTVaQVlyRiszR1hXWDFBV0s2c1hjTGNSZFNBMG9oZXkyMCtTUGpmNUpy?=
 =?utf-8?B?UU9FNEVtVkhmWUlWaFdENEVyNFc1L3ZkWWpzS0w2Rkdlc2pCeitGQ21uVnlv?=
 =?utf-8?B?SzJ3eVZHR2h1QS9uMjBvYjJvNGNPTUdFaHNCZVdzcDNZZ080UTZ5alZyQW1a?=
 =?utf-8?B?Ump0M3pyeDFDSGg1VmJYL1Z6cWJWMVozeHpFcFlrOVVlVXZGalJWVGtkNE5K?=
 =?utf-8?B?WXFiaURId0RCUVU2VzdrblUxUXpVR1hjR0phUGhUWGJwcTNMekFKRHF0UEZN?=
 =?utf-8?B?MUJyakNhbnZScVlwMi8xZWJVRXJacmt5eXlsZkw1Y2pUM0lxbzdiNnRNT010?=
 =?utf-8?B?MkJMQ3k5cVY0TEIzVXdwV0JjVkFrcXlUOUxVUStFeEcwRk94N21ZVitKQ1Jo?=
 =?utf-8?B?MFNDb2t1S0VoMVRjWDF1WlppdlRYSVI3Z2VhdlBxdkZFZ3ZHN25iMzVwNnNm?=
 =?utf-8?B?THhsVDVnMllFVSsvMnZhQm5uTit4QldEQTkvcGxPVlBYMERUSnpJZkpWVW9z?=
 =?utf-8?B?aVJTVjhNTkJHR2U4MkU5ZkliMmJ4UVJuK1IxOTdyaG9zYmV5d3Awc0RieDUx?=
 =?utf-8?B?RkRqUWZpVlVxeDlpTld2ZkNUcHdiTWFQbyt6Z1NuY0pjL0NlTytCbGd4R1Fw?=
 =?utf-8?B?MEw2Yis2azhKZzk2cjl4cDhxT2hsMW1vcFZuQkROTnJjYUs2b2NEVEQwa25z?=
 =?utf-8?B?OS9sUWdIMERDakl5WXhQUjNIbnhTYmRkVjhkZVRDT2x2REhXZ2hQbGg0QWpG?=
 =?utf-8?B?cE5TTVpiQ296TUJ6UlpnYnFtNmlqMk1GeGVYSUV3dE5HckU2VkJqSG9jOXpr?=
 =?utf-8?B?cjZqd3pxT1Z1ZXVOa2czdURJdlFHU0ltcWJRUVhpMGJDVHYydkN5SkdCUEhG?=
 =?utf-8?B?bDh1b3h1YzZETVVkekhHcU9JSXRlcVdnSDFoSnNzMWl5dGVXNTdsYWc0NXNC?=
 =?utf-8?B?NFhhZTZkNEhmbEQ2VUhFY09KWnkyOUF4MkE2aDVyY3RhQlNiYW5kamRRRkxl?=
 =?utf-8?B?aTd1ZnlManF1Y21iTERSMk84NWwwTUNnSnpzd3A4NW5qdmZlUEJhMEVtWEJR?=
 =?utf-8?B?TGlMbFFTVVhuTTc0cldleC90SW1uOUFtZnVXdmJsZGtFUjArYWtqeE5raStE?=
 =?utf-8?B?MithdHFrVThxNTNYZnJuN3JEa1JRSDBWM3BMcnVMY0daaTZMeks2TnY0Y1Jr?=
 =?utf-8?B?OC84THJreU9pU3FVVGt6VkF0RVJWRTdiRnFUdW9jd3NPMDhabEtTQnZGSGEz?=
 =?utf-8?B?cHpKTGZlOUlLVzdRUTZ0d1hKNDdISzNyK1UwZ2l3b0ptOUFaVHZ2TFVmWG1I?=
 =?utf-8?B?Z2hLK0FOM0VxUGZyTkhRaCtlbHlNaUpEZGVZeFpabjhxYlFLSjF1NFdRQU53?=
 =?utf-8?B?WkZHNHljQUxDcTNyQnFTRW56aDN1WFpUZitGWnhacStnQ0RONFNYZm1JemNB?=
 =?utf-8?B?eTNDa2EyVXQrZC9Gcmc1VFJXb2NLcitqYjFzNVJVeTdjaEhvVDV4dGZrdkZJ?=
 =?utf-8?B?TTZqbnRvY243Uk9pakhheTVtWXo1NGVVOUlocEdWaEJMY3Z2MSs5M3p0Yk4z?=
 =?utf-8?B?bGZaVVdnUVBTVG5Rdk9RUVA5SGlWQVd6MllhZVF6dlpZVUdvamNZN2JQMVlo?=
 =?utf-8?B?Q2pONmNDTE9NcXhrMGZLZXluMTZmV3N4T2VkR1Z2aG9taU9RNTV3WlNrRWJi?=
 =?utf-8?B?Y2EvcWs4R3MwMHpROXNoRUlkdVpPcXRBTnFVY0o2QTlDT0Z2cFZoUzNZS3B3?=
 =?utf-8?B?RzlsSWZKTjM2WXZIditxUDA2NVpiMTEyQVRiSFA3WERhQ2dmeGx1ZHVTMzhj?=
 =?utf-8?B?SjVmY0gvWjlJQno2SWk3M1o3SWRTN0ladG4vVzRpdUVDaDJ5L0tXWUJvTzJz?=
 =?utf-8?B?Q2NEcFNtdU9mNTBwOXF2dy9KdVl1RGNjSGh6a0xUNlJKd1ZtTUJEbHB5QnJE?=
 =?utf-8?B?ZS8wWXkxNUJUZ3hlV25UbjJoNWgwNEVYaGJPM2N0MkdrSjhaSnA5ZkprakQ5?=
 =?utf-8?B?T1JKbjdCYVVtRmVhK3ZyemJHRDhQSUI2R25VV2pidk41S29IMHNvSUcvOGdn?=
 =?utf-8?B?ZjR4MTZEcXJnMTNRZFl6N252bmlYbmwvRU10NHd4cTFtd213TnNxUk43WnFR?=
 =?utf-8?B?ckE4OEsvNlRobU5EMTRZVk5ubHVpa3B6VU4yUEZnS3ZXak4zZGt1TWhGTFFQ?=
 =?utf-8?Q?FgeS0eu4wAgm4tPjU3X+HvsSJ07W9Xmt9bWzchkJk9jWh?=
x-ms-exchange-antispam-messagedata-1: XLiBAVGEdxc34g==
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
X-Exchange-RoutingPolicyChecked: aXjo1RmXeshS6JUkTIwJUMYSe6RdI5UJUPCctZlRrwYaiQqQInuWSENuE/WC8jilMbE++1DtSGt7oUZpaHmxU9U/Q/fc9DMHhXstp8kZRhYFaEhWN2WTzWEPrPtC+JYQ3+LPYtYDS7ATdV7wF5JJGn+Pc3017M1mCZPJt8yrG66Osp5Ux5VY8+b5w0Nd7xcU3jYRfBQSGuwMUNoo2xNThdgoZKYSLAIJGXjTM2l8c0ci+4dw3G9gATaaLm3iuTiIlHh+auNekhSwg8WYmayzulCoP9qrhBdil5dBehDw71rf1bYVeTvKikElsTv61/a643uLI5jzkLHUSrT+ekVcwA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de1df934-869c-42e9-36c1-08df55ebc1b7
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 11:58:36.5222
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e6NofsQveUsnbU//+Fu+xpdTV+e8D+L+go+mCCZ1U3IVqT2/cvj2YwsXD71Os9MwIfaegGTU5z9bUrosZ+gUOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7669
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBSZTogW1BBVENIIHY1IDE3LzE3XSBkcm0vaTkxNS9kaXNwbGF5OiBVc2UgcGlw
ZWxvY2sgJiBkaXNhYmxlIFBvcnQNCj4gU3luYyBQVEwNCj4gDQo+IFRoYW5rIHlvdSBmb3IgeW91
ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDMgcG90ZW50aWFsIGlzc3Vl
cyB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTWVkaXVtXSBkcm0vaTkxNS9kaXNwbGF5OiBiZHdfdHJh
bnNjb2Rlcl9tYXN0ZXJfcmVhZG91dCgpIGlnbm9yZXMNCj4gICBwb3J0IHN5bmMgb24gUFRMDQo+
IC0gW01lZGl1bV0gZHJtL2k5MTUvZGlzcGxheTogaW50ZWxfcGlwZWxvY2tfY29tcGF0aWJsZSgp
IHNraXBzIEMxMC9DMjANCj4gICBjaGVjayBhZnRlciBUQlQNCj4gLSBbTWVkaXVtXSBkcm0vaTkx
NS9kaXNwbGF5OiBpbnRlbF9jeDBwbGxfY29tcGFyZV9od19zdGF0ZSgpIGJyZWFrcw0KPiAgIEMx
MC9DMjAgdGlsZSBzeW5jDQo+IC0tDQo+IA0KPiBjb21taXQgOGYzMTU3YjFiNTQ5YjBlNDFmOTU2
ZGVhNjNkNjFkOWEwYTA2MjE5Yg0KPiBBdXRob3I6IFN1cmFqIEthbmRwYWwgPHN1cmFqLmthbmRw
YWxAaW50ZWwuY29tPg0KPiANCj4gZHJtL2k5MTUvZGlzcGxheTogVXNlIHBpcGVsb2NrICYgZGlz
YWJsZSBQb3J0IFN5bmMgUFRMDQo+IA0KPiBUaGlzIGNvbW1pdCBlbmFibGVzIHBpcGVsb2NrIGFu
ZCBkaXNhYmxlcyBsZWdhY3kgcG9ydCBzeW5jIG9uIERJU1BMQVlfVkVSDQo+IDMwIHBsYXRmb3Jt
cywgYW5kIGtlZXBzIFNTQyBkaXNhYmxlZCBmb3IgcGlwZWxvY2stY2FwYWJsZSBEUCBjb25uZWN0
b3JzIGluDQo+IHRoZSBDWDAgUExMIGNvZGUuDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXlfZGV2aWNlLmgNCj4gPiBiL2RyaXZl
cnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV9kZXZpY2UuaA0KPiA+IGluZGV4
IDc2OWE2MzRmNWE3ZTQuLjM0YWVlOWE3NzkxMDAgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X2RldmljZS5oDQo+ID4gKysrIGIvZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X2RldmljZS5oDQo+ID4gQEAg
LTE5MywxMCArMTkzLDEwIEBAIHN0cnVjdCBpbnRlbF9kaXNwbGF5X3BsYXRmb3JtcyB7DQo+ID4g
ICNkZWZpbmUgSEFTX09WRVJMQVkoX19kaXNwbGF5KQkJKERJU1BMQVlfSU5GTyhfX2Rpc3BsYXkp
LQ0KPiA+aGFzX292ZXJsYXkpDQo+ID4gICNkZWZpbmUgSEFTX1BFQUtfQldfVEhSRVNIT0xEKF9f
ZGlzcGxheSkNCj4gCShESVNQTEFZX1ZFUihfX2Rpc3BsYXkpID49IDMwKQ0KPiA+ICAjZGVmaW5l
IEhBU19QSVBFRE1DKF9fZGlzcGxheSkJCShESVNQTEFZX1ZFUihfX2Rpc3BsYXkpID49DQo+IDEy
KQ0KPiA+IC0jZGVmaW5lIEhBU19QSVBFTE9DSyhfX2Rpc3BsYXkpCQkoRElTUExBWV9WRVIoX19k
aXNwbGF5KSA+PQ0KPiAzNSkNCj4gPiArI2RlZmluZSBIQVNfUElQRUxPQ0soX19kaXNwbGF5KQkJ
KERJU1BMQVlfVkVSKF9fZGlzcGxheSkgPj0NCj4gMzApDQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1
bV0NCj4gRG9lcyBlbmFibGluZyBIQVNfUElQRUxPQ0soKSBvbiBQVEwgYnJlYWsgaW5pdGlhbCBo
YXJkd2FyZSByZWFkb3V0IHdoZW4NCj4gZmlybXdhcmUgb3IgYW4gZWFybGllciBrZXJuZWwgbGVh
dmVzIGxlZ2FjeSBwb3J0IHN5bmMgYWN0aXZlPw0KPiANCj4gSW4gYmR3X3RyYW5zY29kZXJfbWFz
dGVyX3JlYWRvdXQoKSwgdGhlIEhBU19QSVBFTE9DSygpIGJyYW5jaCBydW5zDQo+IGV4Y2x1c2l2
ZWx5IGJlZm9yZSB0aGUgRElTUExBWV9WRVIgPj0gMTEgcG9ydCBzeW5jIGJyYW5jaDoNCj4gDQoN
ClBvcnQgc3luYyBjYW4ndCBiZSBsZWZ0IG9uIGFjcm9zcyBhIGhhbmRvdmVyLiBPbiByZWJvb3Qg
YW5kIGtleGVjIHRoZSBkcml2ZXIgc2h1dGRvd24gZGlzYWJsZXMgYWxsIENSVENzLCB3aGljaCBj
bGVhcnMgVFJBTlNfRERJX0ZVTkNfQ1RMMiwgYW5kIGZpcm13YXJlDQogZG9lc24ndCBlbmFibGUg
cG9ydCBzeW5jLiBFdmVuIGlmIGl0IHdlcmUgbGVmdCBvbiwgdGhlIHRpbGVkIGRpc3BsYXkgY29t
cHV0ZXMgYSBwaXBlbG9jayBncm91cCB0aGF0IGRvZXNuJ3QgbWF0Y2ggdGhlIHJlYWRvdXQsIHNv
IHRoZSBmaXJzdCBjb21taXQgaXMgYSBmdWxsDQogbW9kZXNldCB0aGF0IHJld3JpdGVzIENUTDIu
DQoNCj4gZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kZGkuYzpiZHdfdHJhbnNj
b2Rlcl9tYXN0ZXJfcmVhZG91dCgpDQo+IHsNCj4gCWlmIChIQVNfUElQRUxPQ0soZGlzcGxheSkp
IHsNCj4gCQl1MzIgY3RsMiA9IGludGVsX2RlX3JlYWQoZGlzcGxheSwNCj4gCQkJCQkgVFJBTlNf
RERJX0ZVTkNfQ1RMMihkaXNwbGF5LA0KPiBjcHVfdHJhbnNjb2RlcikpOw0KPiANCj4gCQlpZiAo
KGN0bDIgJiBHRU5MT0NLX0VOQUJMRSkgPT0gMCB8fA0KPiAJCSAgICAoY3RsMiAmIEdFTkxPQ0tf
TU9ERV9NQVNLKSAhPQ0KPiBHRU5MT0NLX01PREVfTE9DQUxfU0VDT05EQVJZKQ0KPiAJCQlyZXR1
cm4gSU5WQUxJRF9UUkFOU0NPREVSOw0KPiANCj4gCQltYXN0ZXJfc2VsZWN0ID0NCj4gUkVHX0ZJ
RUxEX0dFVChQT1JUX1NZTkNfTU9ERV9NQVNURVJfU0VMRUNUX01BU0ssIGN0bDIpOw0KPiAJfSBl
bHNlIGlmIChESVNQTEFZX1ZFUihkaXNwbGF5KSA+PSAxMSkgew0KPiANCj4gSWYgUFRMIGJvb3Rz
IG9yIGtleGVjcyBmcm9tIGEgcHJpb3Iga2VybmVsIHdpdGggN2IzMDhkOWQ0OTZkDQo+ICgiZHJt
L2k5MTUvZGlzcGxheTogQWxsb3cgcG9ydCBzeW5jIG9uIFBUTCIpIGFuZCBQT1JUX1NZTkNfTU9E
RV9FTkFCTEUNCj4gc2V0IGluIFRSQU5TX0RESV9GVU5DX0NUTDIsIHJlYWRvdXQgcmV0dXJucyBJ
TlZBTElEX1RSQU5TQ09ERVIuDQo+IA0KPiBPbiB0aGUgZmlyc3QgZGlzYWJsZSwgaW50ZWxfY29t
bWl0X21vZGVzZXRfZGlzYWJsZXMoKSBjYW4gdGhlbiB0dXJuIG9mZiB0aGUNCj4gcHJpbWFyeSBw
aXBlIGJlZm9yZSBpdHMgcG9ydC1zeW5jIHNlY29uZGFyeSB3aGlsZQ0KPiBQT1JUX1NZTkNfTU9E
RV9FTkFCTEUgaXMgc3RpbGwgYWN0aXZlLCBhbmQgYSBub24tcGlwZWxvY2sgY29tbWl0IGNhbg0K
PiBmYXN0c2V0IGFuZCBsZWF2ZSBQT1JUX1NZTkNfTU9ERV9FTkFCTEUgc3R1Y2sgc2V0IGluIGhh
cmR3YXJlLg0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IENhbiBzdGFsZSBUQlQgc3RhdGUg
aW4gb2xkX2NydGNfc3RhdGUgY2F1c2UgaW50ZWxfcGlwZWxvY2tfY29tcGF0aWJsZSgpIHRvDQo+
IGJ5cGFzcyB0aGUgQzEwL0MyMCBtaXNtYXRjaCBjaGVjayBvbiBQVEwgYW5kIFdDTD8NCj4gDQo+
IE9uIERJU1BMQVlfVkVSIDMwLCBtdGxfY29tcHV0ZV90Y19waHlfZHBsbHMoKSBwcm92aXNpb25h
bGx5IGNvcGllcw0KPiBJQ0xfUE9SVF9EUExMX0RFRkFVTFQgKHRidF9tb2RlID0gdHJ1ZSkgaW50
byBjcnRjX3N0YXRlLT5kcGxsX2h3X3N0YXRlDQo+IHdoZW5ldmVyIG9sZF9jcnRjX3N0YXRlLT5p
bnRlbF9kcGxsIHdhcyBEUExMX0lEX0lDTF9UQlRQTEwsIGV2ZW4gd2hlbiB0aGUNCj4gVHlwZS1D
IHBvcnQgaXMgaW4gRFAtYWx0IG9yIGxlZ2FjeSBtb2RlLg0KPiANCj4gaW50ZWxfcGlwZWxvY2tf
Y29tcGF0aWJsZSgpIHJ1bnMgaW4gaW50ZWxfbW9kZXNldF9waXBlX2NvbmZpZ19sYXRlKCksIGJl
Zm9yZQ0KPiBpY2xfdXBkYXRlX2FjdGl2ZV9kcGxsKCkgc2VsZWN0cyBJQ0xfUE9SVF9EUExMX01H
X1BIWS4gIFRoZXJlLA0KPiBpbnRlbF9jeDBwbGxfY29tcGFyZV9od19zdGF0ZSgpIHJldHVybnMg
dHJ1ZSBlYXJseSBvbiBhLT50YnRfbW9kZSB8fA0KPiBiLT50YnRfbW9kZSBhbmQgc2tpcHMgdGhl
IGEtPnVzZV9jMTAgIT0gYi0+dXNlX2MxMCBjaGVjay4NCj4gDQo+IFdoZW4gYSB0aWxlZCBEUCBt
b25pdG9yIHNwYW5zIGEgQzEwIGV4dGVybmFsIERQIHBvcnQgYW5kIGEgRFAtYWx0L2xlZ2FjeQ0K
PiBUeXBlLUMgQzIwIHBvcnQgd2hvc2UgQ1JUQyBwcmV2aW91c2x5IGRyb3ZlIGEgVEJULWFsdCBk
aXNwbGF5LCBib3RoDQo+IHRyYW5zY29kZXJzIGVudGVyIG9uZSBwaXBlbG9jayBncm91cCBhbmQg
YXJlIHRoZW4gcHJvZ3JhbW1lZCB3aXRoDQo+IG1pc21hdGNoZWQgQzEwIGFuZCBDMjAgUEhZcyB1
bnRpbCB0aGUgbmV4dCBtb2Rlc2V0Lg0KPiANCj4gQ29tcGFyaW5nIHRoZSBjb21wdXRlZCBQSFkg
UExMIHNsb3QgKElDTF9QT1JUX0RQTExfTUdfUEhZIGZvciBUQw0KPiBlbmNvZGVycywgSUNMX1BP
UlRfRFBMTF9ERUZBVUxUIGZvciBub24tVEMgZW5jb2RlcnMpIGluc3RlYWQgb2YgdGhlDQo+IHBy
b3Zpc2lvbmFsIGNydGNfc3RhdGUtPmRwbGxfaHdfc3RhdGUgd291bGQgYXZvaWQgdGhpcyBieXBh
c3MuDQo+IA0KDQpUaGUgQzEwIFBIWXMgb24gUFRMIChwb3J0IEEpIGFuZCBXQ0wgKHBvcnRzIEEg
YW5kIEIpIGFyZSBlRFAtb25seSwgYW5kIHBpcGVsb2NrIG9ubHkgYWNjZXB0cyBEUk1fTU9ERV9D
T05ORUNUT1JfRGlzcGxheVBvcnQsIHNvIGEgQzEwIHRpbGUgbmV2ZXIgam9pbnMgYQ0KIGdyb3Vw
Lg0KDQoNCj4gPiAgI2RlZmluZSBIQVNfUElYRUxfTk9STUFMSVpFUihfX2Rpc3BsYXkpCShESVNQ
TEFZX1ZFUihfX2Rpc3BsYXkpID49DQo+IDM1KQ0KPiA+ICAjZGVmaW5lIEhBU19QTURFTUFORChf
X2Rpc3BsYXkpCQkoRElTUExBWV9WRVIoX19kaXNwbGF5KSA+PQ0KPiAxNCkNCj4gPiAtI2RlZmlu
ZSBIQVNfUE9SVF9TWU5DKF9fZGlzcGxheSkJKElTX0RJU1BMQVlfVkVSKF9fZGlzcGxheSwgOSwg
MzApKQ0KPiA+ICsjZGVmaW5lIEhBU19QT1JUX1NZTkMoX19kaXNwbGF5KQkoSVNfRElTUExBWV9W
RVIoX19kaXNwbGF5LCA5LCAyMCkpDQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gV2lsbCBy
ZXBsYWNpbmcgSEFTX1BPUlRfU1lOQygpIHdpdGggSEFTX1BJUEVMT0NLKCkgb24gRElTUExBWV9W
RVIgMzANCj4gYnJlYWsgdGlsZSBzeW5jaHJvbml6YXRpb24gd2hlbiBhIGR1YWwtU1NUIERQIG1v
bml0b3Igc3BhbnMgYSBDMTAgcG9ydCBhbmQgYQ0KPiBDMjAgcG9ydD8NCj4gDQo+IE9uIFBUTCAo
UE9SVF9BKSBhbmQgV0NMIChQT1JUX0EgYW5kIFBPUlRfQiksIEMxMCBwb3J0cyBpbml0aWFsaXpl
IGFzDQo+IGV4dGVybmFsIERQIGNvbm5lY3RvcnMgd2hlbiBWQlQgbWFya3MgdGhlbSBleHRlcm5h
bCwgd2hpbGUgVHlwZS1DIHBvcnRzDQo+IHVzZQ0KPiBDMjAgUEhZcy4gIFByZXZpb3VzbHkgY3J0
Y3NfcG9ydF9zeW5jX2NvbXBhdGlibGUoKSBzeW5jZWQgbWl4ZWQgQzEwL0MyMA0KPiB0aWxlcywg
d2hlcmVhcyBpbnRlbF9jeDBwbGxfY29tcGFyZV9od19zdGF0ZSgpIG5vdyByZWplY3RzDQo+IGEt
PnVzZV9jMTAgIT0gYi0+dXNlX2MxMC4NCj4gDQo+IFRob3NlIHRpbGVzIHRoZW4gcnVuIHVuc3lu
Y2hyb25pemVkLCByZWdyZXNzaW5nIHRoZSBwZXItdGlsZSB2ZXJ0aWNhbCBzaGlmdCBhbmQNCj4g
d3JhcHBpbmcgZml4ZWQgYnkgN2IzMDhkOWQ0OTZkICgiZHJtL2k5MTUvZGlzcGxheTogQWxsb3cg
cG9ydCBzeW5jIG9uDQo+IFBUTCIpLg0KPiANCj4gQmVjYXVzZSBtdGxfYzEwX2RwX3RhYmxlcyBh
bmQgeGUzbHBkX2MyMF9kcF9lZHBfdGFibGVzIGRlcml2ZSBpZGVudGljYWwNCj4gbm9uLVNTQyBj
bG9ja3MgZm9yIGFsbCBDMTAtc3VwcG9ydGVkIERQIDEuNCBsaW5rIHJhdGVzLCBjb21wYXJpbmcg
ZWZmZWN0aXZlDQo+IG5vbi1TU0MgY2xvY2sgY29tcGF0aWJpbGl0eSBpbnN0ZWFkIG9mIHJhdyB1
c2VfYzEwIGVxdWFsaXR5IHdvdWxkIGtlZXANCj4gbWl4ZWQgQzEwL0MyMCB0aWxlcyBzeW5jaHJv
bml6ZWQuDQoNClRoZXJlJ3Mgbm8gRFAgdGlsZSBvbiBhIEMxMCBwb3J0IHRvIHJlZ3Jlc3MsIGJl
Y2F1c2UgdGhvc2UgcG9ydHMgYXJlIGVEUC1vbmx5LiBCc3BlYyA3MzUyMSBhbHNvIHJlcXVpcmVz
IGlkZW50aWNhbCBQTExzIGFuZCBQTEwgZGl2aWRlciBwcm9ncmFtbWluZyBmb3INCiBwaXBlbG9j
aywgc28gZXF1YWwgY2xvY2tzIGZyb20gZGlmZmVyZW50IEMxMCBhbmQgQzIwIHRhYmxlcyBhcmVu
J3QgZW5vdWdoLg0KDQpSZWdhcmRzLA0KU3VyYWogS2FuZHBhbA0KDQo+IA0KPiAtLQ0KPiBTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDkw
OTA2NDUuMzMxNjIzNi0NCj4gMS1zdXJhai5rYW5kcGFsQGludGVsLmNvbT9wYXJ0PTE3DQo=
