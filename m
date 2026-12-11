Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796966898;
	b=gHUQg97r4VcpYXRERxB2wdEDR/iamb63rewJMtCanDN8SbZeU7q+LimTC/azBeHdhIGy
	 alKFLtdJZJIjuWMJ34Qunyc+9ADHBRfiD6SctygM9tJNEBkslZYRbAFEM4RuWf2p19lI0
	 bbyjaH19Kb472g3U/DPFWoL6xvLDiM579U/cQMXGwsGd7w9mo4Iduu5Afkbfj6B6OfPGw
	 byhvvLApfsBspUA53dyePK8+FwwymN+Nx+YT82wVjCgu6kRBGeTqlI6+RrHgAAnFpreTP
	 nXcZVOltsTxwKl875uYSRC1sO+LW23Q3cezQF6jW5tE/3phO/Kv2gy1Q5naLWvI4nfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966898;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=r6FuFo3fKEQ37jsIbpDIGE4r+/XkpkSUQY+rZKstlEM=;
	b=th+NW0Y9NJWizF/ZV9EG7HvXaSvcDyyRfSaeIdEILRJmY2mEn3JPHUoVs/Wu3d0gXbQ/
	 MZszVj7XNwzNn0BcHAJPSqaFiuC6MZo2PoYzJAulwTgJAyOwSZz+EpoW+Z8W6gJiCbIYX
	 0ZAh451NgxmL39DTg2DbRjg82U0hGoXsfW9dqw/l3+Utx+vAdB8Nm5c7z3iA6h8O9GWuS
	 3OAK/X12OtnBs5DkTDx39FGD3aELf1J9HLCys+4yczBBZKUcDMHOSmXoZQCohYCEhe0Lw
	 D5yEQDO/oNH7spO5AeCY3FqqsL/5LRCvoa+WCLc1VbOV2b3QOv0X3chX8CRXhuBLo5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SvzFgbT1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.25
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010025.outbound.protection.outlook.com [52.101.56.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D116606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D116606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SvzFgbT1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jEbK+H2TVMfO/iA8jV0sjHoO+XzV5Jw1oaIKOtx7+pmdSy19Jfyx+FNJiwahH7f3mMxhKVlIbvjmetMdb9w7ldTQ6JCU8S35o9a/4JxOgXH5B9xVaoY9LlTrsmSoIleqdYSyHzmmOkw6LvY/Jd10C8AROjJUVEOmG1QxbkNOnbnL2KGXA7Kos+5t1lNggJk8u2N9MB9/5OnOYA6Wa9RPhSlJTDO4CL2ReljsaygFLn7U9y6zriaCeWFCu46hOfS+lUkSwQXHjjZLH2NMEoIBnjwDouIBPjie7bjud629Xkrawna2ADt45Wb2d6cp9hfRyPceYprLB/8Rdxy85hdqyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r6FuFo3fKEQ37jsIbpDIGE4r+/XkpkSUQY+rZKstlEM=;
 b=IQOyqvV2CX2sg+XuHKRLezfjyQs3jbku1SpMdsB6HV28Vde+BtqsUnUZWMERt8ARLeMrl7IodnIvQBOBkidoGNxD24vf0doim2HD021WaLBGphERvxut4sd2lId9xHIIGLGu2PW4zElq3nJkTNitxecx0sP6btESkC1NRzrRivqm/S0+RluFarxhM/fKXmPkglT4NTFuGYCF7FPAVIJfTOGONaOVURTz+5mY/x5b4yCqj6YRUdWN2EI2vKqUZ6HzZIpnISCnSZ14L9TeTgHV0OSUMpE3wjBhbAhIoXBJ26M38QiWxSwQvDlBTtmtMaX44HPz1EtTdjC3sep8v6lnag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r6FuFo3fKEQ37jsIbpDIGE4r+/XkpkSUQY+rZKstlEM=;
 b=SvzFgbT1EY1Ae36L/QMm4QTxgsYu782+nb6YF546Fhkbz77AKwWvada4KZ7lGEEac+ISWelJPIE0C6bm2VxSBmxQaNjPkom9bv/uIGNZAyfcmFCc4MpxDoTcYaqaK16CiNiSQ3r+6i5MRC30MtCguNEBbyTEE4wkGSV9nV3EApk=
Received: from PH8PR07CA0040.namprd07.prod.outlook.com (2603:10b6:510:2cf::26)
 by CH2PR12MB4070.namprd12.prod.outlook.com (2603:10b6:610:ae::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 05:28:09 +0000
Received: from PH5PEPF0000002B.namprd04.prod.outlook.com
 (2603:10b6:510:2cf:cafe::12) by PH8PR07CA0040.outlook.office365.com
 (2603:10b6:510:2cf::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 05:28:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF0000002B.mail.protection.outlook.com (10.167.243.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 05:28:09 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 23:28:07 -0600
Received: from [192.168.0.153] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 23:28:03 -0600
Message-ID: <a5ce7bd7-3a0e-4452-a6b8-11417e35b61e@amd.com>
Date: Fri, 11 Dec 2026 10:58:02 +0530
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
Subject: Re: [RFC PATCH v0 4/4] mm: Switch NUMA tiering balancing to use async
 promotion
To: <sashiko-reviews@lists.linux.dev>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>
References: <20261207054318.416224-1-bharata@amd.com>
 <20261207054318.416224-5-bharata@amd.com> <sashiko-outbox-255824@kernel.org>
Content-Language: en-US
From: Bharata B Rao <bharata@amd.com>
In-Reply-To: <sashiko-outbox-255824@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002B:EE_|CH2PR12MB4070:EE_
X-MS-Office365-Filtering-Correlation-Id: e5e46241-8e07-4b19-a1a2-08df57478abf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|82310400026|36860700016|7416014|1800799024|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261021135927099003|261021123027099003|261022113327099003|261021121427099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	7mSMcYTD6H8fenXQHsn5W+PMc4f/Eg46/82/Am2dYMbDCroGE9lyv7jgV8BCRsuzaJogVuG+sEUoNaO9JCUFbSDEsNrnUckxksgLgTZsO6AkBV3hSnKpx9mnZKMKzIJh9GaBYjmJDPh4yn9UFNojPToDA2br9O2at02OEVUD+2OIasSqOBp/R+aXINt6QwweCcEndFOyo2Fx11N9GAzoVzXD2kmiuQ9Xa9hago7wqaKXSlwDqGlwkzxgfWL+2Mr7jHe2l1siPAA+LDyhkGoMlbWCc0fexjVcUhpZojFCpySw8C8LNZNMgwze5iKcw6mizLW8FWmwTOuk67fQIK6ICNERMoBpKPeztYoueWu8IYCeNpunbj44ft7duYm5H0nAG2FyvxNTdJeYI39HVdhnqaIXSyZrCLsUzBMKHdHgd1/ucF8gSWLXK+0jcBPJ3BH0iCNUT3W98P4Ms8M+qvLsTtmD0nn3v/gg5oTin1wQo7eBrKid0RD9cbu1P39C0/bgzuBCvV/1+UPY3BCWqV0a1/lmWZPagQHr0V5dCS/YmFt6fSIi7iWo/qU0CzUkOeLtbJOXCAWFU7qZ6PSc86zKvtlnT+EcIvo4VEEheppbY38C65MOBn6lzVORwoOReKgBI/wNRl3J0Z7AapjBDbuwEMCmU0RE/q8PyKse0jhQUAllqzzxSHl94frxIn1/GdSS7bAJ5XEq36dmxwXuiCR3FQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(82310400026)(36860700016)(7416014)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021135927099003)(261021123027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CDUBQi8Dx36Q29eKXePU14GHrfzo4c8lnW6KAaVRFuRhxgtACzThhQ1VqUEBTgrtt6n4ur9AU+RbXIH1MAR2HocjH93C0rRB6Mg5zUW3bMy85vyyVbK8UQiSnF/ntwOdsYidIfoLXDGDWq8VJsMaNbIA4uYojHRsXWP48iB9wv7ClvytC630X/EhxvCVjr4THm7B3j4pDJvN1GseCAIChQmN5VpeMjGFGDbe7kVrXuWDzLSpAvVpbolHlyzH93/I0GSqCPW6zeEw+o2fx5yg6NM8AYQ4/CnutCU2YESW8ge6XuLEww7JMvX3cNmV+72Air3NAQI5J2JXu29YZLBMU1hQ136A/mDxqj3f3MBmbcmdvkp2gDDGnUVNXB6LhXiOF0PN4W+vdCXxrYhj7/q00Q5aaAJW1BvNV45Bv2mcO6vN9jpJeAoXHN8Lob1ncXPG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 05:28:09.1287
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e5e46241-8e07-4b19-a1a2-08df57478abf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF0000002B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4070

On 08-Dec-26 11:14 AM, sashiko-bot@kernel.org wrote:
> mm: Switch NUMA tiering balancing to use async promotion
> 
> This commit changes do_huge_pmd_numa_page() and do_numa_page() to hand off
> lower-tier NUMA hinting faults to pghot_request_promotion() for
> asynchronous promotion by kmigrated instead of migrating synchronously in
> fault context.
> 
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 75e8641bf9ff9..e7d141ba051fe 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
> 
> [ ... ]
> 
>> @@ -2385,6 +2388,13 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *vmf)
>>  					&last_cpupid);
>>  	if (target_nid == NUMA_NO_NODE)
>>  		goto out_map;
>> +
>> +	if (folio_use_access_time(folio)) {
>> +		pfn = folio_pfn(folio);
>> +		promote = true;
>> +		goto out_map;
>> +	}
>> +
>>  	if (migrate_misplaced_folio_prepare(folio, vma, target_nid)) {
>>  		flags |= TNF_MIGRATE_FAIL;
>>  		goto out_map;
> 
> [Severity: High]
> Can deferring promotion to kmigrated bypass the faulting task's cpuset.mems
> confinement (here and in do_numa_page())?
> 
> When a task's cpuset.mems has two or more nodes (for example, nodes 0 and 2
> while excluding top-tier node 1), task_numa_work() still scans it, and
> numa_migrate_check() can return node 1 as target_nid without checking
> cpuset_current_mems_allowed.  Previously, synchronous migration ran
> alloc_misplaced_dst_folio() -> prepare_alloc_pages() in the faulting task's
> context, which constrained the allocation to cpuset_current_mems_allowed.
> 
> Because kmigrated runs in the root cpuset with all online nodes allowed,
> promote_misplaced_memcg_folios() will now allocate on target_nid and promote
> the confined task's pages onto a disallowed top-tier node.  Checking
> node_isset(target_nid, cpuset_current_mems_allowed) before setting promote
> would preserve cpuset.mems enforcement.

Right. In the sync path the allocation in the faulting task's context
enforced its cpuset, and that is lost when kmigrated allocates. Fixed as
suggested, both the hint fault handlers now don't request promotion if
the target isn't in the task's cpuset_current_mems_allowed.

> 
> [Severity: Medium]
> Does skipping migrate_misplaced_folio_prepare() here (and in do_numa_page())
> delay kswapd wakeup and cause hot promotion bursts to be dropped when
> top-tier memory is near high_wmark?
> 
> Previously, migrate_misplaced_folio_prepare() called wakeup_kswapd()
> immediately on a hinting fault when migrate_balanced_pgdat() failed, so
> demotion started right away.  Now kswapd stays asleep for up to
> kmigrated_sleep_ms until kmigrated_walk_pfns() runs, where
> pghot_claim_promotion() clears PGHOT_MIGRATE_READY before
> migrate_misplaced_folio_prepare() wakes kswapd and returns -EAGAIN,
> discarding the entire queued burst while kswapd is still starting.

Right. I have split the head room check and the kswapd wakeup out of
migrate_misplaced_folio_prepare() into a helper, and
pghot_request_promotion() now calls it. So kswapd is woken when the
request is made, as before. The request is still recorded, since kswapd
may have made room by the time kmigrated gets to it.

> 
> In addition, when top-tier free memory is just above high_wmark,
> kmigrated_walk_pfns() checks migrate_balanced_pgdat() one folio at a time
> while isolating up to kmigrated_batch_nr folios (up to 128 MB to 1 GB for
> 2 MB THPs), so alloc_misplaced_dst_folio() fails without reclaim and drops
> the remaining batch.

Right. The folios in the batch are allocated on the target only when
the batch is flushed, so the per-folio check doesn't see them. This
hardly matters for 4K folios, but it does for THPs. kmigrated now counts
the pages in the batch and flushes the batch first if the batch and the
next folio don't fit. Also, large folios are now kept at the tail of the
batch, so a failed THP allocation doesn't abort the small folios.


> Dirty file folios also now get marked in hot_map and
> scanned before being rejected in migrate_misplaced_folio_prepare().

Fixed by not requesting promotion for dirty file folios in the NUMA hint
fault handlers.

> 
> [Severity: Medium]
> Will unconditionally diverting all lower-tier promotions into pghot create a
> single-core throughput bottleneck and an idle-to-active polling delay?
> 
> kmigrated_run() creates only one kmigrated thread per lower-tier node, so
> all scanning, isolation, unmapping, TLB invalidation, and page copying for
> a lower-tier node are serialized onto one CPU instead of scaling across
> faulting CPUs, and kmigrated_walk_pfns() flushes batches whenever target
> nid or memcg changes.

Moving the promotion cost out of the faulting tasks and into one thread
per lower-tier node is the intent of this series, similar to kswapd and
kcompactd. Batching reduces the total cost too. In the memcached test in
the cover letter, a single kmigrated promoted 69 GiB in 22.6s of its CPU
time, and the total promotion time dropped from 59.3s to 40s. The
candidate rate is still limited by numa_balancing_promote_rate_limit_MBps
and the hot threshold when the request is made, as before.

If one thread per node turns out to be a limit, the batches can make use
of the ongoing work to parallelize or offload the batch copy in
migrate_pages(), or more threads can be added later.

> 
> Moreover, pghot_request_promotion() sets PGDAT_KMIGRATED_ACTIVATE without
> calling wake_up(&pgdat->kmigrated_wait) (there is no wake_up caller for
> kmigrated_wait), so an idle kmigrated always waits out the remainder of
> kmigrated_sleep_ms before starting promotion and wakes periodically even
> while idle.

This is the same as the comment on patch 3, please see my reply there.

> 
> [ ... ]
> 
>> @@ -2416,6 +2426,19 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *vmf)
>>  	update_mmu_cache_pmd(vma, vmf->address, vmf->pmd);
>>  	spin_unlock(vmf->ptl);
>>  
>> +	/*
>> +	 * Account the fault on the top-tier target only if pghot accepted the
>> +	 * request. Otherwise nid stays on the lower-tier source node, which
>> +	 * task_numa_fault() ignores in tiering mode.
>> +	 */
>> +	if (promote && !pghot_request_promotion(pfn, target_nid))
>> +		nid = target_nid;
> 
> [Severity: Medium]
> Can passing an unpinned raw PFN to pghot_request_promotion() after dropping
> vmf->ptl allow PFN reuse or a concurrent mbind() to violate MPOL_BIND or
> single-node cpuset.mems placement (here and in do_numa_page())?
> 
> pghot_request_promotion() records the target nid in hot_map->phi[] by PFN
> and drops its temporary folio reference, and page freeing does not clear
> pending hot_map->phi[] entries:
> 
> CPU0 (Task A)                    CPU1 (Task B)        kmigrated
> do_numa_page()
>   pfn = folio_pfn(folio)
>   pte_unmap_unlock()
>   pghot_request_promotion(pfn,
>                           nid)
> munmap() -> frees pfn
>                                  allocates pfn under
>                                  MPOL_BIND (low tier)
>                                                       kmigrated_walk_pfns()
>                                                         claims stale pfn
>                                                         migrates to nid
>                                                           <-- policy bypass
> 
> Because kmigrated_walk_pfns() passes vma == NULL to
> migrate_misplaced_folio_prepare() without revalidating folio identity or
> mempolicy, Task B's folio is promoted onto the stale target_nid in
> violation of its NUMA binding.

Right. The record is tied to the PFN and not to the folio. If the folio
is freed and the PFN is reused before kmigrated claims the record, the
new folio can get promoted. The window is from the request to the next
kmigrated pass. kmigrated only checks that the PFN is still the head of
an LRU folio on a lower tier node.

This could be fixed by clearing the record when the folio is freed,
which adds to the page free path. I will take this up as a TODO if it
turns out to be an issue seen in practice.

> 
> [Severity: Medium]
> Does feeding hinting faults into pghot expose two memcg reparenting races
> in kmigrated_walk_pfns() and promote_misplaced_memcg_folios()?
> 
> First, kmigrated_walk_pfns() caches an uncounted struct mem_cgroup pointer
> in batch->memcg across rcu_read_unlock() and cond_resched().  If that
> cgroup is offlined while its folio sits in batch->folios, ABA slab reuse
> can mix unrelated live memcgs into one batch:
> 
> kmigrated                        cgroup offline / alloc
> kmigrated_walk_pfns()
>   memcg = folio_memcg(folio1)    /* cgroup C */
>   batch->memcg = memcg
>   list_add(&folio1->lru, ...)
>   cond_resched()
>                                  __memcg_reparent_objcgs()
>                                    WRITE_ONCE(objcg->memcg, parent)
>                                  C freed after RCU grace period
>                                  new cgroup C2 reuses C's address
>   memcg = folio_memcg(folio2)    /* C2 == batch->memcg */
>   list_add(&folio2->lru, ...)      <-- mixes parent and C2 in batch
> 
> Second, promote_misplaced_memcg_folios() checks
> VM_WARN_ON_ONCE(folio_memcg(f) != folio_memcg(first)) under rcu_read_lock()
> alone, without cgroup_mutex or lruvec->lru_lock.  Concurrent
> __memcg_reparent_objcgs() updates iter->memcg one entry at a time, which
> can fire spurious warnings (and panic under panic_on_warn) even without ABA
> reuse, while ABA-mixed batches also misattribute NUMA_PAGE_MIGRATE and
> PGPROMOTE_SUCCESS stats to the wrong cgroup.

As mentioned in my replies to patches 2 and 3, I have fixed both by
batching on objcg instead of memcg. Isolation keeps the folio to objcg
binding stable, and the folios in the batch pin the objcg, so it can't
be freed and reused while the batch has folios. The check in
promote_misplaced_memcg_folios() now compares folio_objcg(), so
reparenting can't trigger it.

> 
> [Severity: Medium]
> Does activating kmigrated_walk_pfns() via pghot_request_promotion() pin
> every cold page in a hot 2 MB subsection before checking hot_map->phi[]?
> 
> For each PFN in a hot subsection, kmigrated_walk_pfns() calls
> folio_try_get() and folio_put() before pghot_claim_promotion() checks
> PGHOT_MIGRATE_READY.  On sparse 4 KB workloads this adds up to 512x atomic
> refcount round-trips per hot page and transiently elevates _refcount on
> cold neighbors, which can cause speculative refcount-check failures in
> concurrent COW, folio splitting, compaction, or reclaim.
> 
> Similarly, kmigrated_do_work() runs an unconditional atomic
> test_and_clear_bit(PGHOT_SECTION_HOT_BIT, &hot_map->flags) on every cold
> 128 MB section on each pass instead of pre-checking with test_bit(),
> dirtying every section's hot_map cacheline.

Both are fixed in patch 3, please see my reply there. kmigrated now
claims the record before touching the struct page, and checks the
section bit with test_bit() before test_and_clear_bit().

Regards,
Bharata
