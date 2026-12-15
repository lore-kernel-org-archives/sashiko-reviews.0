Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369358;
	b=rnqSKj2jlLyZQB17VlE0tE6yTTWPj8Vk5dixUprbXJ6ef7mv6Z0IZlxOmQ6bs1GrjxcC
	 qtx/z1gvB3EHC6ZXnMSqAMLofxBx5TFd8d6KGSqxghqiCN9OZO0WLAdFCAQEKtWUJey90
	 owuMIMSd/36rC9GNxWnEKH49ZUOks98gleTPZ0QojjkRhfrpazhQS0ZhaP/BNikU6y8Sf
	 q18NmwpEmMRcbgTEAUUP1IriZZGYJpNtR7vUhBzwJ+f1/rzMxXS9HvYWQxyLKkvgP/5+x
	 4Ock+1JD1krjeYkphEwHfeUT3iuXuGr9v2aHw5VE9RCexuXyZuhO/I7ufPcTd66tmxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369358;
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
	bh=CF50SMlhxF+9npg6AAIUDWDk14RezRzyzhcS8ggwEFE=;
	b=SUMZH3kjjYHHYtccddzfL19eHAslP4NbLQcVZAfqVEwlKJdlLLBORvcyLQsC/SbR3t4W
	 UiZHMqjcysc1+UL5rTlcCv5joZVI5yPsS/2KRO575g5odou1Z0pbwI5TBkmY6a7TcAtO9
	 wpYf8gzHbg87sN4rmBsMC/VxtI8+eqmBDGC6kI/assllp+/WW/0zM9m7y624fWsPpCDYs
	 FBkLV76i9NggdZ6S0Qff9+BhE6iBxPv+eTXvJuNIjYgV5UbEhWsUf2mLuGAGcNcdKpyWA
	 ab5UcQjVqL1lEuC7BeQaEqq8z7Jcgdcimu4so9p1nxYn3IHXhKR/3HKxxxN/ILiHe/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZzksJA3n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012052.outbound.protection.outlook.com [52.101.43.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AAF606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 21:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZzksJA3n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hWRbOzkc/CD8QApM57rQf+50wM9UPPvJWLsQkIuLJB1Bxu8Jq03GxV7/2yF+9+RLSa8Mjb6YLu1k7lWpWVTb1o/IND5+ts9dVjK6HTEdi8lOuC3/o8bRYkAUjD4X4G/ExDNEU4RL9MZ3sEGMfn4iGD2QvlLz3+4H0jqN7w2ehtRNYPM2IVNoa0LvHvofzGxgjxNhWhVhlHkUY6aCKxCn+97K3DlwQuysS4Wl1uVinXWhgQPpyjwXW+E3QP3h0+KMvq1MD0mMME6I7gDrVPjO8ayeIZBXTqZtrV7aPwLoL1AfPif5b5HJn+nzsF/q9ibMeUXaMQ+0izjM4OOoAM0tNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CF50SMlhxF+9npg6AAIUDWDk14RezRzyzhcS8ggwEFE=;
 b=NrN/bvHs3gKvD8U+XtQYzs5hOmZ1v3vsgJ7y/qAuGMLJENgCh+8tTVLGS7GqDgy/mL0c4VR2iBLlc+2PBz7fXB2QKcqlTkGkwQX7iKDtkAkSIhEGNFMGLPr1IEp5xMFKMkjaS9h9M13zgLt6EyfRUt/qJvMbCwlUiGhc74qZnmATrmf3YVropkXEtiq2ACvmB4oFpHsw+n2PcaGrNTJlLcGP9pzatrals3n5um8BfwxRphyHNk5zAHvtbGxfsfci+nxSAenXsWQLqiJvv6blb0/m/t/4Tctbe0PnBC/CRU5m13Dgnzrfzm7YPoNddO5DzX4g25Uz0rfqz4J9gVoYPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CF50SMlhxF+9npg6AAIUDWDk14RezRzyzhcS8ggwEFE=;
 b=ZzksJA3neCGXeJ07UYIwMCkBHldVGEKNW2mW61+HD3VJNN8Kn05HE2V3nMEMVykrPvnIkhmEYPOmvxZtuUa/LTT+G2mO1zogx+jY7v1IK759w3AAdTT3BrA6C6nhg8x6j6t8crtR9nikmNidk073vt8+GPYl6iZ4tycyqm8sntk=
Received: from CH2PR19CA0003.namprd19.prod.outlook.com (2603:10b6:610:4d::13)
 by SJ2PR12MB8133.namprd12.prod.outlook.com (2603:10b6:a03:4af::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 21:15:50 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:610:4d:cafe::76) by CH2PR19CA0003.outlook.office365.com
 (2603:10b6:610:4d::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 21:15:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:15:47 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:15:35 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v8 7/9] drm/amdgpu: wire NVE into IP discovery
Date: Tue, 15 Dec 2026 16:14:55 -0500
Message-ID: <20261215211456.2959135-5-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-271307@kernel.org>
References: <20261215184936.2742365-1-ruijing.dong@amd.com> <20261215184936.2742365-8-ruijing.dong@amd.com> <sashiko-outbox-271307@kernel.org>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|SJ2PR12MB8133:EE_
X-MS-Office365-Filtering-Correlation-Id: 85589952-7c8c-4786-9404-08df5af0965d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|36860700016|1800799024|82310400026|4143699003|11063799006|261026140227099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|22082099003|18002099003|56012099006|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PoBsr1i5EkP0i2qmuw8UiaBGR/fuN5R+PYe0z6CmfJ/CKuvaNWrVghtxBHfhOlUqJsi5pT419hwS8NkIEyb4vbekYum2rhACUoYAvqkF7lMC+u3vSlgsa5SMSK/cpVWZrbULpbFLXI8pwH2/DMZ+huoezavUBA+FeZ6BhNcte1BA36hAl67Xvd77JDNa1X0dTPVihl7Km7sHxu1YDY6VsM1vWqNqt4D3RiAUQAzaU9v+2XiHtCDxKTy1EofwWKi35gdtSuZ4NHJ2l2V5sTcVrRTUOxhp4QgXugYHcCMkbjXtuL1lbf523zbu2h/CpfugI8rn+caKjLn/xtx024AzZSLaM44lXWsaGEDeLUugHof8/vd4jCOiZ/Vt9k6blUmy0xSkZoPQ1LZG5QX0x+q/rKo3/9sAd7+vilmKXssWHwnKCsNtCg6e+0/kOgaTgrIjDRT/7WAiXObsVNO3vFz8OIV8mLXE1XL3NX3/7EKz/Zk/c4YM9dMJbHOgpw7TLdnPAapFfG6fUaPGOl9A7IVFBsdoPsYdSjmoo4BBv7S1TjGRa330lEQYLVtG3x3iLiK2q/P0DfQpUiw70jsMFeNlfkrvt/APPf1yK5h/JUT5WXdbEC708kio8hWONatx0JK8SJEG2wSFoWdyq2GO1APAEThlbBj6i/YidhnArt//jYA1Ik9fOCyOLrDNH+iHFbCmvzhf8du8JctEXIw7C8wqrw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(36860700016)(1800799024)(82310400026)(4143699003)(11063799006)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fb9wzIc4sYCE6tOPlAb293n3N//ioKmB6gw0BDZq52z0j06DcLtUR1+Oz60YybnwS6dYJAe0/ONr69KMB/zXRNZ57EvgbzLE4emTmAmBgXUdlUcg7fShuKicoBlJfklQkeN5Tyz+Lii5qS8SvvCVR8PNanwjWpn0CKzZk/y/2JUr7+uevyQvMS9YNUa/CJbw0af58nxdClI77WlC1v3dRP4dUtxp2HcCV8Iafk80BNn+IDX4FEaU6YcigXOF2Sa+bjpYe6OxPbpZ061POw8nuy4byPBrEGTE7G7f2BDzvmt6auW4kuKCpVeazwqPOZkJU3uyWb27IGLYRrvCvq9ik0rmwvlI50g5CywhtwI2S//4QjpaBp8bIBS561D3mwXUnxMwdM1fWzV+08dfZp5J9R5E3nfF79HSsoCF8zkpsdOIRXYkrEa64KKPsac7N+FK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:15:47.0456
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 85589952-7c8c-4786-9404-08df5af0965d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8133

On Tue, 15 Dec 2026 19:04:48 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/amdgpu: NVE reset paths race with debugfs IB tests and
>   sched wqueue

Answered on v4, as on patch 6: amdgpu_job_timedout() does not take
reset_domain->sem for any per-queue reset; amdgpu_vcn_ring_reset() is
the VCN equivalent, and amdgpu_debugfs_test_ib_show() stops and restarts
the schedulers of every ring the same way. The instance reset sets
cur_state to AMD_PG_STATE_GATE under doorbell_lock before the power-off,
and the doorbell checks it under that lock, so a late direct IB does not
ring a powered-off NVE. A queue reset keeps NVE powered, so cur_state
stays ungated there.

Thanks,
Ruijing
