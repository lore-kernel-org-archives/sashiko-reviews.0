Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870532;
	b=4GHv45wNcIsTjyU7plIo8/AixYqz/BNe6Jjt9mseV8i26noLLbjFtPb0KgnEllMc3h0j
	 4opiVonnf/zSb/SyKQHSyGKUJdnO8lgAqYo1YDFXBZnbTpPebt55cJhJQ2otmt4QkIiid
	 WxNv30jmdj6co20lNTvSX5PDygSBlhmtUsbIkPsdUT0QD7uWF2o5ks5TODTpBQLgMKIjr
	 wuf+LoQ0CNPpeD4/FyzazT9hb8LM/o4p7RFLzL2Trip25yzwXesC1iAeX3W6NtG3/juGy
	 jvwPHIdz8MbIblKdJFjbiKjECVB6w5xP+7UXTq7ZB8aPDBX0xdu+cyfv7w4lBqfQf4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870532;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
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
	bh=BFIcSmoQBehoWnTE2+JbekzUWC7N295hl3olBfECwrc=;
	b=LlnE+KAP/r5jf+XFNQZ3IzyOv4RflfwMvQyORucEynUeTsyAYwGt+jUQ2I/Qm1dgFo/A
	 B/QoyJSrdwj6ZFHmh3zfcs4LGAgczQ1VF6bVX1RRNnhDQCZIlIZ7U4Oz1YpSvJpAK//rJ
	 TzfxQLRisjUhS/YRPWAc7lppKDUborvpsDbG8RFsG14qHyjXtRT9KB3BSuqHoLaCqBtOl
	 R44Vpxh+5kFF8RUmaJxJvPXhBiG9IvXYpXve+KsoVCNBJyOqot/PHhk05Ht2ScmmRJFLh
	 vJsrfjiph/vewEgzpeTnb9dfSOqrLH1FuH87SndeWP+qVPSv/a/18LzFCRntxvVjbZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.114
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2114.outbound.protection.partner.outlook.cn [139.219.17.114])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7358C606A696
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 02:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7358C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Dm1dpIDthknelS/zrSk1kVCcW98WM4oOXFTY/M+RAXF13mnVjXQGQs7qIPhYltEL1+zQk9w5iND6d7BigVKOlFkr/gxV5k1UUgDzWKh9NOEpVARtGh/RdiNzy1ZcLdUobPK899BhhBGhm3L3ARPM1MbmluTFbFlMFBrYFFUU5HiUdKmrHqRE0lU4Shj4lxpA08IJ0J1nsix0UywelzYjVqDv9viO2aR3j3rj96Id143SRPjOGEjsQt00e1bFZ8NtQdE+fQmXuG+g6jsY4aylS3DrLk17sr1rQKR1Witcpult9m8slSMUS7kAEXCt0OfdlchmksvZeyWnagdbDH4XJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BFIcSmoQBehoWnTE2+JbekzUWC7N295hl3olBfECwrc=;
 b=V9c3thoXUQ6mPUmm8k+IogwCLT8PoyDdO+eOju/h1b6JbfDTpyKcjxgbPQNRypAIncpk1UXNntSX51jyiWKNuCRf4dnBwHoJNTGGWVMPfsrkaLv7VGYJmxi3xJ40x7Nv3gvCtaAr6Zvrk8ZvIj+A8UiPdLkEtiu3Y94ANcqg6g1+dEEuQPc3OtzhXbzFEfbpbe/3ianZEAE81jQnKP0fIw4c/wbsrX2Zr7+1lu0v108uXxSwRJFNT9/5USG/ODnTsjFw1iBUg0zOWvA8/JUoiYYsPJWLALEScvQHc0yCI2OgyCSj688VSeaa2qhxb983Xk4lRROO1K2zrND8fzwrRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0580.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:e::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 02:42:03 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 02:42:03 +0000
From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggMS8yXSBkdC1iaW5kaW5nczogZWRhYzogQWRkIFN0?=
 =?utf-8?Q?arFive_JHB100_RERI_error_bank?=
Thread-Topic: [PATCH 1/2] dt-bindings: edac: Add StarFive JHB100 RERI error
 bank
Thread-Index: AQHdhu8q0CcGokiWHUqpuLsK/Y88a7dS1EUAgAK7ltA=
Date: Thu, 10 Dec 2026 02:42:03 +0000
Message-ID:
 <BJSPR01MB075626537144FF9A3DB75E3B82542@BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn>
References: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
 <20261208083558.2658-2-lianfeng.ouyang@starfivetech.com>
 <sashiko-outbox-256016@kernel.org>
In-Reply-To: <sashiko-outbox-256016@kernel.org>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJSPR01MB0756:EE_|BJSPR01MB0580:EE_
x-ms-office365-filtering-correlation-id: 1bf3b619-3ebb-482a-0c4d-08df56672c42
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|56012099006|4143699003|261009223027099003|3023799007|18002099003|22082099003|261022105027099003|10067099003|261028144727099003|261026140227099003|261102130727099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 be6fHOrg9KE28aXX2X6uP1jkheig0iJo1zmmEcPyvSAOi8bBu5U5JndF8RqfivHkPkoA7EZuI24RLEPQAAeMX0ZVbMV4aFF+XJFlb7RwrBVIVBHWIgp1ynA0JfdkiDM2DN35ZdygZnYmkiTsbHGSVA014Bn8eBIaBGkfAZcc/SsH7L1iItAuZR+h2e4ZXCi10fcch9nx9j3hSMNP92eLMo8/z7zhi8vunUzpp5tnf1nbAl5WmcvF3Y2c57WVRExDN/YLTlsv5D3ETR4bpwDfeIPfkEFVqz6t3LMsrjP10SQUd4xEpePv7d2iMq0IgtUpkmV4jPhkLqu+jKBB9VT9gm6S8Ns4FX+c4cY6Kmj1B8bfkxWNhWonLHtgtAI/bg6/8oxd9+4VX9RHxy5WNOXl+5/o5norJ2IEy0QijiHYYi3UUkXNnq9qLn2MIKRpivPczBGgkmwWUvbW4L8pfQMUq0tySJ/LE9UNiFe1d8u9jqJRPJREhW4feTLcVBCWkNLJEUUAk6YXq2m5/rEwAYXOhuGip0atpkLrQnOkvlCV/bQ6+GTlU9vI8U9nxoBZ1Pjo
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(261102130727099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TUZ3a3FETk9hY2xRdWZpaU55YTF1MjM3dzlOWWJ5Vi9nUDN0VnR1NzJ1eW54?=
 =?utf-8?B?L2xmNkQ1U0ZHZm5WQmRxbXFSb0RmSnV0cncweUpCUW1HTENuY0RxYXllL2pJ?=
 =?utf-8?B?SWlxK3d0Vmd0MWcwL0trT2VDZkJyektzbTZrNjR0aE1kM25PckJsWCt3Qkpv?=
 =?utf-8?B?MGljbUFOUXRKU3ZqdzduUk9zeVZMVFkxV2ovMjZsbjBzZnpoei9XSTYwRFcx?=
 =?utf-8?B?YUQyYVBqS2RhKzN6cFhuZkkxWVA0elBuS29vRnBtcmhzbmlaWWNKNytTTDl6?=
 =?utf-8?B?dUgySjZ4ckpjemVFTklyY01ubGYvUDZ0aUFEamV3cWZQWGNKb1daWmZPa0tX?=
 =?utf-8?B?Z3kvbW15OXgvRCtEeFBPY05ia09ZODIxTiticXNXUjhabEdjTE53dXhRZmlq?=
 =?utf-8?B?RlN4aFFhN3p2S1g3S2h4c3l4TUI2WXg4UHJtSDlqYzhYZkpQTjFrUzdJTVRo?=
 =?utf-8?B?RTFNbHY0cTA0OGh5ZVZhS0svTlIwcU1vM0UrRVVkdXZTMDdib2Y1d2VUY3p1?=
 =?utf-8?B?Smk1NHA5MG45c2FEbjFmKzFsTmE0VVBjM0c0WlBsdmFYSzI1cnBlYWtUQkh2?=
 =?utf-8?B?dHlaRVhjWEFKc3VTaTJCbDVVRG5FNVc1NlVWcDl2Y1dkTEtnL0dieG9iUGVM?=
 =?utf-8?B?TFVLd2hOUWpGcjUrN0dBTDQ0ZzFHQ3BkdkJJMGNGOWFRbWxBN2kwZk90dW5q?=
 =?utf-8?B?ZXNJejF6Q0VReW5ybXZUdFA1NXZvSHJCaGZBQUtOaU9JTzZaQXFHRUZjeUJY?=
 =?utf-8?B?c0FIZFVTbE9UeklnK05kRGxvd0pDMXUxQldkOE5ndE4xbDBuR01TY0F5N3Y1?=
 =?utf-8?B?WlA0OGdtNDdsK0ZhdEdwZDZGc3ZqSGk0Rms2VktNUHFYV0FHWUU3SEp5eGMr?=
 =?utf-8?B?WGpsYnBCZ0RmSmZiUmgrY0FESllkaTUzNlVVYzNXRTAxaFBwdkNZTy9SdWxV?=
 =?utf-8?B?Wkl6TjlBK29BNnBSQ2RkbzVGVUFZcldPemQvZ1VMaFpicXBJSmZ3NkRYZ0J4?=
 =?utf-8?B?c1pIaHJQM29NZERoS2NnK2ZSc2I5MkV3WElaMStDcmJSMUszRXhZRE5OeC81?=
 =?utf-8?B?MlF4R1g4WDF6Uk96VVRHY3d1dEdUd3o1Q3ppUU1LbzgybkFzbUhTdHZabDB6?=
 =?utf-8?B?V09FaWtYTUFTaDF6MTUrYVR5NUE4K0dUdmdVVFRiUVVUT0lmOTFYaDdjQnpX?=
 =?utf-8?B?SEFkeWEwRFUreXVHL2p3R3dkWHBUT3pweEc1czBYLzRYSFM0ekQ2Ukg5NkFm?=
 =?utf-8?B?WnZSRk9zeW5IaXJVNTlSbWMxV3N6czh4ejFvbEowQm9sRkhCZlN4YzFVM1p4?=
 =?utf-8?B?UTROSlFuWG5WSkthdk5DaHJQOE5IVmJqekMvbXNiRXBDbHRtT2h2bUJCcXFD?=
 =?utf-8?B?ZUZYTDdWOVNXc21iK3ovZVlJamtUYUpZY1pEcXgydnovMGZ5VXgzSjBlKzJG?=
 =?utf-8?B?d2JOUWpkN0lHakF2V1FtMjZ5TUdXSms4bGNPb1N4OEJKaFVhRzFjQkYweCti?=
 =?utf-8?B?ekl4Y0I3RmRNeXgzeG1ZdVZOQ3RTS0RsTFFhTjlZdFljYkRyVXhCbDhFeTNU?=
 =?utf-8?B?RTRwbmdaVEpDZERwdjFDZUV5YUZMTnFjdForRDUzcktzRllLeVY3eGRkNFNw?=
 =?utf-8?B?OGpPNGFkZTdYQ3RyZUVUdFJab3dYSlZobmJmR1dHK3dCVTJzQmF2cjhnc3lI?=
 =?utf-8?B?NE83SGtrWkp2eEU2Z0o4K3A1ei95TW03VytsUlFpVjNrM1dTdy94ZFQ3ZWFh?=
 =?utf-8?B?L1Fmb2oxNlVDeVRzZmtMVnVlTlVrVU9BOXE3QXROMmU0TjduYiswczZiRXg4?=
 =?utf-8?B?YW1GQnpPdnhDY2dXdlhSbi8xUyticzc3YUFwajdEUmw5anplVHJZaitZSEdi?=
 =?utf-8?B?YjVydVNUTGlmS2V0R2V5TitkZllsTVJxTXNtQ1ZkbWV6NmM4RWo0eUFhVmFq?=
 =?utf-8?B?Vy9SMVBDbW01akRrZk5acGY4QzRHcWNVZHpZTlZCbUJZeWV2UmhEYnNZdlZ0?=
 =?utf-8?B?cllJbG9SS2tMeW9FaS81bDJWbjJKVVkrS0NmM3h1M2RLemNRWmVRRG1rTTVa?=
 =?utf-8?B?Qkx3RnltdDFJTWhsZ0syaDFCeTdmL1BkbGxCU1dVL3l3NVVRM3pJNGpVcFEr?=
 =?utf-8?B?c2xlZS83VmFWMWcvM0RSa2twZ3VtU1VSUDRiZmNwVHFzVEtuMGNVallxOU5p?=
 =?utf-8?B?V04yM2pUaXJVZWxjaXBubmoxd3Mvd0VXckFaTUVybzljZTdnUmcvWEwzdEhy?=
 =?utf-8?B?dEVWQmxxa3dRWGQzK25uNGR2dk12SmtONWU1M2kxWHVzTnp5aDV4Z2d3RVZS?=
 =?utf-8?B?eHpBbTJEdzFtbGlHa3gwUkpMYkRNdlBwUmFteEZ2bjVORVYvYzNNc1lIZ3I2?=
 =?utf-8?Q?5HpUB3Tb1Fw1qgME=3D?=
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
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bf3b619-3ebb-482a-0c4d-08df56672c42
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:42:03.3631
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DN+A+Wl8zHy2808gZbUfMMnmjfJV+/T2EGWtoIGHvIOwO7jADahH4u3bjBsJ+JOpGYxEymSaX5ZOfLf9nfoaujI8HGR0KVheDfYoumjLQLEx7vxyZLtTlEwRn1w5R5aL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0580

DQoNCj4gLS0tLS3pgq7ku7bljp/ku7YtLS0tLQ0KPiDlj5Hku7bkuro6IHNhc2hpa28tYm90QGtl
cm5lbC5vcmcgPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+DQo+IOWPkemAgeaXtumXtDogMjAyNuW5
tDEy5pyIOOaXpSAxNjo1MA0KPiDmlLbku7bkuro6IExpYW5mZW5nIE91eWFuZyA8bGlhbmZlbmcu
b3V5YW5nQHN0YXJmaXZldGVjaC5jb20+DQo+IOaKhOmAgTogZGV2aWNldHJlZUB2Z2VyLmtlcm5l
bC5vcmc7IHJvYmhAa2VybmVsLm9yZzsgY29ub3IrZHRAa2VybmVsLm9yZw0KPiDkuLvpopg6IFJl
OiBbUEFUQ0ggMS8yXSBkdC1iaW5kaW5nczogZWRhYzogQWRkIFN0YXJGaXZlIEpIQjEwMCBSRVJJ
IGVycm9yIGJhbmsNCj4gDQo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hp
a28gQUkgcmV2aWV3IGZvdW5kIDEgcG90ZW50aWFsDQo+IGlzc3VlIHRvIGNvbnNpZGVyOg0KPiAt
IFtMb3ddIGR0LWJpbmRpbmdzOiBlZGFjOiBzdGFyZml2ZSxqaGIxMDAtcmVyaSBvbWl0cyBjbG9j
a3MgYW5kIHJlc2V0cw0KPiAgIHByb3BlcnRpZXMNCj4gLS0NCj4gDQo+IGNvbW1pdCBkYjI2OTRj
NDBlY2Y2ZjlkZThkY2ZlYThkNGY3OTczYjcyOTAxOTBlDQo+IEF1dGhvcjogTGlhbmZlbmcgT3V5
YW5nIDxsaWFuZmVuZy5vdXlhbmdAc3RhcmZpdmV0ZWNoLmNvbT4NCj4gDQo+IGR0LWJpbmRpbmdz
OiBlZGFjOiBBZGQgU3RhckZpdmUgSkhCMTAwIFJFUkkgZXJyb3IgYmFuaw0KPiANCj4gVGhpcyBj
b21taXQgYWRkcyB0aGUgRGV2aWNlIFRyZWUgYmluZGluZyBzY2hlbWEgZm9yIHRoZSBTdGFyRml2
ZSBKSEIxMDANCj4gUklTQy1WIFJBUyBFcnJvci1yZWNvcmQgUmVnaXN0ZXIgSW50ZXJmYWNlIChS
RVJJKSBlcnJvciBiYW5rcy4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2
aWNldHJlZS9iaW5kaW5ncy9lZGFjL3N0YXJmaXZlLGpoYjEwMC1yZXJpLnlhbWwNCj4gYi9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZWRhYy9zdGFyZml2ZSxqaGIxMDAtcmVyaS55
YW1sDQo+ID4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gPiBpbmRleCAwMDAwMDAwMDAwMDAwLi4x
ZjczY2YxZDAzMzg1DQo+ID4gLS0tIC9kZXYvbnVsbA0KPiA+ICsrKyBiL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy9lZGFjL3N0YXJmaXZlLGpoYjEwMC1yZXJpLnlhbWwNCj4gDQo+
IFsgLi4uIF0NCj4gDQo+ID4gK3Byb3BlcnRpZXM6DQo+ID4gKyAgY29tcGF0aWJsZToNCj4gPiAr
ICAgIGNvbnN0OiBzdGFyZml2ZSxqaGIxMDAtcmVyaQ0KPiA+ICsNCj4gPiArICByZWc6DQo+ID4g
KyAgICBtYXhJdGVtczogMQ0KPiA+ICsNCj4gPiArICBpbnRlcnJ1cHRzOg0KPiANCj4gWyAuLi4g
XQ0KPiANCj4gPiArYWRkaXRpb25hbFByb3BlcnRpZXM6IGZhbHNlDQo+IA0KPiBbU2V2ZXJpdHk6
IExvd10NCj4gU2hvdWxkIHRoaXMgYmluZGluZyBkZWNsYXJlIG9wdGlvbmFsIGNsb2NrcyBhbmQg
cmVzZXRzIHByb3BlcnRpZXM/DQoNClllcywgdGhlIEpIQjEwMCBlcnJvciBiYW5rcyBhcmUgY2xv
Y2tlZCBhbmQgcmVzZXQgYnkgdGhlIFBlcmlwaGVyYWwtMQ0KY2xvY2sgYW5kIHJlc2V0IGdlbmVy
YXRvci4gdjIsIHdoaWNoIGlzIG5vdyBhIGNvbW1vbiBiaW5kaW5nIGZvciBSRVJJDQplcnJvciBi
YW5rcyBhcyBEcmV3IHN1Z2dlc3RlZCwgYWRkcyBib3RoIHByb3BlcnRpZXMgYW5kIHJlcXVpcmVz
IHRoZW0NCmZvciBzdGFyZml2ZSxqaGIxMDAtcmVyaS4gVGhlIGRyaXZlciBsZWF2ZXMgdGhlbSBh
bG9uZSB0aG91Z2g6IHRoZSBlcnJvcg0KYmFua3MgZG8gbm90IHJlY29yZCBlcnJvcnMgd2hpbGUg
dGhlIGNsb2NrIGlzIGdhdGVkIG9yIHRoZSByZXNldCBpcw0KYXNzZXJ0ZWQsIGFuZCB0aGV5IGhh
dmUgdG8ga2VlcCByZWNvcmRpbmcgZXJyb3JzIHdoaWxlIHRoZSBkcml2ZXIgaXMgbm90DQpib3Vu
ZC4gVGhlIGNsb2NrIGRyaXZlciwgd2hpY2ggaXMgbm90IHVwc3RyZWFtIHlldCwgaGFzIHRvIGtl
ZXAgdGhlDQpjbG9jayBydW5uaW5nLg0KDQo+IA0KPiBUaGUgaW4tdHJlZSBKSEIxMDAgQ1JHIGhl
YWRlcnMgZXhwb3J0IEpIQjEwMF9QRVIxQ0xLX01BSU5fSUNHX0VOX1JBUw0KPiBpbg0KPiBpbmNs
dWRlL2R0LWJpbmRpbmdzL2Nsb2NrL3N0YXJmaXZlLGpoYjEwMC1jcmcuaCBhbmQNCj4gSkhCMTAw
X1BFUjFSU1RfTUFJTl9SU1ROX1BFUklQSDFfUkFTIGluDQo+IGluY2x1ZGUvZHQtYmluZGluZ3Mv
cmVzZXQvc3RhcmZpdmUsamhiMTAwLWNyZy5oLg0KPiANCj4gV2l0aCBhZGRpdGlvbmFsUHJvcGVy
dGllczogZmFsc2UsIGR0YnNfY2hlY2sgd2lsbCByZWplY3QgYW55IERUUyBub2RlIGZvciBhDQo+
IENSRy1nYXRlZCBSRVJJIGJhbmsgdGhhdCBzcGVjaWZpZXMgY2xvY2tzIG9yIHJlc2V0cywgd2hp
bGUgb21pdHRpbmcgdGhlbQ0KPiBsZWF2ZXMgdGhlIFJBUyBjbG9jayBhbmQgcmVzZXQgdW5tYW5h
Z2VkIChmb3IgZXhhbXBsZSwgcmlza2luZw0KPiBjbGtfZGlzYWJsZV91bnVzZWQgZ2F0aW5nIHRo
ZSBjbG9jayBvbmNlIHRoZSBDUkcgZHJpdmVyIGlzIGFkZGVkKS4NCj4gDQo+IElmIENSRy1nYXRl
ZCBwYXJ0aXRpb25zIGluc3RhbnRpYXRlIHN0YXJmaXZlLGpoYjEwMC1yZXJpLCBvcHRpb25hbCBj
bG9ja3MgYW5kDQo+IHJlc2V0cyBwcm9wZXJ0aWVzIHNob3VsZCBiZSBhZGRlZCBiZWZvcmUgaW50
ZXJydXB0czsgb3RoZXJ3aXNlLCBjbGFyaWZ5aW5nDQo+IHRoYXQgUkVSSSBiYW5rcyBoYXZlIG5v
IHNvZnR3YXJlLWNvbnRyb2xsZWQgY2xvY2tzIG9yIHJlc2V0cyB3b3VsZCBoZWxwLg0KPiANCj4g
LS0NCj4gU2FzaGlrbyBBSQ0KPiByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYxMjA4MDgzNTU4LjI2NTgtMS1saWFuZmVuZy5vdXkNCj4gYW5nQHN0YXJmaXZldGVj
aC5jb20/cGFydD0xDQo=
