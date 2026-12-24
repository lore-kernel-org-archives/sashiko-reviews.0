Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798089249;
	b=1eBvsHRpAwBYMNn3t2vnluL5wJb6cDgaeD2mOszBkLhpwKLEfwDvEIiJblMKF/FxcQvF
	 jRQmFUjdZo8D39pdZsAXaNK1g/iPVbNHhzNqBLkIc/tkD/kbiTwaae4fZyvn2mi6r6I/s
	 vIfwUMNteTi2kiMSfL8PGH/MrsIq5ACN8lTNIRG2Kj1oizK3v5Rx5RWQ8Itm8WGiazkX2
	 JXPgmhLcUTWpVjORQ9iy2x9UtkrykQxUc4LZmYlIFizmV88engCIqPxPPOL+lNmAi+JqE
	 OWWpMXauFJiHsdmdyRcqxMQKMDMQfhfr9T7G/Dj9kPPMgx0ZVMc/aOHchHgsHvBS9ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089249;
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
	bh=ar154wYtUGJ69nXfI6JOeNaq4v6NG2BKQDZpE0JdkNk=;
	b=zh/UTrnFxV8NWvlZrl/zpZ/yUSsYzhiTmzAw4xq0fZaKpmTPgNOnwWOQl0iSP2NUOBKz
	 tsDUfiKPgHO5vuPJbaft+hKPkXNe4syqx+4SqAd31xsHasT6U2qxmKzFg5Kx7WP0q4zSw
	 jmWIvkW+MN9hBCMfrnd4UdqSMrXzyu2Ql7kZIiN98jNKm8578PKUWOpoMSRYekOTeQZk1
	 MctO/FFZwkiO3nSW6J8CDclqKgja92BjYIwYGezjMhl1snqHw/QkIgBsk5f42/bFxVSMG
	 Nj52Rw63zFQbYvfxZATq6bOs0IfK55gAx5sLH3u0Vr1M5RAuuzqFXWUpYxk9grO6iwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ahvb0PqJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.68
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010068.outbound.protection.outlook.com [52.101.69.68])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA56606A31A;
	Thu, 24 Dec 2026 05:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ahvb0PqJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xhAaV5lH7YlmCxuEG2KdEwAr7juIs4gAS8VNoiBOB900LvFFV7nfsImh9eXvok9srGwbLtB1LiO4eByMKsTGXdl6BJwYoBr0jJ0kYk0CXV9ws/u35yz6Jbo97qhAtye6bf02mqpFrEWhdpXsf84GGResMT0T6zUg2PYAeuQgnN9BlvudFygwg+0S2SEVHeTBTl7xBgYyo5fgGjJYCWrDX/9Z5RV2/apWcBb4jEZc+fQMpInvH7S7T0DYXsCG6c1/r9/PxhmpaDuffWS32AtQ/SPYcbg+Wn+1PtY78mlj5CFjvAyHQbRFeqwCff9BGR5pIFdoJaff5OANjxbntwZPNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ar154wYtUGJ69nXfI6JOeNaq4v6NG2BKQDZpE0JdkNk=;
 b=KKqfGzpe1v8uwbcHXhYZg2KnIxp7+D8z+YXbfQYuFc1tk/VPHj0FwnPXD++vnJOyhgEA8gfXRx0/SAVuUgH2ucBoxUe+YDJGm/7YJlfSzgz8pYJ6LaOra4P76TQpXmaJXQNwtA+Q0C1VBxP5CK6fv6seHsuiapn12c4IkAup505uak8GGqrdDM4eupZ5j4A1pInWPlYL2BDh0X8MBhjKS04uT5Sx+ihS87AHvlN98U9lfxmHIm/U+zNyYFpiP5RMT5tVB0v+2YI5T7EupSlf3jWsTHwBheCpwx4UzOqSasUwz6oVjwM451dkAthy8i58fNrKpCu9xnSyynSMpog0eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ar154wYtUGJ69nXfI6JOeNaq4v6NG2BKQDZpE0JdkNk=;
 b=Ahvb0PqJEQlWK7idY6UmFZF9gcFuVrPZNK22kOFgwC487ysu808W9PicFuKGZ4pBfAFopvbh1PGan/m0wbNqSxXajIFaDkQo4aFWohf9gdY2EywWRMBKpFs2lu6/j5IIBiqOb2LT0JUW23FSDbf0epK80OS3AGUYZUypBwEgYXp95v46hy7Ie+CsVRUSGyiUorwd5jPEAq8tEtchHFNWuCV/ZO2t/RocyyT4TyaApyiIuS/ay0vvOYWbeRysVncZXgPY2FWlA54eE250FLlw+xf/jGutu3I0OobD7972YJP9p13/TFbk+Q9hd3TbojnPdch+MsejbatBhIlq1uC9SQ==
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by VI2PR04MB11146.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 05:14:05 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 05:14:05 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: "Frank Li (OSS)" <frank.li@oss.nxp.com>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>
CC: "linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"mfd@lists.linux.dev" <mfd@lists.linux.dev>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>,
	"lee@kernel.org" <lee@kernel.org>
Subject: RE: [PATCH v24 11/11] i3c: hub: p3h2x4x: Add SMBus slave mode support
Thread-Topic: [PATCH v24 11/11] i3c: hub: p3h2x4x: Add SMBus slave mode
 support
Thread-Index: AQHdjxAeIGPNbdGgPEWds0lMi3rksrdrrG0A
Date: Thu, 24 Dec 2026 05:14:05 +0000
Message-ID:
 <AS4PR04MB936213BC1C300696EABE8363FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-12-lakshay.piplani@nxp.com>
 <sashiko-outbox-276894@kernel.org>
 <ayVkskqgHugGkQF2@lizhi-Precision-Tower-5810>
In-Reply-To: <ayVkskqgHugGkQF2@lizhi-Precision-Tower-5810>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-24T05:12:02.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9362:EE_|VI2PR04MB11146:EE_
x-ms-publictraffictype: Email
client-request-id: 4fb9a63c-b6e9-4f64-803f-69a36aec81e7
request-id: 692108aa-7c94-466b-32ab-08df617cbb10
x-ms-office365-filtering-correlation-id: 692108aa-7c94-466b-32ab-08df617cbb10
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|19092799006|1800799024|376014|261223233116899003|38070700021|4143699003|11063799006|18002099003|22082099003|10067099003|261009223027099003|261022115727099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|56012099006;
x-microsoft-antispam-message-info:
 E48UcXDH66L8W9mq+2L8zo+kLnCawOIZ54H6zVWwgYtB9/L4jdEa9zc0DtvoDgt6RJVx5+lmDEb2YwboJ9DYjhIhQKXeWNUhlncKuYxOs0znzLinsS7Vu2Hotah1bkO3Zp8YfHyPGBUWAQazZOiF+DdRydvS1UK0mXd65qtP8nXiRMj0wLkHOJRu08CA2Cvmn77jtAPu++Tk9kjvCzzlzFXSRosQdCSuMLt2TxV7imTD8NYzof+ZV61e8xnd55F3IOCmiOlatmmso3apAyDv0PCB+qppT/MaVGKiuxuyjLb4TpGJhCjVEEu2tmRYnlX+cvofB8abZ2X3DR7bKPYVgFEpXU5TcxBzBhrasJ2rl6jDXxqXNFvlQ8mPVTDvRtnUfGb6X57cBIxHuL7EhPP3I6lrvzIL8s3THuDoXupIfVB0+Ykmugj+UQjkJbQWltc/TJ/9cqjINVsmFa9BdgXuaX6Vij8FQh74175CSBSX6W4XBKCcdrh+aSQAuxYgvk2KGAs6gZP5SYK9dsS+hnhCFT/hkm7Q6y8vSWjMuQEBFDNLRb4l6QhDAgpcqVb3EE5Tzej0mDdQsx4oY3dsPXLQU/lZthX1IT4GTRfBVbqJaS5BO2Q8qX53qO/kqZCH4Cw+s2dT9akjrNlbNC99cy2KAH8teXkOuc+2mjbe4E/2khEVKX7Q4yET7iNFl5uKgrG1
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(19092799006)(1800799024)(376014)(261223233116899003)(38070700021)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022115727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?6lwwexMkouM+F9zZhLZLiw9p7bPZ7JZZnj80heFZfmzVxqzrfgbEJ1c+lgsZ?=
 =?us-ascii?Q?+0JwD+oPhdIFgQeRLa+Ku94t2HF+/DC4ie0vaEGQCTjAJ5U3S31Ci1P0eHWo?=
 =?us-ascii?Q?J9zCQnqalWuzG80spIXa5jaiEZwiacX6uq6Ra4iCmdusRFxy6/K/TP/mNZr0?=
 =?us-ascii?Q?1nQ/y850JzBoKHs16e6rQdpKLNqNVnZANxZYJ72OxezC3/EQ3CGAqdVP6m7Z?=
 =?us-ascii?Q?Nfw+SnpK334ta996/HzbsdtOV2PjIdvPwMx4XIwKBY415wI22mZXMNygY92q?=
 =?us-ascii?Q?PLa4rqvIdGULexMnRgredlEN1yumR1vrFOfJhpbA18bGpjQVZyzymcp9hlTp?=
 =?us-ascii?Q?rAGwGIVxhXrzw6zYHyq7Ooiqau+fb97UeT2UuVULqlZ8nNikmMXqnQnrXc+q?=
 =?us-ascii?Q?M2fWmfjaFqhH7jA5gSz2V4JMFkyDX3JcIyKnpLfrLtnQQ3UMDE2JNhKH8mwx?=
 =?us-ascii?Q?X89a2Qs3CaZETsCrOyYgJ/IwQNVk9L4NWrBD15xOcCZblPamjqog3e+9hMJv?=
 =?us-ascii?Q?S3hhQiVx2QV7dy0i39YhVwEAmP6vQpaFwxgWD/V2o357ApVUEAt3Joj53X2D?=
 =?us-ascii?Q?7ses7ppfVYkMGck+/k8WDgTaFHYai4VBsuZUhGR5mNakcH+oJXB+OngSsIrd?=
 =?us-ascii?Q?ZD7wl97mhg3gDKCuElvYBUK9vbQfRPNLqLiDuLyPnvic2LNXIzMvCZ+W0KE1?=
 =?us-ascii?Q?p+suy/valCs16GuIlDXbb0ecxGTUCaLZ+OD8LnaeAeuYAeB1o4R5XgUDOfo/?=
 =?us-ascii?Q?YVd++ZUfZxrCEGONdilhbEZiyjH/yFbrbPRIDxXwRs7uJpDZyskOt9uAP1+b?=
 =?us-ascii?Q?iAR40J4iCs+yXb88/pxfEUYCeZhEfdp5rH/JLEaIxvIPSTfDHhoHJ73bo8N+?=
 =?us-ascii?Q?dMtL6ICAcE6L38vUqCKBOfwbV4iVJ18bFbp3279MxsmXjP/QgW1wRMY1uUkx?=
 =?us-ascii?Q?xOAhkntgwTotUVYOBhsNcCs6Jzej7YDie8a6GXFixaS1wOHYc5OMfd8PswPj?=
 =?us-ascii?Q?Wld/91so/xenlEob+1GJ+ky540ZtKLQDbxsooWnRgVwUMPawMc7ix0Sz74eF?=
 =?us-ascii?Q?iCdBXVC/v5sCjoUEZPkyYCGcwKqEm3rkEykqwtu+UMzCCJf5XComybd94nHW?=
 =?us-ascii?Q?bONfDflKB0jsFeSYjhHzrouvwoac9MUyz9bJdEcpjLKVSbqgvdgoGfp9pBW0?=
 =?us-ascii?Q?0f21sy55CqENrfL1pgT0qUsFYiHsFS7rVxe6tVsYBQUWy4gRAedSbIoZn/Ox?=
 =?us-ascii?Q?QbkbQixc7ghZsgSF9jqGRA2o3lGjCjrF3wU+HXqelsBj6zQMCsmUr7AQUZ8M?=
 =?us-ascii?Q?2XoMJPVUlT99hIIOHnOcFeQdrsaX0v8yuer8RhfPXsXcK/bdhsNLPZZB5vLA?=
 =?us-ascii?Q?9SOTqgBv0NvpULXf2ibnX7Tw2+rhu8oL9ZMQ3HXxvfgJYgaccoP8k7CUrj55?=
 =?us-ascii?Q?E1sl6eCYSGvKzQ9m5/0hcQQgxiOncQ6bVAse9c84ODVJAjBslN7agRmJnH/Z?=
 =?us-ascii?Q?GnOsrJW0MSjqlXcfwh8mloAO6vB2hK1HDMNz1fuNtUXOV+aJWe3yjvCCPMk2?=
 =?us-ascii?Q?4Lvf1SdUdpH4Dt6Vuy/bBNljeRvIGxAQYAPTwHVwU1qM/E3vPYOdUOFvJIK1?=
 =?us-ascii?Q?Vm1jWb4mlK81gGtlBSrZHibCxP+gkqpSQrXdiq8+hH+Xu2Ox3ucYpxxQkYvP?=
 =?us-ascii?Q?7afugyR4NzG6fU57raKw3KUxQKCruRohlve1ERwlOVJr73z+CNesUhrEELfN?=
 =?us-ascii?Q?X19Es4IsNA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 692108aa-7c94-466b-32ab-08df617cbb10
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 05:14:05.1734
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vxn9A9oki0CFz6Rf4qVnKghd8AgTrbg+wqxYH2jjh6njH6Ms08gUAzPesGTpR6rVHlXQs3bR7AMtdng+jMfmhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB11146

> > [Severity: High]
> > Can synchronous regmap I/O inside p3h2x4x_ibi_handler() deadlock on
> > the parent i3c_bus.lock?
> >
> > For an I3C-attached hub, regmap reads and writes go through
> > i3c_device_do_xfers(), which acquires down_read(&parent->bus.lock).
> > p3h2x4x_ibi_handler() runs on dev->ibi->wq, which the I3C core flushes
> > and destroys while holding parent->bus.lock:
> >
> > CPU0                              dev->ibi->wq
> > ----                              ----
> > __i3c_master_add_i3c_dev_locked()
> >   down_write(&parent->bus.lock)
> >                                   p3h2x4x_ibi_handler()
> >                                     regmap_read() -> i3c_device_do_xfer=
s()
> >                                       down_read(&parent->bus.lock)
> >   i3c_dev_free_ibi_locked()
> >     destroy_workqueue(ibi->wq)    <-- deadlock
> >
> >  *** DEADLOCK ***
> >
> > The same lock inversion can wedge driver unbind in p3h2x4x_free_ibi(),
> > where i3c_device_disable_ibi() and i3c_device_free_ibi() wait on
> > dev->ibi->wq under down_read(&parent->bus.lock) while a concurrent
> > maintenance writer queues on down_write(&parent->bus.lock).  Deferring
> > the regmap I/O to a driver-owned workqueue cancelled before
> > p3h2x4x_free_ibi() would avoid taking parent->bus.lock from dev->ibi->w=
q.
> >
>
>
> Please check this deadlock problem

This appears to be an existing I3C core locking issue.

Sam's IBI teardown series addresses the same deadlock during
DAA rediscovery:

https://lore.kernel.org/all/20261221211120.3778774-1-samagazaryan@google.co=
m/

The disable/free locking issue was also addressed in Felix's
series, which was withdrawn due to overlap with Sam's changes:

https://lkml.iu.edu/2612.1/14636.html

I think it would be preferable to address this in the I3C core, but since t=
hese
changes are still under discussion, I'm not sure whether we should handle
this independently in the hub driver for now.

What do you think?

Thanks,
Lakshay

NXP Public
