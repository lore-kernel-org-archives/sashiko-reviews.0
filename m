Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797396965;
	b=cJUMio8W366ptYnYzlyXH5OL2Zu0HbgZSpNxhP2rlIl37QmIPBq6As39oaIqocn1se8D
	 yGXlA+Hf9ZgJSzYGY6G52LQRZPuu+VYcv6ET3Y5Is09awbYSpEAu8/EKKtBvIOoOfwj71
	 gyIPOK9N2zqY5X92L3g191CpcxKrbvavriDC+4Rt2u03MP4Ih0P4WY6GvJSx2klaWuMPW
	 D6tEEya2/empagJo0tmVhYybma3RQHKX5cJw2EtD22h7q3S3XlFWBtRHqZOMwhgqosa92
	 MKMXzOG644GGyuDQebXqLp6Rf5GVqPMKW556rSlRSLmwBludLEqNyMmwAx/SSdBm6sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396965;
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
	bh=njMYiTVecb3f4i7dCIKt+daWyhFKkaQR9y1NYKjHjJs=;
	b=KR8OJVnKG8u5kPCdbKPPAQQvAF2abYCc55C99vHcA4py1hIsxPIkUXhZUlkxfV0ejp/y
	 B/8AqWPSvU5kZJW9Y69HkT6OzSaVAM6FWBUFE8qhEIiNpXd6gjXYtFfIbJ7D8vYPg03j2
	 ns5ZAZ2MSI+YB4PDs81MjzmJllXsWpcde2HzkqJN6WVHYSlJAXYNgl+qGQBXxvF+ntkHO
	 grJgxPhzfRk8fVDZpUxWlhTJyDVjI2YsgLCsgtqdAFWobZzIaQlYwc+aeLaktLARTepbR
	 XETDCYiFW99kqpEU7wUQPFaw6RwaRaDTbZ5B6SWVVRK4u8gxCKLTok6VSbgBF4qO+Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=d7NX53kp;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nLV8zQNp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761BC606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 04:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=d7NX53kp;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nLV8zQNp
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797396964; x=1828932964;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=IkT6UYFkimLq7ou4sh+hvKLtuFde1EKQTUhTO+9twH8=;
  b=d7NX53kpTFzqDnhQh0Of6DjaHDToJ/hoIw8HG9cqS468hJJz9sTPpzOG
   PqQn+0PWVKR0abibAeWoZO4WQwleqBtyMXH3VVBShLBP8ntEJkmeLqzzU
   LGhxJljsdYTX1XqYbW0261/2tCwaaIe1QVrpndNxd16yzhknb9Ppu9zP0
   KT8YH2YdacB7SFkB7gIsG98Uta4btjOjIMamQn6t/9NbhbNfVCOtLQRn4
   OkEJqLQ1MLVEcF+cRd6Uh74HAXs5Ll9ePTueNvbMyjvNyD4ilHFvftabD
   LTBsr4Rm74wd6a7LkRL19Ray3fla4pmWqlWCKmL1s1w4fzeYWFxdlTb44
   g==;
X-CSE-ConnectionGUID: IYcSwoiKT363azM0jBdrVg==
X-CSE-MsgGUID: YibQB/BTSFujowxJhtM/sw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794844800"; 
   d="scan'208";a="164455112"
Received: from mail-southcentralusazon11011052.outbound.protection.outlook.com (HELO SN4PR0501CU005.outbound.protection.outlook.com) ([40.93.194.52])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 12:56:03 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c1/VPZDCdaYLiHBVxvbn31giIz7vl2XHVX2r1XwUxcIbHn2GgIO1YcH3nznwy9/lSaY0ZLSpxjz3ypvw/v/KDKSbTfh/zDSb8gyO8zMOEykEOWeL3yf3rwks2A+QRQedgdcbRR54Eigw5/IeHwPLeuQ4O8LjLKENoHwFGKfKOx+cDwnw2VLeBU0eNRmYcR01eH7kAsv/Vv9x7x69v2jIi8ywDGYSoyN0iQjtvoR+4Vi55ZkftFNVGelqL4xJc1s4DGJrDikQUv9CwFS8ZCbKuWdz7ZTsW/pp2diQAK4uZHJEB57qHg6ZYdCUAvPwa7/Q3JKFqptu1WxsR8LAu05VKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=njMYiTVecb3f4i7dCIKt+daWyhFKkaQR9y1NYKjHjJs=;
 b=MZYPWHe5d+EpP7hbghdly5DKYiHXxyr+v8MtWTzpe9cGdau1DcRLHbJNnbHIrugCY6e69qzZpyKb7TMR7hM9XnJXXY6JQSmI7VG/+uBejlZRkjyEDt8DzGHeMO50eKDkMWhA+H299J9/po5U6huzMSARN/cmSGYBstEsSeQwJ7SveSTaitUrlxEme3KczZYvwtCJDieeJy81D2u1CfBI3K3V1bD67BA+ZlzBWH9Hmh7GtE53tMkU+xUEmJ5A+XEMHB9L9AGzngDARYgXGyX7EdtLCnvxIrzmh/h5eHZQOJqIRptysIjA+IiKklZYfLgyEpK/sFBvlnukfVmBERLWkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=njMYiTVecb3f4i7dCIKt+daWyhFKkaQR9y1NYKjHjJs=;
 b=nLV8zQNp088z4SE3LeCDRd42Qsqz0RPqPAr1IIPth8U7tjsHcQuDU2bxuhp3m+nCFaVUSLVmpKIQ1TlgU4ShOGpWypITzjn1bAFmMRlyvVtYSVIAzefStTxGeyhtFngilSOw0SONZIPJatD5tuA2VCbql4bpj/v95ZXtmB+4R7w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by PHXPR04MB10071.namprd04.prod.outlook.com
 (2603:10b6:510:3cb::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 04:56:01 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 04:56:00 +0000
Date: Wed, 16 Dec 2026 13:55:55 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v4 3/3] nvmet-rdma: handle commands of established queue
 outside the CM handler
Message-ID: <ayISQB_nkmoNkgNa@shinmob>
References: <20261216022639.1927754-1-shinichiro.kawasaki@wdc.com>
 <20261216022639.1927754-4-shinichiro.kawasaki@wdc.com>
 <sashiko-outbox-271896@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-271896@kernel.org>
X-ClientProxiedBy: TYCP286CA0365.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79::12) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|PHXPR04MB10071:EE_
X-MS-Office365-Filtering-Correlation-Id: 9801392c-de02-4829-7891-08df5b30e11d
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261026140227099003|261021135927099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	tiBCyMPx9vhC6Vf/oCZu1ZTyTpL4w/iqQwquyTBbrmhY4lcI6udquHsjM9+Q+YH1p6PCtJ0XV7xnmJoLzjzDiD3JRcTFph0F50y1unyfXl5a59T2VjqcxqXoNkxfcquaNeVRoozu60Elo6TMPhC66WFY75ipQdOJHseg3zgsfu9xgpE7e2+y9V+ZN8p6sMATQq+ADW9phYizTWrKQt5wn3FVRDlvkHv1qWwERrZdf+qNYg/ru6uV20JET87Aj3Bl1OIyuojis/8Xt6z4NK6ukU0KI90kijJj3vpA/iFHcz1jumlj4oVoovtZdVCg+1lFIm3gpUpRdPORfquuyRhR7mHRvfmI6yBdXgdJqdXPrDNEwNDUG3OnqogtERmWakBFR6GmruoytjRmmBPPbdZ4lDh2Kc74EMMvIFyhr7kToqVv23yzcUGlFJ3yMD34X+nkt9Bv44naXL92Svy4VD26HVBdCYf6vWBlr/3Wm4+zC7G1PLO2mXoFBYRA1mdyaE4XBOFLD71BU68+hLhiubwKBXbPG8ijhZFvQ6QtSN+D2XtSdfk2MS8RmYWzJdQ3L2IIydsVhUFHIGxfdujf6lk1NiD2c4iDMDXClWtBG0hAtFAtfIsxAym+YNc4ue39Z+v2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261021135927099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xqHtt/Xq228gb/4M/YhoPG5sR8mBbeq0/3bvOqBmmJxZfY3PsGnPakrYFptK?=
 =?us-ascii?Q?lK+qwDaDRfKehhd/+J6XmopF3nCk5IFSmAzUwz/PcWXLhHogC9c0LFJqZy/B?=
 =?us-ascii?Q?YI0/QzwXUFiTBACRTPzWls3ye34QZmNeVSGYf3qMNPRewwdrlErBQuP6UM/3?=
 =?us-ascii?Q?zUM8wSsK+muE9QLvVvSxrG9l1EXTNtVXOxfleWYqLa8T6K0Ua/qTBUvyPuHD?=
 =?us-ascii?Q?vBUhfHHpVLXSFiuJ2kB6rXkzIrU7Zpu20rdA2+IXQQ9WM5o7FMf8LLIwZmfP?=
 =?us-ascii?Q?7OB3grr9OSP8bFp0yGaQl1OvkrrAMxk38X1WXoAw6mFY8oasS4Y/egEKINSg?=
 =?us-ascii?Q?wR7/PkBA8xhnMkLaVi/oWENKLTXRJLCib72s6xUTd4UnhEA2GOz97jyglPGw?=
 =?us-ascii?Q?X9nyZ1gdG5P671ncjuw9EXRSydONl5VcaVfoeEby8UYraEGsqmOHXwDddBKR?=
 =?us-ascii?Q?RlSZYjc2CN2jYepBGATEvHagUfqbtjxWDinsJIMD772ybgiVDiUsSkx9C4S3?=
 =?us-ascii?Q?YJXdRZyHPEMJV3rcef7eGLCfPcwr03lA14aI8kJGbou8oVizV2filG4yKdgc?=
 =?us-ascii?Q?EQc9ruE5u40gYHvVaJlOQC3WTXm7yllSgDuLBR8fjc7fCXDJUmCfick8npmb?=
 =?us-ascii?Q?sJBdzNWKlijPoJ5F6tN2DENFNiOMV/ZW3btKEc7YpZPrLETl1W0o9ab9xcoC?=
 =?us-ascii?Q?PNz/QkyvJZX3V12afMSubpTLiQoOFW9y0h0/3ldPcJ7GgtX6mkmtKlnHzyfa?=
 =?us-ascii?Q?WUmK9MBZUsUMUst72G9NSYUPYRhFY6X1JVz8dfBAKnbZX0iUWI5WmgD+cSFS?=
 =?us-ascii?Q?e5l81K31Icy6xuxyWvB5vOcgJ3l9KZzExETHU/ugNMLq23KxCMOiGAtya8SA?=
 =?us-ascii?Q?JA2ou0J4aXD6NyMiiO4ibGVofosTMc8CkSeajtGWDZ1h2nEPdwD3jw80qUob?=
 =?us-ascii?Q?j04m5Id7utsjsjV15VX86KTiggxUil9JhJMnyB3wXlWXn1BDv/yM5DZ41Dc4?=
 =?us-ascii?Q?CdeEAvScy7WYThJFxAa2+/EviaK5VDvoy7PByV84bQxp6i4wT7pDeIglPo9J?=
 =?us-ascii?Q?OSjW+qchjo3taisWNnwbEDLe5NeAQorugJ1+We/PmG7Y3q5S9e+Xkycf4p4v?=
 =?us-ascii?Q?ChvgC0kEtmE3l2dtZkdEimOotgHLo0SkbjXds5tqLK+BAUcaetP6R75mQqWX?=
 =?us-ascii?Q?JgN++zHnAF5g+AfCyA+GS5WDqgOX4jDanWzJvIzABpSiDcMaUED2XVnWMT78?=
 =?us-ascii?Q?PEu+7tB8eMLcFwrnF9EptPzQd3FA3kCt3bX+8n3ln4QUQbOwnApQVoRru8R6?=
 =?us-ascii?Q?A9yW1H70fhHU0l1H+mFTnREqLIRVUB4wv3IgLW+4cdJOqYe/yZG+T38fi2rD?=
 =?us-ascii?Q?gzSJZlqugjXFPuCgSA9kh/ubMy2GSgAgCCiSHA4q/XlmTu7xSUcMaHuAHA3E?=
 =?us-ascii?Q?hYWu5Otriq4YPkJlcyxthnwAyPO/tZZO53v07g3yMeW2TOu3n7Kg0ebf5CSE?=
 =?us-ascii?Q?mDMGIzWY0NkKEWVCQGm5AV8ANGEvS1CW3sOBbK1PqvRa6mXVBdrqnE31qxFH?=
 =?us-ascii?Q?BVwZrnJcaJbhCcWTuIkAyPQvexlYLGZ8NdHjHC8NSwXqDlmIkaKA9/uS1Hg0?=
 =?us-ascii?Q?0673+OFwUEAqTR0yG7s7/KiMrtq4ko9dT/XO8AUCnBm8bGVITQxe+2tVneT3?=
 =?us-ascii?Q?Ar4pMsFs8d64TX7pm6S4yQkifdOG5zLp4n1UngOsyIdUZHultfwAzgWXXUx3?=
 =?us-ascii?Q?e8pxPz7pEuZo6sPfqXSH80b7/9hSrKo=3D?=
X-Exchange-RoutingPolicyChecked:
	jKMxZRxeOFcJdi4au98c+pmZVr+Sfu3gncasEWxk13LPPeHxe5MedDIzQuHjeS0oM1lqcRVs2zlsu0dc3X6H8ZUqPSF7VB/F/b8ztspHw9VmrWyGaPNGwv7sq/ZUcsFpHqXY6vSN/6yOS4jGXtrI4vpt14YyFb9A1WRv5W0NxiEIR8XO40AmAHiebDJt1TT0VhDc3P5WwcbVPrNc2std7lE+PpW4P4VNHq5ruACBVQ6NcSntVMPvAXS4eWFanjLWtnAshFk0QJxDaHMM2yPQaEEyvw5zkT8VDm7tXUoBQI/+Rvz+HBxeXdGY5iRbDL6M3bMdAfYdYjySN5Rq6ISn1g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	hKbqe9gKKdfgDQP4BMRdf4vj7KFqez0/1LFF5Bjw+Lp38c3sYFJs0830U3ALgYdgkc1nKNhTfu505PzeYvsC+e7BIHtMdmEwbVhB1Z4dneTqG5Ru7JCdZrPoJJ2btzFvL69CAZ3nXfl6hpToy2fHOhZBjm3e+88177eX0tkYBICgmq86eMN08eHXLJXhUuimtLdDi3SFPMgCjgQ/0wjIHsAHJR1RKktQO5SBouqdL2Iun24KXRTgF9nC0ckZTpmyoVWAoa905nQbcwaEAL3zDODysfNreqUkYQobSa5LoQuFk0SepyPUSRXC7JaRMpH+i2zormrvNeiYNh02asLpSuAU2Z5rcuc7LZ5xbHxQkUxPTvI4ePglKctPcLQfJr0+JnqGeIBObzImXo9pcimdQhdm4sGTuNvrIu6OZOb3SQz/U4lUh1L67xOEsYvM9JmRi+DFR3JHbwdMf2jtRcQO67HrFRu/o8oLtqZ0TAvJmaIs2IPMMtjktytXeIY4MoKEFQKX9cUNCKoXUEFawVLK50uuG/rlTXZ4hUMTcELoq3tDCcB+3r0JD/7d+4EXDhIEGYPberqurCTBJXHQzg9eN+zu+Uqwl02Wf6s4C5CAv0HZ5+noeIN/XmbZBm8lRQ9W
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9801392c-de02-4829-7891-08df5b30e11d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:56:00.5300
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JGDXau0MN4grZh4bFDZPGTMv6hDdJsqQo9CY9mM9ngjMomiArurGAx6ayMTEIb2WZTd9cB6DpJmW6xtEPgbRi2u9g79qc+oJdL3XuSGCNQc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR04MB10071

On Dec 16, 2026 / 02:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvmet-rdma: unconditional nvmet_wq deferral in
>   nvmet_rdma_queue_established()
> --
> 
> commit f66ccd1aa01b9e0ab4e206628d6a1d58fb29c6fc
> Author: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> 
> nvmet-rdma: handle commands of established queue outside the CM handler
> 
> This commit adds a new NVMET_RDMA_Q_ESTABLISHED queue state and defers the
> transition to NVMET_RDMA_Q_LIVE and execution of queued commands on
> rsp_wait_list to nvmet_wq, avoiding a lock inversion between rdma_cm's
> handler_mutex and nvmet locks.
> 
> Link: https://lore.kernel.org/linux-rdma/av-vJXx2CZppcnAW@shinmob/
> 
> > diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> > index dd2aa6d40a4b8..e51d39a49f095 100644
> > --- a/drivers/nvme/target/rdma.c
> > +++ b/drivers/nvme/target/rdma.c
> 
> [ ... ]
> 
> > @@ -1715,10 +1726,31 @@ static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
> >  	spin_unlock_irqrestore(&queue->state_lock, flags);
> >  }
> >  
> > +static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
> > +{
> > +	unsigned long flags;
> > +
> > +	spin_lock_irqsave(&queue->state_lock, flags);
> > +	if (queue->state != NVMET_RDMA_Q_CONNECTING) {
> > +		pr_warn("trying to establish a connected queue\n");
> > +		goto out_unlock;
> > +	}
> > +
> > +	/*
> > +	 * Defer the command execution and the transition to the LIVE state to
> > +	 * nvmet_wq. This avoids acquiring nvmet locks here.
> > +	 */
> > +	queue->state = NVMET_RDMA_Q_ESTABLISHED;
> > +	queue_work(nvmet_wq, &queue->establish_work);
> > +
> > +out_unlock:
> > +	spin_unlock_irqrestore(&queue->state_lock, flags);
> > +}
> 
> [Severity: Low]
> Does nvmet_rdma_queue_established() need to defer to nvmet_wq when
> queue->rsp_wait_list is empty?
> 
> When no commands are waiting, transitioning directly to NVMET_RDMA_Q_LIVE
> under queue->state_lock executes no commands and takes no nvmet locks, so
> the lock inversion is still avoided.
> 
> Unconditionally queueing establish_work adds a kworker wakeup to every
> queue setup and pushes early capsules off the lockless fast path in
> nvmet_rdma_recv_done().  Because nvmet_wq is shared with blocking work
> like nvmet_file_flush_work(), queue bring-up can also stall under load.

I think the change below will make the suggested improvement [*]. I confirmed
that this change does not re-introduce the deadlock or the lockdep WARN that
this patch addresses.

Said that, I'm not sure if the change should be folded-in. It adds another
branch, and its performance gain does not look big enough: it is only for queue
connections. Unless experts recommend it, I would like to keep this patch in the
current form.


[*] change on top to reflect the Sashiko comment

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index 1f2fb25f299a..1f61a0cfe7b0 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -1735,6 +1735,10 @@ static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
         * Defer the command execution and the transition to the LIVE state to
         * nvmet_wq. This avoids acquiring nvmet locks here.
         */
+       if (list_empty(&queue->rsp_wait_list)) {
+               queue->state = NVMET_RDMA_Q_LIVE;
+               goto out_unlock;
+       }
        queue->state = NVMET_RDMA_Q_ESTABLISHED;
        queue_work(nvmet_wq, &queue->establish_work);

