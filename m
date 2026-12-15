Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340301;
	b=nj2sRFOinA3TK0SO0fS5GajyTAGhNcQe5EfXpd2QxQGlqdTjY/KPXeyU4VFfvD471c0W
	 mKVcZ6x4XsPLKiY/OGrXA6x/I/6aMwCA+ZTZRNrsDyIe8FeRBbrpvJgyB9Y62HqIMyFxk
	 R439oOyoQEtPYzu1wBQEMQ4eU7XKEiX/+aONoaGTsls3NPhMi2J+GXc3I60BA4mhhH6ne
	 BxI7AR7G0Hb51wycmq37HbC4ogUnFP43jKKwmhJ9pHSgMg6+tg6kkko74QZ6JxelzJv0j
	 vQBK36QJ3y0L4xsGcruHyTP+RkFItIfcnukpl2X5Jpb/+tcD1EyBYuAj5TPn99rp1GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340301;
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
	bh=1TT1cPjd62IyXBAFLHTtDYNzsEXX/mTnbFKJQLvsP40=;
	b=mFZdYfJ0U4s0GXjPs3q1xR7lBa7fHsSbfJNgK1Ab8Jokz7o7c5bQZ3GAchbDWK6++1sM
	 r2vRZAhc+/pDmQkd+vs7suLiRHmMOpKKrHRBqw2ZAqIYKxBOFHwVzXbyzXpP/MD9R3Hht
	 yYMrAYiq7rk+Xqqak+yrW7rCXu4JmPlLCe+7H96D8Y2ViSMru6Emy/xcr92Q8Ar/2inWB
	 PptqHhIjRGtY3e+bV2Q6xr7lpq1gbhtXac+NjWU1ILO+qlVYmpsRF+jbjeQqohBhX00Bg
	 +ZuV2QDfynhiqA84yJ7S+x3+36xTPNTxlv6aoXQWJdG3y0Ih2zsCGvELJv+bGf8JYRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oo0AaQmE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACDE606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 13:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oo0AaQmE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797340301; x=1828876301;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=1TT1cPjd62IyXBAFLHTtDYNzsEXX/mTnbFKJQLvsP40=;
  b=Oo0AaQmEK9ChJOnigXTH8GiFyw/uSJiZyjFZi4SJILYcZVh+ziL8HQEx
   VzsJaL1TvjQ1QZ7wb8sQe2vVD271iqBkelaZ7iA2Lkh7qU9ZEwyKCDPYl
   H4/UgQ4ACYm+SRU1zUH4F9TvcbHWusK1H0HKJDM2rcX++0k0XfkQDrnwd
   yqK8J2n2fI7Ovs8yaNhqnB9vmscXmgYRVp/rAiYLImfn34O+gFd0V1vlR
   eREerPN3nhxrOf9BNeSC78341OuvgtWcu6KNKGr3v5e3INXHa1NBPJx/e
   UyfBhg55kykOLuIl41ymD6Rzn18t373MlcBe10UjFjGpHAQHsInWl+Pe2
   g==;
X-CSE-ConnectionGUID: l+7hm1lMSW29WlifaQXNuQ==
X-CSE-MsgGUID: 3vVRjAdjTLuVVYOIWk6oZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6391243"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6391243"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:11:41 -0800
X-CSE-ConnectionGUID: USEfYxVlRAiDX1AWgoInbg==
X-CSE-MsgGUID: qZD0+70QT/K5kbquch2u8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17660454"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:11:41 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:11:40 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 05:11:39 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.59)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:11:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MyMA2+yTJhqLYo02VGZC/Ymw/3oAVN6hbb7WxxHMP0F006O3gzB+E8elLUdSWl2ps54obLUIOdTSSI836wV2oZTJaW7qhawdBWxFAsrDR6GLrYaSuGkq7a4d6JA/mQPLjXgn3DAwVYbRm0wyMWYJDe7kk7kcCPjmTp0lN9ewxmnYD3O67rA+h+qD6oFyfk/dR/9Z5T0sDKn3hZSwLpFLO1OgQLR0DHLU3pcFmrtZgKEDPm7NwUwKt8efJ2ZnZM1BHcGbRxaxMsyuMVfe4/xWkF8RjqrJywMsl9JHsz0QB+dodUWxXpiVs38fDDrpCvQ64rPQhjQoTrkd4g49Odq94w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1TT1cPjd62IyXBAFLHTtDYNzsEXX/mTnbFKJQLvsP40=;
 b=NfF4L11Z85iXuoSKXYxbTiGB23gHvMYc03A0bnJ01POr4Y444gU+2uKVjfvRTR3sge9gUckK2+XJ6eCB7zT2ZhLPtvSZH5VjU8lxXqhRzdpOeenbXyoRCDz2XQitzsNGbpX5O20/amMVHb4GXAWUfqJUxiSOQjO2kD5im9EGjSfL6oOH9bNvsgd58FZGy+8qHTC6nT8TR814MUYa4WIdqBWJKyieNM2cR26couecilfmH0zA5ker6ObfzYG1bx7Dj7tgr9MO9kSxYhPqEYxfed8mSIVgaV9ObZ4GcexwoyrByFrPSY+Cdg3re0+TG7HUZyUDoBM6SslRC+yf6Qk+oA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by SA3PR11MB9487.namprd11.prod.outlook.com
 (2603:10b6:806:47e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 13:11:28 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 13:11:28 +0000
Message-ID: <bcc8f410-47e8-4dba-9cee-f332e9220e8d@intel.com>
Date: Tue, 15 Dec 2026 18:41:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 12/18] drm/i915/pipelock: Turn PSR, panel replay and
 LOBF off on pipelocked CRTCs
To: <sashiko-reviews@lists.linux.dev>, Suraj Kandpal
	<suraj.kandpal@intel.com>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-13-suraj.kandpal@intel.com>
 <sashiko-outbox-269936@kernel.org>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <sashiko-outbox-269936@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0069.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::13) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|SA3PR11MB9487:EE_
X-MS-Office365-Filtering-Correlation-Id: bd7a2c57-73fd-44f5-6fb8-08df5aacedcc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|5023799004|4143699003|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: PWvP0SAKQCde6egqBbTTf+uYnxt9+sdhLA04jo8WilvHWq9Rh2ocy32j5ufDJ6Pv3iNMqCvvDZmlxl/uoO+vMI5pPAECWt2q/VaKwwC4OBmg79wxhRvH7PyU0XU1yPsFgGAkTowgkqG3U6MkcNTBxmBjCYyGg835yAzpxty1O9bJBB0igdnk2kxwic3WvNQqD+0wIDL0nBZNJcN0aPA4H7O6IK0M7lsQj1D1U/buApOasgI28KP78P9Blglr/2Qx3CuHloEIruxCT154biozYMy8UbIDR4scWX0pgQg6qQRhQz+KsVV9SGnIEkmvqnQwAJ5MXi3RB41WktH/X7wiKsttp2F7Hs55qsXIcbqwOGcUPkXdx0OBkwzKwQgIYU9qzexwzDNbVAnZpL9F8UcSZKRu3cp4lyNfeuJRDWQLxcmeZ/lWT5LwPJHtGghYoiqp9sHV8VCP5qkDujEt1Wg4ZMhC3IfXJ8MeFdgKhH1AkWFHyvlDLTPGeDtBLDXFI1N3hKqvscPnSuZHSsisCKT+WcDDYouiIv53G7gtHccCYlNZFNPjys1exMeou05TVEyafNIlnvDO7M2GVSHCdelaHZH5wMqkOBaJNJFgayMhbJ52brZRVSi7cCpbAVuBYyWM
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB148960.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(5023799004)(4143699003)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bzNvYi9MMUFKMnVNS3dKSXlFZFRyd0RrUld1TG9JaXhTTXFEN1ErMmd5UHZz?=
 =?utf-8?B?cGhkd3lJZTRUNHNSNENRaTlacnhKSU5pc0R5Q3JGc2FKbjc4SnRjZVVENzJC?=
 =?utf-8?B?L1JlRllhdVNrSzQrRWVtbnlRSWhINGw5WmMyU0o4UXpaVlVmNi9OS3lVcG5z?=
 =?utf-8?B?WnloSjE5YklMREVvVjgxbkRPcnk3RzB0SllqYmFNUzFKTnZxVXJyaHR3VDJ6?=
 =?utf-8?B?NWlrMC9ndE13SWF0K2JPWGRPNWJxZ3lRcDBQOUllY3BIS1VORDc0THlUM3M4?=
 =?utf-8?B?RElQZ3RRVFFEQjY5YUJITSttbGlFSXlGOXJ5WmducWx3YlcvU2Rxd1YvY2Vw?=
 =?utf-8?B?eDl2SmFTbXZ2VHY4QTlYUzhFM3UzTEluNkloSFpzUnVhSEdOc016ZXpEUy9k?=
 =?utf-8?B?OEtrSS9ZYjlwb0s0UGtmbzdvMVA4ejd4Yy9KcEp4N0dRV3oweXNOTTRUUzRo?=
 =?utf-8?B?OXZXUEZkRzF6Q056bkNUMmY5blNRd2dpb0w5dU9uUS8wd3M2V3R4cHFyMjZ1?=
 =?utf-8?B?djk5d0NtYkZJYkpzQjRlZ056TlY4dW1LM2liTEFTYUxQc0FGZ2VQYTlRaHN4?=
 =?utf-8?B?RzhxVmV6U1dxQkVpaUNlKzhYRVk3K1lSR1hOK25EQnVVYncvdzg2S3NFTlEw?=
 =?utf-8?B?aGdmVnRNbmpaaDRPYkJORGl3U1JramVuU3lhdENEV05GeUNKdUgrT1JVUmtM?=
 =?utf-8?B?WUZpYWZkQlRWc2F4QjRIMG1BM3V1czY1NHZiRlpNUk9qVzkybWpoZy94bW5O?=
 =?utf-8?B?ZndFZ2JVQU9JTEVBY0JpeU90U0p0czM0MkRMQjB0ckZoSFZWRVNIT0w3KytT?=
 =?utf-8?B?cFVxZm91TUI0d05yWlIyN3pweWVKMDhYbFdvQWNLdHUrd25lYlVVODI3bVlI?=
 =?utf-8?B?TGN3QlBqM0s5VkxUVUpvbk9VQllneUNYcGRiMm9TMm4rbWl0c1ZnNGd2Rjdy?=
 =?utf-8?B?cHpHK0hJNzQxK0N5djdTK3JHTXQvdEpZM1kydmk0VmpaZ2duNnRSdFQ3NU81?=
 =?utf-8?B?aFA5VWhkMExmVVpEVmtKSkdCRnpPU0R2TjU4K1ozbTdkM08ra3h6NzN5S3Fu?=
 =?utf-8?B?bENDMUJHWCtFZmY4dTlmeVpoc2pNdVZiZklneVRsK2NLSGlMTFlNMDk2UjQv?=
 =?utf-8?B?ZXdhbC8zT0l4Tm5acWY5VFdIN1lveiszeFVpc3REQW1qRDRZdHpZbS92Zmxm?=
 =?utf-8?B?YWFKNURVZm8ydE80Vm4rR09KMjhQdVdxakxCRW5QNzExRllLQ0JCaXVqQkpt?=
 =?utf-8?B?TVdnemg2NWk3N21uVTVaUWJNNHI5c1FrOTdBZmt4ZjVkOU9qOE5OaGZFQUlr?=
 =?utf-8?B?bTR0aTRUZEVxRU9YYTJKQVplQWwwaW9qYzVLSFBMMDNDK2RLN1FwRk9Tbklo?=
 =?utf-8?B?cjhYOVM3cTVha3pLcTFzQjFWNlpKU29XWFkyaWNiSGI1ekZNazh1K0RWRlhN?=
 =?utf-8?B?Qmxob2pscTU2dHJHRXJpTkpEdXFMSzIwS2g2bnc2WlExNGFLQWlVL0hKZ0lN?=
 =?utf-8?B?aG9zTEJTVDdzR3A4c3o3c2UvQjdPU2V5T2l5YkNQV0Q5dkJwdXFzVHJyQUlH?=
 =?utf-8?B?MVhJUTZ0eXR1RWd0NmhSNzZBbm0zMEsvS3JMd0tZbEV4SmlyMlpieU5BUWxJ?=
 =?utf-8?B?K2NOcmhGcVBReE1SNysrY2JaOHZSZkJaaWM1RjRleUtZYTZ2RE53RjhxejQ2?=
 =?utf-8?B?NEZuUzh2NkJubm5ULzJkaVFtUmsrWkIvMDZSWEQwcVEzSkx2RmlYeU1PUG9h?=
 =?utf-8?B?R2h4TEx1TDN2cWovTU93bFNIeG9LZ1BraEVGcURFdjJWeEZjNDE2TCtWZzNB?=
 =?utf-8?B?V3c1R1NPTk5laHJJUXVYdEpjZ2V3K3g3bjNKN2M0WGVmenkzOStKRkUrRnpT?=
 =?utf-8?B?Z3BVTVBvbjFTeWVVQTZjeDhtQTNvS2RFVDV2SVRRRlQ4b2NPNkp0RG1lYUFM?=
 =?utf-8?B?SXZOYktJU1hMbGl2QmlQUnZOVG5wTzhHRFNEemlCVG1Od2w5bVVESkEvKy9n?=
 =?utf-8?B?dnN2VDJsU1FRZkkrTTFSS0ZwRVU2RVJIbXJDWGpYa25qMnRkeVBIckFsTzBG?=
 =?utf-8?B?bk0rN1hNTXZ1VURTRXVGSVNJeFpqek9IVk1KUXNoRXlEMUFzaUsxR0pCaXgr?=
 =?utf-8?B?WmFRNGdJbFQ0VHJ6WUxzeFBEYTFhcklPbFZmaDdEVHlPYXB3Tzlob3ZCUzF5?=
 =?utf-8?B?M2MwUWtvYjVTbDVRcWUvYVFpZmlzSGVXcUZ3UWJSdW11TnA1Z1c5SzE3c0ZM?=
 =?utf-8?B?dFFTQm9FSWZaaGFTWjNwVEdpK25aeTFneTNLWi94KzViRVlpelhwbWZzVHcy?=
 =?utf-8?B?SEVQMkZZMjFCZmlhTmxrM2RDRGVKSkFOeVQ0VC9rLzYwVFNYOEZnYms3ak5s?=
 =?utf-8?Q?7uSGx17LHgcsgk5k=3D?=
X-Exchange-RoutingPolicyChecked: POGvsBY4yf69NfK0IVX9aSC1z6J+rcqegTUdunpLTPBv9pEXxQe/6urndGiXnRnFrRvulCoNjKkpomjvBpe3NZGj+ioBq4lPnNafu0sYJaWstbpWpFu6Myfv4xKmgazZzJljVIUDvIm5PMG2A8Re98jyb34KYUJcJf2QEyC/jOcT4iPnQ5fDtQDV7BRmN9PenboUbHCyuoXD9roW6HDXKV5x3aEPIHAmKHgggM35coFRblPMVAfjoyIs4nLp3OcgGtExsNjra967clLYxqYUqDJ4ZHgmeJUlgGtiLpf02dIjwQ79dgOpNiGa/+XpSi1FextdIFHMEl/LLDj4xqc+tA==
X-MS-Exchange-CrossTenant-Network-Message-Id: bd7a2c57-73fd-44f5-6fb8-08df5aacedcc
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:11:28.1059
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sH+E9nKMVz6KBc0LKoCstJz4ayiDGFqsdgPopfF39sDevWTN0HRqu2G2IfJZWca29aV4+yZ/qR3rSL1ui0T9+8DI6iCHy+Td/wPdcyVTQao=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB9487
X-OriginatorOrg: intel.com


On 12/15/2026 9:09 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/i915: stale DP_SDP_VSC state left after late PSR/PR
>    disable
> --
>
> commit f64113d252ae0555f9856f73aa9898b385b46587
> Author: Suraj Kandpal <suraj.kandpal@intel.com>
>
> drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked CRTCs
>
> This commit adds an intel_pipelock_enabled() helper and uses it to disable
> PSR, panel replay, and LOBF during late config on pipelocked CRTCs.
>
>> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
>> index 6c68d63a2c550..dd660cee387ab 100644
>> --- a/drivers/gpu/drm/i915/display/intel_psr.c
>> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> [ ... ]
>
>> @@ -4727,6 +4728,16 @@ void intel_psr_compute_config_late(struct intel_dp *intel_dp,
>>   	int vblank = intel_crtc_vblank_length(crtc_state);
>>   	int wake_lines;
>>   
>> +	if (intel_pipelock_enabled(crtc_state) &&
>> +	    (crtc_state->has_psr || crtc_state->has_panel_replay)) {
>> +		drm_dbg_kms(display->drm, "PSR condition failed: Tiled display with pipelock\n");
>> +		crtc_state->has_psr = false;
>> +		crtc_state->has_panel_replay = false;
>> +		crtc_state->has_sel_update = false;
>> +		crtc_state->enable_psr2_su_region_et = false;
>> +		crtc_state->enable_psr2_sel_fetch = false;
>> +	}
>> +
>>   	if (intel_psr_needs_alpm_aux_less(intel_dp, crtc_state))
>>   		wake_lines = crtc_state->alpm_state.aux_less_wake_lines;
>>   	else if (intel_psr_needs_alpm(intel_dp, crtc_state))
> [Severity: Medium]
> Does clearing has_panel_replay here leave DP_SDP_VSC enabled in
> crtc_state->infoframes.enable with a stale Panel Replay VSC SDP?
>
> During intel_dp_compute_config(), intel_psr_compute_config() runs before
> intel_dp_compute_vsc_sdp().  On a Panel-Replay-capable DP SST tiled display,
> that enables DP_SDP_VSC with a Panel Replay VSC header (revision 0x6, or 0x7
> with VSC colorimetry) before late config turns Panel Replay off.
>
> At modeset enable, intel_dp_set_infoframes() clears VIDEO_DIP_ENABLE_VSC_HSW
> but then calls intel_write_dp_sdp() for DP_SDP_VSC.  Because DP_SDP_VSC is
> still set in infoframes.enable, hsw_write_infoframe() re-enables it and
> transmits the stale Panel Replay VSC SDP while Panel Replay is disabled.
>
> Clearing DP_SDP_VSC or recomputing the VSC SDP after turning Panel Replay off
> would avoid programming stale SDP state.

This is not specific to pipelock.

The VSC SDP goes stale whenever intel_psr_compute_config_late() turns 
PSR/PR off.

I am working on a fix to compute the VSC SDP in the late config instead, 
which takes care of this case as well:
https://patchwork.freedesktop.org/patch/780007/?series=181589&rev=1

Regards,

Ankit

>
