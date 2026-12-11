Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003907;
	b=Ext6Ibc32ECKqatBG3Y2Us7LPz5gj8/baeI3eFT2Q3Efdx5YmojH20PIwB9J5St6WHMe
	 ADMKZ/BU4gp03bW3Jd3xQ45Sn3rlopWNtwmsiI6ilfkYwVw5vodz8cDr6GYfwjtxqRyI0
	 wvPjbxOCjQVP1XObBL4MNcDeD28vZ2YaPOqneB3K21sSyVlRGozVFhfTjwnw4chJSSE60
	 covW2ZGyD9PqU3IP6sk9/ndHo4WM1/W8k4RKwchgwdkKrP/AtsDVvioqe9wFFmYJPOho1
	 CobIiUyRy8xqdy9TlqaMmdSux8uKt78VoX61BdY+hFkVSONz60/OC72eLrYAXOF4mFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003907;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=L1FszWMmoRuBU4jd5H/vWodGqa1kczJFBDJ7DC8nOmA=;
	b=sUbLpp0NfjqvnXMYpqFw/fyx1wYHcjH1zlSG04M4m5wtJ8A7QzcLjOIPf/HBxIoGoTis
	 Zo0Dz+8pRNaO0zDsHIJ7ixHHdGim+bfulkjv4Zj88uAKg4n6B74LnIBLCpN1wBzfCltuB
	 a2SN3+9mJaHmKDXrSzCA0DNZOfpQedw6bTiGFMo1QlGJmljZHRG6NXzCqGXuiwPjiZOL1
	 /YLJsQLNmF2G4TbSj8V5n4tZhqd4qhW0plVRhlj2i4aW+s6cS+/CYD9sqf0nEZlyiUx3A
	 JiUetCosnm6cVF43kPdmpyfHLpRxO6Hy3LCh9tfwV8gofENdJfY5UJJABFXbnseIQfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FsvH54p0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.68
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010068.outbound.protection.outlook.com [52.101.229.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52AF606A331
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 15:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52AF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FsvH54p0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CrtggMyde4BMBAAuncXBGnzp//kbcyGvGiJND/8KiWQ3M3C0yLHsR745OiN5eC8ULJdExVQTFixT/es4egUVy76rqf6fe4KXIQLi0CSUdu1mfcvvZAWF8fwVqQYNoNiQ71IfAw5CdWTzgHQlADqJnUOu1H83JcYOzGD0XznwJ6L1EeMwHugNeql168LZH1YSxkw399wQrvvV3/90oaOgyN+sDcEt555kT+xQEmiXQdZM77DBYaj2Acs60jhr8brAwRFRImCIzmPFCJMN7uS00knP46Do6diofhHMXUlVhvlxLDvInBIvvToO2lBYYX5b29R+eivTH6MEL3ER0QifAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L1FszWMmoRuBU4jd5H/vWodGqa1kczJFBDJ7DC8nOmA=;
 b=w26i5fKAzn1Mq+umLDO3M6S/tiAWgTA8L/wqbexnJtA64rYPn5LMKArX2JhJf6W0xKmkAE0EuGle2wZhSFvgVPWGYlYlMA/dVy3lmDtHosBstzkxmP8ORNitdWqdvypbtKadNqg1MX8l+mvY89TTDt4XvUHNslQE2snnsKPTurRA4K4flZnaSwdABrwQtmaG0nKIKqVBtnP6BFlv2ko2lel9V6j4dK0+x0OVPmsdDsNiwuBEthF+L+nQhPmFye899GHWkEjt7Rs58gbI9s/0z33EDgQziFxRd+amv91o1/TjW/siWvm1LA+IdhsGTJIbRn4hH7Jr0R+w8GxXFElpKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L1FszWMmoRuBU4jd5H/vWodGqa1kczJFBDJ7DC8nOmA=;
 b=FsvH54p0hzqTiXNG7eT9Ik/05R5kFb6EoVtgPIL8CLaR15+54tfIJ3Il6OVXnZ6NbnQ92YaU25OUAmu1KBEIiAXChft1I9kvTTdNrK5EJmF+vDBA0guw7+p4x2Y8LsLZioXqopgOMOF7X8jQq0jOu3SMR3WVPctTQS1Y7/MbXYI=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS3PR01MB8194.jpnprd01.prod.outlook.com (2603:1096:604:174::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 15:45:01 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 15:44:47 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: wsa+renesas <wsa+renesas@sang-engineering.com>,
	"sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "biju.das.au" <biju.das.au@gmail.com>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v5 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
Thread-Topic: [PATCH v5 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
Thread-Index: AQHdiYOQpgDRHYXiwE6MjnMU+iml2rdX+Is0gAAAjbA=
Date: Fri, 11 Dec 2026 15:44:46 +0000
Message-ID:
 <TYYPR01MB66033A8E888731D6FFA627B086532@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
 <20261211-sdhi_hs400-v5-2-d885ad14bdf6@bp.renesas.com>
 <sashiko-outbox-263839@kernel.org> <axwZGOaBVOhq2iGc@shikoro>
In-Reply-To: <axwZGOaBVOhq2iGc@shikoro>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS3PR01MB8194:EE_
x-ms-office365-filtering-correlation-id: c41821cc-c393-43e1-cff1-08df579daf1d
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10067099003|261009223027099003|22082099003|18002099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261022075727099003|56012099006|11063799006|4143699003|38070700021;
x-microsoft-antispam-message-info:
 fLCHvHtto6Mz5XHCjxsvAIF/uXDGtj61lLs6NyBAhSQzdCQLPucX3hL9Ish4Rjrt39tiwLe9CLAN5h3Ih/ugVYVLlL1BNWDBfX0BbrtUIcvO9V5ZeJ1fqdFrHoEM2kbYPOx2mXKN7xir61d5BgzwswaI9rzwjvmQ3qX2kEignJunwYOtjt/7ourc/iieQoksxlT6nduj6kGuukTLn/fC9jYNUpTnI7OMmVQ3SbhrJCyrA9UOf4EBejYXt6yEFjzObvmQNWvFKVAta2+GrGMLgfTSs3Xbt86v7PVtiSNqyylh2NbqSmrsASamIo2qemnnObQ7BFK15fDuGvsiN8LMZCKnJ6D+ZUwWXGpzlgIbJBaNc5XP/SSol9uBCc+F60hSlwfE9Eksc2TW6DdyFIpxmfzCvjpDIycxBjwUNq3dEkRBIRFq7U8yCZUr6Y9mfF1mgX5dqY+ivB0HqtJDajcCvY9phI6HW5xp/Q0bpyW9Y4Vbr+lbDE+3iWW+zcrmrRkEg+GH6AzVE02tZPgNaGMuaMVv8VLiLVVfTUkWEUtHmcwhMHf1kile5N1oW8Fe5Cv+SMfLy3wP/QHe9n3jAeZJ6Ow6Xtyubp2BwtQMMWkMVZ7xQiogiUivMzSBdurRVi1hQYs7ynMgbssJugpgCOLG6MBo/01fSs+53R/Fhgs0TdDvLXm21HE5obsJU/6mz3tUvZxUy94OwWzIQgF1Uros4pC8mK/SI2cWVWiGni2eJEU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022075727099003)(56012099006)(11063799006)(4143699003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?L3MLd/ytWX99Z0U/0Tcz2dAb5tDW9N2Z2E1Iv0MRXGbW3vlYwcGb3PtqzjfZ?=
 =?us-ascii?Q?vc+b3p2kEHfA2a9BH0l1pR6vUgBflnlaFyqJ92hHpo+1gBHZjqecn+PohOYj?=
 =?us-ascii?Q?4nx7XKJ+vr+2orw6gP1OTDfDRnZuPFidtkzVvwzKgTA1cvAFEn8m7aDZ6P0h?=
 =?us-ascii?Q?n0+RH6pVzQ89bI3ujF3Piw/p8EPH07w2x3D8qjSuFX272iXmH+vHZtdSZFRb?=
 =?us-ascii?Q?ngcKivY8tgCYHHY8hL4Qmow22hQcpjdm3jE8pI+YFF5WI4N80lZmMeOyEq50?=
 =?us-ascii?Q?HnCMMxkFzAD/n7UDylOD5id6BgZpObnFWpr/QJraCd5VEImxs2tVwEKianvd?=
 =?us-ascii?Q?l9frZrRwa4N/y4T4bLZLCXRcWqzPQ30rXgLxmfiVwt6QQdmN93LaslzF3hp2?=
 =?us-ascii?Q?jhYJTA0TURzLucmuFV380QuNeBU2CbYKvLcIBKyHU3rv2uw6peBi126JCpqn?=
 =?us-ascii?Q?rNz/UKaM8Lef5YPK38mNTtZKV5p/xCml0Xe5ln5m4ah11JUWEaW6bjzuxiCc?=
 =?us-ascii?Q?F8JWAfOGwkNox7iy6PSlaPke8MbjOyRNUGAvjPVNUBl3yKvi8Y6W2R80Iwvh?=
 =?us-ascii?Q?iHE8R2qFlBJDJhcgbzFrMCKsxrN4YTIjQpTDtBP3df7Y8cuyB6wTAVG8LrWA?=
 =?us-ascii?Q?3HF+ZCXibDJRzGv79hWzfNPacnKda1bqDslBK5OIX5kPbQhKUkKd+56Yy21+?=
 =?us-ascii?Q?H9M0oyxspzuhLEFQrrIhmHewJkyMY7lksJ2rXE5ae3tpcrXBmV8v+0OHX2sF?=
 =?us-ascii?Q?IH1U8bf0gsF5E0bSBbL1rLUmHs5YB9FWI8KUGr57Q5f0ik03k5Jf5wbaJJFE?=
 =?us-ascii?Q?zGRNio/ArVr9vvWuTpLGV3UdzKBAoiTXEZ6p/01r41/IiPaEkYv2bYvcneQO?=
 =?us-ascii?Q?S7Zg6TvsZDu48LILhyAO0m7YIIEm1s2FSWYtnLMFi3Z/1qM8BQFVZ4u3KSsZ?=
 =?us-ascii?Q?28gKjkSesog3xMVMFv9o0v8sKyX8D9+qhFrRRxKvFec41mll7tlBJzGZ3kPL?=
 =?us-ascii?Q?hCl1OGGmBFaJJJC05QV46gyTumbvCNcuJyNLmqWCDYS6QddZLUhu9mCyFrzm?=
 =?us-ascii?Q?a8y3AeFMaUBkck84cUKWos5NJXaZNyZWD0NvfnDOz5usklYY2+ML4EQ5aROQ?=
 =?us-ascii?Q?YqJFUMCD+2bqQvrgEueMzT2hKYKxTe7UGsMeEhH5S/pWq2drfzCYJktgoOxJ?=
 =?us-ascii?Q?q3GdoUl0gK5uPQMENmznsgjmfSZ/ibdf0GSHHUNXEhvrKTGuSuTwO4xsmJO8?=
 =?us-ascii?Q?u1ogotYdyV9/ndA6YKbhkruSwSfGG4uJRWZA8oNSRkFyTXqCSeB5Jq/phul2?=
 =?us-ascii?Q?z+LNQaDMwU622hiyfo8xaIbfsw10/3ggd31VRzrSMkQ04fN0aGh9d+KwoNuQ?=
 =?us-ascii?Q?a/dySvAomLCrmtG0wKZJHrRptfP7saco0MUkX4/YWwtg6Vr8XA2HrAiKVLia?=
 =?us-ascii?Q?26Dgp0f79/XhJWlr2mlPucgHwXXzYbsp8LA5dLh2gHDwyRzHmIRvxkX0HYMX?=
 =?us-ascii?Q?hd0kXAfAz3pBB74QP1goZ/vXBhev8jLihcvTSepk1eeMiS4fIJ3tR6U1z/vX?=
 =?us-ascii?Q?unp0JFt1goUGwm8+W4BS23t+0QiAKZ9SjrGdY4xroPycwr8WNThUt+1s2zgm?=
 =?us-ascii?Q?WbjOnCcSKqeuMI2CID7CFUy/tSDRg84djO/o7rpQzPBjpk7UQRKm9pz6Rqtx?=
 =?us-ascii?Q?1vgPzxcZlYpp+tl2hOWYKcX4UOXCw/VOIvhYPGWRp8wmWY9ARwcalV128132?=
 =?us-ascii?Q?wPZGW1jVMw=3D=3D?=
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c41821cc-c393-43e1-cff1-08df579daf1d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 15:44:46.8918
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1DIiFgyBXqXdkhIhVLpBvOIzp3Me6umTk79qhgA+4SpowHzOltU8lOp2g2Rz2rIdlIZVnRf+Pjb8X8BZNrFm1q8LJC3G/9N4hZWRSX3I54g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB8194

Hi Wolfram,

> -----Original Message-----
> From: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Sent: 11 December 2026 15:39
> To: sashiko-reviews@lists.linux.dev
> Cc: biju.das.au <biju.das.au@gmail.com>; linux-renesas-soc@vger.kernel.or=
g
> Subject: Re: [PATCH v5 2/3] mmc: renesas_sdhi: Make tmpport2 register con=
figurable per SoC
>=20
> On Fri, Dec 11, 2026 at 03:37:04PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] mmc: renesas_sdhi: duplicate unused TMPPORT2 macros in
> >   renesas_sdhi_core.c
> > --
> >
> > commit 58b63c602ec5d0fef64970532ed11a3172f24b64
> > Author: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > mmc: renesas_sdhi: Make tmpport2 register configurable per SoC
> >
> > This commit makes the tmpport2 bitmask configurable per SoC via
> > platform and OF data so R-Car and RZ/G3L can use different HS400 bit de=
finitions.
> >
> > > diff --git a/drivers/mmc/host/renesas_sdhi.h
> > > b/drivers/mmc/host/renesas_sdhi.h index 4f8ed1d8efeec..a1e79cc847a34
> > > 100644
> > > --- a/drivers/mmc/host/renesas_sdhi.h
> > > +++ b/drivers/mmc/host/renesas_sdhi.h
> > > @@ -25,6 +25,8 @@ struct renesas_sdhi_scc {
> > >  #define SDHI_CLK_MASK_DEFAULT		0x80000080ULL
> > >  #define SDHI_MAX_DIVIDER_DEFAULT	512
> > >  #define SDHI_SD_CLK_CTL_DIV1		0xff
> > > +#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-C=
ar Gen3+ */
> > > +#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
> > >
> > >  struct renesas_sdhi_of_data {
> > >  	unsigned long tmio_flags;
> >
> > [ ... ]
> >
> > > diff --git a/drivers/mmc/host/renesas_sdhi_core.c
> > > b/drivers/mmc/host/renesas_sdhi_core.c
> > > index 17ac01ff5e82f..05ea1bb0dc6de 100644
> > > --- a/drivers/mmc/host/renesas_sdhi_core.c
> > > +++ b/drivers/mmc/host/renesas_sdhi_core.c
> > > @@ -333,7 +333,7 @@ static int renesas_sdhi_card_busy(struct mmc_host=
 *mmc)
> > >  #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
> > >  #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
> > >
> > > -#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
> > > +#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-C=
ar Gen3+ */
> > >  #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
> > >
> > >  #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
> >
> > [Severity: Low]
> > Can SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL and
> > SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN be removed from renesas_sdhi_core.c=
?
> >
> > renesas_sdhi_core.c already includes renesas_sdhi.h, where both macros
> > are now defined, and neither is used in this file anymore.  Keeping
> > both copies risks a redefinition warning or divergence if one changes l=
ater.
>=20
> I saw the same but I'd rather remove it from the header.

Oops, I accidently reintroduced in .c.=20

we need to define tmport2 in soc specific structure(sdhi_internal_dmac.c).
So, it must be in header file for sharing between 2 C files.

Cheers,
Bijuy

=20

