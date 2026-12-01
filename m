Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169125;
	b=X1tmXP/T6oASY7z/hZU00Ar7oxC6APGS0Z9TKtdl0/qbOExMmD8K0fap1zvEBgw4WdZi
	 2qsz0cGTBLkdswjWzPPtJ/kT9UJdQ/ARiJd4/eWST6+rpO36g1qseOvT+ndWQEbHIdAmW
	 AQ0voxpqgUUswKMEGugGB9OldeaMFLqhw2+GoQNmUerMMkDve1R0VIJ4nNeZQ7IXrtcQv
	 LcrOvmiuMYDGHgx8oK2onwh7mfSE3OBWUrQPRZxviAT5/AH+wvhvEKfjKvsha2hP10phw
	 5Dpdr72y2oE08O3BUhkRwq2TbefUsn2tzqqTnZLV9Idu3N1PLe03vRqpt5BQgrDQwQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169125;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=tIYK7no0kIUBVfoKWw0w6MbA8HrKf+XtYAT+FpJ6gmE=;
	b=StN7NyiqmgCRcY7qjgkAmn7Ur57W8immPDDsOXug3AKEgeIrhaOdWSS75yTqglIeLkDs
	 t9B5jAhMBDx8PpVXtDwpQZNVYGAg8VObUO1Nw7ZJOFQAQPXcrrLdTc/MDQ+klfGkmGaC6
	 bXcIhRNgPqHzATEUEfhomwEKS+9wo3BOx7LC2s7zC8z8lp4+wC9prIg7che8WSHPpV6Nr
	 /GF3o0F4qkxTqI+dGxj0a3NeP4pDXu5cJUPaLoFs31/yMduNHkIz20HQVAz9II000yADt
	 w8tbZYjpxE/XpVaPno3L5IxqOYyH9x7wBY0VQ1dnwB0/yaw+Tw3tQT9tWWaU3wH2J2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=aGpVHJqi;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=iXBT6vq7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C873A606B4A6
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C873A606B4A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=aGpVHJqi;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=iXBT6vq7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=tIYK7no0kIUBVfoKWw0w6MbA8HrKf+XtYAT+FpJ6gmE=;
 b=aGpVHJqid/0G6cc3slciH6k5FyHJ7FqJWJKEJxzIW1fOEWzQpg5wZcu5Qfb5Xg7vzfn3aSrpS6HDTqk4ZOwoYcNKdIXWoeN5L1shC6qZwEWB3mmsJopVv5GPHk42Mi/WYqzVMR0EgdbLvtKOtgbNMrXyHsWQWkg8NOJyMCBTxbczltDgjIoyqe90kDSxOTVF4kuzQhDyKS/sL+4VE1lmKCO7dPU6p5okyAryAW943NAlxuxXZkvfdZEDXoyP6BYzAcTmiV4/PLRLT15NOieCcpfDPxKX357Ol9KWSyYBFxev1wQHtzwUhLAGqssSz7GcUILtxXa+1VVDyJjhr/8rVQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020077.outbound.protection.outlook.com [52.101.56.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id A433E780072
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yi0lIfOifmCaIhrWd8/rE9yoCwcBGxhY/Ls59ppBAnsAEiwnii9a7r5GFNueOkzZnEa+3wEm5yKM/ak4Lolap/x79EIGZ3DVJgasywMeT84s6sMs3rxV3S0hxJDw1oEcEZhaXJ720XeIKps38yCPrl4TW8zLdtpbs4eeb8cD2438BMZMh+rwTUzKLlqLeREi23qmgfUDIps/9wzzUJEJMQ2DPa3sES6PDDYSd3phjFe2MwPCjwfX99zfmCtsnwvKg5qjsjcVuP8DLZCSk3mAp0Zf2IXDOzk4+KhO1Fx8IuvgtSuTgh8uBh9UoWt7eF7YW58lMewaZitMR21NPpby5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tIYK7no0kIUBVfoKWw0w6MbA8HrKf+XtYAT+FpJ6gmE=;
 b=LK0Fd7x2d9TqHIG5pekNWzbl+UC0XSDICmNLbKAZxmr5kdvrHcgQGm5/CjDh1+TFoL411juENm5OvvR+fcjJMueDfyVG3yaTqnmBxeJqF3Js69Sj28nLoBmQkpBgYBxT9cIBo4Jn8SFFOEvOcukX3IA+CxpSnhOiS2MxPU/WEgeJoOgat4e6JVpuUt93phU99YeyBfH1FoFoW5X5hqkTyb55fsEvHp6AqQFmEs1bienUQgJ787DnVACwX6aJDBJhr6toZP1OZGv96MRPCZhvGe2hNIpW7ZE9Or3JqzPVUTe6VI/wO4iS3YwZAxniKondI/HZ4F4cxeAXLldaDzpPSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tIYK7no0kIUBVfoKWw0w6MbA8HrKf+XtYAT+FpJ6gmE=;
 b=iXBT6vq7wFm4ieUlmcam1UYBfFQApLMphZjMm13KPh6LLg7LrypkR7Lc0jI+sTIkYrEeDCM90eDvVTD/JAtXXb3k9xNyRLNjAYNm0WJJ3Ub1/1fjnsF9WcUqSu/LF9U88whsWP4QiQhnR5FoVwWBVMt20dHbhYrA0t6mKmq4PZaGktf+JZAeQeEC21EGAeIxgSz4tqzb1u6iRMokvHkXOA8r3G2ov9KRsyy0RRecoW7WxUtUcMN2GxVhXPxDeheP5+DrPc4AoBFjcdiw2zUiQmTfRzFbRxs0VKdvXBBYUoZgLqiao8dQYeaBTdQB0CS+/JM2fNfXDii9Sh1efruuow==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:54 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:54 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v16 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Topic: [PATCH net-next v16 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Index: AQHdeHltejn5SXtNw0OgFe5aWWGKarc3lGMAgBFYhwA=
Date: Tue, 1 Dec 2026 23:51:53 +0000
Message-ID: <20261201235150.96443-7-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-14-arouhi@sitime.com>
 <sashiko-outbox-226329@kernel.org>
In-Reply-To: <sashiko-outbox-226329@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: 0b749788-5346-402c-71f5-08df500613c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|5023799004|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|4143699003|13003099007;
x-microsoft-antispam-message-info:
 AAQE0SykVPnxDS29AkvbNm8kuOuvHixhFlDs7+owesKkR6MV1mBCv/NlmpFwVMcL4vLupt2odMSkHI/Kv+fCcu67ziVnZeL17IGC7wxNCfEeSEFdBRA+M8n2IF1SUFra4j90QLzbAPI6g6Am0jPo87Ynzi22ob4guO3AW+/bjSYxzllU0efFh/672/iEhmTwXWq2gZMoKsqJwK2WhHmnNMwMhTvkM9Q07pf0y52bdZF80012gtcyEl/+ckuFLSk0MbzCsWzJpMqJcP6KyoXvDz4E4qLdZFehKvuXDXduhoxDqN1gyw7Rc+OVsbPoyylrSXJ7v3odzPVO++i+CNN2VD4NizC2p/aphHVTCpevifuMtqwasVkYoXJeSqrZSbKPPD+2qhuTwbhfpAoDaqTnm4ciXmeqo4+r/uZPBcdxsyZEci4pvrSAxIjNRuCH1qY/4fUmTtYRcaedXsf3Y5vIJHOr6GWU5D30rt1GW0crkoSOh/eYQh+2f3ld9Q5pjNFrMsF6Vgm5VCEbAEKUMnTLFk0WAAzm1X/tXaHyaRB6cwDTNrs6UP3RJ69N5epGCJG1fw8caB+JLvX978VtqjOlhuvSNOpdhW9wD29JN8oZGhj8991sO4ISSWfPIWvP7n4kPVqWPD37u/wvUNgjBvJh9O70bSEngQPM+WjeHgI7txw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(5023799004)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(4143699003)(13003099007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?SVx/mir9O+nYMEAl/0ilQdfKrVo9Za6uKT5kuLF6h36OxGvrhxQUo2rXxX?=
 =?iso-8859-1?Q?bymWTqV2wjEXjNw0GoSSi1fup/dg6vhApL6NOyF49p3fnezWGaYcJTt0AX?=
 =?iso-8859-1?Q?G+aJwFQ2A6LJmMfa2sbeSbF6DObNO2X+IlTjrN7KGGo32376jpvQXQpMIB?=
 =?iso-8859-1?Q?mESuYB1N5AwSD6KG1tcdU05l+WwiioISPldoysnkGKHNjZRA8gctRv1vLE?=
 =?iso-8859-1?Q?pPiIo5+JYJo6195XRtUe0Nlv/wc7w5bYVbCapC/PrFTiQYjsPGvPGLXauc?=
 =?iso-8859-1?Q?8UHBPgMu5c/17lzCS89ESS/A8TA6B/ufgpfpkujbdHiaafA8aUcRB2NRFk?=
 =?iso-8859-1?Q?9DEealIgqKjPX3W5lTDqA+vSOqSTf/n5hoUfYV6CUDkIX4nX31eMx+C+ff?=
 =?iso-8859-1?Q?aBKC5NIZrsd8T1hoTC/cYqjetBcjb5iWQrBbl/L+FNWn1XSnM11q8SQDZI?=
 =?iso-8859-1?Q?Ll/GLbAIiFsmzdmn5vw8m4CPZORO3IY9k3Q5KC1K9Kpl5Wfq8FJMns9jef?=
 =?iso-8859-1?Q?8Y4RXVzwfkm0Qepk3r+OI6P/w71855hkIv48xIK5V/CrKp+Ta/RgSUmcPf?=
 =?iso-8859-1?Q?2DbliZt0ffRdUPzu3MDJPSTwkU2CTjTMOnA6E85raBctHwOCjw/deihjTU?=
 =?iso-8859-1?Q?+vpM035HpmqnanAw0It5Z/x/DeQC2esDU2ItGdpbetMhEl33TemDTpv7WW?=
 =?iso-8859-1?Q?jvv/LvaYptclg9dqb/SsdcC/x2mbWFPwORz+R/MOtbRpEv7RiOC3n3EMI/?=
 =?iso-8859-1?Q?SK8z5sMZgfaX+K8BcbhUmxJWj8GQiKpF/GAViFkz6EJe8SGwgARZIzBsRS?=
 =?iso-8859-1?Q?Ve7Z/OcWho5UUAdbmbVecihtbwHBl1qV6NJbkTxXiEmlnGnqvEmorrUIQT?=
 =?iso-8859-1?Q?9uVDSJtozEe0hTJehUNhi6k4nP5KMiW1ClNlGxPf6aE9GXOI7GlL1dzAug?=
 =?iso-8859-1?Q?IgajJFo+hvrPhYP8p0HFjRIIWp2n2LaNl5I7iEQYSTnq6O6KfwyA30PE2E?=
 =?iso-8859-1?Q?+dEIMEHVFr2qN0bb7clFw3qdS2/kHERsuguDQ+9XD5+osFfljl91+mhrS6?=
 =?iso-8859-1?Q?/+rNtF5wuQYy8y3w9/rzJbUL6oOHscTfXzEadOk5LGl9GDuNHMHCTd97RU?=
 =?iso-8859-1?Q?zldxpye4aawSWXGe4CRp0xNhdZiXSRoCzEyPknNwFH4VWhuT768n1dELel?=
 =?iso-8859-1?Q?c8KPIi+zv+bAOfEsBCvEJ+oEYqYWxIKCT1EHhCuHJLCkTDzrmbH+SownRT?=
 =?iso-8859-1?Q?r5w7qOm+W1hzTxlTv8eTizUjzDQ+5IvHBmIf5jq4h+0gCuAlne8B/a5t/w?=
 =?iso-8859-1?Q?HFm1n4fpyHdBzqEEKs430+gDaB+H6wfeFiK9v3ApkXfuVYbnJrMmGxfOC6?=
 =?iso-8859-1?Q?JJSnR9SihHex7Ef9dzz6H/ktPb7CB4HDn3aG6RQIMZQwcuPe4/0Hlrgocm?=
 =?iso-8859-1?Q?xbFpbzU8AOZuGGslPWevONj7u+EBQfbeH0NpPAIisj9Fogn2IVY8VsvGgG?=
 =?iso-8859-1?Q?jw/1XNb+FsLRxhOMlJPV/xpKw6AoJ78KXeXdqkMB9fZa4qJy2c1O25yM78?=
 =?iso-8859-1?Q?8W+w2nQzfz8fUmNWO5s0QCYE3ymeQdQCk8zsBDDpxRzlrBGyUsPpYbBote?=
 =?iso-8859-1?Q?G7mPCHUYO32F7xJnk2LE9xCQR9sRCVHeDtIXKcn1Kqbj73F9SklhWnnFJH?=
 =?iso-8859-1?Q?aacU3ywprSSO/wlup7xPuC4UAnRsBgnGIAGdoWUpMkV/v7oQ9UoxKQGmKK?=
 =?iso-8859-1?Q?tEpIdJXkauOkF861NjPrOBCzYbuEi77D/KFxGVA8HhjWKA?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-Exchange-RoutingPolicyChecked:
	n03SBQ0jq6hBuKxQ9plpNZp/JYHxOR+bWL/0A9+KhytSvEq7nGcSOnJLTSt8pvXqIFn8inL61FYrlFWsb8Db6qOLRH+Ix5dZ2R0lCkXT3rNjPEZEs4SiShFSxpI0z0FL7LvrZ1VDbH9EiIfW1wTQMwVk6qz/r4K+vfTJaNxcMNTp9XlT8qT/ZJQWIWiP0aOBRvcevYZeTMKG0qYxM6xSIfqzD/D18iSxNh2WPZw4xrOBfgGnpBvh+wx9eEz7jdQLy8wWmZJHacKuOE/S9pHd3rMrGRAcYAVVh5VOxBIXimOSqnnT/kzAN3GGAyiqbW6xpDtqHZosEButGn6TLuNDnQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b749788-5346-402c-71f5-08df500613c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:54.0122
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zilVnPThEP3UhHIr4yQhQ5Xnheled52VG0BD+F++MOjBP+rIRpdvE/d9u6mwREoHq7eynoNRVs8SQuE2OoHPgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169122-9-wdALW4y0Vj
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169122;9-wdALW4y0Vj;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:34 +0000, sashiko-bot@kernel.org wrote:

> > +           sitdev->intsync_partial =3D true;
> > +           sitdev->intsync_foreign =3D false;
> > +   }
> > +
> > +   return 0;
> > +}
>
> [Severity: Medium]
> As reported by Jakub Kicinski on v15 [1], does sit9531x_intsync_readback(=
)
> clobber the freshly scanned hardware profile on resume whenever
> sitdev->intsync_partial was set before suspend?
>
> sit9531x_resume() calls sit9531x_intsync_readback() without clearing
> sitdev->intsync_partial first.  If the reloaded hardware profile has no
> INTSYNC source, sit9531x_intsync_readback() restores the stale pre-suspen=
d
> partial record, blocking other PLLs from connecting INTSYNC (-EBUSY).  If
> the reloaded profile has the same PLL actively driving INTSYNC, it forces
> sitdev->intsync_partial back to true, causing sit9531x_intsync_owner() to
> return -1 and the source pin to report DPLL_PIN_STATE_DISCONNECTED.
>
> Also, if INTSYNC was driven before suspend with a destination PLL locked =
to
> it and the reloaded profile disables INTSYNC, sit9531x_resume() does not =
set
> chan->intsync_dropped, so sit9531x_intsync_driven() continues returning t=
rue
> from the pre-suspend sample until the periodic poll runs.

The partial record is kept over resume as over any readback: it is the
only trace that the latched state may differ from what the page reads,
and a disconnect on that PLL's source pin clears it. No change there.
v17 resume reads each PLL's lock state again before the INTSYNC
readback, so a destination is not reported locked to the line from a
sample taken before suspend.

> > +                   rc =3D sit9531x_pll_small_update(sitdev, src_pll_id=
x);
> > +                   if (rc && owner_kept)
> > +                           *owner_kept =3D true;
> > +                   goto relock;
> > +           }
> > +   }
>
> [Severity: Medium]
> If clearing SIT9531X_REG_INTSYNC_GLOBAL or latching
> SIT9531X_REG_GLOBAL_UPDATE fails when the EXT page already holds the disa=
ble
> pattern (off =3D=3D true, for example after an earlier partial disable or=
 failed
> enable rollback), does the "if (off)" branch overwrite rc with 0 when
> sit9531x_pll_small_update() succeeds?
>
> __sit9531x_intsync_disable() then returns 0 even though the global enable=
 bit
> was never cleared or latched.  In
> sit9531x_dpll_intsync_src_state_on_dpll_set(), rc =3D=3D 0 clears
> sitdev->intsync_partial before calling sit9531x_intsync_readback(); with =
the
> global enable bit still set and no EXT page holding the enable pattern,
> sit9531x_intsync_src_detect() sets sitdev->intsync_foreign =3D true and l=
ocks
> out all future INTSYNC connects.

In v17 a failed clear of the global enable writes back the value read
and returns the error at once, before the off branch. After a failed
GLOBAL_UPDATE the global enable reads clear, so the readback finds no
enable set and does not mark the line foreign. The 0 is right. The EXT
page of the PLL on record holds the disable pattern only after an
earlier enable or disable failed part way, and both write that page only
after the global enable is cleared and latched. The line was therefore
not driven before this call, and the failed latch here does not change
that.

> > +                   sitdev->intsync_stale =3D true;
> > +           }
> > +   } else if (changed && detect_rc && sitdev->intsync_conflict) {
> > +           sitdev->intsync_stale =3D true;
> > +           sitdev->intsync_ntf_pending =3D true;
> > +   }
>
> [Severity: Medium]
> When sit9531x_intsync_enable() or sit9531x_intsync_disable() fails, can t=
his
> error recovery leave a false partial record wedged or falsely report an
> active source as disconnected?
>
> Because setting sitdev->intsync_stale =3D true is in an "else if (detect_=
rc)"
> branch, if sit9531x_intsync_enable() fails (even after a clean rollback) =
and
> sit9531x_intsync_src_detect() also hits a transient bus error (detect_rc =
!=3D
> 0), the first branch sets sitdev->intsync_src =3D sitdpll->id and
> sitdev->intsync_partial =3D true while leaving sitdev->intsync_stale fals=
e, so
> sit9531x_intsync_refresh() never re-reads the hardware.
>
> Conversely, on DPLL_PIN_STATE_DISCONNECTED, if the very first write to
> SIT9531X_REG_INTSYNC_GLOBAL in __sit9531x_intsync_disable() fails before =
any
> register is changed and unlocking the debug window in restore_global also
> fails, *owner_kept is set to true; even when sit9531x_intsync_readback()
> then succeeds and sees that the PLL is still a complete, active source,
> "if (owner_kept || ...)" forces sitdev->intsync_partial =3D true and emit=
s a
> notification reporting the source pin as disconnected while the PLL is st=
ill
> driving the line.

The second case no longer happens: in v17 a failed first write of the
global enable returns before owner_kept can be set, so a disconnect that
changed nothing records no partial source. The first case is unchanged.
It takes a failed enable and a failed read of the pages, and the partial
record it leaves refuses connects on other PLLs until a disconnect on
this PLL's source pin clears it.

> > +                                             SIT9531X_INTSYNC_PIN_ID,
> > +                                             state);
> > +   mutex_unlock(&sitdev->multiop_lock);
> > +
> > +   return 0;
> > +}
>
> [Severity: Medium]
> As reported by Jakub Kicinski on v15 [2], should
> sit9531x_dpll_intsync_dst_state_on_dpll_get() (and
> sit9531x_dpll_pin_snapshot()) force *state =3D DPLL_PIN_STATE_DISCONNECTE=
D
> when sitdev->intsync_src =3D=3D sitdpll->id?
>
> When sitdev->intsync_partial is true on a PLL whose priority table or man=
ual
> selection also lists INTSYNC, both the source pin and the destination pin=
 on
> that PLL report DPLL_PIN_STATE_DISCONNECTED.  Connecting the source pin o=
n
> that PLL then fails in sit9531x_dpll_intsync_src_state_on_dpll_set() via
> sit9531x_dpll_intsync_selected() with -EBUSY ("PLL selects INTSYNC as a
> reference; it cannot drive it"), while hiding that the destination pin is
> actually selectable (or connected in manual mode).
>
> [1] https://lore.kernel.org/r/20261117021827.2220456-1-kuba@kernel.org
> [2] https://lore.kernel.org/r/20261117021827.2220456-1-kuba@kernel.org

No change. The v17 pin-state contract states the case: the destination
pin is DISCONNECTED on the PLL recorded as the source, whole or partial.
A disconnect on that PLL's source pin clears a partial record, and the
destination pin then reports its selection.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
