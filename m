Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798657866;
	b=T+8FyurNm2rJnYcxX1mSYrx24biBqq4u/qQfGo6hjSuPsEaNChFoipHLlmP1VxrPPgOJ
	 nOpcjfzfdJcyKg2ns4b3LhoWzPxrviCH+CfofX8o25WCMIVxTHt0Wv6JQH0juZm1ixFUp
	 zdrUUluJmL8K0Z8MZfT6TqOb+XucbCeB5MVt8rEQPq44uob7yFf9+tL4laHG4TFQpnkA6
	 c9qkF1CGZbwjlh79A2QJiZv1sqsjczZLsamw0f4NoFr17ko5nEftC+xovSm43ojhTmpFa
	 7RfFVabLFYc5GywtxnAUC3louEtjkHtUVUcPt0zVNocxhcnj46pUxzm7OKgfvAGo4Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OSx09yVx41KQp41zpAa9gIQb2qhAidbu4GSLcZx/RZ0=;
	b=X5DaCaB07aF7qL4+P+I5zlPXGEsuy3VlrtcgWCP+BMt8bZuqDR44CO2FH28+aeItU+ui
	 SOPt/u5L7KsJ7h6IclhGLdRhqNCkOEAPnDZL/uVhbIqnGQIxg0jbiQOiMeIgrQwuf7k62
	 7GKRpVXfxG9cfUF2DJDVRE/fNO6ia6z6VYQQglM7UmCmEQfc0xXYHvhSn5WJgVSk2Zjtc
	 TKoDAgEK6H1zU1T+n5UwbeGTfRMiUXSZe1MSB08MCR2RBhJnrsqNZnjMz6kVs4XrGKito
	 oMQzKSG17HrbaEY4GC9WVI/MtiBmYc5J+zjuvdelAv8GrZ1M9qJAVELOOyp0E2cWHWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bPmO+MpL;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lnWF1Cwv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF89606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 19:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bPmO+MpL;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lnWF1Cwv
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGIx7x4046040;
	Wed, 30 Dec 2026 13:10:43 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=OSx09yVx41KQp41zpAa9gIQb2qhAidbu4GSLcZx/R
	Z0=; b=bPmO+MpLGvThsZv3Ia0+roJzBNr9RtUn7KrHeGq8d+Lm+0JoLLj58kku2
	ykRdZHXb057VCkdLbaa1V8xIoLJnAAf41K6rfXlFchW0c0M6ywjmb8piey2ot6d1
	lNpFro77K3zdSoEydaN9Hat5hPIDf0yImLlGAoqB5UNCaBh07BLe7aDRtRw9odB/
	CNhVndmgRHY96jvqXjH1xJyQVKO9ht0voAIjP3jomJfxO5wCl9vnIyPglZ8AuYEM
	83PHo1qzkj1AcPpYK8H/ROAZ7ROltErM5OW0fytwUNtlLlomesoVfytMJYXIEoAX
	LINHQbqMWqoatPgYuVdf6SLUxBEHg==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011004.outbound.protection.outlook.com [52.101.52.4])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvy4xj8w0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 13:10:42 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MZUwcNR0I7RDWMqaXpFu4KWzbdmwSJR82X3GG2LnOCQRigDwdB7G68HFJaSTiazRCoTIf1pQvH3AcJwES/ygCY5sNJ2+Mh13gMGWTuiY18Ugyuc7tMiAof7iRiXlYOwWfsMtsoHO4XiBTo6X8RR6SaH4En06HjHQPF39vTBkxuaL1cnqII5NL3OiOuKm9ROsQtoaL+/HaWoeEh6ud8bquD79dPna2BxJQCm4au2oG2Y2JyLzplsrokm6AAP/v0d1UEIqVOgLxr2l7BU2QBayXu3S0TOp/lwkpDankxEbUUvRQMrtgT5U2dnFSplagBOqQZCQQUVR9gGS2kV1Y+lXlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OSx09yVx41KQp41zpAa9gIQb2qhAidbu4GSLcZx/RZ0=;
 b=WHwFnUjj5N5p6UFKj3QshrBmrvvGKUk2yybdtINcrWJmAx6ZL3+dVo1uCDKZ0QH2xR4pgCC9XrxsQaIBAk2ckOgcHEBCW+TvN/viOMA/zmbm6jsELIfydyuSSQK0f2mgfWVVizG4N+ZHvKWbdEMBZgRxnkt4jxSc3AybpeR+xzS1L8KWh2kyiI11CuJKj5qSl6gdILMp2t5JUOdgMXFwi/9v31zp+exjc9C+CUT5vQKCFmcWEZCYFc2+/aZey0VMKNPEpbihVnRgdAqNp0meqqZBRBZk8Wt4SimbhiOJKKIRJI5PKqYzECYcVDF/GYaSbbqu+9Us830smaXZGKBCYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OSx09yVx41KQp41zpAa9gIQb2qhAidbu4GSLcZx/RZ0=;
 b=lnWF1CwvZSUGhP/+k0iNmPu3DXhgg0qVtz8M3R/yl1YE9LtKwFhPuciUL37tWI+Lq6aNorXuI4f/+RFvvIYonbLtDB3J/rtCRskzK6FsHQi9s4qjxgRD1BgJTmpuhPMBm3bRhLtHW+uP0+f61qbg6b9x3C/nplWyVPNYDy5he6E=
Received: from SJ0PR05CA0176.namprd05.prod.outlook.com (2603:10b6:a03:339::31)
 by IA1PR10MB5900.namprd10.prod.outlook.com (2603:10b6:208:3d4::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 19:10:38 +0000
Received: from BY1PEPF0002695B.namprd05.prod.outlook.com
 (2603:10b6:a03:339:cafe::37) by SJ0PR05CA0176.outlook.office365.com
 (2603:10b6:a03:339::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Wed, 30
 Dec 2026 19:10:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BY1PEPF0002695B.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 19:10:35 +0000
Received: from DFLE200.ent.ti.com (10.64.6.58) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:09:58 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:09:57 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 13:09:57 -0600
Received: from [10.24.50.21] (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BUJ9pZT2140326;
	Wed, 30 Dec 2026 13:09:52 -0600
Message-ID: <c84482b0-0478-4be9-803f-e6bdc91176a4@ti.com>
Date: Thu, 31 Dec 2026 00:39:51 +0530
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
Subject: Re: [PATCH v12 10/19] spi: cadence-quadspi: skip DDR PHY tuning for
 2-byte-address ops (i2383)
To: <sashiko-reviews@lists.linux.dev>, <broonie@kernel.org>, <robh@kernel.org>,
        <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <grmoore@opensource.altera.com>,
        <marex@denx.de>, <computersforpeace@gmail.com>
CC: <devicetree@vger.kernel.org>, <linux-mtd@lists.infradead.org>,
        <praneeth@ti.com>, <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-11-s-k6@ti.com> <sashiko-outbox-284957@kernel.org>
Content-Language: en-US
From: Santhosh Kumar K <s-k6@ti.com>
In-Reply-To: <sashiko-outbox-284957@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695B:EE_|IA1PR10MB5900:EE_
X-MS-Office365-Filtering-Correlation-Id: f438145d-a4bc-455e-6271-08df66a89580
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|4143699003|56012099006|6133799003|921020|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5i116GmZ9AW1GjrD1n4e9GWw37ZS1rSodVtf+Xa/YiCC54+G7YR4LzMWYMe+JpVujlZozIiH7hTpEWSVYsNyTCQufTh008j4x5/3HFo0W4P9xxhwfvv8FerkK8TJiln+YxOrFS8dJatgD+qk7JReQmgI2guc4tybyz9VE22gllEQ7FEXSnCLZ0BCa4F01TS+OxOU+NCgahkjKXpP/oTThaQCxFp6SzOd01Z/jyHv9LJIq3/T4PD+8Oqg2lV1s3H3G86Uzvf1PJTMS8tW+o3m39BN92u7IZWbEGDcNpS0ffTSH4n/GiTB6T0zgtJQMdVgAYfJJ2E9v6jkXQDiuPnHRbbi9sHpiUso814dPRKWUZ/LUEc+1w9nZ7OAKqb9p8e4hEBUCwhkCrHUHcNpO67BE23tZ5ruKdvVWk8DgAkwCgGrJlZyRng30uLbb8xBbkG91Q+0To4FtktHPpEdk1OboZn6p5moxrLYNyH7wXe5E+2zKltPIT5ibknsbTgcU39b/6TgdlHyvUZmpYVGf21x3ERcaLKFWnZqKC4ll7MBe0rmrtgPRKQFKP011bHz0Ewo//gaoeKtRIgQATx9Do04doJZwB36yrD5vT+xSNYNsX/51e6NH3j7IwyyB96maAdSEUKGHoJSTPxpRg6CJBsaCfMBAS0yRZ0+Bg9vknUJEldhqDKYYi8fERWx4xeXdbIPbKCKSeC2azHqy7pJc1V+Z5QgJk3ZCc5LRjiHz9r3kZL4oe4fKnQ7inyoeMdH5gv2
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(4143699003)(56012099006)(6133799003)(921020)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0TperQ+n2AFU5o/34l2jcooFYFHn0F+SHqGIHpZy7KtAzdXUZf5kzEkgoMJuIJFbVdauX8nxjAE/8wytLw1WZ0QehhmqI9dFatuG2f4+BT77uKpMh6kvepye1bqVQE3SVAesd8LLOQJfpezVShN2ODJmWytNcX/bs3YAfQUj/Sbuy7yUbRryoCFZNEiNAwSHP5mxMNdfgws1D6+vryVCYOUMM7QS8cLflcXDtsx/ULf6SlcjbJAnXnMih+RyVaWLd0jYOGCBu5O3TD7zusaemsms3+MFR0+e3pF2l1exiOgW9E/cYLTqQtGc7MxY+rphzY8iVQIcFEVF5bdBxwx/NzB6b4F2R++Om4i2ZBvwLf6JyRe1l8+V+29T9W7GNlYSIlit//ZWc5hsqBUfTc+QtRDllyRhwFwSb9/kSmWqH97VpFb1ebsI9qmU4vWpL8gb
X-Exchange-RoutingPolicyChecked:
	F7FJBPJAybEJg5hqIxBnGab93QK4FXOV+3Kv8Glqv7K0YzQsq9f/lq1WsYh/V+2Fh5WkI3GJ/aovM1umEIGM+B1tV9RRJ+IkZjkKG+75LJ61OE/OghOqlV0l1m/cTO4ypXaphYOWURekzYyg0VpShJecSiCeM5jIGLnqxI1X0x4DjUvY7+Hw86ugqqP064OhfZozBTdJL+J8pD+r3G60VD0VRQ4CfE7lorgTBs4wIAJJ1VWBoRsXoRyio6JtKqja/D6pOuLROpc8GHOGqxMUIiMZ4ojgil8GV9nm7ztihHa8qagvzh7vX2yNEk1c9B3h3uFiZfs1NmS6IoBdpg9xwQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:10:35.7318
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f438145d-a4bc-455e-6271-08df66a89580
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5900
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NCBTYWx0ZWRfX2f6mhzgeC1MF
 tqXnUX8wD1QIqD4+sh3z6jWv5NF8kjL3ZyDeuZWZgGdSXuAbRGdLEhTezc0utyN0Q+zGER90HEy
 xMTnGBGNl0iwQVoJBkPOk8ZDb6GoITUQqOkjAwI6H0wfY/6tZwC/oeXXPD5GcbyXj23CFX9cOE/
 LagYJ3iIVuHJa9y7QhtqQY+IW1B0aVQTkNdnnYUKqs+BVN8stT9ZQRxNnqslU5VtoCyIb+XaFzf
 GSxmSqB5B2wQTivfjhPWrogaRahe7EQ1x8X5S2bWp5UOYB57uev1dLaIRTel5gq8wcM6eql5ItU
 VP91K+KTzC71NwgGZPvoeTknNOui+5VKjiBTJLbPiybPgP/rugO6NnoN4NzYyPRQ3dG0qbYErtI
 t9rIY3jYGx8bj2omx8kwn8RmoIUQmh+gNUAGRTodGeF+hhyooUckXgeoUtZmmZliUApAXLz1rW8
 H3hxVAz1t3qg0fP5H4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NCBTYWx0ZWRfX1SrYX53c+3vN
 M1bmUfyU3ZUkl3tvC3Z/CrdUSHFUTW4z1XD9UA3kiqOpPNj9NQNcDdsV6vZIJxBWvJY/YKRSJ2R
 tJ4Mwcs5SQHHNyA3JlOqj7NSLXUvBh4=
X-Proofpoint-ORIG-GUID: 9dMrsIhZtj0sMNKSw8FHcRqxl2upcTBR
X-Authority-Analysis: v=2.4 cv=Y81tIReN c=1 sm=1 tr=0 ts=6b355733 cx=c_pps
 a=nW48Ug7pZPQFPw+wtOhQwg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=5LRRjUtP7NeG3EshN54A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 9dMrsIhZtj0sMNKSw8FHcRqxl2upcTBR
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 impostorscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300074



On 23/12/26 02:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] spi: cadence-quadspi: cqspi_am654_ospi_execute_tuning() leaves
>    stale PHY state
> --
> 
> commit 9cbcddd4c35d83dfe85800e6680d6eca8c11c395
> Author: Santhosh Kumar K <s-k6@ti.com>
> 
> spi: cadence-quadspi: skip DDR PHY tuning for 2-byte-address ops (i2383)
> 
> This commit adds the CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR quirk for
> AM654 OSPI and skips DDR PHY tuning in cqspi_am654_ospi_execute_tuning()
> when a DTR read operation uses a 2-byte address, clearing
> read_op->max_freq and returning 0.
> 
>> diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
>> index cc66a000ad823..ddb314eebb109 100644
>> --- a/drivers/spi/spi-cadence-quadspi.c
>> +++ b/drivers/spi/spi-cadence-quadspi.c
> 
> [ ... ]
> 
>> @@ -3171,6 +3174,18 @@ static int cqspi_am654_ospi_execute_tuning(struct spi_mem *mem,
>>   		return -EOPNOTSUPP;
>>   	}
>>   
>> +	/*
>> +	 * Erratum i2383: in PHY DDR mode, a 2-byte column address locks up
>> +	 * the address phase. Skip DDR PHY tuning for such operations.
>> +	 */
>> +	if ((cqspi->ddata->quirks & CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR) &&
>> +	    read_op->addr.nbytes == 2 && op_is_dtr) {
>> +		dev_dbg(dev,
>> +			"i2383: skipping DDR PHY tuning (2-byte address)\n");
>> +		read_op->max_freq = 0;
>> +		return 0;
>> +	}
>> +
>>   	if (write_op) {
>>   		/*
>>   		 * For NAND: write the calibration pattern to the page cache.
> 
> [Severity: Low]
> Can this early return leave f_pdata->use_tuned_phy and f_pdata->dll_locked
> set from a previous tuning run?
> 
> spi_mem_execute_tuning() clears mem->tuned on every call, while
> cqspi->f_pdata[cs] persists across slave unbind and rebind.  Because
> f_pdata->use_tuned_phy is only cleared in cqspi_phy_tuning_ddr() and
> cqspi_phy_tuning_sdr(), early exits leave it stale while mem->tuned is false.
> 
> Once commit "spi: cadence-quadspi: reprogram PHY DLL on runtime resume"
> checks f_pdata[cs].use_tuned_phy in cqspi_runtime_resume(), that stale
> flag triggers unnecessary PHY DLL master setup and resync polling on every
> runtime resume.
> 
> Clearing f_pdata->use_tuned_phy and f_pdata->dll_locked on entry to
> cqspi_am654_ospi_execute_tuning() would keep controller state synchronized
> with mem->tuned across all early exits.

Right. v13 will clear use_tuned_phy on entry, so every early return
leaves the CS untuned. dll_locked moves to the controller, since the
DLL is shared.

Regards,
Santhosh.

> 

