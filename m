Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923192;
	b=gjjZ+pFU3McNF6WxJMkGbWoNHvMAoS4Az378GnAl5vmr/gQsWmmmpXARPG3fYYfhjddo
	 qHIpGIQQwpJtAWaInGT7On86OfavBfE3hURpyWWAb/pmJY9LszpQ6dIIZ/3+kZp+n8m6A
	 WxZ/Ttt0mL9b5yMdwaIaYi1kvQ+66Q57ThJV3SkreGAzvu0OjT5Oj4VwC3YRF5OePuDn8
	 68Vl0auNbU83kS3XicozanzjNpvhDrXH8afLUbp0tjGGTr/V//D2NdCsPZzZN39qC+0CF
	 m/pnZehcDumZwGlFq2W0RRwEgEfipOZauhH3au23wAEYgOlPswjVwxIBZ03IWUKnVkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923192;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=E+YMzhu5sP8lCJNJ2KI2GbLElwob+1Ufu60jsJ7H3dA=;
	b=fNJnR5i6OJY3/x6DFkdIXHVgdArwbcnSB07RiYv1ehGjGObiDKr0QP5ZSEHvDwoLQUPv
	 YpT/Tvyn5zD/tHo8VfDbX9URMm56eAmBK9cag2/SXFj6XXZXPBf5Hbw6t57beCjF+gKOk
	 890u6sbZlbvhNTU+WefdZjc65Vy6gezSCjUUEBOp2j/3PtHyu/Ec/gK84MmS951Et8F3R
	 YlwlriDZ8En3hpgK66/UYvwfkqfVcgVQChSTNvWYljpdgxFU07Ol8So4cytGgu0zCkeNu
	 qZNkznLKcnqNiN03G3BiJ4tEcBOcr+yLR1gjD2K66PUm+Yf4IHju0tyigwsKFfqGR+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v8IgTdGc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013008.outbound.protection.outlook.com [40.93.196.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA10606A327
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 17:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA10606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v8IgTdGc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wbKNKVydLrstzDrdqdgUYvwgah0rxEK8CiWW5Bo8/Mp0vOxEyvaWU1+P1nszc8Q85jSiQZwlW6DNCvQ5XpNKViqek57PCNqZ40eEC1py3uL/7QJ/nFJUlZPHG9yI0+nh4pP3esXkMqcrcKpRA9kGvqAJx1x8wLTAN01oWFLu+RyNqG2NVG1PKlSa1zXu5DXxgJGXEkccXT0w57f67n2Qd2bSzs01jUYdZAazcT9kIrxjcFC/n0AVT0i3KIk9k7lLgeiAWJocJVpdKmtKpIZhSpdOJhX8ftDwgufSKM+VyeSQOpnT4EQKIkd26smAe13dtoTnsC66n/wQBtP+DBNDAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E+YMzhu5sP8lCJNJ2KI2GbLElwob+1Ufu60jsJ7H3dA=;
 b=tTdaosdorOHERBybDK/mizfmhwQ9NN8c7rOLHzsH+j2LcTnA0W1XruzWyZFGri9fTv1W6OeWlLXkJ3kYDjEMs7EInSrdR00oiC8F7Gt+3JI55ScW/7IKJUJBkKSwev1VkuvTr1pmNHgfpUe7C90B+hcRVZtsam2iBls/7uVOWO/UFUk0H0eraSek429RmCTfxQj6Q57tNNNRhGm3HXAQFDW7ZYvwPP1I/Pu4T3zSpkirHfwWLcHZqLG/+DGyiGagysrlC4a8A45FAMe9T6iP+W2omW+5i/tt7gE8EDdmZ7Btn4CS5GGUWXk+yAQwafFR4xHytLGxNTkUq3aIaJHb0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E+YMzhu5sP8lCJNJ2KI2GbLElwob+1Ufu60jsJ7H3dA=;
 b=v8IgTdGc35yedX1KUSr1UZqwyGDkPfKrU/uzRqAG2gFITc1YzZVG9r7gtor5bYk5rrFCr8JyhOrx0fFpxTVkhE0elKGkkDDL8Tq96WYWEtDWApk9nWY1ixhGY68ER/18ZQ/3PkG5v0DVX3E7fCEE6ZahV74EyaUwUMoUiGbJYic=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by PH0PR12MB7094.namprd12.prod.outlook.com
 (2603:10b6:510:21d::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 17:19:44 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:19:43 +0000
Message-ID: <29c8f28d-d8c4-4c50-ba01-ccdaa15380eb@amd.com>
Date: Thu, 10 Dec 2026 18:19:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/page_alloc: do not accept memory proactively
 before watermarks are set
To: sashiko-reviews@lists.linux.dev, Andrew Morton
 <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Kiryl Shutsemau <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>,
 Farrah Chen <farrah.chen@intel.com>, linux-mm@kvack.org,
 pankaj.gupta.linux@gmail.com
References: <20261130172641.237214-1-pankaj.gupta@amd.com>
 <20261130172641.237214-3-pankaj.gupta@amd.com>
 <sashiko-outbox-243843@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <sashiko-outbox-243843@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0212.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::11) To IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11)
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
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|PH0PR12MB7094:EE_
X-MS-Office365-Filtering-Correlation-Id: 641a94a6-a65c-4390-8aba-08df56e1c80f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|5023799004|11063799006|56012099006|18002099003|4143699003|6133799003|22082099003|261022105027099003|261026121527099003|10067099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	mgNlDFXA69LEC/6iv2yTUriep7Eqe+7gZM5KIj3GoE50KYZCptbYAbMX9EI7hLv8qXnMZJRstht/X2VnFzRLJ55fBGN3zSP8ZKVU0x6E5vxOu0rklzh6q4omWkN2fW2L0YbyRhHmZeJhB/xN7MWtTjOlWmjp0UkoYhS98viVsdAI62sxqETta79rORgTtYG9C70fTpDbnT1sAwOG5qF+9P7AcAGFOSKDaIc3EQsagiDueUkIjR4L89wK2RCZKAhjWoJrI52GBLAEl2/cHGz6ctsT/LstVnkf2kPeiFeH0a4jA1N5WiMRq1F+VYUWXbYdmp399bStld+kzK9SbyvLDxZWhkPI7a7S7hpge3duKKSbWlTmQVhXre3JwZhAJ6GCLRdZrDtfRols8PeVOeT3JRg0XX0T3OCpHVZ10JPoFMl1tXil1UGTz7tkOQDex3VtOwTc9CH/FL0e2ZT8faQ6AoD6wM+E1lNXBTlQIOaXm3pUDP8nQatJ3t56k7v+xGT8RHssOjN0/JiXu2xfnT4M2IGV76Oe89PGnE4puWty98BoqiSOJgzkU8+5MhtqkVDlzxTF4sugP0qRVl4jkd7t5xOr40VkJT/O0wsrvQ618nJqhdEmc42+xNScSCXDjPPBqUfffdJHm4dunRKd4shQCL2qvO2lCHdix4zS8oacEU0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(5023799004)(11063799006)(56012099006)(18002099003)(4143699003)(6133799003)(22082099003)(261022105027099003)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dS9FZ0JLQVJUbkVaOFRmM0tOSWpveHZCa0V4MWhRbDcvV0g4T09GcytFc1Yz?=
 =?utf-8?B?YnFTWHY4VnpZdE1TOEtJZ05ZVGZhZFhpWW5rNERSUVdrMlRyZWZLTTVLSWJJ?=
 =?utf-8?B?dElTOUtYL0dDYVpnWUdmdWhScHdibms4NWFiYXBwODNDZW5mMXlzYUt0Rncr?=
 =?utf-8?B?MGFhSWFpcjFFb1Zub05ZK1hDSE13dFQ2SzRoRENhcDFxenBwZmw0LzZzTVNa?=
 =?utf-8?B?NkVuMzlXYlV6UXV3OEdWUnl2c0UxYi9GZFF5azE0b05Ib2pMbDlCN29ybEhL?=
 =?utf-8?B?VG5xbG9jYzFkRUxsbkxoSnZWTGp3RUpTUEM3Z1E0anNMSG4yLzBQQnFTcTJ2?=
 =?utf-8?B?S0VRWjNrT0IxRC81V2ZjdkxrZlJ0UFJGT3ZGOVoySGV6alJmYWJRSVV0cG1l?=
 =?utf-8?B?cStnaHpUbzlXTUNQbnR4MUM5Smo2cGFTNkJ5NkdNTzRPbWJFa3ZCTVNLRGdt?=
 =?utf-8?B?TTR2ZnhrV01nRnBNUzhtSkpNbm9rQ3l1alA2amhUamNicVJRQk5kMFFGZXhW?=
 =?utf-8?B?MWlTRllTbWFaZjJocmRpbGwyZzczSFRrUU4rYVBNRk5QUitmMU0wL3pWVWVO?=
 =?utf-8?B?cGxST25tVmNUREh0Q2g3WVlGOTlNdVk4ZGdGcUpxTGJhVHdhUTM0MkgxR1lK?=
 =?utf-8?B?VFpwY3FZT1p6dFJsOGwyaUZlQmFFZUk0aDBSYUY0QTB4SzVwa0FqQmYvdWtQ?=
 =?utf-8?B?VnNibG1GVW5ONm5DeW9SV0hSR2NBdUphRldHcVFMeVNzb2Q5QnpqUVgxRTlS?=
 =?utf-8?B?bi90RS9INDZBTFRzcTRIVFVCK1UxSkhENmhmV2RUN3ZSWVZaMW9HaXRJakd5?=
 =?utf-8?B?UFZJa3Q4TWU2TzJ2d3Z6aWpIUktjQmVEN2w3T1BMaytUaTk5ZVVCWDJZSnYr?=
 =?utf-8?B?Y1hhY3J2cWhoWi8xdlpURGxkUjhzcldSOGJmK1lyUWRLOVk2eDV1cjM3OW4v?=
 =?utf-8?B?a20zZ1RMMTNBY1hVV2ZaSmRibVJuUGZkTFJsVFQrR210eWJRVElCU3ZYbDBY?=
 =?utf-8?B?dEJuTlRYTVhLVGJNQ3g4Vzh1Sm5SaHI5a2haSCt6Nk9CSDNOVnRBNXJNSGtK?=
 =?utf-8?B?MmZ2elp2aDBBQTZnVC92M2lLY1ROeGlaTEZORHFiR2VGQmE5K3REN2NHTTNj?=
 =?utf-8?B?OUVoZHdaaTFpcVgwOFc1Ri95alE2dmFOT0o4L0FNd2E0RllSRE5hdGl1QzBz?=
 =?utf-8?B?akFBS0tmdTlpaHVqZEk0TzNGb3EvdER3dHlQOVQ3eWNOeEI5UHRPUkI2MkU4?=
 =?utf-8?B?VDFEbVU3OWhhVjZya1VGcjRKSGovYnE5TFNiSWtGTGdxcktSMStnOGV5V0Vq?=
 =?utf-8?B?Ym55Z2k0L2RlUGQ0UkY0R1RyTTdBQ2R0K3pVVndnZDQyZzR4aEhLNmVDT1N6?=
 =?utf-8?B?amZ0QmNZK3gxblVQUXc1T3E1dlZOLzlCNlNSaHd2c1JOZUdacmxNQWNMd2ha?=
 =?utf-8?B?c1lUbVFOb0QzVEhCRVZTNDk5S2x4T3NUODNXL0p0VmZsZDNaVmVoQkZIZ21n?=
 =?utf-8?B?TXlPc1k1MFNlTTJSRzhFd1Bib0YzU0xlZlpuaFdiV0VteXRpYXhGd3Q2YVFh?=
 =?utf-8?B?Slk4eFcydUl4QWtmYmN2blpJVjEzV3dpdWNtM204SUJzMGRSTDJEVUo3TkJk?=
 =?utf-8?B?R0FGSFhHSFdxWjBucElGUW9lZ3ZSNkl1ejRyVGlPZDNHdGhDRTFlTHJldy91?=
 =?utf-8?B?cm9EQTVvQ2w1b1d5U0ZBb0FxaFRJVjJmR2htQWNwZThKNXV4Z2dTWnJnTTVR?=
 =?utf-8?B?R3JmT2tTSGFaT3hZajlmeVQ0Q1ZQb2VSaFJCcThucVhURnZkN3FPTWh4b1dV?=
 =?utf-8?B?YjA0dzZKaTBNOC82NkwvT0J5UGM4YUZCcVB4eUNWWnl4bVdjMTMxTk9vRWYv?=
 =?utf-8?B?QzZWMkFUMGZXSW4wV29hY0VjejQwTit2em1nOUQxMU9ncERKTk5neG1WZGcv?=
 =?utf-8?B?UWhncWxkd0MxRDhEaTRsRWRaYkFrTmwrMEpKZ1ZtbnEzNTFkRTlqcFlHNW1h?=
 =?utf-8?B?SWpaemlRZklMdk1NeVMyWmg3Y3E3RHBlLzRJaGNjc0hsRzNDY2EzTWJKVDVP?=
 =?utf-8?B?TmFoSmtSdXZZK2dPVVNTT1BKYk5XRFY3aWk5V0R5WUVNMGprcHlhV0FLNXRu?=
 =?utf-8?B?d1kyYUVRYkMvR1AyZzV1N2ZkdFhOMldLL09iR0Z3Tk5HZ3BpSklrSTViMEo0?=
 =?utf-8?B?VktXTGxES0hzdUdUSUtIdVVGVzJJb0Zra2pENSt2OTZEWGU3T216anpady84?=
 =?utf-8?B?cHVuNzNvSEllbC8xRkZrZnJ5UVhlQ3ZONi9BQk9aQTVoKzNyOHNLK0l5dURs?=
 =?utf-8?Q?31irEcYtgLJ0Iy+6q4?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 641a94a6-a65c-4390-8aba-08df56e1c80f
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:19:43.4856
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uhJY+cbMzUy4CkrGllaXTydZcmB1nrnfjkgyhOX0Yv19yOWcW9Gfs/4qA50onDEfy1oekncuO4s8qR1GmFBlMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7094


Thank you for the report. Replies inline.

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/page_alloc: broken unaccepted memory fallback in
>    alloc_pages_bulk_noprof()
> --
>
> commit 5ff45011bdd58457e1cacc254e4e75587e5fd4af
> Author: Pankaj Gupta <pankaj.gupta@amd.com>
>
> mm/page_alloc: do not accept memory proactively before watermarks are set
>
> This commit makes accept_memory_to_wmark() return false while zone
> watermarks are 0 and introduces accept_memory_for_alloc() to accept one
> MAX_PAGE_ORDER page on watermark or allocation failure during early boot.
>
...
> While promo_wmark_pages(zone) is 0, accept_memory_to_wmark() now does
> nothing.  If the zone's accepted free pages are exhausted while
> NR_UNACCEPTED still exceeds mark + lowmem_reserve, zone_watermark_fast()
> for order 0 passes and breaks out of the loop before reaching
> accept_memory_for_alloc().  Because the __rmqueue_pcplist() loop below has
> no accept_memory_for_alloc() fallback, alloc_pages_bulk_noprof() either
> returns a partial bulk allocation or falls back to single-page allocation
> at failed:.

Fixed in v2: when the per-cpu list cannot be refilled,
alloc_pages_bulk() now calls accept_memory_for_alloc() and retries
using a new retry_pcp label.

>
> Conversely, if zone_watermark_fast() fails (because total NR_FREE_PAGES
> including NR_UNACCEPTED is below mark + lowmem_reserve),
> try_to_accept_memory_one() in accept_memory_for_alloc() does not increase
> NR_FREE_PAGES, so jumping to retry_this_zone loops and accepts every
> unaccepted page in the zone without making zone_watermark_fast() pass.
This behavior was introduced in 800f1059c99e. In v2, changed this call
from accept_memory_for_alloc() => accept_memory_to_wmark(), which does
not accept anything until the watermarks are set, so there is no retry
loop. So far, I could not trigger this in my tests.

Thanks,

Pankaj

