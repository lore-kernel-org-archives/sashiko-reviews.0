Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648757;
	b=PEeeujD2PZ5dYumwJlU8mDw5d6FEiDFNTD3S+F9XHe7aQS9opLjeLq5hZ9SGUxRrg+wo
	 mIndtGfDsczLgZUvuFc2cFBuC8zvHDuV8es/0/9TNkYCtyaB23hpntwCSqbuShXXVH1gO
	 PH0G4KKD5f0FXHPdwFDdtWPT85ckioeFeIMUnjeeFjEZg/mhD08g6tJPFOOaximw2crQb
	 7h5jNqSSJX/Y9AwATUIF8XNWf/G0WEr/mlqXHNSP9EApCD3Ezo7ch69UqGQ4TxHl0M+TL
	 +Cd+ZEaFFjsHCiUM8KlG/KZ0IP0FDbNe3ksLeZ6LjFmOLyvIdMNtx9xaaI9vJM4LKPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648757;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Z5XsnZBQlaNvG4Y8sBpvBTjBFTKNC8hpx31PQKh3iws=;
	b=LttvUyYFlQuvOVhOOl/qSkUYpgm5KOnzxPzW3ueeW++L+gDb5bkO3t4B3mmv+2/pl6Rd
	 syAyht7Uw1zusAXXdGT7MswTdPv9AHk3WvHJON27x0ZAm99s4+k2wQSoinT6D4Jo4Y/Je
	 CjS4YfY8o9N7GW+IvEC0+VjEWqZALleXiPRCyzkD1BYpNEVvCCEdTrebgV7uXC95ZiE5F
	 wO55oLpixoXS3QKqzbW4N38+jC8OAKUdxDpyGaHt7V+eV09xyFgTGtQVjIbUzI+I7sP9S
	 GNXs9RhSDuqQr5b8aTKafozMdocPq9gXdm1Wxk31jLREPTMSifRetPS0RH+290tDpWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=Z64+bk6S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.36
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013036.outbound.protection.outlook.com [52.101.72.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD0F606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 13:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=Z64+bk6S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VEsTQjZR5G89XYQaV+jt4lfg9JdoYlrKz8+LBXh03QG45UGTEHOcGh9FXespxxKmvLp8gXnew8JE9gTszzVjtnFS838kATTCqPyZ68qgLi2bw4Mkecd3vplbI/DmpILFd6PAaH8Ri8w/h8gQ/o6lTus/jnL+cD+w6SIzy8aWG8MDdZRGSJ4l5I67d9LUIDLNLlUNe6jZqbEJnblboHECp3PhTXOjuK8LpknqABxIyTVdEPmqpPrSmnrTfYYI8oFzfsqluFKhvTIeE2QrgAa0czQley7AXaid0uWpjXpwRrbm740OklWVqwYYtki8rDDldEOvMI5FB8418RWKaJiLFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z5XsnZBQlaNvG4Y8sBpvBTjBFTKNC8hpx31PQKh3iws=;
 b=tVWF0EC4vAZsPC8j9dR7BAnRrEb3ur8zhf99VYXPAyOJ6M0i4eYSB/ohKkmkTHYgcsjAd0+vEdTPv3Qkp25pSxKWnZXcIFOMew+V5Ggmq+GGTVi8iGyr63oAAxPP0hrZIdipWrJp41UHDT97rKQwKRfNlfpEtmlNYWnojhhcCe6YFf7pIfFp4qNbKzQ1ZT8fuhnb6rVUBjCyTmdIoU01L53yy9ZEWY8QJU73w5KMTteCAH7tg5zbBZbniVBpaDFEEnk96ruhfymPEGG5LtHSlo52DY9pvTbPplEI+75fp4nhWZr/BueqCPI3xJIvu8TGgP3le9eF8BCBDt51V3RZ9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z5XsnZBQlaNvG4Y8sBpvBTjBFTKNC8hpx31PQKh3iws=;
 b=Z64+bk6SNoSXY536sSoleLVOy1tTfyZAkCXiK5n53fnu1z/JqTCJ4aZ53ubFrwdOIhJ6rAgAnOfw53Myz3k7DK2YQIRg+WnbqigYkY1OZrC9I4cJzX3wusGGL3pqDz4BWHGW8Pxdxej5AM4Olyk1gFcFUPmS2woTjSY4RINtjEEHRNVaKoiXDH8J2xqBJfCiSZQrGHvzY1LQUqQjWVa/Ksk6UIOZPilvTExfp88M9x2p5WV2Gd3OtgTqrWckLDwUAECHaU8YYhM58eyrPpMyHTXA4qTqWB7dx8sULjUAsy07r85WEBLjp51jJwzSwD+YBhRvnHyi+y7uYSOYyhdEyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from DB9PR07MB8894.eurprd07.prod.outlook.com (2603:10a6:10:2ee::9)
 by AMBPR07MB12108.eurprd07.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 13:05:54 +0000
Received: from DB9PR07MB8894.eurprd07.prod.outlook.com
 ([fe80::8a1a:4536:bfc9:5f33]) by DB9PR07MB8894.eurprd07.prod.outlook.com
 ([fe80::8a1a:4536:bfc9:5f33%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:05:52 +0000
Message-ID: <3b70b677-cc33-4b18-9e4c-725d4d87ddeb@nokia.com>
Date: Mon, 7 Dec 2026 14:05:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: kmemleak: Keep full physical address for OBJECT_PHYS
 objects
To: sashiko-reviews@lists.linux.dev, Catalin Marinas
 <catalin.marinas@arm.com>, Andrew Morton <akpm@linux-foundation.org>,
 Patrick Wang <patrick.wang.shcn@gmail.com>
Cc: linux-mm@kvack.org
References: <20261203115429.2383861-1-stefan.wiehler@nokia.com>
 <sashiko-outbox-249738@kernel.org>
Content-Language: en-US
From: Stefan Wiehler <stefan.wiehler@nokia.com>
In-Reply-To: <sashiko-outbox-249738@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0125.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::19) To DB9PR07MB8894.eurprd07.prod.outlook.com
 (2603:10a6:10:2ee::9)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB9PR07MB8894:EE_|AMBPR07MB12108:EE_
X-MS-PublicTrafficType: Email
client-request-id: e25de24e-399f-4f24-8c9a-cfa8fdea6e23
request-id: 2de9cff1-92f9-46d4-a35a-08df5462d207
X-MS-Office365-Filtering-Correlation-Id: 2de9cff1-92f9-46d4-a35a-08df5462d207
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261021123027099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	GHF//zVH0Dc659P4snPjZwAAteXWXqt/qYMRw38ieN2J/X7tXu+bFnhDZSE+Z/9jLXX3Jj75s9upMQDceusn7VaR0PVt6uTXeLTgWSq6JfMdaRpUR5/AGygR2sdMl9h8d8IG5jP2FRKkLaHvg0tE9y/vhklFECYJ0a4HhkGdXMdPgNBZZNkBTpbDIffr2DTkFEgLzHPICPpmkpAM1dEfzGG0iBeNdW1P+R/Ha4/iLSzfLZOIoW20HeVn9+BVTb0d9dZQr9Yz25DQeO6b6jFIypJdXxsfjsXAkNOG08Dzj9QMyr2hWdTIId/lgmzRFpB4fOHAE3yKbgoSL5bzQ2TprZtmPm2rWOUDj5mrVFxZzVT5QF7oLkhLBHnCrYKoGqILfnY7F02iouA2BS+lHe0AEDoyfbvT197T0IlpeTeLXts+5q62CXwz9t3XnWmnRX1CcBcaou6H4otEkR3oe92DtR68VdzLEJGmN86zVRKJq24mahJvDSTMlKWG/I21oN5Bnqo9sPAjkSdxA1gL9QPHZbZfabf7tTw8zQ4R6DMzp+0B9fb+rTR4Lwwvm2ojuZgkxIJfJAtetmABwqcprq4awSKjWzleEic1r7HIdYRrDqTBloWMQQMUAf5G9fvxabZjXS1iyLKkuB65rpBSU7v+ItDfdWiz5AHe7bmhmeZ0T0w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OFFkS29QNGRvYWZYZHhQNlpjaXZlaVdaMlhrK2FaelEvMVRWQWRvTkVmUTJS?=
 =?utf-8?B?bm1wU0c3TmpWeVRVK0k3NlFwcmpCcktENEJiZThLNXp2WUdmSmgvZ1pBYUJw?=
 =?utf-8?B?N0dyN2xIM1FFOUxnNXBMQjJsN21kMEhIRG05WDJKWXkzb1p4dDVoT2RiRVo0?=
 =?utf-8?B?R2dXQVprV2xIN3cwNEg5NnhLcEhXOVNDcHZadkNGclM5Q2tBZmN1ZkFrRDhi?=
 =?utf-8?B?aUhzeEduNUtkbEpmMG9lNDZjUHNRa3lBT1pVdVdmQnNMOTFJaTJmZ3UvRXhQ?=
 =?utf-8?B?elZGSXplN0Qvc3FZOEhNUWR3WHl6d0J0Y1BGcFQxSFR3RmMzUE9OaFIydnJK?=
 =?utf-8?B?Y0VKTjU1RkhRYUJQdk9PaVN6SWJHbG81c0pZc0RpZkU0SUZzWUxVbTFPOENq?=
 =?utf-8?B?dVhVeTFiVXRGVEVtVFRnL2U2aFdoN1VVc2hvUVRWc0ZTR2lGUXBoYlRLRFYz?=
 =?utf-8?B?b09NRW5JUXRUNkxZSS8rajhGb2w2Nm55bE5NWktPbkhhTXM4YUtMdFlPMGl2?=
 =?utf-8?B?ZmJuT1J1U285MUdGNXh4bmFXT2ZLZXNkWlR4RmpLOHU5WFVkRmRIT2FiK2xI?=
 =?utf-8?B?ZTYzcVl5a3JxNGJVYnQvOC9MRXo4Szd4UnlEa01OUXNEU0dtSm9raDk0TFBL?=
 =?utf-8?B?KzN2cFNoU0x4UVlHU1NjQk81RkhndmF4YWNDL21BVUg2SEdTQkJVbXF4V2gy?=
 =?utf-8?B?Rm8yU0M0YnMxS0ZUdHlSa0NrRzIyblYwdU9NSE1yVFRkc0tnTnRVdlFTZGhw?=
 =?utf-8?B?RmxPTC83cGptRXFnWGdnTGsxZkZESFlGd0NOQkV4L0syV1ZqQnErcUZjbm42?=
 =?utf-8?B?Wi9QRUNaQlhJZDB3NTFTVkNnRmpwdzJpSGhickppRTU2VlNIdnFkVVhuQXRn?=
 =?utf-8?B?eE9JVXl4YTZoVTB3K0ZJaDJGMTd5aUJSaVMxc3lUUFdxSy9aakg4MmFmMk9N?=
 =?utf-8?B?T2FiVFNKNzMwRnlBa2tIbWQxM1Uxc3JtRm81MjRVSGRqU1lZbXhSOVB3cnJl?=
 =?utf-8?B?Rzd4Uk90a29CS05PdmlpL1Q1dkRodFZOZ1hBVXZ1aSt1bjJqa3AxaURLclBF?=
 =?utf-8?B?T0hPVUt5R0xOMjRsalJXSzQ1K0RvYkZwenhtNlF5K3lkYThlLzNDRS9naXhU?=
 =?utf-8?B?OXhyaHZDcHEzRVMvcy83dUx4c243d3RGUitrTlY3U1hDMFRqeDN0TkhlbVMz?=
 =?utf-8?B?VmpIU2JzNVVVb2g4NCs0U0FoR3BQRWczOXkvNHc2dnZhKzgxL3JJcTBNcWlw?=
 =?utf-8?B?SDFZNCs4OU16Y0lLZE1jb2YvWmkwcHlBUi9ObzhPWS9IS3NBa0hmVU95Ym54?=
 =?utf-8?B?eWVXY1VxTEVTVDNpUkM3Q3hLVVorU0twSXlCT1dSaDg5Z3dEZThnREt5UFVY?=
 =?utf-8?B?b3hMUFN1WUdzV0ZmTVNsK29WNHJVV3FFYjlPd2VnYmFxa29DbVVReTdCaElH?=
 =?utf-8?B?cXg2bElyR2hhMFUwdmYvQ2V3RnAxckRkWUhzcjN4Yk0yZGNqUnU4NllLMmtB?=
 =?utf-8?B?cHdZNFNnSlBXOG15R21OaEp3NVNkZTh2QVpwcVlDNmtZalp6K3NPNnpQR0V6?=
 =?utf-8?B?Z1p0Wm8wSDJiUjB3cWRuNjhFL01iWk14cDhMNmZHbnZTVmpnM3p1aEhtZ3BJ?=
 =?utf-8?B?SEwreGNvUEdvWGFzakpFaXhPbFR5NXlVVHBRMGVjT3JCU3hocGFxVEF1M1FV?=
 =?utf-8?B?TnJtS3laKzhSOXRMSFFKQlVsRElnVGtTVm04Wi9yYUN0bkRFckFka3d4K2pK?=
 =?utf-8?B?WnF2bmF3bENCSEF0a0xFLzNiNjRESm5uaWdNRVI4M2hnWVpqVVdhdDgybENa?=
 =?utf-8?B?MzJFNFlqRzE4c2kzSHpCTUxQeVM0encvV0RhTHN0bDArYUticEZ4S01OSUVz?=
 =?utf-8?B?Q00zaFJtcjhHMkxDQmYxWUk4aXRPa0NsMzVDY2FsYmFnNHJMdGgwcmhNaW5M?=
 =?utf-8?B?T3l4UWdTYmhhYmdSZWgyN1JBd1Vja0J2T0UyaUROUncrRXBWbkIycW5help3?=
 =?utf-8?B?bTR2Ry9leDZlVjJHdkE2RERkV0ErMmVDWERZY0g3N3lacDgyWkEzOXBUWFRG?=
 =?utf-8?B?b2l2SUxOSytJbllWbjVlN3BEbmRPanJoVkhqZU9tbWpEdXJyOVBvUVZpYjRR?=
 =?utf-8?B?enhGeUx1VXo2RjdpZlBBcWdyQUdXYUFkajVPWUhaSkljd1ZQOGZBb3ZsdTZm?=
 =?utf-8?B?eVRZbmxZZzRBN3MwZ3RDM1ZnYm1LMFRQalZ5ZE5GeTdvbVlXV3BYbmpQcmlv?=
 =?utf-8?B?NitENmpNdWFiMDJpUllBVXJUb28rdjVIN05ZV3hPRHRnZ0VJdlAxa3NFdG5S?=
 =?utf-8?B?NzBuY1ZoeHBKdllzU3VkNVk3bkczaks1ZUxaYVF1VDlWQkFTV0dJSWJGWTJ0?=
 =?utf-8?Q?fDPiOQ7SVOOnYZBg=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2de9cff1-92f9-46d4-a35a-08df5462d207
X-MS-Exchange-CrossTenant-AuthSource: DB9PR07MB8894.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:05:52.3675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D3MtImU4v0EkQrCNh0/o0uNNxZmeaqOqVnmysfWW1b4SU2bRfFsryNr0Ls8a7a7swFD6XH7gm48VmhN+dHCTJmAYZeixhjF47/4AsF2jJow=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR07MB12108

>> mm: kmemleak: Keep full physical address for OBJECT_PHYS objects
>>
>> On 32-bit kernels with CONFIG_ARM_LPAE, kmemleak_alloc_phys() and the
>> other *_phys() helpers pass a phys_addr_t, but kmemleak stored the
>> address in an unsigned long. Memory above 4GB therefore lost its upper
>> bits. At scan time the lowmem check then compared the truncated page
>> frame against min_low_pfn/max_low_pfn, painted the object black, and
>> skipped scanning it.
>>
>> On our KeyStone II setup, the unflattened device tree lives in a
>> memblock above 4GB. Every pointer that only exists in that tree, such as
>> kobject names, property names and fwnode links created during
>> of_core_init(), was therefore reported as an unreferenced object.
>>
>> Store the object pointer as u64 and carry it through the object tree,
>> lookup, create, delete, paint and scan paths. Virtual addresses are
>> still untagged and cast to unsigned long where they are dereferenced
>> or printed.
>>
>> Signed-off-by: Stefan Wiehler <stefan.wiehler@nokia.com>
> 
> [Severity: Low]
> This fixes a bug introduced when physical addresses began being stored
> directly in struct kmemleak_object.pointer.  Should this include:
> 
>   Fixes: 0c24e061196c ("mm: kmemleak: add rbtree and store physical address for objects allocated with PA")
> 

Looks correct to me; will add in v2 and putting Patrick Wang in the
loop.

>> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
>> index d84c1e2c30478..428e2679dbcef 100644
>> --- a/mm/kmemleak.c
>> +++ b/mm/kmemleak.c
>> @@ -144,7 +144,8 @@ struct kmemleak_object {
>>       /* object usage count; object freed when use_count == 0 */
>>       atomic_t use_count;
>>       unsigned int del_state;         /* deletion state */
>> -     unsigned long pointer;
>> +     /* virtual or physical address of the block */
>> +     u64 pointer;
>>       size_t size;
>>       /* pass surplus references to this pointer */
>>       unsigned long excess_ref;
> 
> [Severity: Low]
> Could this use phys_addr_t instead of u64, and place size before pointer?
> 
> On 32-bit SMP architectures with 8-byte u64 alignment (such as ARM EABI),
> putting u64 pointer before size adds 8 bytes of padding, growing struct
> kmemleak_object from 116 to 128 bytes (+192 KB for the default mem_pool)
> and pushing size into a second cacheline away from rb_node and pointer.
> 
> Using phys_addr_t avoids both the growth and 64-bit arithmetic in
> __lookup_object() and __link_object() on 32-bit !CONFIG_PHYS_ADDR_T_64BIT
> builds, while moving size before pointer eliminates the padding and
> cacheline split on 32-bit CONFIG_PHYS_ADDR_T_64BIT builds too.
> 
> [ ... ]

The LLM has a point here; it would save some memory on non-PAE 32-bit
machines, but it makes it more opaque again that pointer stores both
physical and virtual addresses. Any human reviewer opinion on this?

>> @@ -593,7 +608,7 @@ static void put_object(struct kmemleak_object *object)
>>  /*
>>   * Look up an object in the object search tree and increase its use_count.
>>   */
>> -static struct kmemleak_object *__find_and_get_object(unsigned long ptr, int alias,
>> +static struct kmemleak_object *__find_and_get_object(u64 ptr, int alias,
>>                                                    unsigned int objflags)
>>  {
>>       unsigned long flags;
> 
> [Severity: Medium]
> Should dump_str_object_info() and __dump_str_object_info() also be updated
> for 64-bit physical addresses?
> 
> dump_str_object_info() still parses the debugfs dump= input into an
> unsigned long with kstrtoul() (and prints unknown addresses with 0x%08lx),
> so on 32-bit LPAE kernels looking up an OBJECT_PHYS object above 4GB
> returns -EINVAL.
> 
> When widening dump_str_object_info() to kstrtou64() and
> __dump_str_object_info() to u64, the virtual and OBJECT_PERCPU lookups
> should be skipped when addr > ULONG_MAX; otherwise object_tree_addr()
> truncates the upper bits and can match an unrelated 32-bit object.

Looks valid to me, will consider this in v2.
