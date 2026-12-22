Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915539;
	b=rcRSPFxTdR02Bd84QtVypyludyNxurOPTXTjdzzf2SJ2KSebg4QuG6z4S5ViQi+cOFRy
	 c5vluMyynDEzetTNNuXWvVEy+Q1rO384v32Ef2p+jzZRdDErVzTT/xUKAcS3grww7Fhwd
	 9f1hnm4Tfz5PkUaP2TriDNvzGg3rVKgFFhYHpDU3ehvNG6zQCAKRHf6M513d2GF1BxxHV
	 0E61wAv1syang6wFiiLRfQhNYYYV4jiXpCY392A7T16KYs8AAvhYZrvnsZQaVINLO3key
	 b0et8eELRtTisl+bI7Nx5KjAVCY+TcgQIXwSA8b4ZMrFIRPUNf7nPksUupYYXHrc14g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915539;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uSQlBukjSe+wJJdeBGRIPZtTAtCDqHsbosSMidpDtOo=;
	b=zxJcnYYpD9o47ldwpePbIDyBbJs9wQgbPc2swwDrPC//HLsxTVYZvsBLplbwIVokf2yk
	 QyuLK/5rvkM22h9fhVJIFj0sEfJOqJFiQ5HbBcXGyzMrzHx4BJNKl50XeD2ahoH36eHmP
	 j3rDC/F/f5TyDXtVOz/aYoRcLmUZfVlVSTpln/3gUqAMJ0jDsKjdzADfKHCUtuF5OgRrQ
	 tOLvmOmfsTmKghNblie17h60Lr/PLL4+b5gVRPWZfEHhL8yNh8PfcIhqn0uWYHpJgaLGM
	 sebxd8dSI/yPSlcDPdeMR0BUSIduRBzjoY9vN8rfA7e8C8y54eVFYLagbpweZr0k2oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=I6lH8C3n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.8
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011008.outbound.protection.outlook.com [52.101.52.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FC1606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 04:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=I6lH8C3n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P+6aZkLJ5wW9/zqbo9i9AcWqqoW8nc4iR72YxtD8uvrWXDvzbI12HlJ+r3AqQesR5YOHe8kOAn1b2SK+TnNr3rhilS4arn0rcMErnzNbqqvxNdttdCHqZCPoU0zKCHvJf7WCNxGzPJ3MRieS8/iCsy8PkB4cdHqneZ2Lj9tg6e/wy2jpYLGy4KdEaCW/kvVhLs9OoY83Jz1qvZiQCDcjDnjgI1VvSZ5QcqeAH9f7I6UQ8BhZOf/no7s4lojB3P4ratXGW6j3BNMxDF8HGwbcRuNAKoPCjUNnHfGuQdAVl5sZVBjEHNBrwmqCAwI8o87WWoay0CojicLDXyZRN+kWew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uSQlBukjSe+wJJdeBGRIPZtTAtCDqHsbosSMidpDtOo=;
 b=CTSQE/raxo9+vUwnTTtuZWz5+avjUhlfupwpATQjsCQdhrWigbpwxO4/2u7v40LMvwt2Pov+uVPmN+n+ah6nb0FP74dB3n6KUHt+SxrHxbvfqaajPHaUV65Mpjw0p6Azpm4sWbXAhMmpdvVThuMmohWVZR1sPMPdIUK1EiM6r10g52hGYSaxcuijwkjLOXpWYkiWg/KCQdQK0JZH5oyslSuQoWw+ZvF8tPqtadJyYo9RKL8sItS2vjIlqkLXb2dA7BHq58JzmhejX0rOnNXN3H6E5EAMybMwcyOySjPoTzjIjDtNTqziYD38acQZQ6+Rq82kAbXqXWWBHLPJCE4xsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uSQlBukjSe+wJJdeBGRIPZtTAtCDqHsbosSMidpDtOo=;
 b=I6lH8C3nTIpma0O6nFDWDEFZYJcqYK2/BwaKR2Sad6E878uNWfVPnHI2AoHnlw5I3yE1sAUCU2jtFCFoXE7R1lrC/X/IwthzcN3rJOxQBRLkyH1r6Sm8wrrNijJ40ZMi2TrBVXS5AGdMPJyV0PECAjaAiD78oGmdZnpj9htLR17ASWjJjChnwDgYjYrrGZF2D4MVeufXtwDH69h0iL0/JcFEuW1x+5PqnySqW4l0ddQT7raHuBT6vUlGQQSiJFD2ahWHuD/l339phaREF2Y+LILdtf3YjEcM1RQGC0tqrUNS/AOA/fUcQXVgEzskmTyO7NfQo17/Ymu+1mIxbAqGvg==
Received: from SA1PR11MB8280.namprd11.prod.outlook.com (2603:10b6:806:25d::21)
 by CH3PR11MB8434.namprd11.prod.outlook.com (2603:10b6:610:176::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 04:58:55 +0000
Received: from SA1PR11MB8280.namprd11.prod.outlook.com
 ([fe80::cdde:8d34:980c:776e]) by SA1PR11MB8280.namprd11.prod.outlook.com
 ([fe80::cdde:8d34:980c:776e%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:58:55 +0000
From: <Shravan.Chippa@microchip.com>
To: <conor@kernel.org>, <sashiko-reviews@lists.linux.dev>
CC: <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>,
	<PARTHA.MITRA@microchip.com>, <Praveen.Kumar@microchip.com>
Subject: RE: [PATCH v2 2/2] dts: riscv: microchip: add initial DT for Motor
 Control Kit
Thread-Topic: [PATCH v2 2/2] dts: riscv: microchip: add initial DT for Motor
 Control Kit
Thread-Index: AQHdkRJXE978nn6wOkemtSJM/jCdibdn69yAgACTf4A=
Date: Tue, 22 Dec 2026 04:58:55 +0000
Message-ID:
 <SA1PR11MB828012FA357441D4017F26538158A@SA1PR11MB8280.namprd11.prod.outlook.com>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
 <20261221060409.1448973-3-shravan.chippa@microchip.com>
 <sashiko-outbox-281010@kernel.org>
 <20261221-huntsman-dropkick-64f003b2070f@spud>
In-Reply-To: <20261221-huntsman-dropkick-64f003b2070f@spud>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB8280:EE_|CH3PR11MB8434:EE_
x-ms-office365-filtering-correlation-id: 8c0cc2d4-3eaf-499c-32cd-08df5fe847df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|11063799006|4143699003|3023799007|18002099003|22082099003|261028144727099003|261026121527099003|261009223027099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 zbNEnXlRIqzLXkYC/7V0XJvzXKEmQPwDe4r7lno7H0R6hyk0Hb3uwlIcOletac/xDanpqQDdV5YjYjvYlbx3tuzjG8ik08vHA3TTmniZzTXbM6woYR8leaei1y+SylgP8OsyD6xw99FWpRbR6e5O/iXLUKo0s+K6Zu0BEAdFRTANVs5zlI0b8PbbR7mBiFJyds3o9ZexCOki7VEBBzQICGYDPBTSANM0kB5qYVuMXEVLe2Y3uknoDsmbDJ0RrxKcDwVUqYm4nnnWL87dGHhy/Gf+YUwBYsmVAT5Ssm8owaCT/byMPvJKyF0tcNrH/MI2C7yy1nygRVt0Y1s5/MP8XsEdOkBTED3zxuFPgG/jhIYUPJDBNnB9H8v/xWHCaA5uSjHYPaXjbfL3SswgHudqfOVxCvjnqWHsj1ddH/auad3W732inZwizVCtsMeJzdvvyL+fHEae189Q03DOnKmcxmPsFdNnEPvQrZ2+h1W+z74HAi07/PDI6b6Qm6Q2rg2JmqO7TN2Cj20Cx8b0VDHABzKoTaxObkArNIu2jkveC+sjL/ZCb6Xqp+fmPM2GHy24d3MjCoR2fTyKTMssV3wA84KxEl/N9aW+VdxUPzzpB++PhDx/7FJy2WzcboSpC6ZJDZRh/zYsDfQ8iqhkKGfOdNAGm83bsqm6sSfrSrhlGHM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR11MB8280.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?lA5gDeGacNw7OaCnDr1SDEkMvvodLidOHpnMntzBZApjtXyh67HVpNyWlhu2?=
 =?us-ascii?Q?HjL/IdOZlhRs8LPQAV9UoyBh6OeGyFGTIXm8F+JcedePjwFlvZZqL/0JHmDI?=
 =?us-ascii?Q?85t2633fyFjKoAFhevIYFSOSup4XefoOF1dD1W/by9xECFJmbsRSI0LCpz0A?=
 =?us-ascii?Q?tdo4IjLv9LS0i6EZUJylub2If6AXxCPxDrg9Q03/Zw1nCepUF7tRe5oE+stl?=
 =?us-ascii?Q?kigg/NSjzZibfUV1k0mkEI7Ghe5TGMdANup3keg/PswTsabbRls9WFrGNW8P?=
 =?us-ascii?Q?55c0KBOr360vuIdl1rGQOLBnt1MrlDgzmNOy3RxPHXx6DR+ary9G3PcVFtVA?=
 =?us-ascii?Q?TNd/KHBWfVj+28eH6cB3Kgmo77XCqbH1sT3Z8QlQPQb4wIPizskAznSP5Qxe?=
 =?us-ascii?Q?zeygdOo2nQgSaRWHkJ7Kp/uXTmDG3xgxPtOwuyxpY12VjkICPWu1F0uDjUSD?=
 =?us-ascii?Q?JLij0SNXr0pDbqhfgDVgtrToHT8CR3t5+0GmGxpcyofhOVDDSYhbqCdwSq0z?=
 =?us-ascii?Q?JZbKJw0SF9cc2w5i3wf79M+JttwqapaS7xSzLNF62LhGCtfiSFmem/v72mOD?=
 =?us-ascii?Q?ki+vSP18K/UA45oEokvCmKKotPknuX1MdUx92YBnXw+82p8aEPoke653lrG+?=
 =?us-ascii?Q?1f461ptX/4eIxn2AW8pPY3JZUjNM6Nw3hVFTUSwzlGFS9v+e+0sqU97tDyjv?=
 =?us-ascii?Q?1SBKk2LT09M5sBT/x/kAZMQnUcv0k+VeAR/6xv7wPhQRBMOP1DpdZzEeoxma?=
 =?us-ascii?Q?VMUwjbm8GjrujjhaNYVuT3KtXMOlf2AlCvqfF7cRCGhZEHOYmGSVGYS1YnjP?=
 =?us-ascii?Q?Ffk2eUJSxKerQkeSr0CtrfLWqenOIJktJqnbEeczjuVHrUtANDdwxlSUtD+d?=
 =?us-ascii?Q?VV9jC8ZhR1g7xCWgXL1GBQQEtsAMxz7UYGru2+Nchc7acetn7OP+8whjdGut?=
 =?us-ascii?Q?g6dgs7ymcsBWkcQTzyGJYj92drAGtvukU7z/gCTnUrF5XLL9BOuKFBDivW+E?=
 =?us-ascii?Q?uH5CadwVGWoKGCCtHQtW0VFnOOVmcwuCvpr5q9EhdsLNYvWWRhgfEadxtJJA?=
 =?us-ascii?Q?GBQ8btbO5c5fZ4YPP6nRkipbHosJLX+ewS5x6agHUzyw+VYdEJXo4y9MoX/O?=
 =?us-ascii?Q?2EiSXlTJYhqG4R09D1k1Y6oszR5wBrgEcej07670OLC2QYzIJRLQdXplPGKH?=
 =?us-ascii?Q?D28qgrlleaeumCAJQTbfdGDNtE7Mcx38aJEoHV+j+JZSSCuVTAEu4ny8VXZP?=
 =?us-ascii?Q?AoLa7BYvmIDYqdjqh9IaCfCjpZO8ZfpUP3Y+2OfbpKlIhkajmT9byOOZmfuP?=
 =?us-ascii?Q?3iC7YaOF+Pqy4O7xiT7VLsFMh0196IsWJ34q8vVyOhLOo8p0kC2cahqHbWrw?=
 =?us-ascii?Q?PZg43/OMqcnBXN4SKL5enQrZxi7/WklPHq2LH7V2vF4K8w0cf7pdUj833CWT?=
 =?us-ascii?Q?/aZOXTjr1z9FvgHrEKoWe/xe2Sx4w2CWagh1QU+DbieHXcSkf4fbb+0SE/XZ?=
 =?us-ascii?Q?VWOA5S7/I47/K9xrgmLwb4DDa7P+cA9a2q710OkOQkajWyzNeaD3CjBYb9xx?=
 =?us-ascii?Q?kJJCAmQs6OGeRsfmZ4XWTD0cVqo634zJNS4UPMi+0G9Cxwde0eRHXyWeSnnN?=
 =?us-ascii?Q?PKj/4vqWxslMICd7SmYwH6WMLVyCyVllT3DkDWVLF/U8u6RnhlHSf+iGMPyv?=
 =?us-ascii?Q?awyCQEOCuG/bN5YidtmWBuc51oOCxGc0KWl4kae04U75QdbeyG3Bzy/UYhJg?=
 =?us-ascii?Q?usMTBJNJrQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB8280.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c0cc2d4-3eaf-499c-32cd-08df5fe847df
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 04:58:55.2690
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zI3JCGX4HTMXBWpM2wRdUPME0ZZno9WsKnZv7xnSPiIUcF1RMdU6e5LGlyx06EgAZuO9d8FiNZ+gzjPh2ZUP2mCPY5LtBuvQ3rtJQpCcdlY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8434

Hi,

> -----Original Message-----
> From: Conor Dooley <conor@kernel.org>
> Sent: Tuesday, December 22, 2026 1:38 AM
> To: sashiko-reviews@lists.linux.dev
> Cc: shravan Chippa - I35088 <Shravan.Chippa@microchip.com>;
> devicetree@vger.kernel.org; robh@kernel.org; conor+dt@kernel.org
> Subject: Re: [PATCH v2 2/2] dts: riscv: microchip: add initial DT for Mot=
or
> Control Kit
>=20
> On Mon, Dec 21, 2026 at 06:12:58AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [High] riscv: dts: microchip: syscontroller references flash under
> >   disabled QSPI
> > - [Low] riscv: dts: microchip: redundant status okay and root
> >   address/size cells
> > - [Low] riscv: dts: microchip: out-of-order phandle override and node
> >   properties
> > --
> >
> > commit 4f34eeaa780cbc981e57ea62dc98b77ceb08a03d
> > Author: Shravan Chippa <shravan.chippa@microchip.com>
> >
> > dts: riscv: microchip: add initial DT for Motor Control Kit
> >
> > This commit adds initial Devicetree sources for the Microchip
> > PolarFire SoC Motor Control Kit (mpfs-motor-control-kit.dts) and its
> > MPFS095 SoM (mpfs095-som.dtsi), and wires the new DTB into the
> microchip Makefile.
> >
> > > diff --git
> > > a/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
> > > b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
> > > new file mode 100644
> > > index 0000000000000..239cf7b1d36e8
> > > --- /dev/null
> > > +++ b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
> > > @@ -0,0 +1,65 @@
> >
> > [ ... ]
> >
> > > +/ {
> > > +	#address-cells =3D <2>;
> > > +	#size-cells =3D <2>;
> >
> > [Severity: Low]
> > Are #address-cells and #size-cells redundant here since mpfs.dtsi
> > already sets both to <2> on the root node?  The new eeprom@51 node in
> > mpfs095-som.dtsi also sets status =3D "okay", which can be omitted
> > because status defaults to "okay" per dts-coding-style.rst.
> >
> > [ ... ]
> >
> > > diff --git a/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
> > > b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
> > > new file mode 100644
> > > index 0000000000000..25066561b5402
> > > --- /dev/null
> > > +++ b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
> > > @@ -0,0 +1,112 @@
> >
> > [ ... ]
> >
> > > +&usb {
> > > +	status =3D "okay";
> > > +	dr_mode =3D "otg";
> > > +};
> > > +
> > > +&rtc {
> > > +	status =3D "okay";
> > > +};
> >
> > [Severity: Low]
> > Should &usb be moved after &rtc, &syscontroller, and &syscontroller_qsp=
i?
> > Its current placement matches neither alphabetical order nor mpfs.dtsi
> > order, where rtc precedes usb.
> >
> > In addition, status =3D "okay" precedes dr_mode here and clock-frequenc=
y
> > in
> > &i2c0 instead of appearing last before child nodes, and sys_ctrl_flash
> > below places reg =3D <0> after the spi-* properties instead of right
> > after compatible, contrary to dts-coding-style.rst.
> >
> > > +&syscontroller {
> > > +	microchip,bitstream-flash =3D <&sys_ctrl_flash>; };
> > > +
> > > +&syscontroller_qspi {
> > > +	status =3D "disabled";
> > > +
> > > +	sys_ctrl_flash: flash@0 { // W25Q64JWSSIQ
> > > +		compatible =3D "jedec,spi-nor";
> > > +		spi-max-frequency =3D <20000000>;
> > > +		spi-rx-bus-width =3D <1>;
> > > +		reg =3D <0>;
> > > +	};
> > > +};
> >
> > [Severity: High]
> > Does pointing microchip,bitstream-flash at sys_ctrl_flash while
> > &syscontroller_qspi is disabled break mpfs-sys-controller probing on
> > this board?
>=20
> Why is it disabled anyway?
> Only engineering sample kits are like this, because the read or write (I =
forget
> which) path from the MSS is non-functional due to an erratum.
>=20
> I would have expected motor control kits to be using production silicon?
>=20

I will try to remove status =3D "disabled" in V3
And need to resolve three more comments from sashiko-bot@kernel.org


Thanks,
Shravan

> >
> > syscontroller is enabled by default in mpfs.dtsi and
> > mpfs-motor-control-kit.dts leaves &syscontroller_qspi disabled, so no
> > MTD device is ever registered for sys_ctrl_flash.
> >
> > During boot, mpfs_sys_controller_probe() calls
> > of_get_mtd_device_by_node() on that phandle, which always returns
> > -EPROBE_DEFER with no registered MTD device.  This permanently defers
> > probe before mailbox setup and prevents mpfs-rng, mpfs-generic-service,
> and mpfs-auto-update from registering.
> >
> > Either &syscontroller_qspi needs status =3D "okay" if the flash is
> > accessible (as in mpfs-icicle-kit-prod.dts), or
> > microchip,bitstream-flash should be omitted while &syscontroller_qspi s=
tays
> disabled.
> >
> > --
> > Sashiko AI review *
> > https://sashiko.dev/#/patchset/20261221060409.1448973-1-
> shravan.chippa
> > @microchip.com?part=3D2
