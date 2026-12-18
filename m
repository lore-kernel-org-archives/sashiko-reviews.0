Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634590;
	b=w2lW+f6i/HuURG20u92JfR28zwZg/9apieqv2FXWE5AdXNh1WRDdVXcOpgfo1uo46M0w
	 EvFDAmsOiQzzgDfWyjoq1O+iNHDSxsS5fiwM5hIvBcWRh3ViH9flsic4MqUQ3I/gfYRSH
	 ZcE5NTbndUGx1J5NZSk9cCE0B2WxEu1jm6nlDfrJGratSwcTv/cwj3+pKwjBN/OVlNMz7
	 lPYYcC17aGn9E3jFYy1ptxAnqHoPqQDvBnBORVIwkbREASNuDyMnJplRUcAt5ojeLMiv7
	 vZbUEWDea5A62oqb17Z2erJ7GXjWHOiCH2XhfA1vFYEbjtZ4z0whIYzPiQ2Z8nd6I5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634590;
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
	bh=O+rzmQaC/umSFq+NnO6uDz+ruVnMTPXXT4Jn5RMkIL8=;
	b=JX5Kh8p+1//dS5ZALY4bnCY8aeL89+iBEPBZcz0RXAEj0qyebPVwk6ts16XLlmqLg6vE
	 wFh8nNvbycQB4ih6m3iUvV+1fF0Ekty6Sr1T2mIlC9tQc8vlSgc9MUYmB663+v+9/OQg9
	 65OvBC7LWZHm8jZDiRF/dZFGFG6a8TzL1SriPpyCF/avhWpszWnEnt4WvJBpMNjvF+P5w
	 J+ql0MCjHkMTQ9Ohfup82sSPd1N+T+z4BrbPR80WUx9TKnKX4xXzKgsSzgnrgkX26yh/k
	 0mNzx2DGp+IVi4JJAWCyL22KRf0mH1GanTTt3PkQ5EuwQ3NtKby90bSES9rKYWjVISQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=VCundyE7;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=AiIUe0eq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451B2606A336
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451B2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=VCundyE7;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=AiIUe0eq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=O+rzmQaC/umSFq+NnO6uDz+ruVnMTPXXT4Jn5RMkIL8=;
 b=VCundyE7sYrVL/jxD2bgpQGhJw7d+DDj7WhBwakRZKlVrDZlS2dtJLh3zRMMTNf9019j2h1YODkTh3TaF2C5xmeQyhrLV+1d6lieRvs3ndSQsabGI4UtLwKscQSMu8UihnYj69weAZy4eFEe1d1I687bia05Le84E1wewf62BGH8GZ2OlSvsvvDTttyGL/4hmahAm1C0wKTwTnjLbN56GoBWodcjZtYIwH/t9YcKaA7N/r6K+9tHRXD2N/uTlpPj68cZlLGY8m1yMCVsA43qUUKHQiLkQfbr96Csf3Bnid+9/BrBvEgJG59iUCXHhhTB+qbk+5MbhzKnqcI/YIj+UQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11020078.outbound.protection.outlook.com [52.101.61.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 391AB10006E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pzDr9UumDdhOgek480K96IskP40vKBXrLloIxOtaCeAF0tP8xy90bGT1A8nJi3ud/3EVQbezZKJfg4w7hvvX3CO5bHbhdKc7v/kN/GO+fCWNTLw5wEF5oq3wX3c8C/C8efULQNkyiKv5NBmE80Yi6cX/DjLujKWOrAkR68v3YnldqOCithA+LwNxNGD2QbSUnRlSgaVQC3EdZ0OulxRJ1t0SmwgroZpE6ltofXPzZ4YtXEeiReGe1K6n7ITtTWIuZo9dWf6G7ID6WVTXudoGChRyeovw6vQTURfSBxCHPPHWQmgKTwsUg/NtcPNKcStyVg4W3KzrMeEODqyekZY4lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O+rzmQaC/umSFq+NnO6uDz+ruVnMTPXXT4Jn5RMkIL8=;
 b=LGFXG7OVtjKCgnoK4NvW3Ryj2ZVjNBkH0II1sx/+NOw1Jf99zzIr9HJC6CeIfRQjywEHDavGQGL/LP4nhrlk1CoKbeAEqALoXD4ZPsTDuF0T4gjXzGypsU0NOF0ZSb73O1YxtLp59uH4moj+CI+JkuzeD9BjyQCOf8KwTqGZ7c1Y06m95/JPxzbyoGxesy5BhzQu8qgyJoQ0tSeqoFm+89iMy+8I9e3w1wAV6kiX+SuFM/0iZrtvA+/QQ9VjElo8bCJXenEIxe9IeZn3K1IfNL1cHLwLnA6dHZYCpEremvFkn2d4sG9cNJ9g6Fg7v35/R0QezJU0pEanNflbq2lAMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O+rzmQaC/umSFq+NnO6uDz+ruVnMTPXXT4Jn5RMkIL8=;
 b=AiIUe0eqInm5PunGJP775Ia1ret2JM7OjQtNMqtMe15Gq/67sLXrmhjY+QGNweNNTRJmkT5v/cs1vHVIyG6zrHPMQEn3BPf1QgTCXGigk0IOfsBxRKRPmXk/l98E1i+YQlxtTYwezfOjgXZZVR+9f3p/6NUG/kZ8+jRT4+l6EdKITwkcijde0LJS+umtMb+0udm0nwtFLU1MK/CySGbV4Jq6OlqszAp4TrESPIHg+4RbqcyMEWav2ZttwtzIgb6SBBsuae6SJtZnLFozEAVMZFg+h9DtumyBWxAW+FcwhcNhAPOg5FJgQt2YrdwBzxshCYE0jUE3Km/J3v6hINbPSQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:56:26 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:56:26 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v18 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Topic: [PATCH net-next v18 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Index: AQHdicHIlfcpyLLHmUezEP0t/ALle7daAoQAgAlv+AA=
Date: Fri, 18 Dec 2026 22:56:26 +0000
Message-ID: <20261218225623.61752-5-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-11-arouhi@sitime.com> <sashiko-outbox-266103@kernel.org>
In-Reply-To: <sashiko-outbox-266103@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 84ac5498-ce99-4486-e63b-08df5d5a255e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|6133799003|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 d1wQPvW51byLHDRKbTqn/iowZjhzCY7hnmFCEmJP7KdK9vQW6r/GwtroY2ygwtOys/sW9RQgAvkSrfvjRJkzKlHGIzprnB0EnOTPPbc0bQBHx3YWaN6gE6gZKyWiBe86HnW/b5aL2Lls/ja5nF7IWVfjJMHgOe2MrF9YtoWQ+dCzWXpwBSLxSHZNjbXLcc7fjkHa+iJko58F3+Vig9W4XHRfJRYjG10inZtlTVnITHEL7t7t/q+2UUixqbZnqcWRm4xh2rHBIg8HGREGyTURXMe+IcM9Sa+cf4kw4DVoP6M+t43UBUgFBiqnqWveARhxlDkURQew1xe41fJVSfV7Qj86V8ZK1PNcUL1DrjHYoC3zpDKkBzQPNhganPKWVkOIIrEdC0I5BifrrFblxckhGsKiOsOWq2JL43O0+wf8WhDTUSm4RMSnUvTtE3PB8T69SBXJZlRrbmzCbHWXz69OiI7jv5JcHS2/SMTEc10t5EaXUY0mzZvYotIDAEK1zw7A9R+dAwGPNGfb88LGiNGmHRAwBgssUHjJsFsdyDKtdUJcgFOOArB69CQs4n48bwWKjgs2sF2Dyun3im9r65tyAgA8Ny+OR39Guo29VHzYDjsIyLSgtqVrx/m2Jqmk3T1XbizvBwtHpLN6k6ySXd2igZQCy4wJ3TZkjCbu+mkx18ysMLVrBfWzsCAbMna4dcGaAGB2a/Wev8wTqFnWMGSGm2GDlyg+O3BXfxdBF46eVUI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ylaMh0EnY3MaVpoSZDHSF3mVJB+iwlf8ha3PL6Nw8H5MVqNYS8EJMon0r9?=
 =?iso-8859-1?Q?HmARWZdRPdcvS801sQQnxQuHlH2a+xfESXFAu0atTdMobAsXWG9VwgStmN?=
 =?iso-8859-1?Q?g0pOowG8HDsnfSyN0TKCYFpidXNSscZi+jrGbMInmSq3AesKKv9/fqOKyc?=
 =?iso-8859-1?Q?waP4GMn9SdZRIfq6GZhKSjwWf7Cee8zPtSODb2Z49Uhr581Ws0rk0cN6P/?=
 =?iso-8859-1?Q?KGqIyu11BNncQ7lwc5RCNmRXlyPG3QZlRf1N32ZzyPNe4tey1ZTYTA9UCw?=
 =?iso-8859-1?Q?PnOQKMiWMJ8SmYNFZFePpj+8n7DAr46wkBY1rNX77/OWAO4M7tv0fuGyoh?=
 =?iso-8859-1?Q?GVUNl3VWyZsLk3qBCNRvKm/3xvL1Nf+wIbFitB62JRJHlLkts7uU/ozkWG?=
 =?iso-8859-1?Q?FrGQ5pU7Yt4HPmF4Cy6wZMyk+LrJ8Yo3Owby/naAYsuXYBm/mL+8b9YeDc?=
 =?iso-8859-1?Q?oY1osQep5suDa6yazViTd/ncIdja+9Ar2eEft8mTC3Y1UunyUpgY9HKHaF?=
 =?iso-8859-1?Q?gR6AsZEtkSYAz2KFzQ2EGx0+PR7P/0MQTc5LyGtK2mTEKKm7EXHP9uIUd0?=
 =?iso-8859-1?Q?AmG+/4ojWzX4P9k7iaqHt2CO7L5BGPFFgEeY2p6UXonvQcJGm6gPhBCtx8?=
 =?iso-8859-1?Q?RKtTg9v7vaf3GdcUnpCmMTv7zn3ALxDIiGX45nkGU2l5xuQ/IU5+FVC603?=
 =?iso-8859-1?Q?xDBu97rgC4564EKDwrF0ZA2H87mNUTnXLL7yYADPwLRkUqfTNQowj09GlH?=
 =?iso-8859-1?Q?z4OHwdydqb53bd2v0nYKlotKgb/6QFZKTxet0Fdp2uY55vVgQ3qS2ccZk5?=
 =?iso-8859-1?Q?H8aBQ04NMEA3G0vJLDxYP4sJwo/qLd1xihrDEWd6XZDI9XxGRnhhivwbbr?=
 =?iso-8859-1?Q?86qNsft2wHIAx3coAajnBYJUc2dkpyQ1GgpiU4XHamq9c/EWf7Bq2hFzqI?=
 =?iso-8859-1?Q?jp++N9HsHAuKDCrBgxovaUcTHtRTuH26LJVEAH6GH1cA0gBUAR4OSSTTKI?=
 =?iso-8859-1?Q?Zf4WZ03L1G8mEZKQ7qAw04FdIPsKGo7kJEQfnr65Z1jEg1z1ZJ5quQUQJO?=
 =?iso-8859-1?Q?m5upEjDy9WIxrgp/qh+oq/O/UvpiOA5TFUsTU9DGzLdYqdWefteAeGhwjG?=
 =?iso-8859-1?Q?5XXr8dUbdKi1ytWEJJUtFTGz904Vxv2IIzoKPQXKVr9DFLli/VVU2hdHjx?=
 =?iso-8859-1?Q?11zHrMlZdC1GGa9CmGUSclJQmNod9foDCbkmVkbFwm0av6gxaG8bMn6NsA?=
 =?iso-8859-1?Q?gjQcqSiofa+7A7gHIwXKUOiJpSWc2chw9/sxDP/nZQY+Cupl1ekl9JGFoY?=
 =?iso-8859-1?Q?YQdyyNdY90QBqYslxM+fhUG7qeHVF/HegAvzt3FgtS0x4o07WSyWgOnLcx?=
 =?iso-8859-1?Q?RP19/eN65OrsAArg/t/IrrnXk3jCLQ4xqK6BNe7Vq6bN0dbtQC9WKKsNcX?=
 =?iso-8859-1?Q?x9eSavNW94e0HVT0ON5Ows9A5U0GNYEIsVHEuKuBS6Ltx9mNL4ACkynfJh?=
 =?iso-8859-1?Q?IZ+yaSP1dvDJjdtSInHaX8xuLpji3LkcVzIHUVadAb6yKXnmsuZ9joXxz1?=
 =?iso-8859-1?Q?IQITit+btxdcJp+tPvnX2yv3WBrM+SOfeI7Py97FlkHZ+GiKdBZWRzVVL8?=
 =?iso-8859-1?Q?i7Apfbqn/cpwsGSPwy7ky6Tf/6h75NalicbF2TztQBADLdFBmwSkKkJ8eQ?=
 =?iso-8859-1?Q?f/78a9HpuLgQcyGq/7yXkqUdrgAv5reQkiiF1cPbCFxsr8qGmTuEnu5dd+?=
 =?iso-8859-1?Q?ZNZ0D0of8tSMEi5UvYNy+U+fyR8x7dzayoLV4jcjwn6mdM9i1898gQYdtA?=
 =?iso-8859-1?Q?rpYrdGf7RA=3D=3D?=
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
	XzhU6TJ73AK3VRgTLdbacQxnktRQUh2MEHgP7aYbv+m5NZy3XnbxEXGp5yDr5ZN7ypyZuE5t0FgNhrtNJ0karw7qczLOK7GKaboxuSf5Tig/gZUIxtTA42W7cuMGSnLIOwolc/flHt04HK6qB5mhO1WuEv6lrjctJsh44WiBC490WMiUmYFh0+MVPtYAJal0ONKKvzA/k8ZJUl++XmqdtthT/DuAK3RpsYUeunuxBq7E2G7ULaTvTpHy//kNRMn1IzzKonhWodM25QAhr380hIFBlNXR2SWdBNA6yXnfSEwcrkwXWjqKE59B67JIeVxrJiIyjp+NzELW+7XfUSzz9A==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84ac5498-ce99-4486-e63b-08df5d5a255e
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:26.4730
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FzrLy9NlMsONMG69JWlmQekEowP7dD63yHeYPU/6k3OwCQ98xSZwvGviRu8k0PNF7one3msQwBUeEFKxSjvygA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634588-mHllOMIelTmq
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634588;mHllOMIelTmq;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:16 +0000, sashiko-bot@kernel.org wrote:

> > +   sitdev->out[out_idx].enabled =3D !muted;
> > +   sitdev->out[out_idx].part_muted =3D part;
> > +   sitdev->out[out_idx].state_stale =3D false;
> > +
> > +   return 0;
> > +}
>
> [Severity: Medium]
> Should sit9531x_output_state_refresh(), sit9531x_output_disable(), and
> sit9531x_output_enable() check out->routed before updating out->enabled o=
r
> writing Hi-Z registers?
>
> When an output becomes unrouted across suspend/resume,
> sit9531x_out_state_fetch() clears out->routed and out->enabled while the
> pin remains registered on its original DPLL.  If the slot's Hi-Z force
> bits are clear, a subsequent state_on_dpll_set() (or state_on_dpll_get()
> while state_stale is set) calls sit9531x_output_state_refresh(), flips
> out->enabled back to true, allows Hi-Z writes on an unrouted slot, and
> reports the unrouted pin as DPLL_PIN_STATE_CONNECTED.

Fixed in v19: an output routed to no PLL reads DISCONNECTED in every
path, and a connect on it is refused.

> > +           return false;
> >
> > -   return sit9531x_input_pin_is_registrable(sitdev, index);
> > +   return sitdev->out[index].pll_idx =3D=3D sitdpll->id &&
> > +          sitdev->out[index].routed;
> >  }
>
> [Severity: Medium]
> Now that up to 12 output pins are registered per chip, can
> sit9531x_dpll_output_pin_frequency_get() stall the global dpll_lock acros=
s
> hundreds of synchronous I2C transfers during DPLL_CMD_PIN_GET dumps?
>
> dpll_nl_pin_get_dumpit() holds dpll_lock across every pin and calls
> sit9531x_dpll_output_pin_frequency_get() -> sit9531x_output_freq_get().
> With REGCACHE_NONE, each call switches pages three times and reads 15
> registers (18 I2C transfers per output pin, up to 216 per SiT95316 chip),
> stalling every DPLL device in the system as well as the driver's own
> periodic work and IRQ thread.
>
> Since struct sit9531x_out already caches freq, serving out->freq unless a
> stale flag is set (like state_stale in
> sit9531x_dpll_output_pin_state_on_dpll_get()) would avoid bus I/O under
> dpll_lock.

Fixed in v19: the rate is served from a cache, read again after resume
or a failed read.

> > +           if (moved && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {
> > +                   mutex_lock(&sitdev->multiop_lock);
> > +                   sitdev->out[dpin->id].ntf_pending =3D true;
> > +                   mutex_unlock(&sitdev->multiop_lock);
> > +           }
> > +   }
>
> [Severity: Medium]
> Can treating -ENODATA from sit9531x_output_freq_get() as moved =3D true e=
mit
> a spurious DPLL_CMD_PIN_CHANGE_NTF notification?
>
> For an output pin whose divider or PLL VCO is unresolved (which probe
> permits, leaving out->freq =3D=3D 0), a rejected frequency set fails befo=
re
> touching hardware and sit9531x_output_freq_get() returns -ENODATA.
> Treating -ENODATA as hz =3D 0 (matching sit9531x_dpll_output_pin_frequenc=
y_get())
> instead of an I2C failure would avoid notifying when the reported
> frequency stayed at 0 Hz.

Fixed in v19: an unreadable rate counts as 0 Hz, as the getter reports
it.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
