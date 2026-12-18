Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634589;
	b=KptT36G0k0McMi6gTKx/scmzb//kYj7cPH2+xOKSMiRx64wM3oPd2nX4Aspx4WtPoxPz
	 3C79QJM3x1NDCeZUQBHdAd6ZXktj0VimavZx5Fo5jjhK42rIcTsTrZMVDnJpvs2H/UOUh
	 61I760SyhEkKsU/GAagl9F30ydg26MfOrGW05s4QgolBI6Fq0KnCLaytzMZ7w+wGlas0s
	 yZVPThd/uw58a7l8420KisT0CpaJtxlY/Nkv7DDZqtJh3Yg9j0hb0FQbs/e7iXwy7X54v
	 ALTp4g+eoWEMRtnykrT3evT+5HSq5EubFO+0tbbin9xAIJtqcunOP+R+vsBRnL+0l7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634589;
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
	bh=rS9aSplFs/wrplHHosVthfyeTy1DlBIymbzXDFLdXyA=;
	b=J9YDspZg+Z4YPw8XMvsGyHz1XDtC7CvPwCDatWXYbxuHBeC0llPkMc6okaH3NVAIY5r2
	 AqBouhkDXK/dGPH7f7srET1Fd1Txu3jSL8qnjXF0eM77mm+fdDIQzauwGKfOXkDl3pcGt
	 J2hU/bAz4avocIT+8pz8hudFbkBSDRU9iygFaMK5EYJub71HO3dPG4vTxxI+mDSf8pK0D
	 axciJtC5u1qzUUxinf/HYXjA58hCGwhBeEeNWuq7ZoaG8fmw6k3J3/+LMtc9e7v4ryKBy
	 cilCX+kAeEsy89H1gIsnTCWyVhy5vmFJTCZ5u3wC/GO8r1gtxfpl/435P/zReU+wJcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=lRjbKgHn;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b="Yph7R/hn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3986E606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3986E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=lRjbKgHn;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Yph7R/hn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=rS9aSplFs/wrplHHosVthfyeTy1DlBIymbzXDFLdXyA=;
 b=lRjbKgHnV7Qp3Kdc6TEh56nlkx16PryFB412lkffjD5xlk5brWTuOwUcOjl8vXZOac37gPXRJDJSTntr074VmhrQ55ZWmeUkFAJHvKkVONDyFdA0Ov/n/4e73TP2nMVaXvxwHHeJx9WV1/LDpDJ5CmNSf2eLl2/8ltPvemdEVVLDySuyUo1DSiaZZybpA4HFhJSKEuvD4ZGBSHhQj8n7Pr6Ra+4WYc5GlqnXciowwH42a3Ub1Md300kSQrA5M5MYgZD3V7mSNH+AbLrs51SApRFg5Wtz7W5az/czP8yTuJqcNqj67t9aHMlhNzGUME1LvsybJ2NiBYMwluvgd5mp0Q==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022113.outbound.protection.outlook.com [52.101.43.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 55F98A80069
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pf6/Wk/5PKP9/vl7LiTXqK/F4QQfqDtf/2FrdRObYpQ/M5D7oOmpcUUWM23qA3DEQcDxOrOd/1X3UUxOFH22X4UHGUEBTJAo6qYe0lkgTdjrGiasJHOjIN2niBquCg0UIynYz0Bhg9H8jKeRMHosVB3P0THeq0MOXi3pD1MjHKKVm0/L/Oe1ejvIk1dJspXE5zv7porKqfZKngi6ZMFVJYolyMJD5wtVXBm3Vl4iTPUUPR0KZmthwhjFBQIGRmme+eJ1fnLfjkmyyWNhxG9D9nyevABf49Ld6gE/dxBBanGgP5IkWxvycUpiZ8sLY5EJrzRhix6q2W2LrvkwsvVbuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rS9aSplFs/wrplHHosVthfyeTy1DlBIymbzXDFLdXyA=;
 b=J9FvN/BE1GYtOsESAZRqHxPqPcPF2x7Arq9KE0ujdHrQqmf1Q1CpOKcTZ807PKo1UF4W4BVYbsOtRhr861qf+oM7SBGQ9dh4YvAPttR4yFX1JcZIB1z7RqQDoCJQMApFWRhJQNNBpg0e5WsWPKQR27NnPGAzikhS6VR72KA2Y+n1kFHCUtCFqux8UI7/J6lchmd16B8MkvB30aaT/pO0v+nqBX05hRipopJYkmQJM84006wprfbc62pi86KoKgMFBzY9NBD8B4jrUwFN5lixkFnd0sf3wkeE/3tzi0T+daFpriM7hr2xoJ5kot6HwV/On9IIXR+iQjFFksBxRGH6oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rS9aSplFs/wrplHHosVthfyeTy1DlBIymbzXDFLdXyA=;
 b=Yph7R/hnRRPk8vTRK5bkQ/UWqizxNrQKGhnl2kXosm1OFUQBBFOCx0ztLR2+cRr8HMQmxQRyl+DdreO1NjobhzC+R5UI1mhHidu2HQ0Nr2TYJq00TM/dK9LQjNanIAMRHBrakjMbBKxg4wOyVsTavrZcxURAbCh9vUlGRZGGj/WdrFuhTOiTm0yZy3erWIYDhCBiWZtOtpakpTIbiumx47ibGNwvRi08pg2lFUNQ+k90PHrhJsq4Uw7K4LiEJPhIV7H1gMjn4aBbPlMXrlYuiVBEvHqLZkCP/FqPFOZt930sGXzE4TVHJnGW22TPS/68yjuQTdJm3lUlC4h5H79Xmg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:56:25 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:56:25 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v18 08/13] dpll: sit9531x: add support to get and
 set priority on input pins
Thread-Topic: [PATCH net-next v18 08/13] dpll: sit9531x: add support to get
 and set priority on input pins
Thread-Index: AQHdicHID0SkLEegfkScOeYfFVNVjLdaAoEAgAlv+QA=
Date: Fri, 18 Dec 2026 22:56:25 +0000
Message-ID: <20261218225623.61752-3-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-9-arouhi@sitime.com> <sashiko-outbox-266101@kernel.org>
In-Reply-To: <sashiko-outbox-266101@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 5f266692-5c48-4855-26cc-08df5d5a248c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 /h7J+C76WKGB7GdLR1SD/64pvo8rpXA4rPuDnWKaHPfgI3XMcwZDDAmVqNcJhKf1DzD7I+66vY9zsfmJOQcmrN2Ox8XDOf0w1xPdgarEt/Fe5O3OIi/BgtjdviA/MEsASLWrt8O9NR8nxLR82DV9OunF7GIYZ16ev4hxKYVrxytj9kKsjbJu6WhC4gQxAyf4xpsPcw1p54YfvK2Lf6bct3wTQZET/1k/JZ192Dhvx2z0H+VsVREWetGx3ZNajRiBoyc/btlf6Ft4bNrXfuGEVoOv0vpJ9cb7ai1F6n/gitUoAQf8A1lfTKs+lvAauuFBDXb/rhm6rbY4YgYsAEizDvBsr9F847zJo78aLyW3FqMP+ICDD9jLTzzT3oCwQo/bcJ0NsLxuzh/EkEwqM7UZLRhf6QwmIvW9rYsuHeRlKyY5htcO8gStw5BZ7Oo21nTTm0+PjuvLlYqCavkwXHvwYT23PQe+ZzsGMOjjk2Z27MJb5wn/Uq8aKBxF57lfyZISvghWpiyBUXLEOFfg9WWWl2JafN/h8vHVYIaa0qxWGv9snnQZ3E07Nr2UdIZvrtQhBHFBF9KPRSM0K9oYX6sniEncCaSViK9Jsp28ADOtmsU5QFKE9SPTeEHUUpRmrJ7WikW2mfHHZQ+rvf/M3JgKh6fyHU8U5BPK+xAUlvKFjM84BYxb46tD1/lqcMfBWE8zFJ7tmGD+MskvTgQRItiEJF9WPa7itJODOsyH+rcNyHA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?B4WZYx0PEsghL6QUl/3xz7WQ2Zck8YiEe14p+8qwUMkUSTckCI+aIcg2yq?=
 =?iso-8859-1?Q?Pft/jZM/I3dGuAQuwe/Ha9WNjgnHGHJN467Wpzfe4JUCc5+Llsi9Ecu3nz?=
 =?iso-8859-1?Q?T+Cbtj6l0XREtRoDGKKUYDneMYp7kOjYUU5ZbRXMti1nT+tGanSR4mUppG?=
 =?iso-8859-1?Q?z+/of3zEHpzbEa2wQr+c9AzKVozWiEm+x3vjTfS41VD5EikFUhlP5CUDy1?=
 =?iso-8859-1?Q?KR+XjJP+rvbax5CcGMhn+J5opFCFjOYmVs8wzzO1LT91PXb/N7CRsffWt5?=
 =?iso-8859-1?Q?CFNq/FfDftYwxKwQj8lFhg65qaCQjyVAcAl64hXPEjZFHkceMziQteQMfV?=
 =?iso-8859-1?Q?nOPcZFnCFalTaAtBpfQI5qDdBThKp8W1JWyWEmzBi5qszgqY5QLnWxB3TT?=
 =?iso-8859-1?Q?Zp4QxHE2eWkt7T0EMgGWOQHQ/9+nQUueDx+zDtTPwwNCtmbTJo7Q4Ub/HM?=
 =?iso-8859-1?Q?76sVhK7uopQ9cw7JHNLLJEelcnvf7Jyw2ziW4Al0BKCGy1XSmzhOd6qkmy?=
 =?iso-8859-1?Q?X3R8NpJM/30GJkL4eR2oo52phRL8NfoK5VafilspgeNsgM3JQ9VpBS+70x?=
 =?iso-8859-1?Q?oKVkffUzRI5FATBwtdpxCCyUXbGJz+a3ZagwX+QEWMUV/DhH0ubeZV0v6U?=
 =?iso-8859-1?Q?v5miRu0iWHk3BAT0xBH08okineDXfYrFIZcgSNlAnCDyumAArR6RSt2M/x?=
 =?iso-8859-1?Q?QgP9fASWBtTF9raJlWmivSFVseE6rtuhSKMZAuhtiXeyj/B2pMUIp9jhPJ?=
 =?iso-8859-1?Q?X6cgUtU0rU8oUPF8Pu15aNWYZL0P6kS78RolTYLYV7di/4zN622wbfiMiG?=
 =?iso-8859-1?Q?F6i+sVpJe4XuSFn2Z25+NZ6HiuuTIl/49AFlXJw2tW/1w5SgpIYNZJ/lSM?=
 =?iso-8859-1?Q?o56NMUUHmYZtX3JziBYMGEhlGHmT/v5U9A9/oAFJ4PvB83jI5JBGh4u0i7?=
 =?iso-8859-1?Q?rKoGQ1L7VlZwDlw7JUr4IGk11ndnHyN+VdhUCnPeCU5/+ydCJHLdHR1QkK?=
 =?iso-8859-1?Q?s47zQd5TpCv0XtrA28tw+psleTDJu04wruKaJHnHjDW2uepdreHk2bP0oG?=
 =?iso-8859-1?Q?tbeOUR0lqYMzSV12ofw3eNpM6Grg4prvWXnFnukSD10jLIb2JGw5KU/Gfy?=
 =?iso-8859-1?Q?eCaApMekPL8Y4ne39NyMZqxIx01h97KqWsYa9NE5Ojm1lKAn+Il/KzGCx/?=
 =?iso-8859-1?Q?qmq2b66TBXliePc2Bv1FJBXZkCFK7UdQLvkVuGht1rxOJBgf/RAplA+1js?=
 =?iso-8859-1?Q?a76dHz3CtwpzBiogNR8dUQ29b2TIkoSyEFAjfX9mkyKwXrDHa5tomsXv30?=
 =?iso-8859-1?Q?8KfvKZfe+kdpq4jHRBxRmUYb+jQXeILs+sAPmAt4/3M+GMgm3+7iKjGT4i?=
 =?iso-8859-1?Q?h/A7QX0fhtJT5caBMLyfD0tgRrxYR0QX2+K1FRkFTdvpx5xoPNDAcdwcjN?=
 =?iso-8859-1?Q?vZDW8iwvMRWBl0dK2OFYQreOi3SwfTTxhqivLXDIssallCcEB9pqDNl4C7?=
 =?iso-8859-1?Q?Q+MazEo3K6StP+iwovgQHeZxcuJsqRJu9stYEfW1kzoNmglvOb44uPjFiD?=
 =?iso-8859-1?Q?6OELIhlKTVJjP5q/baB5LzW3rMA+aDykZ5/M5u+extgI6QNFwmhOQ9Zcwl?=
 =?iso-8859-1?Q?WeQcZ83SqsXl6AR95oREsRyBdEfXzS7vf+BHOqk56Q48R21H9sTux1kWKZ?=
 =?iso-8859-1?Q?s81N2vTBjlKsTMdNmC7NVTGKFkm3GJ73n0eXeOZ5xUrMnFpKPMn5b5F5ts?=
 =?iso-8859-1?Q?WTueaAJFPnhXjIdC0ugUNa0tk2DECY/0ZEK9hEhHt2ZriF?=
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
	YLqCmI43Bs2eHMXqNnUKwE0EPrD+LdlpQBx5n/w1XhzjyMXPbfs+05QzGKfJjKC2n3P8rDI8ZC/DLGgu1BdhXSbPoKQI2lGbRCvZu7URgX8r4HOwZEOR4kHqu0hNh9qetO416EvNEJq68c/KEEFOwlIzCD8MwMgPOkUd4aqZZeZQxaeHnRCJVGBxmwKENVTNWa3tW11xTuyk6q6ufavRFvlbhqc0+LlomwlLAV2O9OK2cSDLxnjkjFhHRk3Db+jaqf35atkqvh04+tDbeAL/dUbKeT/SrH/M1YISLgWG5mxlLBQrDMdzol0XjHBXIt/JQlRqkLPwiHEzVdkT+vbGgA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f266692-5c48-4855-26cc-08df5d5a248c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:25.0688
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tIe8cp+9EKFX/AmHAt9vHZpV1Bjk5iyuEl9j1YJB50hqVSjW7wnzrEdHLo+QUjaxaxlATG0qLnbPB/uYQnISSA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634588-cK42thTHv6uJ
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634588;cK42thTHv6uJ;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:14 +0000, sashiko-bot@kernel.org wrote:

> > +                   return rc;
> > +   }
> > +
> >     /*
> >      * Treat a forced holdover as set by this driver only when the tabl=
e is
> >      * empty, when the driver kept it for an empty table, or when a rel=
ease
>
> [Severity: Medium]
> Can an I2C error on the SIT9531X_PLL_REG_HO_CTRL read immediately below
> leave chan with a partial sample that is not marked stale?
>
> sit9531x_chan_lock_fetch() overwrites chan->active, chan->locked,
> chan->mode, chan->routed_ref, chan->inner_lol, and chan->ho_freeze in pla=
ce
> without refreshing chan->ho_valid.  If reading SIT9531X_PLL_REG_HO_CTRL t=
hen
> fails, sit9531x_prio_table_commit() returns directly without setting
> chan->stale =3D true, allowing sit9531x_dpll_lock_status_get() to report =
an
> inconsistent lock status until the next poll succeeds.

Fixed in v19: the channel is marked stale.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
