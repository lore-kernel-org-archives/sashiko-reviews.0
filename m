Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634589;
	b=BwRl45eB/tIJScy0b46bVkPcg+YceHaIw+3bD0X6yA5OjkeQ73d2VuFi7W1ek35vhzaj
	 gfc9eNZ7z5AqPigxO4NP5m72f5d+LubS0heUIubHnBsGr5Y+/lqJ9ciKsSqDSQike3R46
	 sJ8TYLv6pU7zINwo9UKzMjPp+CUTx9kvdRj2eMfRRA7TzkUFHFalbA8vb+7qOPsQoRsUh
	 lKxA/PipNmm3lSdgYSmrOtMr4WwRj1IcvlmIJMlbiRn0GRqjw494/IUNA0QshP1Jw1aq8
	 m/aM5B21rsMfmn/ofmuMN+IbJutfi0x99e5VzLDdcZNcLWlB4RdylnLjMsJMhpyuOQA==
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
	bh=9GfXUp/P9Vr6rFqGfSrpTTZVWb+aHaN0c5OH0Tlhwa4=;
	b=3HMEzyIrnEoXKOQXfuOdJx7cCB4pEi9axcUdjQjdv1uG4qWgAb7tq6i7fTlIYYmt1R1C
	 v9JYZk9NOGuVomRpPtr9sdXxcYD648oCtbCNnA6/BOuoqkb4Irphh15UtkISdXMJZKMNT
	 PtXQ6droy2nVL9EsZ0l5KkvJrsoA8Oh6zA7vefZKNKgWIlF05R/V/TfBvQOIsVdt3PA8R
	 xPG5OfWLZId+OFonWlEoP93pcCGMz1bGppHoOjosSCyIFaH6uM3i+4aVy/H4ztu/cyfnq
	 qp7YIllP7B1xhCl4XdZ6dD9YxszW2NHqRvhl8zPZPTwqAlB7yCiH89UV9S2O0VfWI8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=mluOTCiK;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Za13ncRS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1821D606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1821D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=mluOTCiK;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Za13ncRS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=9GfXUp/P9Vr6rFqGfSrpTTZVWb+aHaN0c5OH0Tlhwa4=;
 b=mluOTCiKYHjznikuwxgMqd8jLEUVd7mqg8ieyc8SBCjW8isl4+IuDrDweVwR24B9vHMQ2N9fA1PgyU6ZxDZFZWNKzp2I4TddXMQSbeETpcPidOSwJpD6bF45CL9fyfAV7rDn93gsVOc5xMnaK1GYQiM9M3847yt1M09PKa/ITZOhOnUiBU+7d9B2MbpZKRU1q+m0+cGuJliE5egfjRpMl+4RLgEZglI0lxdh09BBkQ5k3PLQzhbh3CmQcn1Crrlkst1qFyEARrdSdtJfWQtCT6NwKDW5JnHT4JhXN188Iakq28TFZth4rNsqXWuNfLuYBmfNL4nRUT00Y8tKei+RrA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022113.outbound.protection.outlook.com [52.101.43.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 10EB9A8006C
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vbeqbs0qs2DkBL+EB4gsgHlk836ozvMk8tsu1INyN/m3T0YGcciUbjjGu9mADQAJAWPeh7MiZjIuVyL6BwiEij3Gm/9p+tNMbe7/BT0E5VdrKavPg5XqVbT/L2FpkZoyS8bAoGtaGhBfIEP1PnCps2b6uLySQlWrWxCoNSHRPlvCMKvk5Znyzl7DfOF8j9lgroeXM6U6P7Z+zCwnMRsvL/Z/0/rfj9wWnn3YippPJIxP4v7D0f3GBfwK7d0heDWIbeDI4SvDjgBqZAY2dupxiihkszDcnsBRlvPM/4vd3mJshCbiTDFh1ubCEb1dUBt+QXEyo6GKURPidJ0qAbKUGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9GfXUp/P9Vr6rFqGfSrpTTZVWb+aHaN0c5OH0Tlhwa4=;
 b=OEltr3ur5ExMrXSyrbWBSE8JwD59TQJJB0veuQ323SlkT+3zAVRLN/BpUwnWUgC4c+P2bh0fllKfpNqhAhqx4jZgT92RKgfUsOesz+kDP/CLnuyrUZOMvPj7e2pkEJamQzVx8khX/lCRAlExASuP/Efb55rXWVQyQbkxlKpkrhmdV8Byatfs0nfC6K65B7TBF/woOuADaXFghGejUvjCfnh4LZxKyawXsSfCq8LUBGuHdsdys0rQeDGwpxw6VUNyShd6GD8puPEtlNC86R+Gh2/BSVxMgDtAO7o161SuyN5/i1/zURiLa2LPM7PtPJX/gcTcPfSiDOuJULIewXGZwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9GfXUp/P9Vr6rFqGfSrpTTZVWb+aHaN0c5OH0Tlhwa4=;
 b=Za13ncRS30ju5hxdYGAc///xyrhCdpDP3h43gegzipefs04mHSNpET4RVkyiWR1nrVuKvcohOTYGqk1SOSVfGVAeuGQmbtfJzQeTM+hzPmXVSEBrB42RBQ6O0kt+TJzjAySC3v16VM8sRoGvOV68NEHE1BvNzkRJBnXmaFsbqZU5Uj7h5HDCJnIn50684zcffcHlbyxNA6+geFbdqzvIgjGXpTEX0soJHwan+4d7oYxdWzW2REMbMQl8+Jj+SEViV6rYV/9jDAyiu38OT42imU6jAHPrSYh+6vvjGGyv1lo/kt84Xr3xT3QlO6QX9lPlXdXuWpYv1LLIMYE/5UxLeg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:56:24 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:56:24 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v18 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Topic: [PATCH net-next v18 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Index: AQHdicHHLchpt1N2qU+Y3rZ+sV0QirdaAoCAgAlv+AA=
Date: Fri, 18 Dec 2026 22:56:23 +0000
Message-ID: <20261218225623.61752-1-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-7-arouhi@sitime.com> <sashiko-outbox-266099@kernel.org>
In-Reply-To: <sashiko-outbox-266099@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: d0358e5f-8075-48c9-499c-08df5d5a23dd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261022113327099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261009223027099003|6133799003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 w8Q4atc3/8O89CQosv3GIn2GpAMipUgFHcEmgNOiotJLN8Os80jMGXdYqewEOiDaMTmt61idaXMOjqNZ+2rdge2/kxLcSGd5L0yqaE++btLE7+fBx00LoEXvWJEQNfxDARKkM4i2FfwtRw2l2eE2qSpzhp5J5NHEKJL0RPs6RBWsyrjLX3McfS7VUjmHfbIspLNwHRxRHSEoOlSDBxe9ANn1pQZnXkx48dYdmvTAo5AJrPloD9RkM/0gO8cDvTmi02N9V65FpKh8sIFD+uMxiFbI/nk/mpBl8HWKUcJ8UHb3rRCsMa28txP4Xl/zJNQd2LRQ7lIBLcZlmzLMeK0vsPod1AMWeQ/fKfwMMieWwisThlfDbsM62LcrCd+tLPgD3AH8+uIxOOgVIl9YHQ0Fk2ux32/ibQO0V1OSa6+WUVU4hORPn8v/K/NO2woM9uReusLH3lIqQOVCk8YykjRpSqYuRfNN2dZmCedSKO4pdkv3rpqdvdlI2nase7ddMCopCsiime7P2HAjKnH9mOsGEX+eU5epfEvqMosQkjyK4hCEEyug/NLP4gwyEYc8yjgqD2e+vXljo33P9TdZ3ukZMupfESx53P/BJKW55cfTnlqZW5vW9lbsl50d/d3Nu7GO4uFqiefbNeLe7n54jKR0WpxHC2TbHn+hCqXhlWHpO8w=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Th8fG7BSNTwfL0g2fjshM5dbMaVOGmZ+8CBpNdMbo0EAn+RJo+oYTYSrt6?=
 =?iso-8859-1?Q?HtCbgaMluhl4VZwIs4nW1hXrNu74cxzOeU1C8OxvzARB/wtElvevmbgjpM?=
 =?iso-8859-1?Q?RdI8HQpYNxBEhWJihbDC82cIvvuTQ6to5TwpNvJ7sc/1HEj0sDRLC814Bj?=
 =?iso-8859-1?Q?UGF+ZuCyucHn4MnPLSaEGoFK5v3lOIqDnVO2dVO1aCsgBttCW5tQEnHn7T?=
 =?iso-8859-1?Q?3gxyA2d2OHHllMkSllbA8zEdpoW6KjxHM0Y5irVk7eO+9SOKq1FHndrs52?=
 =?iso-8859-1?Q?TgdO3XHljCbpH/UZv44RcMCnmM6W9Nq81hL4eEqSLnEe7qPuIaMYohEAOB?=
 =?iso-8859-1?Q?rBo44vjqcdjCLrkQ6A4UX6H9V9yFIuS/nv/OFXaxYc63y35kv6jw6cfmR6?=
 =?iso-8859-1?Q?JiHPpcLlZkt/wajWmz8CfnOMAPaq5wq0lp2zVEBVHFuHMgQihqpKE/d2nk?=
 =?iso-8859-1?Q?dNHov6d+XcGOdytEZnsOeRPEaDmwNimGNrGVBEcgbOYxJpbS/cTetYiqbL?=
 =?iso-8859-1?Q?e81FRiERmrHQ3zOsA/JsS8RCaT7MUpRh8KqRviJCQ2p3vKR8o6W7v9NJbI?=
 =?iso-8859-1?Q?TtsqY7BJClQtZlq554rrlBkO2vjzV60TjWeSgmrJpd17/StA7pjSDNII40?=
 =?iso-8859-1?Q?ftexdd2gRDtzxELvCULdmfbhjHujcXvSWOZJlKYoeB/265MCO08oglADyU?=
 =?iso-8859-1?Q?zR1MGhh5ZjrFXIxX4Ao/whs5kLsapGHWjeMvdCbOUabGMZcDKD8rYS/mFd?=
 =?iso-8859-1?Q?xc4SiWlBSPNVwufipNZktfL3wT9vBb4xTrcmUS+itjRd590PsmZGBU0/Yz?=
 =?iso-8859-1?Q?l3JmnySAIKoKOZQzQuGo0gstlBBual4avgMSm3osgsUppU7QBvAMh9LWWd?=
 =?iso-8859-1?Q?0ZN9qkUZOpOYPi1GNw25XuiX0yluYFffpOq8hxp5Amzz8T9y4T00n3wDZN?=
 =?iso-8859-1?Q?cV9ni0oYGWGCKZ9ZGQhhzCAkoK1pOAlkNHOS1Pv0PpzTZS8D8HcapvUq4z?=
 =?iso-8859-1?Q?tw0Gz3lHSuR3uMpgZCGcsnshjgjoaa32fTieR5LkMQV1UC4kDs+84PaYY2?=
 =?iso-8859-1?Q?/Z7fi6HrdY7srLYqsFmD4NEGkpnZuG2z2+DVp7KgN0qILIZyuaO4e4om01?=
 =?iso-8859-1?Q?Fy3ehbfpLvhb4vnK+cBiG6fWlYE0xDS0xVUjIZg7PnEe3FN2UX74cFDk2n?=
 =?iso-8859-1?Q?32q4mRPo4y8WnDPjJ+apUDcURCtjKU4X0TTsOyNe4e2YyuNoZ1qYdEtmdG?=
 =?iso-8859-1?Q?zCA/W2uPzgXxIAmAThvzQO2KuoJfN2r70inTcx8LXKNrp7aTYOp+oM4HAA?=
 =?iso-8859-1?Q?ZnjRl1pG1KKMD5ZqT1UE/INeiPsXm5mDhofDf951PKaMfomSGj9bI/xwmN?=
 =?iso-8859-1?Q?zkC1tXhbiceklPCBB0w5GyHj6NL6npwLnoEYkFtMda4j4YP3iTy0OF6CXU?=
 =?iso-8859-1?Q?y5up3OuMAnEd67xQDGiZP3R03X1+HZiq37QzSlq+T64/O5b6+BEouL7x+C?=
 =?iso-8859-1?Q?clO+2cynH+dqjWVzbkEctcLNeTq060kmy5jQeGUM5SsIjo0zKrzFSJa2Z3?=
 =?iso-8859-1?Q?+d13XA9U8og5dYo6YElrqUHLkje2GrgegqGlmglAmVSL5qPGwtPMOwOlVi?=
 =?iso-8859-1?Q?rVDaUYqN00ECV2C5IoBj94QhsQjpdSPXboxwWejsbVXzr+fi8XJ7Ocs9qJ?=
 =?iso-8859-1?Q?/XaZeA+DjJGshfcfA7EtXQEy6QYRVf0mSyLF6p/k423vwuw5tukhNKiomJ?=
 =?iso-8859-1?Q?aAszowe9+KddTs6jHGYRpWznqc/IhoGCc99V+IBu5AmhWPnRu+XvrMyUsT?=
 =?iso-8859-1?Q?UWj659o1UQ=3D=3D?=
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
	KKN/Hb03cT6zUgHcD2mSk4fS+Z5vD/8M6KHaIgBMDmOeESuEIubnFwkNTEc1nbvETixTxVh2cMhlPoHt8KMvzLbqmBH1NZaaGFdEEr9o5+PRCPZ6f9V4r5tb9vPc/CiCdDIGD8LndgvRNGD5zW+QTolN2VpIjInhgNTuO2/6CiEST7swi+ZVTaqtfLSa1azhxECxdmQ9h7l6vVXg775ppw1qPF4JwOOVYfezYxuVdeK08zGjCxTuubEyGfK2H5Gigukk7U7DyRy0jxt+oSshL3M2HZjjbBRD+oyHzvhemy97kbZcIy+XfhodHowbmsb+/cOA6nTsfe8vQR5jcwYz5Q==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0358e5f-8075-48c9-499c-08df5d5a23dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:23.9473
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lS7DnGCnZa504DPLkPoY8/YsSA2FPFTiCL4YGI8HfQ2GGxFs9n6VXLsnCJEHV1wRjJLcetDCuZu4jiecTJKklA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634587-DX2ecaROZFvx
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634587;DX2ecaROZFvx;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:13 +0000, sashiko-bot@kernel.org wrote:

> > +           dev_warn_ratelimited(sitdev->dev,
> > +                                "Failed to clear notifications: %d\n",
> > +                                rc);
> > +   sit9531x_dev_ref_states_update(sitdev);
> > +   sit9531x_dev_chan_states_update(sitdev);
> > +   mutex_unlock(&sitdev->multiop_lock);
>
> [Severity: Medium]
> Does holding multiop_lock across the entire I2C polling burst defeat the
> poll cache and stall the DPLL subsystem?
>
> sit9531x_dpll_lock_status_get() acquires the same multiop_lock just to re=
ad
> the cached chan fields, and the DPLL netlink get and dump handlers
> (dpll_pre_doit() and dpll_nl_device_get_dumpit()) call lock_status_get()
> while holding the global dpll_lock.  When a netlink query overlaps a 500 =
ms
> poll burst, or an unresponsive I2C bus where the update loops do not abor=
t
> early, all other DPLL devices, pins, and notifications in the kernel wait=
 on
> dpll_lock until the I2C transfers finish.
>
> Reading the registers into local snapshots during I2C I/O and publishing
> them into sitdev->chan under a separate lightweight cache lock would keep
> netlink callbacks and dpll_lock off the I2C bus.

The fields are one sample, which the poll writes under that lock, so a
call waits for at most the I2C reads of one tick. The comment in
sit9531x_dpll_lock_status_get() says so.

> > +                                  enum dpll_pin_state *state,
> > +                                  struct netlink_ext_ack *extack)
> > +{
> > +   *state =3D DPLL_PIN_STATE_CONNECTED;
> > +   return 0;
> > +}
>
> [Severity: Medium]
> As reported by Jakub Kicinski on v15 [1], is DPLL_PIN_STATE_CONNECTED alw=
ays
> right for the XO pin regardless of what the PLL has selected?
>
> include/uapi/linux/dpll.h defines DPLL_PIN_STATE_CONNECTED as the active
> input of the phase locked loop, and sit9531x_hw_src_input() maps
> SIT9531X_PRIO_SRC_OCXO to the XO pin so it participates in reference
> selection.  Unconditionally returning DPLL_PIN_STATE_CONNECTED makes
> userspace see the XO as the active input even when the PLL is inactive,
> locked to another reference, or in manual mode with another input connect=
ed
> (leaving two connected inputs on the same DPLL).
>
> Deriving the XO pin state from the PLL's priority mask and selected
> reference would keep it consistent with the other input pins.
>
> [1] https://lore.kernel.org/r/20261117021814.2220156-1-kuba@kernel.org

In v19 the XO pin reads like any input: SELECTABLE while the PLL's table
lists the OCXO source. It is registered only where OCXO_SEL makes the
oscillator source 5. Where source 5 is PLLA or PLLD, the pin is named
after that PLL.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
