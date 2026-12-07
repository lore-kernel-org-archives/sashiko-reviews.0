Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674054;
	b=Iz2BcXlwmw/eiMnL+4Cj80RgCVfNOn3G0kQ2d7SUaVBoh56uoXxCL4l3DxwqRxuyBVIi
	 1scNGsgDqTMBOiGLZCl+I55VZI4mmGzIlv9nLDHwbaKi5Ba7FBtYOL9WzvcFn/EL5w/Ge
	 0gRoklBIgjkjq7d/KRh6tfBhqZ5Lgq+b3DUli/QbfbMihZzgJ1+JrYoEkrKuewUZHHDHU
	 Tdj8FyTvXcGF3mMQ7VFgU6QKGSye4qzP4Q00nPx1+/oaKD5qjpGYazEctRyb8WNFPwEOw
	 j523A2/25i1r2o3u1JH5D3/Uf78QsWLPazs5R0Iakm3IJQ5JsG5dNt0KDYP21I5K37w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674054;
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
	bh=JISHptizBg/atxYryYms+uoRFJ1ywUl+95r/d2YENp0=;
	b=0XqFbI1iWvDaFkDFmVZARnIPzMFIvb+8JZGndqcUl0o+024gMwmiWMBBhlS/VJ1t+wEP
	 Opl8AaPAzHSZl4hSbOmDkGgciJtO82jaKuQVrBK+wHqek0X9+vDnrsQY54tnlDXTTkNGB
	 W3iVu1KFfgwPvmdHRDhEcv6NDq0Y1BphJG2SZdYsmLALXTzLWssiM2nD1LtXnMZs6nN5k
	 nD4l2jTnaohdZFPglPMBArpeE8ZY3KTlUo6JYfUntvAfVn21GUbGcTAvGcoq95bxTepOP
	 6kHkLHhNoh/dTF0fYmavPMUY8FTVzAqycG/LUOB1I+fKHv4Cl687/6MDzKW8bmsBSqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ls9Ku86j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.34
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011034.outbound.protection.outlook.com [40.93.194.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCD8606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 20:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCD8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ls9Ku86j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sa2WbVv7QJL5EiylSGiJBrukujjfqfRrtIJ48dRn6K0SplwILPCmKwnK6aR6sdb4CCpLHQmUB9615XjbFt4Ww718hM4frJcBfI7CUsa43d6hHOL+Zj4IHrNhcCXtgMzWzi+qrGwy+2gBTBC4VUA3ILCJcZ2+FYDeAYyrLnPPcqmWq5rJfSK7MLfU/vYF8kca0QWkThP3YOwSyCJ28aLRc7SRHOxlBVEpw0RTbcn8Piaepb0EuGKFbMlJvsMRmaH1bP+LmgzBDD2InCvHWc9iiwu1S+YtfmBY4x4JEMc+eovpMC2rMSe5Uweu+OLPVIfmv/BtCo6YT6KK+FQg+A4LPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JISHptizBg/atxYryYms+uoRFJ1ywUl+95r/d2YENp0=;
 b=bC6SXAMvJiJfIA+DkqoXa4qn5HS2UFogCdV60sOzLZ54MvFXfemc+d6Fl8h1yDVLgBHW5xHqC2wh7n1Bdiits6/3tRVVw0AzjhkTt4AsYXj9fZrxv9ctmd8AV8wFS+SiqIaxrzrgtNXYI9Hez1Qr7HnJZJHoQEZbL6DGn6GqUrlzuC936KO9TBO360iFd98IpyEIHIq+PGaCzUCQx1rd/R6ZtSpW4WI9d0aYe2iQoyjOcpGmTDhciNCm58n3Pc8jEuv2CPNZTWLEUFLEpzXxXE5yi7lyH5m9+jpsoDARsRnNUG9m4Vaxia0unsxn8nWWzEB2lDcNUOyJ/hsYmweikw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JISHptizBg/atxYryYms+uoRFJ1ywUl+95r/d2YENp0=;
 b=Ls9Ku86jlCmqiNB5UGT6uio0n7ieX204ML3BP5lfuqreaPYRSfXX408RIcRXEmlvCrulPHXVSTbRJ3+4guQaSF7xg0kL/9AnKgoo91QwTajxD0Is+He9g/GDXiVcgecoIaDl61lZRyKlZhzi0JxdGnR4hrenHlihMW1PjnsK2mydd1NouJh1CdW2E94I4S2eCMeXGbsO5YLBrOBAKiTiUEywW/W3An5bstEKDPGoz+r+2ZyupafCSN1Y5gKWJpcZtIMm6FcN/e+c29RD8+za+hhxulAzmSAu67n77Eqcsszcw8k71OSPQ5bdtfB7poXT3/G63A2gqG2BxK8AmC2GGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CYYPR12MB8937.namprd12.prod.outlook.com (2603:10b6:930:cb::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:07:27 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:07:27 +0000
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
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2 4/9] LoongArch: mm: don't let GUP-fast follow
 invalidated THP PMDs
Date: Mon, 07 Dec 2026 15:07:25 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <EE459456-3765-4E2A-9BCF-4A2CDA50B531@nvidia.com>
In-Reply-To: <sashiko-outbox-251072@kernel.org>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-4-3d4c746e8839@nvidia.com>
 <sashiko-outbox-251072@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL0PR01CA0105.prod.exchangelabs.com (2603:10b6:208:25::27)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CYYPR12MB8937:EE_
X-MS-Office365-Filtering-Correlation-Id: b7e1eb84-9f47-45c2-ab32-08df549db748
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	W6BbzAelF8kJDcusDFa1VpfqDD5LxDoM8SOI7fGK0q9saaAxrlezwjHH5+SCPZfhRmGBZ/ITWA7zZi8B9iRho4N5POzXbOJxJHXnvObxXMDoP8bMXEhn7HK26YBYgrr6QCu4+qdHh1vmfeeXiLfqkcsDmME8vLLgezpNnCtitdBNr/TgdXc6b6/4Lx/Za5rBfxEPsj2oC5NwoDW65R8fTMnS98AyToZWNWZamTkJp5CawfuOo6qowaJI0JFJ5skT2WL6lIQsxsogtprFGhkgLEBD7pGOTKpys+dIDGEQGpvfYwnFQVKERhggwq/r+cL7LsJ8M1XrkufaOhp7aTJSrYkJxt3ImVmZz8z96ytxCX5UdHvvDKmstl/h7ENbNFErR4iFcEfJ3TutLgt2lIpZ0WrwTRLWtG0kwU9G1GuVWdEstvB0bUWs0Rb+TV/Nec57OJ617g2a+FNXBFBWahqrYZ6dhrKPDsKrcf8MhE1YEVMu7WO60U0XinfrTEHVUKThnthE6dxlhx4he8oAWeEKpgUPPTsB2x5Z/MRLwKY4LGstimVBowTPYuFKX5LlIBHRphk3uklo1txv5jT/TPtihtRcmiP2fQammCk27NWM/iq2T7hLiLbHZAWT4Cc7SZeo770YLowp8wH69EjEUJ0v2JwLxHB+h+YrQwMsPIuqjDw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L0N4bFVIN1F5T2F5SGhvWTJ4V0lJUUs1RFJkZ292bm5KV2prZGdYem5DV2tL?=
 =?utf-8?B?L0ZCRUVjSStFRG83S1I0Uzc5UW02TXVqYUcvcm56N2lVSUtSN1MrZDRXTElY?=
 =?utf-8?B?R281dTF1WU5HYXdOdnpuUnpsdUxvMmZhcFRvWHZIZ0hpcnp1bkYyVkNvcStQ?=
 =?utf-8?B?Z25UWk1vZmZnVEZwOGNSVS9EaWdUZ0FmYm1jeVE2d2F4amd6VitKVk9sRWsr?=
 =?utf-8?B?TXZtcEdjZnBqNjBKanJWS240Nmg5Z2VXa0NaeUdyZVVOSXVSd0Yybm5OMm43?=
 =?utf-8?B?WDREd0QwRzc4bXV4dGgrQndkbXBZYlBOM1VHK1FDQ2FwODNKV3FkZWJZcVU1?=
 =?utf-8?B?MmRHMmlWbzVXQjlBVEN6aEwreUlhdlJvZ2IyRUsrMjRXMlBHOGloSDhrbnZh?=
 =?utf-8?B?RG4wT1ljaUZGd0kwM2R3dkxwNDNjNjd6cVhYb0JwZW5maWUzR01hTThmSFJv?=
 =?utf-8?B?VVNsTnpDQWU0dVhNeXJrblhPNzRneEt5VW5ZeWMyOGc4TVEvQ2x1OEowOC9p?=
 =?utf-8?B?SnQya3cvNnNFNGlvdk1GUlR5MFZOcnJMdzFTbmcvM1FzN1BvNGhMRTdHbTM3?=
 =?utf-8?B?cjVFUnJOT09zeFBSWWVtOE4xQXNkMFB6MnVjNys2c0NwNXJ5enE4WkdScnU5?=
 =?utf-8?B?OGFaRUwwOUYxZkJXSkNsZEFZQno2eDVXNEJVRDE5c2VXeGt1NldMT0dqd0sy?=
 =?utf-8?B?V21OUkFkTDZQOXpiUjNiUUxqaDUyY2t3MWVOSEt1eEpiRDhsaklVSmpTZzdu?=
 =?utf-8?B?M0FuZHlkMm1BbUZRSG02ZGFKcFEyYmhlNDJXVnlIdkVsc09xbjNvTFFkeXhP?=
 =?utf-8?B?Uk9Ic05vN0E4aWYwZzVrWXJsT3FTTWhXWTlXVENRWEFYbStoWWhja0lJUDYw?=
 =?utf-8?B?VUppaTR2eXo2anNFcm1jYkwyWTMvNThuK0VobGE0MHpJV01hSUM5Si95eGNR?=
 =?utf-8?B?V3lNL0UyQmFLMXQyY1NVVXA1dDBXRWNsTnd3MVlGNXZCY1NNUWRGQ2p6aXJy?=
 =?utf-8?B?QlBNcFN3UTF1L2hOMWRrNW5xbE44SDdsVnF5ZVUydXN1M0ZUYUlzQ1FPNzFS?=
 =?utf-8?B?bWROSlJCYWg4TktPUmcwYlFPSU1XMkFVMXZTVWozOHlmdm9LSUd2WXhLcHNS?=
 =?utf-8?B?d0xFc2NhMlRzZnFGYXpyR1FMZXZXa0JYeVEwNmRkdkE3a2c0dUUrTVFVbTB3?=
 =?utf-8?B?NnkzS0g2NzFic1BBZWlsdXBpSVYzWERQUGFmUVJmaFd0MDdsK2ZYQlFIZEIr?=
 =?utf-8?B?Z3d1VS9tbFRBYjhHeFZmSytjc08veW9UZjZXVEJ1UDBBbnM1VkJQbGlzRTRh?=
 =?utf-8?B?eW55SVJvYWE3Zi90Z2tNQUFjU1o0ZWpwYnVZbmV5ZEppaXNoOHFtTUovTDNx?=
 =?utf-8?B?RGswc1dncWc2dlpOdGNIdHZUcldzOW9Ic1dzSjZNbHVia1czZkFsd3FFaVFV?=
 =?utf-8?B?RDk0ZmgzTDRlcitrcnNieEcvWG5uY3pUcWRuT0xVMWxBVDlzOW8yeGtSTkVa?=
 =?utf-8?B?aGJVcU1ISzFnNkY5ZkF5eEYyKzN4VkJpWWV5NTJPMTJVRDRRM0JTekU0SUg2?=
 =?utf-8?B?REJrYnN4RXdIREwwSzdHdEp3Qk5MQS9RaGtKYWVoc0VNaU5jMUtJNDZEQkxM?=
 =?utf-8?B?NmRaKzZ0OUw4ZFlNRTNCSVpGWUJuZWtDdUVSSWdMSzNMamFMWEVGNVBxZkQ1?=
 =?utf-8?B?Ulo4SnNtYllNZm9GUmhWeXlLVzFNWnlvMFVVcHpsK3FXMVNVbStpRFBFbVZm?=
 =?utf-8?B?VkFmMjJUMFZXb0FmSnBnTnVQV1VXZFZiVHdYV3NWVGd3ekZNdDk5OWl4Rk5o?=
 =?utf-8?B?RHdYOWF6WFAvNzVjdlNFS1o5UXAwMEt5NGMvYTJtSVJ4L2RBVEVzeEcxNDJp?=
 =?utf-8?B?NVlrVGZ5UUZ5Q1lrcmd2aThXelBHMEE2aU54RDRZTno0OXVZMTRFc0xCaXVm?=
 =?utf-8?B?RVBISVE4L2FaVlZVSlRaZDMwMk9ReUxyNU5zNXoyaFU4bDBzbUVRdjdxMlhJ?=
 =?utf-8?B?WlVHUzJ0eVpva1Z5NEhmODlsRGdidG1SbW8yWGV1TnY0RWlsOFY4UUYrMmVI?=
 =?utf-8?B?TnUwNDRhUWZ0LzhXZUp0Q2h0ZnNybWxES0gyc2JpZFZRai9YL3Q3YTZkMWVF?=
 =?utf-8?B?MERlUGFzR2p1Z2NhNWN3SjgyUVNjL0lHcGhFMXRGYWpzdW1xYTA4Vzk4QzhB?=
 =?utf-8?B?MnFSVVpNTVFqS0QwRmFoVi9sMDNiY3pRWXV3RFRYUG42azNRMk1BaUVXMVp3?=
 =?utf-8?B?aU5QZnhqUms3NHNneVFBMXV4cWUya3h6SHdMZUM3R0szN1hybnVFRVZXZTAz?=
 =?utf-8?Q?9WiB2mQubqNXoJ08vl?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7e1eb84-9f47-45c2-ab32-08df549db748
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:07:27.3382
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PYtsMyIR9LkIHcXbaOjDEo9+2TldzwqLHGGd13LFJuAWf24DKcixIybRp5WRiYfJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8937

On 4 Dec 2026, at 23:19, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] LoongArch: mm: missing Fixes trailer for commit ddc1729b07cc
> --
>
> commit 58bf1239853f23352ee5f954933f2c215b85b155
> Author: Zi Yan <ziy@nvidia.com>
>
>> LoongArch: mm: don't let GUP-fast follow invalidated THP PMDs
>>
>> pmdp_invalidate() does not change a PMD to make pmd_present() returns
>> false. So the generic pmd_access_permitted() returns true for an
>> invalidated PMD. This allows GUP-fast to grab a reference on the folio.
>>
>> Code that invalidates a PMD and then decides whether it may drop the
>> mapping relies on GUP-fast backing off from an invalidated PMD. x86, arm=
64
>> and powerpc already reject invalidated PMDs in pmd_access_permitted().
>>
>> Provide a LoongArch pmd_access_permitted() that requires _PAGE_PRESENT,
>> so invalidated (and PROT_NONE) PMDs are not followed by GUP-fast.
>>
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>> To: Huacai Chen <chenhuacai@kernel.org>
>> Cc: WANG Xuerui <kernel@xen0n.name>
>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>> Cc: John Hubbard <jhubbard@nvidia.com>
>> Cc: Peter Xu <peterx@redhat.com>
>> Cc: loongarch@lists.linux.dev
>> Cc: linux-kernel@vger.kernel.org
>
> [Severity: Low]
> This fixes a bug introduced when pmd_mkinvalid() and pmd_present() starte=
d
> using _PAGE_PRESENT_INVALID without an arch-specific pmd_access_permitted=
().
> Should this include:
>
>   Fixes: ddc1729b07cc ("LoongArch: Let pmd_present() return true when spl=
itting pmd")

Will add this in the next version. I am not going to Cc: stable as
LLM cannot find any related report. Otherwise, let me know.

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma=
_uaf_fix-v2-0-3d4c746e8839@nvidia.com?part=3D4


Best Regards,
Yan, Zi
