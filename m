Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169122;
	b=F/MlWRNXysMr+QtvhSRN4tDwbw66+yn+GValCGBQIiykmANxZ/jvBPGOfT7ToRQP+aKL
	 NPW7HWWXgFQ6Fazx2dJtegj8ynT/jeZTr3F7hMqkx1Yf04JfeM+djY/KNxFs8XvAs2pV+
	 86GIiux5nmz4HCycfkjs/EZzZr957lhPZfwOK6GQ+KK4upyxKl19HkmUEZDL19U7LBoQ4
	 s453mK8jZNBwnP2bChJdQhTo/vCnXNo3r2kHnMPHXqREzK2K1JsLiJA73/bKfiz7aFBVs
	 GlYVgCNZXg7LXsyU2hXGDXrD3bT5NWxRUdCD5atxLdpc7uIyZrk/CvtUwjwspW9lVwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169122;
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
	bh=7dLgdbRbvCDQfSiNfy2aTxe78YGk249pdhgYHYc9vDw=;
	b=3o5xC46ygTC6o9mvy4SVtrTTkdzfSJR9+pexvg5vzLBdQrcGunlbw/uP2X15nBFmZxv3
	 h4W3Ecr8TI954VR97mbY2444G1qUEVZustu4oHCmjPy8K1Mw7/mh7KYA1NIXk84km+5N5
	 tOHI6dO14phWi/lLLmi8ruQ3iQPn9vKNYIGkOexc+IGx8pIbf2Tzk16yqc6NQNROFsg3l
	 tnkxg+YQikVx0Cck/O6kLrfjuDf2ZrobBbqDy2NmUXui8yUGGPoaBceaZQ+fE7MzxS9nI
	 z0uUPGt1K+sW3Qp50M3WVuOJEm6fZo68jrhAToYR4hTxeOTFHSZo9BPps3kkMxu8qMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="V8LlESz/";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=inos5oHj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F127606A320
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F127606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=V8LlESz/;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=inos5oHj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=7dLgdbRbvCDQfSiNfy2aTxe78YGk249pdhgYHYc9vDw=;
 b=V8LlESz/gWkOjPBxIjgbR/+vQha90cYYUpFn70bUIohKoQcsfDYW/bFfAB+8tFAIyJIfI0/OIAEEqyEq81pX6C5+4O43T8+PAWACgQI0wiSMOG4+Zvc4zspQwq7pPAF16BbFxxFdgX0xS+2/6Tyu+LFcwTXrc6Txy5LAf1nDTXoV6hcCAIUT2t+DxBS4BzncvA4nn7eO7bW73i5EGj56/2yMg59y1iPjGsoNFi66BmL02CegxjkGRM5mguWp7+vMbunyX24ZparyGKfXFbyxL1AGsC4N0HAIgqozL1AZR8A1OtPGU1sIaBe6UyMk28xxQG4th9qT+qDC9s/ww4dkqA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020129.outbound.protection.outlook.com [52.101.201.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 72EA7AC006B
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:51:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e5vdQfWb+1SesPXPp61DsEjw+PDuq73hqmEd7QwZNaRjyyJFJ+TiP8Srncm5fsVq+er/0NrD55zA6PbKuNDgQ4Y5cWSwzKP382FtlGUHT9GDwaDXM8LXT3vuaEGT48khbDRA/p7J7SldHySZucTnyO0Dr7FvMQLqdgIArse7WCJYxrniYcN+o+B0/qy1d7yHPj2vCKIL9xPOuaMH3sMt7df90x5mRUmP0LrRN/kVRaZkW9nsgsFuC7N76cgJKQtbcUyFKTbVkezWzDvSEzJfWawU6vkJq11cJZawroWU951GKX7cz22pYKrat2uzgHIikjt7avcOQZjhe2AHJ8oxOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7dLgdbRbvCDQfSiNfy2aTxe78YGk249pdhgYHYc9vDw=;
 b=tw1AiAqGzzk1ISYqqMZgszW5TyJcKcFXOyuaxBh10hVPtOqqxjcLk1JkUr1eDUZM6OW1aXrKuy2w5p5Um4exLiuviKkR6pDddQ/XlcE9M/LlLVZriyQS0SpUYmrl01Vcxd416H4cQ/BlkOxw8hNQC3KfFGB1OoNHwWm7kEURh2js8k5RbEfq9XeY0u5VdwFpGDNxWuCnCoCExty8JWzB2akTjq4tgmuE36mpv/DxWKhG9vAVXgVV0J3T+3gJE3UW+DKn5gajRXZ2cyk2r6W1MR9P7oqsbk/kekqomYyO5gyJr1QVpTy1FKcRRErtt4hq7AbJFtZPEGJnPR5HwCyfSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7dLgdbRbvCDQfSiNfy2aTxe78YGk249pdhgYHYc9vDw=;
 b=inos5oHjACEM1SLLSw8iCiMb/xYGbh9sjfDT2EaFnzKpkG4rl+6/OdOrn7rMBvOzu61kalI0aner17d05zSZN8lia6C3uQVbOXUITGWM1r0VcjFN6DeF91Kv4NWUVDq/+stg1epuIh9+AUpltNv2pF3AP5KnW1Q/DQIBJ2kJYQ67rmSP+moqRTLDOlIPCr4JIYNLS/thfOOkW57GKUWXGXdH0nfFiTSvYRjFyJsicYhJzD1J9LCpDqoPNDrCJA/KHa8wrbQUf6H8BsYhlMA8WlDtPAvjDrK2JM70Pg7aY8o9h5ls/7Vn+qVLaPqVS7DjQ0GhOjeRAeoyo8kKmm24iA==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:53 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:53 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v16 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Topic: [PATCH net-next v16 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Index: AQHdeHlsk+8cHjhV8Eym2wBv1ATEFrc3lGEAgBFYhwA=
Date: Tue, 1 Dec 2026 23:51:53 +0000
Message-ID: <20261201235150.96443-5-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-11-arouhi@sitime.com>
 <sashiko-outbox-226326@kernel.org>
In-Reply-To: <sashiko-outbox-226326@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: d7f3e4ac-744b-4373-c5b4-08df5006132d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 noshTb4gZApwmUct/xfiZObNkkszq95e/9d0vBuNw1tcDsA+lfT1RP/ZsVpAaOFx1V2bKgAKELYF5pex4zltfM7d8KhwyButux0H2rNIhAUbAAjm6+Mjc7SYu+CtHWXU66cCCCnMGxLMCFZy220T8U7s76afsasRPwKBZiFnKQoLAlACAPO4q08ytrrXdrX3Ej8qJoVTxDhJrKxKhZq8YL2qzoYhFOXtvM29R3fkgQFjiaY0zm6LccB+bG+mOivvOBrvDs9YsQWpC7Zx5NvU6wGC1xIT7d7iSNQ/HsAq2nCTE0NmLO6upBJFcBzaA0zzSDdTzIIcs+q6ZqkLZYEKX3fFcYtiRUnuqqo/k2acsouoRS63J06JZkYJcf5Vz/kxDDkwC9RhCZLzMZ2zUuNrAdvtqHVTxdsUsIClLDFvDeJoAUMS8PPdtWRxFUnUJSt296zqRMWIVR6UKk1huwwRECZcyjgBqDUsJKbqYJzL26G8NIsfs9PExt6w4eT8nVX2gMBGsotiRyz2+qP9dF0chTGkf4WOo7n52jeojCsOAe+C4nbdAODtc8ftz7nj2LPV0C2+H3qtnbeLX0+HFzRQ+tZI3Cs8CFGk/nW6yjD+xOzFZRnnHrpjUEQt7zSjtQQIVDOSDPpB+R51r03EUVdiDT+o9yhislkyWo1H8aZVmsUxpiUF+8wI+5bJA/mTO0h0/VJyBeti74lEe6vUsytYGA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?tmwzQL9r50EJhXTB8+wzHF4BunGxZYOHSKApE3PuPFIv1t3d9f7XZrUjAA?=
 =?iso-8859-1?Q?aPsGNoyxHwMb2Ml0t+4LIn4aEGF2v/tPnNh+XsIrNDh799Dc40KMeccEEj?=
 =?iso-8859-1?Q?kmAgSk8GNKI60nbFFU2Zv1zplordO8kI/CgjtjanV/E5ZBMF8y8snHzCH3?=
 =?iso-8859-1?Q?LebI7T3kpdO//EOscM59EiJXQl5L9uV6bglgrveqdCRWvm6HRKRteAhIfk?=
 =?iso-8859-1?Q?BbimSJs0BsKT64E6mrcBlpephkcPHTrIoOmDKXAqtmkOEjVzmvYgSI2EaA?=
 =?iso-8859-1?Q?+zb8XtjYm5Ce9wToLlUS94aGF9DdobIWITokPTdbAw2oMCyyqX2Z2YCAPz?=
 =?iso-8859-1?Q?veC7w6rel4FJA5PTJh8p+7Nh5JK6oXkWWqfk0baadUjCQK0/m19zayy0fl?=
 =?iso-8859-1?Q?qp0fKMars6iU1DFhKzwoaGbbODzERVZWuYwIpNVj/VV5lG8X+DwIQRf/ZK?=
 =?iso-8859-1?Q?KbsjvMzXD8A+MNmE4WOwC9Ui/5C7GA280spUSzcMfXsqFQ9CRiH4B3mwcQ?=
 =?iso-8859-1?Q?F+t7ZVqFp2dQzSxv1SmV9sWGL6GLg+/HAWS4D8v9WWbugJBmLY84gRIOJq?=
 =?iso-8859-1?Q?N8kitl5kOGK4NTyqLa5HDOktGZxiCd0B339Uxo5vI4LlxoQ0cHB9GIrttR?=
 =?iso-8859-1?Q?RB+6NS+UQp2UwKYemkiOEpH+Tix9eEUB74+6TKS5Ta5Hup9ilQ+gEmDb+N?=
 =?iso-8859-1?Q?Fir26A1c6OMXhts2M7pVXSKy6ukDVwPExMgYw7jf1W+sYDWt0VNQOOe86E?=
 =?iso-8859-1?Q?TWWHoEUwcvkI8SbSu2uyxZwOIE4nKIpkUJKsubZdsewYyfi9jy6W0GJWXp?=
 =?iso-8859-1?Q?+FouTvu/3F27VvIxa9YV+BDrmBf5gef3C+iQL4y5fBT1ZTrXJdPIaeiqcQ?=
 =?iso-8859-1?Q?99FQmr0dU43WhvTzn9/tJULa7O7yh9It0visrW2frlh+rcGEkKTLtY2MYC?=
 =?iso-8859-1?Q?stzEvRL2FwQsDEccgDwTbqwF6c9nIok5UY3v3Y+zCXTIcmKqR+GgVTAOUA?=
 =?iso-8859-1?Q?RC/t1NfsRZ/kIL7Gv5jMwGJkhsZeaRdfy3wz/u6NtA1vtvH35LtlKX/dTB?=
 =?iso-8859-1?Q?CsKram9I48y4zP77InoxUez7jIPcSu23m2g7SDfO04Wud/o5pquSDj6cVM?=
 =?iso-8859-1?Q?Sz1S7UAiVbTgG7BSMq08i1hOF9x/2g6TyVkmfCeDsyoSfArN26IqETlwsl?=
 =?iso-8859-1?Q?gig4Y+B+RgHvT/GjzrHGU+w0Fqt5HPFRXbCQRaUsfSRr1pcbWJjtMV+/GU?=
 =?iso-8859-1?Q?L4rSWmVUKWtZqe+LnAKzUWY1hfVd/g7O+ZEWKs2qtuGS8rVjEIklAWDv57?=
 =?iso-8859-1?Q?NzBCikRoaXleH77xn3HozZ5j9d73lq8ejqWN9gJRS/HUJzMADdP3nxN4Kk?=
 =?iso-8859-1?Q?u3iR01ijdjL/JyoRkVL2HbvP/sYIUy9CYk78HiVSFyzhK2EcOJe9yeyT18?=
 =?iso-8859-1?Q?nEQ4D/ssUELnqlXqG6/KueW6ZapCIdIl40xcWpG2A1jFYN0K91OTJhpwJ5?=
 =?iso-8859-1?Q?uSnm9VpP9demopyqSehiBZC2NeL5RZuXaemqLlbZ3kph2DkS9MTgH/s4ov?=
 =?iso-8859-1?Q?cWKMLFrkYT2nJfPCnetI/thi+RZ9wn6S4c0AUFPmU6biTQF4U5OkakzIU9?=
 =?iso-8859-1?Q?guAHqPqVSn04v6ShiQH8b/oqhjSPJ1o7LtN6M/+MZoyxnvQlwKh6v8bMmn?=
 =?iso-8859-1?Q?E6tfe2kmG8F39AbOCLI1W6YSAcO+ySBDkjpBKaxxhKb5LyzEHLalM2/zUP?=
 =?iso-8859-1?Q?Eifft9+oSh7s25yH06e9DtFErFIQ4gkpouI+IuShvkkWut?=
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
	I5j5z5Lynm1CBwaoFr1KQG2w0xOz6+tCcVNjGkOU3ITN/zauaW13EJm6fs5DFq1sntF4U5CuHSCbgfhrtGrn3leqioMEVsQPvG2kLyYy2giqAT7qODijYt9wKCTmYyLrFgipBCQ5Y76XF/Fa/bZuOn7GaBApThC0wCkQe9kGGk7Q4q90g7c+u4wX+ct08P/TVgbcZv+0SGRWoZQbVp/brfpKlb1+RjBW+huOge43u/VOcVexqW3lustbPDtYtg68aOLpv7V105G7tb7LY+jsR4xEyVHscqz9gmLQcKyzgo6Xvi6JV8o3TBjc8p2Omu7JMJ+CSH9hqTiEF2E/tGTMDA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7f3e4ac-744b-4373-c5b4-08df5006132d
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:53.0864
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1KV0LmmrLnMZiKLdh1p3XFhpqjL6d9Y8iT1wIrI52ukmj0//u4vkp6VvWiVnFHLX3j7zVWKcLf2nxdHF+J6R8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169116-FrCV5Yx-WZMn
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169116;FrCV5Yx-WZMn;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:32 +0000, sashiko-bot@kernel.org wrote:

> > +                                             false);
> > +                   if (rc)
> > +                           return rc;
> > +           }
> > +           return 0;
> >     }
>
> [Severity: Medium]
> Should the !mute branch roll back the mask bits cleared in earlier
> iterations when sit9531x_hiz_set_bit() fails, just as the mute branch
> does?
>
> On a muted CMOS output where clearing SIT9531X_HIZ_CMOS_P succeeds and
> clearing SIT9531X_HIZ_CMOS_N fails, the hardware is left partially
> unmuted with OutP driving and OutN still forced to Hi-Z.  The subsequent
> readback in sit9531x_output_forced_hiz() computes muted =3D pad_p && pad_=
n
> as false, so sit9531x_output_enable() sets out->enabled =3D true and
> sit9531x_dpll_output_pin_state_on_dpll_set() fails the request while
> sending a notification that reports the pin as DPLL_PIN_STATE_CONNECTED.

v17 uses one write loop for mute and unmute; a failure in either
restores both bits of every pair already written.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
