Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029322;
	b=QGKwSDHuJp/ac9JLfki+J/rQeZC+3B07sJUgTEcrHxzzbsUiOLIJbMkhyvGH031mHvtG
	 CbdzWbZIUHUM5Jsc/Qyn3+zCrqH6NcQRl4D4xRnjcQFRAlcLY+5bThTGpo0KJjJ2Ygt19
	 4VLGLyR/DhcbKyjQPaoj/Omdstq40PW0hFIkDlmCbIeXJ6C7y3xPnMyx4C9xcwX83WyhA
	 o4+I/V8Ez5t3aG31puPjIZljXZhRGBTaYWK/ItfOEQbxPJhxAQRg75aJsuPvecmX4Xf4t
	 EOtLdF3LzMlqjm2ziFJMsPLcSMId2SUhZYWvRbo9A7eXYKlnLmyPt/mRatLhG6YIijQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029322;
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
	bh=7x3q5wilJ2yK+VT8kQgTrlyUk0AjycNxYGq59mF2OUI=;
	b=O8K1n7HHqWsYxFzoEMe1TaVKXURINe0NYDSFpPwMNzRaCwOajSyESd1KvDWIvRIUppgL
	 XULPaQPh2gVI2mD1AmNGvcXKiD9Up2oKQ7WtcM9L0kUVhZRy6BbhFkdRUS6Q31Al7O4fV
	 /w54U1lHAh/Ax3e/mb/7zFgMPIPwC+9/mKHd1VVZGTbQG2KQkELqdPbBd5TiQLjCvrWwA
	 6hJ3liqQyI1AHNTbPlEq3QxcMmKEzp1yWPeSjnGiXAq19Rf47BCIcixZkUmgZLH7B+Ixk
	 M1OT4rjIEDAAx+rbJi5YTiZsM6bXztZ0iYSUnFOzXr+ZwnuPa7QhnkZ3jlSQyaGjDCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=hU4Bk6PN;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=03ap30fc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C250A60A6F52
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C250A60A6F52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=hU4Bk6PN;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=03ap30fc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=7x3q5wilJ2yK+VT8kQgTrlyUk0AjycNxYGq59mF2OUI=;
 b=hU4Bk6PN+yH4dh++/kro5qCi6RPHYOP56szdCmY+STV12+jgrwUEvrTeDvSJCcbXLs0bnldaGrRftzyV9p/Pzt1hzDAI6AGXPxsiftlIXOAlJZRb2taImHNezmfNhky1woVbakjBssn1yMh9f269DkWdkbFMr/Y+y2jCPKQRZYkiizIdPAk50w73fHX5Scvqvc8u+mxQOY8jIwn0ypC2P3m+uFzEzeglJ0QUbtMC7/5QFWhZ3v5ORfzzS+5/kri5keZ8o+LS4ZY50xa0UHNUYU7xNZJfkdmWRJM7r6qYmRs0dhG5mvbmRT0HxMIGXPIo4vFL+gnIO1z3qvoSYKYQcw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022074.outbound.protection.outlook.com [40.93.195.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 0D48D6C0077
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:48:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AbIw58Z6jOKSwrNK4a7yhJWYDWKk0Zwr4ztj+ZTWd4bV2jPwKVcCwD4VUbnM+uphfZ1Uw41Y3HZcNxMMIHYkNhf6dDbqgBC0i8zPN2L4TfGrga4lzpfQimJCJ+3W+LlZTyHJoX8PQXfdWtlgIUBbHrGMmzfcaxrGEkfC8J8RoFjGiJsVu3NCk68/d0RUDRCxXKZ6vs/WlDxHzpbJJWYecVANuZYp6vsdUsIQMKUY5mLy7GuVHqQCAbyB23kuf/jh11ccORX57nMvj+Y0RJrjIeDyYRKMHVjRKbS22n/YTFIGQ8VUppDJE72rc2I4+efsoVjZYu5gybocOBmuk0BAkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7x3q5wilJ2yK+VT8kQgTrlyUk0AjycNxYGq59mF2OUI=;
 b=jQfwxFvP63jpLh0gzBFs9j/DBCd1IN2et5xKex/qziz9om96YVeViwfP8lWM67BW8fjNDNwMgQiBw4VEMamfk4LIpu4LA+/5JZhycY0tKOy/A1/1PNDyXzlolozE14biGLnfhhhZHD6ZN4/egHfAbtcshf08bpBJHQyb08mQsJ+LTom8Mb4gjvZRJoNJ6t6iKyuc1tG7ZvfyuUVUj+2d3fROEL/4cu/90gTKAWTNDUrNELG/Y9cJyBa86wxgaroY0Y4AF5kxr0ip1yaik6AjI3aG6tCnAY86f6dXMMJIWvuyXmox2h1Eq+JnD8/RQAK9gBVO9aNY7elKO0bHiqHWhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7x3q5wilJ2yK+VT8kQgTrlyUk0AjycNxYGq59mF2OUI=;
 b=03ap30fcRda5NrhTkNbXmd4hPvx29u7BfxngGCnuH3gpQAEfz+Iz8Bn9IUyFOQuh2uUjBWNOsBgRGKQeEXg4Xg/7gWC8+460aPIsgjz7oABn1xXWFHjtHUgB8JPnn25L42qq17mGej6muYuPQGivFurkubXtIctaQBcBVT3mJoNVbu2Ucy9UZJmtsoj2Vv+gcI3vT1o+0mErFKloqresDciG4K/SUDouwOYWGPwauRgcup8EFYPAz0FO6xzZ1TIuUGvpeULUMQkm3UOlFR6yQ5qYN2Fe5VLx7uRN+SEnfjOrBqBnhq0FnmGRCMC41+NdnEvw6MXBAkDOiQQUwcdp6g==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:34 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:34 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v17 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Topic: [PATCH net-next v17 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Index: AQHdge76sQOvfcfJ802BEksrQvcUILdKbKcAgA4S+QA=
Date: Fri, 11 Dec 2026 22:48:34 +0000
Message-ID: <20261211224832.7862-4-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-14-arouhi@sitime.com>
 <sashiko-outbox-246779@kernel.org>
In-Reply-To: <sashiko-outbox-246779@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 7f790f39-8be2-4408-0447-08df57d8e30d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|4143699003|10067099003|13003099007|6133799003|261009223027099003|3023799007;
x-microsoft-antispam-message-info:
 KBgL6WQU2Pesy3MUDnMOmDfwzLzV8nlytm4Mb0EQeH8+OWhMMyXMR6+lTs6HjteUADuhtuCY6P1qcmHbfRcrlqGHl4CGuOBFRiwzfgyyw6Va3VcdgAhN8C8EaPUJRH4Ls3lGlr7X63MhW3/VMY9vJctUnKtuHOmf7+nxC9WF327vLHeN7A0aJCuyyYHHSr/zQEXhGFJB+WgEKTPAHP4/xW4g2PUW4JUxbDYH1Nil2t0JV2c2ez/yLiCXqYegWwTD6EFjIFKoDoAvVAIm6rFutrNhvdlbdYYxz7cr6uZKbUV3Jg/zz79yvj0jAmoYyrvHIWfnLF3fKztqI4CvYfH+SB/JyuoyxsiVAnXNJzjii0bys/sNSlH3qA5Yi9uaNMmarr8cwtfA0PRF9Vfe70WwgO/ZPB1D+tc8K1n3BSzG46DfNiBAP3sXbJPEflqiRtoDSd1N//3eiwqWceeeF/oKjl/r8xXMw1sr35WN5jC4Z1FRbitJg8gJPcIetlFy1/14gGEhtf4TgXDScvVdSy9xDTmagEaOoBvOVJqro5zaKe/i9d7iKYxOXAijyR1BgSSjPzGCqCW8q6SC/5QAoQd4CAl1488laXkB4eL7XT2+gaMQ4PHfLwG4HL57NSMJazTRe7klkJMsxGqlMhofuMh2D5dOxngo2SIhcDFWCh7Mg9o=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(4143699003)(10067099003)(13003099007)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VzAwRkRQeTVTR0VsckRhakt1YW5MdkxBbDN1cGI1OFl3bFd6Y3N3RUdVS0dR?=
 =?utf-8?B?YTEvL1VwV1g2ZHREaTZOaG5aYmVNWWhab2pPdDFqelpmZXVxUWw3Qms1VWpu?=
 =?utf-8?B?TEdHZW84bFg3UnBpenNnQTFrTnRQL3I0bUdJdUVhSnp2aWlrRkxVMUI0RVlt?=
 =?utf-8?B?cFZDQWg5ZVg2aWlaZmtsUW1CODZlaDViT0h1VHlEb1VrQVQwYnduZ1h0YlM5?=
 =?utf-8?B?ZUxITGFGeWdRQlFlNXBpcGZHdXVvcjJBUE8wR2o3ZkhocFAzYWd5REZIOUdF?=
 =?utf-8?B?Myt4cWhQcU9uYW1jRXpVWjlHOTdrMkhramR4a3RxY09WUDBndkhVR3hHOFBZ?=
 =?utf-8?B?enB2dVgwcFM3a2RvcEZoeGNIa3hOa3JtczZpN0xCV1g5VUVNNFFkcDZpSUJT?=
 =?utf-8?B?ZmU1bG0xMDN3bmJSZW9Na2h3MHYyS0d0N0lMVUlsZm51ck8yVEdQcXlWTElu?=
 =?utf-8?B?ZXY4Z2VVYXNtREVFajNCKzZWMVptMTROYUlwUkxNM3QyYzcwMm5Nak1ydllD?=
 =?utf-8?B?MzV4UWJQZGxFZDFvZVNONVNaaHEyKzF2a2FGamdKdXdxcTIySFdrSTArRmpv?=
 =?utf-8?B?clZrVFlGL01kQU1JYnFKZGpzK255ZEYwdDQ1d0IxYmYvMHJQRnUzWXhHRjJW?=
 =?utf-8?B?dTk2UDlwU09VTmt1eTc1NTlxZFJvNjJQNTBHblhVVE92OUtheGxuYkQ1WldI?=
 =?utf-8?B?NjZ2RDFYTEd5UlBXTjhLeDVCRDd4Mkd1M2VheVd4L3RmbldSS0dRZVM4RWFD?=
 =?utf-8?B?aFlmSjBiVnNFbzQrZyt0b2p3SHZ4RURHa0NlM2h0RHdheE1TTzFJMWF2N0Zy?=
 =?utf-8?B?TzZxWjlZV0NjM29aVC8wRHpCTUs3K0hPcFA0MHVlY3QrV05wWUZVckkwY1Mv?=
 =?utf-8?B?VEFRUU9LVDkzdGZYUFhiSjZmV1JwYzFreUIrOW5LUmVTQ2dTdFdDaURQd1Zy?=
 =?utf-8?B?aEtSNmsyWmlPOE9rZDFNSXNyY2p6a1pjWGxZN0VvenFSZ1NDRWtTbllEZmFt?=
 =?utf-8?B?NlpGcXdyTGllQi93akNSWlIzWXpacW44S1RsNjNhVnNVOWN2MDVWQUxiNWJM?=
 =?utf-8?B?OVRvMGg0UjNOTks3R0hRVmFJTitobU90cE42VUVMK2cxaTNNSnNTZWc2L1hX?=
 =?utf-8?B?UThLWnBRZlVUNWtnOUJxSU42eUNUOHM0aitMZE80QmxMYmtTQm83Mi9DeUYz?=
 =?utf-8?B?NEwrZnorcXRpTldEZzFNVWJCOEVBeUFrRDVJWjhWV2J2cVd4bWtDS0NMVWFK?=
 =?utf-8?B?bVZqbmNtRHFlVnNjclY5ZUUrTHoyV09JVDVodU5haXBBcmtZeVRhM3VmdDBm?=
 =?utf-8?B?WllKWk9TOUZjUFJhOEJQNjg5akIvK2FEYWh6RTN0TGZ5R3UvNkMzTEtIWXJz?=
 =?utf-8?B?NmEvSHk2S3o0dWdEMDBlNWlTL0Q3cVBFYnIvZTdILzZQMUNCWTgvQ2tkYnp1?=
 =?utf-8?B?aHZBNGduMDlpWFRFbnJEZ3BjejhOSEpwRERRRnNzTWJGNG9jWTRteDJ5czFq?=
 =?utf-8?B?Wk93L09ZMkJSaWl3amRUTUN4em5LUDhEUTBtTnF1eWJVa1VPUUFRZzZtSXg5?=
 =?utf-8?B?QkxocnpYTW5BbEpybTJCdmNiZGVSUzBDdnUvcXQ2VmQwUjNOYVhseUdHZWVF?=
 =?utf-8?B?cXQ0cnlLRklsWDI3c2ZlQWFvdkV3YXRtSkxvamFVYTBsaEVJR2RhdnVuTTVC?=
 =?utf-8?B?ZEVVL2NQdVRtbFVaVXhnZ3JYcDVFMTlFNlJVb1cvbStKS0t2SERla3ZRaFBJ?=
 =?utf-8?B?SWRJSGRDQzhWd3pnOHBYcDdZSWM3NXUzMHdlTTR3Z3gxUElkM1ZSWHM0MWFF?=
 =?utf-8?B?eWEzdUtnZXdNVFI3M2JzK3QwU09RMXJ4VW8rSWc1WDdONHRKYmdkeWQrY1pF?=
 =?utf-8?B?NGNuRzJVL3U2NHUrTmo3VjVXSG1NSnZSaVJ6b1J3bElKK0IwcnJQa0U1a0FS?=
 =?utf-8?B?VUdCekFILzVNc1N5M1FLdGlyV2lVM0hWd0xabHhEY01RTyswVmJVZkNpUjVE?=
 =?utf-8?B?My9HdVY1dUJzSTBVREg1aENJRGkvdEFqQWllU0dPYVBqU2JBTFVRVGoweml4?=
 =?utf-8?B?ZzF6S0NWc3YyRjlvRmdhMnVwTlZrL3pSWlRVK3ZKbWNqR09YaTExWWlWd2dn?=
 =?utf-8?B?N0lMVm5SVVVtYThNRFlGYW04czlsWDFYMnJaZTFjell0NzAweDFKYTJQSE5j?=
 =?utf-8?B?Z2tXV1B3b2k0Sm9peUtUQ1kybjBIMmZmVSt1OXUreWNJRlRVVVBGRWdxZVRP?=
 =?utf-8?B?dWV3eUdLVlF6ZnJHMGpWU09FOXN3WG9jV2pRR1BHdGRkREFJYkVzVzV4NkVk?=
 =?utf-8?Q?sL/DZRYasB3alRQ6kf?=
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
	OMGLL+UGSLpneMENL5lgreb6YGyWF8aARCXTEinQQLRDUGKoff3tnBbsOQxQd6eR+vKUnYkkRbXTLDQ+7jF05n36DYC3MZR+tJSgmU2ENkqit2WUgIjZU3pue0CovN/QFdFFWilkedbkjZ5mGHDocp5zU3qa9eeb5ZJ671HQp2N+U8rkoTcERefKyBLzbgAmUFx5vTRvxgG1XSO9Pnlla193sg2CILRPJXsMVuFkEGCssEEKVu3jgWQcr6xJ0yyqWvYeuG9No8xaf9l5PnH+U1BHmOSRV+Wh1DLCg9BkaV27NBspOO5tVDRpx0FcBmbfI8ZDMqXBAZmZ+kHTgUKafg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f790f39-8be2-4408-0447-08df57d8e30d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:34.3369
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qgERSpDuLCQwEq0XX2oXy1OSblwiiDJmNMSn1OeQpLrP5kAUZgErDiXbUNyJNnH7GxArEAzCJjRU5BnWPUGWDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029320-iveTz7-eHH4j
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029320;iveTz7-eHH4j;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gV2VkLCAwMiBEZWMgMjAyNiAyMzo1MzowMCArMDAwMCwgc2FzaGlrby1ib3RAa2VybmVsLm9y
ZyB3cm90ZToNCg0KPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICBrZXB0IHw9IEJJVChp
KTsNCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgY29udGludWU7DQo+ID4gKyAgICAg
ICAgICAgICAgICAgICB9DQo+ID4gKyAgICAgICAgICAgICAgICAgICBzaXRkZXYtPm91dFtqXS5y
ZXRpbWVfcGVuZGluZyA9IGZhbHNlOw0KPiA+ICsgICAgICAgICAgICAgICAgICAgcmV0aW1lID0g
dHJ1ZTsNCj4gPiArICAgICAgICAgICB9DQo+DQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBDYW4g
c2l0OTUzMXhfcmV0aW1lX2tlcHQoKSBsZWF2ZSBvdXQtPnJldGltZV9wZW5kaW5nIHBlcm1hbmVu
dGx5IHN0dWNrIGF0DQo+IHRydWUgb24gcmVzdW1lPw0KPg0KPiBzaXQ5NTMxeF9yZXRpbWVfa2Vw
dCgpIHJ1bnMgaGVyZSBiZWZvcmUgc2l0OTUzMXhfb3V0X3N0YXRlX2ZldGNoKCkNCj4gcmVmcmVz
aGVzIG91dC0+cm91dGVkIGFuZCBvdXQtPnBsbF9pZHggZnVydGhlciBkb3duIGluIHNpdDk1MzF4
X3Jlc3VtZSgpLA0KPiBhbmQgdGVzdGluZyBpdHMgcmV0dXJuIHZhbHVlIHdpdGggaWYgKHNpdDk1
MzF4X3JldGltZV9rZXB0KHNpdGRldiwgaikpDQo+IGFsc28gdHJlYXRzIGEgbmVnYXRpdmUgSTJD
IGVycm9yIHJldHVybiBhcyBrZXB0LiAgSWYgdGhlIG91dHB1dCBiZWNhbWUNCj4gdW5yb3V0ZWQg
b3ZlciBzdXNwZW5kIChvciBhIHJlYWQgZmFpbHMgaGVyZSBhbmQgc2l0OTUzMXhfb3V0X3N0YXRl
X2ZldGNoKCkNCj4gdGhlbiBmaW5kcyBpdCB1bnJvdXRlZCksIHRoZSByZXN1bWUgZGVsYXkgcmVh
ZGJhY2sgc2tpcHMgdGhlIG91dHB1dA0KPiBiZWNhdXNlIG91dC0+cmV0aW1lX3BlbmRpbmcgaXMg
c3RpbGwgc2V0LCBhbmQgZXZlcnkgbGF0ZXIgcG9sbCBpbg0KPiBzaXQ5NTMxeF9yZXRpbWVfcmV0
cnkoKSAtPiBzaXQ5NTMxeF9vdXRwdXRfcGhhc2VfYWRqdXN0X3NldCgpIHJldHVybnMNCj4gLUVO
T0RFViB3aXRob3V0IGNsZWFyaW5nIG91dC0+cmV0aW1lX3BlbmRpbmcuDQoNCk5vdCBpbiB2MTg6
IHNpdDk1MzF4X3JldGltZV9rZXB0KCkgaXMgZGVsZXRlZC4gQSBwZW5kaW5nIHdyaXRlIHN0YXlz
DQpwZW5kaW5nIG92ZXIgcmVzdW1lIGFuZCB0aGUgcG9sbCBhcHBsaWVzIGl0Lg0KDQo+ID4gKyAg
IH0NCj4gPiArICAgaWYgKHNpdGRldi0+Zmx1c2hfY3RybF9wZW5kaW5nICYmICFrZXB0KSB7DQo+
ID4gKyAgICAgICAgICAgZGV2X3dhcm4oc2l0ZGV2LT5kZXYsDQo+ID4gKyAgICAgICAgICAgICAg
ICAgICAgImZsdXNoIHRyaWdnZXIgc291cmNlIHNlbGVjdCBwZW5kaW5nIGJlZm9yZSBzdXNwZW5k
LCBkcm9wcGVkXG4iKTsNCj4gPiArICAgICAgICAgICBzaXRkZXYtPmZsdXNoX2N0cmxfcGVuZGlu
ZyA9IGZhbHNlOw0KPiA+ICsgICB9DQo+DQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBBcyByZXBv
cnRlZCBieSBKYWt1YiBLaWNpbnNraSBvbiB2MTUgWzFdLCBkb2VzIGNsZWFyaW5nDQo+IHNpdGRl
di0+Zmx1c2hfYXJtX3BlbmRpbmcgcGVyIFBMTCB3aGVuICEoa2VwdCAmIEJJVChpKSkgbG9zZSB0
aGUgdW5kbyBvZg0KPiBzaWJsaW5nIFBMTHMgcGFya2VkIGJ5IGFuIGVhcmxpZXIgcGhhc2UgZmx1
c2g/DQo+DQo+IHNpdDk1MzF4X291dHB1dF9waGFzZV9mbHVzaCgpIHBhcmtzIGV2ZXJ5IGFybWVk
IHNpYmxpbmcgUExMIGJ5IGNsZWFyaW5nDQo+IFNJVDk1MzFYX1BMTF9QSEZMX09OX0RFTUFORF9F
TiBhbmQgcmVjb3JkcyBhbnkgZmFpbGVkIHJlc3RvcmUgaW4NCj4gc2l0ZGV2LT5mbHVzaF9hcm1f
cGVuZGluZy4gIElmIG9uZSBQTEwgaGFzIGEga2VwdCByZS10aW1lIHdoaWxlIGFub3RoZXINCj4g
UExMIHdpdGhvdXQgYSBrZXB0IHJlLXRpbWUgaGFzIGl0cyBiaXQgc2V0IGluIHNpdGRldi0+Zmx1
c2hfYXJtX3BlbmRpbmcsDQo+IGNsZWFyaW5nIHRoYXQgYml0IGluIHRoZSBwZXItUExMIGxvb3Ag
cHJldmVudHMNCj4gc2l0OTUzMXhfcGhhc2VfZmx1c2hfdW5kb19yZXRyeSgpIGZyb20gcmVzdG9y
aW5nIGl0IGJlZm9yZSB0aGUga2VwdA0KPiByZS10aW1lJ3MgZmx1c2ggcmVhZHMgU0lUOTUzMVhf
UExMX1JFR19QSEZMX0NUUkwgYWNyb3NzIGFsbCBmb3VyIFBMTHMsDQo+IGFuZCB3aGVuIGtlcHQg
PT0gMCBvbiBhIHBhcnQgdGhhdCBrZXB0IHBvd2VyIGFjcm9zcyBzdXNwZW5kLCBkcm9wcGluZw0K
PiBmbHVzaF9hcm1fcGVuZGluZyBhbmQgZmx1c2hfY3RybF9wZW5kaW5nIGFiYW5kb25zIHRoZSB1
bmRvIG9mIHRoZQ0KPiBkcml2ZXIncyB0ZW1wb3JhcnkgcmVnaXN0ZXIgdmFsdWVzLg0KDQpOb3Qg
aW4gdjE4LiBUaGUgcmVzdW1lIGRyb3BzIGFyZSBkZWxldGVkOiB0aGUgZHJpdmVyIGNhbm5vdCB0
ZWxsIHdoZXRoZXINCnRoZSBwYXJ0IGtlcHQgaXRzIHBvd2VyLCBzbyBhIHBlbmRpbmcgd3JpdGUg
c3RheXMgcGVuZGluZyBhbmQgdGhlIHBvbGwNCmFwcGxpZXMgaXQuDQoNCj4gPiArICAgc3JjX21v
dmVkID0gcmMgfHwgb3duZXIgIT0gc2l0OTUzMXhfaW50c3luY19vd25lcihzaXRkZXYpOw0KPiA+
ICAgICBtdXRleF91bmxvY2soJnNpdGRldi0+bXVsdGlvcF9sb2NrKTsNCj4gPg0KPiA+ICsgICBz
aXQ5NTMxeF9kcml2ZV9waW5zX250ZihzaXRkZXYsDQo+ID4gKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgIChvdXRzX3dhcyBeIG91dHNfbm93KSB8IG91dHNfdW5yZWFkIHwNCj4gPiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgb3V0c19tb3ZlZCwgc3JjX21vdmVkKTsNCj4NCj4gW1NldmVy
aXR5OiBNZWRpdW1dDQo+IFdoZW4gc2l0OTUzMXhfb3V0cHV0X3BoYXNlX3JlYWQoKSBvciBzaXQ5
NTMxeF9pbnRzeW5jX3JlYWRiYWNrKCkgZmFpbHMgb24NCj4gcmVzdW1lLCBkb2VzIGNhbGxpbmcg
c2l0OTUzMXhfZHJpdmVfcGluc19udGYoKSByaWdodCBhd2F5IGxvc2UgdGhlIHJldHJ5DQo+IG5v
dGlmaWNhdGlvbiBvciBzZW5kIHN0YWxlIHN0YXRlPw0KPg0KPiBzaXQ5NTMxeF9kcml2ZV9waW5z
X250ZigpIG9ubHkgc2V0cyBvdXQtPm50Zl9wZW5kaW5nIG9yDQo+IHNpdGRldi0+aW50c3luY19u
dGZfcGVuZGluZyB3aGVuIGRwbGxfcGluX2NoYW5nZV9udGYoKSByZXR1cm5zIGFuIGVycm9yLg0K
PiBIb3dldmVyLCB3aGVuIG91dC0+cGhhc2Vfc3RhbGUgaXMgdHJ1ZSBhbmQgdGhlIHJlYWQgZmFp
bHMgYWdhaW4gaW5zaWRlDQo+IGRwbGxfcGluX2NoYW5nZV9udGYoKSwgc2l0OTUzMXhfZHBsbF9v
dXRwdXRfcGluX3BoYXNlX2FkanVzdF9nZXQoKSByZXR1cm5zDQo+IC1FTk9EQVRBLCB3aGljaCBk
cGxsX21zZ19hZGRfcGluX3BoYXNlX2FkanVzdCgpIHRyZWF0cyBhcyAwOw0KPiBkcGxsX3Bpbl9j
aGFuZ2VfbnRmKCkgdGhlbiBzdWNjZWVkcyB3aXRob3V0IHNldHRpbmcgb3V0LT5udGZfcGVuZGlu
Zywgc28NCj4gc2l0OTUzMXhfZHBsbF9vdXRwdXRfbnRmX3BlbmRpbmcoKSBuZXZlciByZXRyaWVz
IG9yIG5vdGlmaWVzIG9uY2UgdGhlIGJ1cw0KPiByZWNvdmVycy4gIFNpbWlsYXJseSwgc2l0OTUz
MXhfZHBsbF9pbnRzeW5jX3NyY19zdGF0ZV9vbl9kcGxsX2dldCgpDQo+IGlnbm9yZXMgZXJyb3Jz
IGZyb20gc2l0OTUzMXhfaW50c3luY19yZWZyZXNoKCkgYW5kIHJldHVybnMgMCwgc28gYSBmYWls
ZWQNCj4gcmVhZGJhY2sgb24gcmVzdW1lIGltbWVkaWF0ZWx5IG5vdGlmaWVzIHRoZSBzdGFsZSBw
cmUtc3VzcGVuZCBvd25lciAob3INCj4gc2VyaWFsaXplcyBjb25mbGljdGluZyBvd25lcnMgYWNy
b3NzIHRoZSBmb3VyIERQTExzIGlmIHRoZSByZWZyZXNoIHJlY292ZXJzDQo+IG1pZC13YWxrKS4N
Cg0KWWVzLCB0aGUgc2FtZSBpc3N1ZSBhcyB0aGUgbmV0ZGV2IGJvdCdzIGZpbmRpbmcgb24gdGhp
cyBwYXRjaC4gSW4gdjE4DQp0aGUgbm90aWZpY2F0aW9uIGlzIHNlbnQgb25seSB3aGVuIHRoZSBy
ZWFkIHN1Y2NlZWRlZCBhbmQgdGhlIG93bmVyDQpjaGFuZ2VkLg0KDQo+ID4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFNJVDk1MzFYX0lOVFNZTkNfUElOX0lE
LA0KPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdGF0
ZSk7DQo+ID4gKyAgIG11dGV4X3VubG9jaygmc2l0ZGV2LT5tdWx0aW9wX2xvY2spOw0KPiA+ICsN
Cj4gPiArICAgcmV0dXJuIDA7DQo+ID4gK30NCj4NCj4gW1NldmVyaXR5OiBMb3ddDQo+IEFzIHJl
cG9ydGVkIGJ5IEpha3ViIEtpY2luc2tpIG9uIHYxNSBbMl0sIGRvZXMgZm9yY2luZyB0aGUgSU5U
U1lOQw0KPiBkZXN0aW5hdGlvbiBwaW4gdG8gRFBMTF9QSU5fU1RBVEVfRElTQ09OTkVDVEVEIHdo
ZW5ldmVyDQo+IHNpdGRldi0+aW50c3luY19zcmMgPT0gc2l0ZHBsbC0+aWQgKGhlcmUgYW5kIGlu
DQo+IHNpdDk1MzF4X2RwbGxfcGluX3NuYXBzaG90KCkpIGhpZGUgdGhhdCB0aGUgUExMIHN0aWxs
IHNlbGVjdHMgSU5UU1lOQz8NCj4NCj4gV2hlbiBhIFBMTCBoYXMgYSBwYXJ0aWFsIG9yIHVuZW5h
YmxlZCBJTlRTWU5DIHBhdHRlcm4gb24gaXRzIEVYVCBwYWdlDQo+IChzaXRkZXYtPmludHN5bmNf
cGFydGlhbCBpcyB0cnVlKSBhbmQgYWxzbyBsaXN0cyBJTlRTWU5DIGluIGl0cyBwcmlvcml0eQ0K
PiB0YWJsZSBvciBtYW51YWwgc2VsZWN0aW9uLCBib3RoIGl0cyBzb3VyY2UgcGluIGFuZCBpdHMg
ZGVzdGluYXRpb24gcGluDQo+IHJlcG9ydCBEUExMX1BJTl9TVEFURV9ESVNDT05ORUNURUQsIHll
dCBjb25uZWN0aW5nIHRoZSBzb3VyY2UgcGluIG9uIHRoYXQNCj4gUExMIGZhaWxzIGluIHNpdDk1
MzF4X2RwbGxfaW50c3luY19zcmNfc3RhdGVfb25fZHBsbF9zZXQoKSB2aWENCj4gc2l0OTUzMXhf
ZHBsbF9pbnRzeW5jX3NlbGVjdGVkKCkgd2l0aCAtRUJVU1kgKCJQTEwgc2VsZWN0cyBJTlRTWU5D
IGFzIGENCj4gcmVmZXJlbmNlOyBpdCBjYW5ub3QgZHJpdmUgaXQiKS4NCj4NCj4gWzFdIGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjExMTcwMjE4MjcuMjIyMDQ1Ni0xLWt1YmFAa2VybmVs
Lm9yZw0KPiBbMl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTExNzAyMTgyNy4yMjIw
NDU2LTEta3ViYUBrZXJuZWwub3JnDQoNCk5vIGxvbmdlciBpbiB2MTguIFRoZSBkZXN0aW5hdGlv
biBwaW4gaXMgZm9yY2VkIERJU0NPTk5FQ1RFRCBvbmx5IG9uIHRoZQ0KUExMIHRoYXQgZHJpdmVz
IHRoZSBsaW5lOiB0aGUgZ2V0dGVycyBjb21wYXJlIHNpdDk1MzF4X2ludHN5bmNfb3duZXIoKSwN
CndoaWNoIGlzIG5vIFBMTCB3aGlsZSB0aGUgcmVjb3JkIGlzIHBhcnRpYWwuIEEgUExMIHdpdGgg
YSBwYXJ0aWFsIHJlY29yZA0KcmVwb3J0cyBpdHMgc2VsZWN0aW9uIG9mIElOVFNZTkMgbGlrZSBh
bnkgb3RoZXIgUExMLg0KVGhpcyBlbWFpbCBtZXNzYWdlIGFuZCBhbnkgYXR0YWNobWVudHMgYXJl
IGZvciB0aGUgc29sZSB1c2Ugb2YgdGhlIGludGVuZGVkIHJlY2lwaWVudCBhbmQgY29udGFpbiBw
cm9wcmlldGFyeSBhbmQvb3IgY29uZmlkZW50aWFsIGluZm9ybWF0aW9uIHRoYXQgbWF5IGJlIHBy
aXZpbGVnZWQgb3Igb3RoZXJ3aXNlIHByb3RlY3RlZCBmcm9tIGRpc2Nsb3N1cmUuIEFueSB1bmF1
dGhvcml6ZWQgcmV2aWV3LCB1c2UsIGRpc2Nsb3N1cmUsIGNvcHlpbmcgb3IgZGlzdHJpYnV0aW9u
IG9mIHRoZSBpbmZvcm1hdGlvbiBpbmNsdWRlZCBpbiB0aGlzIG1lc3NhZ2UgYW5kIGFueSBhdHRh
Y2htZW50IGlzIHByb2hpYml0ZWQgYW5kIG1heSBiZSB1bmxhd2Z1bC4gSWYgeW91IGFyZSBub3Qg
YW4gaW50ZW5kZWQgcmVjaXBpZW50LCBwbGVhc2UgY29udGFjdCB0aGUgc2VuZGVyIGJ5IHJlcGx5
IGVtYWlsIGFuZCBwZXJtYW5lbnRseSBkZWxldGUgYW5kIGRlc3Ryb3kgdGhlIG9yaWdpbmFsIG1l
c3NhZ2UgYW5kIGFueSBhdHRhY2htZW50cywgYW5kIGFueSBwcmludG91dHMgb3IgY29waWVzIG9m
IHRoZSBtZXNzYWdlIGFuZCBhdHRhY2htZW50cyB0byB0aGUgb3JpZ2luYWwgbWVzc2FnZS4gVGhh
bmsgeW91Lg0K
