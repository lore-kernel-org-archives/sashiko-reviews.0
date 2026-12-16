Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797380335;
	b=Soj029kZwxX2Phy3sbvxaD+tamFafYtYRg1YGTmixgxE4vpvVdBt2hDLurvn7QvEodgd
	 7XAsdOenUQZ12c9DXGh/Rx3eBYRVW0iQbkD+HJz6rNX90nu+XBDgtG+Q0pffrXJrYuVW/
	 2KJDXiZrqclvfwTZRmWswiRPkQmMJd+RHVMgAp+jxAkUMlCrgxuX7Joyp870pwaCzvIDU
	 F7uphe3Mnru79/SFpOosf8UZcYWRjA6ySilfbqhBVXUpSfywLlQJy2WR+xS38wwGJcLqk
	 h70mh13+zD5irTX0KjvteVzAbUxOozWUmbyaJkEFX32t6Xd751C16qbUb3TTU1R2f/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380335;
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
	bh=eHbMmHt7RBAOGXVb8lMCY1g7q7Kg/XU1e0oHUFrhW9I=;
	b=3m7JATncO8bYFqaGzEVxudcqC6Vb/E7NmIVyAZOYb5+J04t9zwIdZZk9AZKqMM3sT/mP
	 H4IyRkVfFa3u2mQOI+MOd8n688ghISr4+SKvnnCflku+whFzbGXCH+3FWYEzBWgxyk/RB
	 gQMo4eDBl7vGMj2twtvpgjiNME+po0CzC7YCdXhB2nEkJ2abBaaG3ZQu/XyR5OsjvwWw2
	 UYjIssdF8kWOKLuTibgCaN31a9tQE35t1JSn6HGaNUD/P9OuQTKViQBDKUIBaV/D0+HDP
	 msrdwc1kGFrxisWNdVOCRWj6yLXanaBm7kXGo0Vk8koX5yQUwEFTg0fQa6433BI3Exg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="VK/1gfCV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.3
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012003.outbound.protection.outlook.com [52.101.48.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C4A606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 00:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C4A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VK/1gfCV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xFf/YHaQusVFRy1xt1+n6DMmxjUG6+8V8mu8ty02N0/ekM0dZ2m23VwdYpUrN9U+es1TUsACMC8Bz1iA2hq2scCL7TPIndAj60OR5ULcfaMG6MCP7ZCn4ULjTsPGlcdCuMH4EDBwCqA/rdrG8YAlhwqJ6M7WemBo4k5gL2cQiFEcUzCBScF+rTxns+t/pnm/Mmsw0bltqXvVZijNNizNRo82ZoRFgqprLQpq+lshECIZQM492QznJVSKr433UMup0dn4VuYhOFHMgB3NQorr8wDxAU8NOAHrefqxMrArC9HV4Dr0Um1p0mikpX/4HqNt7tOu5PodGqxQS2urpHuOyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eHbMmHt7RBAOGXVb8lMCY1g7q7Kg/XU1e0oHUFrhW9I=;
 b=yASTOLSpw2JpVzm/v10RdcvUWsxUqGapZT/dtpyyOEN7FmMtI86/SH5AiLzmJSR+/+ofbA0aUAXFl1JvRqYyFeebwA2PK+YOtrDPqK7SD9lwaGR/PPyBgriurote1oyYJUyxYNTgmL5VKplWJ7L/g8V654BqX4O6jwjz2Yxa+K8s0mMrJdeFRmsU1X0fhKEqpVryr+5ns/kRdwk/DMK1NeGwsNzcav7dnAtw8MdkSMJ3RI7JxPGWaQUmus+hbZWRQ+w+ZimwinQkXL9rF0wACoO81Z3gan0grzfFP3qOJWiNzcnNs1ESG4lUHMilLPOGBPUrtAGneXdZlZvx2A+TZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eHbMmHt7RBAOGXVb8lMCY1g7q7Kg/XU1e0oHUFrhW9I=;
 b=VK/1gfCVK0HR+EshPAoL1IR33ArCLxrrZCi1nuXaGHMwgl9oh/TegJEVUjz25p8mjiSh1ixzxdQ9TcIbyet7TiubX5r/FbOJaJtkK2YnEJh2bODaztOHO7CE+BunHRHFNPSohSuITpnIEtbsolrdtGHo4iKIf4WNHDCy/7mrLVU=
Received: from BN9PR03CA0461.namprd03.prod.outlook.com (2603:10b6:408:139::16)
 by SN7PR12MB6692.namprd12.prod.outlook.com (2603:10b6:806:270::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 00:18:50 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:408:139:cafe::4c) by BN9PR03CA0461.outlook.office365.com
 (2603:10b6:408:139::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 00:18:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 00:18:50 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 18:18:49 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v9 4/9] drm/amdgpu: add NVE common layer and firmware loading
Date: Tue, 15 Dec 2026 19:18:35 -0500
Message-ID: <20261216001836.3240153-2-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-271487@kernel.org>
References: <20261215212055.2966004-1-ruijing.dong@amd.com> <20261215212055.2966004-5-ruijing.dong@amd.com> <sashiko-outbox-271487@kernel.org>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|SN7PR12MB6692:EE_
X-MS-Office365-Filtering-Correlation-Id: b864262d-4b12-448a-6731-08df5b0a28e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261009223027099003|261026121527099003|261026140227099003|4143699003|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	2LAOjU9H9nABGzkS3gGWASBaxXUS5nXhAhQi690me0Zn1qcolqa6JC1Hpt3xWsXLPFQw1KRT/FECWx8G1wvCveFkT582wnMaocjCEDNVyGwnDFQxl8CMLvg5R393m4GyWpRIx+NohtgUbBj8N85fKXXLHHPurg2/X9yZLyrvtMSf75rEFDa5wLWKgu+NK6b2NHCY15fd8VKb5ojYaMduJeq1bz79hILb8iGW5XxDnKT4qv6jJr1EACUnzOZ7aL2pi3kvQf1dAlIQqZs/CF6pJoyaeBFscLcahJk4w94t2ew/Nr37MTdvXZlrvzOqc3APhsqfrlRkHugaTkuFu1i8JXCPtZIWHEtuKLxXuVqy50k9JvbwCxW6d2/9VCEhHe6h92xrnF8X3upokiCyLb3KhbsnEYxlwK2j6OzBxwLk9b14MPRLsQ8ky8XnVhwhWAS3/gPY5IXmlWs4QaBUlIxV/2IwRSXTAhso4Esq4F54z6mI0RFCk4clEwnRl2ZINQroF8gpywlbHq02RhmhUs+j3/3jmvd6lSt9soRETDY/q1EFsmLPASPGScF+JMArGYkaWemC7qTDyyrgpfeGxV6njU/tzRY3bPLJVcZR5RnHk2gpnEXj+zANw1b572g/14DqiAj/qXgUJYyGhbvqqDOLUG8yG6GNILuZWs+19Vw480DQ0Erg1bYkcP5+UZ9xmGJS6DH7ZwDGqojYSmHp6lv7Yw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MxyHgZdv7I0CsU0kqsC2yOtYTno8iaaoLj0CFqsIapOOEskZRQEDTu/o6EUdSJAVnIxOPPjTyG1BeRLils/f1GP+KkwHfdiRSXwdJP2Aup4WOky3wUUo2cDPPk8wOy46eFcF9GwkDUyOaoy4fe4V5z1wXn+pk4u01wMQD2AoHnmri+6Z71Ic8WGSt4Og1YHc7YqpfASZA2mr2NHeQb1uODOSOaMs34VKC0dP/E1fw8mZ5G0h1W9Mo/bgLiIZnS//Nxa8NhdXD3S2+0Tv9IBuPH04zGuhVoOdEUa3FZoPpqjHIZOULefXQbhDKWgYY5FdRYx7UudrFT1ewxHy28X2WLfIOExMq0tH+DZAkxIek8H/NbbQY6nSXEEuO8GDq3vVxHOhoKYbQJsFvN2Dk7tZGHDXimvIr8E+66D9jixTGUAsfp4IMREAIAy0DqwUc0W8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 00:18:50.3124
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b864262d-4b12-448a-6731-08df5b0a28e1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6692

On Tue, 15 Dec 2026 21:43:00 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [Medium] drm/amdgpu: missing NVE ucode mappings in
>   psp_v15_0_3_get_fw_type()

Right. Fixed in v10: psp_v15_0_3_get_fw_type() maps AMDGPU_UCODE_ID_NVE
and AMDGPU_UCODE_ID_NVE_POST_LOAD, as psp_get_fw_type() does. Without
them, PSP 15.0.3 fails the probe when the NVE 0.5.0 firmware file is
present.

> - [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
>   checks

A cut-short file already fails amdgpu_ucode_validate(), because
size_bytes no longer matches the file size. The other cases need a
firmware file with a wrong header, which only root can install. Leaving
it as is.

> - [Medium] drm/amdgpu: failed idle gate strands NVE power slices on idle
>   and suspend

Right, on NVE 0.5.1 a failed slice power-off at the idle gate leaves
cur_state at AMD_PG_STATE_GATE with subsys_up clear, and
nve_v0_5_full_gate() then returned early. Fixed in v10: it calls the
slice power-off in that case too, so suspend and hw_fini() retry it;
amdgpu_nve_pg_power_switch_off() turns off only the slices that are
still on. While NVE stays idle after that PMFW failure, the slices stay
on until the next job or suspend.

Thanks,
Ruijing
