Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083959;
	b=fVSeJFF637yKvJPwFyFD4l12zHt7nB3kpyQP4dV3syTPhjRj0oiFkOEKBprx51r0AdXi
	 /zNk6VXtDgqba5S8DN2Bnqb6XukZWWPiVhsrYvqey29+TPx6BPe0C41uzGrxZ0nZrdSXb
	 WX4XKL/U82GcskMObUNiTmZAGNgIM6sQPFrSxmvozO1r67L2XSoR2i8ykSKnAxBuHR/jF
	 Es8fuR4/Z8GH0PPTqdOsS7HmLGNBnHZhVq+IzgBfJcm1VxHmetwlAaxc2jXDxZ4CGFzig
	 Ji7+GhkJClflMfVjqGwGgGXoqyw9KssJ/pLnPa2lm61uUFDY3NbDqihtSWk/NJoQoUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083959;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=J9VdWzVaShgiPlK4R+9tMCvE5+VVbqIvoZIebBBw0AQ=;
	b=elr6RO8kvyYq2HxI4SoWdT19hpl7+ZoxvBo801xAhS8WCrAzk/G2mfYF1/ec7xJTc+iU
	 X4pe2txXzysW9YSGQGv2SEGl3IcUpl9KyIPIqpHD7bVGv5DoPwkujfeTAs3cAy/6aaRsh
	 39RK6decE8mAyplSn4qbYIGcQ9qNapT+09NXBqJVMH5hAaMZ6RInSPAhBQmLsMm3BQ8zx
	 DXX6dxHBm1b4kz8jBvHMU06NhcBuT4doAcuBDp0hHKiNxZc/glNIjqLjL6XYtmbT7le8R
	 CEcjcIebcpdt5aQw5mHdF8mNNnXb4sTw9GrlpOBUD16qHk7owcTolghJ463AQ9lRyWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=EjlTnYPN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.63
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013063.outbound.protection.outlook.com [40.107.159.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DAE606A31A;
	Thu, 24 Dec 2026 03:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=EjlTnYPN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HNUCg81G4O0gpZU5f00LbtMTnsiDcNXzbRD2uFDvFLXHylvuiMRcpsN6B7rZ7l25effK8oKvCPZhbLswuIAjFCqZX5sOJ2n8W7Ch4MmA6DGuD/vh42rorPO8WQY/CUJBeLHCURUw8+SMKO0SQAR+egdh+8vD5fVV13rvQyWY3EdPVvlcvUi7BGJ8iVgXFa2UZdY+CSkFi+lHdiZ/q3DVqNYWRTP26J8AKJ936QyQO2XvDwKwMQvxQ3DPyLNIZ4kp6CFfic/hvjG3Bh/oAu5aZwZiK7BEmKxj7U4s6L4FDJTHN5Jn+c+TPOGZlzzN3dhlKVngNKaOPU+suku63dCUAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J9VdWzVaShgiPlK4R+9tMCvE5+VVbqIvoZIebBBw0AQ=;
 b=cp1FtKc/i/5vLEK2LIi1eWPAp8mAZkv8zmpFvjp9xuZvczPwP3rvvXgBLS/CjXcQYBizGrTQdzeoYMXwfU7ABzLDxQtlFKJz0RWkmg4i3DGsJYP+WQ26E1vk5QeSAPK0zxTTUPCP282GZhbwc/w22ISsPSveOl3IDC1e4nExaOObVEIfw59unwNLY4+JEie2PphmOBI9DE9NMN5q20r+SsRej7PhXoCacdDoVkYqf3+SaeSJmRQn8Hn/m8GYnBmxePqjwrdsHpbyKv0yKQlNtm6IPHSz9dG+0zEQfvxo56aMzCS9Z75szUiRw27sygp0W0OeO6uJ6pbOvMmyHPGwqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J9VdWzVaShgiPlK4R+9tMCvE5+VVbqIvoZIebBBw0AQ=;
 b=EjlTnYPNNFcvJJqWk/5PXrcDIi2o5leteS3ruNDGEHW8a07elDBF+G5Fx5m9w34vvQcrn0uYLJCaIisrmj/826hsRxldYKFmaTjE+7oZpHZA66o+KzLguSEA6MGhygswekERUlbnMwMyzyJwypCJKEsVTz+2sXfjJT19XXpwFJuhurYZpBVXK+LaB4yd695Er6vTh0+GOoh7sOUjt1ci3mnFmeU02TAxYyBt04SxOUFVEAIZ2OFpBJRbxC8jJ5KYYbLjMZkeOVw44Qqq4dMvGpqiFpgemcaOeOhjsjGR6trVoLV5r2/anUkqhtrpKvIQT1UWx1RxKoOnBpqMHGlnDw==
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by AMDPR04MB11620.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 03:45:55 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 03:45:55 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"mfd@lists.linux.dev" <mfd@lists.linux.dev>
CC: "Frank.Li@kernel.org" <Frank.Li@kernel.org>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, "lee@kernel.org" <lee@kernel.org>
Subject: Re: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
Thread-Topic: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
Thread-Index: AQHdk1lHkWnWQV7N60uEGnCdA+wolw==
Date: Thu, 24 Dec 2026 03:45:54 +0000
Message-ID:
 <AS4PR04MB93626AD57DB9343B840A719CFB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-9-lakshay.piplani@nxp.com>
 <sashiko-outbox-276865@kernel.org>
In-Reply-To: <sashiko-outbox-276865@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-24T03:41:49.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9362:EE_|AMDPR04MB11620:EE_
x-ms-publictraffictype: Email
client-request-id: 9b8dc6bd-28bf-4bd2-9867-9929b74f5073
request-id: d04511f2-9319-462f-9dff-08df617069e2
x-ms-office365-filtering-correlation-id: d04511f2-9319-462f-9dff-08df617069e2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|19092799006|18002099003|22082099003|38070700021|10067099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261026121527099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 2vC2Le1QHPB2ZfnbkRhZWaA7BfkoGrkFJSn+I4Ncaj/bOff1yQ14ylKogIKQukBEpcGGdGTYmQwIgjsKsTHnbTIarxFHUzWgE+Q5cRM2uRGx5ICKbvpzxUn5SJ++ZgBAEBKWvZFCf8BkgrXBwjaMf5+suJMDuffC3rFAW+2oNycYc096HzWUgWD+gHQ8fCz5rrDoOUKkzp7CF0OjZ4pB9DtTY888Msd2aEvXjl6vis80LyZTrxHhDIlPh/lQvwVv17fOIJDqi/r5533FxkN2dorTTKW3l88eo7hYXDGntyJXO4ss51G3VEIgaTlogQkAA2BR+XH0q/jsz/53madafYoLFMucf8jvMN2+vTa9Df3ZUo1SAIq2zcDpyoE1qQt/snpsURKy/eVOtdmM6sGOQeOv/7mtY4p+LiswYgQGRtGDxRspLfcMUHh7WamixBFGcmWO1mtIRaGT/YOxfaqeX3RgOprvkrzotenseL5WquCpCyka0f0asdKV2D+YbKcPZoKLhWGf8pO/bM1Qqjx42+K/xm4s76oD3/3e5V8OPS5EQTnKbdp9Kta1+40g9ocVJ6vXEzg9Crh+JPwdds5fGiwJVq2UU7gJlCMZWkJYfthP7svvFcucJytLr7t86R+j07yDJ6LPk/lN8Gu5TqlhDQW9ZffpYSAqCKs0l3A2BPd8CZ916ue2UqJ3Pk+LNhPMi8bQs5Weqjk0hxwuFO61BngBt6u2igoLjXcWs0nNQhU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(19092799006)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026121527099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?vZPL7vpMEX8FBHOvcm2L2qJ0fzoffHY83NA1syHS0H8FyGq6y0tyMOchragj?=
 =?us-ascii?Q?HRUU68eXguxNcowlhQ4sRgPE4AX+ZLD9DmnMthZOyp5LVMsn4/ThdyW0kq3W?=
 =?us-ascii?Q?sCtmgXO4dCDdqeV5ql0MAUT293OPHLQrMn5VsngMEqga4UjVpgo7D9HqFXgf?=
 =?us-ascii?Q?ijlwdCHbH22KRuLN6NK3uC4S7bVlE33fgleJJTsAvxU6tZv80e9SuTuBdLgV?=
 =?us-ascii?Q?55SfrkSJbeA9NzAaQE1FCXio39O3vqWlgTIikfJy98HrfluayFsN16N/pI/r?=
 =?us-ascii?Q?/asJfDuQEYpRCJb1X/0dtiUCc8lW80q38r0ikE3Q1YiZF7tw4mtMbZCvopny?=
 =?us-ascii?Q?y8A93CtB1X4tkjvNGF9q/6FWImJi/2Ejttsstx2lbX0dP9nWMngjfCTsenKH?=
 =?us-ascii?Q?7wFtndruGfQrtkOmWMNYrkpcB/GOQaZOzUvan+BdyqWLZDuCxqlwmb19PkxW?=
 =?us-ascii?Q?s176JR4KSG9X1WFoCWuIZfuraTxvvvts74abyan0Z5vOx9WyjakVXoRDa0yp?=
 =?us-ascii?Q?oV7/bA/YUZm75EZLD+Ne+KyPSIz75fquCMcNw82Br+vBu83ixjOdSvb8rouD?=
 =?us-ascii?Q?ezL6gSIoVQfoKBn+J9zZi80AGl8EOCOCSy1OxF/asD71aftiAy3XKVG13ifk?=
 =?us-ascii?Q?MFrgbcHVrziKKBqv9b6kFvxZLIc7qaOKyh4B4e9W/WCuebF2oaH3CZMc24F5?=
 =?us-ascii?Q?RTwlY0JMjVEf40hB5WldMSgzgvK1kkL3/Q++5+twBN27YpVfC2u0ox40MAAy?=
 =?us-ascii?Q?4rFPnB8rr5wza7JGwdsF9vcZDCjI/9+hgjmc52ppreZbnW/Ue82ok06uwaH5?=
 =?us-ascii?Q?PlgIbHZiXlRbVR/ILleaAnd1l0VfqA2ddxqIvmSEFJPtLYtzln5fU5vA6I0V?=
 =?us-ascii?Q?UC1VIdTJyb4XyyocN29wCflCi8C2Cfb9EroVFBnnE7ZuTgy2+w7aUtjZ3wS3?=
 =?us-ascii?Q?H4amwseJrraN1Nz0kkJpikYWeiDrGHUsxmfa46JYc22NNEjrbrkDCi2XuPBv?=
 =?us-ascii?Q?vI1cqD16ZuvlUpMfjprWcaXDZQmQls1wUb+p/U0ctBn4BxW4Ui7fXKc2jXeR?=
 =?us-ascii?Q?btOhXrbdmTwZmRlZL8/Gsyt74kl6SAk7UXkO8P7hxTajHOrDt6Sf0HJ+PDSp?=
 =?us-ascii?Q?U3eOVgulkUgrIHtYDIbVdhbd4ZwoSBWGnmnWNs2akn4tgACPkRMm1Lrtcyyy?=
 =?us-ascii?Q?EawNvP9UeubCbJFtRYAcXXOJErGaOev9mGMPAPS7R/es/D1AqlTcTTD6YG8c?=
 =?us-ascii?Q?UDdKOC4pxYG6wUPL1HZcIR/da9RnjLcDrKU7XXHzMwuWrPvCrRWJLb969SLo?=
 =?us-ascii?Q?wi7OfLmPKdTGQ6hAi/86nYkns2U1+Adx3ArvtvFchOOT/dqznqS6lfhqTf51?=
 =?us-ascii?Q?bnyBaLxCQhiYS7HCZ339saUZLOuUeLEfd3H2JrmmAORrzIpCbgRsKMIBZYbl?=
 =?us-ascii?Q?6+vifxSkWbYUQjWoXBuuwx0bsXtiI0SHJbrpq0ZOd7MauFX8S7oPQEDfRDTO?=
 =?us-ascii?Q?fx2NzgH3zh5CGS/b70F1u5Zwlus1KEsvWtS7yqTGdrVmUaRb2JWWja6XNHhi?=
 =?us-ascii?Q?4NkL+XK3pdp6/wp0fuK0NaY+wq2XZUsRV/TIWCPGjnP70hjzt+1kzok5sf+i?=
 =?us-ascii?Q?6YaWHLy82jKkBvvhwfmLphtGqJHkKpJeWMfyGXMtA00BsEseUqQ2R1i9R/Kh?=
 =?us-ascii?Q?r+mJOsDdXTiejB3e5DEuL4EBog+kE9D5PQRG26Zh5d8lKilkz1VKmsWDEIyb?=
 =?us-ascii?Q?prpdIvPOkA=3D=3D?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9362.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d04511f2-9319-462f-9dff-08df617069e2
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 03:45:54.9923
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rgbkjfGueqyDvyfBivZxp/b8xnMmV9aeeYF6+kfnDFATqICtoq0PL2i3gM2B426q59EIJ2IWWlenWyVK/VeX5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB11620

> Also, neither p3h2x4x_i3c_ids[] nor p3h2x4x_device_probe_i3c() checks the
> part ID, so any other NXP I3C hub with DCR 0xC2 will bind and receive
> P3H2x4x-specific register accesses.
>
> Could p3h2x4x_i3c_ids[] use I3C_DEVICE() with NXP's manufacturer ID and
> the supported P3H2x4x part IDs instead?
>

P3H2x4x production devices advertise random PIDs (bit 32 is set), so matchi=
ng
against fixed part IDs using I3C_DEVICE() does not work.

I've also verified this behaviour on hardware.

This is why the driver uses DCR-based matching along with a manufacturer ID
check in probe.

Thanks,
Lakshay

NXP Public
