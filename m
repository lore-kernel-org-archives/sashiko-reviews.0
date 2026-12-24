Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798090247;
	b=2GMqVdJOqiq6vKCJ5L42qVVdAQdbdwb9ecLEGrcf85V6ms2pyu8ugWYlSAUjuzSmvrBX
	 1DO6tweThcunNHDVMyNfQfNDK7x4GEVFA5nNPbOmxvn+uDe67yVocxJ0i9c09WZIHctgp
	 xIjwS/M+JaB+6iUkefrpq5deJiAs4sOrH2fkVreXj1cd6ZOWGN2rYSj94n53qetxeLqgd
	 3vLE3asFEnh/UYtZIG29u4HAKlxKtWIF0egxtFxOBdzD0rn2xKXdchtSfu15ac+qwwSOM
	 FLU5OuP7VI24LGwG4eUtgMOFOaRgXRvvbAnWG/y8u6LH5gFDxC7j//ihjdGFlIOWUog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090247;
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
	bh=4/kPuL/DaXqRndQNJ+xrQnq1sBjuSW3zw9nTOSHOLNg=;
	b=D/pvjWmylFZAEPgAA2Gz/bglvz8nd1poqJXEOjcEPE27nqsq09W0B8S8kXzGHEQZmE9+
	 +2SiUz5sUshTRzai+dprkupagu1QM3i3pzPzuSz9oijqF8wvTk2yJqCM+xFCM5r+CtWYB
	 xQZtAh2L18fP2+bPbjXJInhfRnVZCs7kvpOqyVMlFlQRBXWDCq8a+otFIY1vvXNzT+FW0
	 5tWCq1BRy+auBvbFjB7xdd/RozMKbanKpgTb0hkp3d0GeICN/slOFJ6BqUKrotF783OZA
	 yVCvwgko0Bt9ajpnYFio2dHYPfRM7322E3Lb+jRybwtN3oGYLxP5pEC4CMQlTkiN86Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iOqBXc+u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E90606A333
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 05:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E90606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iOqBXc+u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798090247; x=1829626247;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=4/kPuL/DaXqRndQNJ+xrQnq1sBjuSW3zw9nTOSHOLNg=;
  b=iOqBXc+uMC4sg08u53/7Gve+D3O32voWVQtwiE0PY4nks0hqlyTvoun7
   xG2uKGrMLOYdgBvgJq5HBGSSbq3e2/3GSpfXdHvWkm27xNNXdgVhbZZ13
   p3yjKG5JRrG1kgq4ek3sTEuSz+sjimxWR25he5AvnS2Bk9Q3WlwLw2TQs
   6wqRJ3o+9FnVfhJlaeranED8aS1iMelPoMOoJ5wO/peGerLhP3pu6OQSr
   CDigCmi59hL/3+D6Dv/Q0VFCtG+WjCGyETij/a3nF8DGqdCjaUpAEIGXS
   20oJXLfrC7YKTSz0Ro0DH9BtDtCmhuhHjfwSPh/fxvCX6F7Qlwahl8Kue
   g==;
X-CSE-ConnectionGUID: ZmsB3g5cRtWV350MXqxrkg==
X-CSE-MsgGUID: gat7GqTUSj+PhnTWWefbow==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7092340"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7092340"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 21:30:46 -0800
X-CSE-ConnectionGUID: wrMVsFqTQg2WAD5aIKQb8Q==
X-CSE-MsgGUID: TXAzvfhrTX6DrWLX5BpRUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="17230469"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 21:30:46 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 21:30:45 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 21:30:45 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.35) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 21:30:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dg2GSf0BZgJm1EG3yNNO0itnPGSePrYsaPw7A3BGpYsjyhJ1U4FnfAPB89S6ejfUURVc3lhAy/cPZbjFaM2BkqcDIxR9Lq7Apo83+Q7U8HqmQlj3188dSVlzV4S4nQI5XyGSyrkN2MQlfHHrXL89XfWYkEko0+aEp4s7kr7tdWK502HFada/mySfQagj8SpCi1//AcDPM3f2HMvvPklNcx8ZbMM+65lAk6DE1he1oREHge56GR91PJnK40+3n+rd2XC0BnhmPcwnNWrK99pyLgXuA/0ZONkpbvLIY/vNj/nQESMbgGtJXrFM2Cgc46/SJHI+kZCyYrBQBPqyBV+KbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4/kPuL/DaXqRndQNJ+xrQnq1sBjuSW3zw9nTOSHOLNg=;
 b=ERk13d79oQeLbm+JRqGue4yEiKmr556iVctYY3zo5nn5UYnAoe8pN5INoGJqYS5GiojO2ZAnkoAm9Fw28Q7Sl5P8UNzb9gp1GiAZGKN/Nj8SP3ittsycNZoujOHIukJVO1brPgLpVoaXqIAix9YKhdfxuI2pIs4RGEn28Xvm26fSzIGPqELWZFd8Xi1iR+9+TsFb9GPDT8vfRYM4odNKmdE6j1Ko1D/RzCuMdcFfn7FaPSXImIeeJxNuyEFM7PidAYrtuolA45/f/gLalFpnup0AZs3DQUQfER7FJF0OiQ3k+c4T7LwC4s7555x3TSY29sD8YHtYAQKzG70cgpSgrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by IA4PR11MB9229.namprd11.prod.outlook.com
 (2603:10b6:208:563::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 05:30:42 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 05:30:42 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v2] drm/i915/dp: Retry reading the EDID of a connected
 sink
Thread-Topic: [PATCH v2] drm/i915/dp: Retry reading the EDID of a connected
 sink
Thread-Index: AQHdk2IntU0yFoam5E+UwlIX0b54ardroI4AgAAHTbA=
Date: Thu, 24 Dec 2026 05:30:42 +0000
Message-ID: <DS4PPFE901A304FCA2A6BDD3D7B571C9501E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
 <20261224044913.3058476-1-suraj.kandpal@intel.com>
 <sashiko-outbox-286887@kernel.org>
In-Reply-To: <sashiko-outbox-286887@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|IA4PR11MB9229:EE_
x-ms-office365-filtering-correlation-id: 98263fd3-e0aa-4be3-0890-08df617f0d97
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|261223233116899003|4143699003|11063799006|56012099006|6133799003|261022105027099003|22082099003|18002099003|261026140227099003|261009223027099003|261102123227099003|261021121427099003|261022075727099003|261028144727099003|38070700021|261026121527099003|10067099003;
x-microsoft-antispam-message-info: 4UQCSOgoa06uRxdc5hApZf8MURX8bpj04WzfAMXxhUEUXayFJEFdJzXOl6kks7wIFFENQc2lIJ96UHu5ztu78QJsAkJu/uJM0/mAy++0omoJfwsL5WRFTcmQNMQf9gliu8GVUmvM7Zf9cY+RFXKAtnWGVfD/zqyaPsEmjGhsze7P8NGGM+yTKi95vmsWrnIc1KD9hAa2mD80KgjCpZA6cKitJ70w4ILVAjOG8Py1Hb3SaqAi3Qp4LSlCjdxsYd/Bd5more56R8WUGU0Xv1GJ+L0DVE5sJEGbRHCEkmaOCiPYiT29UPbg1D8T+CjQrR5FtjarNhVieTUYv2/S/VBdMW6wn9syM0TbdtT7jJ9ZwklaoiFYlD5UGL3Ih/MCQMth3LhMQLPsAaUJ76ajeFQ2adR7DylNs32OhrwUgREOCVqTMqiOXKQ30QuYBRc4N27Q0V2S9lw0mYBbmig3XrepFARY8ycWJbcSCpvPAGsj4y7AoR+ZBiXXQvAiY57sduntRfJHDRqFcGtoyzifhQ+2DYdgXdi2m/Ib/ngMSo4fTWbNAqBq99c253Tjal8bQ7Z3ApaQoyIfJWpb6SPRVE8MeekIUQh+4F1PWMy1VCTJ7LkGPXc1IGpOApNZm8XOpEvBSddZ5Juy8hL44DOsryxcCj03+2o8CRtGGc+AtF+p0AU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261223233116899003)(4143699003)(11063799006)(56012099006)(6133799003)(261022105027099003)(22082099003)(18002099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261028144727099003)(38070700021)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Q2Q5ZGpMTDM1OWkyVG1GdW94UlhjMGducDFBNDJQWGwxSG5qOVVZdmJHUk1P?=
 =?utf-8?B?dC9NL0ZhekZPNThVSjAwUWtmZWFrUWNwSzd2TE5aUEdkbnF6dnBsTUIyeDEv?=
 =?utf-8?B?cHZSZ1NiN3p1NHJkVDU2bUtWaDFkU3FQTFovY0diUjdMLzJxR2FUdDNRU1ZJ?=
 =?utf-8?B?ekEzRHp5ajZHRnJoOUFabS9sQ3Y5cy83NFdBQmlLTXFhQS8xV3ZyYy9pQ0hy?=
 =?utf-8?B?TVU3REdQUCtJTTQ3Rkt2eHdMS0Z3cnVYMTdIODM3d0dIOFd6Z1F5bkNMSlRT?=
 =?utf-8?B?aXA0b09YbkFPUHM4c01pNkZqd2Y2UFgydzQ4TUhsalozNkg0RUNnK2FJb0Jj?=
 =?utf-8?B?NHdkNVhMUjVDVWxtNTdSbmpCNWl3TmprL3RDSlhsSWZsR1E0d3VORXFVeHFY?=
 =?utf-8?B?OVc1eGs1Z3RGVFh3WGJjMm8yT2dveTE0NmpQOTdjZUpVOFJabE5xa1V1YUZ0?=
 =?utf-8?B?elB6K3FvTHluTk00aEczRGRDTlJGWkx3ZCtGQ3Q0SUJJMW5aZkUwWFlDMnFj?=
 =?utf-8?B?SFNxckpkTVJoL3JTK0pKNUgvK0poTkswcXQzOU1xRjB3SkJhNEVZbWdHdW54?=
 =?utf-8?B?L1FHZndXUHRPdVdPNUZvNVYyTUJGbjFHK3laR2lWOFpyN2lEM1pUMEp1b3lG?=
 =?utf-8?B?MEx6c0NIQTRmUXgrcGVjU0ZTNHZyWGVSU3grV3pVRVlzR3BNRE9Ha2VCKzEr?=
 =?utf-8?B?RlBRR0pHK1VwKzJuSnB6WW5QRzR6T0pFbnhnNE9nVVN5WkZFT2ExWFpOYWta?=
 =?utf-8?B?UTlQWmZlUjEzY1NMam1QTkpqVWwwZlpwMjJFbHYvY3RhbWRUTHhac0xIdWNh?=
 =?utf-8?B?WmRuY1JkY055eUxleHVNNXczcjdqV1lLSG5oaUxsdUxndnhRaVBMNHNSdXVo?=
 =?utf-8?B?cERxTHQ4TjR6OW1Mb2sraWZlSFdiWW9KTHlHeFlPMlE1UFNiMHlGZURyemY0?=
 =?utf-8?B?dUhQYTZrU2E0dGFlYkgrZlNLNVRxVEw4cklTSGloOGNhU0Uxb1F4TlJsSnhD?=
 =?utf-8?B?c2FuWno0WUFhckR0U3doa3Y2eW9rRXNONVBVdUxkVjVQWEY4UXZtMFY3Q0ly?=
 =?utf-8?B?Snd2ZkI0U1dkU01KeGJQVVNBUkluQzFybVJtT2Vad0E5QmozdVFyMzJsdVhL?=
 =?utf-8?B?UVBNYWpqQndpYVVBTDd6cTJHRWVBaW4wa3hkWktDR3JOajJVdGVGMVhwWGlQ?=
 =?utf-8?B?Sk02ZnJ4Vlc1cHRMVjBTS08vSU40aGkvSjZXaGtRTWlKckY4QUw4d1ZKTzdW?=
 =?utf-8?B?Q0daa2Y4S21rSjRSWjBaRmJmQUp4Wkt3TEJTazVpcnpwMm4yOWEveUU3Z0Rw?=
 =?utf-8?B?ZE5pNTBMdm81Uldwd1V5ekpQalA2bDJrbVlzcDE0a0hBeVZvK2ZyRW50UGRI?=
 =?utf-8?B?ZmNvRUFac1Bsb1RUbWRKWEFlU0ttU3cyOTk5UEIrTEN3TEoxMHRuRjZFVSsz?=
 =?utf-8?B?KzdtWSs2dy9xOFduejY0RzNhdVhTd0ZnWS9tS0pRUi9pOFovbmtYSXpIOHd1?=
 =?utf-8?B?eDlhTWN4WHVXWDR6ckcrVUREOFZuRUdxMDRHNUZTNjlaRUU3cjhTV0VDWk1C?=
 =?utf-8?B?ZGVIUkFjWEU1NmMrNnRCSFJ1b3lPOGtoK201c3ZoMGMzWVJSRGxZRm5OYk5W?=
 =?utf-8?B?aEYvZ2xnWElWQzlXN3h5cEdja3NEbXJrRkUwYWpzdUZPcURyRTNHTmorVlhH?=
 =?utf-8?B?dWZIem1yL0tBSG5jeTIxUEVwSGNrYlB2Zy9FMm5zZEwvQ1FhdDVKYUFpMDFV?=
 =?utf-8?B?S0g4OGkrTXpJM2N6aHVtam5xNXNMcGFuVnFuMGFaWWhCWVFKQ3Y5WXBWT2JF?=
 =?utf-8?B?TXhSVFAxNm5IUjlDaDhlRG5FZnNldEFDcENMczJxRjFoOWtyNExmaGhhWklG?=
 =?utf-8?B?TjdldGhEenRyN0FZNi9nL24yaWp1d1RtMmM5SFNMNlpWN0FVS3JCbUErZGR4?=
 =?utf-8?B?YS93eXMwVmkrSXJjMjRFQ0tTT05waDZMdFZUdzE3NlFyQk1lQWJKeU5jWUxS?=
 =?utf-8?B?VDVFUkFyQ05aajR4cHdyMXhkSll0THRKUzVFOUIwTCtWWTlCS2tUQW9JaHJH?=
 =?utf-8?B?UE9YVWhHL21CWk5CMkxaTDFDNlVjM2pOS2dHdlJoa3FXL04veTZkZVNlQ1pG?=
 =?utf-8?B?RDEvMm5pL1dvZ0ppakg1VnZjaUgrakV1LzdqT0lhZXVrQitueHVHOThZbG1O?=
 =?utf-8?B?WWMyQnRyWmJVM29vODFCUyt6eUFGSm1tM0ZjNXlFTHVpaG50S1kzdEdkbnN0?=
 =?utf-8?B?VFJZM2RQQXJ3R1dlUDA2VGFSUUloVGU4TkZOYU9IZnNKaWFHZCs4YTNCZ3JI?=
 =?utf-8?B?Uzh1VUpwUFVEQWgzMHUrUldzUDBkWVNBRFpiWjVzdkc1UnNxc3RUZz09?=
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
X-Exchange-RoutingPolicyChecked: gHIheQN3EY1b63xVRdFpM4fVnKSncR71E/LxwOqC1B2Xhp8Pq8VDWygkFPmXgh2CttmI0rhv8y+y0E6PiARH1ie7EwU2Z71BG9tWAbPoDw3/hj5aycr6ysggwkvoWzC275AHTgpuG4DwZo7Ao5VcunC2NnCtkgawgsVtlSut1/O+MalpjRueCQvu8ufU3+7JYrDEqKvcNVK+1ekmvo/mz8/8BOJGNUrMHvTozS8KrJJviLgxj9fcE+ldTG0uoOtL2N0DxclGOkjVaYgpaZ305MfIcZV9CgUjzz+6VCCYDRb2/UYmZtRlPkt/cCd7WZTAZjiFlG4U0ouGtBiDQxHuyA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 98263fd3-e0aa-4be3-0890-08df617f0d97
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 05:30:42.6599
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5AsHVHbzm3pzgqNtgmpjKT3Ro+tuEEvCsS/hJp4fPEqzHi8wfjMS9+M0Hr9ApgV397zGG/BbhwKQOkWuXYbxSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9229
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMjQgRGVjZW1iZXIgMjAy
NiAxMDozMA0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjJdIGRybS9pOTE1L2RwOiBSZXRyeSBy
ZWFkaW5nIHRoZSBFRElEIG9mIGEgY29ubmVjdGVkDQo+IHNpbmsNCj4gDQo+IFRoYW5rIHlvdSBm
b3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDMgcG90ZW50aWFs
IGlzc3VlcyB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTWVkaXVtXSBkcm0vaTkxNS9kcDogaW50ZWxf
ZHBfZ2V0X2VkaWQoKSByZXRyaWVzIGNvcnJ1cHQgRURJRHMgb24NCj4gICByb3V0aW5lIEkyQyBE
RUZFUnMNCj4gLSBbTWVkaXVtXSBkcm0vaTkxNS9kcDogaW50ZWxfZHBfZ2V0X2VkaWQoKSBzbGVl
cHMgMzAwKyBtcyB1bmRlciBnbG9iYWwNCj4gICBLTVMgbG9ja3MNCj4gLSBbTWVkaXVtXSBkcm0v
aTkxNS9kcDogaW50ZWxfZHBfZ2V0X2VkaWQoKSBhY2Nlc3NlcyBhdXggSTJDIGNvdW50ZXJzDQo+
ICAgd2l0aG91dCBod19tdXRleA0KPiAtLQ0KPiANCj4gY29tbWl0IDFiYTJmN2RkNTZhOWEwZWZi
MGUxMjMzMWM5NGE2NmQ3OWY5YmJlYzcNCj4gQXV0aG9yOiBTdXJhaiBLYW5kcGFsIDxzdXJhai5r
YW5kcGFsQGludGVsLmNvbT4NCj4gDQo+IGRybS9pOTE1L2RwOiBSZXRyeSByZWFkaW5nIHRoZSBF
RElEIG9mIGEgY29ubmVjdGVkIHNpbmsNCj4gDQo+IFRoaXMgcGF0Y2ggcmV0cmllcyBFRElEIHJl
YWRzIGluIGludGVsX2RwX2dldF9lZGlkKCkgdXAgdG8gZm91ciB0aW1lcywNCj4gMTAwIG1zIGFw
YXJ0LCB3aGVuIERQQ0QgZGV0ZWN0aW9uIGluZGljYXRlcyBhIGNvbm5lY3RlZCBzaW5rIGFuZCB0
aGUgZmFpbGVkDQo+IHJlYWQgcmVjb3JkZWQgSTJDIE5BQ0tzIG9yIERFRkVScy4NCj4gDQo+ID4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+
IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4gaW5kZXggYmM3
ZDg2ZDgzY2M5MS4uMmY3NjNlMDhhMWY2NCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkx
NS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gQEAgLTYzODMsNyAr
NjM4OSwyOCBAQCBpbnRlbF9kcF9nZXRfZWRpZChzdHJ1Y3QgaW50ZWxfZHAgKmludGVsX2RwKQ0K
PiA+ICAJCXJldHVybiBkcm1fZWRpZF9kdXAoZml4ZWRfZWRpZCk7DQo+ID4gIAl9DQo+ID4NCj4g
PiAtCXJldHVybiBkcm1fZWRpZF9yZWFkX2RkYygmY29ubmVjdG9yLT5iYXNlLCAmaW50ZWxfZHAt
PmF1eC5kZGMpOw0KPiA+ICsJd2hpbGUgKHRydWUpIHsNCj4gPiArCQkvKiBDb3VudCB0aGUgTkFD
S3MgYW5kIERFRkVScyBvZiB0aGUgbGFzdCByZWFkIG9ubHkgKi8NCj4gPiArCQlpZiAocmV0cnkp
IHsNCj4gPiArCQkJaW50ZWxfZHAtPmF1eC5pMmNfbmFja19jb3VudCA9IDA7DQo+ID4gKwkJCWlu
dGVsX2RwLT5hdXguaTJjX2RlZmVyX2NvdW50ID0gMDsNCj4gPiArCQl9DQo+IA0KPiBbU2V2ZXJp
dHk6IE1lZGl1bV0NCj4gQ2FuIHRoZXNlIGFjY2Vzc2VzIHRvIGludGVsX2RwLT5hdXguaTJjX25h
Y2tfY291bnQgYW5kIGkyY19kZWZlcl9jb3VudCByYWNlDQo+IHdpdGggY29uY3VycmVudCBJMkMg
dHJhbnNmZXJzIG9uIGF1eC0+ZGRjPw0KPiANCj4gZHJtX2RwX2F1eF9yZWdpc3RlcigpIGV4cG9z
ZXMgYXV4LT5kZGMgYXMgYSAvZGV2L2kyYy0qIGFkYXB0ZXIsIGFuZA0KPiBkcm1fZHBfaTJjX3hm
ZXIoKSBzZXJpYWxpemVzIHRyYW5zZmVycyB3aXRoIGF1eC0+aHdfbXV0ZXggcmF0aGVyIHRoYW4N
Cj4gbW9kZV9jb25maWcuY29ubmVjdGlvbl9tdXRleC4gIGludGVsX2RwX2dldF9lZGlkKCkgcmVz
ZXRzIGFuZCByZWFkcyB0aGVzZQ0KPiBwbGFpbiB1bnNpZ25lZCBjb3VudGVycyB3aXRob3V0IGhv
bGRpbmcgYXV4LT5od19tdXRleDoNCj4gDQo+IENQVTAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBDUFUxDQo+IGludGVsX2RwX2dldF9lZGlkKCkNCj4gICBhdXguaTJjX25hY2tfY291bnQg
PSAwDQo+ICAgZHJtX2VkaWRfcmVhZF9kZGMoKQ0KPiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgaTJjX3RyYW5zZmVyKCkgICgvZGV2L2kyYy0qKQ0KPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBsb2NrKCZhdXgtPmh3X211dGV4KQ0KPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBkcm1fZHBfaTJjX2RvX21zZygpDQo+ICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgYXV4LT5pMmNfbmFja19jb3VudCsrICA8LS0gZGF0
YSByYWNlDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHVubG9jaygmYXV4
LT5od19tdXRleCkNCj4gICBpZiAoLi4uICYmICFhdXguaTJjX25hY2tfY291bnQpICA8LS0gc2Vl
cyBDUFUxJ3MgTkFDSywgc2xlZXBzIDEwMCBtcw0KPiANCj4gQmVzaWRlcyB0aGUgZGF0YSByYWNl
IG9uIHRoZSBjb3VudGVycywgYW4gdW5yZWxhdGVkIC9kZXYvaTJjLSogTkFDSyBvciBERUZFUg0K
PiAoZm9yIGV4YW1wbGUgZnJvbSBkZGN1dGlsKSBjYW4gbWFrZSBpbnRlbF9kcF9nZXRfZWRpZCgp
IG1pc2F0dHJpYnV0ZSB0aGUgZmFpbHVyZQ0KPiBhbmQgc2xlZXAgdXAgdG8gMzAwIG1zIHVuZGVy
IGdsb2JhbCBLTVMgbG9ja3MuDQoNClRoZSBjb3VudGVycyB3ZXJlIGFscmVhZHkgcmVzZXQgYW5k
IHJlYWQgd2l0aG91dCBhdXgtPmh3X211dGV4IGJ5IGludGVsX2RwX2RldGVjdCgpIGFuZCB0aGUg
RFAgY29tcGxpYW5jZSBjb2RlLg0KQSBOQUNLIG9yIERFRkVSIGZyb20gYSBjb25jdXJyZW50IC9k
ZXYvaTJjLSogdXNlciBvbmx5IG1hdHRlcnMgaGVyZSBpZiBvdXIgb3duIEVESUQgcmVhZCBmYWls
ZWQgdG9vOiB0aGVuIGl0IGNhbiBhZGQgYSByZXRyeSB0aGUgc2luayBkaWRuJ3QgbmVlZCwgYXQg
bW9zdCAzMDAgbXMuDQpBdHRyaWJ1dGluZyBOQUNLcyB0byBvdXIgb3duIHRyYW5zZmVycyB3b3Vs
ZCBuZWVkIHRoZSBBVVggdHJhbnNmZXIgY29kZSB0byB0cmFjayB0aGVtIHBlciB0cmFuc2Zlciwg
d2hpY2ggSSBkb24ndCB0aGluayBpcyB3b3J0aCBpdCBmb3IgdGhpcy4NCg0KPiANCj4gPiArDQo+
ID4gKwkJZHJtX2VkaWQgPSBkcm1fZWRpZF9yZWFkX2RkYygmY29ubmVjdG9yLT5iYXNlLCAmaW50
ZWxfZHAtDQo+ID5hdXguZGRjKTsNCj4gPiArDQo+ID4gKwkJLyoNCj4gPiArCQkgKiBPbmx5IGEg
c2luayB0aGF0IE5BQ0tlZCBvciBkZWZlcnJlZCB0aGUgcmVhZCBtYXkgYW5zd2VyDQo+IGxhdGVy
Lg0KPiA+ICsJCSAqIEEgY29ycnVwdCBFRElELCBhIGRpc2Nvbm5lY3Qgb3IgYSBmb3JjZWQgb2Zm
IGNvbm5lY3RvciB3b24ndA0KPiBnZXQNCj4gPiArCQkgKiBhbnkgYmV0dGVyLg0KPiA+ICsJCSAq
Lw0KPiA+ICsJCWlmIChkcm1fZWRpZCB8fCAhLS10cmllcyB8fA0KPiA+ICsJCSAgICAoIWludGVs
X2RwLT5hdXguaTJjX25hY2tfY291bnQgJiYgIWludGVsX2RwLQ0KPiA+YXV4LmkyY19kZWZlcl9j
b3VudCkpDQo+ID4gKwkJCXJldHVybiBkcm1fZWRpZDsNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVt
XQ0KPiBXaWxsIGNoZWNraW5nIGF1eC5pMmNfZGVmZXJfY291bnQgc3RpbGwgcmV0cnkgY29ycnVw
dCBFRElEcyBhbmQgbWlkLXJlYWQNCj4gZGlzY29ubmVjdHM/DQo+IA0KPiBJbiBkcm1fZHBfaTJj
X2RvX21zZygpLCBhdXgtPmkyY19kZWZlcl9jb3VudCBpcyBpbmNyZW1lbnRlZCBvbiBldmVyeQ0K
PiBEUF9BVVhfSTJDX1JFUExZX0RFRkVSIGFuZCBuZXZlciBjbGVhcmVkIHdoZW4gdGhlIHRyYW5z
ZmVyIGNvbXBsZXRlcyB3aXRoDQo+IERQX0FVWF9JMkNfUkVQTFlfQUNLLiAgQmVjYXVzZSBEUCBB
VVggaXMgbXVjaCBmYXN0ZXIgdGhhbiBEREMgSTJDLA0KPiBEUF9BVVhfSTJDX1JFUExZX0RFRkVS
IGlzIHJvdXRpbmUgZmxvdyBjb250cm9sIGR1cmluZyBhIDEyOC1ieXRlIEVESUQgcmVhZC4NCj4g
DQo+IFdoZW4gYSBjb25uZWN0ZWQgc2luayByZXR1cm5zIGEgY29ycnVwdCBvciBhbGwtemVybyBF
RElELA0KPiBfZHJtX2RvX2dldF9lZGlkKCkgc2V0cyBjb25uZWN0b3ItPmVkaWRfY29ycnVwdCwg
bG9ncyB0aGUgYmFkIEVESUQsIGFuZA0KPiByZXR1cm5zIE5VTEwgd2hpbGUgaTJjX2RlZmVyX2Nv
dW50IGlzIHN0aWxsIG5vbi16ZXJvLiAgaW50ZWxfZHBfZ2V0X2VkaWQoKSB0aGVuDQo+IHJlcGVh
dHMgZHJtX2VkaWRfcmVhZF9kZGMoKSBmb3VyIHRpbWVzLCBhbXBsaWZ5aW5nIHJlYWRzIHVwIHRv
IDE2IGZ1bGwgYmxvY2sNCj4gdHJhbnNmZXJzLCBhZGRpbmcgMzAwIG1zIG9mIHNsZWVwLCBhbmQg
cXVhZHJ1cGxpbmcgYmFkX2VkaWRfY291bnRlciBhbmQNCj4gbnVsbF9lZGlkX2NvdW50ZXIuDQo+
IA0KPiBTaW1pbGFybHksIGlmIHRoZSBjYWJsZSBkaXNjb25uZWN0cyBtaWQtcmVhZCBhZnRlciBh
biBlYXJsaWVyIGNodW5rIHNhdyBhIERFRkVSIG9yDQo+IE5BQ0ssIGludGVsX2RwX2F1eF94ZmVy
KCkgYWJvcnRzIHdpdGggLUVOWElPIGJ1dCB0aGUgc3RhbGUgY291bnRzIHN0aWxsIHRyaWdnZXIg
YW4NCj4gZXh0cmEgMTAwIG1zIHNsZWVwIGFuZCByZXRyeS4gIENoZWNraW5nDQo+IGNvbm5lY3Rv
ci0+YmFzZS5lZGlkX2NvcnJ1cHQgYW5kIHdoZXRoZXIgdGhlIHBvcnQgaXMgc3RpbGwgY29ubmVj
dGVkLCBvcg0KPiBkaXN0aW5ndWlzaGluZyBmYWlsZWQgSTJDIHRyYW5zZmVycyBmcm9tIGNvbXBs
ZXRlZCBvbmVzLCB3b3VsZCBhdm9pZCB0aGVzZQ0KPiByZXRyaWVzLg0KDQpSaWdodCwgREVGRVJz
IGFyZSBmbG93IGNvbnRyb2wgYW5kIGFyZSBjb3VudGVkIG9uIHJlYWRzIHRoYXQgc3VjY2VlZC4g
djMgb25seSByZXRyaWVzIHdoZW4gdGhlIGZhaWxlZCByZWFkIA0KZ290IE5BQ0tzLCBhbmQgc3Rv
cHMgaWYgdGhlIHBvcnQgaXMgbm8gbG9uZ2VyIGNvbm5lY3RlZC4gU28gYSBjb3JydXB0IG9yIGFs
bC16ZXJvIEVESUQgZnJvbSBhIHNpbmsgdGhhdCBkZWZlcnMsDQphbmQgYSBkaXNjb25uZWN0IGlu
IHRoZSBtaWRkbGUgb2YgYSByZWFkLCBhcmUgYmFjayB0byBhIHNpbmdsZSByZWFkLiANCg0KPiAN
Cj4gPiArDQo+ID4gKwkJZHJtX2RiZ19rbXMoZGlzcGxheS0+ZHJtLCAiW0NPTk5FQ1RPUjolZDol
c10gRURJRCByZWFkDQo+IGZhaWxlZCwgcmV0cnlpbmdcbiIsDQo+ID4gKwkJCSAgICBjb25uZWN0
b3ItPmJhc2UuYmFzZS5pZCwgY29ubmVjdG9yLT5iYXNlLm5hbWUpOw0KPiA+ICsJCW1zbGVlcChJ
TlRFTF9EUF9FRElEX1JFQURfUkVUUllfTVMpOw0KPiA+ICsJfQ0KPiANCj4gW1NldmVyaXR5OiBN
ZWRpdW1dDQo+IElzIGl0IHNhZmUgdG8gc2xlZXAgdXAgdG8gMzAwIG1zIHN5bmNocm9ub3VzbHkg
aGVyZSB3aGlsZSBnbG9iYWwgS01TIGxvY2tzIGFyZQ0KPiBoZWxkPw0KPiANCj4gaW50ZWxfZHBf
ZGV0ZWN0KCkgaG9sZHMgbW9kZV9jb25maWcuY29ubmVjdGlvbl9tdXRleCwgYW5kIGNhbGxlcnMg
c3VjaCBhcw0KPiBpOTE1X2hvdHBsdWdfd29ya19mdW5jKCkgYW5kIGRybV9tb2RlX2dldGNvbm5l
Y3RvcigpIGFsc28gaG9sZA0KPiBtb2RlX2NvbmZpZy5tdXRleC4gIFNsZWVwaW5nIGFjcm9zcyBy
ZXRyaWVzIHN0YWxscyBjb25jdXJyZW50IGF0b21pYyBjb21taXRzDQo+IHRvdWNoaW5nIGNvbm5l
Y3RvciBzdGF0ZSBvbiB1bnJlbGF0ZWQgaGVhbHRoeSBkaXNwbGF5cyB2aWENCj4gZHJtX2F0b21p
Y19nZXRfY29ubmVjdG9yX3N0YXRlKCksIGFuZCBibG9ja3MgaG90cGx1ZyBoYW5kbGluZyBhbmQg
cHJvYmluZw0KPiBmb3IgYWxsIG90aGVyIGNvbm5lY3RvcnMuDQo+IA0KPiBGb3IgYSBzaW5rIHRo
YXQgcGVyc2lzdGVudGx5IHJlcGxpZXMgRFBfQVVYX0kyQ19SRVBMWV9ERUZFUiwgZWFjaA0KPiBk
cm1fZWRpZF9yZWFkX2RkYygpIGF0dGVtcHQgaXRzZWxmIHRha2VzIHJvdWdobHkgNzctMTIwIG1z
LCBwdXNoaW5nIGEgc2luZ2xlDQo+IGludGVsX2RwX2RldGVjdCgpIGNhbGwgdG8gfjYxMC03ODAg
bXMuICBPbiBUeXBlLUMgcG9ydHMsDQo+IGludGVsX2RkaV9ob3RwbHVnKCkgY2FuIGFsc28gc2No
ZWR1bGUgdXAgdG8gZml2ZSBJTlRFTF9IT1RQTFVHX1JFVFJZIHJ1bnMsDQo+IG11bHRpcGx5aW5n
IHRoZSBzdGFsbC4NCj4gDQo+IENvdWxkIHRoaXMgcmV0cnkgYXN5bmNocm9ub3VzbHkgbGlrZSBJ
TlRFTF9IT1RQTFVHX1JFVFJZIGluDQo+IGludGVsX2RkaV9ob3RwbHVnKCksIHJlbGVhc2luZyB0
aGUgS01TIGxvY2tzIGJldHdlZW4gYXR0ZW1wdHM/DQo+IA0KDQpUaGUgc2xlZXAgaXMgYm91bmRl
ZCBhdCAzIHggMTAwIG1zIHBlciBkZXRlY3QgYW5kIG9ubHkgZm9sbG93cyBhIE5BQ0ssDQpzbyBp
biB2MyBhIHNpbmsgdGhhdCBrZWVwcyBkZWZlcnJpbmcgbm8gbG9uZ2VyIHJldHJpZXMgYW5kIHRo
ZSA2MDAtNzgwIG1zIGNhc2UgZ29lcyBhd2F5Lw0KVGhlIFR5cGUtQyByZXRyaWVzIGFyZSBzZXBh
cmF0ZSBob3RwbHVnIHdvcmsgcnVucywgMSBzIGFwYXJ0LCBhbmQgdGhlIGxvY2tzIGFyZSBkcm9w
cGVkIGJldHdlZW4gdGhlbS4gUmV0cnlpbmcNCmFzeW5jaHJvbm91c2x5IHRocm91Z2ggSU5URUxf
SE9UUExVR19SRVRSWSB3b3VsZCByZXBvcnQgdGhlIGNvbm5lY3RvciBhcyBjb25uZWN0ZWQgd2l0
aG91dCBhbiBFRElEIGluIHRoZSBtZWFudGltZSwNCnNvIGZiZGV2IGFuZCB1c2Vyc3BhY2Ugd291
bGQgZ2V0IG9ubHkgdGhlIGZhbGxiYWNrIG1vZGVzIGFuZCBtb2Rlc2V0IHRvIDY0MHg0ODAsDQp0
aGVuIG1vZGVzZXQgYWdhaW4gb25jZSB0aGUgRURJRCBzaG93cyB1cCwgd2hpY2ggaXMgdGhlIHBy
b2JsZW0gdGhpcyBjb21taXQgZml4ZXMuDQoNClJlZ2FyZHMsDQpTdXJhaiBLYW5kcGFsDQoNCj4g
LS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjI0MDQ0OTEzLjMwNTg0NzYtDQo+IDEtc3VyYWoua2FuZHBhbEBpbnRlbC5jb20/cGFy
dD0xDQo=
