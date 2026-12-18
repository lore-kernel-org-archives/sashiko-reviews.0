Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634590;
	b=JVV4QzQi0Db/6XLOBFMCIPEbT36GLzjVkDEdz3h7BEZ5IVfkxDZAc0H3Qv/K1LYwBekK
	 hUEUd85WWCtJNsqQFQC8nL7afSsmU1sSggTgOuFUPRIyABJiLI+qYeQLrbihXNqpHLi7h
	 eMGVspuUUNGQm726GvRLlYM1eMg7q0LEysKG0Lg/IOa9gTASzsEAYIjenQQjVIzD9DIJb
	 ct0dqhL7De16zD3Er5TFCA95GLDonaGppfoIiXyclo5fs9vvVWVn2Gicpdx5+4+46gAFo
	 oeJ/sCnJfiUKRCtFZfk/O6Mi0iqS6TAl+rmdiVYRlBZpXSg+ApiMwirIvd3wcOcW7Eg==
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
	bh=yTpB/XRgrOALOtjI32E+djYo/zR/rQ4u2WLBbc9cILQ=;
	b=itqhhmawj95jj82kKzf7jjeI3Gn+FE3luF70LX1p98N80UBwIv6UIeqvUbZjZXbY+n86
	 JQCIp8x6JEmFOLbO3fMHxIGxlF4o6Ff2sYkUf//DLcKSels77zjvM33dc8dI9ec10aUx+
	 /jUr9CGX7y5jQhw/PSa1L/3X2lWuOFMTcmaK2LuSPpZi02v5aAgqHjav6mXrcNfDsaYlX
	 eSwwdwkJY6yaxYTCXmhsZpCHznqqlhI7IaMigvNcWgsp5N2LUrOSpoMC8EGqLUOtpjdLv
	 svAMktjc+a4yvQNQWw+tdGxLufzrCgU15DhMdoSggGpyybNARQbAS+r/U6gdejj+WwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=h1QDlAS2;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=bezRyB7c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925F8606A336
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925F8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=h1QDlAS2;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=bezRyB7c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=yTpB/XRgrOALOtjI32E+djYo/zR/rQ4u2WLBbc9cILQ=;
 b=h1QDlAS2r8wiLUMsuLZHnK1kZjlVoiYckd8wdalNo6nm1Y8dsWdVqY0AwYtnlTJ+cRdFQuhk4SZLIahPbcHgMzWWURFPfvM/6cd3BQKrKqi28WyQKAUxZkUEiuT+Yyeq7EOec+RpvEtDhKExSja/+FgxqXBOnyt4gMnQbV0FxNrbuXvhAhz24iBpx2PPZCdwIW28f8tGHmPWD5sQN/GV1OOVJhdMIfdiKM5S6SyRJIsYOXHQp37VyJqRuUSLyJ6kqwCuwjB2pEyFQeudvugCihATc9SRsNeqQvYBkkt7xPa0Bvsa6mjfNAuIo6E6B0rQhE4FGnQCEZcm4DigAVocEg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11020078.outbound.protection.outlook.com [52.101.61.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 05FE7100079
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lcRmN8YvbEL8L8cqCIlMhaWR9s30U2mw0D2DGeculT1yAJnKjJ6ofpwMLSbFdsPLcorcQORDto0+UaRrIvk3UmkAlEYFG2PtiDKCX4OQhVJZ2iD6ZIlkGDy2GDokdmSJVGGKCI+6BCQmtb4FLVJtobAoXOktwpo2U3wltlX/wal8gvw3NgYDDatqSytciJfLLzkgFtLQIi8FI5cASUmuGaG9GEWOy5gmuRjsfH0Lea//zzZjaAv3Pw/XBAHNdVxu1QjLo/OdoQNz662CqEwfFQAlrAa/mw+PloJgeskv1pgZW8u6Yvdd/ql+W1zXVIvCk2sxeed1mdYKKZngqSGPQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yTpB/XRgrOALOtjI32E+djYo/zR/rQ4u2WLBbc9cILQ=;
 b=l/13A/JOXqER4fEPpwi152cEykj2z5wut2X/HZtRztaIcjzyAc2cAIQIaItSWJkCCED/gYIJLgMRq+xPHi/GpNL80yKr4R0dbRtxPw3o0CrvIl2kqx0OmbR+nAOf5fe92pVB/HTflj3j3v/OneO5the3UX/rpknYYmymAbrRMvmTbckomMMX4XSVwoydeuTh9Pls/m0jwlQZcmnexiMI5WKEIxTUXst/Tlv3z/teWiZmST/XVqwqjiB8oJfBrhIyW2d+JUG0wPpTfapAyBnBXei/sWqzMRbcHtJ35NHdqVP8CQ9OJhuUD84hyuAcZox13iDCE4AMx/hkvMAjt8NaAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yTpB/XRgrOALOtjI32E+djYo/zR/rQ4u2WLBbc9cILQ=;
 b=bezRyB7c7rPKkQun6iNgIsOGQ3oAGZwcvxr6AFOpeLpw4HceFicN6uv3QXlniJ92D16WqxJMtCTVY8/awkoVKM9JlDTq7uk3BI7IBSsVVVNrKnZb6tzQll97c5HLI+F88C5wcaBvN4iO0PbETwpj2MagddR+X8nQC1kzrTLgCxYZDgxTsC/EfQyR2DdX7j3P17NdLaXxdjBPrvBDgB23v1R1Qi1v2/Efw6TzNg6LR0rjRSXwmaofb4KrsaK8hbOdYd+E3IIXDKtlTrmZf9XZYfVtLHiT/pksCqFdeo7zU/vziFLfM6Re+uBb5vwOjlGFnL6Spo5DQ1+LClU7pyybHg==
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
Subject: Re: [PATCH net-next v18 09/13] dpll: sit9531x: add support to get and
 set frequency on pins
Thread-Topic: [PATCH net-next v18 09/13] dpll: sit9531x: add support to get
 and set frequency on pins
Thread-Index: AQHdicHIKO4JKtv72UOCPk0cnEQMILdaAoKAgAlv+YA=
Date: Fri, 18 Dec 2026 22:56:25 +0000
Message-ID: <20261218225623.61752-4-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-10-arouhi@sitime.com> <sashiko-outbox-266102@kernel.org>
In-Reply-To: <sashiko-outbox-266102@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 2f33f15e-54b5-4afc-baa5-08df5d5a250d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261009223027099003|6133799003|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 j5QecDmsoATUOPR9vPYFVoMTexK97cq7AqQjxQ80YtqZdDVsiUuPDHzBVdo1oi3VuORbg9rN9jOaEFuk5lxUFS3DLDoHqCgyvYeKnP0d6/Ccn46lUEXVEdPsdZv1kov4XkvSjRnN+6PzDVwxHWVc1ezX0UbfNIeDFSx/h3qcNWpX8q/IJK0+oRcfq5kcD/4qMCjwrT08vf+arScMQKUzDD8gcmYV8yo8rHup7bvG+Qb4AEcZK0+2Wy1lx2ngTwQ3kPBHwAO+8EnGgQsrOC1hdo9Q1W+6GZpJsDmD4omSKl3hLW50U9OfYwTIlSQ54qKiYSpGOK9TxpTMPnSoD0v9Bx+J4g/uubCsZ194unC/z345HorMU+vrsJJ84W+N14RI+bG0zmRRMcNRAqpjjuUDl3gbaVdTBSQWu3p1Lu0s/NycQdUM3DTLryECc3m6kNMA7bSxR40PpekT29gso0b67YArl83s0687IuVlVenFQGc8SG1VhsLAfflCpTXgfmXyyyp6Fw4fscFInLNHLwxviSau8o3m7jEH9jSqKC7uUv6XFh9b77GgaZnkx5PAXC+t7DKN0XgbpyyGcQEC5K2l14YFzIMx/Nmue/YzI6KO7KjsQwZNv6av8KaV4zikgF/mmbJTRGzyHiFX0P3nwTtdXyYbRG+jD27zFScA8x9EFZs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ijTyf76BN/3r1inTmWBj0WPn8/S3A/EEasUECOp3uyHDE2zToSkLE5VN7x?=
 =?iso-8859-1?Q?VX26kmxnO37n352KUnNrJeTzJN8roOw55x3/2IPzOa+KEfCmVBkBxPa02A?=
 =?iso-8859-1?Q?75TlT41OUrvTz7/RCucos81VExFll5a91i/pzaI7oVrmwkl2jfPS1T4HYz?=
 =?iso-8859-1?Q?cr/OqMoJSdJHy4K+NVcaD8SogfrOdEwJSbCeyod81pXJb/wbhS2+aPqcQ/?=
 =?iso-8859-1?Q?WaTewl3RSfO9k7M7DNY5rfUnMbeGOPs00uJtuiYSstnMPlwBDihqSsz8q0?=
 =?iso-8859-1?Q?2ecoD7YuCQ5EYtw7ZUhG1WyJfueokYGBMJPRPCY0voyXnNL3fF8tgj/eK4?=
 =?iso-8859-1?Q?wKTBMW15Ip9MnJec8KF4nwVR84OZlzu1cJrZmDpghSSFVLRDJpq7qiyee9?=
 =?iso-8859-1?Q?ihOqkRIlw6xtfg8kavu9xysEuRMz34Po2QBlChtSWuqiFHFMBkq/0ca9UA?=
 =?iso-8859-1?Q?QhLbG9AII/Z24281SO23jXM2kutvUVP0U9XEoafUQv4WzUDXpc03dK0i3s?=
 =?iso-8859-1?Q?prnCct9t+f/QjtV6WVHF8holAEFr6UglWd7tXnOdFTm+m5JC3PFw9ZcRHt?=
 =?iso-8859-1?Q?zRHcsD9tjeXbiJ5d5N48trI1vznOyMz1+83Jgx7aV3vVRcOzo4PXKChYXD?=
 =?iso-8859-1?Q?Wq+TYkkJ+vaIDrxB2uROmOpz+igrgEuG6N2KS5KTCk6uryfzXSiGT2wMEu?=
 =?iso-8859-1?Q?X1g1+7femHdfp+UeRvq6MoFoPCXi9bIYbVkOl/HFGwII74g0hfJUBd+r8N?=
 =?iso-8859-1?Q?14QP9E2irGXfy85s6Alk9fadG420XEt/6RZlAFwF1Hn8kzFzihmd+nkY0Z?=
 =?iso-8859-1?Q?Ok2/zWbbHMhGRUoo/sPu2+bLeJz3efD768jvqGMBiYzGlVSNw2vBUmIWXM?=
 =?iso-8859-1?Q?B5a1e19Y/Li5aE+85lEX1oRTYNmaeWeVe6+keIk0KUoO31u0CnSjTrwyB6?=
 =?iso-8859-1?Q?68hcckXFx47oou9mqol+uxhBAr7tS0JUSnJ9fDGWY9M/vQV2Qom+j6ZG7Q?=
 =?iso-8859-1?Q?+7sW3un0R5q/k9lnJF03qDVHiILRVnMzlsFrTfXATvMaKv849eQopFo6FA?=
 =?iso-8859-1?Q?tp4shxEg3Mm/qQJFTVDIkf8FF3i6dgAviAZBkXiSXnDh9M4U65Y7Ei47Dv?=
 =?iso-8859-1?Q?lUhzWIm9qM7/zj/5wzRy3upLzxl5HeBvQysn5Lcud4Y9/LeMJ4i/cII3qM?=
 =?iso-8859-1?Q?Xa2vwHmtWMIKU2VtrbFWSJ0LIMdyJ59bbbyEPqFTkWHS4NY0grtE5Ijc0G?=
 =?iso-8859-1?Q?tGQ16qtw28gBx65jPovjLoIqbOq2DTYYu/wqBUrQW96iKjEgo1nDsS+k4Y?=
 =?iso-8859-1?Q?OQvx2YwM3v8TR2a7d4JHDm6FETNgV3GwDG5EnjuEhQbhzkEsQzLAov8Phg?=
 =?iso-8859-1?Q?18TecU1aYT8dlnb8k34vMiaz3XYDD0aTakg0JiMBLFjbf9PWBD4+4BGavP?=
 =?iso-8859-1?Q?0qLx8oTCODqdng1NeH9bWKcR4DgilaozIgIQ1JdvxsZnxHiG14oyAbREOj?=
 =?iso-8859-1?Q?veYRqSGshcP4xeLfngp7+Y1zqAy7K7PtM8FVgu7tKh9Cfmk18VhvuMUNQT?=
 =?iso-8859-1?Q?Yn3NjIxGg9wq5UbZBFFYEDFUNYEWurJvZf8hOFy7xRK6BmZAeGGRNffRcY?=
 =?iso-8859-1?Q?WCBiqg0a6fxt3y0LH986ZnPsJxj+7PYNrjdT1s7cfnrL8rNgPFddCPO7hx?=
 =?iso-8859-1?Q?xCIVxFCkvvdbr/owB4JSXoImwU1PDSKpNV4+3ZPzb94Rbd1fY8ATQbZ1/C?=
 =?iso-8859-1?Q?9S0hddv5Km7nvlV53uFRlDc2M47LAdel09nJWUnUMeQAPBBsywzD6igBy2?=
 =?iso-8859-1?Q?RKDLIhn0dA=3D=3D?=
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
	H5xlT8YRP2In89l6DtsQmkT6uHieas6Zau0QacUaUwLgMq79AfIBgJmQc8FPA1YjFpp/462l1n4H5cD+wOgT/kLejynvWgitfwmE3unv3YpuAWnRJXrYjQu4AaqH/mQcjPRxORV8tQERpeb4ksKu0Y002K2XKKJuTKw5nCkrUZCG/Sz8lCxJuNR680NQrQBm3boqqLhQFba1RhrIKBgAe4IxVpj0Pu2POevYhDuLlN9tPEaxxM6u53LnzrPZV+AR22x7eZHVOrRJHmoCoSOziQ0yZw5DZn6mMJw0bXt46yEo3KDuMrqrxwy5Lo33gBiJ8Hf3YMT6MDidfV3Nmg6rDQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f33f15e-54b5-4afc-baa5-08df5d5a250d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:25.9183
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ibxDnpX4M3kwqR0s+jQjz8PHzn8ud9CBRaeB14BOGZmAwwOUI53iwFa7JiyxjXTIjpK5cHQRZGCJMCdPprB20g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634588-GER1_MrkJ8eY
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634588;GER1_MrkJ8eY;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:15 +0000, sashiko-bot@kernel.org wrote:

> > +   /* NVM update and loop lock */
> > +   ret =3D sit9531x_prg_commit(sitdev);
> > +   if (ret && !rc)
> > +           rc =3D ret;
> > +   if (rc)
> > +           return rc;
>
> [Severity: Medium]
> As reported by Jakub Kicinski on v15 [1], can sit9531x_output_freq_set()
> commit a torn 34-bit DIVO into the active NVM bank when a partial write
> and its rollback both fail?
>
> Here sit9531x_output_freq_set() ignores both rc and back and always calls
> sit9531x_prg_commit().  Even after commit "dpll: sit9531x: add support to
> adjust output phase" skips the commit when back is true, a failed rollbac=
k
> still leaves *back false, so the mixed divider bytes are still committed.
>
> If SIT9531X_UPDATE_NVM_BANK also fails, sit9531x_prg_commit() sets
> bank_pending so sit9531x_prg_retry() commits the torn divider once I2C
> recovers.  A torn divisor can drive an output past its 250 MHz LVCMOS
> limit or to 0; skipping the bank update on any write error avoids this.
>
> Separately, "if (!rc) rc =3D rb_rc;" in the rollback loop of
> sit9531x_output_divo_write() is unreachable because rollback is only
> entered when rc is non-zero.

Fixed in v19: a divider a failed request left in the registers, part or
whole, is written back before any bank update, and reads as the old one
until then.

> > +                                 frequency);
> > +   if (rc) {
> > +           if (!sit9531x_output_freq_get(sitdev, dpin->id, &hz))
> > +                   moved |=3D hz !=3D was;
> > +   }
> > +   mutex_unlock(&sitdev->multiop_lock);
>
> [Severity: Medium]
> Does sit9531x_dpll_output_pin_frequency_get() need to perform 18 uncached
> I2C transfers on every get while holding dpll_lock?
>
> Each call to sit9531x_output_freq_get() switches across three pages with
> REGCACHE_NONE to read DIVN, the XO doubler, and DIVO.  A DPLL_CMD_PIN_GET
> dump on a 12-output part runs 216 synchronous I2C transfers under global
> dpll_lock and multiop_lock, stalling other DPLLs and IRQ/poll work.
>
> sit9531x_dpll_output_pin_frequency_set() also runs 18 transfers on any
> error, even when sit9531x_output_divo_calc() rejected the rate before
> touching hardware.  Returning cached sitdev->out[out_idx].freq (refreshed
> on set, failed write, or resume) would avoid bus I/O under dpll_lock.
>
> [1] https://lore.kernel.org/r/20261117021818.2220307-1-kuba@kernel.org

Fixed in v19: the rate is served from a cache, read again after resume
or a failed read.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
