Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797148877;
	b=V1FGzlxHHppvSiF/GuHUZAuYavBXILLdhAK/rK+5AUvnEr9zm1WGkh005LsQ6OTeFmPJ
	 ybXIegw3dOxGGJJe+Znf9lbKvDClmnE3H8YCoOBbSfVwTIfbmzc7jnfzteEMBh0IvLehG
	 9MD1QP0xIg+34yTzWUL5yQkqztENM6z3TH5dnFgx8jG+khF2kSx4J2znzM8wwI0sOIN0P
	 BRPbxcZFjWBuAO22Hn74QPAXCJMAxwZ2XOlD9StY6TwIG8PQrz2eTisWTUgodZ2OxyyYs
	 +hWN/0ReVGmNvcbfzFJ/5RxmlnTKNWhl7nu5XJYam0Kuzw1EZc97X7BpIYmMigKjO4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148877;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5OdrxzOKu0kQF8LvS4Q6uBfxBriME7bBvqMt6g3cdRY=;
	b=3rohPj9VLLjXdDA1YJlmOV9A4nI3tiz6YHKQEg50BlbuQ5BkihXORqGhyVjMZYf7CAFg
	 4EJqsMZGBEv+lcjeryyw9jfJA+hdZdLtRjyvrIg8FnMxv9vWBgj2jyc8Mpmc5tSEGarHT
	 TbzDb8YCz0O3jEuv7o0J2/LNkdBlKBvS0v/Lipw4gNjZazacSQnZaPdKhdwI3BgYJsFF+
	 CbhAPychFyMH1bCPFsKO1XtMVT22a3Woosq3J9Lct12qyUBEcJj2AZM0TAHQQzy/z/Jrr
	 lSp/uDc7HZFANVsxas/8V2swQOxu9YJ5+afyeMtxWba4/de/lj/BJYOJwbpTZJt8Vjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=WL7W9NC6;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=aY+zZbhU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35731606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 08:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35731606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=WL7W9NC6;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=aY+zZbhU
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797148877; x=1828684877;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=vXo5Xpw8lgDZ9sBn5JaX7q+b0ilYRtWBa3yQm7FPdLQ=;
  b=WL7W9NC659YhLV6nSCt0VNja8XL/hZ9T6IFFUXH0QoDfsK90I+V6lB7+
   ciEHkudlsrNv4DV6LCcBYjBuku/+VHuWqftsiwSBra+6qxm+oJJaBh0tw
   H5whEDSEHlQuqi9avJQhfSvdfnCcKUzVZzTY9hc9H3/jzmdP009bHDCsx
   nuN6tpWXzCt/h4LpxjdFVGn3dJePqBz6UggeQZ5IXNtYNEO/3ZhX9kn20
   QIVIUx9oKuloIYiujPkFqjfGGtdj70nY0R2Pfe8oBGlOK8XdxSZO3pgee
   oYddOq1GYZ/zzBnvp8NsJ5SeZhJ7OW4TGyxGSU0RD4D4C04LpVhP7E8bm
   g==;
X-CSE-ConnectionGUID: kWRUrmGfQkiFv/PDd7xLoA==
X-CSE-MsgGUID: PRb7ewugR6+pD7HvrUPQoQ==
X-IronPort-AV: E=Sophos;i="6.29,97,1794844800"; 
   d="scan'208";a="164193169"
Received: from mail-westus2azon11012042.outbound.protection.outlook.com (HELO MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.42])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 13 Dec 2026 16:01:09 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C3/+AXTwL7zv52NjrYrpK9u+AIU2UxS6PhTlg1sgtUCMXRAprzNayVq5X6Tt/do18BSHLAsCVxWQG+5dVFMoF8tbENidim3In0XEyts1YXgFw1If41Cv6hEg9nPVLTvYLaHl7qCNaEcpzN3Y0tHV+t/RbmvitqxLlJnDEfSbQyF2MsiAnhZsNQrpi5IYHmIamEo/c5yauYWqnGTMVEm4LFbgkdqxZKt+yqSpISxf/ADfjlAF8HkjpED0CBa6BF4+ersG62JUeEACQly9eJ2gtEdYVJ6BTNm9+GquKUYp8x+X87LP4lhz8jjXkJuOld4ooI9CpLTfzPaSfX/9yRNw4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5OdrxzOKu0kQF8LvS4Q6uBfxBriME7bBvqMt6g3cdRY=;
 b=tk2ETrt6z4PpCtdeGnm2dL1wdOq/+8Sx0CRDo7Thq9gWl5deD2fjzdhJJDJqvpNxaEpXJEhritC1wXOM0fgB3qZ3Lugj0qcCWDlqWncpPqLsJ1RzfkLtDfZC6VHmVafoXaU+WJ4CIWe68hLDheuLr+mOs9o0+EJbhWVCXNKTP/P8pBtV3XTh1pOVfPJyw4Kqoc8TlVZIbv+ozu67eVGbSoKiEUo69vf/PnTtrZmOxauEUHAE5RcAzq3lng+QQkn1DHvB7WupGvywtYI60NRjzEzUqCcs5aXpf4bmrLcurqfYp100iuiQBtMr3KkQTBF6C2mGE9tpGoHHRRocrzn6uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5OdrxzOKu0kQF8LvS4Q6uBfxBriME7bBvqMt6g3cdRY=;
 b=aY+zZbhUs9ysqXkZ4OT952TJNqDv8fSa2OiIOJWY3tge2Tb29rJymvv4a5NILmx7OKqDGqdNecALl/zdq365/iCU6S8KwW+xr+gJeXlz8xTXfoLBnuXmJ/k14Pi7FJ2V5BhveQ9aO/lx4d+6vyIBAXsSidCzlzG0+A1xmFQR+No=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by IA5PR04MB993663.namprd04.prod.outlook.com
 (2603:10b6:208:608::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 08:01:07 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Sun, 13 Dec 2026
 08:01:07 +0000
Date: Sun, 13 Dec 2026 17:01:02 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v2 4/5] nvmet-rdma: handle commands of established queue
 outside the CM handler
Message-ID: <ax5QkqDVLJjwTjyr@shinmob>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
 <20261212121201.1189846-5-shinichiro.kawasaki@wdc.com>
 <sashiko-outbox-265535@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-265535@kernel.org>
X-ClientProxiedBy: TYCP286CA0230.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c7::10) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|IA5PR04MB993663:EE_
X-MS-Office365-Filtering-Correlation-Id: 01276c02-dafe-4121-e7a3-08df58ef3e4b
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|18002099003|11062099010|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021135927099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|7136999003|6133799003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	bqM5hhQoYuh1mWbleyr08FIy25PgkinpzMa/ATd9MCGlBY29HqEClNrCQVABSH2m/F5ZavRApSxymB1lWg3Yac10qRVLlLVfmoqxB9mZDuBpzQYzGjYqmj7ZRv7knnEFhrgWh2RLJRljBKArfTfVKXLk+F7Ot951RORIVzmYmk4HtQZ6cNKRi/bnNSBGQaNWj2B7+TtJGNzx0LH+Ch8e4/hWYhsjdqVaWtJ3zevUpaTC+SiKWABwi75Sf20qU8wBYGLJ223A7h3EfRiwQgMB0aXiQKZGrqG2unrvu0UGyKsjk3xT3Z1MhL2qZLtB5JMp9LtKkbJMG7v6ypWpn4GZjinMb7dIACK4lSZZUd98W8Ch/Bao7UU2UZmxaET2y9+FHM3Y1ISbgR10Mmd+RTy8FBuXvKmxvApTF3Vn9Eui7ZzVK87IKHqRWbk55Lp45s3J87yYf/iC+EPPKk/a5mDVx9fnQQj0NxWWYzdpH0fL1uGZucri05BEu3y4ozcZasT5ryBqQNWPwqtEFfe8T81XF+c6c/5NTYsLhWySbV5WKI6JekI4dYM6ZyKEQmzQWEQw0W2dg7b6lt+5/cuwJ+m2vk4z2ANw47PamYot3+fmwFV2skoplGfCOrWQmo3n040w
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(18002099003)(11062099010)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021135927099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(7136999003)(6133799003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Pww/7MkpA2Q6Ou+513SBYFp0+9BtEyG0lknI68L+FFzM7QXOl2OAuPFsy+ET?=
 =?us-ascii?Q?pm6G2bj47hBsCNF1NStpe1H6sqdDfEskE3xcHqzV95UO7x103rmyCsnuG2Jh?=
 =?us-ascii?Q?RllQeihmwuZmHYd0cSFpKfAUYmgROxOl0/Fy2Z7i3njgMGLhaS6BEsMiP8Hw?=
 =?us-ascii?Q?6nIpv8B9oyL/V0QxAWrUKQscbiw4ENHKj/OtPBbEl2jJybKI2F03E/+/51Se?=
 =?us-ascii?Q?0Bw4qsBRQWD+jAMcabPadrL4+ZPcvgeRi3n7n6P5OHOUe8hIA1T/ncKNS9OW?=
 =?us-ascii?Q?EGA4FXCev5Um4h6RvhGF3ZTI0/wx4xtIwu2OH9pljoqF7bmExlWF3QJkskn6?=
 =?us-ascii?Q?H93Z0axEZK0QnoFvq8sckFu+HZzhCCntX1+hJrcKP7LI8f67JELCYpBqF3NY?=
 =?us-ascii?Q?yyg+Cp2qLDs7EebJKCzp5lcvbDFfdr8CSWhtdjevEXVA2faj08yPxJz2ozLK?=
 =?us-ascii?Q?/pVRTOcyF9n0i1lQhyQcQEfj8XxOT/gSjZv3IoM+1SnaTuaJCReEnp6eq8NO?=
 =?us-ascii?Q?TCryERGL9vtfJvTrtbGxt+nLpEAf/cuR8OI2dgtHKGW6PE3Pey1t+YoyeyDt?=
 =?us-ascii?Q?Qi7WyhJ4zOXccMbZHB3KSV0m5ZuQ9MQfE4F8nWJBfciVs8eorMCeqSZZAKzv?=
 =?us-ascii?Q?jh2uPzZYZ0pvFZq/PuM9H0PEE97nSFoL7ydSuY07ssdIaeV0itF1f03u8Ecn?=
 =?us-ascii?Q?6fjaufK1xL6gqipidZC4f5COLzqTgKZ1b1oeKEoMwfTfkc+Mvzo0q/n7RHkH?=
 =?us-ascii?Q?WYsfTuvQTe+nz2RdO3P2Ebgn4qxisc2uoXJUoU+m5uHSz+8yvu2YnprJId3q?=
 =?us-ascii?Q?WtQ+3sQ0ndCACiW/7bPaTQ1FMnocYiurPMjffOknr4B6FUPGAhmINCLR8yFj?=
 =?us-ascii?Q?n7Fux3pYCzMOQLdOKPzcCcpi3NGs46HI2KzzG1T40StVDycq8rUDoG05/m2o?=
 =?us-ascii?Q?EqNS/m+0bW2w6OFcP+YHffMpdNNE8o8a3dNqHivQt3+5g2ZPLokOwFHekkrw?=
 =?us-ascii?Q?iMZdVlnuakwQWlUhwS7ejjWjpiCzN50vcAD+zey0WftMUwbWq+cHkzVC/hpi?=
 =?us-ascii?Q?9vWUPEwy2ZuEPtJ929oQMenI4V0Tn25AD1m2ponWPvJLHmHoKXFStQbOMxn8?=
 =?us-ascii?Q?ICPWttttCh9zTuyi4gXHtCnYSkd914WuZy6ugTpdMXd6n4czjHNOpYagkl5l?=
 =?us-ascii?Q?hvFl8VON1XXgFhHu3lzJDum7cz44fX+XAMmB698Z0NeNx2xF6e1yhC8Ml6Xq?=
 =?us-ascii?Q?A/ULwb1coPcOPWN7BtBu4hxHh7G/pyzFRH/oAwvbqCN5X8Lc1IlazJRPzLT3?=
 =?us-ascii?Q?T67DeheFQwLXZd3a6gkjI2S2jfyzQRazPSEowrt9vfSYbVH/dtcEvGuUqexn?=
 =?us-ascii?Q?ja0g3UVu1L1L3v7/21f2gaGMQxN2VpQ+NsSatUuT2IaxyycwZcLrYZfrFslQ?=
 =?us-ascii?Q?1at+haYifP+HpCgZih2Zaqs0O+jkTkha+rWpqH80U4dQo8ANNcCowOP3igA9?=
 =?us-ascii?Q?oNNhhdZrkWupnRvNzwYLvr2IzTJk5XRTLwCsQtDRhpy4SRRNpcSHme0bTNya?=
 =?us-ascii?Q?ckJyUA7u7il0pNbIiHLF6YbvgVNJcrz2wUEQTWg890wM4kLnRa7rS0SoRAtu?=
 =?us-ascii?Q?m0JLL076UDySHc6Kq27D82TU9SF6DlcfxZEU1gApNEYxrqIrg6mmqu1oFGzA?=
 =?us-ascii?Q?nMuQh0Bexhp6aKt1QIr3zx2ip4FYVXqL85G1HvmDYq1MEY4QrHuw1rWDI0I9?=
 =?us-ascii?Q?uRnPgrfuvdRVyx86GItM8QXXeeSz0e4=3D?=
X-Exchange-RoutingPolicyChecked:
	YM7cLGxa2w9c6+fDLlQjmgePvmwy/LtpxTLIdlf75JlBnHLmDxFfvjoHsMWZQuWxiVmY99EzKA1TB7ZnSCdogHxQocyaWtlaShbjUsNJQJKqNmwo/UKZf5YrhpW8xkkThWbQcq/Gizvyyo4qpbYSmVuzMTbHBQYPsV68yPxhT5o/VFawedqz3kPwmNpQQ6nD3yp34Sb29FBEQgnNhopyXhxOKKqjs66aRZSSWxgLgqw6SSTqCFc8JKWwvgC9UhZONu3F0vBza4I6yYJeps/mRcM5KlRcXTjWJjkv5vRuuuRNdSjOHfH8YNE/xMVVNiC0HarA8lLhoYbk/UJrx/sIyQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	2/2/voBoCTCANHBhfnN52xz7QRkdDn/UuiNJCMOpEXWeIivCnZt1ez1eRNbZCNSJmMnWMRYlkL9u67zD1sDrifg6Od+qqZr2PGMNrzG9lbexvVpl3LMMMp0be7EKil7Xd1nW83/DHWLYHd4WFGAdym53Sh9fZf0nrMycdmqASsL/SpL5pOS6LL7X79GHdmFdLJLP58+yD4yPB/u6GflnnGzDWb6J8Jup5UanxKEa2BcoOzC9sVMBWZC/9suO12yorLWTKdpOh1Rsk0cfF1upV8y03DLz31oWEHT0TPai/AlyHuDFTou1aa99tUbbs+4DHYZkplxsRQ1wWdnJQajqaKX0ZIVkR6VLgr5yGLJA6kud5sw+AigDCBCjQBTA9Z0s9CeADzNV4+tpy2ITokNKEyugpnFfHz8nO3dASYAl/1qkah0yZSyGLXSjuDwBDAIzJPSfxyueCfGdrNO3+h5zDhBG8qA5/t2harZYuXnTcDAooUDyQ8AiUF9po5DI24zVGpYx29fueFUzFNZ/GZw9AWGUqxiOLQuXXzD/j50o9PdvaKn0PGownCynsfy/hVuDgRyjYxoPGTu+/I5neVUdSJRF4V+eag+tH77e0DvH/gwzkE50uIUfmgX38mogPzJD
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01276c02-dafe-4121-e7a3-08df58ef3e4b
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 08:01:07.7492
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1UTBMQgFYFloPI7haUfQUtl6NxCo/TkWMVhVjUWy7Ns1InWJp3cGk2wvXz8IriQ6VK/e4V9tne80Uc2EpPTcAfCsIJXaUy/16T30WURn+0Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR04MB993663

On Dec 12, 2026 / 12:30, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvmet-rdma: connect-fail state and release_work race with
>   remove_one()
> --
> 
> commit 7c9ab44d74b3430c035fb3ef29431e32f1b6e0d4
> Author: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> 
> nvmet-rdma: handle commands of established queue outside the CM handler
> 
> This commit defers moving an RDMA queue to NVMET_RDMA_Q_LIVE and executing
> commands on rsp_wait_list to a work item on nvmet_wq, avoiding lock inversion
> between rdma_cm's handler_mutex and nvmet_config_sem.
> 
> Link: https://lore.kernel.org/linux-rdma/av-vJXx2CZppcnAW@shinmob/
> 
> > diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> > index b8a1c70edb28d..bcd442274a294 100644
> > --- a/drivers/nvme/target/rdma.c
> > +++ b/drivers/nvme/target/rdma.c
> 
> [ ... ]
> 
> > @@ -1788,9 +1819,10 @@ static void nvmet_rdma_queue_connect_fail(struct rdma_cm_id *cm_id,
> >  	WARN_ON_ONCE(queue->state != NVMET_RDMA_Q_CONNECTING);
> >  
> >  	/*
> > -	 * Drop the commands kept on rsp_wait_list, and move the queue to
> > -	 * DISCONNECTING so that no command of the failed connection is
> > -	 * executed.
> > +	 * The ESTABLISHED event may have queued establish_work, which leaves
> > +	 * the queue CONNECTING with commands on rsp_wait_list. Drop them, and
> > +	 * move the queue to DISCONNECTING so that neither the work nor
> > +	 * nvmet_rdma_recv_done() executes commands of the failed connection.
> >  	 */
> >  	spin_lock_irqsave(&queue->state_lock, flags);
> >  	nvmet_rdma_drop_wait_cmds(queue);
> 
> [Severity: Medium]
> Can nvmet_rdma_queue_connect_fail() race with nvmet_rdma_remove_one() and
> leave queue->release_work running after ib_device removal?
> 
> nvmet_rdma_queue_connect_fail() sets queue->state to
> NVMET_RDMA_Q_DISCONNECTING before taking nvmet_rdma_queue_mutex, and queues
> release_work after releasing the mutex.  If nvmet_rdma_remove_one() runs in
> between, __nvmet_rdma_queue_disconnect() sees NVMET_RDMA_Q_DISCONNECTING and
> skips queueing release_work:
> 
> CPU0                                CPU1
> nvmet_rdma_queue_connect_fail()
>   queue->state =
>     NVMET_RDMA_Q_DISCONNECTING
>                                     nvmet_rdma_remove_one()
>                                       mutex_lock(&nvmet_rdma_queue_mutex)
>                                       list_del_init(&queue->queue_list)
>                                       __nvmet_rdma_queue_disconnect(queue)
>                                         /* already DISCONNECTING; skips
>                                          * queueing release_work */
>                                       mutex_unlock(&nvmet_rdma_queue_mutex)
>                                       flush_workqueue(nvmet_wq)
>                                     /* IB core continues device removal */
>   mutex_lock(&nvmet_rdma_queue_mutex)
>   mutex_unlock(&nvmet_rdma_queue_mutex)
>   queue_work(nvmet_wq,
>     &queue->release_work)           <-- runs after remove_one() returns

This is the same problem that was pointed out for the 3rd patch. I will
address it in the next version.
