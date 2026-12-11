Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029320;
	b=deqeo9Au7Syut5PVu3ZDvEeuaf2bhBnU70xnxa7tVz4YR1AGZum8Innx+KmuqXClJsSp
	 6M0JK3t3scby0h7pri1hpv/HPeqHXf8rvIWUHVj5Sql6Bsik6irwtrR51Iidl8Lvfe7V9
	 tbRHn/4sMjJunI6bB0z9+kq7qYaCoigwErp1ko4JImWY1hUfMPa68ogktxR6uS0lJKpxh
	 sfjaotC/IZaBA4HgAz+/QlRzMQRNxGv26usfz0Q1Yh1+f91WgfP/gB7h4faoQa87rmfzs
	 JHKHu9nsFTFUzDvOo2PPQwYP5HiBKyUxDGuaqOHyCEOLC+p6iO29RWjjz4D2Kuo2TsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029320;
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
	bh=Szxlz5I+nS16kHh0L12E6w/QzaSg1hKJ8FJVjm2qIpM=;
	b=DwZbIzszJyFT8Efsvo8Kdl2oplC7qBDlImgJnXt0WgI0JUzVfHosTEz7UQ8CwM0nYo+N
	 Rs85S8FJUNJATLvatoWELHeNckpvsbcm2vEKckvhDF1y9sAD7ixxIGlRMlkSED84tlOpM
	 I0r8Dlv4S1+Ixw0BfFLdNufbfdC4qBWnEwfQZyNvpKIYFcQ7r6KWzdjimv+bI+de2DvVA
	 A6Ya6grOki0Y27OxShV0RM5BbYYRshqCkSKGSzc8IFBTJXDaFk5MaptTgkJT9xCSlZadL
	 BMn/I13kspn0ILG6SGUIKxVNZG+hqyQirjSp/Q5mMzA5ybCcNN37t6ACVR6hpXMi6+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=ReVnWy2E;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=ekdLIO3l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE0560A5BC4
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE0560A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=ReVnWy2E;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=ekdLIO3l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=Szxlz5I+nS16kHh0L12E6w/QzaSg1hKJ8FJVjm2qIpM=;
 b=ReVnWy2EJql3shnX+5EZgpVEweXCtCTOpSf7+myvXybZMIDz/tI/EbM2L7cOXlCtO6DgIGg0Tx681Jlk3knx1lVtcXMmNmoSRILN57i7prR2xzpDKLr+BIHZ8zojb2kaHlmd8F7i3543G91c4lUb7phFQGgQ5scLFb/Q7qGje7eVYdf7+6+8AM9d+YlsOZ5326MmoOrmEGihrTXbHW+2cphNgpnTS0ZAClKVcLpW8puViork+K6d4OV8F2Gcft4XKfnRzdsLtIha0TV6MiDGNtKl5xF3c+wtTyKErT42MRTwpH6fiyicSHw8HaI6wIJRe6FYdgRwt+DRGpFkN5H2sg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020115.outbound.protection.outlook.com [40.93.198.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 99F86240059
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:48:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JOCIK5f8YOIRqkmxvOh1xkJa/oEFyy3opmcrzVKacy5QHszbLIJ596lH6kMqJnK3kMeTZTmdmY5QCL7osU3eEbA8uYZBIL95XssvzYeY97EBHBxiIF0BTrBgQtYEe6BmRZ/q278LnPjSVUAaeV22jczDTUebPxshz6Xcw5GNZAgFlABZOPERI+/6Zm5H+8ivm2JbhMX+zPKH0VvobBBnPo7C3PNbp7yihE1HPDZBYg+Z/NQRyNaOGkKM3jyks9KxT23sg+N5QzWBwBB7XX5cgWiHFaZheh5LghHvtfcS2/J7oVO1RsJkmkN4yfMzOmYA1PGunjoyrBcE+Eg250yKpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Szxlz5I+nS16kHh0L12E6w/QzaSg1hKJ8FJVjm2qIpM=;
 b=ZwlBPC+4FXjACsH32hWQCCBrnYClrbXf0tmv2yPOw2dIZmCL+2OyYMurImiH0GQNmvfbYLg3xbC59BhAlAKgFY1L6cmFerHI2cp9JqeikJR3FVn4JDkXF7hWknJTubO8RVV+YU+jVlDSF9GatZEi3SfCjK2/1aiK7IV3/6nYduoC8Mid5OI3A1y1WXZKKO5uSweSeF5zqSR/yhSmoO+82okpUWrjBJMmMcJmd/1mLI/7M08G+phT4HZn+IdxbwCyu/bYtpprMdhdM7BKQyl/ZPT9Qz3wN+ttMHQc+9zRDlIbiVIcRjCmh37UkFuw20NXU5UyK5c3yvApfaFyVfeS4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Szxlz5I+nS16kHh0L12E6w/QzaSg1hKJ8FJVjm2qIpM=;
 b=ekdLIO3lRNE4agDyeBWQ/LB/fdgtetldfTaIwHI2sSdY6cAA2p7LEViXfKhMx5GcgXTKVkFcnXuCO5OGEuGUottxAB2v61Mr7+A5Nui8RcKtlixsa8469+QTdc6nt7PdpHbMjsMVcpXq4OcZlfWIp7yr8nvqYOQ/Eqo4MiMS9t0IIPE7FcX/sbD8gzMYK1zZ3fDBw2P4vAY433yy1t3oow95RpjBI58DyoKNW6LV0aGXCAHmbqPGV83tvunmeSTMe/fHoAD/IO/khq/5gJKF1H08MstcI8JwQ6cW2yjcxI7w+YFpOvTS9UyrOMkaeVs8hM3ANOiFFHzu2qXwCCdMUw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:33 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:33 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v17 08/13] dpll: sit9531x: add support to get and
 set priority on input pins
Thread-Topic: [PATCH net-next v17 08/13] dpll: sit9531x: add support to get
 and set priority on input pins
Thread-Index: AQHdge746Y1cfhhY0UufjhFCC2nKrLdKbKaAgA4S+AA=
Date: Fri, 11 Dec 2026 22:48:33 +0000
Message-ID: <20261211224832.7862-2-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-9-arouhi@sitime.com> <sashiko-outbox-246774@kernel.org>
In-Reply-To: <sashiko-outbox-246774@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 8610ab67-b7fb-4898-6ff1-08df57d8e24d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|4143699003|10067099003|6133799003|261009223027099003;
x-microsoft-antispam-message-info:
 zu795NkObybuYsIxTQ6FdjnDw0czvSjuxQyWh3/2T3276O0LlFfFRBc5aRcTqWMMmgNzMEuoa6Ztfv9Csl60fNfpWrAnMJqaDLWucPwOIFbNIplUqKURIQyUI19X7pgN6w4wQRC2bpHVhGZJpef6vNjffSkvlmGJkPMry2RpIMQAmOJczlg2/U1x/EXDW2PCx/gqRPJmeZ/7+PkeFoEgYzb57//YSsjEuNV34ftrR/6mRk0GtiHqiLgvH4nD1+xY6PZl8MEttQsBy3waqCYz9jFjXaV85+6ZY1K5hk74kKK1+OGANqY/taSrX1ntW99SbBOsSdytXJF9Ua+ZOcnUeJTlhZBPTwPdjsdn5Fs00065LRCsoAWBGQ511IiGscghxLObZqYeURBFkuse64hP/P6oUTl9rF5oqdtiNBqBIdtNHQ2U98re13tLNLcG1VLqJ70nTepDRnfZuz+auxneSZw7l0dnQee1orGIIVoilskHyG95kcC4shc+mJPT25xOVoRqGtSjW7a/d0HyGHcX9xWD7TpxLMs2z8r4NZdD4rA0B04B58QstnLr4uInHX7e8ayZimTJLdQCsmE1xVSMaCNedcbzyu0IF7HhOusrjSdSMciY41lGEqOF/SvIhg6DCa+kOm+Xq2Irc53bRcGn7MaD9dLTCjPZTiKXOA39HD5qDOy7LVCcMk8DF61Jgr5cNHkAuL529AM0GrFNwTw3jCyj3nqyRyT8MVcFkCKI/4w=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(4143699003)(10067099003)(6133799003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?b3VyV3RhSVRMdFg4Z0NXMCtjaklMajJUYjVwcTR5T1FOQlpoaU41TzFpUnNj?=
 =?utf-8?B?WlNwbkQya2d5UzhtbENJQnF6K0k3WGEvVk1rYk5NdDBFcGk0QXQ2ZjJiWUxa?=
 =?utf-8?B?K05tWkJpUUtyVTY1TzRBZzJpMG53dDRLMnhwRE45RFNHWlZrWnlxTjFHMU5J?=
 =?utf-8?B?b242bW8wSjNWZkN2NGIzZzhrM1RLblVOUlNvcjczUFhOWG9HNDYxSEh3Z1ZX?=
 =?utf-8?B?MVZRM2thWkxjMjJrSTJWSVNXTmZST3dTZHZkVDBvWnQ1KzFHUjl6ZzZyRGVu?=
 =?utf-8?B?aEs1cWp2WVYrbFlLWEFDd285WW5lMjlrTGJJZVlrcStVT1VVSDlTeFdKN0hz?=
 =?utf-8?B?TjlLenppTjFTdm9EVjNxQWU0OTVLY1crMjVGbGk5L1RHb0pGL1ljckgxc1dN?=
 =?utf-8?B?VFdyZWVBUldsTzJ6bFM4ZEswcU9maWlFMnNwMFBob0Q3Vk83QjY2bkxpbkVr?=
 =?utf-8?B?OEpIZHUzYU1tSzZJUFBCRGY3ZXlMYWh5OVgxVlR2T1BVT2QrTFVIWmtCek84?=
 =?utf-8?B?WllFZ3NNNVFVMkVVL2oxenQrbVNFa0FPNFZsOVFNRWFET1JzMW00UkM3eVNx?=
 =?utf-8?B?b09QZUF6U0xpWDZLNVpuU3d4dWNKQ2lzVUdqTG10WXlzVFZwWXE2MG5Ed2pl?=
 =?utf-8?B?eUQ0dU94VHJ4enRQU0o4NFQrQmIxcTZ1ZUN4SjBiS0FKWW9oRng0T0F4NTJM?=
 =?utf-8?B?MkpHV3JPOWszS1lpT1dnbm1Wbkd1SDl2N2VZZDl0aXg4VWpwT3NYQ0d3Z1NW?=
 =?utf-8?B?Yi9HbjdNd2l2MXlVNE9vdUtsOW42RUNVTVFRanRjSm5qU1YvSWRPL25Renpl?=
 =?utf-8?B?cWNsWmt6YVArQ2pOenQ2Sk8wWmw4bUxzZ0IwakNlZjVkSnc1WFBrSUdnZTJj?=
 =?utf-8?B?VkppUzhDdngrRWJZRlRtaTBnVWk0R3VMSDIwN0NaTi8xZVRYUEZoZUZFSW9O?=
 =?utf-8?B?azgxbVhsbU9RczhIZXNQeTd1K2tWR00xdW1JVkNOTmlEWVBieGVLMHJheGcr?=
 =?utf-8?B?cjIxYUgxZFQ3LzlxdWRRR1kxSS85SW1EZ3ZlK0V4R3pnUDIrMnM1YzFiRk1p?=
 =?utf-8?B?YjQ5ME5LSEpvWFJLYUVraUt4TFA0ZmgzTGJoTHV3QXhUYmtGbDhZK3JqSDIz?=
 =?utf-8?B?cGpjK0h4UmFiNFVMYm9FcG0zdWVaaW5CcVNSdWFPOXJ1aituRExvRzBjMVNj?=
 =?utf-8?B?bjNkdVBvVURucG1tTjhoL1ZNVFZYUFJJUUJHYWs1cFpYRzdjRjdXRFhLMUFk?=
 =?utf-8?B?aFFFMFB4MHdWM25xeHR0Y0NzcWFhYlRZWEp5NEJMS0paOGxDNkI2NlB3ZVZN?=
 =?utf-8?B?TUR3ZUFPYkRKT2pDM3IrTjVEdVU4ZHBvQWZmLzNVRWMvL0N4R3l0VUR0Mlp4?=
 =?utf-8?B?dVZkaUhNejdDZFRWa2xLbWZzN09VZTljZ3E2MkxoNXBDYm9GSjJEREJXM0FY?=
 =?utf-8?B?blhUdFJaeE1Cb2NkdFNISmtjMXRCM1Y3R2dXbDQ3aHFFbXNYbEc1WDB5eFlC?=
 =?utf-8?B?ZjZZUXhRYzl0RVpBL21iS1p4b0NCWWtlcmxyeEhKMUNwdTErQ3c1ejB0eWs1?=
 =?utf-8?B?Qmh5YXVNS3cvR2hzWmMyTk5nWVkvZFlMNHl6ajNVMVJEQVpuTFd2UkdzVkR2?=
 =?utf-8?B?NHliWmlkalVDVnlNYXlQcTlCMHdqeTJ5R1ZyN2dqTEtHek5Hc1phKzNlQ003?=
 =?utf-8?B?SHNibWg3eTBmYngyenBYWmJhczZ2czdkVUNXSHI3MkRiQVZZTE41QzUwYmVH?=
 =?utf-8?B?RTBwNjRtOHVaemxtb1NNOTBRQmJ1aWM0TkR3WXhtOVhpV0U4WXp4SEx2SzVu?=
 =?utf-8?B?ZnpBYnYveXV6dnovemtGbmNJS2RhbDEvUCt1cTNGV3pKOEZzVkp4T3hjeUFN?=
 =?utf-8?B?QUdnanJ6WFNjWkRiemFSdjI5WEVtSnBjYUI1M2Y4SmlYL01DS1I5L2V3c1N0?=
 =?utf-8?B?c2t6anVja1Bvd1VRYnBOQngyOEFWS1FiSzZzUytrM0QyVG9zZW51cHo0Vm1r?=
 =?utf-8?B?QnVkblU0SWd5VXhWRXNVTjhxalUzWm8zVEFDQ0taOEZCWVkvYkcrc0h2WXFp?=
 =?utf-8?B?QkU5SHNEcEwrYUdzekhQRFVhWloxSkZrSFh4VHlDSFNncE95eDNtNVpydlpv?=
 =?utf-8?B?Mm5mdEJkbnRDQ1U1cmVOZklyQXNBQTYzVjR1eVN1T0NsZ1FRamZoWkJvUndo?=
 =?utf-8?B?OTlPSmg3RTdsQldMbU03cjg4eGJnU1o2RTEyNzJBaUhFcFhEM0NhNVlPZWNE?=
 =?utf-8?B?Vnlldkw1UWQxblU3VC9JbTZMMC9hZXRaOEdkb0ZVaDVLY3lxNkcwem5VWWtn?=
 =?utf-8?Q?XNPFv7PMoyf3kH0AeD?=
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
X-Exchange-RoutingPolicyChecked:
	LiYyXXOw76bUQdgWDCpY7oqpccI6TLY+uqgCGNJlI1gkURkF5sK3ba5OTjkZvkoMlaAubCChqwGunf5IK/C158zVAAxIJ1LQ153pvNYPUt/L05Vb5Xs8McTrw1HbpHbFHz2HXazNdOKYDcpJpprifjz8WU81DU143OeVA5STKQ6iv1oIul41eFIVPMOlyqeuRRVbVEFcUSgRsjOzYP8UcRi67ujN9F/KEmlD9lGqwthQk5Ug08DV8ZhQDdMHWoAbobBJf9GZfazlFzC6LozUa8KHkSPfe4ym7BQS8rh402zq+2kwE2Y2JoxRdpadkxbpHJ76SYItR7nWFH+w3xfHNA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8610ab67-b7fb-4898-6ff1-08df57d8e24d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:33.0661
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hAaaxK+HE58DlQB6vMUieMBYaKZrdF+lBHpybu0rfmF00uXC9J6fqPYdTiHZkazY3ma4h6pce9ae3vb6VTZamw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029319-UWAACg3hqXSj
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029319;UWAACg3hqXSj;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gV2VkLCAwMiBEZWMgMjAyNiAyMzo1Mjo1OSArMDAwMCwgc2FzaGlrby1ib3RAa2VybmVsLm9y
ZyB3cm90ZToNCg0KPiA+ICsgICByYyA9IHNpdDk1MzF4X2lucHV0X3ByaW9fc2V0KHNpdGRldiwg
c2l0ZHBsbC0+aWQsDQo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l0OTUz
MXhfaW5wdXRfaHdfc3JjKGRwaW4tPmlkKSwNCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAodTgpcHJpbyk7DQo+ID4gKyAgIGlmICghcmMpDQo+ID4gKyAgICAgICAgICAgZHBp
bi0+cHJpbyA9IHByaW87DQo+ID4gKyAgIG11dGV4X3VubG9jaygmc2l0ZGV2LT5tdWx0aW9wX2xv
Y2spOw0KPg0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gU2hvdWxkIHNpdDk1MzF4X2RwbGxfaW5w
dXRfcGluX3ByaW9fc2V0KCkgY2FsbCBzaXQ5NTMxeF9kcGxsX3Bpbl9iYXNlbGluZSgpDQo+IGlu
c3RlYWQgb2Ygb25seSB1cGRhdGluZyBkcGluLT5wcmlvPw0KPg0KPiBXaGVuIGNoYW5naW5nIHRo
ZSBwcmlvcml0eSBvZiBhIGxpc3RlZCBpbnB1dCBwaW4gcmV3cml0ZXMgdGhlIHByaW9yaXR5DQo+
IHRhYmxlLCBzaXQ5NTMxeF9wcmlvX3RhYmxlX2NvbW1pdCgpIGZvcmNlcyBob2xkb3ZlciwgbGF0
Y2hlcyB0aGUgbmV3IHRhYmxlLA0KPiBhbmQgcmVmcmVzaGVzIHRoZSBjaGFubmVsIHN0YXRlIHZp
YSBzaXQ5NTMxeF9jaGFuX3N0YXRlX2ZldGNoKCkgYmVmb3JlDQo+IHJldHVybmluZywgYW5kIGRw
bGxfcGluX3ByaW9fc2V0KCkgaW1tZWRpYXRlbHkgZW1pdHMNCj4gX19kcGxsX3Bpbl9jaGFuZ2Vf
bnRmKHBpbikgd2l0aCB0aGUgcG9zdC1jb21taXQgb3BlcnN0YXRlLg0KPg0KPiBCZWNhdXNlIGRw
aW4tPm9wZXJzdGF0ZSBpcyBsZWZ0IGF0IGl0cyBwcmUtY29tbWl0IHZhbHVlLCBpZiBkcGluIHdh
cw0KPiBEUExMX1BJTl9PUEVSU1RBVEVfQUNUSVZFIGJlZm9yZSB0aGUgdGFibGUgcmV3cml0ZSBh
bmQgaXMgdGVtcG9yYXJpbHkNCj4gcmVwb3J0ZWQgYXMgRFBMTF9QSU5fT1BFUlNUQVRFX1NUQU5E
QlkgaW4gdGhlIGltbWVkaWF0ZSBub3RpZmljYXRpb24gd2hpbGUNCj4gdGhlIFBMTCBleGl0cyBo
b2xkb3ZlciBhbmQgcmUtYWNxdWlyZXMgbG9jaywgc2l0OTUzMXhfZHBsbF9jaGFuZ2VzX2NoZWNr
KCkNCj4gd2lsbCBsYXRlciBjb21wYXJlIHRoZSByZXN0b3JlZCBEUExMX1BJTl9PUEVSU1RBVEVf
QUNUSVZFIGFnYWluc3QgdGhlIHN0YWxlDQo+IGRwaW4tPm9wZXJzdGF0ZSAoc3RpbGwgRFBMTF9Q
SU5fT1BFUlNUQVRFX0FDVElWRSkgYW5kIG1pc3Mgc2VuZGluZyB0aGUNCj4gbm90aWZpY2F0aW9u
IHRoYXQgdGhlIHBpbiBiZWNhbWUgYWN0aXZlIGFnYWluLiBDb252ZXJzZWx5LCBpZiB0aGUgcHJp
b3JpdHkNCj4gY2hhbmdlIHN3aXRjaGVzIHRoZSBQTEwgYXdheSBmcm9tIGRwaW4gc28gaXQgYmVj
b21lcyBTVEFOREJZLCB0aGUgbmV4dCBwb2xsDQo+IHRpY2sgd2lsbCBlbWl0IGEgZHVwbGljYXRl
IG5vdGlmaWNhdGlvbi4NCg0KWWVzLCB0aGUgc2FtZSBpc3N1ZSBhcyB0aGUgbmV0ZGV2IGJvdCdz
IGZpbmRpbmcgb24gdGhpcyBwYXRjaC4gSW4gdjE4DQpwcmlvX3NldCByZS1iYXNlbGluZXMgdGhl
IHBpbiBhZnRlciBhIHJlcXVlc3QgdGhhdCBzdWNjZWVkZWQsIGFzDQpzdGF0ZV9zZXQgZG9lcy4N
ClRoaXMgZW1haWwgbWVzc2FnZSBhbmQgYW55IGF0dGFjaG1lbnRzIGFyZSBmb3IgdGhlIHNvbGUg
dXNlIG9mIHRoZSBpbnRlbmRlZCByZWNpcGllbnQgYW5kIGNvbnRhaW4gcHJvcHJpZXRhcnkgYW5k
L29yIGNvbmZpZGVudGlhbCBpbmZvcm1hdGlvbiB0aGF0IG1heSBiZSBwcml2aWxlZ2VkIG9yIG90
aGVyd2lzZSBwcm90ZWN0ZWQgZnJvbSBkaXNjbG9zdXJlLiBBbnkgdW5hdXRob3JpemVkIHJldmll
dywgdXNlLCBkaXNjbG9zdXJlLCBjb3B5aW5nIG9yIGRpc3RyaWJ1dGlvbiBvZiB0aGUgaW5mb3Jt
YXRpb24gaW5jbHVkZWQgaW4gdGhpcyBtZXNzYWdlIGFuZCBhbnkgYXR0YWNobWVudCBpcyBwcm9o
aWJpdGVkIGFuZCBtYXkgYmUgdW5sYXdmdWwuIElmIHlvdSBhcmUgbm90IGFuIGludGVuZGVkIHJl
Y2lwaWVudCwgcGxlYXNlIGNvbnRhY3QgdGhlIHNlbmRlciBieSByZXBseSBlbWFpbCBhbmQgcGVy
bWFuZW50bHkgZGVsZXRlIGFuZCBkZXN0cm95IHRoZSBvcmlnaW5hbCBtZXNzYWdlIGFuZCBhbnkg
YXR0YWNobWVudHMsIGFuZCBhbnkgcHJpbnRvdXRzIG9yIGNvcGllcyBvZiB0aGUgbWVzc2FnZSBh
bmQgYXR0YWNobWVudHMgdG8gdGhlIG9yaWdpbmFsIG1lc3NhZ2UuIFRoYW5rIHlvdS4NCg==
