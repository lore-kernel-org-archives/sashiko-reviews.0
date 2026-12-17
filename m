Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508935;
	b=CRgfPIA0GpjkeIwn5Ra/1uYtw61ARe/bkMHkk58pqpLcVa/AXP6qwhRKsaWo0sSA9glA
	 nakdkTvF1cRoCOjkFxDjqh6ZAzl9yxPCBE+0MdaIyto84PxXAh0G5NFpYRI7r9d5YWrwr
	 Ki02ugYmv81xOZldhnin7lWIxn6dCjx7wopnl+AebDusxvYsbbw2LZP2cyT1tsCdKytQD
	 29W9w6JoIuU0IB+92+P/tg2gxoOynptMQQYxC6iGHETOLIQqBeVE1laFHmIY7N/hj0POY
	 PINC2wwF+/W/VBhuoj9PavcZ8GTpXUSzYggRogFSWl2DrqRCJ/Ae6zYCooqfpfaIKiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508935;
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
	bh=+yqXvQpCgqpVUX65Enxk33fuJeemXXE42jTy7C9UMyU=;
	b=eLnnOcYA5+YwwhhmNJn3TcmwxRlsd/iq4Sgrpr5tIcWM8bffFjd5QwiuJ3B8OzW5VCwM
	 6pZ6LMOfHJ4GTPG2PzZxX26wR19ogHxiw0akAepYkwEBKxFsYBy97fVYKAx7CGch2IOGv
	 eiE00Q0IEGAqhRY9OdL3CbiFfKNrMXZtxCqL6vZqKUM7Nh/DtM8UWrKTO3I0Dq5TayV/7
	 L+0HWSAN4xIl3VJ+4cxSXLepkRCcGivcO+7+ZDqE+OwiPxPaRdlehSU+AT93sZlulv8E3
	 Dhb/a6hamnJRmhIsMt0s9ZeujL7hqE1Glz6jwGfFhxBpcmvWzpZTEh6MZQ7u820RaJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AJ0gXI82;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.31
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011031.outbound.protection.outlook.com [52.101.125.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E9B606A681
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 12:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E9B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AJ0gXI82
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yqKSfpck+78rsIwyeD8TrCnXTizcmGxacKB7/horo9AB8/TWOzSXre6AOdwVwPIJEIhYv4wQdnaEncXsyH3oUScFJa64VjEZfqF9ig27u+XzIZK4o8NoGYSCxdI6kXBqahh0cAjwG9m6LCWUZ+YlNEziL22B9aAXOzDzusQzjW0lLvaTLabAalZoSJPLdlrgnJETXd9nsjEwGYPvt/bWx6UjP5v8SOjIFZIanz403qamrG96j9MDMLQd/d7A96Vp1tfVrfeXoVjpTEUysv+su3Eh1C6RxvmWQUS8UMKhLnNMfbX7d2FBjpVIKhFctAQfii7KCjOxNpv++E7YBfQMJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+yqXvQpCgqpVUX65Enxk33fuJeemXXE42jTy7C9UMyU=;
 b=r6ONLSK1M3bKRox6WhW+s2EhNqkgdGLuBE/8HaxTwnHCc6XbQdchqzogxphR8N+FzRUO5TLIWLsbllhEV7GlSJXXlptSkUV7+gddappT3mShl9dJDdTddNMz0SOp6EeeJQBjWAzPMVnSrORjBOOAQwgLEc9aN+Pv05y5enktDjilo7skcV/bQX7q08jqjc6PkvyDUXZ8wgp+XCzMSHn8c9DRq6yZHuwEcaWW3FpNqcI1vvtggGGZ7xFtOgKWrKwHVkn+bKhaUdStvgyURoFUEtTj4cbBPBw+zp6XT4lMq5kE1bOTUI/rimsiQO5uQCAwzfdtSonPl4lBdv95MKzpqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+yqXvQpCgqpVUX65Enxk33fuJeemXXE42jTy7C9UMyU=;
 b=AJ0gXI82GV3LxIL8Yip9mshne2tpDjaO13u07cb5uecyW1OSC49Xu8mqRDJV5zrlVlrg6qqv6JgVcQ7YUY5QbsrgE2UYBnouRZIfDx7YO58eoljlQcuPrERb9YylrN59jgcH8yQ8iLnwA0syn36oZGfAmoSvccrmkdt3/FDQqNs=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS9PR01MB17953.jpnprd01.prod.outlook.com (2603:1096:604:46b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:02:10 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 12:02:10 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: "biju.das.au" <biju.das.au@gmail.com>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>
CC: wsa+renesas <wsa+renesas@sang-engineering.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v6 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
Thread-Topic: [PATCH v6 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
Thread-Index: AQHdi/foonuu6NaUOUu3Orgz1oBtGrdeC0WEgAMYqrA=
Date: Thu, 17 Dec 2026 12:02:10 +0000
Message-ID:
 <TYYPR01MB6603E25C4B6FD13D2B5E7A0A865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
 <20261214-sdhi_hs400-v6-3-03c8ec67199b@bp.renesas.com>
 <sashiko-outbox-269267@kernel.org>
 <CADT+UeAB_p5uaj9fTC1DFJycGEavNpF+K7pPviNDEoAqRBBwgQ@mail.gmail.com>
In-Reply-To:
 <CADT+UeAB_p5uaj9fTC1DFJycGEavNpF+K7pPviNDEoAqRBBwgQ@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS9PR01MB17953:EE_
x-ms-office365-filtering-correlation-id: da614f70-b53a-47a2-4ed6-08df5c359455
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|4143699003|56012099006|261009223027099003|6133799003|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 4YdZsk2XdOYYRv0+FmqKfApFxcwiFKm/I/nvllafPHpAI2Ce6PA5mgf7TEAzgVxDF7FJ6Y+6q7UjEXMz6K7RnreRYY6e6lTibLaOnc2yWjSel6O9+Ze4yYLK/kz0Rr+jMwlzCWohHw1aDMrkyKrApWYgnTwNW/h1LspA5ZMPdRAoDDMTpVBWk6u9nhkKtN0Nur7CFARuPnvorZnoXZdJF6vBnD/w0XOQvd7E8TnzpAWulik1yRG6zB8gIQW9TRL29rMthtpFG7ggGsfFnLraleQlG3yVVMxBLfZW3s7CSPis7SLSdgrabI+dQ8IJA6AcrU+/EmW8PaSnyKfyAtxv4TpFAtkA16K5ANBedHVmrXCzIbeNlR6xVIiSqkGxK/JscNjDBBuAI2ShiH1sy2erSB7uwmduaHddMM5lLDeV3uRnpimkSUFG+OCRqrMcJ9bkg7EfAQVigsWrKQ8HgIF3zn5ROw9L+smD5zMi/LiB7e1kJOiOEC4KMLIHF9TDpPXpn0k90l2AZfm2ujUfj18ZUgEe3zUDvEkfSFyiZzPbcVeJ4lwuek6FM3RNaJ+ZU2BDcMYFwg+gq4w5A2N20UOFj2cHnJeuI3uWrMVStGME3NmZpD64QXIIiEvzSsZeS3+BkbKu3w+gh6AHqVZPMuMeBoTXWtUhPFhoN/PChBWGZBZIoe+memWiDF1l+Pr5HMuEL5Sg3UyiUb2IdwIl9/3na4P0h1Vdx/gyK2IXepO5YJU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cjFyb0RTQ29wbklRSVRtaUhScEdJVURZazBuTVNiWWJsK2hjYWNzdVpmUTBN?=
 =?utf-8?B?QTNiREZrVHg2YXh2UTl5MFdXQVhaSWVRa0VNa1lxRlZxVktHMXJJYytmMCtK?=
 =?utf-8?B?RjkzNnJnQk1NS212N2NvQ0F2VUVxZ3VyVUYydW1Rd0Rtbmdub09QY203S2k4?=
 =?utf-8?B?WWlEdUw1UjVuZHR3d0JrcjI5a1Vyb0VRRGtSNGgyY1ZnNWlTUkxrZ2dLdTJp?=
 =?utf-8?B?clZkYWRUb0hjRSt6a21WL3oxMGp1T3BuSjFXQlhXNDVVUnowTW5id0U3V3dn?=
 =?utf-8?B?UWo0d2ZndVFrTVgwT0ZZa1p6L3B1SlhwcGhxVVprVWRWYllUbnM1RUFGaHc1?=
 =?utf-8?B?QWJWUWtMODZ6Uzh1eGMrd3dCR3oxdHJTNEpML05NMHFvY2E1dmk5eGV5Q3dV?=
 =?utf-8?B?dkZRdmxrYzRVUDlORUxuSTVlTlp4MkNWS1pKbXM4KzRYMW1KVnJFMHRsWlps?=
 =?utf-8?B?U3MzampRaXozV1dlb2w1VjQrRGRtVjMwTTRUZWxYOHNjSGJHK1FjdkQwMXNH?=
 =?utf-8?B?WXo5RTFGWHkyQ1o3cjI2M0dJR1RBTXV6cW93WVRydkNEcWE4S3J0TVRsTHpk?=
 =?utf-8?B?SG1neXRCZTBGazZUc3V4M09oVGloSndhWWFEZ1pyRVpYbE13VFVLY093YTl1?=
 =?utf-8?B?SkRvQjRsamx5SkhuWGNVSWhFb0RZbXMzdXovOTVxdXJ6NmJuK01najBPa2VG?=
 =?utf-8?B?emFNVHdFK1dhSnNaMlpFN2daRGFxUk1tUTEyYlVaWGJRM0JKR2tJZWRocksv?=
 =?utf-8?B?OUZ5ZU1OY3F4RUh4UFBtdzRBUjNTR1pza29qY0J4STNpMVhWVkdUc0pyWk5Y?=
 =?utf-8?B?RlRxZEc5dnRtamwybks4eGZiaDA4ZUcrT0ZGanl5R0VibmR2TEt1YjNGb0Iz?=
 =?utf-8?B?N2dtTkV4VVhMU3VwZ0V6V2RraHJMUlVsVm8wRy9CbllQaC9ubmZsb2dveVFh?=
 =?utf-8?B?bnd2cEhIZDlieFI3NHlBUmZzUEEwN2NhU3BvS3BJemVESHh1ZGZxdStXWEN2?=
 =?utf-8?B?YkFqYStrZ0llQWZSbDkyLzVPZ2F6ejlVSDhzSHAvQlFEV2R6MlplMUh4ZC9P?=
 =?utf-8?B?RGRJUkR4TDUxZ3A3bTlmVCtBTzNaRlpkb2xhQlFMVnpiTXd6VzZRTnNHR1c3?=
 =?utf-8?B?cmFEUHpqZVVzK0o0U0RhbGNuSlZHN1NldllFWmVMd1pOa0lYVktoYXJKRmt2?=
 =?utf-8?B?M2pXQUovUHczZjAwWDY3VFgwY1JSQlV1WVJRamk5YnQvNVdoMGVFdGRRRXM0?=
 =?utf-8?B?SUQ4YW5yOElHVGdreG9TNUsxbHpCamd2aEtsS2pvbjVJc216bmFuR2lscU9O?=
 =?utf-8?B?RGVocUtKL0R3VmsvS1BkREU4aE0zQk9vYXYzclVvV2s1V0wwd0dvT0o4aVhr?=
 =?utf-8?B?RnI3WkRma2s4Wk05SnNhanZRc1F5ZWQ4ellKQzFreGEvc0dFY285d0JoZ3Jj?=
 =?utf-8?B?TkUyTkh1dS9yMHhWcTJNSU13VnozSGRtV0ZwLy9sNGZDQTdpd3NjSXdySE91?=
 =?utf-8?B?dS9vOXdHZ3Z6V0xsQkJqN0hvNFRJNExmYUt4dFJoR3VpaFhqSndRdkVOcjNh?=
 =?utf-8?B?elBiMytPWTB2QmpoT2lFRnRsZHFYSG5JSjBpM2cvNHZJNkhYbUd5UkFUN3By?=
 =?utf-8?B?VTliOWFVQ0lPd0pFZUZkWUNyZ2FuYitWc21zTzUwNTRDTlp6UVNtdmxOYW9o?=
 =?utf-8?B?Wk5BVmNIZUZvTzlmbHREbVVRQ3F3WG4yd2NMaFRrZkU5ZnRZMEVqYUhDeEd5?=
 =?utf-8?B?YlVnWTNqY3MyL3VGR0FPN2hwRVhNODVJY0E2NVMvRUZkTG5NREFQUEd5a3lu?=
 =?utf-8?B?MnFaWFlwKy9FMnBoSzVJcTIybFduYldldGR4bEYzZVFEN0xjbzFJSHVNMHU2?=
 =?utf-8?B?TEo3QkJwSE9BV29PQytITEhYcjUyRG9wZG4zcStMSmN3QTNGZ29YSUYzVUhW?=
 =?utf-8?B?eDcvQkZPdjJQck9CMFdTU3pYQTRMWHhQdU93VlE4QW9qNzBzeHVSRGZTc3hp?=
 =?utf-8?B?V2FDT2pYRVJsdnkzeml4RG5seVFRWTdIWEpobStPL3FmemRkRmo0ZFdoVmFz?=
 =?utf-8?B?M0xvQVY5ckpnaEh5OU1uNUJKYVdxcHZDTGxFOXc0REFlbDdxWDNCUDdvWGI1?=
 =?utf-8?B?UXE0U3p1WXdqSUxoTzNnN2ZBbGNFSERkdVRSNXNOL1ZSRXM5VUVPRFc5azdH?=
 =?utf-8?B?dlhvbkozQitzcnpNanpudXRXcjYzSHV6QXY5WHRQLzIzbXU0dk14ZENOUmpC?=
 =?utf-8?B?dWN4YW1kamJ5RXF2aXVOYlhHeVlCR2Y5SXFVUEJsN3paK25MaGQ5WFpIRnRI?=
 =?utf-8?B?djRQOTFUaHlsL09BMmd3OUVNdENvTnE4SVZNVEk3UmlkSHgxNHUxZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-Network-Message-Id: da614f70-b53a-47a2-4ed6-08df5c359455
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 12:02:10.1173
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IX1K6V4P31TCpLj1yWM6ep1D47v14suz9wEPoaDgD3CbEj4HwZCeegvfPtXOls/LY63MKboD2SjFeZY5SrBRoNGXm/AyYKpl2W3LzV6FFtU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB17953

SGkgV29sZnJhbSwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBCaWp1
IERhcyA8YmlqdS5kYXMuYXVAZ21haWwuY29tPg0KPiBTZW50OiAxNSBEZWNlbWJlciAyMDI2IDEy
OjQxDQo+IFRvOiBzYXNoaWtvLXJldmlld3NAbGlzdHMubGludXguZGV2DQo+IENjOiB3c2ErcmVu
ZXNhcyA8d3NhK3JlbmVzYXNAc2FuZy1lbmdpbmVlcmluZy5jb20+OyBsaW51eC1yZW5lc2FzLXNv
Y0B2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2NiAzLzNdIG1tYzogcmVu
ZXNhc19zZGhpOiBBZGQgUlovRzNMIEhTNDAwIHN1cHBvcnQNCj4gDQo+IEhpIFdvbGZyYW0sDQo+
IA0KPiBPbiBNb24sIERlYyAxNCwgMjAyNiBhdCA2OjM44oCvUE0gPHNhc2hpa28tYm90QGtlcm5l
bC5vcmc+IHdyb3RlOg0KPiA+DQo+ID4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEg
U2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwNCj4gPiBpc3N1ZSB0byBjb25zaWRl
cjoNCj4gPiAtIFtIaWdoXSBtbWM6IHJlbmVzYXNfc2RoaTogYXN5bW1ldHJpYyBtbWNfZG9pbmdf
dHVuZSgpIGJ5cGFzcyBicmVha3MNCj4gPiAgIEhTNDAwIHJldHVuaW5nDQo+ID4gLS0NCj4gPg0K
PiA+IGNvbW1pdCAzZTM0MmY3MWZlZDU3YTMzZDk2NWQ1NmY3NmViOTU1MDYwY2QwNTJmDQo+ID4g
QXV0aG9yOiBCaWp1IERhcyA8YmlqdS5kYXMuanpAYnAucmVuZXNhcy5jb20+DQo+ID4NCj4gPiBt
bWM6IHJlbmVzYXNfc2RoaTogQWRkIFJaL0czTCBIUzQwMCBzdXBwb3J0DQo+ID4NCj4gPiBUaGlz
IGNvbW1pdCBhZGRzIEhTNDAwIHN1cHBvcnQgZm9yIHRoZSBSWi9HM0wgU29DIGJ5IGludHJvZHVj
aW5nIHRoZQ0KPiA+IFRNSU9fTU1DX0hTNDAwTU9ERTIgZmxhZywgcHJvZ3JhbW1pbmcgU0RtX1ND
Q19IUzQwME1PREUyLCBhbmQgdHJhY2tpbmcNCj4gPiBhY3RpdmUgSFM0MDAgaGFyZHdhcmUgc3Rh
dGUgZm9yIGNsb2NrIGFuZCBkaXZpZGVyIGhhbmRsaW5nLg0KPiA+DQo+ID4gPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9tbWMvaG9zdC9yZW5lc2FzX3NkaGlfY29yZS5jDQo+ID4gPiBiL2RyaXZlcnMv
bW1jL2hvc3QvcmVuZXNhc19zZGhpX2NvcmUuYw0KPiA+ID4gaW5kZXggMGUxMDU1MTJiYWJhYy4u
ZjlhN2FmZjZhN2UzZSAxMDA2NDQNCj4gPiA+IC0tLSBhL2RyaXZlcnMvbW1jL2hvc3QvcmVuZXNh
c19zZGhpX2NvcmUuYw0KPiA+ID4gKysrIGIvZHJpdmVycy9tbWMvaG9zdC9yZW5lc2FzX3NkaGlf
Y29yZS5jDQo+ID4NCj4gPiBbIC4uLiBdDQo+ID4NCj4gPiA+IEBAIC0xNDksMTQgKzE1MCwyMiBA
QCBzdGF0aWMgdW5zaWduZWQgaW50IHJlbmVzYXNfc2RoaV9jbGtfdXBkYXRlKHN0cnVjdCB0bWlv
X21tY19ob3N0ICpob3N0LA0KPiA+ID4gICAgICAgdW5zaWduZWQgaW50IGZyZXEsIGRpZmYsIGJl
c3RfZnJlcSA9IDAsIGRpZmZfbWluID0gfjA7DQo+ID4gPiAgICAgICB1bnNpZ25lZCBpbnQgbmV3
X2Nsb2NrLCBjbGtoX3NoaWZ0ID0gMDsNCj4gPiA+ICAgICAgIHVuc2lnbmVkIGludCBuZXdfdXBw
ZXJfbGltaXQ7DQo+ID4gPiAtICAgICBpbnQgaTsNCj4gPiA+ICsgICAgIGludCBpLCBtYXhfc2hp
ZnQ7DQo+ID4gPg0KPiA+ID4gICAgICAgLyoNCj4gPiA+ICAgICAgICAqIFdlIHNpbXBseSByZXR1
cm4gdGhlIGN1cnJlbnQgcmF0ZSBpZiBhKSB3ZSBhcmUgbm90IG9uIGEgUi1DYXIgR2VuMisNCj4g
PiA+ICAgICAgICAqIFNvQyAobWF5IHdvcmsgZm9yIG90aGVycywgYnV0IHVudGVzdGVkKSBvciBi
KSBpZiB0aGUgU0NDIG5lZWRzIGl0cw0KPiA+ID4gICAgICAgICogY2xvY2sgZHVyaW5nIHR1bmlu
Zywgc28gd2UgZG9uJ3QgY2hhbmdlIHRoZSBleHRlcm5hbCBjbG9jayBzZXR1cC4NCj4gPiA+ICAg
ICAgICAqLw0KPiA+ID4gLSAgICAgaWYgKCEoaG9zdC0+cGRhdGEtPmZsYWdzICYgVE1JT19NTUNf
TUlOX1JDQVIyKSB8fCBtbWNfZG9pbmdfdHVuZShob3N0LT5tbWMpKQ0KPiA+ID4gKyAgICAgaWYg
KCEoaG9zdC0+cGRhdGEtPmZsYWdzICYgVE1JT19NTUNfTUlOX1JDQVIyKSkNCj4gPiA+ICsgICAg
ICAgICAgICAgcmV0dXJuIHJlbmVzYXNfc2RoaV9jbGtfZ2V0X3JhdGUoaG9zdCwgcHJpdi0+Y2xr
KTsNCj4gPiA+ICsNCj4gPiA+ICsgICAgIC8qDQo+ID4gPiArICAgICAgKiBoczQwMF9jb21wbGV0
ZSgpIHJ1bnMgd2hpbGUgdGhlIGNvcmUgaXMgZmxhZ2dlZCBhcyB0dW5pbmcsIGJ1dCB0aGUNCj4g
PiA+ICsgICAgICAqIEhTNDAwIGRpdmlkZXIgYnlwYXNzIG5lZWRzIHRoZSBwYXJlbnQgcmF0ZSB0
byBiZSByZXNlbGVjdGVkLg0KPiA+ID4gKyAgICAgICovDQo+ID4gPiArICAgICBpZiAobW1jX2Rv
aW5nX3R1bmUoaG9zdC0+bW1jKSAmJg0KPiA+ID4gKyAgICAgICAgICEoKGhvc3QtPnBkYXRhLT5m
bGFncyAmIFRNSU9fTU1DX0hTNDAwTU9ERTIpICYmDQo+ID4gPiArIHByaXYtPmhzNDAwX2FjdGl2
ZSkpDQo+ID4gPiAgICAgICAgICAgICAgIHJldHVybiByZW5lc2FzX3NkaGlfY2xrX2dldF9yYXRl
KGhvc3QsIHByaXYtPmNsayk7DQo+ID4NCj4gPiBbU2V2ZXJpdHk6IEhpZ2hdDQo+ID4gRG9lcyB0
aGlzIGFzeW1tZXRyaWMgbW1jX2RvaW5nX3R1bmUoKSBieXBhc3MgYnJlYWsgSFM0MDAgcmV0dW5p
bmcgb24NCj4gPiBSWi9HM0w/DQo+ID4NCj4gPiBEdXJpbmcgbW1jX3JldHVuZSgpLCBob3N0LT5k
b2luZ19yZXR1bmUgc3RheXMgc2V0IGFjcm9zcw0KPiA+IG1tY19oczQwMF90b19oczIwMCgpLCBt
bWNfZXhlY3V0ZV90dW5pbmcoKSwgYW5kIG1tY19oczIwMF90b19oczQwMCgpLg0KPiA+IEF0IHRo
ZSBzdGFydCBvZiBtbWNfaHM0MDBfdG9faHMyMDAoKSwgbW1jX3NldF9jbG9jaygpIGxvd2VycyB0
aGUgY2xvY2sNCj4gPiB0byBoc19tYXhfZHRyIHdoaWxlIGlvcy50aW1pbmcgaXMgc3RpbGwgTU1D
X1RJTUlOR19NTUNfSFM0MDAuDQo+ID4NCj4gPiBCZWNhdXNlIGlvcy50aW1pbmcgaGFzIG5vdCBj
aGFuZ2VkIHlldCwgcmVuZXNhc19zZGhpX3NldF9jbG9jaygpDQo+ID4gbGVhdmVzDQo+ID4gcHJp
di0+aHM0MDBfYWN0aXZlIHRydWUsIHNvIHJlbmVzYXNfc2RoaV9jbGtfdXBkYXRlKCkgZHJvcHMg
cHJpdi0+Y2xraA0KPiA+IGZyb20gNjAwIE1IeiB0byAyMDAgTUh6ICg1MCBNSHogYnVzIGNsb2Nr
KS4gIFdoZW4gbW1jX2hzNDAwX3RvX2hzMjAwKCkNCj4gPiBsYXRlciBzd2l0Y2hlcyB0byBNTUNf
VElNSU5HX01NQ19ERFI1MiwgcHJpdi0+aHM0MDBfYWN0aXZlIGlzIGNsZWFyZWQuDQo+ID4NCj4g
PiBUaGUgc3Vic2VxdWVudCBtbWNfc2V0X2J1c19zcGVlZCgpIGNhbGwgYmVmb3JlIHR1bmluZyB0
aGVuIGhpdHMgdGhlDQo+ID4gbW1jX2RvaW5nX3R1bmUoKSBlYXJseSByZXR1cm4gYW5kIHN0YXlz
IGF0IDUwIE1Iei4NCj4gPiBtbWNfZXhlY3V0ZV90dW5pbmcoKSBjYWxpYnJhdGVzIEhTMjAwIHRh
cHMgYXQgNTAgTUh6LCBhbmQNCj4gPiByZW5lc2FzX3NkaGlfaHM0MDBfY29tcGxldGUoKSBhcHBs
aWVzIHRoZW0gYmVmb3JlIGp1bXBpbmcgdG8gMTUwIE1IeiwgY2F1c2luZyBDUkMgYW5kIGRhdGEN
Cj4gZXJyb3JzLg0KPiA+DQo+ID4gQWxzbywgcmVuZXNhc19zZGhpX2hzNDAwX2NvbXBsZXRlKCkg
Y2FsbHMgcmVuZXNhc19zZGhpX3NldF9jbG9jaygpDQo+ID4gZGlyZWN0bHkgaW5zdGVhZCBvZiB0
bWlvX21tY19zZXRfaW9zKCksIHNvIHRtaW9fbW1jX21heF9idXN5X3RpbWVvdXQoKQ0KPiA+IGlz
IG5vdCB1cGRhdGVkIGFmdGVyIHRoZSBjbG9jayBqdW1wLCBsZWF2aW5nIG1heF9idXN5X3RpbWVv
dXQgM3ggdG9vIGxhcmdlLg0KPiANCj4gSG93IHRvIHJlcHJvZHVjZSB0aGUgYWJvdmUgaXNzdWUg
d2l0aCByZXR1bmluZz8gUGxlc2UgbGV0IG1lIGtub3cuDQo+IA0KPiBDdXJyZW50bHkgSFM0MDAg
V29ya3Mgb24gRzNMLiBOb3Qgc3VyZSBob3cgdG8gcmVwcm9kdWNlIHRoZSBpc3N1ZSBtZW50aW9u
ZWQgYnkgU2FzaGlrby4NCg0KSSBoYXZlIGZvdW5kIGEgd2F5IHRvIHRyaWdnZXIgdGhlIGlzc3Vl
IHVzaW5nIGRlYnVnZnMuDQoNCkFsc28gY29uZmlybXMgdGhlIGJ1ZzogSFMyMDAgcmV0dW5pbmcg
cmFuIGF0IDI1IE1IeiBpbnN0ZWFkIG9mIDE1MCBNSHouDQpUaGF0J3MgZXZlbiBsb3dlciB0aGFu
IHRoZSA1MCBNSHogdGhlIHNhc2hpa28gcmV2aWV3IHByZWRpY3RlZC4NCg0KDQpkbWVzZyAtQw0K
ZWNobyAxID4gL3N5cy9rZXJuZWwvZGVidWcvbW1jMC9yZXR1bmUNCmRkIGlmPS9kZXYvbW1jYmxr
MCBvZj0vZGV2L251bGwgYnM9MU0gY291bnQ9MSBpZmxhZz1kaXJlY3QNCmRtZXNnDQoNCkFmdGVy
IHRoZSBmaXgsIG5vdyBpdCB3b3JrcyBwcm9wZXJseQ0KDQpyb290QHNtYXJjLXJ6ZzNsOn4jIGRt
ZXNnDQpbICA4MjMuODg4NDQzXSByZW5lc2FzX3NkaGlfaW50ZXJuYWxfZG1hYyAxMWMwMDAwMC5t
bWM6IGNhbl9yZXR1bmU9MSBwZXJpb2Q9MA0KWyAgODIzLjg5NTk3N10gcmVuZXNhc19zZGhpX2lu
dGVybmFsX2RtYWMgMTFjMDAwMDAubW1jOiByZXR1bmUgcmVxdWVzdGVkDQpbICA4MjMuOTQ4ODU0
XSByZW5lc2FzX3NkaGlfaW50ZXJuYWxfZG1hYyAxMWMwMDAwMC5tbWM6IHJlbmVzYXNfc2RoaV9k
aXNhYmxlX3NjYzogdGltaW5nPTEwDQpbICA4MjMuOTYwMTczXSAjIyMjcmVuZXNhc19zZGhpX2V4
ZWN1dGVfdHVuaW5nIDg2Mg0KWyAgODIzLjk2NDc0Nl0gdHVuaW5nOiByZXE9MTUwMDAwMDAwIGFj
dHVhbD0xNTAwMDAwMDAgY2xraD02MDAwMDAwMDANClsgIDgyMy45Nzc5MDhdIHJlbmVzYXNfc2Ro
aV9pbnRlcm5hbF9kbWFjIDExYzAwMDAwLm1tYzogcmVuZXNhc19zZGhpX2Rpc2FibGVfc2NjOiB0
aW1pbmc9OQ0KWyAgODIzLjk4OTE4OV0gIyMjI3JlbmVzYXNfc2RoaV9oczQwMF9jb21wbGV0ZSA1
MjkNCnJvb3RAc21hcmMtcnpnM2w6fiMgY2F0IC9zeXMva2VybmVsL2RlYnVnL21tYzAvL2lvcw0K
Y2xvY2s6ICAgICAgICAgIDE1MDAwMDAwMCBIeg0KYWN0dWFsIGNsb2NrOiAgIDE1MDAwMDAwMCBI
eg0KdmRkOiAgICAgICAgICAgIDIxICgzLjMgfiAzLjQgVikNCmJ1cyBtb2RlOiAgICAgICAyIChw
dXNoLXB1bGwpDQpjaGlwIHNlbGVjdDogICAgMCAoZG9uJ3QgY2FyZSkNCnBvd2VyIG1vZGU6ICAg
ICAyIChvbikNCmJ1cyB3aWR0aDogICAgICAzICg4IGJpdHMpDQp0aW1pbmcgc3BlYzogICAgMTAg
KG1tYyBIUzQwMCkNCnNpZ25hbCB2b2x0YWdlOiAxICgxLjgwIFYpDQpkcml2ZXIgdHlwZTogICAg
MSAoZHJpdmVyIHR5cGUgQSkNCnJvb3RAc21hcmMtcnpnM2w6fiMNCg0KSSB3aWxsIHNlbmQgdGhl
IGZpeCBhZnRlciByZXN0aW5nIHdpdGggb3RoZXIgUlovRzJ7SCxOfSBib2FyZHMuDQoNCkNoZWVy
cywNCkJpanUNCg0K
