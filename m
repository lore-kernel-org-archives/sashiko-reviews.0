Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.72.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797612657;
	b=QAlcXAMHn+sjk/q8VwI0Spzgp1yUxgHmMTDX+B2pMuhJkdfXV2cD84zmLbhux9E6LGIt
	 XraqdG/dqfVVcNSp0sXDlPR1qxP6SCd+bPWywSlI9kx6dAUxspChFlwOFM+C8T56UbJGE
	 gm+DQBsdY1MvWAFqN294hDdzBUcyd6EVg8XvRA3jtfI33i1zezZLjnDd0JuCvV3F0vXXw
	 cCzaUqjHOToEDpZn87NjOdwsitFGDG7Eut3CU9CIR88dCk4rzSJ+XIP0tJ6I2NjByBO+L
	 oMoxVPsbbhhq+KwfPwqMRQsv0nN9iY8fsFKx9BSyP8i/hjS+YY9lYuT56wXR4/zk18g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612657;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=t6qrtRk5TxsuCjMezshl2K24JUIJ+Aqlq9OBzM5IMxs=;
	b=E31/UWN0xRTAGGvJIv/bsph/VWrtk5POGyY0X4lVb8xcFLqeOh0vutWEsG/3rxkkIwfT
	 0IpJd/AksdFM+2oh5rW3HVNZph43e3iN13tED/e2HN4MElQtyp90/gqM93g8W+VP/cc19
	 QebXz2cyw0yKRfLx0tYPqV7Pq3OLSuWXogmMUYSHWJhuDbrPQJhSDioGFx1aGkQPJDvCl
	 5mka9cyyDqRE8kf6jKbcis7/887XsI3zP0ak6xKE70urfCde/8nlITnSxGQXYx2UQnQGP
	 j/HigkiMPH3mj9GXG6uXPLst8mV1+GcgmpelEB2pt5n5M9+ReFgqOgPf7XSqROAqCFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=V8nzEpoh;
	arc=fail smtp.remote-ip=52.101.72.51
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013051.outbound.protection.outlook.com [52.101.72.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36916606A681;
	Fri, 18 Dec 2026 16:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36916606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=V8nzEpoh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R9mQ4OEzSYYJCqgR5jEy5j1F95eHTVEXk6+a5tnLdi4Fy0iLx/mNq9U7QJHki9nx4vEvoBQCOtyrOXyeH+MFP4IEaHzfLiiDQ8y4gQ70407N9DmS+Uz9Irk2msKJUhGI+k8x9Oiq9h9UEgXCByuLcDU5ktGR07TewmZhaZmihCGauQ9zIqBn6lpfa+W4913/rup2lLVcYcCZFkuGRuMdHH/uXXM1eQEI2ovKfueBhK/jRgDE2Qgiu/RUMiVD0X0ND2PTpMjlKjtp+muoQeZu03I1qIl1IijvkRTyedhtewLamKrPZfbEySXQ+8oJVdgcnKYCgPxcXzGy/3NoawFLNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QZJYHaTjjwZzoytGX4+e+HTKC/v237FZT5xwbe1JqrI=;
 b=dJdDFA97lVYemZ4VsuJjopxyeGJcBGQJrVTcHCdp70CLSd6zRwMe4grPJ0ZKHz95vVPRXaZONLjXV9tEBxOZz2m07JWEguv9aCrnAtnP1lpZdod6Kmi8WJjlesMxkS2AgV4HRIigV+moqSkx8+xHb4OcznS/19WoCXpnLs80FbemY47LOqfzV3F0l/Qi7NM5/U8ok8mxH5k5+mMOwzefjtcdLFdn0am1CQEyUdNglc4/OSds+Ozd5MGtZm0h4fcYGAnG4v1SBiv917hCy/EjFdgSMR+3BHnF618O5sLpwEr8sfDLSbGg21jnt+1cfMbxwlGSnnLuyl3GThI2rQ2wVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QZJYHaTjjwZzoytGX4+e+HTKC/v237FZT5xwbe1JqrI=;
 b=V8nzEpohr/fPdKL94eRdQfzwVRxP4w+o7UUfOboNNDBdLWt/C6MG8RwiB1rcYd0uO9aAmTEEaIuUZYKB7gQF+4M42Zwy87lfl9YAWVpd7vqwQig5I0oOK5BDnybqHBnyfhXQsZ+QFLDrRzZfgpoZyzfvrNijn0TLJsMfmkbJ0pLOVB0MtkezBTxH0IFrLBrHZk+UCJ6s2lCDvj9B3UUtZuzKJmCHL6ZSTKlnATqYELPs9DvnJImARa+YwFN7rpAgIlRF153WtfV+DzWW2rpW0xMQI5vR8FbFflv9sN5vxWjBS64p/L3trciuLG2Ns9XaPehL7XMDjUJtCVlWM9pZJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU0PR04MB9393.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:50:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:50:53 +0000
Date: Fri, 18 Dec 2026 11:50:46 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lakshay Piplani <lakshay.piplani@nxp.com>,
	linux-i3c@lists.infradead.org, mfd@lists.linux.dev,
	Frank.Li@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>, lee@kernel.org
Subject: Re: [PATCH v24 07/11] i3c: hub: Describe downstream ENTDAA devices
 to the parent
Message-ID: <ayVkZlMFAbiUyIvD@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-8-lakshay.piplani@nxp.com>
 <sashiko-outbox-276866@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-276866@kernel.org>
X-ClientProxiedBy: PH7PR02CA0013.namprd02.prod.outlook.com
 (2603:10b6:510:33d::21) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU0PR04MB9393:EE_
X-MS-PublicTrafficType: Email
client-request-id: cb6197fa-8c40-4dc3-b6bd-a1884663fce9
request-id: 2e592ab5-7a77-4f9d-65a6-08df5d271468
X-MS-Office365-Filtering-Correlation-Id: 2e592ab5-7a77-4f9d-65a6-08df5d271468
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|18002099003|22082099003|10067099003|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261009223027099003|56012099006|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	YeSULSaGXLGF7rFY7oryxHEwfIbW6esf3c00jCoLxC4v2Zj5SUOTabLB2Z2v305W/U98h7cIAQtxOtPIXfSXMU5A7aZ5ppiQB3fWFf7Z1Me+MXHshEUm+6rwbEQ5vd/wxeRj7+gHfApW78gM7KPzPtzwv5IV3zxYiq0YvnLnPeIRO0fOxGB6HG1qvgOVMmK/iEe6TUMGvwj5JShrJqgHBS46vUDRzAieJQ2zaeOE7OZZONprh9jOOJ1JOgmlnlFBVUhCOKZQhMelwN8rlaVpM2UiYnhAQ/1ZwP62rBcpRTvr7SNzcrkwEqYruoJfhoLu0OTaDh7bUG4ifClyiRIHZ8KYbFxys/iGo2LF7J/7fLH6X4AaAj7e2Laz+KER/gua4XPS6//Ws5SXXfN6OfAaT8VWotzR08sZ3rdiySxD/Q/lO0JTtVy8rLyiLTNIMFyasCckLNu3qAYf52132UK73iHslSqs0tli8e8DLqPkyJLhXvhpPdlHfmDWhNusE4mBXRF29MhxgNeabx0voMk01jKCcXZNpgZtLO6+a/MUfHSBZsNDReOwMcqdhKm6y3NnO3QgUfmjhfu8kz2Aki/ssKCfo9ULjTlq0sJOqdIAUI4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261009223027099003)(56012099006)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?ZOaT8U/I4dm9jDbVHKCkIoS5mHtPk8WH86N4VL8pCTxf7ouVmKb6kW4Kgn?=
 =?iso-8859-1?Q?32l19ckD/guhrjVsuOibvtdToN/XZWdc4w2977xh4ixTjS9IYFdPRtwi6C?=
 =?iso-8859-1?Q?gWxY3CWc5smH0udTNhalxLdc7zp/qVS/HxWso3eNelxQfi3lAPLv6fTG7u?=
 =?iso-8859-1?Q?k62EUDqa6lK1bah2+fjaEsmC5Sopg0s+2DWH2LtM29HcEmKvi3060cFkdn?=
 =?iso-8859-1?Q?eozUoLvcTgNY4Qbpk/vb2BlGewOWLImkYsq4RjDSxJUWMCtbHpXxPMcV4y?=
 =?iso-8859-1?Q?GFYXJUBaa8nGLFrtugnLFjyzv2kb9kmDuuuQVDgfzfdzYd6y2ciFv34zgz?=
 =?iso-8859-1?Q?B9upYcjNolQw6jLK4UoJtkkqn3OLBYmxkuHUt2jtbeq+OSxVxz3+W+jsf7?=
 =?iso-8859-1?Q?RCRs3gRcWNgseAwqCiwdM6cqAJrgyPVR+ZNk/8kz9yC4VdgabVujP8S8vF?=
 =?iso-8859-1?Q?Z7T5Vme22w+BXsi+KUwF0olW6+lPkLXYugkfMfvhgKNf7KC6hcX+WGTgRk?=
 =?iso-8859-1?Q?V9Li5HN+K1Irny3mEZkk+5wCE4NhzXXiF3hyr6SzfMiFgJsrfAys89ctvJ?=
 =?iso-8859-1?Q?6zIFmewJUzTv8YNQ/OquNtn4uzqyxXpI9zSotDBIvNgTejFgvlfUnhn9/D?=
 =?iso-8859-1?Q?rQfWhADr8L7qYzwR+CxhHpgARpnKWqXRdunNkiSa1q2z+AHdl8lrnlOh3J?=
 =?iso-8859-1?Q?P3MjL7G+EOp6UCp1gIXjMGpfp5e2neh3t7qvzS9ec3vIQvjXv+s78Fhvk1?=
 =?iso-8859-1?Q?0jhTIi0m14H+AyWgQXmrGsND9yKgtTZo8JCXEphIOa4ciHCEWcSjenvhyp?=
 =?iso-8859-1?Q?pfD5z4YpUxYFv2BV2n19cSQ6LkF2vZg/4rR8Q+RLloH/K+SNk8h6AInE/v?=
 =?iso-8859-1?Q?pscskYhvSdBGt38fj9UPxWvBM60HgvQ5DXupD98Ym+Tg6kpXXzjR/M+GVz?=
 =?iso-8859-1?Q?eD6MSNrovJpDIYp5Rwj55oRMWKvfkJrbjfr5SCR+zJRXSk9phf9PkCkcj0?=
 =?iso-8859-1?Q?g+xuFEcBtDbPS9VZNe8Y3ElL1MEVaX68IvKN80kmwEoON7fBQFitvTeXJb?=
 =?iso-8859-1?Q?Xop6xJhw6+QWjvmMoB+vQnPmy9LTlYq7S9FeAG3oM1VUv+fm/BHy+4j5dU?=
 =?iso-8859-1?Q?23ZfaJ8VppKeV2p6+dC7SoV+pkl0SSS9+JL+ELcxFbxkFVutxCsh3Bewil?=
 =?iso-8859-1?Q?ztxcqJ/Zup63GITYxSA66Bu2SX2Hvp/cp2yD9t5smih9ryxokEFaUQlZhm?=
 =?iso-8859-1?Q?ywIzN2LgNDm8rGZX7k50CQrKsaH8GTcfRluKFyTfJWK/kRBFPtGwEJELOr?=
 =?iso-8859-1?Q?qmLiA4Ynhm8pXMgdKiYc00lacmSmlDtHcMSXiR45eibCpSAJgQFXL4TU0f?=
 =?iso-8859-1?Q?sAZHvZYVVQqr76GmTLhnLnU4AXyob6LpikUzsEZvcHLe0z35yzz2EA3Edp?=
 =?iso-8859-1?Q?d2JGOMAXAatH9cxkS4poVNI5EmviYlGLDf4OFNCs/vVDcVK/BJ148J3omJ?=
 =?iso-8859-1?Q?UT77TyvVkutvRqkUg9MbEZe4TuFp7mlev2UuoHlLiyFbdLSAvYDT5uqBO6?=
 =?iso-8859-1?Q?AZz/rR6RKPqFO11mrkwMl3Z3S2NuJvqyn4lawQcDkVAuD6ALul4gWDam2t?=
 =?iso-8859-1?Q?WX0xUhDhcuAZpgcXuuBgWBGki8gkF1aJyKXM5x645SKg03PPm4CGRqMRfi?=
 =?iso-8859-1?Q?gld5WiLMmYKGlah79XUdKtoNmB+HgJuW3NJP6nmjqDENX9M0DdsSK4OG6K?=
 =?iso-8859-1?Q?LjZtUQneeZNcyQ2XN65dyGgpd3WmrgvprnWzzhyzwhmv/68N9sISaSDK0Q?=
 =?iso-8859-1?Q?802Bqtik48UZZnATDBBYRODbh2nuHOh1Pk3OYyPjAKWoRg7JI2Qg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e592ab5-7a77-4f9d-65a6-08df5d271468
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:50:53.8235
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BviRd21WL1hPg45P1i+BHxEEj4a27RWz87G6uxrrPf0sZ+0mQ3KoEYcXUgt0o8x/CQNzC18/2Y2kw2SkTtv2RJCOwWyAd7+wZ/vwbwN+99hjQv5y9jRNqnnDZw9XA3Ee
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9393

On Fri, Dec 18, 2026 at 07:04:10AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] i3c: hub: ENTDAA boardinfo added to virtual parent on
>   cascaded hubs

You add information at commit message, don't support cascaded hub.

Frank

> - [Low] i3c: hub: rediscovery preferred-address claim contradicts I3C
>   core
> --
>
> commit 538a648e8a49324dfddfcd92e09e7e7f94763d17
> Author: Lakshay Piplani <lakshay.piplani@nxp.com>
>
> i3c: hub: Describe downstream ENTDAA devices to the parent
>
> This commit registers downstream ENTDAA device boardinfo on the parent
> controller during i3c_hub_reserve_parent_addrslots_from_dt() so the parent
> can match the device's PID, apply its requested assigned-address, and
> associate its firmware node on discovery.
>
> > diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
> > index d7b88ef8b654c..dbed88456624b 100644
> > --- a/drivers/i3c/hub.c
> > +++ b/drivers/i3c/hub.c
> > @@ -1350,6 +1350,23 @@ static int i3c_hub_reserve_dt_addr(struct i3c_hub *hub,
>
> [ ... ]
>
> > + * Limitation: a device the parent discovered before the hub was probed is
> > + * already registered without this description. Rediscovering it restores PID
> > + * matching and the preferred address, but not the firmware node, since only
> > + * i3c_master_register_new_i3c_devs() associates one, when it creates the
> > + * device. Probing the hub before the downstream buses are reachable, the
> > + * normal case, avoids this.
>
> [Severity: Low]
> Does rediscovering a pre-existing device actually restore the
> firmware-preferred assigned-address?
>
> In __i3c_master_add_i3c_dev_locked(), i3c_master_attach_i3c_dev() allocates
> newdev->info.dyn_addr from free slots before olddev is detached, so
> old_dyn_addr always differs from newdev->info.dyn_addr:
>
> drivers/i3c/master.c:__i3c_master_add_i3c_dev_locked() {
>     ...
> 	if (old_dyn_addr && old_dyn_addr != newdev->info.dyn_addr)
> 		expected_dyn_addr = old_dyn_addr;
> 	else if (newdev->boardinfo && newdev->boardinfo->init_dyn_addr)
> 		expected_dyn_addr = newdev->boardinfo->init_dyn_addr;
>     ...
> }
>
> Because the first branch always wins on rediscovery, SETNEWDA restores the
> pre-probe dynamic address rather than boardinfo->init_dyn_addr.  The commit
> message makes the same claim.
>
> [ ... ]
>
> > @@ -1401,10 +1418,23 @@ int i3c_hub_reserve_parent_addrslots_from_dt(struct i3c_hub_controller *hubc,
> >
> >  		/*
> >  		 * ENTDAA: the address is a preference, not a commitment, so
> > -		 * the slot stays free and nothing is reserved here.
> > +		 * the slot stays free. Hand the parent the description it
> > +		 * needs to recognize the device it will discover.
> >  		 */
> > -		if (dt_dev.mode == I3C_HUB_DT_ENTDAA)
> > +		if (dt_dev.mode == I3C_HUB_DT_ENTDAA) {
> > +			struct fwnode_handle *fwnode = of_fwnode_handle(child);
> > +
> > +			ret = i3c_master_add_entdaa_boardinfo_locked(parent,
> > +								     fwnode);
> > +			if (ret) {
> > +				dev_err(&parent->dev,
> > +					"%pOF: cannot describe downstream ENTDAA device (%d)\n",
> > +					child, ret);
> > +				break;
> > +			}
> > +
> >  			continue;
> > +		}
>
> [Severity: Medium]
> Does passing hubc->parent to i3c_master_add_entdaa_boardinfo_locked() work
> when hubs are cascaded?
>
> When a child hub sits behind another hub's virtual target-port controller
> (controller->ops == &i3c_hub_master_ops), hubc->parent is that intermediate
> virtual controller rather than the physical root controller.
> i3c_hub_do_daa() forwards discovery up to the physical root controller, and
> i3c_master_attach_boardinfo() only searches boardinfo.i3c on that root
> controller.
>
> As a result, downstream ENTDAA devices behind a nested hub will not get PID
> matching, their requested assigned-address via SETNEWDA, firmware node
> association, or duplicate-PID checking against the root controller.
> Walking up past i3c_hub_master_ops controllers to the physical root
> controller and taking its bus maintenance lock would describe them where
> discovery runs.
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261218065004.3915317-1-lakshay.piplani@nxp.com?part=7
