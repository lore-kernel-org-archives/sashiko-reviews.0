Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242969;
	b=LD6U2q5lSbbSc8UVTqm3iXa0t6umog0Ngb4zFlMHskLv6bq0w6KbvLjUPLu1uQz/tuNe
	 oNY+7n2SrzsrjT8Ll0PPVmrzOlYmR5nTM1HEhTeDzUIbrZdSKfLSgEGuHqiLFLUG9tcAw
	 pYpe2O8POhQE969aleDIUei0zCWAmCAAYER+4x/DK94c6t5se6T8HZmPENcjnnmVRICzd
	 dy/Lq7ikwTKrWXYtFCOMbmUJ5D34k5qiXryrc5ixpGr+5Rmo6pzQ6mALO0T544TghnhiQ
	 anhB5p7J9JJPVorxqHU+fqpNUXvIdMQdCy3sXCNA2Z9EdMctwl3llx31N4Hgiu5Z6uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242969;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=mjJQBHe+jua8E/YXUjMgcPY3YwrfI9pX2wp4o47WCgg=;
	b=O+GVWxseVoZtudZIJkQP/tmmQvJSELmesx7Nm+sV0qiLPeWkAznEqTQge5fuSUYmud9K
	 YL1viTglDE83yv+mZ7StpbBr1v+87yv/oTs7r8ORlV4WG5ohLPwOrsZfPnYu0dLdvjDx/
	 kJ9k3F6LxiXO/2BdIAADFsp8QfiVRY69mFlcBoPaOl8m4HmOdaVGf+WeK9MIrZf0Dt+Tx
	 +3CenahQsRBWgu5G7PQ8V3QtSwB9OlbfNl3ajlT+uWGVv7vvwAJhIO4jlgRx0yADU9QrM
	 vemufsQXI5+uYqJKXRyiKApylve1zTSrKE90P3tO4B1vJn+xJ0EKSNAag6oW71ZJYFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BpmSdHIv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.54
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013054.outbound.protection.outlook.com [52.101.72.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF03606A322
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 20:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF03606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BpmSdHIv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y7ztvHatp5hrpxoBqwgqvs+lkX8ZDNmd1vqwsBdg6G0nXYghRYMCysRmPfvUttYbxbKX5dBjx0n6tYP+D6pMgATPOk8nsXrvBbxp01VAKwjTpFkiS/iUZc0uqCm3N2ro31pD/CE/7L9o8DMeVQW8Z4lMQMVAZuR8QgeotqQcgq4RzN+FXHNfF8+idv3kZQYxtqSR9q6SEitr/sjR/O+ktlNaZwJg8pIXBcXmrd7XQoNtDoRnin5yN6FtxCQJzWMmXH7GMR2ehBMOXr3PKtsQZ5FokK00pH2WJK4la42TNryCDotrYMw9rzSjLb/2evwp+pbyHvwFDMwbVVlgiRj/Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mjJQBHe+jua8E/YXUjMgcPY3YwrfI9pX2wp4o47WCgg=;
 b=EfgsbC2ckF/4Gujy2lbHRHZ6XtGqj9g0ljiJCD7lA2F3gvR6ttQCQAKaFxVv+qzxGXGQsMZQsseV3hxgbtbUf/I/VBod+/aX/N81PVc4CBN8qPAGbD89RZYURfHYL6IQULXWzJWM3CtvgGUvT/hmS+pDqzkWpvwWqvjLtYPi9PMkyrjJczyOIBgVUTGYQUDgUpqrJ+g+O4wECH7/qXZiWQtY1daL3zpppqkdbDfteX5ZsdeRR+9dftEgrSPn0/Gg6qdGWgj4xpCCnpOwCCieMQwOnfqe8uqSy9lIJq+p/9u2bgT4JkrrZjuSOURMb4KBiUdGyUtIIY5S+sMJMerxkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mjJQBHe+jua8E/YXUjMgcPY3YwrfI9pX2wp4o47WCgg=;
 b=BpmSdHIvKjwfAANWEJIv02clYt6sMgwX3pHqz9YiJbOiSdMBikaobGecDLQeWTJPXGKeOWu/6IB/TzkGZkVhU+LocmQXTXtq5wq5+AeR9KH87C0H//6Ly8LM/HE5etA29WYC6WkMgNKQTKz5SVvCX5jrRqYjgcL144otaL1EU1LbhVQutOHAMh/2zEVLSZTqV+eKAypJMEp+xxT9UBClHvVDWowxbb0GabxGtWMXhYAusu2NkSFaaFX+Nh6MI/+bclZfFWIDeNxFhnMsQ0xbQJcZQJDxGYSNzX4krsAC2OY4YeRBE7mhScZYUuJWPde76Pww9vG9JHqOvEr0g9NBpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMDPR04MB11651.eurprd04.prod.outlook.com (2603:10a6:20b:71c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:22:43 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:22:42 +0000
Date: Wed, 2 Dec 2026 15:22:37 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Sam Agazaryan <samagazaryan@google.com>, linux-i3c@lists.infradead.org,
	Frank.Li@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Subject: Re: [PATCH RFC 2/2] i3c: master: Preserve IBI workqueue across DAA
Message-ID: <axB-DeNEdWUY7opy@lizhi-Precision-Tower-5810>
References: <20261202022502.3661797-1-samagazaryan@google.com>
 <20261202022502.3661797-3-samagazaryan@google.com>
 <sashiko-outbox-244720@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-244720@kernel.org>
X-ClientProxiedBy: CPBP307CA0015.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::9)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMDPR04MB11651:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ffb7610-2491-4f2a-0188-08df50b204c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|19092799006|23010399003|261009223027099003|56012099006|10067099003|11063799006|261028144727099003|261022105027099003|261026140227099003|261026121527099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	keR3i6z8N3iPZkbKrkRnEdCHDog098R5WdfOSHX7lE1qBrr+1fjgxHugdII6Cu+jdX/l7+3B+c3edQpCF3z6aZWUokwKPLZra50qCV0qqjxqnOyP2hJQ4vUj3HGgdqxxD1QTSAlvfXPVS7DWxt17VvOG7RlhlzD50lZoZKdX9IppQI6zPx6cuzbMADlqj+4DDwavx37nSCMM4ppLsYAytMIniUGP5ERL2VrNsYXVN7Z/fDaFNuvpFkEtTyvlU+o2Lv8bLXkze8IW8x2IsJSaJalMuSgZtrDouvPSzVDTA5FnJvM9sblKqhk+ddQqpnOM3wCJPbIP12Am8DSb+g8wQow5XA7wGYy0xIxXkKkSpvR+CTarcvjNUNQbgBvqlK+I7Drbb/CmYriFuDQydbljnNCin2AlqCvNRqfEL1Ivn01Q/nTa26PNUoCOKMq+o2ZIl3pxvA/3zA1grVtSjD6EWnCjQde1zkt14G1hpCImQ6Ew4GPBkt6CqWkB95J4jPYeJ7gCQpd3FnCshT9pI232yNiKbQUp59nA2KAufUlRa2frRfQ0YTxFySPJn22OyaM9dx6Rz9SUUr5tllV3ZhTz7RPBBdUOY5VrvM+nvKYU9yL3JacKTE0HdB1nY77+lBzxsnbdDU2/wLme0NrmP1thMUQzbM1jIZBhTLLw4OdBqdQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(19092799006)(23010399003)(261009223027099003)(56012099006)(10067099003)(11063799006)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OM7u+BSYSNuZ9Tpwr3fQKCB51x7r4A4OETcxu7zunhxLx7AL4aR91rPp4PNl?=
 =?us-ascii?Q?EbOJGu+dEdhfUSpw1JmDZKD+fcXPc932y5U71ZhVaYrVhVkpxfY8qlgj+5ZA?=
 =?us-ascii?Q?xFevV9fE/8MDu5a7EQou1Agj/JDtTiQb/iGP9zVT6Mwoi/IKBx0gUIuzFPAw?=
 =?us-ascii?Q?0KMplrnHyoB9/Tqd/iJvX42MrH32CkUtuMH6auQbRjbvI1HVUCeb+ur+4zC3?=
 =?us-ascii?Q?pyvNBdpDmZqYF2DkI/92CdxxnEDQmtCDjXfdGSJQkdSDUwTsCJKdVHoCl4aO?=
 =?us-ascii?Q?ZvmstfdTiop8PIdQp0/74l2ze/I0B92aWOKmQBmIiA0t9vB7SExXrNuwU1bi?=
 =?us-ascii?Q?60hBkGkpZopFjsfVnjKrz9h5oRT3cUzoJ0hxuxG6yoA6XRIcxuRjdKf7oSJC?=
 =?us-ascii?Q?/EPk3bt97n5RS8g3jjyCCKl/ikoM5psWk49FQqy7Om++2NC13FKHp24u88Cy?=
 =?us-ascii?Q?pLaQg40vHthM4RAKen7v0HV3qjvNMvjvsEihcLbM9jSFwFJJmyRZ/z28rpos?=
 =?us-ascii?Q?/YqaNSGA16pBlSWAwNKIKaYhkQDTtfUo5vlPoSPQQIMnvpfiyORV4HvNl+1C?=
 =?us-ascii?Q?0m9jKm2Zmxbg5wGXwUJ95dpzIIbeSjgdXGmoo85W92qoRkReho5jg3W+NNBC?=
 =?us-ascii?Q?nVQMr1/XamVLotmv+fv5hTRBZD2OsCMlioonbS72bcMEu+FZz1wpTZVdSqk8?=
 =?us-ascii?Q?BO8zvXqY0AwhFTTXV0d71cGuzRTF430BhkLug3Af20o3Q5vANs7H+Aa9/V40?=
 =?us-ascii?Q?EFCKAWi5Bh60ELN1Z9ZrJp4WHlTzItCg3VPaLnfd1RQ48La2gNkh1xB7RjZB?=
 =?us-ascii?Q?Zx2w9sE7zonHNcICp6xC+aWOukmGMqPK2FTN/+/fk3ALos0CqUd3qTp89TmM?=
 =?us-ascii?Q?1UxKf+7NryghyBrsBpkr0FLuXv7KGWclLkC0cBdhx64UlkJy4yTp8HzS+wfc?=
 =?us-ascii?Q?dGQTgis9BtxfOV2fh+m3LzqX8zsL2OAWHi8yB+Vu3G5CcfSOTO9DKwG5PB9X?=
 =?us-ascii?Q?yxu3XjcnsgF+JrlSAccEntC6RLQr3Tx+eYXXsaiydNht8mbDGmfwFIoOBQ0T?=
 =?us-ascii?Q?JpV06lakI8wr7EtLxmoNU78AbbUNTOtIMMcUiW7pZUHCrDkGzbjnicuNBHhF?=
 =?us-ascii?Q?qLLquLdOxKZiAX6cnRbjh+6n/wvRFu5LuSTzwOWvBvlkvnZ4ADGt7/oMulG+?=
 =?us-ascii?Q?097DKfx5MGd+cLi0Nvx3hTRTDMYKyA0/kgpNw/VTvDK7Xyq0Y5niug9FIfmk?=
 =?us-ascii?Q?R1M9EDClFKyKaSYf6cyvn63ucxAZlmuphWYrViBTwZ1tMi4q9hNlusAy6i2m?=
 =?us-ascii?Q?+YUPrNIUySYBhFQr8hlpmy8xaruzQSJdKpBRcZYvGRHod8Z1c7JGx8SFWJZH?=
 =?us-ascii?Q?MMOQnAZyLH4Up6F+uPVzE43BeMTJAarcNDgS2ggBR7xOb48/X9SAsGULLUqD?=
 =?us-ascii?Q?XOuJWTPLbrKU1noiuWzM1GKXqc0AyesrZzulHp6vIbHQJKg/K0ZyZy9CKtjn?=
 =?us-ascii?Q?qtZnO09yd2/Bn7m5Mw9iGYDSpAUiOy0AJuubey3WO/wLsDB7oCcgn24lJmiu?=
 =?us-ascii?Q?JHy+/QwKNIKK+SfwrdB7Y3SBVrmX3TFMOZCz/QEAkkPC6/9VgY5PgLnQy8lW?=
 =?us-ascii?Q?JC8orIyFFWzGbkXV6GxKzqzBDg0cgcQytCs+PM4Pajbq1gNH4eur+Q+tdUgm?=
 =?us-ascii?Q?kAjmxW8NxJC537ITHvvexq47/iqBdPFbly+GgyshikG4MBq6GiM5torenO1w?=
 =?us-ascii?Q?JY+r5dF8IzT/+D80tPfLDjobrvYrCAb5xL9pHdyvaCfXK/08kMLA?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ffb7610-2491-4f2a-0188-08df50b204c5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:22:42.4992
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hCSzvMSokbAZeCqGE6y1hGcby+/O6KV5TXXkBvXsL7Iy9+1g83630loPA/sAlg3DWaQ7DrOkcECJKKseV22LYedD282oeJSnsFTSFEK8Z0lJ/jhJagYAYwfZp0GIyMfB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB11651

On Wed, Dec 02, 2026 at 02:48:19AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] i3c: master: use-after-free in i3c_generic_ibi_free_pool() on
>   checked-out slot
> - [Medium] i3c: master: UAF on async IBI wq teardown in
>   __i3c_master_add_i3c_dev_locked()
> --

Please these two issue

Frank
