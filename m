Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124453;
	b=lQByNYq2pk/S/RBLFz1t472TltIOCx1XSLlsMP8Zx+KiPAM5EpwNZ0smikzvr8QJAKJy
	 /BjzkDj/g7zLI9jWYvvM/FcCo49+vH7SLx6j0ObV2XKHtn3GwWLMlF7r6UdJP9DckP1mv
	 cw3lk4A6hxH1/wn8fpPW65rSKesC1SvBcZ6Tgme560HhD1gD0cWvKW9g8MjBUG+R1E3eJ
	 3N1pKXCFhTlU/YAHSx/tk8Nr6Np2pzpkRZxFpOQM1AF/N1YgMZ9HP67WfrstLQEqQLOxw
	 rL3r/fr5hcpYsJj5pyGej9MVThIa126OqLlM01Ep0z9GcjCE+OFCNwRja7eqJFByBDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124453;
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
	bh=8cuZjCetrh40gsiPjjt0RBpu31vres1gkD4Bqd/FjkU=;
	b=Ystwy9TB1VOHPAXpl6rTaLpZCo+OD4ICnqHVA25Lg4W6uIfx1VOxJe/cRYo/oCEerOsa
	 lkyCXPX8RrjCErFBwx3DGWudw5jppDevRK/rnfHKUQxz3THUXXWG5b3mPOo2vw/bQdcO3
	 bEn1NAYso75GfafPWxzeBV+5/9MpKfMW+jIwLYn5qLJahuRyK3/7imZEWtn9OfYQMNY7u
	 HuYJ2LJzBQ5J3UIpWwlDaCy30zl3fPr7bX8pH/acK/cCyYFeuq74kzasGLDfjclZ2DXPK
	 ot4eYFOMQ3/DorNeDUUsT7IO/JeNUAbf2rLDKEtktz8U3krdIwljnfjLinXabS0wSTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tk9Kgveu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013020.outbound.protection.outlook.com [40.107.162.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8F4606A31A;
	Tue,  1 Dec 2026 11:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA8F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tk9Kgveu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EAqxDSP9XOC7Dd9vs2o2BHwVzFVL0SsqAeXClAJ3KUdGsQ7R8/TWKoNU+D/jZsjrxnFsZHqCLzbDsN2ZEdT3UBlFWGnl7vW8e2APmT4fWfxdXzCpy04+dp9TC3cRQ2eaIpMheHvGH8Gtm6L/zBAEajUAoD6/92kj5nB1XDm1sliOTHJp2zZPNOOnC6oiBybTgVRoi/bt328cZB+RoLQSXu6/3iHiqf+RYgNfdOxFJcsCUKthuVwnYS28bcf4LOF0quvL6T/uX65H1m5YSQR3cHl0N1QlHSynGiXg0zA3euEnjuFxT3mvyPdOv2wutTBXJgOl7NSq4JliLaGqgfGlfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8cuZjCetrh40gsiPjjt0RBpu31vres1gkD4Bqd/FjkU=;
 b=NO5kkDr0rHzYfu52nuFoxkwalX5hYTTw0lgGkU+mq0Odu5CjHfPWF2B2I1+su1L/s3mipihGM9SOEhbmpgDpnBj1CSCgUx1oGUlbY8Rkh6YV/0SPgTv77/liJQVSNpa9EJw/1EKgQLT4NIeHf+y+n3M+uuSqLIUcgpcoDeWLwARw4sOyWPOJN0KoUOWSPqjwFttIPSxfMehoEu97bsh8xI707YI5SLEpAAKvKnQbj0k1rFeY0P7lwOdmqsLt6HFIjV1fCVVwzsxbBWtkDOp4zqkMLJFqecAxQ75oYjQwlL93O8vyWrFMIe6HBMA2QLiTKQW2LfFdOC6mDfq9ZKS+6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8cuZjCetrh40gsiPjjt0RBpu31vres1gkD4Bqd/FjkU=;
 b=tk9Kgveu2CWGxZciJ6B7kYCNIYSi1kK+ywOwVwnO/PGH6B3h/iGzpOT9UBJ69G4wpB0nicjyqUw7ZPSjJAOE7WN9tKNaJUu9ozrv7yP7LpF6Ir39SaHSm2BTCA5uVxvRb9fbYBQK59Fmz3YC+ydSJBZSXQGzHWTRWgxZhueTWIbjrJTXvUxXy5DjnHx9sWyjSUN281xkRy6C5dTewaA0fgyi6olhT/w7aMGfy+pbWieP3+xMxv8kWTnxSXVjfkRrkAJjllk3Sgs2m+/fdIqeBdLOWkFbaqq0OXFKr5VQsI2pQxuHM0MAyouGe52ynnuEIqInhoiyLnXTnX8IAnRI8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PAWPR04MB9717.eurprd04.prod.outlook.com (2603:10a6:102:380::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 11:27:29 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:27:29 +0000
Date: Tue, 1 Dec 2026 19:24:19 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Peng Fan <peng.fan@linux.dev>,
	mfd@lists.linux.dev
Subject: Re: [PATCH 2/2] mfd: Convert to subsys_i2c_driver()
Message-ID: <aw6uY6YBlFS8ttGQ@nxa18884-linux-1.ap.freescale.net>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
 <20261201-add-i2c-subsys-mfd-v1-2-e7b1db408abf@nxp.com>
 <sashiko-outbox-243011@kernel.org>
 <20261201104432.GF90630@joneslee-mac.roam.internal>
 <20261201104501.GG90630@joneslee-mac.roam.internal>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201104501.GG90630@joneslee-mac.roam.internal>
X-ClientProxiedBy: SI3PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:297::11) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PAWPR04MB9717:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c8f22d5-6c1f-48d6-4a2c-08df4f9e1536
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|19092799006|10067099003|56012099006|11063799006|261022105027099003|261026140227099003|261028144727099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	+lLQtPnU1r7C2IQUDASBFcygu2O2S5hThWjUlp1vGwRa5agRwuDyNBve4fYdX8UeULEcdxoXHyNproVNBXTnfdAO6pcO5oqCDOtDZn8ZNw1grKstr9yYgEK+cGht+6FX+FITxrVJEAq3jEdurxOjoTzweLQVrhZGY0UjA263ZxdMTM0v7VD0hoks8de219TiI5kiyqjJ55yp4DQLUZAI2WiLQase+68QGR+JnPKjPFSfomuvrqrtZfGjIStTYbW/41IIoeGr/J2LTmlt99b3lI8uukdi5KSTFU7+QM2hRGAnTGmfP9Fb5L4SqbaBIK1XSF5csQCYTI18wNdF5L/r3dOpGCGOK8KUVITMWmERdJvTduIkJTs9Cj5ARKTfteplx46Yf3oMxq6oJo0Ykxd2PB5ACiNiT3itD+qM4EcqqfniusBbvHR7LUTsKdtarRPtI76VS6DZ5b/9mJkPEtc8wg8U7K984JIS5NDbZf1mZD/iRXAgVFuaRrmha6Cqd0yK/hvWzs+8tGtQK2rwjTKLRPPV8RsviTEtZg3fpJ7UB/ZapJ6ZYh8dyl9WakPZjqNtRPrzjmRjfp3lr/+KnITmklxXHbim+dTBa847x03uY92yNT0LgydlKy+BuO3vqW09A6J8ZkHpIZBRuwdtt/AT8o7W47tVm93/WfGcJSnYfhM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(19092799006)(10067099003)(56012099006)(11063799006)(261022105027099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rjeIUJr8sSpwVm/9+JS/IO6jT0oiZr1c8LrG5rnoT0x5ZF7+P30MC3kqJXwb?=
 =?us-ascii?Q?1UZ3mwWGjiESVO19oEsjr0VMnzHv/MnGLLw7XhDGDI2SKAFghIS7QczilDs4?=
 =?us-ascii?Q?PwYhptAUb1g/eLunP+oKaQNDDmk7mZtYo97goxZ0Qaz1zLcNHgr/aILv1UYo?=
 =?us-ascii?Q?Q7yXjRIqVnvaKNFF0uICS9t5rJ9A5kVDle4DVh2wRqGEnAhxZA2hyK8MhLNY?=
 =?us-ascii?Q?w5C8F2kLCXMsgXpEca46k9QNv595zJ16ZSvcP2Jt6jQ6kK5hvLfvt40kk+nv?=
 =?us-ascii?Q?spYVf68XWVuZ1Yc2xf3HT5uEHeY+gc5H+hK7+Oqek2Nr+sGvm8tMm9AHuRP8?=
 =?us-ascii?Q?JrRw9AGFyLAYk+nRN3H6aWkCCo4zuixZ12wn7EyfJec/JtdowHq5ZC/Ldmqh?=
 =?us-ascii?Q?1c9EEhamtib9mFwMhyih6wBPqSpZ9t+kASg66cd6NVcYbo4GRlib9g35xoKr?=
 =?us-ascii?Q?CZIPd8wvKuurXZYEw0o4wPZ+bsg3BHgEeoU6Qlr9oZHRbXGYifMEzfjmOntx?=
 =?us-ascii?Q?7PVmgOUCHDYbqEwBQBXSQTgtE6aLpLB6KOIWVI4OInepaS3dXOE1olraT/mQ?=
 =?us-ascii?Q?3TnimtaAjvMLUG+5XpIge0PUpqbjRsUoP1LXf/CCAz9ciAozWqIoBmjh4Nnk?=
 =?us-ascii?Q?fxb90vNJcoPKh4foJg+YRDNJag7Xp9eUHmL9MzWx0CGI3jbN9QJ0qvsjDC87?=
 =?us-ascii?Q?oqVff0v4lZgAcAEAqLLTp9z3NEmgzhloxVM6zwV3k3n5ir2g0UmaCPM10ymn?=
 =?us-ascii?Q?bsEWuYkJiAPryx/t5is0caXUJ+51f5N4krQ27XXdFpUhpDthFZRFQSNiUDdC?=
 =?us-ascii?Q?Yu/B0+u+m8bTG7WNFuy5GUAJfJch9B/ARFmM7HE9W0+mXZ8Jhdt6pnsZvSG4?=
 =?us-ascii?Q?50JyKsPe2qmuxFUKWmLRe34+kIZw6WaNAfCy+e2KFd5noqNu2mZXc9uj4mgd?=
 =?us-ascii?Q?5Uuf4XE5YLI7Cin+K/PXumyk9bjT/hvaKrWWPwR6SkT95k1VG2+E6eePPAnf?=
 =?us-ascii?Q?ZFRXMZwOuWPuo+ljdZQFAF60g1pXJX2nvlMpJGTYjHbXAXMHxXVPTo1n2O8y?=
 =?us-ascii?Q?CO0kkHOvFQU9V939NoYI1OhVSAbADowavrbX7uBSUKuOx5e2D0rmEb6mpHG7?=
 =?us-ascii?Q?wBTSUG61IGotMU2TcOZgIjxE40chakq9ZSz8IEds8Cmt+Tnf9kTuOIdMx4hN?=
 =?us-ascii?Q?Yf3a2LlrviZ4/v8iAygxjP/qe4ffwe+aLzUG4JNISdhMoNjC80srPJtgpoQ6?=
 =?us-ascii?Q?kYijdPzfjAYdyoOrp70mF0/tyL/gQbVhuCo8iarkm3teQGPXRZ+jxJQotm63?=
 =?us-ascii?Q?cwXypvDbiYdiw+xZpzKdoS/1yki7xjEoXHMil4+50K10rqtLfaQDYSHkkGvc?=
 =?us-ascii?Q?ioivgcXiXxIZFdAA5mOMhLCcm2L5W3Kt0kAjZ6uYvQFTkOTxn0CbQAnPFnTt?=
 =?us-ascii?Q?XeYXNtLOWitnKdUIbNuawhWUoum02ND3Zjnv4eRE0wJUTLd2JCUYUs5ju/q5?=
 =?us-ascii?Q?QvSmnTeYsgYrOZzPweqjiGQtWBTfBN4nkpv3O7NhxmOijZHIW0zjFWyhWJ64?=
 =?us-ascii?Q?ebW6rk74rzkV5l7DimC2EaYaCF3Ip/uF0ITnO44FPvWNv5a7tsVsHs7UBWdR?=
 =?us-ascii?Q?Fh747Zq6TVbpDhAbTxJNeiWRB7EZIF+cJeadN1AZfyNorLjz30C/HwedTsFV?=
 =?us-ascii?Q?jpvVbvVGkeCjBC3vr9Ekl2WYk9KP/OOh0KIcczVa54hnR+W8e1JEjLwQ0bfN?=
 =?us-ascii?Q?81LrnYwjxyluKaW7s1GpkrAySzE1SVnMbsu1vaopqikn26ucRliB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c8f22d5-6c1f-48d6-4a2c-08df4f9e1536
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:27:29.2696
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cZj6ggrMOM9IcVMfAnScuG03EFOnErnmir1zbE5PIRVz9+zDhNt8x+Zr49eauEiv5egkRXn0jE4543R/6734Vpq/Dxdy05WAsHJVguI5CjbrhwKjsfApk5Y+EfLpz5zy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9717

On Tue, Dec 01, 2026 at 10:45:01AM +0000, Lee Jones wrote:
>On Tue, 01 Dec 2026, Lee Jones wrote:
>
>> On Tue, 01 Dec 2026, sashiko-bot@kernel.org wrote:
>> 
>> > Thank you for your contribution! Sashiko AI review found 1 potential
>> > issue to consider:
>> > - [Low] mfd: exit-less drivers converted to subsys_i2c_driver()
>> 
>> Please review, explain or fix the Sashiko review(s).
>> 
>> If this is a set, this request includes the other patches too.
>
>Also, you should include the authors / heavy contributors as well.

I use 'b4 prep --auto-to-cc' to collect the To and Cc list, so
maintainers and reviewers listed in MAINTAINERS are already copied.

If need to Cc authors and heavy contributors. I need write a script to
filter out patches to get heavy contributors (:

Thanks
Peng

>
>-- 
>Lee Jones
>
>
