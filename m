Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.66.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796159318;
	b=rcEjOKYgbwP3/J5r+Sj4a6jd8U1xj2iN/JOjAavufw8bTXCBBwhQVFuRM9boQLcI1bHC
	 4zoQDeYf+QUlsxkwlJIpHHlokVIs710WGBzs9fDrdmSWf0QEmzJYP8dcmZ9FrogXdEzez
	 293oUwd8LUhlBB/tEfv8cLOtfnH5c4qr01QTb+7VjLMdT9AKtG8oFMYYaetyNNpwWaBox
	 USUax8KLVjEbbATl5fxnuVvMn/Uu7hKMnc+k/MdAe2h4cqpvfXR7+ZxeWGBsLdqgAjSxB
	 WHSmvasayU1JO7Tbj1Eml2i62JjYGkYvaetmofqfH2uOwvBje3MlwgRDP17hsb2cQUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159318;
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
	bh=RXUeZbPvvV1DrVjm2o7ORfYjChjQbNtzqrgPolUdsLM=;
	b=T4Oza4D1Ob8C4ekqQ27z+H6NkAqmBqYjQnphZJabfcX08hAD9mTxr23fxYV2jh8b55zT
	 p7BWivgLqqB6wKy/36A8Bn++Ywp3eKBnS6VHOW466shWr1sTyAELwCmylgrgkPF6uPvxB
	 eEU1TOBFEvOcjVWnjRoDu3+ULti2Oj34OVMymEtAU4OogY3OGyZRKbsqOA4ytyFYW8Myx
	 PeEc/HrSk6cAVisJ5alNPB46P6K4CVVL+RIppH6LYjzHROthrOYFztaCgqvuIAAVZ3m6O
	 RoXnP8iSRaZxrI5KxDhfZwJa1NQ/r2jgLX2G49n3+v3SsKQ0ENTY4C17chRiSLUALVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="NG7/EKle";
	arc=fail smtp.remote-ip=52.101.66.51
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012051.outbound.protection.outlook.com [52.101.66.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C3F606A31A;
	Tue,  1 Dec 2026 21:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NG7/EKle
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rXMXIcRZtcT0wjHrNpB/xcBKBADERfuEq7huCgwcNfY/j68o/g5XR2KYAb2g9iggkAzWRv9TSSv6aWAOrkC6/AGzbOFRJoN+aY3UJZOfiMdetZdYZLYQXRZDAxB/6pc59yQq4kXdkMkoiGC/ftk80kMvti0yJwbBASr3CnOvLkaUQ5279TX8571Ll2xLMuORrPXMNgK+/6ocxNqmCgIoAEixM5zQqAf9DsRqoli3fyv7OSs75PeE+BBYVWpwDG3rKYi7ADVFUakStqdiRHNsQw7V9Ee7WqGjoxJO/rz3WV5yKzUOHCtwE516xSWv4d+n71a2vu54ozl+/BsEZrospA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j/X+dSwaiyvI3Qds0SjPEbyAueDvzkV2tuCMJ4IV8WI=;
 b=ruxiHZeqUkvDsqP1rqwWlOCtKSe60zzNTH17qYG2xJAwioA2F2nqn5BR0VpV/dhRcG2FqM+liJnlrlnAB3sNtw7kn0oplqFgK3+vORWQP3BYt0/WExUwUHV2IpPDf+h++ROdWYciDhhBV5UTqFIJm7//51hfS8M76JDxHXTgTmKkBrWK8lwJAKH2fa2k6N1+pob2JjuGyAP0kH1IfjEM31BGOyHlTOOfMjPtbtgf1wyhbCkmi+oGoL5lv4oS2dw2vCGKXCYdWbtN1o+WJVf3HDqWVXUtULRzxqgC4KRBDnl4yn0tXmyKEA8ToQRb6eBBgyVEH+oQ+UH3kwc7Vy8RYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j/X+dSwaiyvI3Qds0SjPEbyAueDvzkV2tuCMJ4IV8WI=;
 b=NG7/EKlepPGZKY2JswyT8Sh8MZQo9qa5v5+UepX7JAjb9W/R+aACyWQ2I3qwda0f78MoBQvunADHmfV8NbTq/KKa4Vt2ApHrHOuxtVJWOTa5oNYQAfC/QjSKHzkvjyOdgahPNYrkS/8R5HxvYJa640+U5/OsM7kslRCoFBoAOx27Z1MKr8z/mJB+jv5KAB8IMJ4451v+qyf2v8f88Gtp1leOsoBMyMTGZo7fC607QLsq3i52ukVv6Rnrh4i9EampHieJpAWD2bCSKckPe1kWr3OnH010cuk8EYN1NsoXK1MRebsyibbFzl5l5lncbMd84o2t1ZWpluGN2UeIFTaOjQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB11913.eurprd04.prod.outlook.com (2603:10a6:20b:6fb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 21:08:35 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:08:35 +0000
Date: Tue, 1 Dec 2026 16:08:28 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lakshay Piplani <lakshay.piplani@nxp.com>,
	linux-i3c@lists.infradead.org, mfd@lists.linux.dev,
	Frank.Li@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>, lee@kernel.org
Subject: Re: [PATCH v23 4/5] i3c: hub: p3h2x4x: Add support for NXP P3H2x4x
 I3C hub functionality
Message-ID: <aw83TKJWGdhFcnNm@lizhi-Precision-Tower-5810>
References: <20261129090506.101213-1-lakshay.piplani@nxp.com>
 <20261129090506.101213-5-lakshay.piplani@nxp.com>
 <sashiko-outbox-239440@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-239440@kernel.org>
X-ClientProxiedBy: PH7PR17CA0072.namprd17.prod.outlook.com
 (2603:10b6:510:325::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB11913:EE_
X-MS-Office365-Filtering-Correlation-Id: cddc44f4-a06b-4978-7c25-08df4fef430f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	X1nHZdynVJCHTD+Q8ESSuc2cZZvTtn3IlMdr0cBqJurb2Zi/bS2Dp9vSETyj6ZkMXnV3R6OoR889qV1x2+X3R5ax5kWEitgSbnUMJFAG3JEYUdUN2oz0e2hw37FPyN7iRFLNfne+IqachQ3ix4INW8s/dK6B1BSGtEPPdhg5NUqu+3JivRnucsMOY0YJRCgdnapfGKPuPzVHfuf/4u+5MKtQgYZhN9zXsHvyzDZUAQ6ppU3M7gP+Jv5/mXFgGs5pwjFzQ0u1YC58yMMebn09Teu9i307dNQ/UHC/mnLh9nnVMynQkv6EMwYu9HegECFT+6t6aBbZ5ID0qQevq64htxhvg7Upl6VB0svZcyQdpiqhpTQrRf8DWfki67dL+pw/NR7nGOT9+PzL7+gJNVbZNd1OxnB26JU/Jhg/HgnuafF5U/iUaltEZr+1ZiyhfnG4rXkkE3RcOPcsD8s5UGl8tOi+xpHBwuoOZi3CuQOwETbFvIFVP3NZdSb5+pUx2fRphaaMqPyKwPwTZgvpqJGFvyVqwpYIWO/0PClMEc6fl9kkj1GaRCyV9poEt3ENA6IuasQstgvvUDYPPU/FlDfeYDK/VhM7ebdzCgnCf03IL/g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?7Vl72wW8x8b3I3dbtAhVz11b6E+goG3+zlkhlb7ST/D9Ibp+0Jn9CZWWny?=
 =?iso-8859-1?Q?H345vvBXr71CKblSRzokNUlAMO+2bjA7DBLxFYI1kTsMsu9sHrdhFP5zSE?=
 =?iso-8859-1?Q?/70J++MMKjTdHP7gEqMeKOm5Kq09/tlFlJqmYR/G1YOPEoplPbfzrpwoG3?=
 =?iso-8859-1?Q?xyuPoDYw6RDynl54nRqlopjAlVVxy0t4OXTjI05HtR3w5B6oXPiUXgiFfe?=
 =?iso-8859-1?Q?zA4jfxWI/Ubn5EppcIlc3o7EJiHMHAacXqYMh01kRIRmTHD6bv0zzicX+M?=
 =?iso-8859-1?Q?VQ/mPww1XEp8wrMKpQ9AaVD9XQqHns/E+nQbS6/GNug2JAYNHt6B7p7VpX?=
 =?iso-8859-1?Q?+8S6DGiH5+fsf3iN5VEDIPsyqhMNSJcpz8BkPV+10PNrgRKf8f8INCNLN2?=
 =?iso-8859-1?Q?RCP5pxdMnVNq9dywIlX6jnODg+vdoNCRXKU+pAd5lsVfJkOptUxlgIM8+A?=
 =?iso-8859-1?Q?+T3xcitYCTBjMPRaHSQcFYOBfgm1sGr1ynt8mfIzBWnpU66F5WL2TIBeS+?=
 =?iso-8859-1?Q?ZoZiS8IIcl/HiJ9PjxojtTM2XiPxqzt86gETSY1rH4ZuyvR2QXrFpoBykU?=
 =?iso-8859-1?Q?a9soz+ZGRAYi6Rnyis29TGQEwB3Bg5sR1yGi9K8M9mdVExK1jinUl2GlAe?=
 =?iso-8859-1?Q?PRpIKPga7+6Bn6p9W3T0TLEmj6y66RRjE9DDEvmw/j3PHQvoanHn9NJaFr?=
 =?iso-8859-1?Q?ytjOSsopWiC0KMsz2mTOsOEquZAhlMqxHpKvoaZZM4SoUYUhU/MTrGmfZr?=
 =?iso-8859-1?Q?yHGwchcRmjNzMqrtjqmQ3mufLrbDPL9f6j310pR/iQB2K0WMSQDr4qupNM?=
 =?iso-8859-1?Q?LBqvxbShPnrOKPO527XsenD50e626lZBdK5m61bPJF5EMjZM9L5e/jW3ud?=
 =?iso-8859-1?Q?skutaXSasN/DfSCNfEkVX5KEP+98Rhv4pZg8W7AAhMB7uttWn3ffJhrNR2?=
 =?iso-8859-1?Q?6XgxtJ7JUhdn/KWnItO4sIhWqHxhwkt4Ulo5eS2nfYWY++dsw28IG5qzHo?=
 =?iso-8859-1?Q?hdtMR2jJDNVrSD5YHXex5rjS3h0JeekHhV9f+l2HZDe5yB4GRmU5O85YPo?=
 =?iso-8859-1?Q?votRT31r3DXnOFPNuPBBXY6Lv9TG8p5SBbi2h3I+LLI5mJZo5aB8CEML3U?=
 =?iso-8859-1?Q?Ph8ya7lXUcztGb/SNzmViXtYi7Pfjq7BDdgsOiuum3KXnAlqdL7mYAkw+/?=
 =?iso-8859-1?Q?oZTf4bCwVb42RTc8Kb6LODx+TdY8keZRo2K65MngXHLRkumqjwAK6JbhjA?=
 =?iso-8859-1?Q?2juxuFF+RHeI6J8c1xek4eobz4n6SkfVkJ/E58ki6Y7yq4Rjyp3z5Re+Gg?=
 =?iso-8859-1?Q?H/aRXvN3PQ/Y6m5J1Xil/EKQw+iTEQIbXAH3JabrOWYXN4i0rFBDNByAEE?=
 =?iso-8859-1?Q?OGN3+AMe+JuOpjqD1S8xHdLenvwezVrXQMNQkLQ5/vDExAmgFjohnT2uaB?=
 =?iso-8859-1?Q?N+Dqzy1duMZWqrb/W4KKrQkZrqQ222Ls4YATiGc8GB17xcCERrsTOpY9i0?=
 =?iso-8859-1?Q?JTCKK0gonMYz/wj0sNOWd5tlGvDaumATuZq08rG+ZX+KLlhDI/LQodP2pP?=
 =?iso-8859-1?Q?EiEwmadlQ9vFw+rnTb4Z/D2iFmF3UMvVohPOUx5XAYvEQx5RLSsnaWHMBj?=
 =?iso-8859-1?Q?7jkiuRxki9sohxId9I60c6hNFPWcZXsfMWIZI4C3y0M7hN+SmcPzjL4Qkb?=
 =?iso-8859-1?Q?hlUPoA6orH+2EhG4pjZMk0NLgG7xSXZ22s+22ROJjP3zlPojI7phcm+2Yr?=
 =?iso-8859-1?Q?MfnnDMpxGtmdV/dDtQsX7U4UQAxUznMNJmx8nvYFfpTp0uRzXRyk+b4CLA?=
 =?iso-8859-1?Q?k8WeCV4CR4EPaWtWbc75qkrhWSf+36lAEiEe0WTgbYZUM9iAy591?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cddc44f4-a06b-4978-7c25-08df4fef430f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:08:35.1568
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mnpJMGlf+immWKvLgI8z0HnwxKAPEkriP65BxHQ/9eJw9SauuQfmC3a+yVENqxCkg9qjRbAiUaYtz1YxuHPaiSvZ6Y5THzQHCV/MdLbBdxLqa6RKi+JijEvOtB3pxRCR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB11913

On Sun, Nov 29, 2026 at 09:15:33AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] i3c: hub: NULL cur_master dereference via sysfs after
>   p3h2x4x_tp_i3c_algo()
> --
>
> commit 9821222e48afd6bb8dc8fb08586bcdb11b5cbe63
> Author: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
>
> i3c: hub: p3h2x4x: Add support for NXP P3H2x4x I3C hub functionality
>
> This commit adds the I3C hub driver for the NXP P3H2x4x multiport hub
> family, registering virtual I3C controllers and I2C/SMBus adapters for
> downstream target ports.
>
> > diff --git a/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c b/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c
> > new file mode 100644
> > index 0000000000000..ef93c577a68ca
> > --- /dev/null
> > +++ b/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c
> [ ... ]
> > +int p3h2x4x_tp_i3c_algo(struct p3h2x4x_i3c_hub_dev *p3h2x4x_hub)
> > +{
> [ ... ]
> > +		/*
> > +		 * The routing lock must be released here: registration runs
> > +		 * CCCs and DAA through the hub callbacks, which take it again.
> > +		 */
> > +		ret = i3c_master_register_fwnode(controller,
> > +						 p3h2x4x_hub->dev,
> > +						 of_fwnode_handle(p3h2x4x_hub->tp_bus[tp].of_node),
> > +						 &i3c_hub_master_ops,
> > +						 false);
>
> [Severity: High]
> Does registering the virtual controller with i3c_hub_master_ops leave
> controller->bus.cur_master NULL and allow a NULL pointer dereference via
> sysfs?
>
> Physical I3C controller drivers call i3c_master_set_info(), which sets
> both master->this and master->bus.cur_master, whereas
> i3c_hub_master_bus_init() only assigns controller->this:
>
> drivers/i3c/hub.c:i3c_hub_master_bus_init() {
> 	...
> 	controller->this = hub->hub_dev->desc;
> 	return 0;
> }
>
> When userspace reads the current_master or hotjoin sysfs attribute on the
> registered virtual bus, current_master_show() and hotjoin_show()
> dereference i3cbus->cur_master without checking for NULL.

Please check this one

Frank

>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261129090506.101213-1-lakshay.piplani@nxp.com?part=4
