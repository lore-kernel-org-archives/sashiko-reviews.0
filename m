Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233448;
	b=iLUNEHqvhGnKmje4PfeJ/+KshxwKRgPOg6Bc8ncazi8BBtmpqxNlPqHFgLNGnXz/tiTD
	 2FG0UkT+fQzKhw2F3ab4mILcsPx02dNjlTvs4dy9hNw0bj7v6Wr2ddtoXPPFvISCP09xR
	 so+J7A/EZVugvDuuHUHhUxs9nWuVj6lK5dsJJ+hKbMuMq/Z53uUsnEfzWo3tk0wNQAGBZ
	 Knce44BwIMI0Rvi+AuSkhoc4AULYnaEvDrQc/sfWKblEY2b9MnXUOmdvsnuNI9aCexpxs
	 GUvyxp04BaIvqfK5Oy8kgdNytUaWrA9e+G/kt+UBgT4Ata5Qp0RS91I2t6SiXo1zTNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233448;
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
	bh=mIFm/VYzzQ+l3XPWXqp6fVyQyOSYhr1CfMePQWfJvok=;
	b=VUg+tC6yo0tIfmVUb6WT6V41aUBjiO91daAoGqjP0p+xXanmy8mTsU6otmPTb7eMkzQ3
	 Plvxs3t3BIuGvL8fbO/nhUGhWxkQmkZP+uNY360xQ4dAFbuHXOxiLGqurY+Do9znqnrwZ
	 u5xcdG6Ibw9HNxsNvtMgQH2jZNUBgg9q349eNizv/O1L7hCpKMvbKaKWM6aBlbRTWOFE2
	 AOSFAXXHsx7HnHyOTUQoQ+Mu7fH0XL5h93Zcdv5WivyFgysrPdIeVKAcchq9djhEp2Ezk
	 YUJ7rImZUTkujqWvHMcNRuKaaBhy0HRDBxM8l04W3xqnMJ5BmTWHAf/A3iKuxumRdqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AckrLqUb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63A2606A32F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 07:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63A2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AckrLqUb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797233448; x=1828769448;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=mIFm/VYzzQ+l3XPWXqp6fVyQyOSYhr1CfMePQWfJvok=;
  b=AckrLqUbdu8pw3kom1sUokWv724XPm8Fm3x8TLjjIofmnVTlHRs2nbZh
   HiDlkqWn4jNlAnoTuOyh+Oekt/3A9elkewyYn0SwpilQEpSO1MbAqCxx6
   mt4liy7bq+DlQO0G0xbH0pPmfSBsxp21Uv3tkCRIjl1QmWKvQz/uEvcE5
   yMr5x/yddHP7YG728EPBjSbanLYlK4Fg7roJVjYE7vAc7FsQecRfd6fNX
   JjFdyQKo217ds57j1Xe80UkNRnxGEv1gnBmUq6ZxHgAN1GDTjdZG51ycK
   2Kb3fpBOCa9FsbDWvYsXfofWIzaU70PA/oCPfiAK/kQttWTt+U/STzrBA
   w==;
X-CSE-ConnectionGUID: K/X88bvVSC2QsOqKxhtRyw==
X-CSE-MsgGUID: hhBk4WJBQWeh0b25u//mnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6100481"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6100481"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:30:48 -0800
X-CSE-ConnectionGUID: K6/Y6Vw0S9OHz9mqoaLcRw==
X-CSE-MsgGUID: JPRSQNXyRUWzozMhVgLA0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17006698"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:30:47 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 23:30:46 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 23:30:46 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.45) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 23:30:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TRU8M0ZOE/+Px6+uS83UGkx3EEkOo7m5A/48e05kPSB1ChhSTK3VlxARcWxAiGP0JhEfTVEe+bvRMAMBAFgUf4HunVvq8Be7D8qAFTBL4USzfktXuDS9kR9Y6TYvkYpLkeLGbajAqnffGnpsErb161i1A5E/Pi9HP5zYvZLkvlZ6k2MHrITP99pPsyD8fOML0ZaiUHbUlziG2w1PMg65/8YCpuYsriEjqkfw5xZg8rpI4dMqInpO+3Ateg7SiTj5TEcXmpuFU3pEUEnxO9oO/HxxgOxKWwUo86Mn+aRcoO4BEShKUWluY5za8/faso6uKAckiDZTKKZ2dtxCGZbajg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mIFm/VYzzQ+l3XPWXqp6fVyQyOSYhr1CfMePQWfJvok=;
 b=uYIUwdmTOXnX6UWlDddvlRQp8/xu5M7rQzqYV7AY5JCe7BPTPgn1BLhrdalLNJnoHrJbtsqEzMXInk7UWFqaMICX/b+LBSArL4K7RQmt/SCaysUpfHB7WrPknPrGp4AoRSljQNovyLtYMUxdagHGWzWKGbcvgALK1tSt+iXESjY/Kh8ROlHt7qh5OQ8172ch/PZitQ0IONbOaKnxxSgbjKE5S3qLBVCF14P/4ogQMO2HPlpomjZEToXa+wbEad9LlwTgkhRpOtrKhzmneENHLZvB1EvoL7g1tidPWwPoRbf092d0EjWQAaNK3uZr3rcBBulOV6JElGBTJRI4fLhnkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by CO1PR11MB5156.namprd11.prod.outlook.com
 (2603:10b6:303:94::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 07:30:37 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 07:30:37 +0000
Message-ID: <5e049f06-25a4-4a52-9401-ed383b874818@intel.com>
Date: Mon, 14 Dec 2026 13:00:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/14] drm/i915/dp: Apply the MSA WA to the Data M/N
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>,
	<intel-gfx@lists.freedesktop.org>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
 <20261130043253.2165877-13-chaitanya.kumar.borah@intel.com>
 <sashiko-outbox-240393@kernel.org>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <sashiko-outbox-240393@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0035.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::11) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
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
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|CO1PR11MB5156:EE_
X-MS-Office365-Filtering-Correlation-Id: 509dfdd4-7531-429b-a546-08df59b425d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|6133799003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|3023799007|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: q4NYB6V8oJu70r2Qpe60e5wqqnivY1FI9hr+LcbHX/1TlROkj49vvNpXJCMTYisoIH/ESxAp2MHRB37/455orr69e8ZNCegzZyRWUFgZhVr+1T/RFR4F/N4AvrFLSW4vbBGNfTEM6yyiw9CjhWM9wRArG81DQEAn9diW17Tnaq/8CXCLZg7jVJv6PowWeY1SvLBTKt4n7fwrqN6qUKVudZMIbL6kjvTfiHpZBe+6hkM7Hq0mE27GC01OtOpqsEpOWUKPf7vKEgdzJ9tcfybcUD7AbLng9+3SyUlOLmyxy5ApDD8wiaQsI1zMUNR8/WGLWEZVLYHwDJH5eZu7Uoln023DUUyhMUZwxE9PYFtTwUd+oecIekPlOnfBLcWD5yLJROliyaP0KC2keHkKfmdIasIoDcQNDO/uT77ZAmxxnRHAp600O4+jSSf3m+culuj5JLbiyS1UGoL0RjgFEvRhqv4+/XIpspnZ2Bf5IoZIUvsL4XHTe4FQNG0xh5WrrRDn3uN2WN8E6ctqaUJLLN68O74En2J9Y3EgBbKl5yXp4N9/xMrbfGKPFfYycjUIsToVTN7bI+0MGD7NGrwbZxCqU48R/LhzadfmqPLKr+S7SJu5dw9vw+gF50kphchvzS9m+nP6YCcpGtgH8CiTuGDwLpB2jP/jIPd3TZ2UXlNTMXs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR11MB357627.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(3023799007)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGFINkxTTWppK1FHMnNuaUZzMnM0TS9kTmNVMXlINCtsekx6czNyb3JwWlhu?=
 =?utf-8?B?WnR0OG9lNGcxL0dlWWtSdEZZWDlEMWd3NWd3Tm9sTUVsSEVvWFVSUzVHakxS?=
 =?utf-8?B?bjA5MWJkVzhjZXRHVlBlcXZBaExoZG9QSDdwQ1N2SVZOa3NET3A0MU14Rkwz?=
 =?utf-8?B?UWlLZHY5cEp6Mmw5K2M3SGVoTVUrU0lnYzBqaURVY01IdVJZR1VyY1NOYytW?=
 =?utf-8?B?ZDk0a3ltR1Bybk9DSlFibEN0aXZxaXVpQWxJWU9oT2xGUWpXckhHWlVIanlp?=
 =?utf-8?B?MGFaVFpJYUxCQnV3M29CVWRKRUdNcEo5ejdJYmcxWVRCbzBFZzBUdmtnUDFS?=
 =?utf-8?B?NXNzK2pJZkZIR1N6UjB5eko2a0RaaWNhNlhzYXc0NnE2N1JuMG1xcCtLb2Rj?=
 =?utf-8?B?dllsS1pVMUZFRlU2SDRLMHFIWjV4QkxLQzdFZFI2MVdhNUx5c1VHVy9ZWnVi?=
 =?utf-8?B?eEhMQjZYSkRXbDNqM3RIUmxMa0NCUmRvQVppREw4WTNJR1UrYTJkT3M3RVAr?=
 =?utf-8?B?ckZZNzErTUExUGtmRzhLMzNkR3hLaGNxczd1NittNG5EYWlGa1UzaHJDQ3VI?=
 =?utf-8?B?Yk5JNUZvTWJQbW9lT3dsbXE4cDlHSmpNaUdWcU1lL1NCQkFXd2FRWWQ4UUx3?=
 =?utf-8?B?SEdRdmJCaTFZNlFxOVB1ZjNYNWtnM21ONlpoL2RyMU5jOGMvMFlieHZUY0Jy?=
 =?utf-8?B?SllCQ3MxYlVsRGhKZnhWaHRrbjNYSFFRMmNjK29BNWxTUWxiYzdlT1hCOVM1?=
 =?utf-8?B?d3p0VlYyM0VnN0V2RzkxTlpwOTlFVEo5UlVBa1I1MmRxQTVrWDFPUGdNMERa?=
 =?utf-8?B?RTJMeTNlMmRSZ044L0VBc2ZnMVJzcnhnTVFPUjMwMEZNRTJpSElaNkJHMlZk?=
 =?utf-8?B?VDdDSnFRQTAzTEYzc29KR3ZxTHVKVm1DdlZGZ0hHd0JMaDlvZ0szd0VGczJu?=
 =?utf-8?B?c2xxOUpnbVA4OVhGQitpb2hmTTZPd2xtOXdqM3VETGk0V1BBSitDaHF2KzZO?=
 =?utf-8?B?OExhZGlTWGRYd20yeGNGYjNEaGFPYzVKU05hMnpvclVncEtTTXhnZ1NseFRa?=
 =?utf-8?B?a1Z1bkZnVGIvbVdCQ0hnWnlpR0poVnRHTGZ6bDZQS1NLcnVHWHF4TDg4SWFa?=
 =?utf-8?B?c2R0c1RkRVVTeVFYSTAxaGVLQmM0bzZ2Q0pMQ3ZmNE9kZXFTTXRYSFp2ZkRX?=
 =?utf-8?B?Z0Y2ckx0Y1VmOVQ2NlFBY3VRbzlJQ0k2TzJOU0lFS3VLc1RQdnJnR1ZtWDJX?=
 =?utf-8?B?WDJtMWlKT3NLM1JXRmlRQ3VLL3VHQ0RNUXRDZkNnTlFWWlZyb2QxWko4STFa?=
 =?utf-8?B?UFRvTEpHTkM1VmVVU0diN3U2QTFLYWJ6RkYvcHVaOVVnbkNSL3ZtU2YvVWZ5?=
 =?utf-8?B?cGpqam45OWVzeFFzS0JvT0ttaldheCtlY0Z2STRRZDBsMEloNHlrRVJFRG1p?=
 =?utf-8?B?Y1NhSHNEVERZMWlLZDNpcDN6RXI2bU1abjI1YXBIRDlzVlpiSUVreGZvd3Jo?=
 =?utf-8?B?STBsOUlEQzlEQnVWdFpEUnJhZTF1OEp0U0hxSDRVSElDZ3BOckFUNm9TbVRh?=
 =?utf-8?B?L2R6TWdnNGlxOTVROC9Td1FSZEhSSVp1NHFxTnArRW5taWYvSUx3dW5oK2tK?=
 =?utf-8?B?VEd1cGlLdnd1dGNUSjIzclNTVXRNSVpPMXUvMHordmx4SVNKYmtmQWRwSmhN?=
 =?utf-8?B?Yk1SR0JnNmVKeEZZRVdCc3IrbnQ3QXBWdzRCZTk4TDE2b2g0K2xSRnRHRTAr?=
 =?utf-8?B?ejBwL2N1V1FPdVVEVDlSdWlJc2toWVIwWE95bmd4bVRIR0VXSzRLSmhhcUhi?=
 =?utf-8?B?c1FQVXhTaHlmaGtBYmJPNzJxblVJazlobnRDbnJuK3ZoMU5qdzdVUk5uWURH?=
 =?utf-8?B?NEN1bklvdUxTZlQrM2hWbWw3dlJCaEwyd1RDcWN5KzJVSStpMEZCKzRMME9D?=
 =?utf-8?B?REplK2NQaTl3Nit4aVM0YUQvclBWc085NEl2dUdNRlAyWFdhYStlV0pvcUlD?=
 =?utf-8?B?Y2U1dUYvV0V0TGtHdlk5dk50TkNCaUZvV1FmamRFWVJKVGdxOWhiTVVDeElF?=
 =?utf-8?B?TXIwQ0ErNG5NdkNreGVrT05SZzRyS1RHa004VVZmeFBJSXp4cmdaY1YxME42?=
 =?utf-8?B?MGNTZEVLc0c2bVI2SGFtc1F0WU5hT0NpRGNtM0JHZDlVd1V1bDBZaHdnUGdx?=
 =?utf-8?B?TC9VODJzaDN3MEIrdDFSUDF6bkxVU3NFTWYxVWZsY1gyQWRGWk85dDVqR3pV?=
 =?utf-8?B?Z0RFTlZiZ3pybzVRZmxySTBqTTRibDFIclJoTXN1K0hTVS94UFZtRVBMSEFp?=
 =?utf-8?B?NVl3WkZwY2NVTmhvajFoVGcrTlR2bVN2M2l2LzA4OGxEajJmM3VyY1pmblRP?=
 =?utf-8?Q?8cGyfZc7tZhLxsr0=3D?=
X-Exchange-RoutingPolicyChecked: JRcSj2XPindRUIgdLLxkRGttZbqPmTCu63motu6V97n1fDvgRO9xMhBuXU/i9a1Ua1mWjqdGmAUUyVTHtmS0oDpCYq+V7o6VcZ2fcymPFY06XFri9WQefCa5l2Gyc+fP5aHpRvrOOXIujctW67BJ9350jAYggqeSHwP/+wkjh0z/WU3nx50Jo4v4NNzNTdhOfO/JL5gc5gcSeV2YK4wBIjvbcTklHU4xBSSkeuUrsYOHXfx2499AJjuNFcYBy2DXTH87E+zVTkJLwYoE1b9U0X7BtBXInZ+Xr23P3+KHSaf7U+QmjpQYZpZoHbuT6drPcNdyAFyKO7usKWwxwKQ08g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 509dfdd4-7531-429b-a546-08df59b425d5
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:30:37.6506
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DXAPWa/hip/Cy4gIMDTXoW5YQmx0x0pNS9nTYn7plX1veN6d0YJisKca3O3DXa3bD1ySJ4A3LrMmcLGX7r3xRnetk3FP2lzu+cG0JDZs/Rg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5156
X-OriginatorOrg: intel.com



On 11/30/2026 10:47 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/i915/dp: unpopulated dsc.slice_config causes WARN in
>    intel_dp_msa_wa_compute_config()
> --
> 
> commit d861175d9728b7781f564c9110b32c97237cc2d9
> Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> 
> drm/i915/dp: Apply the MSA WA to the Data M/N
> 
> This commit adjusts the Data M/N values for the MSA placement workaround
> during DisplayPort config computation when audio is enabled.
> 
>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
>> index 75ddfa30a3c3e..0f7be06086448 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dp.c
>> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
>> @@ -1858,6 +1858,46 @@ static bool intel_dp_msa_wa_link_config_valid(struct intel_dp *intel_dp,
>>   					   link_bpp_x16, dsc, &m_n) == 0;
>>   }
>>   
>> +static int intel_dp_msa_wa_compute_config(struct intel_dp *intel_dp,
>> +					  struct intel_crtc_state *crtc_state,
>> +					  int link_bpp_x16)
>> +{
>> +	struct intel_display *display = to_intel_display(intel_dp);
>> +	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
>> +	struct intel_link_m_n *m_n = &crtc_state->dp_m_n;
>> +	u32 data_m = m_n->data_m, data_n = m_n->data_n;
>> +	int ret;
>> +
>> +	if (!intel_dp_msa_wa_needed(intel_dp,
>> +				    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
>> +				    crtc_state->port_clock) ||
>> +	    !crtc_state->has_audio)
>> +		return 0;
>> +
>> +	/*
>> +	 * The WA requires the Audio SDPs not to be split, as the HW always
>> +	 * finishes a split SDP right before transmitting the MSA. SDP
>> +	 * splitting is enabled only with 128b/132b, which the WA doesn't
>> +	 * apply to.
>> +	 */
>> +	drm_WARN_ON(display->drm, crtc_state->sdp_split_enable);
>> +
>> +	ret = intel_dp_msa_wa_compute_m_n(crtc_state, crtc_state->port_clock,
>> +					  crtc_state->lane_count, link_bpp_x16,
>> +					  crtc_state->dsc.compression_enable, m_n);
>> +	/* The link configuration selection must have rejected such a config. */
>> +	if (drm_WARN_ON(display->drm, ret))
>> +		return ret;
> 
> [Severity: Medium]
> Can intel_dp_msa_wa_compute_m_n() fail and trigger this drm_WARN_ON() on SST
> DSC configurations even after link configuration selection accepted the
> config?
> 
> intel_dp_msa_wa_compute_m_n() derives dsc_slice_count from
> crtc_state->dsc.slice_config:
> 
> drivers/gpu/drm/i915/display/intel_dp.c:intel_dp_msa_wa_compute_m_n() {
> 	...
> 	int dsc_slice_count = dsc ? intel_dsc_line_slice_count(&crtc_state->dsc.slice_config) : 0;
> 	int active_bits = intel_dp_msa_wa_active_bits(adjusted_mode->crtc_hdisplay,
> 						      link_bpp_x16, lane_count,
> 						      dsc_slice_count);
> 
> However, in intel_dp_dsc_compute_config(), intel_dp_dsc_compute_pipe_bpp() ->
> ... -> dsc_compute_link_config() calls intel_dp_msa_wa_link_config_valid()
> before intel_dp_dsc_get_slice_config() populates
> pipe_config->dsc.slice_config:
> 
> drivers/gpu/drm/i915/display/intel_dp.c:intel_dp_dsc_compute_config() {
> 	...
> 	if (!is_mst) {
> 		ret = intel_dp_dsc_compute_pipe_bpp(intel_dp, pipe_config,
> 						    conn_state, limits);
> 		if (ret) {
> 			...
> 			return ret;
> 		}
> 	}
> 
> 	if (!intel_dp_dsc_get_slice_config(connector, adjusted_mode->crtc_clock,
> 					   adjusted_mode->crtc_hdisplay, num_joined_pipes,
> 					   &pipe_config->dsc.slice_config))
> 		return -EINVAL;
> 
> During link config validation, crtc_state->dsc.slice_config is still zeroed,
> so dsc_slice_count is 0 and intel_dp_msa_wa_active_bits() omits DSC slice
> padding, EOC symbols, and MSA_WA_DSC_OVRHD_BITS.  When
> intel_dp_msa_wa_compute_config() later runs with dsc.slice_config populated,
> the larger active_bits can push Data M above MSA_WA_DATA_N and return
> -ERANGE, triggering the warning and failing the modeset instead of selecting
> a lower compressed BPP or higher link rate.
> 
> Populating pipe_config->dsc.slice_config before
> intel_dp_dsc_compute_pipe_bpp() in intel_dp_dsc_compute_config() would ensure
> both checks use the same slice count.
> 

Ack. Same as 8/14.
