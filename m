Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029322;
	b=UxC9TnrwovrMKBIBvU1Wy4DJOiR2IvjRhMPf+025kywUa5VTmPljFTcsKNT5qy5jvBrR
	 1CTWOJ8DVHQasCrEKF95hHc8aVo0Ds02GicpvmwKfM3FbeIkwhJ9LeSfl251NKRhewfi0
	 2pBSmorn0WzdzPUHroSfT4m9njWwduTU+qpyJCvq5nQ4VKPw/xdHhgqR1RCynEWI/zCfJ
	 WSGdDGsWQJu1Gj7cfvZQ/KDh6qPH55lBTu8f5v7EASH6aRHDcyAPFTpoyK1VTworT8ys3
	 1+w7U7PvIr9y7U2/YzEg/ZDFC4byxfofyt5Fl/Bw4i5u4bNSRqKoO6oqPxPA/ADubCA==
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
	bh=JOw+Nd0WPV88VBKJ7jsoWi3Sgesc0UMaQO8m2CJIxo0=;
	b=S0B528j/I9oemM8BvxtprJqAIxC1R76p4/mQLCCoXNL03jEqWHp/PIvovEvHKBH6LlEc
	 /QNEqbihuKJwaxGSpqVOshQuLC6MbD7+/eu50OxuRT41J2kQNdRF/ON0RgTa3N8V4g/C8
	 z9wPnJc9sSrK2aushZJl1xyHktfr8SyI03ab9++zTNF/F6tEeeeKqZVkrhGp2qiM/b5G+
	 dDEr94veAppnYkvEfEVZpSpetQlILxfUVXqGR/LTVxk4TvgEK9kMbrzL7hmLS6RKJyico
	 IsVzx63npITbbyOhZJVguzPvFcee/bKm/dMCIgQO+Qvr12FSQnluP69HoclE7Baw+SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=OK7oUanc;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=wS5CgLFt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AAB60A6F60
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34AAB60A6F60
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=OK7oUanc;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=wS5CgLFt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=JOw+Nd0WPV88VBKJ7jsoWi3Sgesc0UMaQO8m2CJIxo0=;
 b=OK7oUanc7v+jemlEdVjzDvDngzJYF92DjEcP32ml7ZfdiTi8V7AY3xXWpk9zZdpn5I4RHluicdXjR0JcbTGYxi1WUl6OuYZL5p+mNbAZYnfssVPWG/hF/Xn/KcoGHk86ekZreFkzBbFrgXdIlaMcHieKJqULSmQhJIRqfYcvYYSAaXf8jlu/gPbYCbMXERPJCkNbCLemKecH0W1mLawNsjLeCr8NvJuxcWIr95TXEHxFp0DQnBeBsLMwwvs/bx2LtPMr6PAF9i0sMgJ7xr5bs3D+16OYE7vOvXPIfSVghhwEWtd95pxxldQQhTSteNefFWysMpyYrIrMlTwE6jmtsw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022074.outbound.protection.outlook.com [40.93.195.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 313136C0067
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:48:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Whm+xKJlIblujDn3NIaKPIPnxjn0PivEIu0/yMNNpFek8Sq4N4Wsf9aCMJfmCnDINqp+5oHt3myKlfVQwMsjIXjBdq1ndfpsAoJd1C1Q2X70I78PwkDrGcSaqVjr20gJNheUz0bVIGsVAEBqMpp2uyJf7lXZF69qexwzulua+93rlpaau0uZyKu/1gbsxiVR1jkFmLEZgm+XhpxjwOUyumKpjFNidpPioLJaVcbzx8rzK0MGJngLc1iWTaZu0rDRRkJa3X7gEd5C1tn9HYTsd0MaABSXYp0oC6DfaKoyl4cIgl2Frbg+g20bVVBDCDvR8M3AtQViGp7fiu/mCW9LPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JOw+Nd0WPV88VBKJ7jsoWi3Sgesc0UMaQO8m2CJIxo0=;
 b=N5X71FIvsc7tlZtFZw4jqrYDJTxaSEvmxLLTDMITfhIhYITMXpzKG0olYkFG7FBQmY7vqRSeKMOP/tueNd2Z5hXeJQQgUe2M0VBYM0Gx4cNy4KOKQmYwZ42BfVcAeoZU1Rsr769utoRZ48BsvarX/jFIFjNi9BxmyW/iO3qnYPc/8jkBes5NhgdmUNuyU0I+H08DjoEpz3D3GQLXNqyrIfCIaPVrYVRJ7ldw45pqtyeXd+QGxGBQqGclDc4XIesQU2AF1QUEQEu8IPSMo8eXvNGCAO21DGKnUThd2pqY3LXX9zAIaEbsF+y+ub+d2KuxWFoRetmW+hV1jHzD1U8Yqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JOw+Nd0WPV88VBKJ7jsoWi3Sgesc0UMaQO8m2CJIxo0=;
 b=wS5CgLFtBcW8theQoWZ/sFJ8fMRfux/ZZ9+nEvhdodo2Xqjmv9PsJANUIiymliyH8Z1csZMUZsYoP0nkMP/EdJp5LwNXkxdCY9RI3+lh6MrjR8ZN4ANjcewi96BPhiyflKso/e9oUOZ1UxQETFuo67WKpmIvCswM02poLo6YKdI40mPrfKdSeVLilGNs30ZqKKTzRXf9dLvvok3lNj7PcUA/exNR1RMl3OtNh2QpJ7b7VA6rXEqGCrf36aE8hMSM84pAOR3h4vY56QdGtsT1owpnhSV5lOzBR74a7X9cEFGKw0i0KmpDcpbbkIfi7etjuWZhhFEeRE3+owyc/3BMfQ==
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
Subject: Re: [PATCH net-next v17 11/13] dpll: sit9531x: add support to adjust
 output phase
Thread-Topic: [PATCH net-next v17 11/13] dpll: sit9531x: add support to adjust
 output phase
Thread-Index: AQHdge75HQW/AVadLEGzJ18q86f4Fg==
Date: Fri, 11 Dec 2026 22:48:33 +0000
Message-ID: <20261211224832.7862-3-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-12-arouhi@sitime.com>
 <sashiko-outbox-246777@kernel.org>
In-Reply-To: <sashiko-outbox-246777@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: bae80d5e-4e5d-416b-960a-08df57d8e2bb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|4143699003|5023799004|10067099003|6133799003|261009223027099003|3023799007;
x-microsoft-antispam-message-info:
 pW5EDKUXmxshxgPjkHu8Y8FUpPYvTylJL3YokdEUX3ncMnGmsueDbQ6ROwm1QU2nfjlQOST/R1DQgC9dwY1gWEFIvJ7bBy+koKXa+lFJo1XQcdXMPeUmjdfyVmAXKBhTr6n4c3/7PEw6ESKE2GcWiBVcir83rb/bzClJYtVwCzBMJ7wt+udYZbidErOP3RzziAeg9cjoqzPMeJs+RX63MjnIP6E3Baqli6Y4kXMc2pqZD39nH8+fUtSlgM6SG6NPIfHjAMBjUgjI1+PA6g3VDl+tPBVtUhUgd8kqRglZkkXEvgsQ+5z7aeMRT2UVRNY+TiIbzO5Jzpr4gKDnh8dKuXlR9Ene22Alz+55mDXLl+hf/RK27zEDYo0wbXIIOj5jd3VeBhkzgbJTR5qgP8cZnECtx7hnyhs46JjjzR1LwFS9g8sazZ3t0IK0fiNB6NpRblPdegpwx7UR0esfe468SOe+M/O2oREQsOFrZI9jJ1t2q+RgqzknvFguYxg0QFn6VOca7x/9PHwyr0909+3o/zRIT+Rb/9ucBJ85Ph2GM+HXNaWOS6iWbpzx9VYDtGIBsCkKypRQVdQP2W6+wrBs/RJTq/oSmLZc9z/3DYgPEK/mKMGqPhJzAQIe3xcRwhbRvUDQbNrYthVCP0dC9lN0QCsnIaB26cR9YnT+cXo9D1wZ9Bb6dN/bDze+GGopPdYgsP1OO/+cX0B7lDyKeAdni6ZoONye+/z7o9u7QEoD1ZE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(4143699003)(5023799004)(10067099003)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RGFxVytoNGZzd1o2UmFIRTFuRTFqbTF3cEdZV3gyMzYxVmpSS3BwTG9KSnZS?=
 =?utf-8?B?dVorUXZvWVB3bERScHlTTVlPcWF5Mm9GMTMzRTRDSm5rVG8zNERaMThGcnRQ?=
 =?utf-8?B?S2FDcDlXT1FXc3pYWWhLd1dub1VNbHltSDVFamJMRCtrckRsTGFZZXM5aE4y?=
 =?utf-8?B?bnZzdWtXNm9XcXc4b3VLYXA5OXUvY1hBVGtRMU5pR01pVHdMdHZBeDA4cFJL?=
 =?utf-8?B?dlVJenllNnZHQld3UGpaN2FGV0JqM2dKK1pXYUk3Y08xbHh4Y0pWYS9NMGMz?=
 =?utf-8?B?dGJFTThHdTBQNEtVbFljU0o0d1kwVGx0MTVYeFFydERQeDZTamowQ0U3NU5I?=
 =?utf-8?B?NW9uYW0xdHF0TG5HbEN6OGFWOTlST1VYZDZUcC90S2RkN3E3ZlFKc3hsU04z?=
 =?utf-8?B?Q1A5OVZJWUJOeStXMFdma0hMSUl2VE9ZWU5kNkhQNGJWaFdncUtBYmhuaXR0?=
 =?utf-8?B?eEdVVGNvS1d1UmJlakZRdTcvOHd4cFNQdTNEY1FKTkpmUTdEZlB1ZjJxbG1P?=
 =?utf-8?B?SURqSytJQnY1TUVjUWxKOXpWZVA2R21VNTVOV3NYREpab0NyVzdwZmxicXds?=
 =?utf-8?B?SHdXVjYzbkNXcFNCcW5mNkdaMStLVlNyVGp5ZmxhRVdJVGVUamd4OG54eXg0?=
 =?utf-8?B?d2wyNGpRNWNFL1l2Q0J2bmlGbDN4Z1pxdUtSS3FsaExUM3pLYzZZTEtIT2I1?=
 =?utf-8?B?eHgvWEhjbnFKOExoaXdhVmgzMDQzZTZiTlpWNzd5SEdPOXpPZEI2a0ZDTTRk?=
 =?utf-8?B?WmUvR09QTG85eEdXYWRoUkhFUUtLZkE2ZXNubVZVa243eUFQSHZxRlN2ek9R?=
 =?utf-8?B?blorMmp5cTEvNEs5Yi9BZzFHOFZmSWZJdDkrVWJzWmdaclR0czR2RlV5aEZs?=
 =?utf-8?B?aWgrSW1kWVZWeWV4N3dyTHFRcnBBeEt4UHBsNHlNMVFnaFBBYzlmeC9kenNW?=
 =?utf-8?B?VS9COExqbU1DUUpKc2FTaDdaUGRaUDhlWTh6aVRlVkVWakNaVFp1OFVLdll6?=
 =?utf-8?B?T2I2b1ZMZ1didU55dnZSYTBEbmw3QVNiUFg2anI4RXFaZ2F2L2QvVjN2a1B1?=
 =?utf-8?B?K2xCRW8yUU9jdmVISU1tazRaRUpmMXA4R2xHVllUZzY0QTV6NExsOGI5bWNV?=
 =?utf-8?B?bTZ1THU0MWNkNEd4d0lueUNiUVNuckRvRit5NW44M1YxQVhoSmJyc2p0bjZv?=
 =?utf-8?B?YTNHbjk3M3FacFZIL1VOR3lvNTBES1dBTW1JRjRCYStBWC92ODBzSW5ia0Fs?=
 =?utf-8?B?eXJlMGhSVmdqVE5HTWJtZzRWc1h4Y3U4ZTNPRTNCcnh4bDFmS0tlU2Q1cXhH?=
 =?utf-8?B?Y2pNbm11N3pZY052ZzJ0dFhBcDFQbVVGZytFNE5xK3hMWGYxQlN1Rjdsc2Jh?=
 =?utf-8?B?YWJXKzRIbXg2YmZwdkIwM2g3SXIyTzdlTWpWcXlPUkF3ZlRqV0IvYVZ5MDZv?=
 =?utf-8?B?L3ZveE5VWWZjS282a3ZmeFJRcEZGVzgxWUpnUFRSNThSbFpNSm5wQzdBbkRz?=
 =?utf-8?B?a3k3L3NET2xBd242QllNNXhDT0JNWHJvNlltYWY3NXl1WnNaTmVFNzVtZ2Vx?=
 =?utf-8?B?ZGlBQjRqYnFjL1RqMGw1aitiR2pqYXpFQ3JtZnZRK0xXVmFjRHJPanBWOGtC?=
 =?utf-8?B?UHNBdFQ0STA3YW10VWFuYm5VaU9Tb0FlR1VHdlFhOTFuWTZhcStMamdwYzlF?=
 =?utf-8?B?cjhKTnpYb3ZNOFRSaEZPeERvOGI4QnpVM2RhNGlSaXpPNmdVOEdGYjViTlcy?=
 =?utf-8?B?MDBoZXJncFJxMHB6L21mNkxrdWI0RWFEME9mWC8rUFdUODNyUFpiS2o3NFg3?=
 =?utf-8?B?VmpJVDJQN2lDTmh5dzhmY05aLzNtbGZMSDNUV3JzRERjenVmbW5uRERKOEhO?=
 =?utf-8?B?MnBjQmVJTGhkdzdrbDlhY3BVdVIxbWgyS0ZXK3lvSjc2azQ0ZXBjT2JMV3hs?=
 =?utf-8?B?Sm5UU1pqMlBqMEpZa2RWbWJ5aWFlbVJSaTF1NVFQdmM5UVphRjZDbFVGOVN6?=
 =?utf-8?B?UlhWRktNWHM4RHVLOU9rVzdFRVpadXhWZTNXZmpEeHdoQzF2R21rRGlGQnlY?=
 =?utf-8?B?UVBSLzRqU1EveG8yZE04WXlSbEhZNEd5cys3QzJIV3BnYm5jUFBqb0tJZjlk?=
 =?utf-8?B?RU1yTGRLTkV1VzNad2F2LzhUZWE3K2FPV3NwQndrOUFWdVh1UTVCUEJCcUpD?=
 =?utf-8?B?cWNsd0tKNXJiOXpBTEVnYkdsR1N4eGhuZGlDUVI0VDdIbXg4RWVES1IyVlF5?=
 =?utf-8?B?YnU5U1lTd0JZcUVYN1ZKaitiUGErVlF0Y0dCUUNaWWV0bVJ2MnhYcXB3WFF0?=
 =?utf-8?Q?DiIjrpJHC7FsOnNmoF?=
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
	S8GK3nSQHsnCTyLdllGBkg5GY8viCiBVvMCNW6OkYtw5JtMztYnZMgccKo7b7SqWRnx1KNjNDp5rMSodzAmrzvIAy9Qu2u2dJ58ikDFe6SZqRYdEYt45qvSXp2MKRAItXaRy0T8mAh43UhYWd0w5CcQlDDCmhflaZguAJhci92kixVogEmUMRYeE519d8lRrOMV/rlizpMViXo33DbPLYManFRPj2fQh9+hKuLpfgIZYm3D62aRPuTqtp2dkWqU1FB5aDA2nDY9mHlqEB4PcaJN5Z0T3sLXa3OKAJb30iuOANK/EqtCOE7PD2Z/XP07WNsMZ6aPTctkAbYiOyuYRJw==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bae80d5e-4e5d-416b-960a-08df57d8e2bb
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:33.7899
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 48Bbz+Mjv6vKFTPeFwoH42VmljH+Z97EN3ZVUIL7Kj+IjK61Vovi/A8NyCTRp+GMGB4fdK7/IhI1oE1iL+Efrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029320-WQSqhGgHWdFq
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029320;WQSqhGgHWdFq;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gV2VkLCAwMiBEZWMgMjAyNiAyMzo1Mjo1OSArMDAwMCwgc2FzaGlrby1ib3RAa2VybmVsLm9y
ZyB3cm90ZToNCg0KPiA+ICsgICAgICAgICAgICAgICAgICAgbXV0ZXhfdW5sb2NrKCZzaXRkZXYt
Pm11bHRpb3BfbG9jayk7DQo+ID4gKyAgICAgICAgICAgfQ0KPiA+ICsgICB9DQo+ID4gKw0KPiA+
ICsgICByZXR1cm4gcmM7DQo+ID4gK30NCj4NCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IENhbiB0
aGUgZXJyb3ItcGF0aCBub3RpZmljYXRpb24gaW4gc2l0OTUzMXhfZHBsbF9vdXRwdXRfcGluX3Bo
YXNlX2FkanVzdF9zZXQoKQ0KPiAoYW5kIHNpdDk1MzF4X2RwbGxfb3V0cHV0X3Bpbl9mcmVxdWVu
Y3lfc2V0KCkpIGxlYXZlIG91dC0+cGhhc2Vfc3RhbGUgc2V0DQo+IHdpdGhvdXQgYXJtaW5nIG91
dC0+bnRmX3BlbmRpbmc/DQo+DQo+IFdoZW4gYSBzZXR0ZXIgZmFpbHMgYWZ0ZXIgdG91Y2hpbmcg
dGhlIGhhcmR3YXJlIHJlZ2lzdGVycywgb3V0LT5waGFzZV9zdGFsZSBpcw0KPiBzZXQgYW5kIHRo
ZSBlcnJvciBwYXRoIGNhbGxzIF9fZHBsbF9waW5fY2hhbmdlX250ZigpLiBUaGF0IGludm9rZXMN
Cj4gc2l0OTUzMXhfZHBsbF9vdXRwdXRfcGluX3BoYXNlX2FkanVzdF9nZXQoKSwgd2hpY2ggdHJp
ZXMgdG8gcmVmcmVzaA0KPiBvdXQtPnBoYXNlX3N0YWxlIHZpYSBzaXQ5NTMxeF9vdXRwdXRfcGhh
c2VfcmVhZCgpLiBJZiB0aGF0IEkyQyByZWFkIGFsc28gZmFpbHMsDQo+IHNpdDk1MzF4X2RwbGxf
b3V0cHV0X3Bpbl9waGFzZV9hZGp1c3RfZ2V0KCkgbGVhdmVzIG91dC0+cGhhc2Vfc3RhbGUgc2V0
IGFuZA0KPiByZXR1cm5zIC1FTk9EQVRBLiBCZWNhdXNlIGRwbGxfbXNnX2FkZF9waW5fcGhhc2Vf
YWRqdXN0KCkgdHJlYXRzIC1FTk9EQVRBIGFzIDANCj4gYW5kIG9taXRzIHRoZSBhdHRyaWJ1dGUs
IF9fZHBsbF9waW5fY2hhbmdlX250ZigpIHJldHVybnMgMCwgc28gb3V0LT5udGZfcGVuZGluZw0K
PiBpcyBuZXZlciBhcm1lZCBhbmQgc2l0OTUzMXhfZHBsbF9vdXRwdXRfbnRmX3BlbmRpbmcoKSB3
aWxsIG5vdCByZXRyeSB0aGUNCj4gbm90aWZpY2F0aW9uIG9uY2UgdGhlIGJ1cyByZWNvdmVycy4N
Cj4NCj4gQWxzbywgbW92ZWQgb25seSBjb21wYXJlcyBvdXQtPnBoYXNlX2FkaiAhPSB3YXMgfHwg
b3V0LT5waGFzZV9zdGFsZSwgd2l0aG91dA0KPiBjaGVja2luZyB3aGV0aGVyIG91dC0+cGhhc2Vf
bm9uZSBvciBvdXQtPnJldGltZV9wZW5kaW5nIGNoYW5nZWQuIElmIG9uZSBvZg0KPiB0aG9zZSBm
bGFncyB3YXMgc2V0IHdoaWxlIG91dC0+cGhhc2VfYWRqIHN0aWxsIGhlbGQgaXRzIHByZXZpb3Vz
IHZhbHVlLCBhbmQgYQ0KPiBuZXcgcmVxdWVzdCBsYXRjaGVzIGEgZGVsYXkgZXF1YWwgdG8gd2Fz
IChjbGVhcmluZyBwaGFzZV9ub25lIGFuZA0KPiByZXRpbWVfcGVuZGluZykgYmVmb3JlIGZhaWxp
bmcgYXQgdGhlIHBoYXNlIGZsdXNoLCBtb3ZlZCBpcyBmYWxzZSBhbmQgbm8NCj4gbm90aWZpY2F0
aW9uIGlzIHNlbnQgZXZlbiB0aG91Z2ggdGhlIHBoYXNlLWFkanVzdCBhdHRyaWJ1dGUgdHJhbnNp
dGlvbmVkIGZyb20NCj4gYWJzZW50IHRvIHByZXNlbnQuDQoNClllcywgdGhlIHNhbWUgaXNzdWUg
YXMgdGhlIG5ldGRldiBib3QncyBmaW5kaW5nIG9uIHRoaXMgcGF0Y2guIEluIHYxOCBhDQpyZWFk
IGVycm9yIGluIHRoZSBnZXR0ZXIgKG90aGVyIHRoYW4gLUVOT0RBVEEpIG1hcmtzIHRoZSBvdXRw
dXQgZm9yIGENCm5vdGlmaWNhdGlvbiwgYW5kIHRoZSBjaGFuZ2UgdGVzdCBhbHNvIGNvbXBhcmVz
IHRoZSBwZW5kaW5nIHJlLXRpbWUgYW5kDQp0aGUgbm8tZGVsYXkgc3RhdGUgYmVmb3JlIGFuZCBh
ZnRlciB0aGUgcmVxdWVzdC4NClRoaXMgZW1haWwgbWVzc2FnZSBhbmQgYW55IGF0dGFjaG1lbnRz
IGFyZSBmb3IgdGhlIHNvbGUgdXNlIG9mIHRoZSBpbnRlbmRlZCByZWNpcGllbnQgYW5kIGNvbnRh
aW4gcHJvcHJpZXRhcnkgYW5kL29yIGNvbmZpZGVudGlhbCBpbmZvcm1hdGlvbiB0aGF0IG1heSBi
ZSBwcml2aWxlZ2VkIG9yIG90aGVyd2lzZSBwcm90ZWN0ZWQgZnJvbSBkaXNjbG9zdXJlLiBBbnkg
dW5hdXRob3JpemVkIHJldmlldywgdXNlLCBkaXNjbG9zdXJlLCBjb3B5aW5nIG9yIGRpc3RyaWJ1
dGlvbiBvZiB0aGUgaW5mb3JtYXRpb24gaW5jbHVkZWQgaW4gdGhpcyBtZXNzYWdlIGFuZCBhbnkg
YXR0YWNobWVudCBpcyBwcm9oaWJpdGVkIGFuZCBtYXkgYmUgdW5sYXdmdWwuIElmIHlvdSBhcmUg
bm90IGFuIGludGVuZGVkIHJlY2lwaWVudCwgcGxlYXNlIGNvbnRhY3QgdGhlIHNlbmRlciBieSBy
ZXBseSBlbWFpbCBhbmQgcGVybWFuZW50bHkgZGVsZXRlIGFuZCBkZXN0cm95IHRoZSBvcmlnaW5h
bCBtZXNzYWdlIGFuZCBhbnkgYXR0YWNobWVudHMsIGFuZCBhbnkgcHJpbnRvdXRzIG9yIGNvcGll
cyBvZiB0aGUgbWVzc2FnZSBhbmQgYXR0YWNobWVudHMgdG8gdGhlIG9yaWdpbmFsIG1lc3NhZ2Uu
IFRoYW5rIHlvdS4NCg==
