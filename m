Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670138;
	b=MQFuYFq13EDjknvYINKfK+U7yeKhaWeWhrzuTaoPyTOqK7ZBkA103Gxf2RPGVXmCKCc+
	 ug3xqLNDnpqJXHggq51zBhVNpiS8EGMPbse973xQqfCEvkbw07c6pvA3hadRaDMM/eKUF
	 fuNSCJIRYEXyG+Xp0ip/D59X45H79gYg8YKtF6LOPGchyDLcYRbtXBvU/SHC6hNIRLpXI
	 QuHgmzj1iMVAw9oRHhTuovjvwsdqWkbqge/PYNYw41WjTEPgaqH8BAO4kFLizNbyWKmr6
	 PFbhFOn2g7Hn3T0y8s2JMwNuvC4XGPj3BSWjuxg4cXWAvV2Bkb4lSWCNWPQ9TbeN8vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670138;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=DphHtgr+XK/Mzez80GmXMnDsdtvEO1iXfVywfbkQu8Q=;
	b=UNodN0ttGI6Pv1YeHE6k/vabl2FkfjY3TdJzWF3vNR9KOAWUACCGffjApJoBXv6bOUVy
	 aPl8EqIb7ftaEDD4YsB22jQuca/QqiAcdfjdSUJNB+H7L/nmEFRD8SjpbJ2nUcm+vZbOP
	 2m7niWuAVw30TGEt2taHcldsKK4gTm6sjPfT3VTTVQmlQe8r0iSIf7eqXHm+228DiUf0T
	 0izdLMnvsLzYq0Utz2Ct2W/TtdGJ8vzG03MuekipmyFao2TtIDI4K47NPT76mfgA8cTMF
	 cBo4/21SgMVC/Jzpcqsoly2kDSSGr10GmMd2kf6pDS4EUKu5BEB1jOlZoSbIWOAmdSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hHlOeUiI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.30
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012030.outbound.protection.outlook.com [40.93.195.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688FC606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 19:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hHlOeUiI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ry7L92e6QSSm0VTzKGoAUTk6ZOwQgYMF9D11ZD8lxkq7nMQ5IvwWVCi6m9mMoLej++uWT1nsGc5nfZPk54FQzNWRPKyirqnDLeKM/U80CGYA1aIXRqzNiSUdBxAUkVE61DMp0604quY5UyoqQMu4Ik3v6A2D3/hkcmTe9aCqUq/B+npeCRT/xCEP6nAUB1EzMlj+GDbQyzP2OZMRuY0OpPOZ3qTihOcZWesv5ns1DrjDDm2RcoRHpanCDOWeFC3Wy2YA5kbI/2GNgnrNSOgyQkM0KmztFsrZO5lsgG1/caUm0pizkHdyXQh0g1c634l+nfaNST16YtfNGydwNXckkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DphHtgr+XK/Mzez80GmXMnDsdtvEO1iXfVywfbkQu8Q=;
 b=da5sk2fI9vLC4Ep0kYE21Jwf6RfVbtyX7I7Yuj7A957HsJuXMfPBAp68f/QBf0sFB5SXxfzkF9sf53wMJ9L9HvJGpjnWjhnl0eqLvdp2LwjORiIkIdSvv0FA0oAKArdKuQwxm1aH+JbWCl7Yvtjhneqq5hrCM9eSh9td/5wAbWFCh/OI28lA2lWRNuQKVPGul4J6kAWTVicR88Z5hQoSez0xxNSnxOdpyVLgrARFDtUKaC+cPE6GgNZP7KdMAWxNYhPkLa0dAnc0bzcrnb85G8RcoF+rdsgdHbu9fG4p5wl5XKdyZE4pO19huyVURrcC9c4vZpCk83c7Y/88/RwR4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DphHtgr+XK/Mzez80GmXMnDsdtvEO1iXfVywfbkQu8Q=;
 b=hHlOeUiIum4VhjlWHz0J7dRgMLx25YMMeN09n9/BeO/qcwqBdaT3NNiB5F3WUcxCQb1sp8HV7RtdOHETl2IGnta7y9mnX8B3Y3Du8H7EOPIUzXdhEtCEo10kDLwj4bXTnCL4e1/ao2kueMZmxa9CobGWhRdpF2roQvMft8rfjzOxOu9ntrxQjaesR+upb+r9ldisIQE19aQYrHx5RGKPlpSuj+sUG9dMt/I5gZM8YZlpZPGrmYV5pAxS0ItD0L8gc7/Lq8enkS9284IA4AyVGWmQc4fjY4MAZEufGLIyOmE/4Of92s8x7P2cHLGUiNW137sCA9nmiqzU0IhhzhDjcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by AT6PR12MB496850.namprd12.prod.outlook.com (2603:10b6:170:116::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:02:10 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:02:10 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Andrea Arcangeli <aarcange@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>, Peter Xu <peterx@redhat.com>
Subject: Re: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Date: Mon, 07 Dec 2026 14:02:08 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <06CCB737-19E9-49E2-8F8C-5C732E12B437@nvidia.com>
In-Reply-To: <sashiko-outbox-251077@kernel.org>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
 <sashiko-outbox-251077@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR01CA0041.prod.exchangelabs.com (2603:10b6:208:23f::10)
 To IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|AT6PR12MB496850:EE_
X-MS-Office365-Filtering-Correlation-Id: 73d7a852-b3f2-4b82-883c-08df5494987d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|4143699003|261021121427099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	S66WpU3hhzmM5P2BmPyOlJTKERNXg8Cm9kMhUXHa4sRlQF4EMS7/oejhEoWBAGgFzkX88Gjw0DkqnwaIW8CmNxOEK1Dc80C1PAEchtCAolGt6gomxPZloJRZOuisgCSs6d9dqkYA981fYqN4pJawKvhkVw95Lln9rGKOtnq8Ter30x4IAI9UzwUqXv6aKcTRvQiY1/uBRbNQ2dM8ZqlK8i7jHJGrQMN6g+aeiQiG8bMNrhMU5qpoowzP3CMQB0y+NW2fw/BRA2mhFeO0HTtaV08GWoczMIx4NvO6yG/ZXigDJvZWXcNW+ahATVGfIPR7zGMyFbPvu9Ix/lEEXg6zXbdDBErltVYkBFwjr3b9W1jNYxtNwbZgf4Jzl9fgTBPRlmk+p2P0WT8g/VWQ2RUijoYnoAFFHUrqRp19RHwri4oWTczexXYCYfiQep/93YcuFE7iTH5K7i8Um8p532j+3QgAInrVw7fQrrDOPNuhU0K384rw0LLOyz2tH5v2jXVFghrOdXA/McQwwxRcWX5t67FNo0xeNYkuZERGICajJ6Fb40Hjror1q8qV8x0lNl4FqDYKETDNyRUPjzH499GjmpsLaKvNoP0RHzjIoIXM9Isd9sJGESHEKUT48tniKVE7nPxL/gJUSu+upquB9vchTPt/lPE1+23HKfKlCETT0l8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(4143699003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SFBDeWhmL2MrNzcxbzN2SzBnR2FtT1EreFFJVXpDeE82cHpMOEU2c0JGMUly?=
 =?utf-8?B?em9HUS9UUm9pRnJ0THNNNFZJbnNYNGs4TEZkQkN1UU5BMFQxSnJXeFdUYzQ1?=
 =?utf-8?B?WVhoM3kveVhJWmxzb1dseSt2N2RuQXp1UGdiSE1YcTV6SmRvUnFia2RKYzQ3?=
 =?utf-8?B?UjdRSjRWRnNwUkFPdUhJNE90dFhjd0hIN3g5dWlNVkZUTS9xNUFSTkY4bFFm?=
 =?utf-8?B?NER5bTZpWC93YXgvTFB3T21VRjYydzd3aWRIWi9keXZOekZTTXI2QXBiWTRs?=
 =?utf-8?B?YlJEalYwUWpBbmU5TzJUTXpKYldJUk9xS2gvY0lET3Q1RDQ3WUtXemRSZG1z?=
 =?utf-8?B?eU1Qbk5wNk5tT1JxVW53WGxQaTZ0RW1YeVVDQ0thV003TUhtSE14N09oYzJQ?=
 =?utf-8?B?WnVpNHM5SmV1T3p2SEJQVjkyazVZTWdSTGpUSTFSVG5YUyszcThqNzVnSisy?=
 =?utf-8?B?aEt3V3daNCtzYTYwSmY1dHQyK2VVYnVwWno2MjFqaXVHSkRuZkpQRUxobFlE?=
 =?utf-8?B?dXQ4Ry83RzdZc290UzJrRHhraUl4ZHp0L1RPbVI3THljKzE3QkxOQXRiWkgw?=
 =?utf-8?B?emNRd0pENkRNVTJCbVdJb3NXSFFGVDYwS3lteEp0Z29FQnk3UzhhUmhwbkNv?=
 =?utf-8?B?dXhkLzQ3TEY1SVBCRWxhYnErNnNEWUJoODdMVGY2YWljUmJuVFBkT2xTMFNx?=
 =?utf-8?B?UnhjZU5mVHNjd2pXdm9teHZjRTNYZFh3aFFXQXh5V1VWV1RDcCt6Y3BRVkp3?=
 =?utf-8?B?M3lpc0dXV01waUhmdXhvTXA5YkhUY05PVXlodFZMakpqMVg1N1dibzU0K25R?=
 =?utf-8?B?a1NLSlNqS1VKQUtvTFdleVhIdHZQUXk2eUJIa0RvcVZpeXR0eFV5MWZyOGJY?=
 =?utf-8?B?bzRjZFJES29sL0d2UzhRYUN6MWhhYm5mVVZ2MEl3ZEpZTXF4VWlqVUIxREdz?=
 =?utf-8?B?VFMyb3crSXhscHcyS3FFNnZPY1RYREZvbC9FcTFVaTJHbEthckJlOFAxNFB5?=
 =?utf-8?B?Z0VTREpKd01vd3hTMGhiU01YbjBlWXlWbUlTZ0JHNzRNdnA1TkpOSTJCSzN3?=
 =?utf-8?B?QXRZMjQzQytlbFozeGF0aWRPOCtBU292Z0FDemZsc1FIRlVLRVczL2NTS1JE?=
 =?utf-8?B?bGVwQTFpV25BTXNaa1QyL1BrN2k1S1ZxNkRtUzBPVEd6OFFMaGU4L0k1R1Jj?=
 =?utf-8?B?amgrUGk1V01IcG1xL1kzam5rcWNnL1pTMjVVSmhVYmlpZ2NPZEJLcGNteVU0?=
 =?utf-8?B?Y25taFYxc25nbUF0eHE2dTE5TjVjV2JvMStVQnREWkRQS0taeWk1U0YxbUFh?=
 =?utf-8?B?MnVVRG82Z25kWTJHTUEwMFZ0L1M3dGhzVHlQRjYvV25BSlk4b3NJcjdRY3Zq?=
 =?utf-8?B?MjMweTdSWHo5MWZialNRZmFuMzlhTHo2MjQ1ZGpWUTMxc1JJT1c1SnQwSVEv?=
 =?utf-8?B?eFFXdzZwUG9TNjJXWEd3YVluVVUzUWVBWG83cTl3ZW41dG5waWtkeURlT3FO?=
 =?utf-8?B?WmEyUnVSZlR2VHkzeW84U0lHU1htMDcvTGJQU0NSMmFhSmg1d2RiMFdtck5z?=
 =?utf-8?B?QXBWMVhRQTFsajQwVUtValc1UmJ5elJZazFCNytUcGdxcjhzU1VRN0IvZCtG?=
 =?utf-8?B?TGJBeW41cHVzc0l6eTA1bXJlcUpqZ2FaNmlxNzFyajFjdEt3S0tHZUhjTHZR?=
 =?utf-8?B?YnhaekEwS3h4VFlENUJyNmNaTVd2a09ZbXlSeUxjU3RLL2FMbHo2YWNmbUEv?=
 =?utf-8?B?aElTRFB5SFZLWnhXUXdDSzlDdHovT1B5Ykg1bmZzTXg3TDg0cDdnRlRGVnNj?=
 =?utf-8?B?ODFrOTR0YkpyRDNLT0szanlNT24yYm4wU3k2WW5HdFpsdEhPL1hVQ3BxeGNJ?=
 =?utf-8?B?SmJWaWRwbzhSczBWZEFCbDFjV01mVWpzV0xOTGtmbDJ5THJSWkp3UHZwQldN?=
 =?utf-8?B?SlpiZzJ6N0wrMTI0dXVsUFBNTlFOTUZLenZ0R29QdXNHQXZ5UzBnaTYrTnIv?=
 =?utf-8?B?d1hhZnZ4M0RKUWZUaVp1amUyeGE5RHRjL1NtNU1CUHZmZkFrNU5WNXVsZXd1?=
 =?utf-8?B?V212UjVhVWQraUJjdDdZZ3lxSUJDRWpEa25WbUppL0tmVC9ZaWhlNnVWdjda?=
 =?utf-8?B?N0VUTktOQXVkRmQrczJyNjZBVTFOTjVDY2x4Q0lUb2RqSXRjNlVGTGMvL3hx?=
 =?utf-8?B?c1VkOFJ6dWlxMGdOZDZFOEowY1BtVHNVWHErUmpkekNlSEJYeTE4cWZRSGkr?=
 =?utf-8?B?MEcrbEUzVTF3d2xCMnNLSWljclVqeG9EblJYemhEMlJZcVNIbVhJalV2eHNH?=
 =?utf-8?Q?wkgVNNX6nPls1vF9za?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73d7a852-b3f2-4b82-883c-08df5494987d
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:02:10.1386
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kU6Q9G3bTg4k2ETAPetB3PMWj5Hvmu0pnJX6lF5dou6NLeiOCRAKy7mNFP9q4eVC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB496850

On 4 Dec 2026, at 23:19, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mm: move_pages_huge_pmd() lets 32-bit MIPS GUP-fast pin
>   invalidated PMDs
> - [Medium] mm: double HPTE/TLB flush in move_pages_huge_pmd() on powerpc
>   hash MMU
> - [Medium] mm: redundant sparc64 TLB/TSB IPI shootdowns in
>   move_pages_huge_pmd()
> --

The answers are the same as the ones I gave to Patch 7 reports[1].

[1] https://lore.kernel.org/all/B6DC246E-E385-4B15-9B37-EAF6DFFCA5D3@nvidia=
.com/

>
> commit 620660dab391564b04de30b5d319a5382bec8aeb
> Author: Zi Yan <ziy@nvidia.com>
>
> userfaultfd: avoid transient none PMDs during UFFDIO_MOVE
>
> This commit changes move_pages_huge_pmd() to invalidate the source PMD
> with pmdp_invalidate() and an smp_mb() before checking
> folio_maybe_dma_pinned(), deferring pmdp_huge_get_and_clear() until after
> the pin check so concurrent zaps do not skip a transiently cleared PMD.
>
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 72322bb86ff4f..6a9635c7e0b48 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd=
_t *dst_pmd, pmd_t *src_pmd, pm
>>  			goto unlock_ptls;
>>  		}
>>
>> -		src_pmdval =3D pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Invalidate the PMD so that a concurrent zap does not skip it
>> +		 * in case a restore is needed afterwards.
>> +		 */
>> +		src_pmdval =3D pmdp_invalidate(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Syncing against concurrent GUP-fast:
>> +		 * - invalidate PMD; barrier; read pincount
>> +		 * - inc pincount; barrier; read PMD
>> +		 */
>> +		smp_mb();
>>  		/* Folio got pinned from under us. Put it back and fail the move. */
>>  		if (folio_maybe_dma_pinned(src_folio)) {
>>  			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
>
> [Severity: High]
> Can 32-bit MIPS GUP-fast still pin src_folio through the invalidated PMD
> before pmdp_huge_get_and_clear() runs?
>
> On MIPS, pmd_mkinvalid() clears _PAGE_PRESENT, _PAGE_VALID, and
> _PAGE_DIRTY while leaving _PAGE_HUGE, _PAGE_WRITE, and the PFN intact.
> Unlike 64-bit MIPS, 32-bit MIPS pmd_present() in
> arch/mips/include/asm/pgtable-32.h only checks against invalid_pte_table.
>
> As a result, pmd_present() and the generic pmd_access_permitted() both
> return true for an invalidated huge PMD, allowing a concurrent
> pin_user_pages_fast() (such as O_DIRECT) to race with
> move_pages_huge_pmd():
>
> CPU0                                   CPU1
> move_pages_huge_pmd()
>   pmdp_invalidate(..., src_pmd)
>   smp_mb()
>   folio_maybe_dma_pinned(src_folio)
>     -> false
>                                        gup_fast_pmd_leaf()
>                                          pmd_present(orig) -> true
>                                          pmd_access_permitted() -> true
>                                          try_grab_folio_fast() <-- pins f=
olio
>                                          pmd_val(orig) =3D=3D *src_pmd ->=
 ok
>   folio_move_anon_rmap()
>   pmdp_huge_get_and_clear(..., src_pmd)
>
> UFFDIO_MOVE then unmaps src_folio from src_addr and remaps it at dst_addr
> with a new anon_vma and index while DMA holds a pin on it, risking silent
> memory corruption.  Checking _PAGE_PRESENT for _PAGE_HUGE entries in
> 32-bit MIPS pmd_present() (matching arch/mips/include/asm/pgtable-64.h)
> would close this race.
>
>> @@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_=
t *dst_pmd, pmd_t *src_pmd, pm
>>  		folio_move_anon_rmap(src_folio, dst_vma);
>>  		src_folio->index =3D linear_anon_page_index(dst_vma, dst_addr);
>>
>> +		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);
>
> [Severity: Medium]
> Does calling pmdp_huge_get_and_clear() after pmdp_invalidate() perform a
> redundant hash page table flush on PowerPC Book3S64 Hash MMU?
>
> On PowerPC Book3S64 Hash MMU, pmdp_invalidate() runs
> hash__pmd_hugepage_update() to clear _PAGE_PRESENT and set _PAGE_INVALID,
> which calls hpte_do_hugepage_flush() while leaving H_PAGE_HASHPTE set in
> *src_pmd and the valid bits set in hpte_slot_array.
>
> When the success path reaches pmdp_huge_get_and_clear(), pmd_present() is
> still true because it checks _PAGE_INVALID, so hash__pmd_hugepage_update(=
)
> sees H_PAGE_HASHPTE still set and runs hpte_do_hugepage_flush() a second
> time before zeroing hpte_slot_array.
>
> Every successful huge-PMD UFFDIO_MOVE therefore doubles the IRQ-off
> tlbie() broadcasts on bare metal or batched hypercalls on pSeries LPARs.
> Skipping hpte_do_hugepage_flush() in hash__pmd_hugepage_update() when
> _PAGE_INVALID is already set would avoid the extra flush.
>
> [Severity: Medium]
> Will this also double TSB and SMP TLB shootdowns on sparc64?
>
> On sparc64, pmdp_invalidate() clears _PAGE_VALID while leaving
> _PAGE_PMD_HUGE set and calls __set_pmd_acct().  Because lazy_mmu_mode is
> not active in move_pages_huge_pmd(), tlb_batch_add_one() immediately
> issues two synchronous flush_tsb_user_page() and smp_flush_tlb_page() IPI=
s.
>
> When pmdp_huge_get_and_clear() (or set_pmd_at() on the DMA-pinned restore
> path) then overwrites the invalidated PMD, __set_pmd_acct() in
> arch/sparc/mm/tlb.c checks !pmd_none(orig) and pmd_trans_huge(orig)
> without testing _PAGE_VALID, issuing two more redundant TSB and TLB IPIs.
>
> Checking pmd_val(orig) & _PAGE_VALID before calling tlb_batch_add_one() i=
n
> __set_pmd_acct() would avoid doubling the shootdowns per moved THP.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma=
_uaf_fix-v2-0-3d4c746e8839@nvidia.com?part=3D9


Best Regards,
Yan, Zi
