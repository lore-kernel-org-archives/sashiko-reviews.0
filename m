Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226320;
	b=loo6+xla2lBiGXmlVzPn/PB5fKnPo1DOgox0pvDlMdezHSuWA2C536GRNtvY8dn+uQQf
	 5qfrsfLyYy9x76/lnzb5szKaeU5eN7TJTsdSzKDHNc0M0vIlyUXyQD6k0V3brz4wD4C38
	 XBz9DZ5gRXSRF0GGNVVjeLvH3TagblSQm/4bNS4AbTlt3zpOw8FCX8FhOnBr6NxBobadE
	 aLFNKzl6DQQV2aYdnBf0ns9p47e533C7n8Aqrn5SynfG3wzRbw42DJayOOGU1G19m8Y62
	 MQpJaBeCu3FpcfSF9fbPVa45kBQGm/nsWtuYHTMZsYUVSXAEKwMq5u5tbYOOvIHUerg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226320;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=A9Uh6ShjXCzxGf58UcOCo5ipMfL7CfWwu7bMpD3Up0k=;
	b=MPfnKvPpIoFvKSxjW1qSKmt3SSO6R+jLn3c0FZdQjZo2ZADrkA9yspPGySiVH8I0vXLN
	 2RIllb4Puk+kxkUTHaE8CkMES3LrnqSpqwV3tastc/YJGHNOEVNWTJuShkje6wS5CqWkX
	 OKL0fAvkyaLnv+vSf9RzfV784fGwBExx6Dkt6QldD1yw/PsNqqZvPo61LnxMUTmiW8IQu
	 EVoTLUzc+y114o7VDZCFJDu1Qw3q0CsAPJNhp0aw/CqhUIUlLu+1c1XqvvSptnMh3edBX
	 K9pyL6OUx0zWSJ9TfvQqAYtgdfZxm5mc9zWaPEEDU4emweZLQDpIOKTU5bUWAxwfhyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BquMPktV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02946606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 05:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02946606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BquMPktV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797226320; x=1828762320;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=A9Uh6ShjXCzxGf58UcOCo5ipMfL7CfWwu7bMpD3Up0k=;
  b=BquMPktVfSZ2lzGhGZ0ErT915dlaedufnuQAVnP0/4UeQm/hU7bG0Mft
   nE1BXNAdDrRBMJ0h0blUA1rKS5ofARU/U97erSWrB4LfOg5+uDAEyk4Mi
   kgb+h1YUtvpPo79sCvZhcMKmMEPP/WF5g27PAIUFYWUy1YtctXZKKiz9r
   OVvLfqO1ZMNzZL0Oj+YEM3rbOA7/qfoHQm1Mt1gEZQ+2to3ExAfvcAnA4
   otrhcvm0W6yqBMCnKVfQd/qxvyaayctZhMDIqweERUO+gMe5tM505ou1w
   5DSPxViOEeN3K/R1vPt6h+0vnjrvuol2LvbAe0Im4dQagIf1VltGn7nfP
   A==;
X-CSE-ConnectionGUID: Zu8JXB99Spu8gVq89pWHNQ==
X-CSE-MsgGUID: tsZyby2/S2q6o/neJs6TOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6234845"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6234845"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 21:31:59 -0800
X-CSE-ConnectionGUID: /Mkc+GWTROqfDBfbFL5QIw==
X-CSE-MsgGUID: sBVOzF5ZSJipOWVfqNRENw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16543893"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 21:31:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 21:31:58 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 21:31:58 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.58) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 21:31:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j8vEg03fdqDHo8h3B5uhp9ap+yvzZnLxPe2y67RCJ1V0ZCXYmtrwQYa9+P/yiZsjkzJqhH1K/2LIUMFdmfZqh9qLcN/IcYlb5mawXyC4L37SFKfGDl8usnAaf46xiey/pF8F/Vc3Cv1LtQ54YvH0xqVO2GSMifENKcqt11kbYcRKLBTIMbe7PPicVVyMW8qNiqoAkDxFFTHZWT71TZcNdccxAjg9/JCJNiB5NQsMKp5jniZOi5g0UpAfqLtww35+6pvgQPuSlIb2rfPpIW3RC4bkwayvycDOcYXoKn+vXVilmXamI37d3WaWtX26Csm1v1qBJY+rhTDOXTzcp4rlYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A9Uh6ShjXCzxGf58UcOCo5ipMfL7CfWwu7bMpD3Up0k=;
 b=NTFGbb9+YZNiiy0p6gtanxdJmEVARoXCY/wtsW3P/00DBDuQ3Rf7kZkTNwlvSJjrqKv/3QpCiymQqHybLIXQtxCw3+lP+vG09MKjL8N/3Cs+NUrp1mQgMlC7w6x++YaVIW9v3lExbpPuOvFNLICio38lN8m1p2U+UQKFVw9/MNt9zhUg1va52GOYCzqcLKSJHTiJwcnWCpHr4+CoUPDHHBilsMFLpiqZ4GDzP2IiXkemJMobitLuodavnV7/KEfQJkgPYkhPm0l9se/MRUNrbRA+kAVs/muR1MY7yKv/o5Hh+vUXbhPIXlcRfDn0QM77z0UzbCyVy/qqkBRUtlj3/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28) by SJ1PR11MB6179.namprd11.prod.outlook.com
 (2603:10b6:a03:45a::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 05:31:55 +0000
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9]) by PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9%8]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 05:31:55 +0000
Message-ID: <a5e2d753-c22c-4ad6-b1ae-d11576f2abf7@intel.com>
Date: Mon, 14 Dec 2026 11:01:48 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/6] drm/xe/oa: Restore the exec queue's own preempt
 timeout and timeslice
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-10-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-261030@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-261030@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0221.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f3::11) To PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PPF67C992ECC:EE_|SJ1PR11MB6179:EE_
X-MS-Office365-Filtering-Correlation-Id: e60946e6-682d-4265-82a8-08df59a390e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261022075727099003|261102123227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: oydEqio0efbA+K1YES1Qxokt5jSqauGwA14Yj063VXIKTyW0B9Muo20h7b84r1H62F2QYzCg8T53jVagg+ArCT24bT8q6j60NGnUm9piDNRsTJ3cfqsOi4rqpTUJj3da81Eg3G/r6UY6/zabt++vOv5KRit8KCVa5SIUvs9ydXcgose8dLd5Ge+rR5NNosMmUvRqYxdt+QVrq3SKOpDPKBpfPf/Prd1khZSmJS3JNxjYJuxuIGozcQTEjcPb3fRWChauwz6nxRZJT/2g5sWL0TxvpSLVI2JIR6VoWBax5qbFKxjwg2kelO+aio0F4ArTQaHRxU1H6YUgWuA47qMJeONB2j0RywmTWWrhFWRsBXZ9CO8diV9F1vJg/Z1v3RJcRhYP5sHxtzi2SpI61wmYMyKqz1o87AeVj2aJqGFwuLVn0lCO1DFkcJaCNfqj68SYvlReXCB0g3bq6oYAWlvGMe3tL52r9LlPRB4/b9pMSIqdleIk61/3wPjibvrWoN9iRiHyO/K5LmqPOTp0usoDDQDzYNj7FIqe6zWQzDtIwkDZlS9rODuBLHFUy7171e16Vb2V5jlQRw5lXP8lLa0gfnosQM8hDoT3A0V6/K6IwEHVJM1WjMTZKXYo9/cQGRC32dnoKbj9qqzSV/uhk99+KfvWJpRh5+By2axRjzbnHfk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF67C992ECC.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261022075727099003)(261102123227099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cEhDTldrSWNkUUo0a0lWV2ZVM2dkakd0R2tGQ0VvdmU2a0tBa3puNkdLd3o3?=
 =?utf-8?B?dVRsd25LTHJUT2dVb3FRMVJiTWI1cTFkdlBYZXJlbUZKUDUwc1RmV3dMSEg3?=
 =?utf-8?B?ZG5hUGtNVWkyQ3pFUHNpakd3WTFLSSsvTm5LaFJ1YVBEWjIwRjFBYmtqbUpw?=
 =?utf-8?B?VjUvM2MvWUJ6Nk5iMndiME5HckpmQmFiMElWZ3Vxd05oMmZwbFNoWGc4N0xJ?=
 =?utf-8?B?dXZ1OVpFTmI3bC9ZeTlvcWV2UnE0NGFHQXZkVGl1Vi9XYlJaU0xUaFVyZlN4?=
 =?utf-8?B?Q0hiZHhGeWVGcWtISm9GSkUyTzRkQ3g0YmdubmJSNnJGb1Y2Vkw4d1kxUUFK?=
 =?utf-8?B?MzU5M0VJL2drYzBMV2xMYmIxNURLZktrMWdvOHlRMDBwVXEvUmxRL2l0Y3Yw?=
 =?utf-8?B?TlE5Yi94bDFJOXljSm91Wmhqc0U2NVhSa1FYNUxMZGlEVXpkY2VLck9aVEZM?=
 =?utf-8?B?TlM3bThCcml4N2Iya3NzS2RLTEl5UGExWXErV00vR1JuSjc2RHMzRW5HRk9I?=
 =?utf-8?B?SkJ5M2pBbnZwdnYyb0UzK2lIVGJlQm9qWHdrUWd2eFdlNk9iR0dkeVZtR05H?=
 =?utf-8?B?dEtsSjhTSnBuQ0x1VTdXT0I5bktSUGRwQ0JSR0V6N2ZrdWhhVFpFZFBSWVQ4?=
 =?utf-8?B?ODFJK09UZ3dkZGQ5bUxYakFzK0twdFZId3N1WG1iMjJQbDI5YmZKZTNQeUVv?=
 =?utf-8?B?TkdZN052VXJFcklFRTMxMHJXTUtPRWVkdlgrV251OWd4Z0ttWCtkdXZFLzNo?=
 =?utf-8?B?cTNuRE5lL0EvRzAxOEtVSkZSci9EVDJGUkw5UjB3TXhORU92MThJaGx4N09M?=
 =?utf-8?B?SXhoOVJVeGFUTFpBMlJpVkt5Q29kellhWkpUSHUrQWN5MExiWlhPQUpsNEJM?=
 =?utf-8?B?R1ZtVEgrNEtyMFZlT2dVME9zRHhCeWt6TXp6MjFJL3dINHk0QUx1WlFVMHFK?=
 =?utf-8?B?bmQ5U1BKM09jRytyUG1neHl1aVIwc2dxWUw2VE9hdWFDOTlJdk5ZZnE4KzMr?=
 =?utf-8?B?WEczWWttSzlRd3ArR3RBM2t4YXZsWTlKQ2hKVUZ2QW10L3hrOWErNEc1cHNz?=
 =?utf-8?B?dU5CRXpyWHJsNDk4MEYweXJZNUpkeVN3STBtOG1OSHFKVmZJR0p3ZkxuZjhw?=
 =?utf-8?B?R1ZWejNqZVhhZVAvRjFuaGVsdGlxZlNzWkgyQ3N2ek5qL1ZadDhDUDJaRmo0?=
 =?utf-8?B?L2xFK1pheUJRTDFYQUVWMHRZM3lZb3NsWHJtdHpOQ3NScUtPby9hbk5CNnBn?=
 =?utf-8?B?WGhNWUhYbU92aHVqMGhsQjgyUVJEQldmdTFhTittV0ptSzZpMGVtYkhLNkJH?=
 =?utf-8?B?b0ZWQkwrUWZuZ0lBa1psd3dEQ3dqanFWZy9udG1lR1liQnRVK2RLaGwxVkJH?=
 =?utf-8?B?TVUwVXlYV3UzTlRoNmY2SjIyRFc0WW42NTI3ZitSRTg1c2QrWmFNNVY3VlVJ?=
 =?utf-8?B?OTNjcmUzL1l4UGFNZ1ZGd3BjUVFyL3Bkd1JlQUpLY29mdnRRZXFhUHpibGZ2?=
 =?utf-8?B?TW1SaTVHNVpDQUVTOU1MNjZhb0l2azVldk5oYU5lVHFJeGVQQ01jMjF0Z3dE?=
 =?utf-8?B?QUhYbUtzMVkrK3FMTFFWWkc2c0xlRWRIQ3VLR3dVdng5WStuaUFGVy94YjNX?=
 =?utf-8?B?eXN4MlU4UUxPWEl4dXdPWkordDNqbTQ5THhrb05TcUVUWTloTXJhTm5ZckN5?=
 =?utf-8?B?Q3V2aXpnbEhCTjN4bm5IY3lxT0hWWlJ6TUV6L1paeWYyMUMyRHhlK2ppdUxl?=
 =?utf-8?B?SE9SeHBVZzVTdVVxeHZkdGZvek1CSVF5QnZrMlpUN2lCTm01RWUrZUdQeVJa?=
 =?utf-8?B?VGxhTTBDSk03L3BFZE9zMlY1V2NKdmlhOER0U2NXT1R3STJCMFkyaEQwTDY1?=
 =?utf-8?B?QUNpb3dOSUpCclVheXltYVRqYUZBc053MUt5SGhlWFVadTg5SFVFakxIbEF0?=
 =?utf-8?B?c0RWcFBFQlJ5S3BJR2Q5NG1xNFBoWW9VRkNLMkpXRHV0SS83elJTY3Z0VjlT?=
 =?utf-8?B?WWQrcEVrK3h1SHcrNGk5NmVydktrSTFJUzdhVGVIUVVLb3dUZmE0azRiZ2lO?=
 =?utf-8?B?YXhBMW1nWE1PMzNlRW01c3F1SmhDRElOTkRiOGM4M2hUVGZzUGRFQTFXeVVJ?=
 =?utf-8?B?NnUweXZOWUMwQlZROG1RaEIyK1BmTlBNaXYra0VvNVo2bER1OGliMVdkRklM?=
 =?utf-8?B?SFdGaEkzNzE4Tmw4R0NBTXBsM0RVUHJTS1Q3ZGF3bFE3Mi9BNGllTFVES0N1?=
 =?utf-8?B?M0pHMWdoM2YvSzZnbUxFcUc2Rkw2TktUc2xZM3ZZWFcybjVVT2QrRUNtcHdy?=
 =?utf-8?B?SlQvaXNIR01hSmE3dlV0NWVZaTIyMk5FNUVPU0JDOTNESU5MRnAyaG1YbnIr?=
 =?utf-8?Q?3ZEdjOl+v+nydaxA=3D?=
X-Exchange-RoutingPolicyChecked: HnzPR+13qzRhAPNyDwN/uE+3dM0CIV7Az7rh+zunVHE+lUXuT28R7qE6fb2aTLETe/yNk1St42YLslLFI/bQKGjKuwTJvQ9XkRj43nV0/zKkPEZhGUkw6AUPyFoVIuPGURABkmrMoWwkBNky120V17Rr4/PLSoPZ6qjsfls4pe+cLNLB4mrLbAyHb7lagfWzXIch1GSyINB9MdGKmxAXAF2dPJI5dZcoGBcc9EIkMwWTVCOJF335K5/JJsxIenNXRLjPKP/NQJNZkCt6sckmnqqV934K/M4f3w/7If+UU9HZVcSB6UlqynNMdX0PCKVab7XZrIFI0EhheTzF9dkg4A==
X-MS-Exchange-CrossTenant-Network-Message-Id: e60946e6-682d-4265-82a8-08df59a390e7
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF67C992ECC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 05:31:55.7096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ppvLynwRVOmvR8DPUWM//2fopg5/Omx0xDdKr2oRoknLouuC/UMUV42TMQUigmq6hEZpZVYf/byg3GX1cm7aO0M2CHPZLVOZ0No+Rc72dGc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6179
X-OriginatorOrg: intel.com



On 10-12-2026 17:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe/oa: xe_oa_disable_preempt_timeslice() clobbers saved
>   values with 0
> - [Low] drm/xe/oa: missing Fixes trailer referencing commit 406d058dc323
> --
>
> commit a08267973facf151a3229a9ddc598d45bd66a915
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
>> drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice
>>
>> When an OA stream with DRM_XE_OA_PROPERTY_NO_PREEMPT is disabled, the
>> exec queue's timeslice and preempt timeout are restored from the engine
>> class. A non-LR exec queue has its preempt timeout clamped below its job
>> timeout at creation, so this overwrites the clamped value and lets the
>> context hold off other queues' jobs until their TDR fires.
>>
>> Save the exec queue's own values before disabling preemption and
>> timeslicing, and restore those instead.
>>
>> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> [Severity: Low]
> This fixes a bug introduced by commit 406d058dc323 ("drm/xe/oa/uapi: Allow
> preemption to be disabled on the stream exec queue").  Should this include:
>
>   Fixes: 406d058dc323 ("drm/xe/oa/uapi: Allow preemption to be disabled on the stream exec queue")
>
>> diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
>> index 2b88f3fa210d9..5eaf6fb0ad725 100644
>> --- a/drivers/gpu/drm/xe/xe_oa.c
>> +++ b/drivers/gpu/drm/xe/xe_oa.c
> [ ... ]
>
>> @@ -1614,6 +1614,10 @@ static int xe_oa_disable_preempt_timeslice(struct xe_oa_stream *stream)
>>  	struct xe_exec_queue *q = stream->exec_q;
>>  	int ret;
>>  
>> +	/* Restore the queue's own values, which may differ from the engine class */
>> +	stream->saved_timeslice_us = q->sched_props.timeslice_us;
>> +	stream->saved_preempt_timeout_us = q->sched_props.preempt_timeout_us;
>> +
>>  	/* Setting values to 0 will disable timeslice and preempt_timeout */
>>  	ret = q->ops->set_timeslice(q, 0);
>>  	if (ret)
> [Severity: Medium]
> Can this overwrite saved_timeslice_us and saved_preempt_timeout_us with 0
> after a failed restore?
>
> If xe_oa_enable_preempt_timeslice() fails with -ENOMEM in GuC submission,
> q->sched_props stays 0, yet xe_oa_disable_locked() still clears
> stream->enabled.  The next enable ioctl then re-enters
> xe_oa_disable_preempt_timeslice() and saves 0 over the original values.
>
> Once clobbered, every later disable and stream close restores 0, leaving
> timeslicing or preemption permanently disabled on stream->exec_q.  Saving
> the queue's original values once in xe_oa_stream_init() would avoid
> overwriting them across retries.

Sounds sane, will fix in next rev.

>

