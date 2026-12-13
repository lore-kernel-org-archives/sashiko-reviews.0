Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797148821;
	b=C1bL8SSleKO0Q7FDLCwURdSHVi/VcSB4uyUdqr29S1QS8TRIPsB4CKoHkmgvRTRCX3Sc
	 VcVHrdmq/WeOBMHFUklEgRNVZhzJ54Sa3plee3sffqp7aAJP/d58OonnDSt83VKYG5kDu
	 Kv8E2sQHcboU/MYCJDan4UWT1+Rq4HNKPVtkku0xX4db7vaFFO36D59cG4+rL20ov44/X
	 g0AnnxoaaPtPyqx3jap2tXG16CmVuUQk2XothS1aPj1DaTJ7b4pNzIbiL6A6rVbcE8R+f
	 yY80OckEqRGikNiTGrgU6bW45HF7rZ3YmJNvgqXtUo5VnKL0FEOqUSenAlSNivVf8pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148821;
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
	bh=YVqQnNnETAlQ7UTt5pfKEduGzEodZYe1f9JjxLiOKCI=;
	b=aRWogSzUVu25P1WVFKywx0BBgbj30+upfP9dIpukCkksz7cXB8TUsNgUiWe20H6nmrjS
	 0J2rfiaH+AxrMVeVNwjNiplCtsiHdErF48L7Ig+29IwO/eJxNprlaKasZ9Ypvnk+9r+VR
	 Jjjt2V22kXo80gWbsHqrS0bElFXW0Py36eCb+GdGXpNppq7NtTlJ+tXLo4GRwHkKY2GRF
	 AN4yr2XEfxbI7aL/rkSJOzmxT7hrX9lDjAwwg+wHsrbYdXYUPSh+AhAAeTBnOJB+kmS7C
	 1k/hfATChWOcDst8H7ye1k93TVxI0gtNTPpBZsD1HXbXTq6Z7pCder1M3x9DCXsyoRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=IGVi5uMT;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=o1gNnEKo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE63606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 08:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=IGVi5uMT;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=o1gNnEKo
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797148820; x=1828684820;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=4T2hH8KNJRZycMVYcjiboirP1qmOqqaV668B0WRbCeU=;
  b=IGVi5uMT6H5L+YIJD+p5sjOEUZ25YugPLM5BvF5tCz7ox1oh6L02D1Hl
   jbicfnLUB3jxO/mNn5PDoerRYirJJaE1H1zomEp4r+bEBKpICc+d/x9Q8
   r8WmKVsX/aLiGt8wJTbin89APJ3IgYvzG2KDyDY4Qx2gEBxW6CDkREzCU
   vFgrY0aB2uBeQXqEX9EDLR2hkpE4yJcoyPHuISqORoPJLybxiqrvVT8yO
   lcZU/8rH0jxIte4BjxDbKhp1yVEk/LiRSaZ6uBj8Vv38GsYv9NJXyY+fV
   l1zwFGfe2B9WiVV/BYQn1hkS7n1Ln/3dEOpkIKTxQc8F44OdQ2jFUgKLt
   w==;
X-CSE-ConnectionGUID: vh9QaPJwT9euktU1TvH74A==
X-CSE-MsgGUID: mqgN4fX3SMqqb4Ud4lUvtw==
X-IronPort-AV: E=Sophos;i="6.29,97,1794844800"; 
   d="scan'208";a="163173401"
Received: from mail-centralusazon11010055.outbound.protection.outlook.com (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.55])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 13 Dec 2026 16:00:13 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DMVCZ8p45bOqT4nODrXyyKQI1DZw5iCgf0C/3U/zkPGTWSULxRyJoCc3sfa6wpqgPchgQFAllwjvcSb7z/P9TfiRLJbYVbGZI0jIhzSngyc+BXOhMwLzK3awbZTXbuFgTIzFkQ7fiU+ufMBtJIT4akTKW5UR+rdngB4hdj//in+dr8ZLpFJ3qrqu+JDiCNMvpqfItGFfbZMPE2RCDrFKubY39JO+HwwAQo5OFcaHM0xBTGbXD1wSbt2rRZU6xQDsDz1Sc45d128Ed1Zmew9agHDotIgts7gQogqa8+RW9a2a5Wwui1YgEqV3Dx4fUht/tJwRvRJqZTMfocaFyL8TPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YVqQnNnETAlQ7UTt5pfKEduGzEodZYe1f9JjxLiOKCI=;
 b=jPJXYaVHkj9NljNjRUdUhbUy1c6GjFzPe8KJ2anoYHsvQfR70VAZk7k/k9SuILRCiMsHaZ0kJz6/FifkIcRtSzuY8ZUjRQnBvng1pc/7szTPH4WSK4oozedXsaKYB3fpRVagYfwcTwZTmwv90zN5h8lGiC21qVPjxmWpmgBRqgYZ4w+xVCicpc3Si3bZeTjhQcRQ8ESX+rqbev0XMEgi6+eS+Zu9c5PQbtKccBirj3U3KqN3PPGNDzE5Uv5/HTVPA+hQbfMjrVM93xSMoIFSHxchIQ0EncqL2jgSkD9SxdPzIhBmzIOUhBYZ/2J2ZiAemEg/apEpd26UNPaKGT7Fpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YVqQnNnETAlQ7UTt5pfKEduGzEodZYe1f9JjxLiOKCI=;
 b=o1gNnEKobEIOm1Rq0HK2KCzyOOGnH1bMxQtHoK+6xDDBQztRvffzZ0Jz9U5bVXJ61b4S6gvPV2U2Fkm7jRdMA91e9JJu8b0rYkHA6VVtR68eIEpUj//9PCexA2OZfuuKg5BISmYep0BLAx1XjEccO+j1lferZlWVU7pN4PQKtxI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by IA5PR04MB993663.namprd04.prod.outlook.com
 (2603:10b6:208:608::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 08:00:11 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Sun, 13 Dec 2026
 08:00:11 +0000
Date: Sun, 13 Dec 2026 17:00:05 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v2 3/5] nvmet-rdma: drop waiting commands on connect
 failure
Message-ID: <ax5QBGRgf9mrmTXs@shinmob>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
 <20261212121201.1189846-4-shinichiro.kawasaki@wdc.com>
 <sashiko-outbox-265529@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-265529@kernel.org>
X-ClientProxiedBy: TYCP286CA0244.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:456::19) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a0943893-77ed-479c-c178-08df58ef1c82
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|18002099003|11062099010|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021135927099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|7136999003|6133799003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	G67XQlJlwQIcCaCXTqYNLdobyu4ImdWWvYsWbQNTEEIP0BlZAlVvPSt/iMo5pPIIF/DKVNZS+ru0KFQyNtjeXg3PO5vFosUFfNVhj3D+t1TvOPwAs76QgooOcxCTHQwOHZm3E2ARZSFaKdtswRs8OkPCE2D8u0Xw4oWWlaaqvjRq6InLzNby4mnqDi67tnVaFTEwLbpm0UH0ghgZa2cIG44EEXb9tEIRXiAq/iSX80HiKynOAbVszyoSsP9DRx61vxUCi3p0ppNzH5Brvjq/6FbCmCZdoXRX5QA5itduMVSN9idOLHO9uLU2eWffP6n3fIJGh93pCwnvpafHWO6MlICZgzcygb1lNv6L098PZ8j3Ju0rJA7FNiFmc/G1romlNOZXXRGjDzv/HB7h6B4qFmjZ4BjujV+lHo7+KVJawY86roctOsbcS6HGGBOaa6JowiZ1/TDGzKbYQkcNS1v2w0vhcDhIBJ1eJ8aQMf93XdK0AsVOh798wuSV4IE/a+55u1nYGi8c6cNFlnFgik0e4C6V/HTrLtkZ3IFnaZkAY716uiWrPEbhpKNKGS7+c+uuTssQ6oJEEghthgXQucpCL54ayMJTRJ7JMS/nyxhoHUeadpjjRtl+/PqeXfazwCAy0YJuGEsvZ/NYOQoKrCQlYWkOCtYONVTKdahmK6/qc0c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(18002099003)(11062099010)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021135927099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(7136999003)(6133799003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Vuv674lPnTDMrRB31TEX6/BtzDJSd1DayG4xauB6mBSX1uDdq20iRmKjKOGR?=
 =?us-ascii?Q?J5AgvYWr6+3lYoVSec56xER8ojwNjn/pPQvMbwFPLLfq/lJfiCVtm3fxHGAU?=
 =?us-ascii?Q?hTl13mZhRMFgfujygVWK0np/0fOmI3zzczg1qN0NZqnyE+O+zp+LsPAOG6d8?=
 =?us-ascii?Q?i1ndoVFM7ByzMCy4A3cCo0xLhKrCoZbOQVS6+2/V4Rz1zGqZpu+tKgzMcFIG?=
 =?us-ascii?Q?vV5jrV27KWsBYLcmn2R4E3Ja/RnMQTOVrWgXFj2NaQTJ9NZms4a9vZuvi3ZF?=
 =?us-ascii?Q?3pbiadY+G/bY6B4GfaMrMT735zoCoKHCNJM0HhyXFHFfh9d21WZIFAPeC7C/?=
 =?us-ascii?Q?evLvQ9Tqd32sGvRA5Ovn+17pgO1bEZtK2cqqK1+FyF3ZTRLqdBcpI4zOWw5O?=
 =?us-ascii?Q?D3Fs51Yen6dPhj04IazPIK52rR6ZyiagTHIjOXONycQ8zsr4CS47j5JgBLhm?=
 =?us-ascii?Q?ycVE88CszMt+pYPg9AGlm1y5VRnFtyPmlIXRDf+CTF6YRj79ALu8HSErvLF2?=
 =?us-ascii?Q?2/+vfWeChslyvZZgQZPr61SWEn46xEPbpGkdsG46WhSvyURUVeotrR+3KqDd?=
 =?us-ascii?Q?A9ZCMcR4aR5h1Fug9ANU4vlJbyV6xw8EuQVxu46wv+RowiN2WjxeAJ3QPAo7?=
 =?us-ascii?Q?KcbTNNQRs0BZyAcZLAtAc2utM4TIqpuFi8ZzEyrqThIw5O3atISkcRBBSOB3?=
 =?us-ascii?Q?Mpx0Drz6ue56NGL//rAnkCQPScFuQpAQDs9Y3vo7HNwq+kV0OFhtSTLsY02v?=
 =?us-ascii?Q?TyY4A8mezjPhxJzRQCmj+YC4WYaPj1ozOh5lFiqKSfOZ94yH3sSIPbz7kwqS?=
 =?us-ascii?Q?K61nh64h7OLPNUnz0uqNPF71Hrn6krh0M5mV2/2so/cour4l3JiHvzVozNyK?=
 =?us-ascii?Q?+cf6LLdNAJe0nhvY/HqEzIKyZhfzIDYlbL5da+rkYZTNl2FJXshEWFhk6xqW?=
 =?us-ascii?Q?WXIylRTxcDw0+CBM3+Ve98RKqkWIzanVH/lj15fICJtx3b7dtDxIMLnnz5rM?=
 =?us-ascii?Q?CowmdYoDDQQSW4xwNR3mfrXjkkBNap4IhXY68G2HPKZcFpILXN2UIz8uhql0?=
 =?us-ascii?Q?YT1k5V0gq9QlMvngWgz1byKGpNc2TDmj/PZnrxb657AlB/j9Tk/XxTpZgsDS?=
 =?us-ascii?Q?rW5CTTZySlO9Z8ALPTIqhhrIkb9TIVgv2Cg9tm0acDdq4kvOENGwLPkRMCZw?=
 =?us-ascii?Q?assXOSLLbLhzhS3BzrhMIS3/7kQkQQF7uixLJIPi0aFNAvLTGpB/PZymnt7Y?=
 =?us-ascii?Q?TOucdqY+exl3cCwJUYMmDNBLBDfVT1dh7WTWdcQTZI5aAjxDox9uFdME/7Ea?=
 =?us-ascii?Q?v5mWMzidK1T9TQEdUuaq4Mjzzjx1vGHrk1uDVknrNj+oMz7K+kV29A6iyECF?=
 =?us-ascii?Q?bYGA2ijhH+DOa+QK7Xx2y34ZYREMwBaPP4ekQFC5pJztshbLMQT1vEC0BC/V?=
 =?us-ascii?Q?mPTzsHDiunCnmowz6euJgx3e93tu0LzZnKht7aOWHChywCWHvF47ETRGzAeH?=
 =?us-ascii?Q?eEI6Ramnosh9i19foGCYk0RKAz0FUznuRrmqLlHVS42B7zmTIoMrVHj0Mzfb?=
 =?us-ascii?Q?iehOixk21gKNEOHDuLUXmogR1I0CIJBp2Zgt3zJF1AGJY7Y0iGoR3h2XHp0Q?=
 =?us-ascii?Q?x8o7WYMnevOpoY+9LtlvbnupT0tKDML0EydXGRFJLjfpebSNzNe+/JILqUXU?=
 =?us-ascii?Q?lRYZzy2xTHi0a59BMEMIXsXe4LDm+R2MZOZF8iMTZ6E6RB1jLF/QQhFNXQkN?=
 =?us-ascii?Q?6ZaJoyplBliuiHD14My1Aw32b9H0V68=3D?=
X-Exchange-RoutingPolicyChecked:
	pP940nxFwSttdb3J99750nrImC4I1rpsWZDQNq9FI32SpAMpjCK6VvGfmSjr8MD9EkGJ5AvNtegyO68+HGejIPZJ1OfrzYg6Aft4yQLDcgxO3luiZ3S7tKbrkUv/TT6DdrbHc1k8anBD8PSrzIwQ6Kc7cKqRt5P5mZEUOJ4a4wWhSlHfBi6AgkyvzAvGYMHM1HkmRdFqS45MNPvphE98zGvFMGw+2hC8N2YpBk5b6eVsYb0pgyOBKGuj8LZJozueqTXbsnX0W40m4XkIc5g4V1A3K0Zg9foEMumdSVdyJhuAUUo+eFTTs4pyM1LBM2Q4Nfk5PL7O2NzUN5FV5QC9Sw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	n7/BWUOwRMIUAJtJmJUGZvQ/37ZuTZEmEI2eBgX0lDB28+jr+wL61FhzMI66j6I/Wv4DCx+NUc6Po/i/wUg7XlxrAFeHpbf1patAm9jtvG2668d5KnIkwa2WhPx7SueRYBeWLEsPAaZmxbZ456UZvOkWEGeSoKe5Ik1+DCGNPEU5KlL09VQpqw0RBi29NAKsYG+lfjNDgAIzAMF/S3lQ0W2O0RPi8hUAA2PrLboQjC8FPiORZqr+ErMh7C46hVX3KLZL4pNOWWqrdUlzuPbPJBqJSi3qclifRw8dFlJlW1Dn1Ftarj1qCzESB5Jog6UAHtSQ1V4/qPpUXS+BdK5NMdJT0gJuXtUIbPYOAoyBEPSmPiEWVHLXvGm+NLLROZrs/b2/fQuqTSvsK5sT3qcGVdnAwdaGsRiEIL76q79Totnb5Aw2lDkUbawdQRvptUuF192k+Jd4uL2qNNZAO1SfLR3AhvmJudZS4II1c13kGeconSdQzHp+TK9naaEc7QZBNoMrKGYN+h36+JZ7yQCb2K4JKxH+GHTO5WP3qLcMlEyIIYqEVOYbvsndBQ9XDgmF8y4zeksMVLy/bgHWAU+TzFMCgy1zRTboptYCMOLSw7VXD1FMASZai7Ht6+P7VoEI
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0943893-77ed-479c-c178-08df58ef1c82
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 08:00:11.1193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PcA5c+tp3Ap4lMYEHymp7uoEQ8he2b0ySzheN9eGKiPUR+d6l1uRMKCcx36W/YekFn0mVVGhvEoIoW7Xm2N7nMIC/0OjSYW5prJcVagXH7I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR04MB993663

On Dec 12, 2026 / 12:25, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] nvmet-rdma: premature DISCONNECTING state in
>   nvmet_rdma_queue_connect_fail()
> --
> 
> commit d1be445a1a7c53b184984422e43e21061a4c7b87
> Author: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> 
> nvmet-rdma: drop waiting commands on connect failure
> 
> This commit factors out dropping waiting commands from
> __nvmet_rdma_queue_disconnect() into nvmet_rdma_drop_wait_cmds(), and
> updates nvmet_rdma_queue_connect_fail() to drop those commands and move
> the queue to NVMET_RDMA_Q_DISCONNECTING.
> 
> > diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> > index 9fd0ed43fc01e..b8a1c70edb28d 100644
> > --- a/drivers/nvme/target/rdma.c
> > +++ b/drivers/nvme/target/rdma.c
> 
> [ ... ]
> 
> > @@ -1774,8 +1783,20 @@ static void nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
> >  static void nvmet_rdma_queue_connect_fail(struct rdma_cm_id *cm_id,
> >  		struct nvmet_rdma_queue *queue)
> >  {
> > +	unsigned long flags;
> > +
> >  	WARN_ON_ONCE(queue->state != NVMET_RDMA_Q_CONNECTING);
> >  
> > +	/*
> > +	 * Drop the commands kept on rsp_wait_list, and move the queue to
> > +	 * DISCONNECTING so that no command of the failed connection is
> > +	 * executed.
> > +	 */
> > +	spin_lock_irqsave(&queue->state_lock, flags);
> > +	nvmet_rdma_drop_wait_cmds(queue);
> > +	queue->state = NVMET_RDMA_Q_DISCONNECTING;
> > +	spin_unlock_irqrestore(&queue->state_lock, flags);
> > +
> >  	mutex_lock(&nvmet_rdma_queue_mutex);
> >  	if (!list_empty(&queue->queue_list))
> >  		list_del_init(&queue->queue_list);
> 
> [Severity: High]
> Can setting queue->state to NVMET_RDMA_Q_DISCONNECTING before taking
> nvmet_rdma_queue_mutex race with nvmet_rdma_remove_one() and cause a
> use-after-free of ib_device resources?
> 
> Commit 80095787f776 ("nvmet-rdma: queue the release work under the mutex")
> relies on every queue that still holds device resources either being on
> nvmet_rdma_queue_list in a non-disconnecting state or already having
> release_work queued before nvmet_rdma_queue_mutex is dropped:
> 
> CPU0                                  CPU1
> nvmet_rdma_queue_connect_fail()       nvmet_rdma_remove_one()
>   queue->state =
>     NVMET_RDMA_Q_DISCONNECTING
>                                         mutex_lock(&nvmet_rdma_queue_mutex)
>                                         list_del_init(&queue->queue_list)
>                                         __nvmet_rdma_queue_disconnect(queue)
>                                           /* skips queue_work() */
>                                         mutex_unlock(&nvmet_rdma_queue_mutex)
>                                         flush_workqueue(nvmet_wq)
>                                         /* returns before queue teardown */
>   mutex_lock(&nvmet_rdma_queue_mutex)
>   mutex_unlock(&nvmet_rdma_queue_mutex)
>   queue_work(nvmet_wq,
>              &queue->release_work)    <-- use-after-free on ib_device

I walked through the code and agree that this scenario can happen.

> 
> Because queue->state is already NVMET_RDMA_Q_DISCONNECTING when
> nvmet_rdma_remove_one() calls __nvmet_rdma_queue_disconnect(), it skips
> queuing release_work and flush_workqueue(nvmet_wq) returns early.
> 
> When release_work later runs, nvmet_rdma_destroy_queue_ib() calls
> rdma_destroy_id() before freeing the QP, CQ pool entry, DMA mappings, and
> dev->ref, so cma_remove_one() unblocks and IB core teardown can race with
> the remaining cleanup.
> 
> Calling nvmet_rdma_queue_disconnect(queue) instead would unlink the queue,
> drop rsp_wait_list, update queue->state, and queue release_work together
> under nvmet_rdma_queue_mutex, closing both this regression and the existing
> window after mutex_unlock().

This sounds the better solution. I will drop this patch, and will add another
patch to the next version based on the idea above.
