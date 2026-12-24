Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798081981;
	b=WxSirtvha5bd2cq6kI5/1lKw/W0jwsVEg92zypQh9UElae/mncK3V/khmXEOWK/dWEuD
	 5oqhFgWiDVgZ6TZPOCyv0HaGps6ncdySjShq72n076GZEEuXavbHpJbPv73PjaqeEIl9k
	 /CurGJ2xm0kqn0V+DcKEkekfaTSYd4FBg+Z7wjcoPn01DKFulNQ0JaZTLcUTZjMyK24p7
	 RObffU/UsPA2hoHwHb29s1JXOVmtIv7kt9dEkS9VP+JncxJrr29P70yET7//Gv7IxzIm+
	 OHLO1SBP3c3wEQQtbdvN6WltiN5fheD36cyaJDwP7ZvKHAfSY9+l6Voie+1R+kpcV7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081981;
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
	bh=RSIyS7O0ua+aRJtHVu3f+KNN9HIhk+zYSHiP1QpUn4o=;
	b=KEs4gwbgmhSHXodDRKPTyAkZ46LqEOX7j1Vlru2MxLZO8qXjd7h/v4CJuqnS3T8l0E/I
	 v2cei+ADoBYVxi6B8Kqu40fe0qbowp9ToL6k+QGjbgiKHwnAmqjti9XAoScaVvdHCnSJD
	 ZetxGdxDsyzGCLpdvQe5nb0xziXDY3cl0V5vg0mvTgPqkOvQQF0hENVKIvLceQyUEjEar
	 zhbJAuHULqAxemUFy7sltbIR0TL6Y/70h2EpPzdnP6J2mIM+y5V3i/utu6LRjvHaP2yu5
	 oP3OL/uWADIUrYbMojZX5IgAAetQMJN6yxUM7s8LPxWW8uzMnB28ct5zxpsU7EKxPHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="NR/aKNUW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEC6606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 03:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NR/aKNUW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798081981; x=1829617981;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=RSIyS7O0ua+aRJtHVu3f+KNN9HIhk+zYSHiP1QpUn4o=;
  b=NR/aKNUW5mYHD6CPD1G92u2V6keK4wjDuvrxDXzSVeH8yLQeop2PnI3o
   CuyYwAVVQAvbzP6zWBuI6WkaeLNtizxOARk68ug/SKwKwvvurqdh3adZ9
   txMOdGuFO2uESwMXodv1hjdrz3Ce7Wszngkp/MgmumUZqhgLuhZRGCiqM
   l8YejFllV/06A0EHGTCKirsUtq+t/jSwvhr7oExbx1OIXYXt7bVrhJ7lb
   R/QA9QkC46JX1QQozxhn+mQMp82jJ2NRKyoxf//ezCouZqO5PziDc0vF4
   eTIA2Pw1CLzGBrgXOuKEn+CNhX9YRu9f1Hhr9SMrwsc5GC0Gl++rJk6N2
   A==;
X-CSE-ConnectionGUID: Skb8PAV4QP+Buyvdkdgbng==
X-CSE-MsgGUID: 8DEG4oDEQky2M0lUH+xOGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7197690"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7197690"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:13:00 -0800
X-CSE-ConnectionGUID: pWG5pwmfTeaspcqclY6aig==
X-CSE-MsgGUID: ydmJo91sT2adkSP9xOGKVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19445193"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:13:00 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 19:12:59 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 19:12:59 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.3) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 19:12:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uAncwlmR1allkBBiOkkw/imQkN/2Tq6gCv7gJZPA1A6wD8GbrrXnrNeR9cyl42+GDPC/aNgrQDE87EFVS4bjB0Wvjetg7s4rCOQ84PnEoG5/iEG/HD6anIkzv7UpgyqE/GDknhsZES9LeZQOjqGYptFWkN5+XceGESWSUBt4QW2D+jLUOGNhXg8OEaEyNoQAquGDvHRrQRpDINMdyV5pbhJTMEjANKONrsYX0vXXlngSRmmJ8bf2EyRK+ciTpAV+FZKBsvpSWUjDxF+agcE5YAF+7lVk7xMTYvKCXBxbM28NgVS6I+uQE0G1jgGstqzIBB+8B/1/1gydPGlLgIfsSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RSIyS7O0ua+aRJtHVu3f+KNN9HIhk+zYSHiP1QpUn4o=;
 b=oLlmLZykz85/0pxM+kMN854AI3Ij20iz7SQDazBtjKmEFc3gI2uuSNxt+LG4o2HR2RPrFjX+5D9aRuedw4SCNpnMOFauITdiZfGnxV6uDj/0cOgWkL+qqI5cXoiKi9FJsy/HsEWyePJiWajj5cluomPr40+bYb3OxTUKhTsofr1+U13BiOG672FyU8G/NE3hzOpRKjl+mefOk6NOCcpgkVCTjbD8zhebGJGoEE93RK7f0XWyc/Dhho9vBzS4VHOmg+SNrOvbMgRM+U3i+yNYhIUnuMN3dVnjlsRN3KxPRZEe2Uy+1CMNEyA+xzZjTmqZTVDH8Q4cVjLaTkCNN/fGzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SJ2PR11MB8299.namprd11.prod.outlook.com
 (2603:10b6:a03:53f::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 03:12:51 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 03:12:50 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH 3/4] drm/xe: Let callers pick the GGTT address of a fixed
 BO
Thread-Topic: [PATCH 3/4] drm/xe: Let callers pick the GGTT address of a fixed
 BO
Thread-Index: AQHdksGfJ98S/IH5DEqwWCC595iUpbdqYVOAgAEiRQA=
Date: Thu, 24 Dec 2026 03:12:50 +0000
Message-ID: <DS4PPFE901A304F2B70DC96901324B8FCCCE326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261223093947.2381297-1-suraj.kandpal@intel.com>
 <20261223093947.2381297-4-suraj.kandpal@intel.com>
 <sashiko-outbox-285882@kernel.org>
In-Reply-To: <sashiko-outbox-285882@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SJ2PR11MB8299:EE_
x-ms-office365-filtering-correlation-id: f235aacf-b61b-4dcf-0f48-08df616bcb29
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|4143699003|6133799003|22082099003|18002099003|261022075727099003|261022113327099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003|38070700021|10067099003;
x-microsoft-antispam-message-info: nGJk/r5GxMc9PoXa5rchfCEBcn6Us3c2i5dH0BdXEY2MF7fr/Zi8Rq4EgcRqKvsFE1d31HSbB7AIf6IiECb+cJQa7MBMS2nPAF3Gb/tV1hf8mqfHGn8SPO/k3xjzGndm8iR0D1B9YfosY8bSBQDAhJ5OLHlMZ1K+Ok/jfZxtyM921xCkNvY+SWaN5m/fsSXHRToUeFLSzF3uEwDpIwD1luZF3CxAHRwD+izPGHxC81ueb9P9/YoEzH3xeX+BBwWb4a/lLtsTstCynUYUGT0Dpyva7Rccz3NJ6vShSz303iunTQlPQgkE0qNUJAvrR2lNendD7mg4Jxn/Fot5sP8mqYq+5T0ysHg2WA7Z2Ra1MjAxsyS5SNkW90ruCBVt/CB/bQO1pr0hPlEKJa7W3ojv7DkbsPR+UtpYhvelrvqwvrvab2no8b46oqR1hzCDmVDP7xRTxwSSdAwk1/7QIbKVfNRR4XpSAdKWjztm7KiNy3ybV167ZGv6OUNujbKlDrCnhLsu/DNjGu9bcUcnfuLndc2H5b/T4dTXQ87IO5yomMgMwj9DG0WGkw0MfCU9mdXa1nmfHZnnaRHZcS4wS2Wn+0dr3w4ptpdlI8/YZKCjp6/1HSFe1eOMklaPtsEB0rhkTMt0Nv6+mj5idGV1TENUczadbifXP8oPYtiOUAS7OH0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261022075727099003)(261022113327099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Yi9FTkJCbFRHVWZzanczQXVhR1dGeUx3WEFXSzRnMUhzaTNQWFJoNHhLcjgx?=
 =?utf-8?B?c1QzTTR6QzFNV1ByU25iNGlHMWdIWjJnS1VVRUo0enExUHpQbzYvdSt1MWgv?=
 =?utf-8?B?RTFkRStTVFNFVGZiRkkzMEVUa2V4QzYzUFRodjhlazJtYkV4TjR1YUJjU2Ux?=
 =?utf-8?B?ZmlTVDloanRNbmNad0J0VTJoc1RRY2xTdUhtekhGZi92T0xtQ29EeDNGd1V6?=
 =?utf-8?B?YXVpbmJmdjNNNXZMSXVwVDFvQWlVYllMT2lnZzhpYTdvZVNjeTY0WVBLUVZn?=
 =?utf-8?B?UDRJemovSTVlMSt4NTdqSkNjblJMS3JzczMrQUVLdEZQWXJNeGVIQTlJQXlR?=
 =?utf-8?B?WXlQVUtXVmtJeldBMkNMMUI3ZmZBUXVlN1lCbWdxVU1GeW5CbVVUejY2VnFx?=
 =?utf-8?B?aEN6NUJSbDVNclJmQWhyUEUzVm03bmN1OWR4T0l6VXBFL2JTdWJUcUhhS0xo?=
 =?utf-8?B?NHpQTjY5WStiYzZXSVBuOGd4MVNoaVBUQUNuUzNmVWlOdzQ4MXdzdk9JcWl2?=
 =?utf-8?B?Y0dUdEFZbFZTRlI5dEJqNk9vNC9SWnRlVU5LVjY3em5vcGI2RTdzTUg3OW11?=
 =?utf-8?B?Zlo5SjdSaHp4c2pnb1drczNrUWU3elpEMmVjUlRyRmpkbWZnR3RyRzh6SC9y?=
 =?utf-8?B?Y2RqN3QxUGpvMVNxN2pTWStXTnBRMUpUUzJBVm5HMEhCQmxtN05TZWhwaFF6?=
 =?utf-8?B?eTd6bFBDWGx3VFFkTmRoekdyYU8yanViV0F2K1RONU41a3IxVGFmMXh6bUJX?=
 =?utf-8?B?Zk5SdmFKYmdOeUFZRWFsS05CT0doeWovOW53RmxOWkUyTTBmK0lrZFQzUjJN?=
 =?utf-8?B?TGl0MHdLd1lSOUZWOSsxUUI2S0JuUnNza1ZPbTJSdDA1Nm9VQVpmR1J6UGFX?=
 =?utf-8?B?eHJDdmx0M21NTEVnN1JzZzVVcDFNOW5ndkNzZk1xQjM4dnljSUJRNy80eGZs?=
 =?utf-8?B?Yk41QnFuRy9zdWkzcVpZZ2E3UWkxbUFKOGMvK2FuSks4VGlrdTVvNjdVKzdU?=
 =?utf-8?B?K1pQZ3V6MVNaMVdGdEh2MG9NdXQyZngydU1wQ013Z1BOUXJtbTlOYWw1Y0F3?=
 =?utf-8?B?cWpJaU5vTEdwREFCa2xxM3A5ZmxzWE1jYmx5MlVqU1hRcWZNQkh6VGRYQzFu?=
 =?utf-8?B?ZTMvQjdkaUQ5dlBlL3p3M25TREtvRjI5YUtlR29XeXVJQ3lxN3dmaU1SMlBx?=
 =?utf-8?B?SCsyaDQ3c0xYVVhRb1NQdWFJb2V1cjNYQXdhRFZSRjE2czIyU2hkS2k5TGhY?=
 =?utf-8?B?ZHN2UU9yN3JtdWFESzR5a3ZZc2U5UnJzdVFhVzBrR1lhekxRY1Rkdi9ZcGxR?=
 =?utf-8?B?ZytGVWlmVkNSSnQxZmpObjRhZWJJdkcwTHpQdzRYdFJGMktnV3FHUDBMNE9I?=
 =?utf-8?B?Vms1SVZ6YVV5OVVLOUp1RFdlcVN5WjFxUnFsb0lVVVZweEthWlVDYXJrUmxJ?=
 =?utf-8?B?NkszT3ByZzUrSHJOeEtNQ0d6TGszTHM4ZVNmZU5BaTVvejNZUDlSWTgrUnFS?=
 =?utf-8?B?MlA1dDJ2eFpKajBhaDFocGRLN3lVSlZyTTVHNEZuU1cyUHI2ZG5vUFFscVdy?=
 =?utf-8?B?N3d4RkdvbDVZMkszSXpmNTRzT2JKTmh0ejBYOWRlY3NpelREKzRvcVg1Mkxs?=
 =?utf-8?B?K3NSVE56WUxmOHYzRVpZQzE0UFF1TytJN2RCbUFVQnIzV3lzZktDUXliZnBk?=
 =?utf-8?B?aUFGVSsweVRaLytTUmJqUTdyd1NwQ1ZKVkFhejI4aCtvTVVPQU5qUjZNS2N5?=
 =?utf-8?B?am11NkI4bTZXTno2RklXdFFieEpqeU1wVzJ5Y0hjUGdXK0VLSkt1VFJRMnN3?=
 =?utf-8?B?cGIwNjRUYm9SZGVEN2pZWHNWdnFHRXUzbUZ2ejc5LzVFejZCR0hRWVVlRDdx?=
 =?utf-8?B?MHNQTGlrTG53ZmgzQW5SNXpkMzNMZEJMbTdycXRaVVhqcnVBZG9VNlY4L0ZJ?=
 =?utf-8?B?WlNUaElobEEzWXBiSnlBa1dyT2pkSmJySHUxd1BkbDB1SjJzTVEvY3JHOGhm?=
 =?utf-8?B?d3VIVENFd1RxQXNDbkQ3V2VCUWJtRTVqczNmbHQ4SG9FUC8yNG50YURPQThC?=
 =?utf-8?B?L3JLdHNJaTlNYmhnQ3JjMlJjNTIvRmxuZXo1c1dlNUIwRDlyeW9IZkJ3SCtT?=
 =?utf-8?B?eGNOaGxSeXczZ1pGQTdpd0FDOHFtdGw2eDRVNEpoMW5MS1NKdmtTOHFRZXJq?=
 =?utf-8?B?eVhNc0pMQzFYMlZHNmlPa01tMGxNcmdpTG5xNEx3elU0d3QyUktycTh4Mnd6?=
 =?utf-8?B?ZjcvT0pQc0h4dXhtY1BxQVc2dWNOZUlXYTRoZ1FxdU5oc3FGNkFxMml5TWdN?=
 =?utf-8?B?Z2lzUGFIWjN1cEZUVGo4R1BBbksrb2ExR1RxM1B5NHQvM0tieHdMQT09?=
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
X-Exchange-RoutingPolicyChecked: TWaw6H3I0hwSdtjt2zKntedqQ9mx00We0QLBIP/mKEcycQX7DqWw9Ds0MEACPaPYu1Fb+6MOGHNCIMucX42kngyQYWBUK1gVOyk5K8hnuJJJUcLqoVHZV9jnEUh04AJ+VLJ/ME36QazT4es9qXlBoEtX3koUtBocEi3MDCTKUWaDSK3iCemYDrrmFOtIWNgbeOyJaBgoPOntZv8jPyS6naNFh65kAAYyEZDPo46UsVUad5uP6dtYQtfEcureP/f6CT2w1QXVNhITF/GRl5rwZWExFl4fpD25U4A9i7H2xRqkMka61cV3E+maIwc3aW+TrSp8g9AM66TH8IR2Yz4qaQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f235aacf-b61b-4dcf-0f48-08df616bcb29
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 03:12:50.7329
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QUfk9EIwQ/+99GrsTCARNyL9gPjlHVw54MbCVI38tDIMD3ZmCHZ4+b9Yj6BOz8MQop984aZnyo8LCm9rGyrfSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8299
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogMjMgRGVjZW1iZXIgMjAy
NiAxNToyMw0KPiBUbzogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsg
aW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggMy80XSBkcm0veGU6IExldCBjYWxsZXJz
IHBpY2sgdGhlIEdHVFQgYWRkcmVzcyBvZiBhIGZpeGVkIEJPDQo+IA0KPiBUaGFuayB5b3UgZm9y
IHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbCBp
c3N1ZSB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTWVkaXVtXSBkcm0veGU6IG91dC1vZi1CQVIyIGlv
cmVtYXAgZm9yIHN0b2xlbiBCT3MgdmlhDQo+ICAgeGVfYm9fZ2d0dF9pbnNlcnRfYXQoKQ0KPiAt
LQ0KPiANCj4gY29tbWl0IDZiMWMyZTFhYTA2OGU2ODg0NDNhMzI3MjUyZmE0MDZlY2YwMzZlZDQN
Cj4gQXV0aG9yOiBTdXJhaiBLYW5kcGFsIDxzdXJhai5rYW5kcGFsQGludGVsLmNvbT4NCj4gDQo+
IGRybS94ZTogTGV0IGNhbGxlcnMgcGljayB0aGUgR0dUVCBhZGRyZXNzIG9mIGEgZml4ZWQgQk8N
Cj4gDQo+IFRoaXMgY29tbWl0IGFkZHMgeGVfYm9fY3JlYXRlX3Bpbl9tYXBfYXRfZ2d0dF9ub3Zt
KCkgYW5kDQo+IHhlX2JvX2dndHRfaW5zZXJ0X2F0KCkgc28gY2FsbGVycyBjYW4gcmVxdWVzdCBh
IHNwZWNpZmljIEdHVFQgYWRkcmVzcyBmb3IgYQ0KPiBwaW5uZWQsIG1hcHBlZCBCTywgZmFsbGlu
ZyBiYWNrIHRvIGJlbG93IG9yIGFib3ZlIHRoYXQgcmFuZ2UgaWYgaXQgaXMgYWxyZWFkeQ0KPiBv
Y2N1cGllZC4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9iby5j
IGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2JvLmMNCj4gPiBpbmRleCBhYzVkYWNkZDUxYjIzLi5m
OGFlNTI1MmNlMWY2IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9iby5j
DQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2JvLmMNCj4gPiBAQCAtMjc3MiwxMCAr
Mjc3MiwyNSBAQCBzdGF0aWMgaW50IF9feGVfYm9fZml4ZWRfcGxhY2VtZW50KHN0cnVjdA0KPiB4
ZV9kZXZpY2UgKnhlLA0KPiA+ICAJcmV0dXJuIDA7DQo+ID4gIH0NCj4gPg0KPiA+ICtzdGF0aWMg
aW50IHhlX2JvX2dndHRfaW5zZXJ0X2F0KHN0cnVjdCB4ZV9nZ3R0ICpnZ3R0LCBzdHJ1Y3QgeGVf
Ym8gKmJvLA0KPiA+ICsJCQkJdTY0IGdndHRfb2Zmc2V0LCBzdHJ1Y3QgZHJtX2V4ZWMgKmV4ZWMp
IHsNCj4gPiArCXU2NCBnZ3R0X2VuZCA9IGdndHRfb2Zmc2V0ICsgeGVfYm9fc2l6ZShibyk7DQo+
ID4gKwlpbnQgZXJyOw0KPiA+ICsNCj4gPiArCWVyciA9IHhlX2dndHRfaW5zZXJ0X2JvX2F0KGdn
dHQsIGJvLCBnZ3R0X29mZnNldCwgZ2d0dF9lbmQsIGV4ZWMpOw0KPiA+ICsJaWYgKGVyciA9PSAt
RU5PU1BDKQ0KPiA+ICsJCWVyciA9IHhlX2dndHRfaW5zZXJ0X2JvX2F0KGdndHQsIGJvLCAwLCBn
Z3R0X29mZnNldCwgZXhlYyk7DQo+ID4gKwlpZiAoZXJyID09IC1FTk9TUEMpDQo+ID4gKwkJZXJy
ID0geGVfZ2d0dF9pbnNlcnRfYm9fYXQoZ2d0dCwgYm8sIGdndHRfZW5kLCBVNjRfTUFYLCBleGVj
KTsNCj4gPiArDQo+ID4gKwlyZXR1cm4gZXJyOw0KPiA+ICt9DQo+IA0KPiBbU2V2ZXJpdHk6IE1l
ZGl1bV0NCj4gQ2FuIHRoaXMgYmluZCBhIHN0b2xlbiBCTyBhYm92ZSB0aGUgUENJIEJBUjIgbWFw
cGFibGUgYXBlcnR1cmUgb24gcHJlLU1UTA0KPiBpbnRlZ3JhdGVkIEdQVXM/DQo+IA0KPiBXaGVu
IHhlX3R0bV9zdG9sZW5fY3B1X2FjY2Vzc19uZWVkc19nZ3R0KHhlKSBpcyB0cnVlLA0KPiB4ZV9i
b19jcmVhdGVfcGluX21hcF9hdF9hbGlnbmVkKCkgY2FsbHMgeGVfYm9fdm1hcCgpIC0+DQo+IF9f
eGVfdHRtX3N0b2xlbl9pb19tZW1fcmVzZXJ2ZV9zdG9sZW4oKSwgd2hpY2ggc2V0cw0KPiBtZW0t
PmJ1cy5vZmZzZXQgPSB4ZV9ib19nZ3R0X2FkZHIoYm8pICsgbWdyLT5pb19iYXNlIHdpdGggbm8g
QkFSMiBjaGVjay4NCj4gDQo+IElmIGZpcm13YXJlIG1hcHBlZCB0aGUgaW5pdGlhbCBmcmFtZWJ1
ZmZlciBhYm92ZSBCQVIyLCBvciB0aGUgZmFsbGJhY2sNCj4gW2dndHRfZW5kLCBVNjRfTUFYKSBs
YW5kcyB0aGVyZSwgdHRtX2JvX2lvcmVtYXAoKSBjYWxscyBpb3JlbWFwX3djKCkgcGFzdA0KPiBC
QVIyLiAgVGhhdCBlaXRoZXIgZmFpbHMgaW5pdGlhbCBmcmFtZWJ1ZmZlciB0YWtlb3ZlciBvciBt
YXBzIHBoeXNpY2FsIHNwYWNlDQo+IG91dHNpZGUgQkFSMiBhbmQgZXhwb3NlcyBpdCB0byBmYmRl
di4NCj4gDQo+IFNob3VsZCB4ZV9ib19nZ3R0X2luc2VydF9hdCgpIGNhcCB0aGUgR0dUVCBwbGFj
ZW1lbnQgdG8gdGhlIEJBUjIgbGVuZ3RoDQo+IHdoZW4gWEVfQk9fRkxBR19TVE9MRU4gYW5kIHhl
X3R0bV9zdG9sZW5fY3B1X2FjY2Vzc19uZWVkc19nZ3R0KHhlKQ0KPiBhcHBseT8NCj4NCg0KIA0K
V2lsbCBiZSBmaXhlZCBpbiB0aGUgbmV4dCByZXZpc2lvbiBvZiAiZHJtL3hlOiBMZXQgY2FsbGVy
cyBwaWNrIHRoZSBHR1RUIGFkZHJlc3Mgb2YgYSBmaXhlZCBCTyI6IGZvciBhIHN0b2xlbiBCTyB0
aGF0IHRoZSBDUFUgYWNjZXNzZXMgdGhyb3VnaCB0aGUgR0dUVCBhcGVydHVyZSwgdGhlIGJpbmRp
bmcgaXMgbGltaXRlZCB0byB0aGUgQkFSIDIgbGVuZ3RoLg0KDQpSZWdhcmRzLA0KU3VyYWogS2Fu
ZHBhbA0KDQo+IC0tDQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC8yMDI2MTIyMzA5Mzk0Ny4yMzgxMjk3LQ0KPiAxLXN1cmFqLmthbmRwYWxAaW50
ZWwuY29tP3BhcnQ9Mw0K
