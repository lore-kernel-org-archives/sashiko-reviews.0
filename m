Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943574;
	b=P1OZDcSnH43QOmTkTLOycv9V6n8DtfuHxnrBIB8VOBYYM2tL0+74lrfR4BsHWvqse+Rr
	 /M6Yge/1ah2rXLTHi9gp2EZKGfSFh3wW6dWKG9XEen1WYQBmcYypTBASHUjHRns73zWWR
	 w+sGOFwyfEAOqtSHv00+Qs47AD6su34BBtiGoD8xlFgxRyPVGQ2hsDdzv0ag3U2lPo7uQ
	 Bkx0lJtdoNOvzcDvRcKRJOkBwwFpcghkeEz3UFii5rio7Lm2ax2HQeBQRjjwWchjRKDh4
	 Q7msXnfzqdDkd8GYMP4nzG/3FXJ1oQqkH6gEeHpRY/RQmYDL/+QzsuBDGAwZoEQ/6Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943574;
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
	bh=j+SKQjNY7uZ7T1ztaibunL/6ABiXFrpXVch7Y9MhM9c=;
	b=CYRFeYxmNqFLM/Myjk4JVU3a9ZjZShMCeoB68v4GUCHLpp1fyNGr74FOYCsmukUoX9dT
	 UmlgJSOcVAiKaEbekGmMnev0w1p/n4U7Idq380ciWOzexGW10/0hekpeC/rSlereUT5IY
	 RDfiaaSqzACkMlmMts4s+GR2om1lTBLiGWS0XWIHhakcSvNzbvJwSqFQSDY+wlARkbsGJ
	 r19NogLRmGdoqRc+x18PP85KICixXN8CcRNxH4ObW41xlMu6LVrX+pcSjwMUBuuc9H4B6
	 vQlO7Fa8MDVAoz750JFwckWs0g4eppL45n/kLldDdR68ShMJVKqjG7SOFdmowJyyDDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MfrFCqmg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CF4606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 12:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MfrFCqmg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797943574; x=1829479574;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=j+SKQjNY7uZ7T1ztaibunL/6ABiXFrpXVch7Y9MhM9c=;
  b=MfrFCqmgdAC2JtImqTgrS/mAgRCv2kbcZL5tNP+EAlXikzYu2R4X8QE/
   dewVU/TYCKxdXW4zs+PzIBn8GJzrRmdUfMI5F3jR19JIYQBtQm6XO7Lu6
   eqFajcL6WLzimmu8MY99znCpDgvUiM+ainwwhPk82dEp8yL7cnmk+cKi/
   5u93D9pX9wIugm5xbBfK7ghJp/wvL4NKGbchGymJHi8mPlMJtzRVBK6JD
   1rvF0RjSG5d5KIBqlWYcNkK5+lN4fPK4Q7gDm9Fw7AJfHwzGeKGGQBJdy
   UwUsO72/CmUgu9NVfVBTgApfMTqyP2t8B/rcMSZ2JQAXkFQVHuHXml0Aq
   A==;
X-CSE-ConnectionGUID: Ff4r/+oPSZKaaBILNb8agA==
X-CSE-MsgGUID: EJBEnX9nQuiufVrkbAgH6A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6932614"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6932614"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 04:46:13 -0800
X-CSE-ConnectionGUID: jWf1OALrSpaMznWO6czmTw==
X-CSE-MsgGUID: vGLyV8TvRb6Z4CM06jWCBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18754601"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 04:46:13 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:46:12 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 04:46:12 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.16) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:46:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FHVeVFnnRXW3qRNkkfarwu0IfkZD5k1bI8Pdo9Tya0eNaIochQDLSub7GFiVSqcCZHWltO8yxVGVtITt6qJUywLinZO8I11215tsyblqERVdvMfdHmA/D2DN38zUxDfrG/wrEXTdlrC3cffpcdJygrhsJRK38UlKdZZQZRaW5AWRxzRqLCfeSD9j3cjMkDxo+C6abVDuFyt4XeSyTJ2+dTfkBDgnAzwupkqJ/EhBZQb78w49cnboL+YTgOPtCcOJ8y7gCMKqWtNE0AK7nbTeCoebs2fvJLc/SH67P0Ilyi20yPdvsAXQq5Fb1SbLIWaW+49yrENx/4AHz3Mv/4F16Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j+SKQjNY7uZ7T1ztaibunL/6ABiXFrpXVch7Y9MhM9c=;
 b=gvCL+IqT20AQHBBc5M6NYbQG1yomMUwQAk2C7aLIYnont7xQJBDjqejAUyLuilLLMxPFQgYEeVHiR6+8T9lEFPQ03aPLvUqoloGHrVbd8sTtCSm5xc+HRc4QrgPoROr6JAKIi4q1Zb24dq88LikV/EDN+JjGyepkCa9W5wE/ResbTLrRrIZwNNV3MiUr2ZqY8hHTWqOVsipKGcyzHVnVMKR6sPOIAEjruTBZj89o2it6ty9enfH9aoFoFhxo/zOTI4XAho4g9AVFfNt0wo31rqARIuB38Xq2jxXFMXH0J1oM2sLpqSPn9dJ6dwQ3/dG8maxeWTle9+rnZ57CA6CPaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by PH7PR11MB6031.namprd11.prod.outlook.com
 (2603:10b6:510:1d2::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:46:07 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 12:46:07 +0000
Message-ID: <64840bd5-f378-4c26-a526-4c837a4d39ef@intel.com>
Date: Tue, 22 Dec 2026 18:16:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] drm/xe: Add a Kconfig default preempt timeout for
 compute engines
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-15-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-268445@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-268445@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0145.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::7) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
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
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|PH7PR11MB6031:EE_
X-MS-Office365-Filtering-Correlation-Id: af19129f-f58c-484c-3035-08df60298c6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|4143699003|56012099006|11063799006|18002099003|22082099003|6133799003|261009223027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: LceQw9mWUDlBq4GBfqTgxOlZlTA2BypBI2GZuu6bjJr90rS7bC2eIhWNmi73Nllbbf0ZPSlgGlkCCGOSP74CWUHlF7ftWJ2wZf7PEyN5i8WGYZT63koRhvUso0wbQsSXcwmBIBxGxtO3J6n0hm1vcFIZCsspnOdDNAU1XNypcteZHUQOgGjhNMuJxzc/QLA0s59K7WVNUTxfPflzNhstdgtAehOvInfcwxnLSUkQHDdLHfHLUQyo6e8yghlD1yq2fK3fBQF/arVaw5A4cjpofEWl7umfqzp1qhJug0eZeqLDfOgGCXJSbqOtIbdjhQbp1A4ns/iyt0SuULJxptblWkQuvYKPcCSapcHBZC6Xv0E8xwxTi6t5Qo4UtKhfxD0j78KIy30ZZm+7ydRiydQaHK0EPZyJ5v6p1zuwyiKmOq14nUrXE87ewdfEo/OkBN4G7jS3ZHygV6W6xbuO/xNZY+PKEMX1viyxmlMnCftdX+f7voC9CEaxo293aw3Q9LTfGRKMDqGQ58wyxh6hxbGxWyVtlYDbjsbtSVfgCeFWFn6b5dzXGyKs4pBUiF7InNQLjuRus6NBmK4y6B4OjuKlS/6n4EiNaYA8Rc8TyjocAz9S64HnWD9X7J9Vo+aeqebkWBDo24E06ltlH/x4ZYEMr8cOUvhuAoxi0ss7g4GpPR0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF691668CDD.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(6133799003)(261009223027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2FURmRCSVUrakp3ejUra0RyTkhleW5nVmdWU0VPQkQvOGxXU2JDOWx0TFMr?=
 =?utf-8?B?YkVzUGQzaGNlQjdQVmFIWDQ4NURhZzlBb3B4dGRSekZwZzFxNHNEQ3c5enFF?=
 =?utf-8?B?eEZOdHdxemF5U2lTUW10QnRvWVhudkJlWTFBeGdjZFQ2VzRqVGRVVnJlUzZl?=
 =?utf-8?B?ODJmMTQyb3UxZUJRVUxJYjUwUHRPZ0pWaDhkVFpCd3c5cnplcjBWdnQwUkc2?=
 =?utf-8?B?Mk9DZ1BHT0NGWXhQQzhnUkc3aGxPRHMxUWYrejZFZjRuekxyUWVOTWNZanVF?=
 =?utf-8?B?anFrWGxsR2sveWhGU2JCbTg0WUhudlF0bmlGcUZ6NExUS09QR1BGRktzZ1Vh?=
 =?utf-8?B?UitMUkl4TXlLR2REZFpMeU9mVkpybEpULzVLQkJoMWVDdkpKbDZUVGZic2tY?=
 =?utf-8?B?M1JzUUJwVllXQWF3LzhLVDhObnR1UUx5UXA0R2FUUGRDUXRXTEFmTlUreG9r?=
 =?utf-8?B?c0JPVFBTalFXc3JOOVIwd2tSS1VabTIvWVVBTHpwdUlqMytuc0tqRjd3R2pE?=
 =?utf-8?B?RWJEMTJqbXN1Wjh5T0ZHTXBNTzZiTnFYWCthbXViK1V3a3Q3R0J5L1l2elo1?=
 =?utf-8?B?RUxvMzRvUHJtK3pDeW8zUkdiRkg4ODBCY1h3ditkbzR1dlJRZTB2Yy9lSnc3?=
 =?utf-8?B?WG02UXk2bFk2cnZPcnhuVWhEV1UvSHRSZS84eFBNdUorU2dRTkFxdkxmZDJm?=
 =?utf-8?B?clhnRGZEN0FXQ1Urakl6cm03UVV5UTd3MW1vQktSZWxXdGJXZC9XUjBIVHFr?=
 =?utf-8?B?VHExUC9QVEFpSjdSRFdMMGJWd3dxQlZySjd2MjZtcjZrMmZZajZUb2YrRHBq?=
 =?utf-8?B?VHBveXpiKzFreFE1NGQ1dDNJOW5NMzJ2S0lkSFRldC95OE5uck5kMll2dnU5?=
 =?utf-8?B?ck5NNC9iMkRmaHpxU2lvSWdJSXhwRThBSmExdlhHaEk0b1JlOHhGcDhxdkZF?=
 =?utf-8?B?QkhpRFplcUIxT1dOYmRuQmN1TGJROVlCQTZLMnpVbVZVWU1wZmhTZTl3VjVV?=
 =?utf-8?B?TFNmVWdrZ1d2UXp3dEM1UjMzZjV6K3NHM2RPTC9WeWpIaHZra1BlTXpxclJr?=
 =?utf-8?B?YjBQSWhIL1ozSVh5T0V3UlFiTXBNMytaejRvTGxZTW9ieEtWOUF2eGNMN1V4?=
 =?utf-8?B?bHdxTkUvN0Q2MGJzSFlFdnFCbHlob3Jyd1JrWFJmTFFJOWZpeGN2RzBBbTFL?=
 =?utf-8?B?VlJ0dlBPSllNOG1FNmJrMWtyMDl4SzZzRHJIYVZnYUVHcDRqWUtFZElIbFNv?=
 =?utf-8?B?N2lHWmNtdWQrcUx6cUJWU0VjZW5jdEdkOVJqVG53YktaWmI1SFVOaHR3S01q?=
 =?utf-8?B?Y3RqRGFJTDhhRVFQOWNyMDdUUmpDdDc0Zm5PcncxcUl6RDY2RFBqQWZibm1R?=
 =?utf-8?B?VE5yQ1VZRmFydkgxS2MvVXF2NHdoUjRVY1hsaE9wd2lBMFdGZG9nekZGZzIr?=
 =?utf-8?B?WWVxRVdSU0Fpd2g4N3pFWjcvRkp1ZXVBYjNxblBmN1VhTGgxcFE1Wlp0S1I2?=
 =?utf-8?B?R01ic0t5RGsydEk4bnhkMWJzZ2diMlRiMUhHekhKcW5mRXA5ZkFuREk2eEJ4?=
 =?utf-8?B?emVYSzlTVFFxYmJSR0QxajVpZWRTOC85eFJZd0FtS1Rsbk81QUdXOW1vSFZv?=
 =?utf-8?B?bFExdytQaWw1b2x5WDBwUTN2RTJ1OXNhdDdUeTl0bW55cEFwRXkyRXRzQTVC?=
 =?utf-8?B?U3FWanRMbVM5TGpwdjlUTXQvQzVDaE94UHhreEV1RFJFQ0d1SWJYdUY4ZGNO?=
 =?utf-8?B?WTZrNXk5NkZTY3RPWTljeCs1T0pBTGhPVmJJZEd2a3lUV3VpS0Q3aEg3RUlX?=
 =?utf-8?B?K0o0c1NhWXdabWVFUXdDMXorRkdSeUt6dzkveEtrOUJqR200My91TWpjSEpR?=
 =?utf-8?B?NW1qSS8vTGFwSjlpcFFlMFFSaWw0QWdUUlZHL28vYUhvRGw1amdEM3ZZbkJ2?=
 =?utf-8?B?V2dvVHV1bjNNdkJXYjYxU25aT1huTjB1OU9kTy9WcVM0dWZRNnFVQ2xDSnlL?=
 =?utf-8?B?cWdPR3haRWNRcXlZMUR0eURTWWozN2lxQTB6OXpxbkNrcXVHSVNNcTJCSklL?=
 =?utf-8?B?cjFXRk94SVd4aVRvdVUzWkV1dXhhWUFIOUo1Y0FoUkZoaFJZWjU0enVWSWZr?=
 =?utf-8?B?bXhLNEdtQUEwdUpyMUcyaFN0d1pDU3h2bnIyQkpUc09ra3hwbVlHYW00M3A4?=
 =?utf-8?B?QmZ6WmtWRzFCbHZXUkNsZUVjLzNyNUVaY3BVMVVRZ0NJUWxLS1h0cFRNK2hG?=
 =?utf-8?B?RDhVcDRYZnpZUzQwZUYyWC9pdC9McDJmaXlzbE5ucG5wc2ExN25pWW1FQXpM?=
 =?utf-8?B?eEpaVzNDQytpWU1YaU9MVkVXVUhuMnhwaWc4N0xBQWdUdkc4c2ZId1dpZTli?=
 =?utf-8?Q?YS8RkEPVBlA3YQvg=3D?=
X-Exchange-RoutingPolicyChecked: VFa/LdtdMShT0FNeCJIScK4XcdGhARS2unFuWyWwk8kUWCF3E3GxmRBTZOnmPtEvmPQC30bVLOCZEz0y0CK2aqLA9f5pdtpHVSBxeD+S84adQpS9lyVeCAH5mV2TuekeKHWJOD6IiJWZSaABtwdcByU9yyGd8gY8twhmPaxV2Ac0KXzn/6zIlUI5NVHT+PneKoled2Mt4z/K2gqPXxl6bZe4DoDmBrxhFTtBbFLCcSnlM5J4ztInalcZYOHLsUO3dgW1FNJD8VORq0WsGNWYqm4cdKJqFCAbXnB1q6F7oNB4CTM/wmvujYc0sVMUz1RfuPobaVoNBCBRqV+WWvxTng==
X-MS-Exchange-CrossTenant-Network-Message-Id: af19129f-f58c-484c-3035-08df60298c6f
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:46:07.7060
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0oIvoezuEmr1WzFnU/ksPu3tbQrsUNbvGEYerX0o53TofZI+idAXWPwQmm+CfZ+aulZch6isS8WiROeF5SecTP8XXwALG1Yfgq1XuYHuNOw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6031
X-OriginatorOrg: intel.com



On 14-12-2026 17:04, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe: 7.5s CCS preempt timeout inflates RCS TDR and leaks
>   snapshots
> --
>
> commit b095fbc9015053b25abe663de7648324cdd54c7b
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
> drm/xe: Add a Kconfig default preempt timeout for compute engines
>
> This commit adds CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS (defaulting to 7.5s)
> for the compute engine class, and for the render engine class on GTs
> without CCS, and scales their default job_timeout_ms to match.
>
>> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
>> index 7f304b9fe0e1c..17c16edbcb48e 100644
>> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
>> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> [ ... ]
>> @@ -545,14 +546,26 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
>>  	hwe->engine_id = id;
>>  
>>  	hwe->eclass = &gt->eclass[hwe->class];
>> +	/* Without CCS, compute workloads run on RCS */
>> +	compute = hwe->class == XE_ENGINE_CLASS_COMPUTE ||
>> +		  (hwe->class == XE_ENGINE_CLASS_RENDER && !CCS_INSTANCES(gt));
>>  	if (!hwe->eclass->sched_props.job_timeout_ms) {
>> -		hwe->eclass->sched_props.job_timeout_ms = 5 * 1000;
>> +		/* A compute job may wait out another context's preempt timeout before running */
>> +		hwe->eclass->sched_props.job_timeout_ms =
>> +			compute ?
>> +			min_t(u32, XE_HW_ENGINE_JOB_TIMEOUT_MAX,
>> +			      max_t(u32, 5 * 1000,
>> +				    DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC) +
>> +				    XE_PREEMPT_TIMEOUT_MARGIN_MS)) :
>> +			5 * 1000;
>>  		hwe->eclass->sched_props.job_timeout_min = XE_HW_ENGINE_JOB_TIMEOUT_MIN;
>>  		hwe->eclass->sched_props.job_timeout_max = XE_HW_ENGINE_JOB_TIMEOUT_MAX;
>>  		hwe->eclass->sched_props.timeslice_us = 1 * 1000;
>>  		hwe->eclass->sched_props.timeslice_min = XE_HW_ENGINE_TIMESLICE_MIN;
>>  		hwe->eclass->sched_props.timeslice_max = XE_HW_ENGINE_TIMESLICE_MAX;
>> -		hwe->eclass->sched_props.preempt_timeout_us = XE_HW_ENGINE_PREEMPT_TIMEOUT;
>> +		hwe->eclass->sched_props.preempt_timeout_us =
>> +			compute ? XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS :
>> +			XE_HW_ENGINE_PREEMPT_TIMEOUT;
>>  		hwe->eclass->sched_props.preempt_timeout_min = XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN;
>>  		hwe->eclass->sched_props.preempt_timeout_max = XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX;
> [Severity: Medium]
> Does raising the default CCS preempt_timeout_us to 7.5s while keeping RCS
> job_timeout_ms at 5s leak devcoredump snapshots and inflate RCS hang
> recovery on GTs with CCS engines?
>
> Because job_held_off_by_preemption() unconditionally pulls CCS's
> preempt_timeout_us into RCS TDR checks, an RCS job waiting on a CCS
> preemption at 5s is now held off by default.  Before check_timeout()
> rearms, guc_exec_queue_timedout_job() captures a snapshot:
>
> drivers/gpu/drm/xe/xe_guc_submit.c:guc_exec_queue_timedout_job() {
> 	...
> 	if (!xe_device_is_in_reset(xe) && !exec_queue_killed(q) && !xe->devcoredump.captured &&
> 	    !xe_guc_capture_get_matching_and_lock(q)) {
> 		...
> 		xe_engine_snapshot_capture_for_queue(q);
> 	}
>
> 	if (!skip_timeout_check && !check_timeout(q, job))
> 		goto rearm;
> 	...
> }
>
> If the held-off job then finishes cleanly, xe_devcoredump() never runs and
> snapshot.hwe[id] and matched_node stay populated while captured stays
> false.  A later TDR on another engine class overwrites snapshot.hwe[id]
> with NULL without freeing it and overwrites matched_node, leaking both.


b6f68cd253fe ("drm/xe/guc: Skip unallocated LRCs in exec queue snapshot")
should handle it.




>
> On SR-IOV VFs, a hung non-context-switching RCS shader also sees recovery
> grow from 10s to 15s: check_timeout() clears job->held_off_since at 5s
> when sample_timestamp is U64_MAX, so at 10s job_held_off_by_preemption()
> credits only 5s against the 7.5s timeout and rearms for a third cycle.
>
> Unstarted RCS hang recovery also doubles from 5s to 10s even with no CCS
> activity, and neither Kconfig.profile nor the commit message mentions
> that DRM_XE_PREEMPT_TIMEOUT_CCS affects RCS TDR on GTs with CCS engines.

The RCS and VF latency increase is the same tradeoff discussed in the
previous review: it only applies to jobs that never start or a hung
context on a VF, and it is bounded by one extra job timeout step.

>

