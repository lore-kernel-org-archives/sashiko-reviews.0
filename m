Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872473;
	b=gHOgrbPEDDyRyaH0HwcHr2gMdxedmKEn2Gcg3mN6uphCu6Delsdtt6ij4chVYz6+oonk
	 Pl/7agTaxZlnvfWEC9/H6fFrNWQSegX8afeYxIs7kM1nGZpp/JzUOUksooTnYQDJ4HPa7
	 /O1qkU2GEbNL0waRko9/nYe/dC2lcFs+PbV/mOVN9o9pat9KrVrqPLo2ceY3t/1Zb/XQJ
	 YM9s/1jjzmMdof591VYYA7T2NJYG1TvzyfFCk7WP8mOymO6jd6xKxxxvP5SDH4w/vwpIH
	 i08yfyGFN/+A3m3KrbwpFrIT+6ss/P9dYylzgb+aYkpHPNVwPI8YFTXjOXfXORMVEWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872473;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=C1r3op0hCl4D6H/ToGtzwQEk4cOnS5yLvhhPS2ddC1w=;
	b=LIAPJZGNwqSbqg0xGm/heSjFP3q8n6SJQIwgYM5iJF3X4Y1hJ5O/rYKo1hm5mKM2Nugz
	 llupJts5p1ym/KTt7qFRhRRUh1muS1r8MpHuengOnudv/adlDBbyKmyOee/wxFISJqvm1
	 hK4575Ox8MQGrbu2i8gSe/4RMaMcpWcRSRJhIaN5H4nipSChPdZ1mWGi8+qQiMKzAzPkV
	 XCD2iropV8s0uSrVCT13WSiKEjvBYeeY5d4F8NM3WC0fBcIYFp0Sc9lrufsRTeJ5V40ky
	 u0CELIV5gkpjXfTN6iTaX1SVb/yu+/J7lwNUPGLGIUHhI5jj8iS2y5C6KN961Iz/+Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=fcdz68iE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.58
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011058.outbound.protection.outlook.com [40.107.208.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3710606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 03:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3710606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=fcdz68iE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K2gkSTeMBMQqyMmX0T0L05TdORXHbTJcq2MoXgGdBuxW+DScNVyM1gsqcBgWJVsSgO00WzfQ50nk8ZRn3PHoqfZVUdmJGulSqhq4XxglCz2iS0ayhkyv0K33tr4/TmKmcOYk60ABFcYs3UeykFvopYDqpfNVPuEO1D4Qg/w7iJ2g1T+2KWvVi/9lN3cSR+Y6adcgtOU57M0lWBiymH3YTLDDvTwGHIgjxgsYTISl0JIQqYRye1Q59eLSG0EL6i632DDd0Bg37rW2cj4Pa5zlhOGYZfA0zKSN72TmyDw7phqB6GwEKJCj4MV7AirRuYkRnGJK9QwtkSqZAFH55De3hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C1r3op0hCl4D6H/ToGtzwQEk4cOnS5yLvhhPS2ddC1w=;
 b=dGDrlXP2S4tkMy6BUUsNf4LMoTGmwXUhqXZE5DaJiU7+8DKPy5BtxoyAZzVOwsIaWhNs8RGEPmpr+X5P259aYzSjkUO0mPvBQYM+5NhTfYzpHd5WyUJBpnnm2OTI2hXTeFWvVfpH0p11dJlz4PCz8ZNhw7pO2lVv8OM2hSo875twJJ+XOFgGEcRTl/5wM5RLE/nKI1kK2ztCcKBc6ERjxlR0RRqUOvGfLYUC+z3dr7eB4GnTCdMQZd0Wc/md07nd8q+5Hi9iLvw2fLwUobaFXGoQDeH4R2BoM7Zf5eS/gbdkSA28+YDFm8sheEIWHTPu7c81zhxsbqeB4O0xFrUnoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C1r3op0hCl4D6H/ToGtzwQEk4cOnS5yLvhhPS2ddC1w=;
 b=fcdz68iEoXPg81tMQGfyuzTkGq7HL7dpCVY+d7TX5C7tRnPOv6X42MnUwXe6x+K76IbqV3c5IwBG1yqvkhn+alp12xSfZOfSgY1wVHsynjWPvYM6iU2bQExkvabQuu+lm7Iq5F2YzFCKfoDMQI1WTAvA92dChb9YHzRgDw99pAV9j6DyoQKstVxB77fuH3FfyL3mKjCRjTPjJyq4IOyiLFmhk6TtA1ZiQXwj/sQsuu2vvWNmWFjjxHYcIUd4XUdwa0HRiTWjW9oHwsUsVtYsU7BizA0A22Y3aY4bIX2l2j/7pmV4a9PtWCRoLbDGoiCOwPwgyEzaJ5H9T4CNgZPEPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by MW4PR03MB6379.namprd03.prod.outlook.com (2603:10b6:303:11e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 03:14:27 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 03:14:27 +0000
Message-ID: <7b908d3c-d1d7-4465-8d73-8ccdb328cac6@altera.com>
Date: Thu, 10 Dec 2026 11:14:22 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] firmware: stratix10-svc: add FCS random-number
 command for Agilex 5
To: sashiko-reviews@lists.linux.dev
References: <20261127092808.15537-1-hang.suan.wang@altera.com>
 <20261127092808.15537-2-hang.suan.wang@altera.com>
 <sashiko-outbox-236995@kernel.org>
Content-Language: en-US
From: "Wang, Hang Suan" <hang.suan.wang@altera.com>
In-Reply-To: <sashiko-outbox-236995@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI3PR02CA0013.apcprd02.prod.outlook.com
 (2603:1096:4:295::10) To DS3PR03MB097838.namprd03.prod.outlook.com
 (2603:10b6:8:546::7)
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
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|MW4PR03MB6379:EE_
X-MS-Office365-Filtering-Correlation-Id: f7db82d5-0303-4938-1ee2-08df566bb30f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|55112099003|22082099003|18002099003|10067099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	nDkYe8Bdmn4rf6kcKWthDkCcIvtuvv+3bQwoj5SAzq9qgFsln782i5qE+QkcXXHcbKgQZ4EI3iUNELv79KFuypTRE13L43X5ymzjJxkeQX01IIKZS5fawcXBbQ1+/LmuOcRlioLdgGr38B8X4IBC4U1gTb7ykuV6ycQberO9HwURrRDySXN/C/IUw+xyPCYjkS21KyIB6Kt+7Itl2Y1Besg0A08zBwv/FSKd5TrsXXlie3SuFFB4j/Q4VpEblVOH1el7C+oUp0lWq94aO4O3gyfFW2JwZuGM/DdSr6SsK6fTfjdaiof/ZrtxxMNAutQK4Q/oOwLduoNX1xcTS1J2YMtePIw9Xj7e+JuDQjoRJ8MebM5J8t0HHRwq5Yq1X18lIg/w1i7uRLdL6RYyfsRl9Nbh+EFBKQcQ9FA5jnW7yLnOSCF+32gJIyPGmdiHf2cRgADbXutH2XABrMvP6mTdQdEaTI0WLAUN0AVUQVJQ//lfXYQdQuS60+3hPeoX5TzKXvumOIC6Oa8rW8upVRwF5VDimVbNOeNA4Oi7NsZJD7wtUUHQlEeSTYoRczgXp5KThPNjep7Pm90WOuY7JgzA71edmykx6+0eyib7f6ZuqVccInVHeqS0vYyqf+Jz7yHOa7hxEF4IoyIf/V/YCkkqb5GybNbFsdGyTZ5b1bi2rfM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(55112099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?enMyYU95Ukp6ZVpEYzNzVVVSTThwV1c5ZmpUUmY0akNhZ0lkUS9oOXpUS2Qx?=
 =?utf-8?B?MFppYU5LWmR0RXZadmhBV1dYdG5OcTkvUi9DanJiQktlNkxDb2Z3TUJtZ1hx?=
 =?utf-8?B?VHozTU1Md2h4VGlBZFBZSWl4cC8zRk9vaDFQQkRFNDFBdmFJdldoaGtNMXdX?=
 =?utf-8?B?TWhxY0FUWUt5WVJzWXNQdzdVcFBWMUp4V1hrZVZSQ01GbGYxTlFmd3praUty?=
 =?utf-8?B?dkwzN1QvWElHNlFoKzVqdi94ckVZRWN0SmpMbE9aeFdLM1hzMlF2UlVnVEFl?=
 =?utf-8?B?MXNuOGFLTHdhcHg5cldXVG1pSk5LTUx6UldtTDdpWk1iaUNmZ2VGT3JNaTFx?=
 =?utf-8?B?dlJqMkVxSEJUWk5aVlMxbVJ6VW5VYW1ZOGVXYWVmaEhFVVFIOU91S1dmT3Zm?=
 =?utf-8?B?MTR4bnhDam81Q2ZDNEwzdStJT0VjclJadmVTL2tsZlhYSmI5c0Z3RDhpWTBy?=
 =?utf-8?B?SlFZWGpYeUlHVkZiTWVna0FoQkFqbnQ5bUVIclFaZDlVQUVleFFSMkh3YU5T?=
 =?utf-8?B?S2xBTEs3RFdiY3JnajhSbG1IYmRaa2VEdTkwREJUdHQ1alEyS2FWUDc1R05q?=
 =?utf-8?B?V0QwbnRDVnRYOW9XT0xxV21nQmo3ck5peDI5cVhma0l0SEtlcjJJMEVJcEdu?=
 =?utf-8?B?MWc0aUVLZXBQOUJLZG9VZ0VFdkhSbFVVS0FVYVdTN09sbk0vWldmeUtUdzNF?=
 =?utf-8?B?VjFQSERZQ3BrUXVsWThJY2JsRi9FTGZPWlhiSC9tdC9BZHVsT2E0NmpCK1Ba?=
 =?utf-8?B?bHRqWXJGZWExYTRpdE0vdTBOUWx0RFVYZ0dCQUNwNW5hN3VJVVJZaElrK2FZ?=
 =?utf-8?B?cXVBOEdySWIwRGl5aEJDb1JxMEM5bkE1ZWR1MURsTXRuUWd2enFBd0gza3Rr?=
 =?utf-8?B?OERxWlUrOFhHTnBxNVNGVG9Ga0pSK1p6T040ZW0yUDVjbGE5dFpSR1IvVkxR?=
 =?utf-8?B?N3JNTkxXZUhOZDI3QUNBbVlXWjZYdzdob1FrdmVsRDQ5UXc2WThzaGNxQXB2?=
 =?utf-8?B?c3VFaytqckV2M1Z4SUVNVFpYR3BYWjJnOFU0UnhJU25Ub3QvRkdVenVqRlB2?=
 =?utf-8?B?bGJrOVBkY0hoOFE3cjFoRllIY29tam1ENGc5RjBtbXFpWENZQWJrend2K1Y3?=
 =?utf-8?B?TG1QYTdtL25xcWEzODgxaGxHNUpoSVVOTVdQRDlMYjhiZndweU5URWo1NmhW?=
 =?utf-8?B?TzJNM2wvVlE5V2JGTDBtbERiTHBhVWxMVm9HbEdKa2gvMUhyQWdTTjZKMFRk?=
 =?utf-8?B?dE5rbTVlZEZnQVRQSFdMNHdUVFY3OVRXZHVBRGpaMVZJcnpwMi9yY0Q3dFRi?=
 =?utf-8?B?K0ZyLzRFclhadkwydWNTbW9YMDh6Rlp5S2NyTE1sRVdEK0ZFK3I1Yjh4Snln?=
 =?utf-8?B?UTJaKzM5aTdFSUZ2NHRoUDlKRVJJbGxTbzFUaG1aWlF2eFQ5OFREbjROZEp0?=
 =?utf-8?B?V1JPOGFUc3djZFE5MFppeUhhazdoUUVYeXZrN3JsZk9SdFgxMHZlak9yWXEy?=
 =?utf-8?B?dGxaSEo5Y1Zjc2RZQ2VYTXlDUFg1bVFuUXpKY3VSWHhRdVBWU2RMVklHa2xa?=
 =?utf-8?B?SnVOMnRNd1BWZTRremhwVnBRa1RWRGE1emZnOG9xZ3IxVGI3Y3BsRW0vcGJI?=
 =?utf-8?B?bDVQanVDbVhQZ3MrRHNNQ1JlRFEvMWNHTVh6eUZ0S3pNNHBZSEdzWFhYNm1B?=
 =?utf-8?B?NHNjWEtIUzZIWFAra3J5VEVCUlpqUHZoTWVFdU1RL2hvU01BUjZTZ1J5UnU3?=
 =?utf-8?B?T0pnNGVrdWhOTEo2dEpvNzRCRm5ad3pCMzF4LzVUMUR2UXE5UnFEUkRFQk83?=
 =?utf-8?B?YmZjcHJDL3FxMW53bHZad2lISDNKMERqT05uc1d1RFhVbDVFZEdLUzR5T1VB?=
 =?utf-8?B?aFVlb0VmQ3plaFNuNnJRb2dybnYxdnI5RzIyVThacWtBU2Z6encyNm9NS0dq?=
 =?utf-8?B?cjhJMmVMb0NpTXNPWHQrdytMNm5CRXRrclVZUm94L0RkcVlmYVh4Ymlpc0VV?=
 =?utf-8?B?c1BNRU1CMzZUWGI4YVJFWEtIdk8zTXVRMTlsTEk5VFVzUVZTRTFEUHpwWDdo?=
 =?utf-8?B?T2RITE9HUkJXR2lQdll1Q2hIQTNLTm0yOHM4S1A5WUI2b3piaHZETjFkcG1k?=
 =?utf-8?B?Q0xjK3F2NnJHenEzeWxlZndQZlhBbTlLeHlydGhaYmpiclUyUW91RDBvVDQv?=
 =?utf-8?B?YWVwSmFJdGxkbnQ1TWhpWk1BK3p2ZGpGM3B1Z0pSVlZtUWNiUkk4MHJVakVU?=
 =?utf-8?B?VDJyaGtZSFQ5NkhabHBjcHpPUFJoak5qUUdEMDJ3RkJJZXpLa2R5OGVQMDky?=
 =?utf-8?B?S1Vnc0Z5ak5VTVF2UFZMN3FNbUtCd1ZiaGhlTFRhUUZ1NmNMRXlhSWthckRr?=
 =?utf-8?Q?qq1GItOAonEiAv2M=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7db82d5-0303-4938-1ee2-08df566bb30f
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:14:27.6755
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nsQZSJyOygGRiZKk6RiECSan11NkaBEjt3rKQBK4ZTBo1A0SYtahf7LfsjtLqlDKDIw21K2+rspXRrSVPJ3E0+lxmWzVhfYz2c7XPtdhlq4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR03MB6379



On 27-Nov-26 5:41 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] firmware: stratix10-svc: unchecked svc_va_to_pa() in
>   stratix10_svc_async_send()
> - [Low] firmware: stratix10-svc: missing
>   COMMAND_FCS_RANDOM_NUMBER_GEN_EXT kernel-doc
> --
> 
> commit c0a1d02e8645ffb7a27140a1a15768caf7cd4db0
> Author: Hang Suan Wang <hang.suan.wang@altera.com>
> 
> firmware: stratix10-svc: add FCS random-number command for Agilex 5
> 
> This commit adds the asynchronous COMMAND_FCS_RANDOM_NUMBER_GEN_EXT client
> command and corresponding SIP SMC function IDs to support the Agilex 5 FCS
> random-number primitive.
> 
>> diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix10-svc.c
>> index 386673bc093fe..d6d1cf19d5a56 100644
>> --- a/drivers/firmware/stratix10-svc.c
>> +++ b/drivers/firmware/stratix10-svc.c
>> @@ -1643,6 +1643,13 @@ int stratix10_svc_async_send(struct stratix10_svc_chan *chan, void *msg,
>>  		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CLOSE_CS_SESSION;
>>  		args.a2 = p_msg->arg[0];
>>  		break;
>> +	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
>> +		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT;
>> +		args.a2 = p_msg->arg[0];
>> +		args.a3 = p_msg->arg[1];
>> +		args.a4 = svc_va_to_pa(ctrl, p_msg->payload);
>> +		args.a5 = p_msg->payload_length;
>> +		break;
>>  	case COMMAND_FCS_SDOS_DATA_EXT:
>>  		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT;
>>  		args.a2 = p_msg->arg[0];
> 
> [Severity: Medium]
> Should stratix10_svc_async_send() abort when svc_va_to_pa() returns 0 for
> args.a4?
> 
> svc_va_to_pa() returns 0 when p_msg->payload is not a registered service
> layer buffer or when iommu_iova_to_phys() resolves to a physical address
> above U32_MAX that the SDM cannot reach.  Without a check on args.a4, the
> SMC call still proceeds and passes physical address 0 as the destination
> buffer to EL3/SDM firmware.
>
svc_va_to_pa() can only return 0 here when the buffer's physical address
is above 4 GiB: the only in-tree caller always passes memory from
stratix10_svc_allocate_memory(), and svc_va_to_pa() logs an error in
that case.

The zero address never leads to a write at physical address 0. Current
TF-A rejects a zero or non-DDR destination for this SMC with
INTEL_SIP_SMC_STATUS_REJECTED, which stratix10_svc_async_send() returns
as -EBADF. Older TF-A releases without that check treat a NULL
destination as "no caller buffer" and keep the response internally, so
the kernel buffer is never filled and the read fails with -EIO.

> [ ... ]
> 
>> diff --git a/include/linux/firmware/intel/stratix10-svc-client.h b/include/linux/firmware/intel/stratix10-svc-client.h
>> index edd7953d5d082..c924dc9a6ef2e 100644
>> --- a/include/linux/firmware/intel/stratix10-svc-client.h
>> +++ b/include/linux/firmware/intel/stratix10-svc-client.h
>> @@ -202,6 +202,7 @@ enum stratix10_svc_command_code {
>>  	/* for crypto service */
>>  	COMMAND_FCS_CRYPTO_OPEN_SESSION = 50,
>>  	COMMAND_FCS_CRYPTO_CLOSE_SESSION,
>> +	COMMAND_FCS_RANDOM_NUMBER_GEN_EXT = 81,
>>  	/* for extended SDOS encrypt/decrypt */
>>  	COMMAND_FCS_SDOS_DATA_EXT = 82,
>>  	/* for generic mailbox send command */
> 
> [Severity: Low]
> COMMAND_FCS_RANDOM_NUMBER_GEN_EXT is missing from the kernel-doc comment
> for enum stratix10_svc_command_code, which causes a kernel-doc warning
> when building documentation (via
> Documentation/driver-api/firmware/other_interfaces.rst) or with W=1.
> 
will fix in v3.

