Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169121;
	b=QVRKT5JKDUBAK+rcwWOo95nPFHW3/u+19W2ikgbZOCa9PzdJTU1wSPxv0wVCDVIHfHn1
	 1QLichaqeEq9kDUfmbCtnIdLX6xPVCU+jIsGpsmhknnBlikNW4DIhLqxCeM89T9uwc1al
	 8l2khhyNYzaXvRjyCCPjn4HtQmlq9hXQY9dolemblXc2bZxyl49OoexAxJhaM2x61BUm3
	 3RpsuKQ+6wqYE07MTF3PVOrTgMIwTlR5kQfSfGhN32suaMmAkYKHGUrvfyNE3onX4ZVuh
	 vxIMw+7lqPnMTUhxYdeyWj0TkfCOn/rZsifTK/11nr+WrakoyMx9m7GuFtt+e8kR30g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169121;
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
	bh=n4TK041yqbd+yi5ZZ9SgvrhTVC7a3XGpCrmb3lPlJBc=;
	b=Kv/CnZAyBEAoSd5WI3cIdj1uK6OaF9A1hLCWIyo6H5r/sVmWRun7YkhWiGQezbh9lN4I
	 uCpDCUmj0ypgIVNSbOYunOXy1O3tMIiyZpqccam/qdmzpORga8xTLk+nUxW9OTuuZ4V/4
	 nee3Qxmpcj4NuwIyRTgIUssSE3b2no2mHwH5Xv4DLcJCKFPTXD7Cm3xSWAUX4HsaEO25r
	 w+80d+FAXCo4Zj+FsYJUXlqdQuEF3M4FXwGoQiLB1jg3sL6nngqDjh2uoHUQXeHLDiHna
	 2qj4vZAkSfa559WB0cWOABwwLDt//SH/UP4h4y+EBZ9eUWjaQSpMWyUAnR/4K3WMWww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=PhSiEtO2;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=lzFM7lVr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A175606A32E
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A175606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=PhSiEtO2;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=lzFM7lVr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=n4TK041yqbd+yi5ZZ9SgvrhTVC7a3XGpCrmb3lPlJBc=;
 b=PhSiEtO2FhuPYMIuv7SdkjrjI2ZcTyzfZVJ0PXJbJuLb0cTm1Ci+W50cODbRzjAfnfJISLQpHbHHtvpksFlF5Kv0R9pXsrOgBkgvaycwQ01ah63rurA00ujXblUw/RO3AfZB3IHPNCYvVjBNAwGxxf0EhRgHNpby9LsNDt+6IMu8V/HBU0YzlpOq530PR5OavGWtPcBu6IfZ+1/A8Ci3wVxw/OJrVnw2Ut3aqvo3Tz/Tx23/DNahl0NIJAk3b1DIB9WzF4Q3b2DGNwof72PRnzDpcVw37d2YEmWbId8bJCNMuaqB4hZcb1Z4c4eMM2QbEKu2IufvN+wr0t5wXM38eg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020128.outbound.protection.outlook.com [52.101.201.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 373E61C006E
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:51:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=djPcjESZzWDg6vxQeKfK7jgzAN8LKJPFFSB/CZMVPFimd1l79TrFf2TykpBodBigI1HZ6Ch8Sijm+gaUecbQpasdAa251aFkFrPAyAkk/5U9ngl8rVZN6snytHrwVD4lhsVsGEt7AFInhX0m5eVQssku61aNGBymueDSumb10Fm1PbkvZFJGD2K9miFP2oNfLkWOIUFoDHtMJqew1nRvS9Zxs0PQifyCpCX7e0diAXHKO/NIksuy+EoK/ojrZpm4aO7xWaCNPUCFHlxKxxDvqBOitVHUVAxTJj9/pFL1B7XzUf18BC0zZTEHgQmYjQo5oPKyLj1l8biWWpNMWPCR6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n4TK041yqbd+yi5ZZ9SgvrhTVC7a3XGpCrmb3lPlJBc=;
 b=tCRWedptDZl7/qboJ7AhxCV/MBVBR3m5l3vAFGhvSAvVMOcNyTWHXwqtbjeCBuRiEGXPmqzjVVUV8XMB+XwnnvIZrZBzriXEZUt4/q6acikVLlFS8T9cJpzvXrXL/mdA9MOTEkUPoahKMfy8mGY0eiaY+rpjbxMxAzhl6KMB5WLsmnoN9SgF/qkOXcw8bZOqtV6E7SWIibweCUENiILR/L9mE2wGP/F3mG80SDVrt6N8nI+9rkpKnZ90caLYVc5Jo/FkocoM5c75o7mi7sXIHowOW2YWCWe2J4jz2I+kg8JFekya2Sscn0ueTIq8273wtfVPtDiHDVgSEP6nloLkhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n4TK041yqbd+yi5ZZ9SgvrhTVC7a3XGpCrmb3lPlJBc=;
 b=lzFM7lVr9d2ynG0OzZtDCYLc+dcJTEO5tDvjySyR975VkRCBLZfIrATZiMetfBQK1s0SJ6JaxG0I43H7xUwqHvmiob62B+di5AwzxYIDJ5EnOopT0aIfdJoWQfiPx6RRnKkWTgXjxgRGKl1udxhvqMYr/s/zEx5BVUWynZsvpgmBzsCwjWzmcqFW4mpIUhJ/O6/KWVgNOjsPy/k/VVLkgqaKaWWJD1+7TFK4Rb0GweIkJVtxbQ/TIE6DI2/J7opm7i8GX39dYmMlqUipEwl4kjfRSclrtPdMNrMuUke1oUDqiRUcAsxyCubPBpfYq4kMoblEuyyJVlgQFvNIz6mY2A==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:52 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:52 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v16 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Topic: [PATCH net-next v16 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Index: AQHdeHlrFhdWdlAIf0GaWdGO6gGWHbc3lF8AgBFYhwA=
Date: Tue, 1 Dec 2026 23:51:51 +0000
Message-ID: <20261201235150.96443-3-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-8-arouhi@sitime.com> <sashiko-outbox-226323@kernel.org>
In-Reply-To: <sashiko-outbox-226323@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: cc624d72-368a-463b-d380-08df50061283
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|5023799004|261022075727099003|261026121527099003|261021123027099003|261021135927099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|4143699003;
x-microsoft-antispam-message-info:
 lfLziivNX4wnW5pgMGzy5kNgVWJRlGzUniQM3hiJtzP8lCZt7OzOm8jZzCo9GECfawr7zOpQmNAr8G1Led+SKESqPnIpgywX9JVlAXbW1XQkNRsN2INKbIimxlPzreFaxVYyQ2Unc3BikCl9koYNzT0/LQKgjbv72mFNq7DxuyHtZkD4CqRszQGsu/Dxr1wcpJ8GpJVWZMm3fuJ345glSF0jIE9gFmlYynD+UWdkiGZuJm2qkwIKtZl0BaWMKSMSDv2Vfevh4ejvpMLJg24JaB8zu2QFwHmfE0j/XtLRJuXtGCfZDV55LYH2BegHIYEH1RrstPjgFFgbWqdkZqPYIUXQy2AkTKfwHBOgj1ss848QSKFSgBe735yhP2j81dwtawFYU/9d2vf7O7DBGrHgfAhwPzin557xJZD6nDRqWZNtf7NjOabq1aVQXzLvMa4G3AriIyy4Se29YrbF8P5zrlQC69vdvH9s6S8uCKRb74z+ftOVX+XGberH8xaHwssyOPx+Noy5KNfBKLH2V2sj0VILX78hRfuWj5YdKQycc2nhlQuBHnOOZZdWJBlhSnaFmdfHo61tB35yYM1xqX36H5QyXY9AZxRj9iIDqP1ALOb0aU755Puf1z/ROBCo0pTS6wjsT+BJB4UKhOTJnwmU35w2YlI4zFU4eJcgaHzrGAct2HrXHN764x6ajswh7uIaxHYC/OxJ0Gccl7OwalceqRwGudY084+7RJ4liTJz5Hs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(5023799004)(261022075727099003)(261026121527099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?VhSAebApI25uPav+RYLvqAzPi5Wcf1YZLVnUm0rcKP5eVv9y24ggrk32bJ?=
 =?iso-8859-1?Q?RMMetTE0TBnXRm5PYVyWG69i3ySZ4Spjms+G+I5uSlvoFmUOfaQc0gbapV?=
 =?iso-8859-1?Q?W+Tq2tb4x/Oeck5v5Pto7pi2tTG2hpEWe1JuqvwsIbd5httRdMGBAaX4bj?=
 =?iso-8859-1?Q?XpG2vmcg95c2oA4OVIg+2ZL4lpBUbSJynzJlibjFhOZZq+CwyGGxGdgnCl?=
 =?iso-8859-1?Q?6lCR797gmDvqEpp0C7KUw0DyN0AU1d3SggsUeoHvAv4NybkIRdsUiicZtC?=
 =?iso-8859-1?Q?mp9NYf+IywaIJpSdWKHribqE/Hza45XV1oPs+SwZoC9Vju7YJc+4c+AMSH?=
 =?iso-8859-1?Q?3vW/tncaQz3zMBDMDzhb7vJoiMJe+TCCqFaHWVPB7lIyPU31Z1MYNnbtmA?=
 =?iso-8859-1?Q?32RTCMoPvdbLxqkkHmzLmMPu7Q8EXtVoF8/HJaSaYlDnVTbC6cpliRC6pJ?=
 =?iso-8859-1?Q?11DPl+8IVr91IpLvpAqI9Sr+qnVCVrpWtyMfZjwIth5sBuEKDR6QhVT3rl?=
 =?iso-8859-1?Q?w9Mk6S8enYsABIOa1Q+NzG4Jbm/cBa2J8JR14JVAOdHfF0xx1tOIha1zTf?=
 =?iso-8859-1?Q?mCEwCbkxnlZGD4se+8XpT1HfGzx7eiaguS6IRtGlwzGn9ruU7MWpnSm+4m?=
 =?iso-8859-1?Q?6GMYcfTIWK27CVMataUPzIsNPSM6a7K4FabNqdaOCK4DYkDYZEfuP7cORm?=
 =?iso-8859-1?Q?P2Elv3A7TqotuYPnbCHZl6PD1FVQRwxufIvl2JGFc/oeV3A+ADjRRn6Ult?=
 =?iso-8859-1?Q?52NDaAVq9gHQG4HOPT7SGRaZSLG5A1vzIg1yxi+Pd4KEoSWdXDRqvBZtxJ?=
 =?iso-8859-1?Q?jBvSUXr2QAIV/bwPd2R1apiNpJR2Di3NChjF9RICdP3Fb325NqD+6Y+XGb?=
 =?iso-8859-1?Q?3gmE2uu64mZ5ifHNXvaQOI90xC0zpHrLsjiD4y+9JD692C5ugdx6xmhnVV?=
 =?iso-8859-1?Q?OM2YEjYoaGIEfFUI15VAedbdkfEHXulXph7D0gVjH6EqHxdBG8r/6glHd3?=
 =?iso-8859-1?Q?UpTzdLFk055KwVY+RWJgs4ffQhoCRQ/s3Zf+1zXFgzF2K84hWeFjViwKvE?=
 =?iso-8859-1?Q?H68ofSGmgbowfWhRZ1QUAgr21xWMt4YTiUA978GsiGhXejqIbgMei/RlDV?=
 =?iso-8859-1?Q?MpyBSppywBuwPMFdA8dgoK5sGJLOcM1wXSLaDvSFgvOMyNW7KwHDetUXMs?=
 =?iso-8859-1?Q?dYYxk3iKhHnaL5Bv20WxRbJveoxfI9qJSunM9TWLbmwNQVhyTIoA71IW2p?=
 =?iso-8859-1?Q?aXkwdGybz8i/OxHzE/3jOyqj0aOvQaTN0UR7bp2Ya8WacivlUNo32hAykJ?=
 =?iso-8859-1?Q?Mq9OaE3BPRxCWvCMEy+UjG1NbYi+yC+Oan+4qiru+nCpaAzP873KL9P2tS?=
 =?iso-8859-1?Q?+Z4W5RbADoDpvzEUfoGfQ9VYgVOOhO82LgErta/EA9CbQts0zhgVEqeHi4?=
 =?iso-8859-1?Q?TtAA+pgBf9n7r8VJ0EtKYlJ9aowoZEn941VqMfh0Ljx615Hi/PaBAgGD4A?=
 =?iso-8859-1?Q?CPdFqX7I63+Lkto6f7HKD2/77LenAiE81kFyQNDqEJGVIDN4nZ0GP4kdZ0?=
 =?iso-8859-1?Q?r7TgjMbeJFCYSzamMYIP2HCZrQXUNWIdrZbQnY2hacnhnPpjFa/G9YkI2b?=
 =?iso-8859-1?Q?N2FQFTKZjMzypNNtUgp3L0Xa7hgyDJEC7dkhBq1s9VLSLGxBKgJAwjQe8v?=
 =?iso-8859-1?Q?EzsOf2XeRAPl4ZMXefLhWGLFKXHcFOCYbS9MJN4A7R1C1CthhkJcKPkhAr?=
 =?iso-8859-1?Q?Tv0MQ1VUV17k2GzEFVPV5zPt+Epk8WVqw7njRH2z+oDZHh?=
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
	Ilh5iBafwotPkxkb0OSS0y+JfQyK6hV196/IZVrdeYz1eVWOvhuobVqK7h4PUN78fQ2xR8WWX7D1tKYZn9Rv+/36QbKY35xeZo0K7oHjDg8SFobEoV+ta5/Lb+7QQeyUFOfYqW2i1xb/nEbn6CSMNXMHwd5tINEIPpy3mleXkYWGoYCAEMu46+N4+x1h+6eBfvDVT3sXSr0hq2T6Tbt1nZnF8tWcs6Y9t4ZYsbVw8O0A++iRUdd8w+BryhIIHF+TOuj7NpJJ8OmkiFqroXkRPD26dn0c0T2GC9x+nUTKCs+Noc5ZiScN/srK5tml3fL68vz2y1PSVmuDh5pVc3JrSw==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc624d72-368a-463b-d380-08df50061283
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:51.9854
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: c5ikd8xm30B2s6QgocG2pCavffousMRT1xkXc4ShDE6OD3pb0weQ/W34QNXRMrsMGXzSWyznBHsvXfpIQ1pwXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169114-F02sYkUukbPW
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169114;F02sYkUukbPW;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:30 +0000, sashiko-bot@kernel.org wrote:

> > +   for (i =3D 0; i < SIT9531X_PRIO_MAX_SLOTS; i++)
> > +           if (sit9531x_prio_src_usable(srcs[i]))
> > +                   return srcs[i];
> > +
> > +   return srcs[0];
> > +}
>
> [Severity: Medium]
> Can sit9531x_prio_activesel_pick() re-latch a lower-priority cur source
> instead of top when sit9531x_reselect() runs?
>
> sit9531x_reselect() calls sit9531x_prio_table_commit() with
> srcs =3D=3D chan->prio_srcs, so old and srcs point to the same array and
> top !=3D sit9531x_prio_top_live(sitdev, old) is always false (and during
> sit9531x_prio_table_apply(), sit9531x_prio_top_live(sitdev, old) also
> evaluates old against the newly fetched sitdev->ref[].los state rather th=
an
> chan->live_top).  If the previous active-selection nibble cur names a
> lower-priority source in srcs[] whose loss-of-signal bit is clear (such a=
s
> OCXO or an input with qual_fail), sit9531x_prio_activesel_pick() returns =
cur
> without checking whether the PLL is tracking it, and
> sit9531x_prio_table_commit() updates chan->live_top to top so subsequent
> polls never re-select top.
>
> In addition, cur is canonicalized with sit9531x_prio_src_canon(), whereas
> chan->prio_srcs[] holds uncanonicalized hardware nibbles from
> sit9531x_prio_mask_build(), so srcs[i] =3D=3D cur and the fallback return=
 of
> srcs[i] do not match or canonicalize differential N-lane codes.

Not after a full outage. In v17 a re-select of a PLL that tracks nothing
takes the best source with signal, and codes are compared through
sit9531x_prio_table_code(). For a user write, patch 8 takes the routed
source ahead of CLK_ACTIVESEL.

> > +                chan->prio_mask && !chan->ho_release_pending;
> > +
> > +   rc =3D sit9531x_write_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_HO_C=
TRL,
> > +                              val | BIT(SIT9531X_PLL_HO_FORCE_BIT));
> > +   if (rc)
> > +           goto release;
>
> [Severity: Medium]
> Should this return rc directly instead of jumping to release when forcing
> holdover fails?
>
> When sit9531x_write_pll_u8() fails here, holdover was never forced by thi=
s
> call, yet jumping to release tries to clear SIT9531X_PLL_HO_FORCE_BIT and
> sets chan->ho_release_pending =3D true if that update also fails (which c=
auses
> later calls to treat an externally forced holdover bit as driver-owned an=
d
> clear it).

No. The write may have reached the part, so v17 still goes to the
release, but decides from the bit's value before the write. A bit
another writer had set is left in place; a bit that was clear is
cleared, and ho_release_pending is set only if that clear fails.

> > +                           sitdev->ref[index].pll_mask |=3D BIT(pll_id=
x);
> > +           }
> > +   }
> > +
> > +   sit9531x_manual_claims_add(sitdev);
> > +}
>
> [Severity: Medium]
> Should sit9531x_ref_pll_mask_rebuild() and sit9531x_ref_pll_mask_fetch()
> skip PLLs with chan->manual_input set?
>
> A manual-select PLL ignores its priority table and exposes no
> state_on_dpll_set callback to remove entries from it, so folding its
> prio_mask into ref->pll_mask keeps those inputs claimed forever and preve=
nts
> sit9531x_input_disable() from powering down their receivers when they are
> disconnected from all automatic PLLs.  Note that sit9531x_dev_state_fetch=
()
> also calls sit9531x_ref_pll_mask_fetch() before sit9531x_chan_select_fetc=
h()
> has populated chan->manual_input.

Yes. In v17 sit9531x_ref_pll_mask_fetch() and
sit9531x_ref_pll_mask_rebuild() skip a PLL on manual input select. Such
a PLL claims only the input it selects, or every input when the driver
does not read which. Probe reads the select modes before it builds the
claims.

> > +                   chan->live_top =3D top;
> > +                   return;
> > +           }
> > +   }
> > +
> > +   rc =3D sit9531x_prio_table_commit(sitdev, pll_idx, chan->prio_srcs)=
;
>
> [Severity: Medium]
> Can returning whenever top =3D=3D chan->live_top leave the PLL stuck in h=
oldover
> when a live source is available?
>
> If a higher-priority source IN0 recovers while the PLL is locked to a
> fallback source IN1, sit9531x_reselect() sees chan->locked && !chan->ho_f=
reeze,
> updates chan->live_top to IN0, and returns.  If IN1 later fails and puts =
the
> PLL into holdover while IN0 is still live, top =3D=3D chan->live_top is t=
rue, so
> sit9531x_reselect() returns early and never re-latches the table to acqui=
re
> IN0 (the same happens if the active top source drops into holdover and
> recovers between two polls).

Yes. In v17 a PLL seen tracking and then found frozen is re-selected. A
PLL that locks and loses its source between two polls is never seen
tracking; it is re-selected after 10 s frozen with the best source
unchanged, then at doubling intervals up to 640 s.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
