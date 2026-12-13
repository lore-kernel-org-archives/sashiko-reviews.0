Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797198243;
	b=uXpaXsyi4fMkXUEVmd6SuXXJFM7MS9Srqx6sjTjKaBSyPPfRZi/efq8ON5EHbwJPh1ZS
	 FHfg+S03PIWp2tOj8lmRJOYlrmS1QCt5F4/jjUvvTqT1EgppERwIxP+uNVuPHws74R7G4
	 B/shu+8p60sNkLo6KELXnR8UNvpzLm89mfokMYkwPvG+CldyF6N3D9Wram8S22qPs2z+d
	 gyky0PWMQeKtBeyRdBEeiQEtIP9l/6eGLWA6foDmGv4qZrfAFjURIF3cUAmRP10bdVaop
	 nR+dIy0KqGzY9+wDRyAnBosp4ExMWyKxiVbNBaEKnAZwwNK6br3m7ozfl0PuzhlGiYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198243;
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
	bh=VNQS6gigsEJ8X4LW+CjIxtwTjidUeW3NmIitu2o0XpA=;
	b=PV8YfTw0RvQCVivtyOQstnhp7swwVCNPks6rUwjgNDK+t7PZ2gnQVQ2k78OmX17UVZJ8
	 nwjYjwoyma4K6ifLcft7trhuv98EgoyodgD6kx2aePjbqdSDXiGyIqA7HNqvcWHb0KbHS
	 Uu4qlsdAurz+/xzhWi0YXa2ICzwrj+StKEKfxAYbSgu1XZipKQW6R37quFLN5UZ85HyoE
	 BNs53eHpIdzV8lX3CuJdBWSe/3Z34gAVG4F20/kRDoArd7I0l6+HZND8GZAJv8zDyVrXU
	 KU1vKYgsWzmUnxNbldOGP+0h+iD/IcjgiUdPMjQSWOBha2YBXUxb1kT787OOFBDtHEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=a3GLRQD4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.50
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010050.outbound.protection.outlook.com [40.93.198.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81222606A327
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 21:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81222606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=a3GLRQD4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aAYFAmSOV9mBM/2VlzWjXHnzrlP0hniTBZS5PG6hrqsLHDQ/2rRC/ctQaP2oQxX8/eqJwcalX7lo4LYDr0HsrYUIIxfWIIJ49b1h1owdl+ORg9uflbbfmYN3adTPeu/inAfVFbMxxF+idFwl/LU8G24M37czsCwyRlK5b0EJME7UxGOaGWyCEWYErUzee+ab5GKOhiVvSgyJpRhrRnYYBY3toReWdjtYqRO+aAa0tv3E3z3Pli0lCnIVG8Ym2eV22kLAOSqhj/67r0inFlcFoPe+JSdsl19oej9pBPc8UfpHzyC92U8UmuXLpESKv90EXpIYt1J7Cwp9q2D3lAliIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VNQS6gigsEJ8X4LW+CjIxtwTjidUeW3NmIitu2o0XpA=;
 b=Ch/tZFcYUnYDLGqVQ0eTmVqe4LfFPKbEXxZGInAlNIVQNBHjCL5lKVNVPipLhI2ew+1KZhb1DbFUFDP9CocTRDXTp11dl3Ffshsx56yZCcpFlXdNo2+al6cWOoVw5HmVKKXkkyg4nwYTDLyG77YPWGPsGK8E4qO9cZwhn32vV11XdyYVDhBNNuwjVZpMvB+UyhyesGRvsAXLArn3WVYlWoJL9VwMz7xFK8lp4cLO5YMYU8Lx8qO7Q3DMGIcL+sCxrSDYj6U70JN0O1UfC+jjxlNCukiMD1M1IVRPv/ei3WIp6F2A5nnejpy6FQ9MAzdm7p/pwd6ADeZuAHH3qPp4Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VNQS6gigsEJ8X4LW+CjIxtwTjidUeW3NmIitu2o0XpA=;
 b=a3GLRQD4MPZW3WwewstiUd8VkmC2HpFwjZ+jGUz1ZyXfRwxXEPR6bjPzAjF7KpihisU43C5IYkswt4RAfGIemaLZl3rBIg+1mC+y+RJUCB5JVeCCQKWmar3IrWVYsqR/Eh+EpspSY4IevfMmC95k5PjgH/l6xrh/j2oTTMRPV8s=
Received: from MW4PR03CA0160.namprd03.prod.outlook.com (2603:10b6:303:8d::15)
 by SA1PR12MB7366.namprd12.prod.outlook.com (2603:10b6:806:2b3::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 21:43:53 +0000
Received: from MWH0EPF000DD30A.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::78) by MW4PR03CA0160.outlook.office365.com
 (2603:10b6:303:8d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 13 Dec 2026 21:43:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30A.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 21:43:53 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 13 Dec
 2026 15:43:51 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v5 4/9] drm/amdgpu: add NVE common layer and firmware loading
Date: Sun, 13 Dec 2026 16:43:34 -0500
Message-ID: <20261213214338.67562-3-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-267242@kernel.org>
References: <20261213202243.2872267-1-ruijing.dong@amd.com> <20261213202243.2872267-5-ruijing.dong@amd.com> <sashiko-outbox-267242@kernel.org>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30A:EE_|SA1PR12MB7366:EE_
X-MS-Office365-Filtering-Correlation-Id: 01fc8680-9c14-45fa-e6bf-08df59622e95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|4143699003|11063799006|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261026121527099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zd1FZSO/tBg8ZesBI6d7xsDDMlHs3hQ9jhAJAXaGiOi0LmEP0Bzeql2p9D6WFDSVGbeKYd1QUAq208ab3Akpq3Bb+pkMCDYgEvCvuDIhwYXYonMSucZWRfil52CUaLw7IpniF+JcnateC4GWEnDfBDf8+/ZXJcGhEkkFESko+DKFKjyILGFsYh/Qf4jJK02GPRdT0FtOG38WvMZm41SDT1QmP1EHOcpOvyyq7y9GeVZpfhhvkQx4SFP8K9f0tkM0bV7pxGzGgfsLAFG+mWNsQ9qLlHp7X7lW9e7H9IOL1qYDpmPGMl6KuA4wdX/f9BfnfYyPXr29v++2Y96ujZtOxTtJ2ufkFMW/pphc6XxFaNL6ZwqDLzyzbpa3EfVj+hpdW8Tdi7Feb5ShuQC+zm+t4/E/SRFwY1NZNQtc/KfE9V+tGbXICbIn/k+H4gOVC8LGFCITVIKLfnsQKMAAfi6MDBrbDdhN3M0B3leI0gFaLAAffHriHHR0HORAlMGZkzgHAP6S2W+39v/MF4fWtMgN6Feyzb8TPKNJleOyzefMPxxVzmJk+mUF+vSuKWcaakT0zDGoLPoY9A5ByHwIy3CJg+253S1Wlfb+AHRrEWTnwElWIOr8YFRhKqhd/hHHMv7TH0/xVlGSef57GYxVRFty5W5fsc7m4NjdzDkml87njgavLp5WbX40lwbX4f+BDxd7LSQab+Mhkhv8dMuiU34Ftw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(4143699003)(11063799006)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vNBZjkduVAfsPWNDA1P9NKZP2q2gVbJtyAwZLNggrpHhNJ52ZEnTUgNz2apvm51tzr8y8Yn8jgnw7Qpc73X3n+5sJAl/QwlVezEW3xD+CNlFRnpr6PHDA9hNLFe3EhA5a6M5XQRkRlCzBkAfizFP+lOf2St6kqgoP+BUS5rQG2OgZyaTYfThH45CvycrXopie/X7X4yhADrUQPdNRKM7qGQ7Yv6DxJAizS0pPb/sFS3UwDvzJOVGNbO8vzSJwLjput9JgSvePGAAaKcrOYbhPVpmvloezIgeb3tMQw+9AV5IyogD+P81kENYf5utWFQrfAsVnlD5oQRwv7sfh2RXaxhjjcHOk+p8wOzBaFuixrlDQEX1GiL+8mIo0csRTqEb0YTwPnn2DvpR7QbC9J58sjfzMNbs+RgDAkNdgLbNTT1Nb13vnz3qmFp6/WchBoCF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 21:43:53.1804
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01fc8680-9c14-45fa-e6bf-08df59622e95
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000DD30A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7366

On Sun, 13 Dec 2026 20:46:41 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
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

> - [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from
>   AMDGPU_HW_IP_NUM

Answered on v4: correct, but it is allocated once per probe and only on
GPUs with an XCP manager, and it was already order 5 before this series.

> - [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
>   atomic RMWs

Answered on v3: correct and small. struct amdgpu_ctx goes from 384 to
608 bytes per user context, and amdgpu_ctx_fini() does 28 more atomic
adds, of zero for unused slots. That is the cost of seven new HW IP
types.

> - [Low] drm/amdgpu: raw host-endian reads of VRAM fwlog metadata in
>   amdgpu_nve_fwlog_fetch()

Answered on v4: same as the VCN log, which
amdgpu_debugfs_vcn_fwlog_read() reads with plain loads from the same
kind of BO. The other structures shared with the NVE firmware are
host-endian too.

> - [Low] drm/amdgpu: missing amdgpu_dpm.h include in amdgpu_nve.h

Correct, amdgpu_nve.h builds only after amdgpu.h, which includes
amdgpu_dpm.h first. amdgpu_vcn.h and amdgpu_jpeg.h build only that way
too, and amdgpu_dpm.h does not build alone, so one more include would
not make the header self-contained. The DRM header test covers drm_*.h
and display/ only. Leaving it as is.

Thanks,
Ruijing
