Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.69.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796416261;
	b=5bbiIpYxK9LVuTC56vcmLJPnG5kVKDKaLXpikdEMEx+4dpns5/SJXTBClWlNvt03nRmz
	 ru4AAlO7/C/4/ws6qrqj2U5xDQA0YmZvMyPq96hOQxkQ5M6AyESBSjupmLwj0cbB0ScRO
	 2T4wzR+IyhYGV/62/lq5ezNyt06mRoHcVjDlshbgExa3WBcm0QtFTeByfqy3yL3VfgEPc
	 TMQnxr9wfHMU3qvjgpHaiEY5KO2ZwIsDY/jPMma/X337hjz8MvHlU/GQ78NYCDzzRu9K7
	 i83JJY/9uuMWc0V9HI2+6Ix9Eo/m1v2Vfgz5raVpHTd2x6aP8uXHrymh2+is3loegBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416261;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=t2fAiV0BbaKhCw7G4GS9gH6hJpCcevo/1CsmnCMrE+g=;
	b=on70+7GTXwydx8sGmMw0UTUUv4+mBirPOXw9W5QkwiVc/qvKlDPB7GIO4eThP9HvuQjH
	 5Vi3MaTGiAoR/9EtJZZJlEQqluJfr3kwDZVpiAORSmCM6SKY2DeM48K79JVVM2HtpZ8qN
	 fb0fFzRhy8YL8sD8PqUepkqzlVact7jgcDJnsZfLakSKTK0usJkXn0JTsL+2ugzBTeR8o
	 gqHMdX57LSwDjkdziMjTRukYzw+7sLmruvHEldVvIRTwOsbueO7wU3Y+MlUDRxPpoV9wZ
	 1AVNFAwjprbEicRSkCYoBZ1niMUjlH7kevQTC547/l3awhEOwT0k+HJ3C6QCcVND5nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jXGA5fD9;
	arc=fail smtp.remote-ip=52.101.69.63
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010063.outbound.protection.outlook.com [52.101.69.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACD4606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 20:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACD4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jXGA5fD9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iK7BoK/PY8oeyfhDwfC0clbJ9Uz8UIWC5UAp/KL+NpANfGX4QOHlCIatTnJTKSIshFVk88l8HZLoXg7wkEopl78P2SaIM2joszKNMxmK6/nxM+J40pkiC5SEA345dTRm4gNuVgJJngSKCaY+NyukXR3c59hjfuC0W0b8V+RCfV6sZzXDHJcdfC4Ib6ZquVhQ+zckU7GPXBWN4IfRNweaUqIuqJ6KGkRrnFCJyH8B35uqENtMZV2/UBR27MDF/vTnqP7kknpmE6xHsD1mTCjdlGs6RURJcgStq5mX5gmVb82+A4QrGMqWCfie02KfqGQOjo/U3Pt6D7FQ5CHbU5mjaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZTDD0NL21vjv28fJG6PE8RMDtrrCUCpy/qugqnXoUPg=;
 b=YUD2PB5oePAe88OucYgpZvu90GhIb6HAvXxrX5HuK4obkiF9dHm6P+6yQJsTHRCRMzQdG0JpIPhGAuhNpHuncnvCM4CLm9YqJcr8xwBKL+XiCtW6uQTbMuEG3J+X+Itir2VcUr2MLFw/DM3ZbkhjUugWJOVxC5oAbKrz0b5R5aSj8aTg1LWwA0PYOi1I04RDcwDTp6QwEQ35yyABVoxgoru0BmA0cledr1+xybd33WONbGcERoXkyjIr9p5olsANzMZdDqi+9kPucQ4bYN4IiohQTNC1DINliHKZkyRzt4CDJNvitOFa2sHgU/rmRiXLsI5zAkNAWOm27sxeAJ29pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZTDD0NL21vjv28fJG6PE8RMDtrrCUCpy/qugqnXoUPg=;
 b=jXGA5fD90pXAn1O7fqVs54hqd0dovz4EaTkNYQZk5IUg8X79KFCpUYLvQcWyjQJ3UwyYZ40XaUr5GBoC0DF8CdsndDvf4bkPbZ+3N0MohFvb7Y0bp23CNPSMxe8Aw9wo8yX+pbNnnMCYHo2Zo0D1WYM4in0vHuCXxBSS4ZSt2qJzAKnVte2qfjoaawWkpVih2kJCzJGfbba709cTVuPNos0UxUFqeAEgKP1YR3K8MTXRPtBP8VGq+WaJlKDgaX4l9koK0rAOl8MHnU9RHho7exRcKRUeidpVGaTuscWJewI7jR0Bh0EvQKZdtOzBR4VVb6xM5zN3OcA0gAVjBt3BvA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8698.eurprd04.prod.outlook.com (2603:10a6:20b:43d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 20:30:57 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 20:30:57 +0000
Date: Fri, 4 Dec 2026 15:30:49 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Manikandan Muralidharan <manikandan.m@microchip.com>,
	linux-i3c@lists.infradead.org, Frank.Li@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Subject: Re: [PATCH 2/3] i3c: mipi-i3c-hci: add Microchip quirk to derive SCL
 timings from gclk
Message-ID: <axMi-TTLI-7O6h0l@lizhi-Precision-Tower-5810>
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-3-manikandan.m@microchip.com>
 <sashiko-outbox-249447@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-249447@kernel.org>
X-ClientProxiedBy: PH7PR17CA0059.namprd17.prod.outlook.com
 (2603:10b6:510:325::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: fb99d872-ee96-4fc0-2237-08df52458061
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|19092799006|1800799024|10067099003|56012099006|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261009223027099003|261022105027099003|261009221227099003|261009221727099003|261009220027099003|261026140227099003|261009223327099003|261028144727099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+6tE9SmDuyS2z0318cOBlUNVYzuunw3YwKY4l6BgshVZzWAhOsNkhj1WUyyLk3Y+uMVwN0asmNeq0a5ge9sKOGO+Y3mdyZ3uae9aLTL5SMjLuGyA9rXBp8h/mDl/68REI1lOyyxLfeIkvvEneI9GJkZ8IfQtA5XIuMiRNSVH9tiIDaSbv9TGL89bavOJolE7wqNRdZOryr0q+o3H2XnMPgH081/TciBl5ogxL3jrTZ202n1SWXJdmkz9gzBeqmkmMfcYTzY8q/B1wpWlumuJHtN6Lw47/cXI+LnVyOZ61z3lEm66OkEWqqWktWB2SgPvAeVc2bJUU9w6uxZ2vqZVtjnYXNoXcCoJ4RyGdI5hwldO0WgCW6wl4XErz+YGEhA4L2s9pVbzmQUx9PKZB3JS4KnRyJw41tGj2QW6E6DWlLeoCpFQ5nl4U+IWoAkYMZaF/pqRMEdmYLNgG44By1jDnYlac9gsAOrtGpdz9XST72P0g4V64guKNxH75OaB/Qzr7bRuHrhrQQindkowg3Qb8u8FAjvWLz4dHBqUctlvgRb7FrwgYhPcYPD7T0bPcL+0cXarkwq5Jq+lZYf+dQ8rQl+hYRb4IqGNX1J2Q6yQQEE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(19092799006)(1800799024)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261009221227099003)(261009221727099003)(261009220027099003)(261026140227099003)(261009223327099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?ClfMn9rdK4wbZkFyid8up5sgrZyCvNk0aRnxuZgz5z9BdM60k+RKSQ4aa5?=
 =?iso-8859-1?Q?83xJviyexVGZ1kRFabnTc/cBuwrulbvP9MSeydN6PN4/PpNUHKHHpemjpg?=
 =?iso-8859-1?Q?2ra+a/z9x/1wQ0ds7B5evEFurlHrV5xHjxHBnMxX+zYAJz/F0bxLElNVAt?=
 =?iso-8859-1?Q?ZhnFhkiPPQmFsE7Bbsb0iWsLUXTtNuNcmlbhql1I4nNsHmjOmMkzYa0elq?=
 =?iso-8859-1?Q?TWLWT1EhrJImMVCgm97JVFk2nidW/+dVqEjAQ3c6it1eN8Fx5EWQVMRIOX?=
 =?iso-8859-1?Q?4qJIGR7DoBe308oLYAv5gSz9KwNO7yoCDXMTbgvEHC8xb0jYahDSNBi9Lp?=
 =?iso-8859-1?Q?nUIhToURPTXyV0dbFU6nEMynKSToPbPgMBg+0X70sJHYhGvhVUyYhgBe4F?=
 =?iso-8859-1?Q?B/NQztdEzzY0LD7t+VTlLgCLH6mkrCbHMuyoX3jIXGvHSbARXZK/BmcupU?=
 =?iso-8859-1?Q?e1wwxbCQ+4ZhwukU9yjlrToT5KCZY6FOeQ6hRLVHQpW7MOGwOUB88kPz4g?=
 =?iso-8859-1?Q?k6lr/IxISMv/XF523iQ2qEqrmQrjHJ2nB/eI1L2Y/HkJi3nDK4oV6rHIn9?=
 =?iso-8859-1?Q?npXCY+/SMucL746/1uVC+Z9DvyXpDEqBwuZ2zCfBLv0EU4vRS6iZryYkLT?=
 =?iso-8859-1?Q?aGjAEVy2YEEcf/nisw1nVf2LPtjFRxVoJjq5Nfka7uBcQi5UCJcCQkdWfY?=
 =?iso-8859-1?Q?88OQE9oD9xDJANWwlBx3WIT7wNWWDjikJxc6gCZih/gZ4LzaOavy2KcW36?=
 =?iso-8859-1?Q?WxwWj987R6Lg89kHPI7nI85waDwUTbvlhn14NUGa+xGpehR5kLV8K7lN6e?=
 =?iso-8859-1?Q?vNh29N2jnN7I2uzRYHxzXVho//XZIiAtY/Cl0aTGBzlGO25g2vXwsHdj+9?=
 =?iso-8859-1?Q?NqxAcUHNv2ao+Ji+c9oAXwLcBZa5gE4d6BmvFv8B18jpWFRTuodNmmRgz3?=
 =?iso-8859-1?Q?FdDuF1iBJeIfMMFpfmMB+mrP9QGm61n5isowagYC+caZvR66ML1pN6oGi+?=
 =?iso-8859-1?Q?YRvtSQD8L/b6uBQumVioASFitGg7LRZVlk8sU8mfnZWFQXTq0N9Bm07v4T?=
 =?iso-8859-1?Q?Icv4NVGXb2VaY9ofa6EYQUIMJFko9/DAJXKh8eGmue7LeTMXNLrGtyT6kq?=
 =?iso-8859-1?Q?6uphDMhDCD2jEYF19ABiYbgYIhZ7AQ4VY4RI5jOyUOPAuZ/mahiNcU3p5d?=
 =?iso-8859-1?Q?3x+BhLN+eNEWdSbn6IYkQC3be3NMWzithX4IxYkDQJ2HoINuc24IhAKfbo?=
 =?iso-8859-1?Q?72kJEhIoVSsjLpyyAku8PjxJf2ycZBTfte5f3TUS1H975cAy2qItz+mKiJ?=
 =?iso-8859-1?Q?9bQEzdOdfHhIfmDPBA3OnNtRT0cuJNvU0OsJBviN04NZwx6ilGpM2Ei58T?=
 =?iso-8859-1?Q?CNEu7Xh+ivBXrazwtFS0Dkkh/5GfP6fUYDLHTE090LKhYwHHD4LihihH8J?=
 =?iso-8859-1?Q?GY6UHddeIMLHysadF4kylU0TKRd4w9VYix6TDTWjeibiL6qmtToIIqB95t?=
 =?iso-8859-1?Q?tGPOGl4WQyhjzzChC32El14X4saE1vbz+0bHxfG2G/yd1GV2GX+pTYGV/w?=
 =?iso-8859-1?Q?bLgOCOybMp7ez65azxCMhbHqQZ1VDstdkkkyy6H+WqnyiEx1BPPXuFMsWn?=
 =?iso-8859-1?Q?IWmHAog1f1OFXnpm+GCkXrs/c3YQxKPCm36N8nh5exBOjdtyO2hYF+mnZl?=
 =?iso-8859-1?Q?0Oz7TsqyGrmGBXzCfkGKSiRev0tPYx4Vq1bet1oxWNPZUwOupKx9gwGYHY?=
 =?iso-8859-1?Q?wuzUVvMNjkXChZPwWdgFL0YTRCgmLt8kF/hroaHHb5DoCoUnUEaTtuVeGQ?=
 =?iso-8859-1?Q?glEvS4mNdiUKi+H/7tZanUaj1XEKt4wHJSO3rv0eC6rmMaDzw4TQ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb99d872-ee96-4fc0-2237-08df52458061
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:30:57.0722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xx49s/cylJBLzC1kgR/gmgwVILOQ6YnzrmGuGUkQvs6dzt+s1VHFHGJ3h0B0vq4UaWO8y1Ho3libyufx+W/goENCRgcKZ2tdo26hxT+38Ok/Cnv6gJF7i/PLm+NbNXzn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8698

On Fri, Dec 04, 2026 at 08:57:42AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] i3c: mipi-i3c-hci: missing hci->io->cleanup() on error in
>   i3c_hci_bus_init()
> - [Medium] i3c: mchp_cfg_od_pp_timing() violates FM tBUF/tLOW and
>   truncates slow counts

Please check this one.

Frank

> - [Medium] i3c: mchp_cfg_od_pp_timing() allows SCL counts below DW
>   minimum of 5
> --
>
> commit 99cd11959d0217e78c304d9c0456f9fa47ba3f6c
> Author: Manikandan Muralidharan <manikandan.m@microchip.com>
>
> i3c: mipi-i3c-hci: add Microchip quirk to derive SCL timings from gclk
>
> This commit adds a Microchip-specific quirk and timing helper to compute
> push-pull, open-drain, SDR1..SDR4 extended low count, and bus-free SCL
> timings from the gclk rate and bus SCL rates instead of reusing the AMD
> hardcoded timing quirk on SAMA7D65.
>
> > diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
> > index 23853ca134fbc..bc71871be2f06 100644
> > --- a/drivers/i3c/master/mipi-i3c-hci/core.c
> > +++ b/drivers/i3c/master/mipi-i3c-hci/core.c
> > @@ -183,6 +183,13 @@ static int i3c_hci_bus_init(struct i3c_master_controller *m)
> >  	if (hci->quirks & HCI_QUIRK_RESP_BUF_THLD)
> >  		amd_set_resp_buf_thld(hci);
> >
> > +	/* Configure OD and PP timings once the bus SCL rates are known */
> > +	if (hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING) {
> > +		ret = mchp_cfg_od_pp_timing(hci);
> > +		if (ret)
> > +			return ret;
> > +	}
> > +
>
> [Severity: Medium]
> Should this error path call hci->io->cleanup(hci) before returning, or
> run mchp_cfg_od_pp_timing() before hci->io->init(hci)?
>
> When bus_init() fails, i3c_master_bus_init() skips bus_cleanup(), so a
> failure here (for example if clk_get_rate() returns 0) leaves PIO
> interrupts and queues enabled after probe failure, or active DMA rings
> pointing at freed buffers if DMA mode is ever used with this quirk.
>
> [ ... ]
>
> > diff --git a/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c b/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
> > new file mode 100644
> > index 0000000000000..dff319d6287f5
> > --- /dev/null
> > +++ b/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
>
> [ ... ]
>
> > +#define MCHP_SCL_CNT_MIN		1
> > +#define MCHP_SCL_CNT_MAX		0xff	/* each count field is 8 bits */
> > +
> > +/*
> > + * Cycles for one half of an SCL period.
> > + *
> > + * @core_rate: I3C peripheral (generic) clock rate
> > + * @scl_rate:  target rate for the phase/mode being programmed
> > + * @base:      cycles already used by the opposite half of the period
> > + *
> > + * Returns round_up(core_rate / scl_rate) - base, clamped to a non-zero
> > + * 8-bit count. Shared by the PP low, OD high, and SDR1..4 extended low counts.
> > + */
> > +static u8 mchp_scl_cnt(unsigned long core_rate, unsigned long scl_rate, u8 base)
> > +{
> > +	u32 period = DIV_ROUND_UP(core_rate, scl_rate);
> > +
> > +	if (period <= base)
> > +		return MCHP_SCL_CNT_MIN;
> > +
> > +	return min_t(u32, period - base, MCHP_SCL_CNT_MAX);
> > +}
>
> [Severity: Medium]
> Does the SAMA7D65 I3CC timing block share the DesignWare minimum SCL
> count of 5?
>
> The vendor timing registers match drivers/i3c/master/dw-i3c-master.c
> shifted by 0x160, where SCL_I3C_TIMING_CNT_MIN is 5.  With
> MCHP_SCL_CNT_MIN at 1, a 100 MHz gclk at the default 12.5 MHz I3C SCL
> rate computes hcnt = 4 and lcnt = 4, which can violate that minimum.
>
> If MCHP_SCL_CNT_MIN is raised above 1, mchp_scl_cnt() also needs to
> clamp period - base against MCHP_SCL_CNT_MIN rather than only checking
> period <= base.
>
> [ ... ]
>
> > +	hcnt = clamp_t(u32, DIV_ROUND_UP_ULL((u64)I3C_BUS_THIGH_MIXED_MAX_NS * core_rate,
> > +					     NSEC_PER_SEC) - 1,
> > +		       MCHP_SCL_CNT_MIN, MCHP_SCL_CNT_MAX);
> > +	lcnt = mchp_scl_cnt(core_rate, bus->scl_rate.i3c, hcnt);
> > +	reg_write(HCI_SCL_I3C_PP_TIMING,
> > +		  FIELD_PREP(SCL_I3C_TIMING_HCNT, hcnt) |
> > +		  FIELD_PREP(SCL_I3C_TIMING_LCNT, lcnt));
>
> [ ... ]
>
> > +	/* Open-drain timing, ~50% duty derived from the I2C SCL rate */
> > +	lcnt = mchp_scl_cnt(core_rate, 2 * i2c_rate, 0);
> > +	hcnt = mchp_scl_cnt(core_rate, i2c_rate, lcnt);
> > +	reg_write(HCI_SCL_I3C_OD_TIMING,
> > +		  FIELD_PREP(SCL_I3C_TIMING_HCNT, hcnt) |
> > +		  FIELD_PREP(SCL_I3C_TIMING_LCNT, lcnt));
> > +
> > +	/* Bus-free time matches the open-drain low period */
> > +	reg_write(MCHP_BUS_FREE_TIMING, FIELD_PREP(MCHP_BUS_I3C_MST_FREE, lcnt));
>
> [Severity: Medium]
> Can this open-drain and bus-free timing calculation violate the I2C
> Fast-Mode tLOW/tBUF minimum and silently overclock slower bus modes?
>
> On a mixed bus with a 400 kHz Fast-Mode I2C device, a 50% duty cycle
> gives an open-drain low and bus-free period of 1250 ns (1256 ns at
> 125 MHz gclk).  That is below the 1300 ns I2C Fast-Mode tLOW and
> I3C_BUS_TBUF_MIXED_FM_MIN_NS minimums and can cause I2C bus errors.
>
> At 100 kHz Standard Mode and 125 MHz gclk, mchp_scl_cnt() silently clamps
> both lcnt and hcnt to 0xff (~245 kHz) and writes that 8-bit lcnt to the
> 16-bit MCHP_BUS_I3C_MST_FREE field (2040 ns vs 4700 ns tBUF).
>
> In I3C_BUS_MODE_MIXED_SLOW at 400 kHz and 125 MHz gclk, push-pull lcnt is
> similarly clamped to 0xff (~481 kHz instead of <= 400 kHz).
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261204083449.933526-1-manikandan.m@microchip.com?part=2
>
> --
> linux-i3c mailing list
> linux-i3c@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-i3c
