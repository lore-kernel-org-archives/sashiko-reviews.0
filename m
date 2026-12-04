Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796367178;
	b=DIJyxzxoVu0/YyiSkc3XBvE7iLSAK1s+uWvPB57qc5seDnW1zto1jVBDEZMi1YcRgefX
	 ur1j4w4cYFDg3ra03jx8K6pcp4m1gXbzehISdJZXW53P0Q2BpHY9VMwF6p5e8/kX51eO1
	 xxwfM0hrLN9jP+JgBH5MknD0PUQD+yJWO06DvUNp1PdW0w4b5yQ65woU2p9oETTtCQm6c
	 gVRDZvFTnUIKEwDl0tMkPA9eQEsL8pKt1Vava8fjhALDwy74j6YDwi1+A5ekDWW24oyc2
	 pfmVYAzKbGvclT18UetFj5G8IaV3I8Wi98IzSa9S9r1Af7dN+Qakg6XSuF279VoRMgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367178;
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
	bh=tq5YYo45d7oldqc2i+lnInjJkIicYtWRm/61IfngWX8=;
	b=WGd+QzzVJ2EiLrlI0WuJPHDTG7FQgqpoJUO8SNKSQRsi6Bio+DBUFfgEYMY3xbuVrdeQ
	 0I3TwxbngRFkmIkC18AN92PMqNiM+Iit3rhKfaGmWEdg0eeM7jcaDDjZcZuP3ldYjQDO1
	 D7QT4oMNNkqwoNsbX/2s22rCrQUAbmzq4f7y4w/oDlyD86CMjDNFUigBQpS0Mfp1NsjmL
	 VMBeoF27RNMd5cO1PK3r7CURifOQ2rRxeyJhJJFBBGWX78QezceL65IPxef60KmUIev0y
	 NiFlzWiKWxbuuKKArKWUArgO1oNeuG/r/gx1FWIeTUUxjqGtiO+JjCRPZyQAEusfz7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LhzSd+UJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64131606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 06:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64131606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LhzSd+UJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796367179; x=1827903179;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=tq5YYo45d7oldqc2i+lnInjJkIicYtWRm/61IfngWX8=;
  b=LhzSd+UJRbDjIZ4G7kZGCVvx1Of5iDSO5bVnH2iyD1VO7yKYfoIfzlEX
   s6zDc3yZf2b39wIa1UhWj1RrkAtBulM8HjZqjjWAOVLiamsx9oezopvFJ
   G0xR1U5MxO/mqLw2Yyrx4NSI1bhn6ENmzS0wVTY7FHI7kPMVQttXiJUZM
   0de5bxVgVI5sw+0qoA6Ps+1zOxwNCoXqs2YNxQm/T5XMPHCBrx21+URFe
   uKezuYZx2YG3U8/31PmK4/mG5oI6U5ziD/EsINoXTT6qK+kc50FaJyTQi
   1xhiAK9FJGw6Z3HBtya2U/shKMKSEqqln7P03Tu3xX610rcT580wUwQik
   g==;
X-CSE-ConnectionGUID: ZrYKFOZuQLijl7s+IwIwPA==
X-CSE-MsgGUID: OECh8d8jTEuHo3tL30uU/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5259819"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5259819"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:52:58 -0800
X-CSE-ConnectionGUID: 69YCEFKVRgCT28cHJzwvtw==
X-CSE-MsgGUID: FeqHYPrMRj2tJgeIVIJBwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15765063"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:52:58 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 22:52:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 22:52:57 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.13) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 22:52:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oyWRelUHpzxl7ruCSRqXDe5RiWHTArh11LNqkiZBS89KsP87GNGqQziSZiXSVjMYt3d+kD52HnH9swgh/1n3oj4geQ2mshR8fFyFUKIDKGVWtA0bAhLq5cgQKajHmvG7uPNf1U0d2U5DTT6ZURNYJA6kkoQlxBLfc24o4sm1+V++6EjJ8WichiaFje4PO7Glw7+c2A1kBauSDDpzIbalhjOjU59SUwvcyInNqbt0s/K217GdSFRqvRI8aSFrTPcuBmQ7qgfh4183RbmcT3x6WVkhSIOKUUaJcjqw27PLiau81QxMkItDrV6p2uM2O4nXpJljcgTZXuOLXyxbsoTOWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tq5YYo45d7oldqc2i+lnInjJkIicYtWRm/61IfngWX8=;
 b=lYb+z/S0Jjtt5ILFXC3WN9jMOaLchanqU588bOHwxUV2iQ4tDkKnUakVX2rJUrBPAfl1MmxwgTDfNMSxmneDMgdlkfJVJXuHicBGvHIcZuvJccVfEcDjEXBKp/hr+4yCMXHRiBW5px5LT7nHOuXbs/nWKnEc40prT99gqlnu/WbAOMP4YgWuCTD/VcGYv7dVkzehQBsRE/Z8fWiDPhob5kZB6wS7bfFullBn7npQ9tjcyRxvUXnpuKhtMTXr4mxjt0t3pkQNUnzuVD7Z1Iy+7w/ARp2kqYTTsAT4yoT1XYXChv9wdi/cMleZj/WtVIHs1jcDY5ouF9G5e2slKqwOKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by IA1PR11MB8197.namprd11.prod.outlook.com
 (2603:10b6:208:446::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 06:52:48 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 06:52:48 +0000
Message-ID: <04497039-68ee-4ea5-8e36-e2488de37080@intel.com>
Date: Fri, 4 Dec 2026 12:22:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/xe_late_bind_fw: Correct fan count parsing
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261203163646.2672136-1-karthik.poosa@intel.com>
 <sashiko-outbox-248231@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-248231@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0080.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::7) To FT1PR11MB960200.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|IA1PR11MB8197:EE_
X-MS-Office365-Filtering-Correlation-Id: c064f65a-e8b2-4e5a-086e-08df51d334f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|261102123227099003|261021121427099003|261026140227099003|261022115727099003|261026121527099003|261028144727099003|10067099003|261022105027099003|56012099006|11063799006|261009223027099003|22082099003|18002099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: l8QmlZTui7nco2KrzLgnqmJ+OhKxCyPqwulOkkJ6QVlCdSPNh2bFamLck82VVCcTvDHfFuKXNpLazihu6nMBCCrQKhaVmOm6dHj8DgcGdT7Gg5Wl9NhEtf9YhDA8hNjbrmjFAabFkl8EhCqt9CKr8f9ekbaZF2Nx8Ns8eysFKQJo+h1+9N6Sd+x9oIhMw4IcoCjghg6PnBV42+zR0TPIXlpnYDfFYHP93a2xsWINAhbmx0I5lWqtej4Utc/fFkD/rnfFxC/TqTEnrimKSn+QhV5hKQEdnD9v4jHfW0PwOPp+q8pR4Writnm9WDXoz6aead4NJz/CnMTzc3pQySb43vlERQHvLgkkSGukDO8qH/r/rPpxJqkuyezbf2n+RZOfQoAnP2TM4M9c4VTgbB7w5pikHLShqdu/gw3KQ1YW9elVGqtFvJ0eqWLMge++I1J5HV3CgV9krYiKIsKdJyoLIEHbefJXSHfvp6W9zH9+sMoQGICETVyL33yWxiNDr81GEdUJzGt0hVVRqJa63IHA6nPeu7iSZ2TG+OrSaaYb2C0q79sL9iv3pRV/wa/bCD47DhjIwI3ugSXjAA8/qDBsJWDdxm6JpAVlb3OSjr55PdiAgNIP6mrnv+CdqIG5rx4/NPhdnloikan4Xdh/RBH0ONyQC/yputrDV0gGxzRVl5Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR11MB960200.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(261102123227099003)(261021121427099003)(261026140227099003)(261022115727099003)(261026121527099003)(261028144727099003)(10067099003)(261022105027099003)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QUNkeGZyKzNKczJIN0ZEK2k0dnAwaFN6U08xZ2xZZ05VeUhGSlJONkNFNlow?=
 =?utf-8?B?d1hmQVVZYkhIOXRjWU5RbTIzc3NoSlFMVzlIYk1mc0ttYk1XNlN3eXkzR0hL?=
 =?utf-8?B?MFZydHJ5VWRySngwVXowK0VpSXhBSCtWOVFndXZtTGRhRWYybnJpRTBLVlpU?=
 =?utf-8?B?bVdZVFp3d0Fra3h1VUg4clRxczd5UVh4RWpFNWtWdFdvbys1T1k1RzRlakZp?=
 =?utf-8?B?T2lpMUF3YWlqY1NDUnlocUJkWVE2bEc2U3ZzQkYzNGhmTUtIRTE4RWgxc3Q0?=
 =?utf-8?B?akFWc1N3amhpTDlEZGxvRlJWQzhRL1BDWUVQWFRSd3hiRElpMjkweDc1Wnpx?=
 =?utf-8?B?WTU2NHZhUkhnTENMZUdQeUpPblpDazVFUThZeGFTQkptL3QxUlR6ZHd6SmNZ?=
 =?utf-8?B?emI0R3k2R3RlaWhCdGdtaEpFRWNlY21TRjdFNFgvWVlYWEtBMjh1dkNUVDh0?=
 =?utf-8?B?cDVwa1QxTGY2cWJONEY2N3JwWDEwdUoyQ3FGWXpBNWpVNVBDaTFWWkNaWmhY?=
 =?utf-8?B?SU54WUtGUy9kSzJnbTFMcFRlYUFkNDdLeG5GVmxLVjRPQ1phek5LNXloYWI1?=
 =?utf-8?B?NUQvb2dWeXpySnVLQjNFNHQwMnQrZUNnWk5mL3p4NVZ5V2ZmMWRITEdhTG5M?=
 =?utf-8?B?eWh5Wkh3MTRGVHdPRXdlcEhDRU1DL3VCV2V5MjJpYU9IMVdCQ0hIeWZZNjZu?=
 =?utf-8?B?NS9FQVlyQnErRXV5TGhKc3YvMitMeWpaVnk4citkNTdIOG5mK245ank4aVBH?=
 =?utf-8?B?VjQ4NzE1SUYvQ2h1aENsK1J2SzBZQlh4dDVsNDhYMHBhYkNCVFFONlNBM2pm?=
 =?utf-8?B?cGprdlJqYnV0N0U4bEdiTm9ORU9tbU1TY1ZrcU42bVhoVUl2Z0l2dEkvNmI1?=
 =?utf-8?B?enVpNmNBTExxb21VdFF4SEZxQlM5bkY1ZUhkUnZSdGlobWUxMnF0c2lEUDJl?=
 =?utf-8?B?MHIvTFBuRU15M3BqblpaYXMxYmM0QW9zUE9SMzVkYW1yWEdQbXk5U0pITitZ?=
 =?utf-8?B?aUtXMDJYUWNRQ0ZsS1RHaVR4VUhuVFNsbFE2Y2V6dS82UFNLOHgyODZDZG40?=
 =?utf-8?B?RUQvVTdLbWRzdnFaeTI2WGhOSFBXMG11UU5FUXYvdk1rN1pRTlhHcHpxRzNF?=
 =?utf-8?B?S05iTUFUL2ZreEdieTI4T2dMREpxbFExdzIwa0dRM3c5VDk1THJTcm1YZTBv?=
 =?utf-8?B?eG56QnV4MW9OLzgraTc1aERaTWRmeElOZnJMejhYQ3RZMVRZMkxkM29uZFhD?=
 =?utf-8?B?ZkZXVDkxbkpjeE9BYTR6MzhpM2RobkdsakVCTW1VTUlqK2Z4cVRQRCtzWlp0?=
 =?utf-8?B?blZKVVdhUVRKNlozbzVrdTVQL3lzNVhhZUFpR04rdW4yOVZMK3dUQ08wRm1r?=
 =?utf-8?B?MDh5V0NaRUZmSEFwbzcrcll5K09sUlR0empDNWovUUNmMDZVdUYrdkJ3YXlk?=
 =?utf-8?B?UUloWlhiOHdCWFZLa3NxdlJoL2xvUWRTMGpKSys3eHBmUHg5VjhkMUVTS3d6?=
 =?utf-8?B?VTl3T2kwUm9sdmVlWVN1bGxSUjhmNjRjVDgyREdxdUpMQnptQTArY29rYkti?=
 =?utf-8?B?V01IU2lJVFRiYlI1RHIvU0h3WWlYOUNRWlBob001YjBaSm5zYVR1NFhuZTA4?=
 =?utf-8?B?am5HaVpoSGw5WXYzYzJvZmdvVG5ad0dvcHhBM0ZSS0E0Y1BBYjZQeUVUSjdV?=
 =?utf-8?B?ZnhteUlBeUhhS2RCaXRTMlV3UVJkS0sxUDlNRG9SY2J5YVdKajg4ZGhqM2pM?=
 =?utf-8?B?Uk1nbXkwOHJvNXNadVBrY3cydXErTTQvZXYxTkJvdVYwMERSNVFRaXJzeGh6?=
 =?utf-8?B?eGlDdFpySk5wcjYxQlB1Y3Bsbmp6UFJHMFcyZkZRLzB4WUJZNm5wdi9xOCt5?=
 =?utf-8?B?ZExqZCt6TGd5TGFoS21kMngyaDI0V2NGNmw4YjRTQWx2TnJwUVMrNzJWRGoy?=
 =?utf-8?B?M29WVkhZYnl1Ry9HL2FGZUdjRDk3ZVJtcWpBdG43Y0I5ZUVaMDFZdWxFRlB1?=
 =?utf-8?B?cWgvWm43d0s0QS9SM1lHS3lhcmRDMjd4cStzZnAzaUsva2xTVWtkcEdhb0ZC?=
 =?utf-8?B?NWExaU9lM2NlR1dIVzczUzN1V29qMFpHQ014aGp6emliUE5GaExMZjY2YXJQ?=
 =?utf-8?B?NENpcDczaUkxQS8xbUFvUFBZd0UvWFVtb1FGaHVlY3BxanEweGZSRkp3ZWhU?=
 =?utf-8?B?OW9qdUJjc2dLSDVOTkRXeCt0aVFWcHp5QnZPSzNVdE5BUkdUK3JSRVhhOWM3?=
 =?utf-8?B?RFgwZjBvNVRFaXJCSEVaUnhqbzhQdW0wVW10cExHNHprTVhvdWdUdnc1ZTRK?=
 =?utf-8?B?N29hNEZoUVd4ZzFUemRPSzhzd2xkYTIxVTdiZmVOTWQ1eGY1bGZjZz09?=
X-Exchange-RoutingPolicyChecked: KbjaRqjzeBFYWg9KDOkMMYVGBjwdQ+WRcPsLGuqcs5WiOmYJXSu5WzipN2cXPYNHTEmAxbD5J3nMB9jw2BzEQ12yMEXNi7R23wVz6K80w+UNbvV4lb26bmHmQ4dYf8TAGJVOchWrki3vlc5uhS6JCAXE6BA9oM/yegtn12hmHSI7tTnueecyQrxKVt6vHaxj9LI2GX5eRufWxjLlKld3OonfbIx4nqhe8ep8DAqaPGIonds0/9ulytjtsF4NLhpxGZDs7MRg2a6+qKrGgs4JRRYzDbsR6SBJn81ZC7NjSE79TYfSoyFSdMomXrQ/B0K2p4mhVqt9QiJPEA0iXcQtdA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c064f65a-e8b2-4e5a-086e-08df51d334f7
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 06:52:48.1428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xA/MtXKbpdj2nHklZygBGYeJTRHRMWy4sKl3bL+s2Zd4EJ9TisHadqyNk4JRL99LePe1HeWAswDreUcewxmIIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8197
X-OriginatorOrg: intel.com


On 03-12-2026 22:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe: inconsistent FSC_READ_NUM_FANS bitmask vs count
>    parsing on Battlemage
> --
>
> commit 133e36e73163f5120eca6f3253d97ab200fe4b2e
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/xe_late_bind_fw: Correct fan count parsing
>
> This commit updates xe_late_bind_fw_num_fans() to count the set bits returned
> by the FSC_READ_NUM_FANS pcode mailbox command with hweight32(), and zeroes
> *num_fans on read failure.
>
>> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
>> index ad39383a7e41f..13516b3a1be34 100644
>> --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
>> +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
>> @@ -226,9 +226,17 @@ static int xe_late_bind_fw_num_fans(struct xe_late_bind *late_bind, u32 *num_fan
>>   {
>>   	struct xe_device *xe = late_bind_to_xe(late_bind);
>>   	struct xe_tile *root_tile = xe_device_get_root_tile(xe);
>> +	int ret = 0;
>>   
>> -	return xe_pcode_read(root_tile,
>> -			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
>> +	ret = xe_pcode_read(root_tile,
>> +			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
>> +	if (ret) {
>> +		*num_fans = 0;
>> +		return ret;
>> +	}
>> +	*num_fans = hweight32(*num_fans);
>> +
>> +	return 0;
>>   }
> [Severity: Medium]
> Does xe_hwmon_fan_is_visible() also need to parse FSC_READ_NUM_FANS as a
> bitmask, or does Battlemage pcode still return a count?

It is already parsing as a mask, see next comment below,

BMG also returns a bitmask.

>
> bmg_desc in drivers/gpu/drm/xe/xe_pci.c enables both has_fan_control and
> late_bind_mask = BIT(XE_LB_FW_FAN_CONTROL), so both functions issue
> PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0) on the same hardware,
> while xe_hwmon_fan_is_visible() still treats the reply as an integer count:
>
> drivers/gpu/drm/xe/xe_hwmon.c:xe_hwmon_fan_is_visible() {
>      ...
> 		if (xe_hwmon_pcode_read_fan_control(hwmon, FSC_READ_NUM_FANS, &uval))
> 			return 0;
>
> 		return channel < uval ? 0444 : 0;
>      ...
> }
>
> If FSC_READ_NUM_FANS returns a bitmask on Battlemage, a 2-fan card returning
> 0x3 satisfies channel < 3 and exposes a bogus fan3_input sysfs attribute that
> reads BMG_FAN_3_SPEED for a nonexistent fan.  If Battlemage returns a count
> instead, unconditionally calling hweight32() here miscounts 2 fans as 1.
>
> Either xe_hwmon_fan_is_visible() (and the XE_DG2 override in
> xe_hwmon_pcode_read_fan_control()) should parse FSC_READ_NUM_FANS as a
> bitmask, or the hweight32() conversion should be restricted to platforms where
> pcode returns a bitmask.


Please check with the latest code, recently merged fan control patch 
series treat its as bitmask

272 /* Check if a fan is enabled based on the fan_enable_mask got from 
FSC_READ_NUM_FANS. */
273 #define IS_FAN_ENABLED(hwmon, fan) ((hwmon)->fan_enable_mask & BIT(fan))

1296 static int xe_hwmon_get_fan_enable_mask(struct xe_hwmon *hwmon)
1297 {
1298         int ret;
1299
1300         /* Platforms that don't return correct value */
1301         if (hwmon->xe->info.platform == XE_DG2) {
1302                 hwmon->fan_enable_mask = GENMASK(1, 0);
1303                 return 0;
1304         }
1305
1306         ret = xe_hwmon_pcode_read_fan_control(hwmon, 
FSC_READ_NUM_FANS, 0,
1307  &hwmon->fan_enable_mask);
1308         if (ret) {
1309                 hwmon->fan_enable_mask = 0;
1310                 xe_warn(hwmon->xe, "failed to read number of fans, 
ret=%d\n", ret);
1311                 return ret;
1312         }
1313
1314         /* Check if fan mask exceeds FAN_MAX and log a warning if 
it does */
1315         if (hwmon->fan_enable_mask & ~GENMASK(FAN_MAX - 1, 0)) {
1316                 xe_warn(hwmon->xe, "Fan enable mask exceeds %d 
supported fans, clamping\n",
1317                         FAN_MAX);
1318                 hwmon->fan_enable_mask &= GENMASK(FAN_MAX - 1, 0);
1319         }
1320
1321         xe_info(hwmon->xe, "Number of fans detected: %u\n", 
hweight32(hwmon->fan_enable_mask));        //treated as bitmask
1322
1323         return 0;
1324 }

2470 static umode_t
2471 xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
2472 {
2473         if (!hwmon->xe->info.has_fan)
2474                 return 0;
2475
2476         switch (attr) {
2477         case hwmon_fan_input:
2478                 return IS_FAN_ENABLED(hwmon, channel) ? 0444 : 0;  
               //visible checks the mask
2479         case hwmon_fan_max:
2480         {
2481                 guard(mutex)(&hwmon->hwmon_lock);
2482                 return IS_FAN_ENABLED(hwmon, channel) && 
hwmon->fi[channel].max_rps ? 0444 : 0;
2483         }
2484         default:
2485                 return 0;
2486         }
2487 }



>
