Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.162.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796159161;
	b=xYQ7EFD/Fxojk1iIDx+ZbeGVTtCMJ+2UqrSPE/ZEECiX8mKHWhuaWxPeE3nDUkCt5FTU
	 mUaVCnr4nUIS8JUgjNHPGNTJRn+qJ7SS1ojjFgFgPS3/XHxs0uYlKj6Y7XlpFk9ZbzmHU
	 wdX0Lgll8Lti9q/bO6e7A2t9+Db4+s7oSlW19U0NQfT33Yn2NOtP5cUuRsRuJ9CKrql0Y
	 4K6Qb4a8bJ7CUHifc5Ri8lbSDV04GTGsnBlnaxBYBneYlCIOBFLhM+5cqG77rjNtsXlrk
	 zK3v3r3zw0lRKxY3QWe/E2jz86BmQelD0krGXuJXTHPMrTvsBWANX7sCMEZ4hl6CEgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159161;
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
	bh=TB1NVYUFUqgiaVfjnG8pUzl5Icnf997drsgSbjuYDhE=;
	b=5f+Lf6TKpQie6wdUwkEjHBHNUmm6fxhiZ/M55pvX8jvtiXsY4fIisj/BI6T1SVs0Hznd
	 f9gzEdBwkVOB+KdOlDYhwgdUM6z2hvc4SHUv/uomOx4qfRnukqwdS51n0waYDRtn+hMxz
	 ZcrOfv87jYBM6dBkOtbKhBmmP85yhAqDrJ7UaEirHRBHV0j41Gt6CB18MrQS0wfrGNvV/
	 67zANixQQppDHteOWKQYbsOLcj8l2az8JM+gwyXe3Vq7Cdsxh0BZx9UyAqqbFayO7VxKk
	 w+CbDPgCGktrLgLWysWX60zz87kJSc+TS6+s3cScYgdPhj5Ucj8A2I/wJrH5n/naVEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=frSFnyw8;
	arc=fail smtp.remote-ip=40.107.162.71
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013071.outbound.protection.outlook.com [40.107.162.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61485606A684;
	Tue,  1 Dec 2026 21:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61485606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=frSFnyw8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fAbFfvFgNkNXg123N0RYj65lNcsrfma4F0gS3zaz/81Ooc6alDzML/N48xjqGjgFgHLJs3yNSmFSKLWfTXx5uRWEmNnK+H68dNV5agi0j6aSUlNaERS/eOVv93/MEfMDEzDcsL6cZTup/rcNzC531wXcwZ3IgQxR5Ji8pwfHfkgqXW9ugau8d97dmF/Ynn/G5nL4oqXNhdH+dTm3+teahHPOc73RxllZ9QGcdZk5aLl4KnX8wguHX+OamF8P6UYpP42PICs6a1XEO7PpKoRfAxfmPUUkQOmw7fP+ukTQiaJyy5ywTbU0LgXId8waQzwmv3oD/avhv1Id48ipinjB4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/wdjh7aaDI6wv2aYaqs92J5lbuR/eW/tCZclAOjbLD8=;
 b=qE4fSG1lBVKKJ8WWh1mHugyGh/pJocJiuWj8iNieSN9qgIrMfirmOxry92RdUJxRlnHvmd986RxTLs9XeKoF94UXTgGJ/ZUGUJ36G3UnU4FRfYade9m9KWwuate4/7dYKYIRqddXAZXRlZxrmxu8aARKS91jYx0HLJ5mREJDEhkuNy5MwIrwEHI9hCjLMkACjXKm9kXPMZYZRMEPq+esOC8FTVyczFo+1SyMOxgP3usBL28jOgVMBePu8FEsS9+1TkQq/E1Rb/HP+iUua809TTmGUqvE+2I6TM+6guYyOQ1ouBrjUNOQLTYbfYtmMslqzWAEUqa8ZyZvPvA7yCxZvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/wdjh7aaDI6wv2aYaqs92J5lbuR/eW/tCZclAOjbLD8=;
 b=frSFnyw8nukdCxUBD8plAt/5e30Orr8QnNL6o7Wkl3fnBaP/9mxDmHanKb2TEXRT6S34WuaBM4TyzvNPlmU3nQKXmO6kWFq2TKeRbkXioypEqOCI709gOVg3k5XLWU+nmw9zbfDIJULU2puHPYWlzyr40xppGFZpI3oqooLreBwU5BNI8tFjx/op0YMZW4BuMlutSRJ70AnjKln5qHAtCemZPC/SjDm66NLIpR4xlFxfTTCWqYPDQiwyZSK5jFJQYVUvX8Rx7qzb1EM/BVlbL+7fA+tr/mGC1YQnzQr1OwdTZIdY6XLeJNYLHhH/81xv717diaSS8hKLcQWC8v/7HQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA6PR04MB483803.eurprd04.prod.outlook.com (2603:10a6:250:55::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 21:05:57 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:05:57 +0000
Date: Tue, 1 Dec 2026 16:05:52 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lakshay Piplani <lakshay.piplani@nxp.com>,
	linux-i3c@lists.infradead.org, mfd@lists.linux.dev,
	Frank.Li@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>, lee@kernel.org
Subject: Re: [PATCH v23 1/5] i3c: hub: Fix downstream address reservations on
 parent bus
Message-ID: <aw82sPk1dEN0eDLl@lizhi-Precision-Tower-5810>
References: <20261129090506.101213-1-lakshay.piplani@nxp.com>
 <20261129090506.101213-2-lakshay.piplani@nxp.com>
 <sashiko-outbox-239458@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-239458@kernel.org>
X-ClientProxiedBy: CPCP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::6)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA6PR04MB483803:EE_
X-MS-Office365-Filtering-Correlation-Id: b7bd4c77-dc9e-41cc-7099-08df4feee504
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|366016|23010399003|4143699003|261009223027099003|261009223327099003|261009221727099003|261009221227099003|261009220027099003|18002099003|22082099003|10067099003|56012099006|5023799004|261028144727099003|261102123227099003|11063799006|261102130727099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	9jpr16ejfaH61Gt4AV2U8kmZioxmvX5+JJndxX/+bOszN5GKQIlxT+nc3Qx9RZbd8l/3BynELyInzN+tRbmQ0v5Tm7dk6RyiTmvj50iKMHcWNK/AmzRe2MnLKGI3RXUQQYW7Za1sp2Ajmc1Fy0+dnRWiYt2BKYql/0K6ZK78L57gDR1Svh+SKs7vQgdMfAR08LXw50sIjYUbC3QFsoZSRGIq4k9OIALxU8DpW+3kCMXLgOK54sIEJhMKMNG0MqOVmWbiAPcRCfQSEMsfb7vdvnsgDSuXddnKvUuzgibhQHStZFwsfMHmKGs49npEtzp82ZDBAAaY9wsx//ACesOZFqCGxUPvn9OB+839Bc2B0VhjKCPsREziHm3FEAgZK48siHz0VxwljlRHJq+s1VAHhFYFM6tz0gSLqij8Oak5TzOVBMAghFtXPu95rahPGYbHyxKjM/IrgibiabUVtHprNbH2glUQX+P9Tr0tFNEj8hfABNkLD8JfHbCRgLx4cvkF8FtKZ66k3p6IsKeluem28fTnSe7OtPperx5OU+nmzkVoHNA8QOhSN9NGa2DPVyqzekw2AE9ZbjP7BrQTbQsjWbFvHhGNoGliMGwxAbDmwkE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(366016)(23010399003)(4143699003)(261009223027099003)(261009223327099003)(261009221727099003)(261009221227099003)(261009220027099003)(18002099003)(22082099003)(10067099003)(56012099006)(5023799004)(261028144727099003)(261102123227099003)(11063799006)(261102130727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?xjwbmwQcCGA6JrWhCO/rhRTPboO8sJNfFAt6+DYRfqh3XQJxGVhfDeWnAG?=
 =?iso-8859-1?Q?KfVhR96P2OxjaSGirlKtwIysxvKiX91ezC2mY8y+bIm9yEu92ffHqd2WgC?=
 =?iso-8859-1?Q?gvnG7c52wEEFNkrAbNEa5NidWwY8NbbX1mD7kwaojtReVQw/0cjtIa5U1B?=
 =?iso-8859-1?Q?yj7OO95mx7pMJF40Z85M7QkfXBcvHJz/jpu9kKXgUMKxYY47ROvV6Dv04b?=
 =?iso-8859-1?Q?onuAiksCBirDp2tj2c07EN0ixoblX9FoSPZ6w/sPlbCBTwFfwbS+ufbG82?=
 =?iso-8859-1?Q?/LrJnNnPn9EErZOAarpCuY7vwTxFHqv/q0Iw8cCeepLYtuN4s7w0BiqUus?=
 =?iso-8859-1?Q?MCpRV/TIlP92lolebudbvHkwPmU2g9xRGDUQjL5M40IxcTIgp9TJCAqIfg?=
 =?iso-8859-1?Q?Kh1Yxc2Waqm8dULNei8dvqHDiveM/Cg3WoNOqgNYgjcy7yLgLg2gEi8FJw?=
 =?iso-8859-1?Q?NaUw/TaGZrp2t4xDItOECjWFCgK8fzBoIxL3nYHRjTS02r9M6xa/zLeBzX?=
 =?iso-8859-1?Q?hsgtYLStZkzdJBZBC/Py7SpxaBLeatn8Xm9YwXEdxDAf5O7rCQpnHHNW+l?=
 =?iso-8859-1?Q?q1rWA7bTlsXawK5FWfLdp0qHP+F8Pj1Xg4K5DFhcnUiZ2IUOU2uYKq7J3T?=
 =?iso-8859-1?Q?vEsLNnuBK5pAAeJ9Cqf86AeBnKnk8907TJqijUTpyhivErwPALt2rhUiYf?=
 =?iso-8859-1?Q?qMWlikNKdVzuhtgvr2MpSULgikef7CQqjkLH4aLAbQLvuP5leGDPN3NUOk?=
 =?iso-8859-1?Q?NTbNNPi38hFYis8F92kv2J694bHYvDxkRRaIeNKWRaTXQv2il8Z1PdlQGK?=
 =?iso-8859-1?Q?ppzroOIU3pqtieSsWGQCpc2TY4XMu9w7TCTU/8DJu1kJ1LPZP4Ud4IH4is?=
 =?iso-8859-1?Q?6sYo9ngIhy4GHavO15mCmIyQFarMBl9j7QpbP8kJG+XYsj4/DGpZBL/HDC?=
 =?iso-8859-1?Q?bns6zonkoHLiQl9Y51b0b/qR/g41pvdUmjv9taQ+1X6yVbhQGB4it9ZePn?=
 =?iso-8859-1?Q?ujlWnehpYzOKQR1Cmc2X6owmiI6pR14FgNgkGj/b0Jc/qRySwOsO4XRHRw?=
 =?iso-8859-1?Q?uanGXfEmSMCJe+UHoWvL7EKE/16WHB0UIkiIy+tofmR42iEdXBydBhVQuV?=
 =?iso-8859-1?Q?KWfQccPKd+Tflrc6HLMdJTomKJCQ/8xKk1CnpNrQ0aQqHsGGA6i5HgJRjI?=
 =?iso-8859-1?Q?N3IiySbHiOftmO7T4VBeqmIdsiWwH+r2ygifcJNUwI7w7ZoP/6tfLnMvvl?=
 =?iso-8859-1?Q?2R7hh0fCiMxLxXKqHeRhJRjy2s6Tzg0mACYJev17PomNAjZLPnTLYMmqds?=
 =?iso-8859-1?Q?Gl0u7jFN6688elQCYVxYVw5hwKZwaVKMz68eqUKtp7LGeWILnB1c4VMt7f?=
 =?iso-8859-1?Q?2aHZXgcLQkW3/N2sq9q1HqM2adlPSkxTUOOT81R/EjQOHtZfNEMWEtCc/H?=
 =?iso-8859-1?Q?0b9p+uqv4DdAYru7/8tqzotygxOKzFp/xHwtGptTf1wZReyYmp+n+0UVni?=
 =?iso-8859-1?Q?9pxEF5mKvImg2BSF+SBzsBIv5OI9OWWV70jpngodgkp/EnhnIyXbKPLA7b?=
 =?iso-8859-1?Q?qh6pntwJg4JnoxNnQaI0HyDep41xrC+LyJYMw/gEsFKAL9+MJZkfTRAHHX?=
 =?iso-8859-1?Q?Uy9+zNEID8oKDnE2gI1H/VlH6mxv3eI8kOgjUzCDaQVW4fwEVaeZpehDi3?=
 =?iso-8859-1?Q?fVlzqHt5zTcJazI2SYd0KBHmIuErbtEgmI8wMp3XX5rL692sYrX/GFzUuc?=
 =?iso-8859-1?Q?4Ay+vKFnU3x9+UzzraBCymmr4nRsUO0tB6HD/P4N4f1y1fZGl0iNDeGAtd?=
 =?iso-8859-1?Q?n1ui2yxDuAyqWgY8oTf1KoL4NN9VrfNtexl7s5uwrsN2x3mjif/J?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7bd4c77-dc9e-41cc-7099-08df4feee504
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:05:57.3756
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3CSiDSlOzuKAlBTBpZbdzYlOMQR6Tb0dP9jldRZZdm5bCcSmsewWgAcIiO1WgZ7waCWgXBes1QiOjiymVGzkn/XpJpYSaPeVtcTqisoedM/16XUrNod5FsjfuF1g0D2T
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB483803

On Sun, Nov 29, 2026 at 09:27:58AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] i3c: hub: downstream ENTDAA devices miss boardinfo and SETNEWDA
>   on parent
> - [Medium] i3c: hub: missing address reservation propagation across
>   stacked hubs
> - [Medium] i3c: hub: missing DT desired-address and error reservation
>   for SETAASA
> - [Medium] i3c: hub: premature parent_desc.info update in
>   i3c_hub_reattach_i3c_dev()
> --
>
> commit 811648d9836d42759991dbf59e7ab462b264a3bb
> Author: Lakshay Piplani <lakshay.piplani@nxp.com>
>
> i3c: hub: Fix downstream address reservations on parent bus
>
> This commit tracks parent bus address reservations per downstream I3C
> device using I3C_ADDR_SLOT_RSVD and marks DT-assigned downstream addresses
> as desired on the parent bus with a new i3c_bus_set_addr_slot_desired()
> helper.
>
> > diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
> > index 5390287680844..c05881895be05 100644
> > --- a/drivers/i3c/hub.c
> > +++ b/drivers/i3c/hub.c
> [ ... ]
> > @@ -164,26 +234,70 @@ static int i3c_hub_attach_i3c_dev(struct i3c_dev_desc *dev)
> >  	data->parent_desc.common.master = parent;
> >  	data->parent_desc.info = dev->info;
> >
> > +	/*
> > +	 * An existing dynamic address stays in use; otherwise the core is about
> > +	 * to apply init_dyn_addr, which for SETAASA is the static address.
> > +	 */
> > +	addr = dev->info.dyn_addr;
> > +	if (!addr && dev->boardinfo)
> > +		addr = dev->boardinfo->init_dyn_addr;
>
> [Severity: Medium]
> In a stacked hub topology, does this skip reserving init_dyn_addr on
> ancestor buses before SETDASA or SETAASA is sent?

We can skip stacked hub topology now.

>
> When i3c_master_early_i3c_dev_add() attaches a static-address device on a
> child hub, dev->info.dyn_addr is still 0 and the target address comes from
> dev->boardinfo->init_dyn_addr.  Because data->parent_desc.boardinfo is
> left NULL, the parent hub's i3c_hub_attach_i3c_dev(&data->parent_desc)
> computes addr == 0 and does not claim the address on the physical root bus
> before the command goes on the wire.  Similarly,
> i3c_hub_reserve_parent_addrslots_from_dt() only marks desired addresses on
> the immediate hubc->parent->bus rather than propagating them up to the
> root parent bus where DAA runs.
>
> > +
> >  	i3c_bus_maintenance_lock(&parent->bus);
> > +	if (addr) {
> > +		ret = i3c_hub_claim_parent_addr(parent, addr);
> > +		if (ret) {
> > +			i3c_bus_maintenance_unlock(&parent->bus);
> > +			dev_err(&controller->dev,
> > +				"address 0x%02x is already in use on the parent bus\n",
> > +				addr);
> > +			goto err_free_data;
> > +		}
> > +	}
> > +
> >  	ret = i3c_master_attach_i3c_dev_controller_locked(&data->parent_desc);
> > -	i3c_bus_maintenance_unlock(&parent->bus);
> >  	if (ret) {
> > -		mutex_destroy(&data->parent_desc.ibi_lock);
> > -		kfree(data);
> > -		return ret;
> > +		/* Nothing was sent yet, so the address is still unused. */
> > +		if (addr)
> > +			i3c_hub_release_parent_addr(parent, addr);

DT reserved address should happen at scan dts, not at add dev phase. So
needn't release reserved util i3c bus driver remove/unbind.

> > +		i3c_bus_maintenance_unlock(&parent->bus);
> > +		goto err_free_data;
> >  	}
>
> [Severity: Medium]
> If attaching or reattaching a SETAASA device fails during
> i3c_master_early_i3c_dev_add(), is it safe to release addr on parent->bus?
>
> i3c_master_bus_init() still broadcasts SETAASA on the virtual controller's
> port, so the target hardware will adopt its static address as its dynamic
> address on the shared physical bus.  i3c_master_early_i3c_dev_add() marks
> boardinfo->static_addr as I3C_ADDR_SLOT_RSVD on the virtual controller's
> master->bus for that reason, but releasing it here (or in
> i3c_hub_detach_i3c_dev() when reattach fails) leaves the slot free on
> parent->bus for parent DAA to hand to another device.
>
> Also, in i3c_hub_reserve_parent_addrslots_from_dt(), SETAASA devices in DT
> typically omit assigned-address because i3c_master_add_i3c_boardinfo()
> sets init_dyn_addr from static_addr (reg[0]), so skipping child nodes
> without assigned-address leaves SETAASA static addresses unmarked on
> parent->bus before earlier ports run DAA.
>
> [ ... ]
> > @@ -209,6 +323,32 @@ static int i3c_hub_reattach_i3c_dev(struct i3c_dev_desc *dev,
> >  	 */
> >  	i3c_bus_maintenance_lock(&parent->bus);
> >  	data->parent_desc.info = dev->info;
> > +
> > +	new_addr = dev->info.dyn_addr;
> > +	if (new_addr != data->parent_addr) {
> > +		if (new_addr)
> > +			claim_ret = i3c_hub_claim_parent_addr(parent, new_addr);
> > +
> > +		if (claim_ret) {
> > +			/*
> > +			 * The device already answers at new_addr, which is in
> > +			 * use on the parent bus. Keep the reservation of the
> > +			 * old address and report the conflict.
> > +			 */
> > +			dev_err(&parent->dev,
> > +				"downstream device %llx moved to in-use parent address 0x%02x (%d)\n",
> > +				dev->info.pid, new_addr, claim_ret);
> > +			i3c_bus_maintenance_unlock(&parent->bus);
> > +
> > +			return claim_ret;
> > +		}
> > +
> > +		/* Release the old address after reserving the new one. */
> > +		if (data->parent_addr)
> > +			i3c_hub_release_parent_addr(parent, data->parent_addr);
> > +		data->parent_addr = new_addr;
> > +	}
> > +
> >  	ret = i3c_master_reattach_i3c_dev_controller_locked(&data->parent_desc,
> >  							    old_dyn_addr);
> >  	i3c_bus_maintenance_unlock(&parent->bus);
>
> [Severity: Medium]
> Does updating data->parent_desc.info before i3c_hub_claim_parent_addr()
> corrupt the parent controller's device state when claiming new_addr fails?
>
> When i3c_hub_claim_parent_addr() returns -EBUSY, the parent controller is
> never reattached to new_addr, yet data->parent_desc.info.dyn_addr has
> already been overwritten with new_addr.  When the caller unwinds via
> i3c_hub_detach_i3c_dev(), i3c_master_detach_i3c_dev_controller_locked()
> passes data->parent_desc with new_addr to parent->ops->detach_i3c_dev(),
> which in drivers keyed by dev->info.dyn_addr (such as
> adi_i3c_master_detach_i3c_dev()) detaches the existing parent-bus device
> at new_addr in hardware instead of the failed device's old address.
> Likewise, if i3c_master_reattach_i3c_dev_controller_locked() fails,
> data->parent_desc.info and data->parent_addr are not rolled back.
>
> [ ... ]
> > @@ -780,6 +937,13 @@ EXPORT_SYMBOL_GPL(i3c_hub_init);
> >   * would also require tracking ownership of these reservations and releasing
> >   * them when a hub is removed.
> >   *
> > + * Downstream devices with static addresses are configured by their
> > + * virtual controllers using the corresponding Device Tree entries.
> > + * ENTDAA discovery and boardinfo matching are handled by the parent
> > + * controller to simplify address management. For ENTDAA-only devices,
> > + * marking an address as desired keeps it unavailable during the first
> > + * pass of the parent address allocator.
> > + *
> >   * Return: 0 on success, or a negative error code.
> >   */
> >  int i3c_hub_reserve_parent_addrslots_from_dt(struct i3c_hub_controller *hubc,
> > @@ -816,9 +980,8 @@ int i3c_hub_reserve_parent_addrslots_from_dt(struct i3c_hub_controller *hubc,
> >  		status = i3c_bus_get_addr_slot_status(&parent->bus,
> >  						      assigned_addr);
> >  		if (status == I3C_ADDR_SLOT_FREE)
> > -			i3c_bus_set_addr_slot_status(&parent->bus,
> > -						     assigned_addr,
> > -						     I3C_ADDR_SLOT_I3C_DEV);
> > +			i3c_bus_set_addr_slot_desired(&parent->bus,
> > +						      assigned_addr);
> >  		i3c_bus_maintenance_unlock(&parent->bus);
> >  	}
> >  	return 0;
>
> [Severity: High]
> How does the parent controller match boardinfo or assign assigned_addr for
> downstream ENTDAA devices?
>
> fwnode_populate_i3c_bus() populates the target-port DT child nodes onto
> the virtual hub controller's boardinfo.i3c list, not parent->boardinfo.i3c.
> When i3c_hub_do_daa() calls i3c_master_do_daa(parent), the parent address
> allocator skips assigned_addr during pass 1 because it is marked
> I3C_ADDR_SLOT_EXT_DESIRED and hands the device a temporary address, after
> which __i3c_master_add_i3c_dev_locked(parent, ...) looks up boardinfo via
> i3c_master_attach_boardinfo():
>
> drivers/i3c/master.c:i3c_master_attach_boardinfo() {
> 	struct i3c_master_controller *master = i3cdev->common.master;
> 	struct i3c_dev_boardinfo *i3cboardinfo;
>
> 	list_for_each_entry(i3cboardinfo, &master->boardinfo.i3c, node) {
>     ...
> }
>
> Because master is parent, i3c_master_attach_boardinfo() never sees the
> virtual controller's boardinfo list.  newdev->boardinfo remains NULL, so
> __i3c_master_add_i3c_dev_locked() never issues SETNEWDA to switch the
> device to assigned_addr and registers the device on the parent bus without
> its DT node.

This is problem.

Frank

>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261129090506.101213-1-lakshay.piplani@nxp.com?part=1
