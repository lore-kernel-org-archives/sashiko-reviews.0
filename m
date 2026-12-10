Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898296;
	b=p0PsItJAjt8KtPb3eyyxsIrwEVHtG2j842F0dfYOSvfUPsTWaxzTFs/2X4PwB50b3N0F
	 jb+bxjW0hPu0HMUVI13rqUjJV8Jb1ZK8wIVY8PKAmmCTkGhMcGAosLVt/rLvkBpXc0ZEn
	 OJowe09M0l9oBCB4VpsVsYZ9eX6IqZ2/+XfZPiAvAOARyFX2+EhsDrODfFa3+i0mlTW9K
	 L5hXMkjb79QwZUCsVPtKwXXoASQtGJdNE95QG9sJ6h07QQ4u7lMGd8eIXsu0VC4wPW4Dm
	 +2WfSi0yxIkV3KR4Zc3EqmwIJtrDsx3g4sYZrWhf2AFC0jEIJSMj0+VT6B9LhUC3/lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898296;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jj25DxHx01TSOKK28Yu1QvY8DtcBEPEG4BixZPuctKA=;
	b=EHw8PTOOUR9zxyUOco1VCU7MhqamymgnAg8dG7WLwJpy3XIWvvUp1y4BXOMJSIWm2N+G
	 aCAoviSuUY3KoebwI2wJqi7Tj1tWrFHed1/QA818WMIngrAQbtz9S1dpivBQR198wMQsG
	 5jJdUUSA+6T7r+kHYUvcpMlLr2EKfR/FeRyQENdB/gl6/yl3u4ogL7uFPmy8HH6wgc1uJ
	 h9CIwXn4YE/0LU34M+ssz1DMnJpkO29ry6ZxYZNxEDqnB4LGnQnKuvcL7G8boeoa768KG
	 IYx3xtFtRT34Pr4/uUbu3QJQngYXzv8Jhs6XIAN3tABpdvYVBeAuRqJYQnZzK5TymbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.etsu.edu;
	spf=pass smtp.mailfrom=mail.etsu.edu;
	dkim=pass header.d=mail.etsu.edu header.i=@mail.etsu.edu header.a=rsa-sha256 header.s=selector2 header.b="ehmjA9M/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.109
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11021109.outbound.protection.outlook.com [52.101.52.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92711606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 10:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92711606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.etsu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.etsu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.etsu.edu header.i=@mail.etsu.edu header.a=rsa-sha256 header.s=selector2 header.b=ehmjA9M/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K53eL822vbYrt6pxvtbbKIDjJpLv+rCsj1vHK8FgYSU3qLIcAKuDYUKbDYLFgbRmyo3c+Qq5PnM2BXc8t0kPL8oklI/z68dx0j/76jnAr+FHB3jceLrlvWr5G4KV0E9SXWGLcL4ijZNzfSmd2fCJs4jTeF6CLRSL7aOBrRfRV+ZXwKkN/wfIutqIYuArl/jlWQWfXBZcdVN6YUUrDjn+HfFjS3RC8js+kXNe96NvGKjoNjFCDqJT1udlJPUHbFRb+WFBCKeHu8rf5Ijv4elOPrMes1pi1t7JhTrRUXi5mylQsPPHOzOzPJN/BlvbaA0zx1CgiIyOo6Ctv3K6TvLREw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jj25DxHx01TSOKK28Yu1QvY8DtcBEPEG4BixZPuctKA=;
 b=WSoMUVfVG3Rl0r/uFX87cMjQFNNymlRFztoWbZN+MdJ6vHBassL62V13Q5PRXcPOv7kA0DfTjxUDjeyspDVkB2ZTXboumwSmKrT/f9+zsFvWjEum+HDGfh/v/6uo+hPmKlCrIIA93jSFRZJYVupZBHCWbC8LDLryVfhbMUoYPQTvMM0t6iQSqhJX2T+QCI+qbeoGNh+ReJnPlzeiWYjysLe5XH0RqefdOzsjmXbGiLwoR7YI3bAijR+DDOu5ukreKHDp+EL3kb+INcgTBVpoP1+LOj64R4K1nn3DAEG3s4O6jKu2F9lpQTIAPkxI0TX8gJiE0HrE49YzeL6QItGdfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.etsu.edu; dmarc=pass action=none
 header.from=mail.etsu.edu; dkim=pass header.d=mail.etsu.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.etsu.edu;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jj25DxHx01TSOKK28Yu1QvY8DtcBEPEG4BixZPuctKA=;
 b=ehmjA9M/PXMDthnFlxbF9wmKsZAZIFwitl7iGlzm7ay1Tv67BvY5SjToiNeK6EDZc4jso4KXULrkQQGE1RBiG0VxoYXI0dvTAjvQHAwP9ZDXcyGqJer93i6zrquNyIOSGnK0TWryR7e2s1OrUvf0K6WTKO46y7ow1uMrFiWaAg5ZfVD11bL1iFZoKsrztpGVATLhndiZY+nBP0gvRAsm5AN+7BlsaiSRALUW+ptoVaidBj/g943SGhC2PblefCyOzDbN2wV87EAPeYPiq6WqinW4N69/XSmknTbimHgbz+lUjj61pyzEZQlTgCIv+ptuO0GugVB7iWwMvfPfOjyfzg==
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:24f::13)
 by PH0P222MB0578.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:4b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 10:24:51 +0000
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab]) by EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:24:51 +0000
From: "Horne, Joshua David" <HORNEJD@mail.etsu.edu>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v3 2/4] drm/amd/pm: show the smu8 overdrive sclk table
Thread-Topic: [PATCH v3 2/4] drm/amd/pm: show the smu8 overdrive sclk table
Thread-Index: AQHdiJCwBWo9WQSu/keFjBYbTxps7Q==
Date: Thu, 10 Dec 2026 10:24:51 +0000
Message-ID:
 <EA2P222MB0664830C5573B887AF3B370BE0542@EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
 <20261205-smu8-overdrive-v3-2-46890aa116e7@etsu.edu>
 <sashiko-outbox-252161@kernel.org>
In-Reply-To: <sashiko-outbox-252161@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.etsu.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EA2P222MB0664:EE_|PH0P222MB0578:EE_
x-ms-office365-filtering-correlation-id: 48f063a0-80aa-44f1-e4cc-08df56a7d33e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|786006|23010399003|1800799024|366016|376014|11063799006|4143699003|56012099006|22082099003|18002099003|10067099003|261102123227099003|261021121427099003|38070700021|261026121527099003;
x-microsoft-antispam-message-info:
 8e33cwWHcL9TGWQHSoDBtfSLGuLIHoHW9FZYV2MmPmHmyVxy8JOwH9jn5AtNtF2mkXFGDH7V9aeWwwHVhXhSWMRYk9HseQuTlgta7IdTuZS9Xv80LOHdOIEivmIk7sjUHyaLDn81qhO3uCp2GA/wnPv7l8SjvnH84vi6JsIjwMsJ/L9J7bYKoj4LE9EM+bsI2UeJBgql9Po3DR8B8s8HInAGObsR4TOcbX0iFd3FJO4QxxZZ6SjH6gF9LxubqdXnd4epH7o6hasppAq11eg/gO/NJUqkepZNWkAe4ay/BvA69Bn4tcToahdrjbeL3fYnmAgXd72mYbhavGsgglayVch/X+eUTJvYQ/IEStQUyDh2ApXA/5PwinxgMMNjXqC7JWpK9xmMZmCzq5pd/KVSMFCkgF3g00uXnmVdMyKwPjXgy6holI92B1lIbjLb0dDLTGhvDAMQeOApqPIQ5Fel/b+/tAtbfhR7gG+E3inldMIznenogp0lPosr3f4iXrz81vJQb9pawghJo8S+qF3pIDTDCWvygMRspClsbRftVhHWB+J59KUYoayDQVd77gEvrku6Cxmq+sYK9dj6YmgyfsLuxU9aMBUbJ4blhI8zzk2ZSXyuRnGDRZvRMLjD2y7M9TFSKgaa4GHV+025zh8/s53kPAvE9cRrs1tpenGgC1Djimoj41D4R8AvropBzlFtkSBLGeiIWT4ruMia25SVFg81a7WK9mAGazNaJkJtu/8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(786006)(23010399003)(1800799024)(366016)(376014)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021121427099003)(38070700021)(261026121527099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?0tQoulPkWs1idQv6ZLbkUu7F1e2OckC3/Fe3OhaDIs8MbChen1Lrcuuawl?=
 =?iso-8859-1?Q?VudREfu+KvX5+xLqOmzFzWflDXF82ZSyxY0UxfJA5q25OFCrsPrRTRV9A6?=
 =?iso-8859-1?Q?WOt8N1CnjsO8+ntNF9G5dlPuZ543nPw/lmb6X//ErOK4ddKbyah2GyA7Za?=
 =?iso-8859-1?Q?PNrWn0r4gfQQl+KxuVIJL6sRI3FQCBjTdzV39fwJiNGksBzhFRBsVZiKSK?=
 =?iso-8859-1?Q?oGv2EN4tnEf2ieP+2kSIC4WzHwl2fPwnKcI2fFXAf3aSeAJobsF754nZe0?=
 =?iso-8859-1?Q?jjN/MlpAOhdca/UkRaYDvsLwToyUwy5NJl2WuW9bsJFykudQpgONOjzo8c?=
 =?iso-8859-1?Q?g1XIGMMTQb+EtiEehs9ePsulESMeEJ8XW2Qd2si3FOKkbiUbAcmUGENO6R?=
 =?iso-8859-1?Q?LO1LED1N9oy/DitoaPyOYPgecJZMIcQQfnyM+1FheWYodfJbOh7iOcKwNI?=
 =?iso-8859-1?Q?HswpdM+uFGPuKtYiTi4woqBkCMwtfDOePacr17p1QhK9hd6WRCQvIk3O5b?=
 =?iso-8859-1?Q?vQce95DjyzpSNrEsGkau9hLCcYtJyzXxpr3iBKLpjdOzT3fDHsW5NyrhRJ?=
 =?iso-8859-1?Q?ahpVJ9j8aoYAKyIE+3+6RegWPuJq7X3ZiTRJ1SckLiLa6UeY2KYz8jCzV0?=
 =?iso-8859-1?Q?oUlBjnQtu9uQcGkS54zm2gFu77EUJiyr1rp6u+ZOKvfAxB4TGifd5mVuUj?=
 =?iso-8859-1?Q?YTBlt0Wb2XWFrkNaRrncw1mfNyWfcGqRJiTvGsX3d7OeRWWyh9icztkbvT?=
 =?iso-8859-1?Q?R5EMn9Ld88pvwnrON8VooVYlOiKfsxXzMlY4gJWneaKqaZEtqqJ8dxRQdu?=
 =?iso-8859-1?Q?erGzussJcghLIG5zyDY669QdCxfn3VDFVaAgyQwahDfWiUstCIMAPJl0HC?=
 =?iso-8859-1?Q?o04QEdvmNsEyjBiI3kZ9ESN7xUAEIhM3Mk2DHI1DKr13Mss/mybNw6HEfz?=
 =?iso-8859-1?Q?rL7SKG8O+bCRtUggK1UByucIbL4dsJ9lErQH1JOQ8gex6sDIjZbimkawuL?=
 =?iso-8859-1?Q?pqXUmKu2BepaHFZ/X7nIVOVm6YnqFhzVvSJivVh7y0AR19J/zEhPUBiaPr?=
 =?iso-8859-1?Q?fMxQCchvrKQH3OFdczbEpYkGC//4/raJqlH2LQ4F/E5VyuSPyxdJYjCIl9?=
 =?iso-8859-1?Q?uBJxzAmwfZYTUTLdzRlypI+j6AAMzuDfaGCP5cixhwVR4J5QLu8nczWO/p?=
 =?iso-8859-1?Q?eekwQBt8j4ZXb4pwLumJlTmjdaSfc/mUWnk3FvBWMX75JaqIPFc5xKKtIB?=
 =?iso-8859-1?Q?cCFyZSi3jfLRBufX4fF7rii3YmMfK7qf2gGXlFxZUin/7MYP0AqkkTz5gp?=
 =?iso-8859-1?Q?kK2dC3ihM5FwHdgpsK8/NDAXA7ptY9k1ThR8somNuCgKTRIr5zDYRKgO6l?=
 =?iso-8859-1?Q?ePHeuhsVpa7+kvRE53V+4GIncza+NvUJOZw07O8jiUxJ0BEc3NkJEFt3PW?=
 =?iso-8859-1?Q?qNqwn0CGoXRWsEaDzG5gN4bI7drilghEVf0X3rx2HxvPlA4cpyXYyThUlt?=
 =?iso-8859-1?Q?7fvYgS8hW9YlGadzAvUGbdLh7w3Sbz+8g2BOmt1cIObDI+0kUJYfw9Yhpz?=
 =?iso-8859-1?Q?H00y7bt4PVyAD90XNyLNEt089laXSX4ZFjTUDrJ1PYtkujKv43MpeoVE/4?=
 =?iso-8859-1?Q?7wGG9VIuCDXL2o8Dn//Fc8RG0CBho4mH5spsGqform5xfnXc75R0MGh0iI?=
 =?iso-8859-1?Q?rms/d10qfc8X0FZG8AFyBkFcsQcQClXg+nzDea+s0svQRwpzxJ4IhBykfF?=
 =?iso-8859-1?Q?Xdup+bPvELknGmQk8jT1H7k/UoXVY3ps7yrq7onh7oOl6j?=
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
X-OriginatorOrg: mail.etsu.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 48f063a0-80aa-44f1-e4cc-08df56a7d33e
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:24:51.3041
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 962441d5-5055-4349-bad3-baec43c3d741
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hF7duFUG305vcZU0JBmzOZrTe0d7PXyx531MpVky6lrlABh8nDTncd+iRhZbXxPyc2uWFad+Xq3NWbbc6VCx3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0P222MB0578

> - [Medium] drm/amd/pm: OOB read in smu8_init_od_settings() when=0A=
>   od->num_of_pl is 0=0A=
> - [Medium] drm/amd/pm: unchecked zero num_of_pl in=0A=
>   smu8_init_od_settings()=0A=
=0A=
Both need GetMaxSclkLevel to answer 0xFFFFFFFF, so that=0A=
smu8_get_max_sclk_level() wraps to 0. smu8_init_sclk_limit() already=0A=
trusts the same reply, and the backends I compared (vega20, smu_v11_0,=0A=
smu_v13_0) do not check the level count from the SMU either, so v4=0A=
leaves this as is.=
