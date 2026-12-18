Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634591;
	b=DqscEw30f/zmrxoO3JJUjb+yolqEpmBGR15WMfMdvE7zOtXTGiXh3n7yRn34QuqYdqz3
	 0nNBaHpJrqePHwOULYfWLkudS04eCcHKRrJA0ntrd+gkRFBsrEMeCMtj/z5rT0BpMr+bB
	 nSFbVqLbJ3OcXRJWgL3DC36sJT23CfHGAFu7/R7aN6EdxCEk4iJn/YqF6H1+ruEu38Eby
	 mA6TzRpZoVflMsXbb0Q/RhpBX8q+e7st9rDAMCpiGECMSI+1FMnl/Zrd5l04NLp04R2TN
	 49Kj6ZZNEvRS7NOs76g05/KuZ0eyQBziViFC3k/RBpGN5fvQKco5qtG2Ju3cpkcK/Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634591;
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
	bh=4P7kbCY6dgswG+SQtYWmlrgDSfOxguVmZEunHm/7wSI=;
	b=3XZPZIj9WEZ01ZnqBdjPlq09MMdK6Nku0Ar0+2xHSPnqTXAkL+Zn6rxtq/nc1KHkN0J+
	 LtnYx9d3RmkdRQ/HrP1wOeHIv0YcU6j+5MsavqbBqdq8xA0uHl9M0KfMPjECM1cCpp81Y
	 YeiSSA5fV9E2lLqQdPpDMQ9PJA/GjajnAB5LMgz8HiV9GXrvQB3tp/GuzW04xQkw3grQ7
	 YqC6sTqdjQcbZwNKRKZJB4DBvaVPEhvfgd+JcBsbLX7ZBrCkSjHEX9V3DO3Pw+8CdpAQH
	 wppo9JDCqx09BiQb39gDwcMo2zfwLJeGiLtLYjf/EWI9JzUcc42wcwiHOVHUqzL16EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=oOHee7Bf;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=c7Mtx6VJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB81606A337
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB81606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=oOHee7Bf;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=c7Mtx6VJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=4P7kbCY6dgswG+SQtYWmlrgDSfOxguVmZEunHm/7wSI=;
 b=oOHee7BfsFkLvkZqDQMrte5sekDL4tEbkoM2Uw0eGM9xVKLH87MrJYYlja6qqkmLnclbBMIIFqSV3i9BjUpnuevWF79l0rFvBMzz5rv1leeP/AdrKe4LG1J1TRBYrN/+/a/3knf8FGTJk42fZeREh1bWt1j/q5J0ePp5VAukPjHEmOX7iBz4DjYpX0VvGoK47EaoOjW3RTFapGrvHVRgJShal+H9vbE9cCWG9A9i5xWbt+NME+9taLOkFGPg6m9V/3S78W5r4fJIyTZPuWe6Tdl5SVaNkgl/nD7EEWXAMOsTJ7BEZI/tSGW1ypRpArqvH3fTJu91aen04s9TcEdNEw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022126.outbound.protection.outlook.com [52.101.43.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 1BBC0C0064
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wh6fpfTaudTVDoW/2A95VXZCui7CMllw3OMi6VSAy7Nv7Gj1ccdwC3VMCxZaaXT5ELcqdXZpqPVnH4Is8amzB/k3+wXjq64zl5nrY6JS6UJZzgbPvSdz0KDdzILg+ga6kf35JKFAuHSNiHKSf3gHssQ9ebgT3VFwJk1e5F9jPuqwfeXcKLXR/vo+4MygX2+2GFiWvFjxalX4SanNei1vObP8wBMvnKRu39utLriWur7axMLe+Z9gleYHeCBxh9msrFTvKXmrm1nmxGJc8dd0RHY5FIOD1gokzzbgFPz4S6Wm6p0jYmyD8OWmKYQrLT0EAjVG1ErqrWbQFIPYTcQnvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4P7kbCY6dgswG+SQtYWmlrgDSfOxguVmZEunHm/7wSI=;
 b=mp81TDEk1vNE9KGotlZKDVTnGPGzJU7aMf64q7pTjUmU0p+bhx/BCeUYb4OXoZMRtU15egog9qfhUC/WNABQb1Z8q/ou1F6O/bzQneHE2gc9fsVf/sazpf0WUw29Gd+YCt8GrCl4RazyKgNIwaNjXHgbK+WA1N6xrjvRGs5bDqZYRc9bhogqDnaJ7hqtfdgt8wsiS57Dmp4FHtkq6y+4E79x38agIHhulr+nvgd1Od9lR93XFiGR2Qa8uI5/Aerw9ZpSmJFqkN83ktJWVQsPMK1hqQP8Iw462gI78e2upDQMWKl2Hg7Nv5ZYLWxJV82dKXqlymd7P30wuT05OP5lyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4P7kbCY6dgswG+SQtYWmlrgDSfOxguVmZEunHm/7wSI=;
 b=c7Mtx6VJ99IK43yZsW5vH+IvCbeI7xZzKYV3BSo/2lI8UvNd4Grvxzte29UhMs9ck+Zo99g03rT5PM4RFfAOlGIfAxTnUB8M9D1SLDuFmG3Bw/BMvNyjqlPJDiJVtgjltShLJPk5UpO4+PEyFaefKQ4Ppx2Speqv+bJwAP3ZB++NXeGS0EznezYiD5XUbWym0sY4A/V/laaEOeoZEAGWgp68/961jMiQ+O3rRffRex8XIOoF2Fyvk7qYkrIptgvirpG8qCiHT2R9/L+RjqaDBk2c3t+qr/cnw0ocZ1sCWf6S2wMxq5nfI5AsYka0oerjeR6BhDCUriIUGHavMfOdAw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:56:27 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:56:27 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v18 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Topic: [PATCH net-next v18 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Index: AQHdicHKptRocA8NaEGfYDIXyMwua7daAoYAgAlv+IA=
Date: Fri, 18 Dec 2026 22:56:26 +0000
Message-ID: <20261218225623.61752-6-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-14-arouhi@sitime.com> <sashiko-outbox-266106@kernel.org>
In-Reply-To: <sashiko-outbox-266106@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 5099f44b-e7a5-4d1d-180d-08df5d5a25b2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|6133799003|56012099006|4143699003|5023799004|3023799007;
x-microsoft-antispam-message-info:
 uWiI4F0gUaKjxZBOKUiWQjNvt6c/hWEYWDDnrs8/DG4FflQ9fakJmHmns8rkUgkuP5ge2yqIb+xnLcXhYjxvgLEbKKplEpswAWl38hi4uWxWpwwy41l6Q2pome8GXjhoUTFmPTY8Z2qIHfErc4MokajRlRJXEob46JRzyMreveJcdPz9A1fLCsiWOmT8c+hjoB0iYX3fkT+ByxdolPNAD+Ugcoa72Ou37wTP5aHkdnWYNCyY+cn1RYFHVxbS6eordIHFZ/GX9WlC2jfiy8jAiCfE7UMOVaZ9ab3x2IwEkzIjtR5kU2Unij0vYL7pGFlWmCSJB2vDMhIpVLmvNY8E+7oVaCXd2TC6BROh+6x7rsGTdCbhcEuSUyHrBdqY6MQ1mKg3sGp7o8saNlT6Y9cfkRoiom0INaUtVzuzVUungAAuZ5m3Z1SJAwWC+s1o7l4DyaDoxBOALy1jG+TBY5jnOGPTEF5PNBXqihVusuXV2oLWqlPQUdQYvF+r2SHVwkc8tRCuDd2f0c6OJ42fkyZo3h+yygIyvBHzhv+xFLemEjfQkZwXEU0GXkl54/CyYWo6vC1s1+4+BTXx+kiVXVQCqauSBovP27KQw4RCIF9R7Cm1qhtrnTRHCCU/BFGtWNIhI5i0zoDzAsV8LVWVtaQyxHUK4MWbgZAqcAB/+xOII0j3OwBiE86k13006TB96y6GZXqDCcNDGdvK+amWbRzwYrzUXpVZvQtJ7IBS206i0w4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?OPdCI+CesVM81MG9cIloFXWnwGQvHxy5L4yxeLDR8sAUgJt5zFjPYONFLX?=
 =?iso-8859-1?Q?Zttt8ERYD2Vn+yCMbqJTp1h7MOxabqmoECPSUW9KXXVGCpMIvb4DccRJu5?=
 =?iso-8859-1?Q?HN+aAJMjv7qxkV4oO+WIvItTGmZh3LE3filmJN88IBcTs2h/oQTYcAwE72?=
 =?iso-8859-1?Q?V2ypunGjKSnMQcKSSizdacgaR2Z89azkPpEMqRySgCO32WbhuVQvbYrgai?=
 =?iso-8859-1?Q?OZpmIY65NNwMozyHOIDwZP5EC9YlgP4Moc9UorS8x/bvtFDxDqPiNW55s9?=
 =?iso-8859-1?Q?jW8Qm3SOR6kOlFBebI1ihe6oVO5aU6+IOx85jfWJXNuXSa219yomt//8a+?=
 =?iso-8859-1?Q?Nmem1v8xOcGd5s2IVCCmH2khS1WPWI3NxB/EGt0Wp9/Hnvvbzy2Soy08JY?=
 =?iso-8859-1?Q?Cm688aVx72RfM1b5XV3NjGEeQBLBFkwZ6TuHjqx/+Xa6tp5kNFLk+PM3kj?=
 =?iso-8859-1?Q?+hLNAX8W/i8Al3DA1HVylUkAhfxDhQoF05EpZRJwbhtMfI6KupoaiFsutG?=
 =?iso-8859-1?Q?3o/4pBLk/u9FmOgtE7dvllVMiirnMfVe5O70AjMHwUuzUKuijUPTT6JBqb?=
 =?iso-8859-1?Q?DZHbcWu1ddQYD5dwe6xwbDuWX2kxVV2rZX96XiMFPBdy9a8namStoxbiIf?=
 =?iso-8859-1?Q?AHJRr4VFsyN+fE9Aj5gFNJAMgAM33KoZMoqF7aitM5CJh86TlQmXQh/qcv?=
 =?iso-8859-1?Q?niBURaJ6PVDnae93lnwtMJIA2ToZcSF1XaJA0LL/e1cfiYULcqiLWHdluX?=
 =?iso-8859-1?Q?QuV4IkOK+3H3LS5R+XffH3qeMBlpoBtGPcBy2OpBb34cVfDUeQFoOmG4zf?=
 =?iso-8859-1?Q?lT51E4wJ/aJp5zZ6k2rAAZQdOx12xML8CrYSPe5kljcsy1P8Laf+Rzzeaq?=
 =?iso-8859-1?Q?FW1fiQQW2Fa90e677k/Na2BBmddpLPC2Z9vRFRKcP2McPrX7M63VRy3xbM?=
 =?iso-8859-1?Q?qb4zcQsvnWu0dDFpezHN6n+KO/HL4jVBFm8j3MKG9K2NU/ZpdyaUSBYI14?=
 =?iso-8859-1?Q?Bvz14CGbrEF5wDaVUDqzQ316F1j2BFFaunEPCvp0OWIUIa4xTZXJspYapL?=
 =?iso-8859-1?Q?DmDppLnnLyHUBnouGu2FKjA5F6fG+wgCfnH4Ww3vKYoW0Q6DfE7CC25o7M?=
 =?iso-8859-1?Q?x7kS4mfBVrFvhCG53yD+ANznulK8Jp71ub7SFZI7v7SfBqHj2SvIQDkOdB?=
 =?iso-8859-1?Q?rqz7NAwi4H3xRA3YMVsaXc7Vh6sX39x5CpEeQjQczEqXrdLQojgE3oO8c9?=
 =?iso-8859-1?Q?C80toyP8A+efj2rFcsDkhzTTKg5NPpceb6snhmIDG655QS6IB2r/dMuDd4?=
 =?iso-8859-1?Q?S8frqopctDPINgfqQMIGuQ30VfEqT3zhLegxbZSzJNqoiaU78XrmHMyWr+?=
 =?iso-8859-1?Q?59RzXKEX2CxfgvxBuAD0TpjhRPmpdaLXMQf8ZJk2oqqJR0CrxOLtFUyZzm?=
 =?iso-8859-1?Q?omAxQ0llRf7bnOllXD/GDJbQypiY3mKCdvuiMnw+p6GNJ5kYfs2NvwGzTQ?=
 =?iso-8859-1?Q?1o5ovA0w58c/+Pb7nIH0JjfE5V1l8jDXNqOiGxKf32UHPPlKKMewTMdkwj?=
 =?iso-8859-1?Q?jj0ymQlHZJdfi5ayosRyLd1nMufXkccHJv89e2Ywdrnw0Fwn6rs9I0btOM?=
 =?iso-8859-1?Q?zSX2ugGYaFdKZVBEmyxK9o6xDHhg4fAzkbmfdshuWOFbGDHz4PFTK7AH88?=
 =?iso-8859-1?Q?rq1ZJN4nNo+0jaiBcqUT2bo5NzE4I2VBZoULqhTs6Hwq5vHGxHNj3kKvRN?=
 =?iso-8859-1?Q?crh4FgnuzVwYPOeuqL+nRNDmZqP20NboEcOgzkGFBmmHosgYOlqgpidZ1I?=
 =?iso-8859-1?Q?75Oa1W2RKg=3D=3D?=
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
	XxlmfdPhuwK3k6IVVVACbFdseBP2Cj5HJVp8xYkM2M0wDf49TnpoP4qyFurNAfW5F5/wNLWytY0OgACCIgvzujyXQal4MO1/qddNfmbi1fv3+TE/WEkGgaMrb6VFho8N9lPPcN3j91liUikRlCgksk6RakzUDaR6e55hPk74YxJCjHwc0nZwTApTu7dc4wnUP/qFkHpUJDGuFF5ZLcGGhZK/VGYCRPQ50ChfIY+IjbqT01nJYjg0aGWJ+lvp7cNkg5Lq9mVCGrb9/7RpYBYAuJHeuNKrOssz090Igc1BWYGgrrhJtBpFBKUJpD/6ziBq70Yh06GOl2okKZ2X6ab0Qg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5099f44b-e7a5-4d1d-180d-08df5d5a25b2
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:26.9798
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FgQMHTfAhj3uWm7JRq1fU3Twl2SNn+2aOGqVNK57O6cOHsce+cgOKxah4Oj3dksI3opFqWEJ1TtlmhZ9obTfVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634589-LQaiXwtmtrvl
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634589;LQaiXwtmtrvl;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:18 +0000, sashiko-bot@kernel.org wrote:

> > +   sit9531x_drive_pins_ntf(sitdev,
> > +                           (outs_was ^ outs_now) | outs_unread |
> > +                           outs_moved, src_moved);
>
> [Severity: Medium]
> Should unread outputs in outs_unread be notified synchronously during
> sit9531x_resume()?
>
> When sit9531x_out_state_fetch() or sit9531x_output_phase_read() fails on
> resume, sit9531x_drive_pins_ntf() calls dpll_pin_change_ntf() under the
> global dpll_lock for each failed output.  The getters see state_stale or
> phase_stale and immediately retry those failing I2C reads for up to 12
> outputs, stalling resume and blocking other DPLL operations right before
> the poll worker is queued with delay 0.
>
> In addition, when the state read succeeds and only the delay read fails,
> sit9531x_dpll_output_pin_phase_adjust_get() sets out->ntf_pending =3D tru=
e
> and returns -ENODATA, which dpll_msg_add_pin_phase_adjust() treats as
> non-fatal.  That sends an incomplete notification omitting
> DPLL_A_PIN_PHASE_ADJUST during resume, followed by a duplicate once the
> poll worker recovers.
>
> Setting out->ntf_pending =3D true on read failure and excluding still-sta=
le
> outputs from the immediate sit9531x_drive_pins_ntf() call would let
> sit9531x_dpll_output_ntf_pending() retry and notify once the reads
> succeed, matching how intsync_stale is deferred.

Fixed in v19: the poll notifies them once the reads work.

> > +{
> > +   struct sit9531x_dpll *sitdpll =3D dpll_priv;
> > +   struct sit9531x_dev *sitdev =3D sitdpll->dev;
> > +
> > +   mutex_lock(&sitdev->multiop_lock);
> > +   sit9531x_intsync_refresh(sitdev);
>
> [Severity: Medium]
> Can calling sit9531x_intsync_refresh() and ignoring its error in these
> three getters repeat failing I2C sequences under dpll_lock?
>
> Both INTSYNC pins are registered on all four DPLLs.  When
> sitdev->intsync_stale is set and the bus keeps failing, a
> DPLL_CMD_PIN_GET dump holds the global dpll_lock while
> dpll_msg_add_pin_dplls() invokes state_on_dpll_get and
> operstate_on_dpll_get across all four DPLLs.  Because each getter returns
> 0 and leaves intsync_stale set, one dump runs sit9531x_intsync_src_detect=
()
> 12 times in a row (8 times for a single destination pin query or
> notification).
>
> When the page-0 read succeeds and EXT-page access fails, each attempt
> also runs sit9531x_intsync_debug_lock() -> sit9531x_write_close() with
> three retries and usleep_range(1000, 2000) sleeps, stalling all DPLL
> netlink clients across the system.
>
> Since sit9531x_dev_periodic_work() already refreshes intsync_stale via
> sit9531x_intsync_stale_retry() with backoff, serving cached state in
> these read-only getters (like the other input pin getters) would avoid
> repeated failing I2C transfers under dpll_lock.

Fixed in v19: the getters read no registers.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
