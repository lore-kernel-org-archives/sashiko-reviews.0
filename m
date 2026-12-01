Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169125;
	b=Ybo7N9iXq/xviTWm5Mm05HZtZ7ZKajySYX/gL6f24rChOMgEeu3Sb9KjdgX4cYIA1M+k
	 aTCdDwIuIhfkyH3O0lxPLlTmDGT8J299SKh+CGbC22AvcJEqgDGMLDxXH0rKmldOeoujX
	 rmjaWWIV/P+6Q4jYLsskiLl3jV3+CbpGcHHnEzgTdgt7MubLatSkWaIM9TfPv+BBW2rcP
	 ZSXX0+AAwxjXA2W/Z5B/ArzLdx3/Uwe3po52/aJd4S3vmo2gRGKQ1rm7msSS/jaC1mWJc
	 Od5UxmIUjP6s4RVYO1VjipmyhqRO38klVcp6hqwsAQ7tEy5G5CUGW688+J7mC0wfKRw==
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
	bh=B1e4oS9HxfbZVtmzcnl7cehLD+X0j+ffsk+VROqjC/Y=;
	b=Y4Gfq240zeTMBdjUHTKmXeGnI/G+ZOLxGnTok124u9xn0K437Rpl6+ZR59H+JleKAkbK
	 KP7wqNqGFdOhCoUagdLfaR9dN97fTPBe4AAv5tqoV/OZyfOB2qYnCZLHXbzw46rxDPuAP
	 MddMQlvcOqtlQkgxIy646k2MrrCWh/wksySsv0sEcF88pc/NtpiZZkgnHgx9qzqDD0fsO
	 0u0j+a03mvf8LwAo2IaSkv77NY8ndgfoPwnTB4AOyVw2uJf1TH0Gp1z67hbS+Khaody5s
	 rqDe3GhLWXeXtZnG086ZhHRtIChq8fh91PtxG0dEgI5vXLVTI7t5kMfe4+hGi4rnyJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=JnqirzhQ;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=WuR1K1kX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A1B606A323
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A1B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=JnqirzhQ;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=WuR1K1kX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=B1e4oS9HxfbZVtmzcnl7cehLD+X0j+ffsk+VROqjC/Y=;
 b=JnqirzhQ8Jn+H4TAmHtPhHSvdj/OkfLkuMkEj5HSGfNB0asW+jXpH5YRwPpBy+ZBmM2DpwEChdNAQD7mLTKfIKSad6kztSQNTDMXwklqY9DiO+3uOyVoKR5L4hjV0FTfcFfLHD3B7OV60V9NF99DsWqbGGR9J7d27t7lFqTJINpVx5y5KsS5tMP8Did922ZV0XZs/GjJ/CYBgd1qeRXwSjgwEUcTuADIrZx7awS3nbTjAfpxZStX6X/Pjt0QHy3LND7zQedtLcVR+z1lzz2X9O4X915VdIObZfe+1y/fi17K+CiuvKVTY3ueNgjgdpS8L9g0N5SYmPxsWRpuCZQDEg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022089.outbound.protection.outlook.com [40.107.200.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 23D5B30006B
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:51:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YsLVS3VVwIdYg5f7Pzdr0dNtc8wwwMIBngCW00fkZjF2Z7wfdSnRT0aaQaiFiuioOJwJeJ8pmnoEkOMXt10MiafKLGrmQKHQpXyfVm9qEjynQVDWoqZhKfXYwDiA9eEedrq0SxY3P+adBtLLll1mICeuZdXz9R3ujn/ncVWQPG/EtZrjsj6ZzIjAh2x+FrLtGkHUgmUOgCf+zjxZRImqvcMjAYj9rE7iZrTL0AQ4rOyOvzahIB3vxB8BjkXeaywpOt7X4Q8EctIwEcl6B+wItp3CuNDtdj6w3+FkGJNOhppbT3UnxTU22nP+o68o1jw8/J4gupI/HIT9PZNj/8pPPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B1e4oS9HxfbZVtmzcnl7cehLD+X0j+ffsk+VROqjC/Y=;
 b=XS9uhYMz9+ACw9PFzlFxRmpVBAk01QrRJR5kq6kwyku+durld3CqJ4oMCukXEvmKb6r40yh6LyGgZtMrn6aS5D0MwvglGspGLEvZBYZW4LnzDcUwzWYTMsbsC0rjwhJLJhLf8RJ/jH0875CHwTi+r2zTJpR8T7LUQ79lMwJ3H7gcvmW8DaJ/h6gwNNxpIvJ11ZQObv7KmNY3sLeB0WXeY8yoNz69zJjaj1UPYyRVUu/UVKoh45KTnjCY+GDfVwuch74G9+dnDp5qlP2aaEm/xuDPAvqwQg/cV83TDIs/JbHnH8W+ZOpBl1MEELinly9/n3OJ2lwmZc3C8Vf5nLPg5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B1e4oS9HxfbZVtmzcnl7cehLD+X0j+ffsk+VROqjC/Y=;
 b=WuR1K1kXZghQt5TwS3XxmxN4JM8LR31LcMfS4DRWdzJaQ6/toJtDlJ1YCJcCgSHCN7Y8RUg0WZyQf/Q+UMfcLfVjjcKj8Isi0z8vso6KVe6120uuVrTWWa1JN/W7kdcfq19yB1gIvrZl0v4KOZ6cRZcyvGR2AJNkQO1SpRHXxSirlgPFyHZfZRS010RDVxeNSlSNsB44ulyq07qDvYtdB9hFCcnxo6W1T9+GQC4Kb6taz3M3iOLCZog5pQuJ5Ee25JnmSWJCei4JDpT8mcZePCtbYHc5fMWWTKQOvh+hjWTIqtHf4voV/+oYJ58oj4tAcgP/dgtrKpo0zAGk1KAiow==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB5775.namprd20.prod.outlook.com
 (2603:10b6:510:28c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:51 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:51 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v16 04/13] dpll: add basic SiTime SiT9531x
 support
Thread-Topic: [PATCH net-next v16 04/13] dpll: add basic SiTime SiT9531x
 support
Thread-Index: AQHdeHlq1OdqxbhZdEW7PoIhuZdsp7c3lFuAgBFYiAA=
Date: Tue, 1 Dec 2026 23:51:50 +0000
Message-ID: <20261201235150.96443-1-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-5-arouhi@sitime.com> <sashiko-outbox-226320@kernel.org>
In-Reply-To: <sashiko-outbox-226320@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB5775:EE_
x-ms-office365-filtering-correlation-id: 49943da3-f2e1-4571-1b2f-08df500611eb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 1E8b3kE5Whu7mWK0UPGvB1+mfCdck1zQCM6C5NlaT3s1LWE+XsHbWxckwHQQSbLLSXlli3dv44HM7dBIAuunu2MaHraOs1xzslGY2lT4juwspQejLZCIfqQrlj9A3642b1RmBsLz33xfsU9TQFTP4ej1IjB2CeFxU5+gmEnh8bFJ+Po66Ay7XwClchR+v4qxHiYMDN+xYV1WY0QvrPsPZu2UKdHZmeM5MkBw0hFoI0gpsTNMW/o60bYLIAQwGzGdQf0pcaTCgaCWOfzqOw9MC1ucTrnMEvcmhvnZmRInW+eWGkr+SubH0zX4phIdcB6pwjKKOpET1B4MaP5NP12jxB/b2bHG6aIXS9aoew5O9Gu2OQj/73OS3BBdMUqbwvrRWGuEzg5+3h+by8m1QbolnY50CU4SsXYxVktk5tPSZcUViy27vXA7yrT+scHn2EnSVn+ICJc03I3Rrj9cqJXEThryWeyELg2Nd1bQO/9YY1PQSXoKpeTj/kAhbtxbR8fHgxO8EcUiSW5Y8oBmwtKAcPr/Q21Ts1r2fptEMBN/wZRdrquV08R2xcyuPVl1UoODV6SNplU2XXLeov3W3hK9oyF/6YGD9iC6lG+iRv8oGXkTt8g5Id8I99x3bsI1Ueyb7Swpy+e5XwFXxkeu9kPfPYXuI57I0olKlAzSaJ8NcIk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?vEdmcgOMtMGoEx1WjZCgn6jMt4Zw07FqqJUYjBczviZ+CO73nj2t37E5di?=
 =?iso-8859-1?Q?bQXB/dRGcIA/XaB8FIM0kPEGlrrh4MjuJJAnJt7l0WAPR/pMS+N4I+WXM/?=
 =?iso-8859-1?Q?4WslSOBFJbd+dJ+aGaoo1vwM+HfVaviFCW1I2j/dEBx6eGVeQ1o6Yahr7c?=
 =?iso-8859-1?Q?HPKsCp3SagzHe4PRKspOGd5ANYaZDbGTSy5h59Nu+lPexFBFQw0LonaHBJ?=
 =?iso-8859-1?Q?tGt8VstPDlCeG+Y6WYMjXaWNVTpTd06hPip04QeXNvnS9UWNmwSk/d+wE3?=
 =?iso-8859-1?Q?shJVvb9zRRWbo3ouez3Hkqwmx6lqG/8ZyAFXn4eGPrkytqQxYWtDLfBre+?=
 =?iso-8859-1?Q?RUx/vwhuQ/wE3BZULQ/VEIYrQYQfOjOKEmN78StQESrgd294IN2ASgdTiT?=
 =?iso-8859-1?Q?W5+TUA8yb2JwTFrvHRyZDCksbjHH+3rMV9nDcAYV5d9ucN3dGL1UPJBOFv?=
 =?iso-8859-1?Q?nd1T3swJ34iRbEXEF1KyE2yvdeHmswkpC/N/KoXnTixu4JfTZLf8aZt5BB?=
 =?iso-8859-1?Q?9OtSCcAoPrZylRJnPJfR++KtWWMeooEE/trYMOfdxU7NKzcZ0O/LsB5P4l?=
 =?iso-8859-1?Q?dZNvWbFrF7Weuow2mOYa9jCzXB4HEBu4MMw5tJzyc76/LO2o5E/VSYgC5H?=
 =?iso-8859-1?Q?aoF4Y1MEezrsjY7dXmqH/JpCNm5DKPZ6KWoKk8UmdSFaPmH3UzWGRVEmU2?=
 =?iso-8859-1?Q?DQ6MYWaCk8jGn+UwtrKUg15kLFsIA+wZplaitNNqf4s/trMQ+MjYcS8fSW?=
 =?iso-8859-1?Q?S+iJ8kn4j0St5FgiSIEbPbkZvauQlcChud0YfPd+Fars8JkWuPAw0pkHAy?=
 =?iso-8859-1?Q?TsOj6auxUs+6MQ7Hhp/A1T4KjxQhm9RUwoLRyHuozSvzdDOJzZwsKasx9Z?=
 =?iso-8859-1?Q?9oBeT1cDFQtk8KJkdPvDLHVISXgMe3pMJqX6oY7xoO0R87rBwZbbXNNspR?=
 =?iso-8859-1?Q?sDwgxHln/WHi2WPXnvXUBzXWl3u90+jsjqr9Htt7hl5UlV47FjUOjchchN?=
 =?iso-8859-1?Q?t++6PwDZ0xFsDv4XIWaS0WP/n1d4Af2XJmC4v/48mzCcP/86fVbYhzZVh3?=
 =?iso-8859-1?Q?7DFVkm/1V8V/MVkWmWyQvB/Vz0GnDgsy0ynCDZToh1roKLoGdeJcTFOrwa?=
 =?iso-8859-1?Q?hrljnG1Ruc+FDXX/4m09LpyCdSEmpQtlYgZMXYZmGjEx0q7iqm4+8LquLI?=
 =?iso-8859-1?Q?mQUl8C0of2Nwu63KuzriqillcJkKMQH4mDf2svk7KwAonL0S1xXWxZo5Tk?=
 =?iso-8859-1?Q?boj9iSVZs/nkAGT3Ljh/daplUjJqloDWacszOOwtSefE9ZuJcuxUlB821B?=
 =?iso-8859-1?Q?t7LWx0SaWGEB4zVMICaAYr6ZAU3H+FlIjQpO2JibNcoFym8pBaOJFv6I/k?=
 =?iso-8859-1?Q?gOZE/plQ2sAgvh6KFGfP9up0fSf+5kU8VYwng4Ma9B36EvF7P79HvlYxXw?=
 =?iso-8859-1?Q?0BkKrDCG/ZTjud+Dg7k8ozX0hMXmAGgqP24helRTe9ImytuHYGjyC+1ONG?=
 =?iso-8859-1?Q?TlePLhLw9HLsi+dtPNg4PAqy3kAXmZwY70gDM7K+Cj8w9/z8oNuQsG9Iog?=
 =?iso-8859-1?Q?SIVZjuH+rWYSuBZvJ24tUIIVikb7TFnFhkeoSfqV8rEW62LPxB9je4g/rh?=
 =?iso-8859-1?Q?gWZdaDJ7Ixoyrv5KM7dD9UKNMHH2Ha4xpCGZ62n5Omtx8dLZPJVQ6wBllc?=
 =?iso-8859-1?Q?wzq/uBOlV9lFuKBaUmYU/7msAPH1naOfJf30fpbH15RaKB3VVou2QsdIwY?=
 =?iso-8859-1?Q?Sj2vqRnT2PhDPhroFcWsG2osyKKp6fjXJoDrifl1bZD7OE?=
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
	GsDo14O8OeiZBGi+eRQykJ99BLEWudZiSqSJSh60admrHoas4WbNFc65ygjpF9V4MV+vnGt7t2bu1wbpWDSnNeyYiXcb9VOhqRNYtfeBnnTn2ksy2BjIwUR1vIUCUJt/ywHMs8FhtzpFlO/0SVZniME9K4frGi01kC0gOG3pJsjWXkAmrcHZIZVy/9XF/OPkikvbSahKIDoO3hbFKB3bIjl0NFvqglL3qGJCp18v0maE3fUKU+r97Ko+zjJigDpQL72xuLjWXI876O11inrDRMyOGqLtk1cRny2C28+96QQoVkiwsC3VQSqxxDzEDWUuAnD5E0cmAtYoM3Ar3wK5Og==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49943da3-f2e1-4571-1b2f-08df500611eb
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:50.9943
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lXSpZgJ/c8f+MHc4xh6+QAiPvqIX9cs1tz2mk4anzcWCaGulhLEjqLPN8Ebvu9Br9adWWdhsVn5iXmB2Z9BO5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB5775
X-MDID: 1796169118-6W_uWCFPqJAm
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1796169118;6W_uWCFPqJAm;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:27 +0000, sashiko-bot@kernel.org wrote:

> > +                   return dev_err_probe(sitdev->dev, rc,
> > +                                        "Failed to release the reset l=
ine\n");
> > +           fsleep(10000);  /* internal boot after release */
> > +   }
> > +
> > +   rc =3D sit9531x_read_variant_id(sitdev, &variant_id);
>
> [Severity: Medium]
> As reported by Jakub Kicinski on v15 [1], should sit9531x_dev_probe() req=
uest
> and enable the device power supplies before releasing reset_gpio and perf=
orming
> the first I2C read?
>
> The sitime,sit95316.yaml DT binding defines vdd-supply, vddin-supply,
> vdds-supply, and the vddoN-supply rails, but the driver never claims or
> enables any regulators. On boards with switchable rails that are off at b=
oot,
> sit9531x_read_variant_id() will fail against an unpowered chip; if the
> bootloader left a non-always-on regulator enabled, regulator_late_cleanup=
()
> will turn it off at late_initcall time while the driver is bound, powerin=
g
> down the device and losing its configuration.
>
> [1] https://lore.kernel.org/r/20261117021809.2220080-1-kuba@kernel.org

Yes. In v17 probe enables vdd and vddin with
devm_regulator_bulk_get_enable(), and vdds and each VDDO rail of the
variant when the board names it, before the XO and the first I2C access.
Probe then waits the 10 ms start-up time, with or without a reset line.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
