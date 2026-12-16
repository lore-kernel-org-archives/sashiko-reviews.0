Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797445440;
	b=5Sd12Y+AIB1yTNrUnGHly6wj/vP8sehMHoh+CD77ly3NLRUshb2tUetX9GvqLm9RPMPg
	 G+c/2pnbk4vZQSMlXH2toH1xNNnvjAvclHIm8T9rc/+ENXlnbDyAAI97Jm7LVuK/O8yos
	 4icWbp3RYxY9mi4A4i3vdc4Yc7M0EUwj9CfqxLwewLWmaU+EsDqNo4slKaDB3U+cl7DxH
	 McCUsv0+R+kHxBc85e2lunHPLJNOSPTWJ0ddi9k/POGtJTxylL8bcaYMTkjIxK+EZfTuQ
	 AqeBD/8WKpq0xMik9HK0fg/0S4lw/WZM3ZyHCojfmLbAAtmHcK8L22pP9aVpmGyNxmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445440;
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
	bh=tqhpGhQ+hlCqZbBoMJxq7LYGXqJKgzaXTpTN8HPFkSw=;
	b=mgqzhue/YRRNgfrL5MHELw/H5c1wbEhIJDGc5ZXqmGdmdKh7PX5rMF2XNpZGDLKRklHy
	 PYqH16DdxS88HByYdY9Y1ONxSc/y9spE5MeZmgB+bUxWAQE0E4dzIn6JyuYH2I8/Uckjn
	 PvtAhk2CAovzfD8L6Sz+PSo9sBjd58gXH92Mws1N1j9oAVEoGLgAVhK6yFB+ioqX9R36/
	 h1OgIJkA5LmieTgzlxdBVzEmJpCK54Vp/SGwj2srCkXQj04+0b3lJy3mukaJTk9A2v9jE
	 ZM9NbPFpvSKsXnZswMzrRkk0ZS16iPnUn3PdAk7TjLtK2ZCixbjGRiC9FUdBSVY1U0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MyG+PEDn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25089606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 18:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25089606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MyG+PEDn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797445441; x=1828981441;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=tqhpGhQ+hlCqZbBoMJxq7LYGXqJKgzaXTpTN8HPFkSw=;
  b=MyG+PEDnC+nMsF68ZGH95aCdZ1VyZQrIExeMNThs7KugJmJ3h9wjHtTE
   MVKolab8BTCK0GZz8X8PTsjWqI8moxuylsli4qTdzR5rpfZXP23x505X9
   9tqf0ii8tScyea3DQVJ63sH3P1TbqkWrRqzee/sO+SimSgKvbIvXg+m4h
   oyXOYrgu1oVajlrcPnGA2h4tlMDE8S68UdS92uM5s3DRE12a7K7pDoCgW
   AJLe3nVF206zB0kt0MF961Qsm31N6/j/KWdG8gfvQzOl2GY+WSIcXiE5X
   qH2CxQZywXMSg+HQbaljgJ3XRD/6MqCLlS8ceuZdsS+FVv4yKoleD/+iF
   w==;
X-CSE-ConnectionGUID: drREo5ulTKekWkajFScZNw==
X-CSE-MsgGUID: IsA1JOECQwCkW95EcykIkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6470758"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6470758"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:24:00 -0800
X-CSE-ConnectionGUID: xlf5mhELRuqHzYJBtkQ/5Q==
X-CSE-MsgGUID: yUzoIiKMQZ+321aWg8A3cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17938350"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:23:59 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:23:58 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:23:58 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.32) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:23:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OOAy9kQAttq0GDHja7+e/Burd0fsqO8/oOdrDWEROQb8c8T2L04JDUwEIVsqKkdgdfcQcQB/TBN2GO+YQn870+d6h4amOsYeWVW2gL5g75eguTlVgVNM2hX+GR1a64UT/swlNG/QLPAkduTg9Ug9M0ISKhi8oDh3d+vojgUELRBeqQn58Sd6duyGqlMOA45cZMZIHVGwtmo482TRft4Nml6JmtC6pCxzRbHOvsEP7pF3eWmPgYCTSdzGKap3Kcan+i8iJ5DfXpFb7XRv50nmwexkyDlbR6p0NrYwOxzCEUVDcppIHeoVlL0IhHYUWI/mfltL3WM+B5FqcS2da9RnGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tqhpGhQ+hlCqZbBoMJxq7LYGXqJKgzaXTpTN8HPFkSw=;
 b=AGUEY9CPH0F5ZvxZUTkeaAu0K6EgDw97HgU9dFy9IkqY24bIzeWol/uS0ndWTtzT0rp9/5DYL04W2TFSAuoyMn9TdMgElybPNQGkpypDKGq7sFNSXu2e/cT4dqHcNk83LyQpiBbyEk9I3EJWOOhZyHjSZoOQyYu48t+mdpXrN1V8ERxQQjYyZ1QpDOug+sKadcmK6jv1Z1x1aQZRTiIc6uRuakL9iwneTyuZ9nhjzIimRRjKyGAJsXfQfEYAYvmkZEyGwYNWHoAm1f7CzEpIJ62jgkE2nlc4mIaRv3JJ1jUPYk33iWAAECZUQwCkfPS7oTKQBDOBZciqJRHE/aPMyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by IA0PR11MB7791.namprd11.prod.outlook.com
 (2603:10b6:208:401::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 18:23:55 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 18:23:55 +0000
Message-ID: <52bcb312-c530-49b1-b75d-078b3cd19277@intel.com>
Date: Wed, 16 Dec 2026 23:53:49 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/hwmon: Enable fan support for CRI
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261210071917.1714588-1-karthik.poosa@intel.com>
 <sashiko-outbox-260412@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-260412@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0363.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:219::13) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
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
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|IA0PR11MB7791:EE_
X-MS-Office365-Filtering-Correlation-Id: ace33062-d594-4755-0700-08df5ba1be80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|4143699003|56012099006|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261022115727099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: JplnFIxfnSw1oWMzemIdAs8vTFFQrrfC6Z6f6V8+y5g/qaDAPvovQ58YZeV5UJZ1wiGFhlOtUDQarS4OKgTnEURe2YRBztCphG0afJo3rdzzXE/fexRhG1BGPNFjiA95z3o2jCFNeiOwlVniYcMEA1QtuU6RPDNdFFKZvfnmWFh5ydI12tT2zQGT01e1PthqbsM3TQeMINlw+tbGEoAIOh10Q0YfoBuDRBPbD2K+CbTX16gwoe+khZEPa0XCF/KoWVkgwM/JYOxvsKeb+2Jhhol/MXQfKmFWkE4+sHrrZbfh0OVi6MsrDUFIb7N9TvPa2GS3oqFhhw7hwX6cGJpbXkqVBVj6q3gBjKi0ou21/9sjg8CqZYWLDyBOyw7CBe5WpXMIPjZzssgtdfK76Fdskz0ZoEqOHgHxHBuPXV5HsRVZPfx3lADQN4OYlTZrIpYMUVlQtqIjrl5LmzeKrryqvSG0DMx4ga7LAC1ug1SguFHSDIlKDqSSwMVU4igbTDqSPfF/q0thQ90HwkCammRywhB/H06tQ4krRig2i3E0D5ZzBp9KzBkgc3xIKQkorUAeQe1p4MD5+C/jNIIiJsIf6BKVeu8yBSx2/3020t+NCjVWZJpxhgHfzOcXHblg0ZPh
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR11MB960200.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(4143699003)(56012099006)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022115727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGJmQVhDVWpVRkEzU21OcnN3RGxiV0VuVWkxVkdmWVF1S1dhS3l5RlArejh6?=
 =?utf-8?B?V2RWN0cwc0xJdS9yV2hHTDE1TjZPMmtudVJVUDZ3Yjg4YWc5L3prSW8wZlQ4?=
 =?utf-8?B?YU5IZ25aV1UvQ09VUldCQVpZSm93VGxjcm8wS0ZUZ3l2QUs3S1VoUlk4ZGQv?=
 =?utf-8?B?L0FqcDBWTStnTkNQQ2ZXZkdvZUNDZUFxazdCYU5rRFJibERNWFpPL093L0pH?=
 =?utf-8?B?ZTB5MmZZVXNxcHcvWDhFdHE0M1V3aUdnNFp1Rmt6Q0kvaDdQK2N3cFl2NjFn?=
 =?utf-8?B?eCtheE8yV0lCTDMwU0hrTC8vYzUyRWZKTm5EaFNqZFd1ZTFCd1lmcGc0aVZC?=
 =?utf-8?B?MytJSVV4OUlWYkF1SzlWbFZnV2cwUlBFY1daYVM0ZUJDbENSZGkrZGVQamtF?=
 =?utf-8?B?ckdBNVpkVkljYlVZS1NDRjhsd0tlRkNHd0MvL2h6R3Y1M3lJc0hxK0NxcW5y?=
 =?utf-8?B?WHBEellRbU1OaWZKT1VhZGx4T3lneU93SGRWbjNRZ0Z6K3hWVFlhSEV1dDMw?=
 =?utf-8?B?ZVRiWlJFQmVtVStpdUwvQTQ3cWtYVmhkQlpTSEtTY3JHUy9udUJoQmFrcUFh?=
 =?utf-8?B?R1lFb0dQMkpndnJXV3MyV3N3TENwM2l3Qy9xcTFmcStYaFBIWnRkRE9BdXJo?=
 =?utf-8?B?eVpFVUpaWE1JMVhtSDBjRGRDR1FKUmdUZDVZd29KbUhXMHFwYjlINitNM0w1?=
 =?utf-8?B?TW1sdjMwcTNWaC9XaG9XMjU0bDk0cW5FTjNzNjAzVXVrY1dBNHJxR1M4ODdX?=
 =?utf-8?B?Z0xJUDF4Sm9GakhabWQ3T2pDeFB2M0lpQzE3ZWZMNTBjSnIzV1czdGIxOXhZ?=
 =?utf-8?B?bytoR0dLcWFxOENRWmg5Q2VCRTRFbC9JbHFNMFNteWxTcW4yUGJzaitrZEpk?=
 =?utf-8?B?MXdXaWQ3OWpFZDdFZVZab1p3WjdqeHIxY2pCVWYvQU9YZWNDT005OTJKRmRJ?=
 =?utf-8?B?dStDcTZvUEdUTUNCTER3QjczVE52aEEyQSt4NnZlN3Jwejh1bEVGcjFpb1Rs?=
 =?utf-8?B?cUFLY3JPdFVvb3dHd1dSdTBzRVJTZ1gwTFRscFlGUFJGVnBtQTBBcENtSldq?=
 =?utf-8?B?L1F6SGZEQnY0V2JWTHg4ck5OU296cmhNcFJmYXVNb1QrUWNlNXVJU0VzTEJJ?=
 =?utf-8?B?Q0Y4OVpKM0YxaDlzZHpTd3E2L3F0Z2ErWjU5cXN3U1hweHB2Y0xFeTFDQTZO?=
 =?utf-8?B?SVlvTEFYT012bUpueU0wYWJRRzA3WXRLUldSdTk0RXpNZHRsL0xzR04yUjJO?=
 =?utf-8?B?WFJ1L3JTbSt0YjZWU3dYV0loUXZuc3VVUWlFdzBBQ1JiRU40aEdZZXAybHhu?=
 =?utf-8?B?YkFucW9kY2JCSTN0NDRxMUszNTVCazZMcXBVejNJSzl1Nms5dnlxSXZCUTd3?=
 =?utf-8?B?eGUyT1pqbUJtV2hjN1FObE0yUXBHR1Z4SDVGbDEyb1lDNjVIbVJQdjYzTGF4?=
 =?utf-8?B?NWgvdEVLMjB1ZTRWWEpEcDdvbU5jRU1jOWZPZUpodXJndVpHTFU4elVJYVZq?=
 =?utf-8?B?OG1EU2o5M0xQREkwbkNEeUsvVVhXekNSTXlEYURGU2gyTTROK2V6SG56d05Y?=
 =?utf-8?B?TW1zcThGZTVUci9nVzVMWURENExtdythQ09LOTlteDJIa1JUSDNaQml0a0I5?=
 =?utf-8?B?dGIxanM4YW52aEpPY1RFblhoazJIeW5JOGduZ05KSHIwdGtYZ291SnE1MUxp?=
 =?utf-8?B?SHRPRzlsbElTR05Sd0h6MFNXaDhjS2xvOVVnNGUzWWJRZGtDaDBEOVlQdDgy?=
 =?utf-8?B?T2hUZy9ndlNPZ1E2Ty9MYU1TTDBjbkJiYjYzd1E4WjkraEdzdHkwWHR6aE44?=
 =?utf-8?B?b2ZZa0h0Z2dyNmViaXdSSFV3cnpKZ1c0VnJ3VCtXZFd2b3JKaVRXRzR1SjMx?=
 =?utf-8?B?bkJRZllvRGNuSjVzRVlUa0lsaVptZTlDSC9HL3A4VysrdkJHdjBtNDZNVE5O?=
 =?utf-8?B?b2JYWE9jTGM5bTQ5cHM0QW8rbXQ4WWlQN0Q1eDI3YW1UdEZyUlNFM1AvWXdm?=
 =?utf-8?B?amRIRGxFNkJJaURHck9UMUZhZlJTVnY5bEFhVkxqSmlISUlzakRvcXRtc2hW?=
 =?utf-8?B?Z1lHTEhiL01VRjlWTzVzQXpjK0xTN09jaGwrMlppSXNaOVo4Nk9nODg2YnJi?=
 =?utf-8?B?OWZGVnNlSFlrMzFwbW5aZDRBWlM0cHhSY1JONEJ4ci9lWGp3elF2bU53ejlL?=
 =?utf-8?B?UHRMdFNFUGdCNUlLU1BXU1B4UzRKbnYySHUreDFMSlFDZnU0QWhXSThuVUNz?=
 =?utf-8?B?aVZRZ1EzSjUySTZZUFlGSXZaWkhseXZrNTRPSENMa0NhSFlJWEw4T0F4VTBr?=
 =?utf-8?B?UGQxQ0ZqUUg4cUh3YXpmMXkvcHhmM1liUWpYK0xVSC9LTmZ1OG55UT09?=
X-Exchange-RoutingPolicyChecked: cXYGP1awbsplni6XaOMRNkK/DTsRqZbrKJEMk8a4rikuyj0/46huPSWtVDwpVGJLbxcWY2BPDRxIZ4u6EAyFYMbssPxjxFTLYNnz9g+Mzqfjbp/ogWzj4e3YkhAN2GZZ5Qq+PCbDJOxzM4CMnOxGBq26nquXCl6SvKmsglM0zz/nMmbxob36386qrflwkV5PMGasPx2nyEi518yC5dHL7k4SkoCrRsmmL2oCzBxR+xMMp+nxIxY5Cem3Tb3JmUOjTGtCkFkvfMxxRD0sX9zu58YF6rua+FLKikbl7+L6KXEjpZHSeFnE+eTSu00BdhgGHTplqWPuiduD7mfrjhpa9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: ace33062-d594-4755-0700-08df5ba1be80
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:23:55.6833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vhSmPBuKw/Tw8/QHGnrUB5UXg4OIJo4Wt/WLYBgnhmTc1e3qezCAyWTTQM20FVxEJdVAzhq0lJGn2mLNZ5yc2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7791
X-OriginatorOrg: intel.com


On 10-12-2026 13:05, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] drm/xe/hwmon: hwmon_lock held across 20s wait_for_fw() on CRI
>    pwm read
> - [Medium] drm/xe/hwmon: commit message contradicts diff on SKU and fan
>    count checks
> - [Medium] drm/xe/hwmon: fan-control paths ungated on fanless CRI SKUs
> --
>
> commit 85208785b66816e1b171028dcf14461f8c8c267e
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/hwmon: Enable fan support for CRI
>
> This commit enables fan and fan control support for Crescent Island (CRI)
> by setting has_fan and has_fan_control on cri_desc, adding the CRI fan 3
> speed register, and routing CRI PWM reads through PMT.
>
>> Replace the explicit workstation SKU device ID check with a fan count
>> check, as only workstation SKUs are expected to report a fan count.
> [Severity: Medium]
> Does this sentence match the diff?  No workstation SKU device ID check is
> removed and no fan count check is added or changed by this patch
> (xe_hwmon_get_fan_enable_mask() already queried FSC_READ_NUM_FANS before
> this commit, and cri_desc sets has_fan and has_fan_control
> unconditionally).
>
> [ ... ]

This shall be removed. Those changes were part of previous version of 
this patch in fan control patch series, which was moved out

https://patchwork.freedesktop.org/patch/772338/?series=179435&rev=1

>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 5416eba404a6a..e1e150a66c34b 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> [ ... ]
>
>> @@ -2631,7 +2632,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
>>   
>>   	lockdep_assert_held(&hwmon->hwmon_lock);
>>   
>> -	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
>> +	if (!(hwmon->xe->info.platform == XE_BATTLEMAGE ||
>> +	      hwmon->xe->info.platform == XE_CRESCENTISLAND))
>>   		return -EOPNOTSUPP;
>>   
>>   	ret = xe_vsec_get_guid(hwmon->xe, &guid);
> [ ... ]
>
>> @@ -2682,6 +2684,7 @@ xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>>   	case hwmon_pwm_input:
>>   		switch (hwmon->xe->info.platform) {
>>   		case XE_BATTLEMAGE:
>> +		case XE_CRESCENTISLAND:
>>   			if (fi->pwm_enable_mode == XE_FAN_PWM_UNINITIALIZED)
>>   				ret = -ENODATA;
>>   			else
> [Severity: High]
> Can reading pwm[1-3] on CRI hold hwmon->hwmon_lock for up to 20 seconds?
>
> Unlike Battlemage, xe_pmt_telem_read() -> wait_for_fw() on
> XE_CRESCENTISLAND sleeps in msleep() for up to 20 seconds waiting for
> xe_sysctrl_is_oobmsm_fw_ready(), which happens while XE_LB_FW_OCODE is
> loading after resume or whenever that firmware failed to load.  Because
> pwm[1-3] is world-readable, an unprivileged user can stall all other hwmon
> accesses and block xe_hwmon_suspend() during system suspend or D3cold
> transitions.
>
> In addition, when wait_for_fw() times out or is interrupted,
> xe_pmt_telem_read() returns -ENODATA, which xe_hwmon_pwm_read() misreports
> as fan control mode not established.  Since xe_hwmon_get_pwm_from_pmt()
> touches no hwmon_lock-protected fields, hwmon->hwmon_lock can be dropped
> after checking fi->pwm_enable_mode and before calling into PMT.

BTW, 20 seconds time wait will be only during first time load with which 
is expected

https://patchwork.freedesktop.org/patch/781049/?series=181861&rev=1

I shall this though :

Since xe_hwmon_get_pwm_from_pmt()
touches no hwmon_lock-protected fields, hwmon->hwmon_lock can be dropped
after checking fi->pwm_enable_mode and before calling into PMT.

>> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
>> index 9622d7e5ff1c5..d6b575861ec3d 100644
>> --- a/drivers/gpu/drm/xe/xe_pci.c
>> +++ b/drivers/gpu/drm/xe/xe_pci.c
>> @@ -492,6 +492,8 @@ static const struct xe_device_desc cri_desc = {
>>   	.has_device_uid = true,
>>   	.has_driver_cper = true,
>>   	.has_drm_ras = true,
>> +	.has_fan = true,
>> +	.has_fan_control = true,
>>   	.has_flat_ccs = false,
>>   	.has_gsc_nvm = 1,
>>   	.has_i2c = true,
> [Severity: Medium]
> Should fan-control paths check hwmon->fan_enable_mask instead of relying
> only on has_fan_control for fanless CRI SKUs?
> Unconditionally enabling has_fan_control on cri_desc causes
> xe_device_sysfs_init() to expose tjmax_fan_control_enable on fanless
> non-workstation CRI SKUs where FSC_READ_NUM_FANS reports zero fans.  It
> also makes xe_hwmon_get_preregistration_info() call
> xe_hwmon_read_fan_control_info() and log a spurious "Fan control tables
> are not available" warning on every boot.
> xe_hwmon_register() and xe_hwmon_suspend()/xe_hwmon_resume() likewise
> check only has_fan_control, so fanless SKUs run 1 Hz fan_post_lb_work
> polling even though __xe_late_bind_fw_init() skips loading fan-control
> firmware when num_fans is 0, and issue FSC_READ_TJMAX_FAN_CONTROL_MODE
> mailbox commands on every suspend, D3cold, and FLR transition.
we shall set has_fan_control only if FSC_READ_NUM_FANS mask is !=0
>
