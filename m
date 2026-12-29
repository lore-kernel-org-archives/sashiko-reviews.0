Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798531850;
	b=RyIq76dDGifunsBiScWw0izeveq7E6ZAp0u0soqLyZeqr+GXw7wUzTjUwvgAzfk1pmql
	 grg6whqu1v+1mH6t1N6lQkwO5Yy7T3AA4INv52yAIZ9WARBgn33pn+4Go+RMlLa1Du1jg
	 Zjl6qLhYTOuKWgpSrXi8ZFXveNNFB6WRALYBIOt0Ign16lfQVjKZcBD0AWTJl+TnWQZK/
	 kittufyMst15wWEQFdSAkxwnCbnQf8A7vFrgavkikFJoW7DohUXELYVgU4rIAodezIXwb
	 kqHLs1VRR8SZl9kxjE3i0aQbpyChEygCetdJaoH8RTP3IQrw6oji9cp9mRxI7Wjemqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531850;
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
	bh=XmLbBPkCwUOLPg3IRIVM0lUvSYY9wrnU6hFkd9JCVu8=;
	b=Ldb7ULCngB0itjNx2rf8pnU95e4wT6lrYJiV/pGunhnV7WExzO6xMzdb69w4yq4tNhv1
	 LlooSo0senPMa3vT8ENm5ZTDn18HViubZDcRq2Tp3G64UbWdFwpoerlVJcib9rECQBHpz
	 j2IwRnsDZYYEHHGogoXmI5jKLYUurTazb75Rrze066mddjYMDzNy2PUfozeb11Tory0EM
	 t538eS6hPFEy7MXGC53KAY3wcv3jVUz/sJl+AjW8dpVEHs9UYBV1IVaJdG3mCXYtmpU15
	 4QeimHMa7VcVoX9QKv/xHqBaiGU0x52Xm6izFlv7kS1V6cigIq7AtektHxQ3j/7SmVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GnHSiuxq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BCB606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 08:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GnHSiuxq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798531850; x=1830067850;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=XmLbBPkCwUOLPg3IRIVM0lUvSYY9wrnU6hFkd9JCVu8=;
  b=GnHSiuxqHSxCRmBd3tYAofVsofNNsk4G0JR1+GDxhjyMDf7L72umKv9n
   w+I8bg68Gef+6RWy8paeZj+ABn1CgQk80L8zL1tA0scIq9DQc3Gky8RXD
   TRyZEtGur5sNFgGIK3DLh+UtwYaKrZWULRnM+ybMh5j49ZvRNZUZFjOGt
   JC7EEhWq6orkNfm+FCtuJNmSQd5C8GHRP/hRCNZ3IPXQzz4D9X/Y1C5vH
   S6huYdpH0zeVcPPtCME5NiyeRTCtbUOJChWUPMXWjvAr4lDEANP+BpTpS
   AStja2QV+jpiHKNmv0Bi0YrPjFzqbuATkGxrtKWsGm/hpxRJz6wqk/UhU
   w==;
X-CSE-ConnectionGUID: cxn95ZC9RK66UPQmNsxL6A==
X-CSE-MsgGUID: 5WEZfO9URwezz7VDT5Lqtw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1153694"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="1153694"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 00:10:49 -0800
X-CSE-ConnectionGUID: rhTn3hKtRqircw5ZeU5YHw==
X-CSE-MsgGUID: qSCEdNR3TaOfYNzVkh8wqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20699597"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 00:10:48 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:10:48 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 00:10:48 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.18) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:10:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HqH/lAbaqCDzzy7bsc3w67vaf/DRHgp/f3f2bNI2VMfa7rlQiQiq81fy/fXoBlujmc1w4H2Tb0muElIFRt12XYgvWml7CmsGI6pFpV18Omr3qfeyXgQJANgjMGWP4zZRfs8KdNQJQXWmEjv3f+ZTyuqDbBlPmwt26RaT4DketbOhG0FY9cKHcnSNXMSA4Ae/EUF4Z6hWE8nRBejcFAPOC6noo+ahY19m/aW0q3rUKnCW79pShlwiB1Nf7I9xIJ1qyrtRn7zbCVHdL7KL/+eOP56971TpTu7nUtRdRvP2uuPzba9Nkk+oTdQ04xgAoEU9wlvGszNN2aSngnsbTcaNPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XmLbBPkCwUOLPg3IRIVM0lUvSYY9wrnU6hFkd9JCVu8=;
 b=cG+sY0XDBorSBUVbPW7D1owU5OXi6kMKXPBYphDIGCHmvRUzvc9/lpfC/6mcGeEHuwE3p3ZGomxCqLKGio0lR7OuLlVDTv8wRejOFL/0YneiEZ2HBQneNVZqeeKWbwPXw50Gqm4UVIwmeGfEx2dK4UlF0r3jDnUa5vEYDFhX0uRpz8LaxsU2Pyp0hFOdtClFt+dVtuW1hCsdGpYzioRntAeC1cZ6sp5+JUDmq05tVi3cEpgQBQgbbQwq3H+rjZ3bolu+S72TDwkl0ZySc+4OgwmgTjL0ImOExrsesfZStZIpBuxYXfT0PsK/XI5xol+ajTpsYMzL10ngkqohNM4c8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by LV1PR11MB8818.namprd11.prod.outlook.com (2603:10b6:408:2b5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 08:10:40 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 08:10:40 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 14/19] drm/i915/display: Keep the symbol TG Data M/N
 across fastsets
Thread-Topic: [PATCH v8 14/19] drm/i915/display: Keep the symbol TG Data M/N
 across fastsets
Thread-Index: AQHdk4WHxzvXpp5LIUaE6ZR4v1fH5rdr6EIAgAfITUA=
Date: Tue, 29 Dec 2026 08:10:40 +0000
Message-ID: <SJ0PR11MB50397949445685C1B88EF013BA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-14-c193173c6215@intel.com>
 <sashiko-outbox-287120@kernel.org>
In-Reply-To: <sashiko-outbox-287120@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|LV1PR11MB8818:EE_
x-ms-office365-filtering-correlation-id: dfe0b1bc-8f4f-48cb-663f-08df65833a3e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261026121527099003|261026140227099003|261026135527099003|261026130827099003|261021135927099003|261021133027099003|261022115727099003|261021130227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261022075727099003|261102123227099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: +GMPp2N9o3wuXr1xd+5M18bEEaN+fa5/IHxjwESrwnH1HM7gvg0vWiSrJHxlcr3vhzgrdkWSDfVHBDq27U0rdFUYIjzuk3AvcR5hvn4URKUOyQo26bKX2kEtnqP+T3+of1VCplvkxRbRYv1WI4DsnCl/O4sXg3J7Vv+gLiA3K5zoen6xPaupLmOljGUiMhl3VgmCPavnBK81Yfdld3/48FG/UrSTUbvbWV10mwIlJFBSJnfdkZfhgOJj0NYMQ7EtWOkIKwh5rAX5biT83j0YjmD3gpWiA7NDRFTq8r2NfdVa2/DDNO+FLvj/eUU4MX31Jxw+tl2Tbw9Fb4XmAohNmef5bEdRgthAmD8LgzVa/8a2fzU8M/Dfw6f8L37noY1TS3LjkIIPMm+mHDgutibdA0BBbrWWDX7AOvurB/XmmDYa4IJNwwIfCScaU1RVB8jO6JitTaCojKeoI7nSf45Q4J8DqRajfYsGlSy1E7LRLc2AnVorVJJNZhnEb8dDU0P9IWDZp58s+e45lO5CJqTiAe2pSn8TN73W6V1gn4qInTitTjbdtoLHHJ3AL1b0bscOJSaFQ/x2x9AmsabWPnJvceWhF+VNjqR98Gno7o1GlCsHnq8kudOuSbTM8NNgu6HCDOS/mlovZE6k8SrxtCgZAPHxB75yEcNMvU4anvK0l2AH8j9anvwkcGwW01iGTRlaf+bjQv6ms8evrZXQ6rPxj627LXRiQSGbD26hg3a94mw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5039.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261026135527099003)(261026130827099003)(261021135927099003)(261021133027099003)(261022115727099003)(261021130227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261022075727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WHZSdURtWVFqU1YyRHNXMWw1R2paOHRmVVVsN0Q1SjJKaFB5Z0pRVG1lS0VY?=
 =?utf-8?B?ams1Y0JZNVptT3R2RW1BV28yNHY4RDRGQitXWk1FYm13L1dkVUZjYjdMSzVX?=
 =?utf-8?B?OG5vcnV0Uzc3dTJSMkFnZEIzUEJlR0V0dmJLR2RyblJhV2FsZGdEK0V5bXZq?=
 =?utf-8?B?SUZkYmYvZ0RMZVduWERYZTlNQWN6akdPSE9aZHZGaEh3YmFtN2ZDeEJSR3B5?=
 =?utf-8?B?emJlUGFwVndnN3d1djNNbGVQb0tRWCtKa1c4bTJpQy9nZHdWZkJOVWNzcWRQ?=
 =?utf-8?B?dUQ1cThyVkNuRWhKV0lFNnZqQ2szVk0xWFZxVjE3QVZuRk1yTnFSSEUyMURX?=
 =?utf-8?B?MnBnV1RvOGVFd1FBSWNsWDhqN3hQTXdmY3djZFRqWnpzQkRDaGZCR2RvelRq?=
 =?utf-8?B?ejlWUU1TekVsNFFCZkNWSVNyS21WclBLS0hPWEtCNWVMdWpwTmtUUUNUNTRk?=
 =?utf-8?B?UUtZR1dtYklwYXhvSmFoWUtSbU1wb2RRVlRvYWgydGwrYXY3WlJZTTRTZTdx?=
 =?utf-8?B?RENqUjBOaVBxeHM0TXdJRXVBZUJVaTVOSS9FSVQyRGg0cGhVQ3FEVWhFOUxP?=
 =?utf-8?B?QzJHNkljTlRYU2FPSHArV1U2dlVHTkp1dXRlVkQ4eElYYjd2ZllWbXVxMnpt?=
 =?utf-8?B?eGRnU1NSODhBOU9mL1RrVHorTjNRQXQwNWk0VVhOYWJNUG83SG43d2l5TGJm?=
 =?utf-8?B?a0dMMjgwY2VoRlVNWGRDTk96cFRacWM2dWJ5TXdjQVF5YzFvc0dNc1VVRUpE?=
 =?utf-8?B?RHYxZ0xlN3RRSlVSS1VXWDM0ZVE0VjE2TENqVjFOM0x4Sk95Tk4rVmMzWTBp?=
 =?utf-8?B?cGpWZ3diaGRWdVNwanM3VXNlL0lkeWE4dE5nV08yYlJNU0xITDgwUmZQZjY0?=
 =?utf-8?B?NnBxN3RrRUJqWVEwK0IvWW85MTNaZE1mM3NpWUNLcm9TR1BvRjZVdVVEUnpp?=
 =?utf-8?B?L2c4aUpjTENQRGRKd05aRDdVSHVwSStaVWVSMFdQV0ZDOFlIbUdqYUdOc1pk?=
 =?utf-8?B?QmdGVkUrL290SUx0dTRkaGZTQ3RHbndqVENLcXdrOTBqMlZWVEk4eHN6RmRt?=
 =?utf-8?B?WDZXUXNRQnZlU2dod0FaTDc5QjJMU0EzZU9vRmJuVFJwSDZ0VFVTYkx5bWYx?=
 =?utf-8?B?UXlCTE4vK2MyQUtUVHFUdURvNHFiUW9id3JwMzZQYXQzdy82blVSOThvVm1u?=
 =?utf-8?B?VGVyYkpPbUIvbFQ0dTBZVlQ5QjZ5MUw5bkcvZVAwWjZFYXdEY2grWENwMVh1?=
 =?utf-8?B?Wm82MlRhMjV6SS9WQTFDZURBeHdQRDN4cDY5V2JEV2cyUFQyY1RiZk0vVDg3?=
 =?utf-8?B?dkdBU0puUEdaT3BQS3JFa1pvMlpqSkRCRzRvbTVnZXhNUkV0bkRNeG5sd0gv?=
 =?utf-8?B?RnpzbkJYTHVtR0tma1pVTEJFem5ZOTJhR3lJbEZ5QVNSTVBwL1dZMkFtdWtB?=
 =?utf-8?B?aG11YkJ5R1hlTWxKMVptTDlnVTE4ZytXRmNtbWNJMkl2Q2pwWHF1dHBxOG5Z?=
 =?utf-8?B?Vko4Q3NiR1RsWks5R2RvdUx0VkFBdm8vd29YS3kyQ2NxRUF1QzhMbHNTMzFm?=
 =?utf-8?B?ZTJMek5KV2QzMnJjSlJrVXhIVWsveWxtaHZWcEpVOENjdWZSM3M4cHB3WWg2?=
 =?utf-8?B?bmN0MWx3b1ZVbnhFQ1dOd2lpK3lYVE0xc2hGclR0L1FxRlB6VjBWZWRNNHcy?=
 =?utf-8?B?ZFEyMC9iaVMvVlR5VWFLeWJpc3VsNFJwVjVuL09NTkFvUjQ4SzRHbCsreG04?=
 =?utf-8?B?am1ueC9rQVhJZWdmWWNzVEhHRHZTaVZuYXQ0VnFIck1yajQzcWdTZnBUOUk1?=
 =?utf-8?B?bU9qWFErWGVXa2VMVGpLeGdGYjV2cWRJNjdqeGhXWmFmK1V2Rk1paFdtaThq?=
 =?utf-8?B?dXNSY25yMFNOUk9GUW5VSi9sRTRyUVRxVFRxenJXcDRRYUZZTTd0aUJkeDJ1?=
 =?utf-8?B?MkxQQytjQW52TzQ2TFJ5U2tseE1BSFRlSnNXMnFROTQ4NWlGYkRKQVZxOGU5?=
 =?utf-8?B?R2xBaVM4VXRXU2dOK0xQWTdTN0k2YjdTNENEeDYzYU9GZHVUTE5McDVKSXE3?=
 =?utf-8?B?MHlHWHUyRUtRWXU2cW5neFpSdFhOc3cza3NGY0ZpYU1QM2JMODF6b3RWM0dq?=
 =?utf-8?B?UW9Pd2JFMXV0OTBrT29TaFBGTFNpdzl5OHh3TklLT0owa3NCZ0tTNm8zMDd0?=
 =?utf-8?B?UUJOQ2RXWnc2Sm5GQVlaa09ZUVdDVy8wMzZoMVk3Rm5aSmM3NUJSNTRhSTRo?=
 =?utf-8?B?Nkg2ZE5GOXRWd0g4SEJ3WTF3T3JpYlI0dGthOEpRVWhZUXlGa3VsMlpDZE56?=
 =?utf-8?B?QXNncmFsVDRpa3VxQ3VtQ0tuRnh0UjhHRzF1SkNaa1dFa2hzampuUT09?=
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
X-Exchange-RoutingPolicyChecked: BCniwh6if+sbu6nmZX9fjG1u6Wn0c6sDO0v0eb5DYX4pSsYHQaNOK6VEP5Be1HmjSPxkIzCjUeIBHSN5AAdGXGx6j3XoD8vb4YPtqQKoE6eSeR8cj24trzN28upwEy9xei6/68ksximo7Wj4JESObWZw8f1xnGVBsQfi8XueyqpgoZKW9pMjGAofQc9HW324uHOBrq6poDTA3I9+p9ZAlSP2IhKJ+RywPjj+E7jpcHZBGzx65Zg1zwFVAmcxvwlYxVJOhAiETNNGIBEhI3xRcrwWlYC7qOjTwptzYD1KewYCU42zjs1Y1+pnhBNhaQkkCq8kOSj/I880vAgPFBc6fA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dfe0b1bc-8f4f-48cb-663f-08df65833a3e
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 08:10:40.1052
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 96trmR0rZi27uEYo4BDq1sJjwRY9nEkvJlHCD4G+CnNiBWkrvnJ9n0640J+SWw6tvEtSaltxTYWiweAheUpXKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8818
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIg
MjQsIDIwMjYgMjo0OCBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMTQvMTldIGRybS9pOTE1L2Rpc3BsYXk6IEtlZXAgdGhlIHN5
bWJvbCBURyBEYXRhIE0vTg0KPiBhY3Jvc3MgZmFzdHNldHMNCj4gDQo+IFRoYW5rIHlvdSBmb3Ig
eW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDEgcG90ZW50aWFsIGlz
c3VlIHRvDQo+IGNvbnNpZGVyOg0KPiAtIFtNZWRpdW1dIGRybS9pOTE1L2Rpc3BsYXk6IHJhY2Ug
d3JpdGluZyBkcF9zeW1ib2xfdGcgaW4NCj4gICBpbnRlbF9lbmNvZGVyc191cGRhdGVfcHJlcGFy
ZSgpDQo+IC0tDQo+IA0KPiBjb21taXQgMDMzNTFiOTU0MjI0ZTc0ZWVkODljOTQxMzA1YTExNTUz
MzAwZWJhYw0KPiBBdXRob3I6IEFydW4gUiBNdXJ0aHkgPGFydW4uci5tdXJ0aHlAaW50ZWwuY29t
Pg0KPiANCj4gZHJtL2k5MTUvZGlzcGxheTogS2VlcCB0aGUgc3ltYm9sIFRHIERhdGEgTS9OIGFj
cm9zcyBmYXN0c2V0cw0KPiANCj4gVGhpcyBjb21taXQgY29waWVzIGRwX3N5bWJvbF90Zy5kYXRh
X20gYW5kIGRwX3N5bWJvbF90Zy5kYXRhX24gZnJvbQ0KPiBvbGRfY3J0Y19zdGF0ZSB0byBuZXdf
Y3J0Y19zdGF0ZSBmb3Igbm9uLW1vZGVzZXQgY29tbWl0cyBpbg0KPiBpbnRlbF9lbmNvZGVyc191
cGRhdGVfcHJlcGFyZSgpLCBrZWVwaW5nIHRoZW0gaW4gc3luYyB3aXRoIHRoZSBhY3RpdmUgRFBM
TA0KPiBzdGF0ZS4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfZGlzcGxheS5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX2Rpc3BsYXkuYw0KPiA+IGluZGV4IDQwMmI0MmFkMzUxNjIuLmU3MTE4MmY3OWNhZGQg
MTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNw
bGF5LmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3Bs
YXkuYw0KPiA+IEBAIC0xMzU4LDYgKzEzNTgsMjAgQEAgc3RhdGljIHZvaWQNCj4gPiBpbnRlbF9l
bmNvZGVyc191cGRhdGVfcHJlcGFyZShzdHJ1Y3QgaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0ZSkN
Cj4gPg0KPiA+ICAJCQluZXdfY3J0Y19zdGF0ZS0+aW50ZWxfZHBsbCA9IG9sZF9jcnRjX3N0YXRl
LT5pbnRlbF9kcGxsOw0KPiA+ICAJCQluZXdfY3J0Y19zdGF0ZS0+ZHBsbF9od19zdGF0ZSA9IG9s
ZF9jcnRjX3N0YXRlLQ0KPiA+ZHBsbF9od19zdGF0ZTsNCj4gPiArDQo+ID4gKwkJCS8qDQo+ID4g
KwkJCSAqIFRoZSBzeW1ib2wgVEcgRGF0YSBNL04gZGVwZW5kcyBvbiB0aGUgU1NDIHN0YXRlDQo+
IG9mIHRoZQ0KPiA+ICsJCQkgKiBhY3RpdmUgRFBMTCwgc28gaXQgbmVlZHMgdG8gYmUga2VwdCBp
biBzeW5jIHdpdGggaXQuDQo+ID4gKwkJCSAqLw0KPiA+ICsJCQlpZiAob2xkX2NydGNfc3RhdGUt
PmRwX3N5bWJvbF90Zy5lbmFibGUgJiYNCj4gPiArCQkJICAgIG5ld19jcnRjX3N0YXRlLT5kcF9z
eW1ib2xfdGcuZW5hYmxlKSB7DQo+ID4gKwkJCQltZW1jcHkobmV3X2NydGNfc3RhdGUtDQo+ID5k
cF9zeW1ib2xfdGcuZGF0YV9tLA0KPiA+ICsJCQkJICAgICAgIG9sZF9jcnRjX3N0YXRlLT5kcF9z
eW1ib2xfdGcuZGF0YV9tLA0KPiA+ICsJCQkJICAgICAgIHNpemVvZihuZXdfY3J0Y19zdGF0ZS0N
Cj4gPmRwX3N5bWJvbF90Zy5kYXRhX20pKTsNCj4gPiArCQkJCW1lbWNweShuZXdfY3J0Y19zdGF0
ZS0NCj4gPmRwX3N5bWJvbF90Zy5kYXRhX24sDQo+ID4gKwkJCQkgICAgICAgb2xkX2NydGNfc3Rh
dGUtPmRwX3N5bWJvbF90Zy5kYXRhX24sDQo+ID4gKwkJCQkgICAgICAgc2l6ZW9mKG5ld19jcnRj
X3N0YXRlLQ0KPiA+ZHBfc3ltYm9sX3RnLmRhdGFfbikpOw0KPiA+ICsJCQl9DQo+IA0KPiBbU2V2
ZXJpdHk6IE1lZGl1bV0NCj4gQ2FuIHRoZXNlIG1lbWNweSgpIGNhbGxzIHJhY2Ugd2l0aCBhIGNv
bmN1cnJlbnQgYXRvbWljIGlvY3RsIHJlYWRpbmcgdGhlDQo+IHB1Ymxpc2hlZCBjcnRjLT5iYXNl
LnN0YXRlPw0KPiANCj4gRm9yIGEgbm9uLWJsb2NraW5nIGNvbW1pdCwgaW50ZWxfYXRvbWljX3N3
YXBfc3RhdGUoKSBwdWJsaXNoZXMgbmV3X2NydGNfc3RhdGUNCj4gaW50byBjcnRjLT5iYXNlLnN0
YXRlIGFuZCBkcm1fbW9kZV9hdG9taWNfaW9jdGwoKSBkcm9wcw0KPiBjcnRjLT5iYXNlLm11dGV4
IGJlZm9yZSBpbnRlbF9hdG9taWNfY29tbWl0X3RhaWwoKSBydW5zDQo+IGludGVsX2VuY29kZXJz
X3VwZGF0ZV9wcmVwYXJlKCkgb24gYSB3b3JrZXIgd2l0aG91dCBob2xkaW5nIGFueSBsb2NrLg0K
PiANCj4gQSBzdWJzZXF1ZW50IGF0b21pYyBpb2N0bCAoaW5jbHVkaW5nIERSTV9NT0RFX0FUT01J
Q19URVNUX09OTFkpIGNhbg0KPiB0aGVuIGFjcXVpcmUgY3J0Yy0+YmFzZS5tdXRleCBhbmQgcmVh
ZCBjcnRjLT5zdGF0ZSBiZWZvcmUgd2FpdGluZyBmb3IgdGhlDQo+IHByZXZpb3VzIGNvbW1pdCdz
IGh3X2RvbmU6DQo+IA0KPiBrd29ya2VyIChjb21taXQgMikgICAgICAgICAgICAgICAgICBDUFUx
IChjb21taXQgMykNCj4gaW50ZWxfYXRvbWljX2NvbW1pdF90YWlsKCkNCj4gICBpbnRlbF9lbmNv
ZGVyc191cGRhdGVfcHJlcGFyZSgpDQo+ICAgICBuZXdfY3J0Y19zdGF0ZS0+aW50ZWxfZHBsbCA9
IC4uLg0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBsb2NrKCZjcnRjLT5i
YXNlLm11dGV4KQ0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBpbnRlbF9j
cnRjX2R1cGxpY2F0ZV9zdGF0ZSgpDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAga21lbWR1cChjcnRjLT5zdGF0ZSwgLi4uKQ0KPiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBpbnRlbF9hdG9taWNfY2hlY2soKQ0KPiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHhlM3BscGRfY29tcHV0ZV90Y19waHlfZHBsbHMoKQ0KPiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGludGVsX3BpcGVfY29uZmlnX2NvbXBh
cmUoKQ0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgPC0tIGRhdGEg
cmFjZSAvIHN0YWxlIGRhdGFfbS9uDQo+ICAgICBtZW1jcHkoLi4uZGF0YV9tLCAuLi4pDQo+ICAg
ICBtZW1jcHkoLi4uZGF0YV9uLCAuLi4pDQo+IA0KPiBCZXNpZGVzIGEgZGF0YSByYWNlIGFuZCBw
b3NzaWJsZSB0b3JuIHJlYWRzLCBpZg0KPiB4ZTNwbHBkX2NvbXB1dGVfdGNfcGh5X2RwbGxzKCkg
c2VlcyB0aGUgdXBkYXRlZCBpbnRlbF9kcGxsIHdoaWxlDQo+IGludGVsX3BpcGVfY29uZmlnX2Nv
bXBhcmUoKSByZWFkcyBzdGFsZSBvciBwYXJ0aWFsbHkgY29waWVkIGRhdGFfbSBvciBkYXRhX24s
DQo+IGZhc3RzZXQgY2hlY2tpbmcgZmFpbHMgYW5kIGZvcmNlcyBhIGZ1bGwgbW9kZXNldCBvciAt
RUlOVkFMLg0KPiANCj4gU2luY2UgaW50ZWxfYXRvbWljX3N3YXBfc3RhdGUoKSBhbHJlYWR5IHdh
aXRzIG9uIG9sZF9jcnRjX3N0YXRlLT5jb21taXQtDQo+ID5od19kb25lIHdoaWxlIGhvbGRpbmcg
Y3J0Yy0+YmFzZS5tdXRleCwgY29weWluZyB0aGVzZSBmaWVsZHMgdGhlcmUgYmVmb3JlDQo+IHJl
bGVhc2luZyBtb2Rlc2V0IGxvY2tzIHdvdWxkIGF2b2lkIG11dGF0aW5nIHB1Ymxpc2hlZCBjcnRj
LT5iYXNlLnN0YXRlDQo+IHVubG9ja2VkLg0KPiANClRoaXMgcmFjZSBjb25kaXRpb24gaXMgZXhp
c3RpbmcgZXZlbiBvbiB0aGUgcGl4ZWwgVEcgYW5kIG5vdCBpbnRyb2R1Y2VkIHdpdGggdGhlc2Ug
Y2hhbmdlcyBhbmQgaGVuY2UgdGhlIGZpeCB3aWxsIGJlIHRha2VuIG91dCBvZiB0aGUgc2VyaWVz
Lg0KDQpUaGFua3MgYW5kIFJlZ2FyZHMsDQpBcnVuIFIgTXVydGh5DQotLS0tLS0tLS0tLS0tLS0t
LS0tLQ0K
