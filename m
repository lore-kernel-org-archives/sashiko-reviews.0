Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369342;
	b=rmW+Mh9LXFbpmJh928JoKu8JoY1E0rdrMhhu0Rr8Py1Mkug07OCnxEkGAa0/u/OiMON0
	 hncg4hkpRmW3kC06iqY3lTh1RQQZTew4OI3+I853WfohJlwweFChNCreIAXyuvI7VchdB
	 +HnnPGcqzusav5L7B26sylsfPPvFNBe9yL8L0kaz4WcK05uGsnODY8eeygSlRt2jefY6S
	 m1WyQ2tBDH00F4mqfOG4VGDZz9xghEIcJMN2gJQSvBtI/J7mbDTMBc2XAX+mFF5ynyFJT
	 rOQWbagRofLE+8Y2Y5QIsi+MZxiSIk/0K9KW05SS+h5zrZMuQ9bQggogjp/qMHTK1Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369342;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ugSkPat4jCh+zdGZdpObZEo9IuALqlnAI2vJzeZ/WXw=;
	b=nx94rIgxKR3Agv98B9nAtRx6Bam9/uM/xnVvUbZEGgTgwUIRxSii475u7vLtPzo5O5VA
	 UrgMHjfdYD5V/pnB0LVt3R7fa58qmJ3Oout1/HN74JWMmrz1l02m/wYqkGge74jsJEJkr
	 3RIr6drjGHDuz0VrE9nMftojkd4XtsPK8K70HT0KqOdhO+hzB3dUmI/8WtQIa4sQFy1zG
	 h1io8N8sPc9t+iWfdehSF9rUfecZYRdqJvuyOpD7SORuFaBBFlwxpPR6qigHxN2Lesyd4
	 qt+e4RwVXJaeqr/1SxkE2b/JyCB98GkZSky+2MXPmsLfl0JymEWWMPtl/tXmKdcX2+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=h+xmv95Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.46
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013046.outbound.protection.outlook.com [40.107.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE6D606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 21:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=h+xmv95Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o68llprX+OCgoaKfyVtVkfHSepzPu8DIYBoqb7J/twzgKlVHjqKXZIFnLyatnqPWmLgBHd4grNvPoRWdyHm6katzeqGanFP29YsBDtqkGKtUOCgkWqZ+PALqMQHoV9y9aSQruyFF9s1dnRxBuKt9fWC8ArADjnwN7oeaxe2IQmJ+jfqJxkfsxlTg29H/nnEWBxA2WL7SUxsy+5pgRjwUAKEBBG5xMJdLgEvJ7NTLVCrpUE6TzXOQsfu1GYGC3hAranGh7ws2XDCre9bX8QioSPjfENZ2eW0hFQVJXWWfB0MmV+g3U3FL2LvJ2dFQGivjXH/QJr/pCFnOcJ5DFX/DnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ugSkPat4jCh+zdGZdpObZEo9IuALqlnAI2vJzeZ/WXw=;
 b=Dhp/Cf9lk8ZsYh0W29e+8cvlJRVDJoyVEAXgNJcmllbpvq/Seo6U4vjkDyXW8SfbYfwG6DaCSO/4VPdXnviDBOrqcl2pvOczAjbk+GIwIsfBgyyPIAVHSOhMYudFLFuWh4GtN8rjutRgXkh3InXX1ILLBH5DD4Z8gWHS6TTjMwq9cxwkMGWxZYFNzKZomVOaqi1uJM/xTHSkWDn3J8dj9pnNfC4eFRLOUQRdFYHuXAdlMzYiBReVkRoEjf0Cw+o1OTjFryEpse5nEPsEyE2FNf3c2QXf2eipMSidKMOoHxbHhDAD+PpPtYh30vzM92zV+/wY0g5GeRYE2Q+tmJB31g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ugSkPat4jCh+zdGZdpObZEo9IuALqlnAI2vJzeZ/WXw=;
 b=h+xmv95YqbS1qSIamFZ5NBMshdxk6B2MX0SW6t68k90PeeN9wdWR69XIZS5JhS0ADmUcjsybtZBMF/xvEdvcyk14SzmRTCA896Rh1AshOrCyNOOXO1S6AZBx+cCstdgWroBTMLrRVLJThs9UNMqcw7oAmoIgQILndH7XfDvXwXg=
Received: from CH2PR19CA0006.namprd19.prod.outlook.com (2603:10b6:610:4d::16)
 by CH8PR12MB410303.namprd12.prod.outlook.com (2603:10b6:610:32e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:15:38 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:610:4d:cafe::59) by CH2PR19CA0006.outlook.office365.com
 (2603:10b6:610:4d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 21:15:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:15:36 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:15:34 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v8 4/9] drm/amdgpu: add NVE common layer and firmware loading
Date: Tue, 15 Dec 2026 16:14:52 -0500
Message-ID: <20261215211456.2959135-2-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-271316@kernel.org>
References: <20261215184936.2742365-1-ruijing.dong@amd.com> <20261215184936.2742365-5-ruijing.dong@amd.com> <sashiko-outbox-271316@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|CH8PR12MB410303:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b0665a2-ddf0-4efe-e88d-08df5af0900e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JHjAd6apZwJZO9l2ucMyAR+j65BhZDcJjGtySviiNa+x7/Yeong4Jsf1n2zWmjustHWvhYiIgIHs1p/Bh2dQarDZ/nuNpNNlhKdluKwx5eRXwa6ZuibCR+0uGGIJ0o4y5USYMcdzFt8qOJldFk+PmUfd1LC2D2dr3tQJBO0srqywnAVfCqeQ7VUiTOt4jVfIUUdNFg/pmWNXNCTwPzJo3zJzbiqrKekA1HNKn7irRSthxw7cIK6HfyGmXblvaxzZV5yvON1odA39RMVlHCVVulV6OehEVbPkK6A4pDztSVkPWbocSz6hHvt7IM+OPn2xVHpXP8bKr0ZYJibqVR58Oy5ghccKidwygtEtrd+Oovr+iBSt0k4N8gDX5XBzGBCTt5B8axRnx5mczleb3H0yAyaUQIan8BNeg62QRZHZC1h4+DwdEmsKVLuehLoBQd3YaEU2TEQyYR+sazIHDAG3WKleg7c03kAFmzJn2dB6jw9t0pCAohgRq0xRetpQYNqBRaocXyBhS2zBEkRSjAmZAjaKjJWNApbbY88DOt37Bdk2FgJsfBWjveZQCqJJPkRP8thWB1oCG6K2EdFtRaWj/mGhSTCqfi9l/apVwZG6nN3uu5naoHUUUzV0YakCpOsXw4AjOCzL9s0B+dKZnPzZZpp16tWw7WMnUdnYAZpHkyLDtkafVTR825wW1jcfavxVExO9cBvgp42bSGx78mpjig==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SJHrMNwmi+3Ai3AwNcN4ToSSqNSiBoM0YeHncxHOC8dFQ4Lg04LlXYav35JpO7wnTjJqsOMmG+t39OZULHcDmSik/H6cwVjjvhY4i7d2ncrQfii1iakWxkAtiYNrk57zdyuRR7ObsDt+i0fILM7MB+GtwDU1UaqXXMbVosoplz3ZdSDQ8LVDlmh0oYaCtwM5raGqnM8AQm+aE71iDjYjCCafL05p1jEdz9j9OwAVjvgmb+sxojzNken5w1jQtkdGby2HEKJDSRl14wYmwOor4Co/PGLGGRCzvDtr7RVowG6/IOQ6X3wx+45PtME+Ufzd4AiY2s74zD7CgNirLvylnW0FD3G0TCYReSUA8y9zfTmI18MD+lJnuiPd0BPfAz2b+iBELuGcBsbV9zIhipVwFke7v2EDhMKNyEKVVd0sRod4jgb41sHGxVRndyE6qsRP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:15:36.4622
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b0665a2-ddf0-4efe-e88d-08df5af0900e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB410303

On Tue, 15 Dec 2026 19:12:10 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
>   checks

Answered on v4: the NVE firmware is parsed like the other IP blocks.
amdgpu_ucode_validate() only checks size_bytes, VPE reads its larger
header the same way, and VCN uses the same default copy in
amdgpu_ucode_init_single_fw().

> - [Medium] drm/amdgpu: missing NVE ucode mappings in
>   psp_v15_0_3_get_fw_type()

Answered on v4: the PSP 15.0.3 mapping comes with the rest of the NVE
0.5.0 support, which follows this series.

> - [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
>   order-6

Answered on v4: correct, but it is allocated once per probe and only on
GPUs with an XCP manager, and it was already order 5 before this series.

> - [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
>   RMWs

Answered on v3: correct and small. struct amdgpu_ctx goes from 384 to
608 bytes per user context, and amdgpu_ctx_fini() does 28 more atomic
adds, of zero for unused slots. That is the cost of seven new HW IP
types.

> - [Low] drm/amdgpu: missing __iomem cast for memset_io() on NVE
>   context.cpu_addr

Right, sparse reports these two memset_io() calls. Will be fixed in v9:
amdgpu_nve_resume() and amdgpu_nve_sw_init() cast the context BO address
with (void __force __iomem *), as amdgpu_nve_fwlog_fetch() already does.
These are the only sparse address-space warnings in the NVE files.

> - [Low] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() drops log entries on
>   -EFAULT

Right, a failed copy_to_user() loses the entries of that read.
amdgpu_nve_fwlog_fetch() moves the read pointer while the reader holds
reset_domain->sem, and the copy to user space runs after up_read(), so a
page fault does not run under that semaphore. This needs a bad user
buffer on a debugfs file. Leaving it as is.

> - [Low] drm/amdgpu: doorbell_lock and reset_mutex never destroyed in
>   amdgpu_nve

Right. Will be fixed in v9: amdgpu_nve_sw_init() initializes
doorbell_lock and reset_mutex, as amdgpu_vcn_sw_init() does for its
locks, and amdgpu_nve_sw_fini() and the amdgpu_nve_sw_init() error path
destroy them. A failed early_init then leaves no lock behind.

> - [Low] drm/amdgpu: raw host-endian VRAM accesses in NVE fwlog and
>   update_addr

Answered on v4: same as the VCN log, which
amdgpu_debugfs_vcn_fwlog_read() reads with plain loads from the same
kind of BO. The other structures shared with the NVE firmware are
host-endian too. The fence store in amdgpu_nve_update_addr() repeats the
memset_io() just before it, which is harmless.

Thanks,
Ruijing
