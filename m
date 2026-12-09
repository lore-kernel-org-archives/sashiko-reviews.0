Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796792350;
	b=Z59PzNF6oPeVDu9oTIH+yUFijfq1YS5hcbbriKwfTzGVF4p4915XoduoywHL/1BEtGFd
	 Ox/B5unH+36jZYZQuD0df5lvA1pOH5ay+upGoIDX7InYJ9p3X2evjm/6mMCQukBQxi33v
	 qBqNnw8gVS3K0Kcm24zz+gAs5zsPHK08q/B3BjB75wOUJtjo7a5jXYeTNLM1bM9bFBZSY
	 OjhdJLSyHlkqEpP+grfpOP6+feHNW59zdJ0NGBC3C0I8FfHbkdM+KSPyn+jG5vFH3kJlC
	 MGAtsiSbDSRLt+y0kIG6G4jfkNFT+akevYwrocM1CUD6g2Mb7v6quhUMHAoh8ZPJs9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792350;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 CC:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=KAKP9bYEbJrgPuHmTCPix2bEg15q8OUeyRePXfaEZrY=;
	b=t2v9BhKw0C6xsDxUbft2VTv1PCvhsyVl5EZyio01qJh1fN3tlaUlgZ0tdLPE9qXtOwOh
	 jPI5TmTCfTbHYSnGzfI0pmQ0Gn4QL/Cx/fSu9T2aDR2kyOYTlFkKOh7DjJGcEUZugwnJW
	 10sHQTkDnRb0YHwk2tvnf8heChiAdECkwW39RacuDmXKjKw84Xp0TQyqbcW/zukoavNW0
	 XRofILFlhGVOIMztpmINPCzMaHaADW81925QxVQwIYLfaTmPdh+S/3kSUvdaeBfUxKrc/
	 5TQFBBdFTVl2QAmAGcbfZSD/LLdC/mTMme2tT7T9o9IhCvZOjb986XGsz4u5xuDpMtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hjFT3W3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.39
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012039.outbound.protection.outlook.com [52.101.48.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC68606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 04:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hjFT3W3W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sSxsubfiokCiFOmIGKze/Kllje2DTB8Al8bHpj6/I4xdvS3Hr6zZduyPxzxr62RS/O1R/rbQW/7jW2/gzw0mRSvST8HkyMrvgK5Q1Ui4ehlz06e/RAvMHNJD6/Dw4v8Lh1kO2J9AoqPpaXrCFTzvLbAoimSm8aGPR842aIQTZkewJX4qNWDr0sNfbqBR4rIhjISOVZEPcdKbpeLeLpExCCiAkLzTNyLS4pmwv1CBjQGBSMUifkvXwMvdvUtxoSYeb3sDidCXJjOtnYpSVW9ouEX4izFcW1ix1nfAVMBArgZOkIojZVL6LJpg5DNaNTecuNuyOjXFwoUC/jI2dARbkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KAKP9bYEbJrgPuHmTCPix2bEg15q8OUeyRePXfaEZrY=;
 b=tfKDXtCVI6+sjMrtI9a2X79Fhk1J46ASmywhuhhUuboaD3efWMZUFgohgfY5takR0bnZMMjhTyJ5uCWHHSU81fvs0Gblk6RwiVNfjMko2+mxMnIGCP5PCQJNAit3+FZxrEmKrza+t499fEU2DNhbMMP1A+neB8Pmp5Mz5VcxnP4iA9TVXvANFSjFCmhaN7O0Yh4DmIYtRcJm2znRSVVUS0FWQxP07nrt7PmwKkjVuqZeZ139Xg19Xngxr8NFvFiP80hQlAZXss9VX0o5FlOnvvg3uBavCR/+pjoJVsFSev3PU7NCOcYhpk/Hq5sn+8OAFuL6ZJt4fWx43qko4o6cNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KAKP9bYEbJrgPuHmTCPix2bEg15q8OUeyRePXfaEZrY=;
 b=hjFT3W3WVLrmI/jQFcHiKgVqZIjeKhczIM20MA5RvHfa5GVYJxhi/kokpGYfRVZ9SACf97LrUnJE9RStW5teoG7sV8Dv09zAtFxIAlOmgtE0xoGTEgPo63mRA7m3KqOy1DyemZKDgZgRggWKnnYrXeGR3XAZrKkU4X2uDUtSLcY=
Received: from BN0PR02CA0008.namprd02.prod.outlook.com (2603:10b6:408:e4::13)
 by PH7PR12MB5854.namprd12.prod.outlook.com (2603:10b6:510:1d5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 04:59:04 +0000
Received: from BN3PEPF00022BD1.namprd03.prod.outlook.com
 (2603:10b6:408:e4:cafe::7c) by BN0PR02CA0008.outlook.office365.com
 (2603:10b6:408:e4::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 04:59:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BD1.mail.protection.outlook.com (10.167.248.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 04:59:04 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 22:59:03 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 22:59:03 -0600
Received: from [192.168.0.153] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 22:58:59 -0600
Message-ID: <c7ac4def-e754-4c64-875a-6e2d90e253cb@amd.com>
Date: Wed, 9 Dec 2026 10:28:58 +0530
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v0 2/4] mm: migrate: Add
 promote_misplaced_memcg_folios()
To: <sashiko-reviews@lists.linux.dev>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>
References: <20261207054318.416224-1-bharata@amd.com>
 <20261207054318.416224-3-bharata@amd.com> <sashiko-outbox-255822@kernel.org>
Content-Language: en-US
From: Bharata B Rao <bharata@amd.com>
In-Reply-To: <sashiko-outbox-255822@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD1:EE_|PH7PR12MB5854:EE_
X-MS-Office365-Filtering-Correlation-Id: 46415c07-abcf-4618-3a95-08df55b125d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|7416014|376014|1800799024|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261026121527099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	LoRTfsvJREgcqVkwqmkW5xRMx0G54HObg/t63K0GcIyJY5c4LSQBCxpCVG+F967VHlCIwvpEKPrCgJZLwoY6l9xt6tFDSb8lZ4EFAR7UEzU3mJP2TbbHFk2MYGrpSZyEV88LwauH9jOwNpBgIPhW7oJo9VdTqj24BWJQkse7AnYU8GTvDXv7/G6R3SYMy21V3MNl9taa1YDdhgxS+e8iwPdPuWHPWobyY8ZqpgtsEgPqSLriZB0t+A5yaHaHDOitCR2MtMkrAoV1IIa4J/JgUY5akSYrO3ABLYd0xtxTCqkgAQNqrKsp5hHzqOiCL7NFI0ZNbtj19C64hdJwNi1WVVXma9Nj1EsvhryuNMIFZqyBy7cidhTafeH9X528aOL21KkpibqOD1fU9fklZ56eTqCU3jywHeRdJB+BS0i6gJZocuB+gqCEp5XosjSNF1PivmaWRSTSUWgvW05K1hobXH/+XisJwTw6dkjxNLSLhIl2KTJ0Smp6XSnHLqMObpyurAhYGOw3OhWH4wsF6vBjF0LtlecdHgDQZ01xYLdFY0Py7lFzEvJcxaYpcUlBqTYC7ssq+AUgS8PnjLQmY492CXwEuc3+UXe+1KVVzCOKstUQazlEpzwpd4Z/224sRIclaVZEaqEcP0G40TuGIgXn9azfenuD/kJBoV78nyHxIWchC1H5gmn+6oeRSZaYYKXidAiWJTNJO+IYrfl6wgjzTw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(7416014)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3vwvrjH7ha0fsXOPbBYgQHaujxK/ZyRxoMuav3ZBTQDHnb447SHrQbsnSGzRe1zCcKuHjJGyO+SssN3lVUiWF+T0aITWoYAyQnqegWkq15sYQDXEoQ3MdejFRlcjsx5tdiv9bxImcB7pj0QYgN9EF+6c+nwE5TrDYF4N/JFEE5pulOME5BeikXf76nMSMTnjK1hwSVIGdoy8BaXWLkbEswrNqU7jgNL7QKrlxxT563uYqrbxmbyd/D9mr6V6dnBbm2zCqZ0ohE/eDKQjcM3cq5Rdr4uo26qFvxR5WNNOMuJI+Bm6pccltlUYWvm+4F5vFC4G1oYGYX1qtsosQe5+YB/gqbJVIIbfP2DwJbsLWCzyALpwlOKNtZnpiVSuxuJ2UHlJ5PgAfJBgX4l8PqbKe0l1/kc0h+DptDk/Bexu0FB3J7ECJLF+Y43ilYcv+tM/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 04:59:04.1735
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 46415c07-abcf-4618-3a95-08df55b125d4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD1.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5854

On 08-Dec-26 11:14 AM, sashiko-bot@kernel.org wrote:
> 
>> diff --git a/mm/migrate.c b/mm/migrate.c
>> index 72624f81cc7a0..99a191f6ddd71 100644
>> --- a/mm/migrate.c
>> +++ b/mm/migrate.c
>> @@ -2807,4 +2807,65 @@ int migrate_misplaced_folio(struct folio *folio, int node)
> 
> [ ... ]
> 
>> +	first = list_first_entry(folio_list, struct folio, lru);
>> +#ifdef CONFIG_DEBUG_VM
>> +	{
>> +		struct folio *f;
>> +
>> +		rcu_read_lock();
>> +		list_for_each_entry(f, folio_list, lru)
>> +			VM_WARN_ON_ONCE(folio_memcg(f) != folio_memcg(first));
>> +		rcu_read_unlock();
>> +	}
>> +#endif
> 
> [Severity: Medium]
> Can this VM_WARN_ON_ONCE() fire spuriously during concurrent memcg
> reparenting?
> 
> LRU isolation and rcu_read_lock() do not stabilize the folio-to-memcg
> binding; only cgroup_mutex or the lruvec lock does.  Each folio_memcg()
> call performs an independent READ_ONCE(objcg->memcg), so concurrent
> cgroup offlining can race between the two loads even when f == first:
> 
> CPU0                                CPU1
> promote_misplaced_memcg_folios()
>   rcu_read_lock()
>   folio_memcg(f) -> memcg
>                                     memcg_reparent_objcgs()
>                                       __memcg_reparent_objcgs()
>                                         WRITE_ONCE(iter->memcg, parent)
>   folio_memcg(first) -> parent  <-- memcg != parent, VM_WARN_ON_ONCE
> 
> The same mismatch occurs across folios with different obj_cgroups or
> source nodes as memcg_reparent_objcgs() updates them one at a time.

I have fixed this by batching by objcg instead of memcg.

> 
> Separately, get_mem_cgroup_from_folio() maps uncharged folios to
> root_mem_cgroup whereas folio_memcg() returns NULL, so mixing uncharged
> and root-charged folios also triggers a false warning.

I am not sure if mixing uncharged and root-charged folios happened because
patch 3 built batches comparing folio_memcg() which returns NULL for uncharged
folios.

Anyway this will not be a concern when batching by objcg.

> 
>> +	memcg = get_mem_cgroup_from_folio(first);
>> +
>> +	nr_remaining = migrate_pages(folio_list, alloc_misplaced_dst_folio,
>> +				     NULL, node, MIGRATE_ASYNC,
>> +				     MR_NUMA_MISPLACED, &nr_succeeded);
>> +	if (nr_remaining)
>> +		putback_movable_pages(folio_list);
> 
> [Severity: Medium]
> Will a single high-order allocation failure abort the entire batch when
> MR_NUMA_MISPLACED is passed to migrate_pages()?
> 
> migrate_misplaced_folio_prepare() -> migrate_balanced_pgdat() checks
> only order-0 watermarks, so a fragmented target node with plenty of
> order-0 free memory still allows large and order-0 folios to be isolated
> into the same batch.
> 
> For folios with order > 0, alloc_misplaced_dst_folio() uses
> GFP_TRANSHUGE_LIGHT without reclaim or compaction and returns NULL under
> fragmentation.  Because migrate_pages_batch() sets nosplit = true for
> MR_NUMA_MISPLACED, -ENOMEM skips splitting and aborts the batch, causing
> migrate_pages() to stop immediately without trying the remaining folios.
> 
> A single unallocatable large folio near the front of folio_list then
> forces putback_movable_pages() on every remaining folio in the batch,
> defeating batching and starving order-0 hot page promotion.

I have fixed this by maintaining 4K folios as the head and large folios
at the tail so that no 4K folio migration fails due to fragmentation.

Regards,
Bharata.
