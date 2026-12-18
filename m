Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634589;
	b=xx6tKwDhL+EH3Rq9sZmNrz+gxMy9EQ7zH1TGXDiXXYorLd33cLD+1J7sG9rNbMYWeZjt
	 f4IpX/S1b3Wu7ittHFVMp8tQMSwivZpDprwy5B8SGgmcPFHrPwt8sqgE1NjF9jvsh6arQ
	 C665d7xmkPJskrKgX9FU7MFoQq9s0esNhfYoHvySVX43wW4/AzxG56kqG0G70LqTH+3K7
	 5QvE9TE5nq651dq27n5zA1U4+O2oVzYvvBWkKEVjI7EoU8VCLHvcr6XmGEa+eIR+JlY9Y
	 GHk1tNIxKVwoVTeigY4r4fFVqXz51XoAwu3/yRFpHSp4mae8Vrc7VJSqmZllgJRtTfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634589;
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
	bh=Z2q43qc++MoHIVrrk9y+yBABS9uKu0ohhWeZdM7Galg=;
	b=ow2STtKCReQ0nhS7S5b/4VqV1xCA61MgTYPYrBGkKhD6ywO8DGhzLutJNG1oM6APUlw7
	 CqCML0t5RelSGrvYjK30n4KjElKSNrwf+xFLgGiAoNoWHqpeIff4Ap0Zxvv5gWMeA+7+K
	 CFguQzxpBa7H4n4Ry0f0n30Es73pL4dZmDPk4oCcVdPmGwmwisCR1RJtXX5Ydk0ShwlGP
	 QCcICvw3CCMfX25Ozu1LglbQ+INKxAQxH9emRQoEb3lWBxrP8YioBvIqN+puEujmjckUp
	 jMFUQ/R3fxa4CuCtUTeqgDBocTGrykzDUzvGwi8o4VDUShgmy0MMt61F+1RVVOpnWhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=YNzeSxVV;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=P5m+P2A1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D7F606A332
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D7F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=YNzeSxVV;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=P5m+P2A1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=Z2q43qc++MoHIVrrk9y+yBABS9uKu0ohhWeZdM7Galg=;
 b=YNzeSxVVmTaqPKOe7n0u5BZPkslKxJOPUtcju0Z7L+7D9jisvPaNespfTlbHgkEDDM/TyZv/1A90LT9knfJ1Ki3UqrTGDjAwernUX6TcOoqmrYfD8rCy8sAbuzIzI4+V1LXsQ2xW2g67u/W9VKHbrAWNf0jzH0m9enLiXgKWv8BgE5Eo+trv62UPBbESoYEhSs3UCmNg/QdElnIntFA1Ukj6dSRjgGZrcaaaXetacEuny1/8DkVNnIicoJIfRjb/RYwAAoPhV3pElM0DysIXS6pvGyxnAPqgNgMSEWfQITo/XKN3ujE9hUP1Z960J/eWOAWb/BsaP0qlnQzg2swnZg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11020078.outbound.protection.outlook.com [52.101.61.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id CD9C510007D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 22:56:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EZnPN084VGTBmNikqwTq+7R/ftduf1ikLEdI7B8G3T3YIZOQVwmHHFsZIwvPHr0vSzn4pwfEzJWqUnIKKudF0YcRILKCX+IsxsxbHv+2nPKzUmvTc+AKpTgv1/YXltnqvBopgnlz1QH5sEoKPhxqDCNPZG5je1WtcZ8OIrdlLqNQdBdiu0uACKCjX46l1g/hubjBTmR+EHOk3DGxiy76N/vjADtjkjIJs3JDLhYLVNG1MyEV7p3n/fETBBiT2yAFodQbkAMHjQ0v3rUbXAjaSLTN510Ytcjid/vJpKoaUyaZ1lI345z2jJ/+gjDe2FA7o8Bro8NOTZo7NMRnpaEUHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z2q43qc++MoHIVrrk9y+yBABS9uKu0ohhWeZdM7Galg=;
 b=ir5v45HklOzSiWUy1qKuADur1e6O8Auv37QAvLkHzsqMn8fmcSClYwf2xiochcYi6C5wl4tVrHiI0Zd5Ggc6IfINU0487fN9EZHr6N+DtCExJ/9GjuAmX3HZXzLa62lptklyYh4FIQLj4P/iL71f+D1p12bxyJZQeEAlWOKqEbuKCcMmpqAWEsOGdKPhcFpif0RgqbqvNWtL62PsZs3WywBWKlwAjltPf3jLFK42l9taq/1cc/yYssHm/LKVgvHa2eeZRlKtciT3g0PbrpIKL7oS0X6+0WYzbDLJENd0CSUJtgfMtxRk1ZohWgBU6kOj+HPNASZ/ZIy86Z7+x8vxLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z2q43qc++MoHIVrrk9y+yBABS9uKu0ohhWeZdM7Galg=;
 b=P5m+P2A1WfzPAsftMmFcoQbky1juIklzQgKYsaJDTdxrGPLURD/BI9CjgS+4dt7b/Ji+ieFwozWDFqMzaCfJ4JRNZnask6aqvqWJ/K0c9eSYPzr0kroMD5xX7suOPcF+hd7W7sL4d/EId8Y1RfLdeDtV2OBHVvcZcEW+hW5FHVsqz7iTgRiB03O/+mramgXTSnRO3qJHeKjSdAkeJM9LRIwMXDhEDIi2V9WBP9KOR/7tWJ+9djTbw4yAIIoyrklHIBfzrwf7xFMgas51FOlRM/NcWndGDJAFzPMVyXIHDtj5sNsF3pjnAEJRoYjHhiT28mNzrF4P15tQ/X0Tu5J+Sg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:56:24 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:56:24 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v18 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Topic: [PATCH net-next v18 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Index: AQHdicHHlTyzGiG5F0qLUv71Hj5vzbdaAoEAgAlv+IA=
Date: Fri, 18 Dec 2026 22:56:24 +0000
Message-ID: <20261218225623.61752-2-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-8-arouhi@sitime.com> <sashiko-outbox-266100@kernel.org>
In-Reply-To: <sashiko-outbox-266100@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 8f9d4185-ea99-4ceb-04ae-08df5d5a243d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261021130227099003|261026135527099003|261026130827099003|261021133027099003|261022115727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261022113327099003|261028144727099003|261026140227099003|261021135927099003|261102123227099003|261026121527099003|261009223027099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 aeTTr9tbBqTVCpsSlOyODdeMGPRhW2dal25ReGaHQoo8KhT3ZfvrwbDJCVHl6tQ5f2JgqOW8m1zMwqXynM02rsFrLdHprV6ATdjZh16sP0kKWIh7xxdoDmHo84gJFErnef/ddUn7KDpz5+aS3zH2UJ4CnUKc6HQt0g/Pdb1V9zwzR98PiU8UH3VW9QownaJbJFTT1NWiRZU/vLALidXkSo9893c8RKN8HN674kAXcxGnQ/WweMUy1NiXIFrPJjZqk1bMvM0O9h0tVqY99WG4oSj1NNIstj5mwu1QYYzQbdZD6zxsAQFHGY0wux4KBKSQtU59n0pNKuFeg7gxMioNu+/lyrH3TQ5/etEIr+aNT8kTwSB4/pSw2bzHjXamQkGYFttMojl2NMcAI+ofUk5Npifv8Oi4OGfv/W0jW1cLZngvwMaHolCrwZhwE5zRVWUbC8HY9QSpTd7Oe90DUG54zWkfanpQaLZGYjueDc/yu4pb3ztbwrqoGmsjB6BttkU80CHDpvfgcC+hKHdo2ipvhFDEHwLSiAwkJxPu7rGiras6JmenJujzVXQbjfrWH16AsNZKekbgyGT/1ielETeanOlpts/nGO8Mm5Lok0VWkGZc7+WnpAJhOvAThFqkv46xEDalr4H30sAkmR6t6wwVXR/NTHs1nJd6TjNaJ8p6thEyOtZof8g5SopdGu56gloLAPFUz3FRa/bHwfR29+SYXhkIbbtGh3Wlmpp8EXwY/A0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021130227099003)(261026135527099003)(261026130827099003)(261021133027099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261028144727099003)(261026140227099003)(261021135927099003)(261102123227099003)(261026121527099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?9cJBa2JSZJAqBNiV0Wapb/g+zudlyDYMuco8DyfxNXcidqSCUZykUECxbl?=
 =?iso-8859-1?Q?syCwFGyf/7RjrT8g14KOnuvH58rboOMoC8AsIe1KDfu+C1yaVRZnk1yI8L?=
 =?iso-8859-1?Q?bfNqdKHFNzVkpacQLw1E4JTrJ/Ttzqelkq1CuFCKvLpb/0FNys5KfVglN9?=
 =?iso-8859-1?Q?w4ZJEha2CQBz6Fv4B1nBt9FY2UJf7vmW0b8I8t5LbVFlKCHiepHa9iDeOR?=
 =?iso-8859-1?Q?u+x/ta81wyhFw+jMVLSx7bvXP0dVbxaEjd+Rk/XCbtK12bg50NGM8o+z8r?=
 =?iso-8859-1?Q?JN2aWetc+lp0/I1CquCPrFsIIjriWBMZUqX8CLKhPku07YPaB0OTRVjN1M?=
 =?iso-8859-1?Q?2rlH0F0AbJ45QoE7bAp7ZkCvBgIwKTOh7WDUSPdjLEiy3O+TGXbm6F7uMw?=
 =?iso-8859-1?Q?qzcv9P+pU7bkuYSIj7wztkqo0Uq4wePQHlSHdeELcggVsbSjggcVxvh2e2?=
 =?iso-8859-1?Q?RPXrMH+hcx70KRhLzVg4uyTWd9FKOrDvuXnCZumBABDNq6g9Lb5bN+5w6w?=
 =?iso-8859-1?Q?VcfxKbboeI3bE6qQu0WA99uhneCLmhZqYA2OO7gN5hQgDoptmaBGykG7Nq?=
 =?iso-8859-1?Q?lI4M+NFyJT2XjvIoZt2El9EdCjldmSThXjVUdg/S+2DKz4V0hKeiGSfQeq?=
 =?iso-8859-1?Q?Q1+tCaihYgoIMSQqWFyW3IynS6eCSic1+pmKIQPk7ew99bJNbfYhCFrdta?=
 =?iso-8859-1?Q?cc8x3NVE/YHxvAexyA9ND2lOLMCaQjzMZaC3z3YtD7O0jjBYcoUpZRJobc?=
 =?iso-8859-1?Q?UgRYs5Sph10jk3s1955QbZd050XyGiZ+u2inLOoNHr+Z9r2QnZX+ntSRLb?=
 =?iso-8859-1?Q?SBl797NmVixpK8ILtRJXxwSdEnDQdmI0KqRjmaRld1HkKt2RTCjICjQWHy?=
 =?iso-8859-1?Q?UooBUs5QkI+JL9KxHp+eef3+1ej0NnkzoYqdc0StGvakXROsr8auk9nEGg?=
 =?iso-8859-1?Q?74Ami63bb6EGlAOcD3Hj2BcQZw5jrxO4uhbwtYK+yv5aYiBWWtDfSv15xh?=
 =?iso-8859-1?Q?c9jBu+I2Tz4xaEMduWRACOyDTjkYKrVuW8bHahwWS174dPuPM6BUG7jzF+?=
 =?iso-8859-1?Q?apGpYTSiEbM0wRiaTagYRe4b+Geu9oe309bwlnMRr8PwTmggeOIBJy7Ena?=
 =?iso-8859-1?Q?QJ2VFR5ho2RKjlyLOz0Aksm3ivcMwOqbKXf+WeOIxlSMu40XvxELAlmhKH?=
 =?iso-8859-1?Q?AVVz9HPPqN3UeY/LjG5L6tpjq4lYFwmGq2Oz/3F/u0OnC63kNoTZUqF0Fw?=
 =?iso-8859-1?Q?VIYDy8NjXQh1h3RC0xnkCu/KCdPVV7sOGdnP3RZIU7zRVt67diVY/PeUeU?=
 =?iso-8859-1?Q?ptgmuxdAKOeU70Q+9eDy3Ta9DN7PrV5olj2Ic9tczZD2v3NFlO26ME5M5s?=
 =?iso-8859-1?Q?o4+T6OjnM593GfOUzhHB2zLLB3Pq12tvFONuKXI17wmsTrwQWsmHObfxhh?=
 =?iso-8859-1?Q?7JZtxhomrrrApPhC2MC7qlO/H3B9M2kNrrA2OJZF54VIfDYMPV5WE1wWzv?=
 =?iso-8859-1?Q?qwPaz8IYbR5SFdNwszmqLDbpoR6q2+S+mTY6iFYYB7pvd8gwx+LO2TdVOL?=
 =?iso-8859-1?Q?I+Reabsenpg2KXgbpPNKoWuu3L+RwF1k/rjuhWS1HozfBQJygt/w8QLIuV?=
 =?iso-8859-1?Q?dENOx1ldaIrPpfUpaiAS4op8wzSMAZCnL7210OYgwlivNS7kQWbi5kDGWr?=
 =?iso-8859-1?Q?XzmzuZgUYF3OU4NqOR3IrJ4O/IS6httf7648DpPgBoy6uSxyKxblWz1kEa?=
 =?iso-8859-1?Q?IhpeMHMrJiMLsT1XB7aEDgpZwzaXps9V9jHVmMPMumkSVnI8SaDVPTlCY2?=
 =?iso-8859-1?Q?f7qnSPn3IQ=3D=3D?=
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
	A7jEQNRW0MmIgdzXZ7s2k6J0BrsUakjUjeJ5CmIVNQxW2VPOSLYzNPH7uy/CXsiVLm4JcAhjXbaioSZHBgzU96KxupBa8Gb+xxq2+w474Vt6S2q/VlNST+vAsEGxIWCnpvf9o3BLoNr6/yRzZTtWukWyJJagW4Rfjs9dpcLyJmRRoYML7X2pYMl0pfbZ0TEgdO9JJGLOgYTvwcQWNJcRgxPoQoSv5LM8b6XaNCztlWMRBYHvAL2LDmgtS9K23YPDDt2c/QgqiYQ0CvD75+GJPigy58EmefsWbTuS8h0/p7f4ADrw0ZgulqsLx9iNtalDQ7u3ZZXJMYM2PcPiv19etA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f9d4185-ea99-4ceb-04ae-08df5d5a243d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:24.5239
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mSa3ORaRHcEivxul+o6zVn9KwvDtGDq2BmCCy3GUKElaxha5FxApDiMtvPna3KkSvLMTxnTIqHLRQti6r9ZIng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634588-nP7z-cbVqIVy
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634588;nP7z-cbVqIVy;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:14 +0000, sashiko-bot@kernel.org wrote:

> > +           if (top !=3D chan->live_top)
> > +                   chan->stall_shift =3D 0;
> > +           chan->live_top =3D top;
> > +           memcpy(chan->seen_srcs, srcs, sizeof(chan->seen_srcs));
> > +           chan->seen_valid =3D true;
> > +           chan->table_pending =3D false;
>
> [Severity: Medium]
> Should sit9531x_prio_table_commit() also clear chan->reselect_armed here?
>
> sit9531x_reselect_arm() sets chan->reselect_armed at probe and resume, an=
d
> sit9531x_reselect() returns early without clearing it while chan->prio_ma=
sk
> is empty (or the PLL is in free-run or inactive).  When userspace later a=
dds
> a live source, sit9531x_prio_table_commit() latches the table and starts
> acquisition, but leaves chan->reselect_armed set.
>
> On the next poll tick while chan->ho_freeze is still set, sit9531x_resele=
ct()
> commits the already-latched table a second time, forcing another 10-12 ms
> holdover and restarting acquisition.

Fixed in v19: a latch disarms the re-select.

> >     }
> > +
> > +   sit9531x_ref_pll_mask_rebuild(sitdev);
> > +
> > +   return answered;
> >  }
>
> [Severity: Medium]
> Can sit9531x_input_off_retry() power down a claimed input receiver here
> because it runs before sit9531x_ref_pll_mask_rebuild()?
>
> If sit9531x_input_disable() fails over I2C after the last PLL drops an in=
put,
> ref->off_pending stays set with ref->pll_mask zero.  If the chip then rel=
oads
> its profile across suspend and sit9531x_resume() fails to read a PLL's st=
ate,
> ref->pll_mask remains zero until the poll runs.
>
> On that poll, sit9531x_input_off_retry() gates off the receiver before
> sit9531x_chan_state_fetch() and sit9531x_ref_pll_mask_rebuild() observe t=
he
> reloaded claim, leaving the input powered down until userspace sets it to
> DPLL_PIN_STATE_SELECTABLE.  Calling sit9531x_input_off_retry() after
> sit9531x_ref_pll_mask_rebuild(), as sit9531x_dev_stop() does, avoids acti=
ng
> on stale claims.

Fixed in v19: the receiver retry runs after the claims are rebuilt, and
not while a table is stale.

> > +{
> > +   if (!chan->prio_mask && !chan->ho_valid)
> > +           return DPLL_LOCK_STATUS_UNLOCKED;
> > +
> > +   return DPLL_LOCK_STATUS_HOLDOVER;
> > +}
>
> [Severity: Medium]
> Should sit9531x_dpll_frozen_status() check !chan->manual_input before tes=
ting
> !chan->prio_mask?
>
> A manual-select PLL does not use its priority table, and the rest of the
> driver ignores chan->prio_mask when chan->manual_input is set.  Without t=
hat
> check, a manual-select PLL in holdover freeze with !chan->ho_valid report=
s
> DPLL_LOCK_STATUS_UNLOCKED instead of DPLL_LOCK_STATUS_HOLDOVER if its unu=
sed
> priority table happens to be empty.

Fixed in v19: the table of a PLL in manual mode is not used for the
status.

> > +                   int off_rc =3D sit9531x_input_disable(sitdev, dpin-=
>id);
> > +
> > +                   if (off_rc && !rc)
> > +                           rc =3D off_rc;
> > +           }
> > +           break;
>
> [Severity: Medium]
> Can operations on a stale N-lane pin power down a shared differential
> receiver after suspend/resume?
>
> When an input pair is single-ended at probe, both P-lane and N-lane pins =
are
> registered.  If the pair switches to SIT9531X_MODE_DE across suspend,
> sit9531x_resume() updates sig_mode on both lanes while leaving the N-lane=
 pin
> registered, and sit9531x_ref_pll_mask_rebuild() tracks all claims on the
> P-lane entry ref[2k].pll_mask, leaving ref[2k + 1].pll_mask zero.
>
> Setting that N-lane pin to DPLL_PIN_STATE_DISCONNECTED canonicalizes hw_s=
rc
> to remove the P-lane entry from the target PLL's table, then checks
> ref[2k + 1].pll_mask (always zero) and calls sit9531x_input_disable(), wh=
ich
> writes the differential force/state registers and powers off the shared
> receiver while other PLLs still use it.
>
> In addition, sit9531x_input_off_retry() will likewise disable the shared
> differential receiver when ref[2k + 1].off_pending is set, and
> sit9531x_dpll_selection_state_get() tests the uncanonicalized N-lane bit =
in
> chan->prio_mask, disagreeing with state_on_dpll_set().

Fixed in v19: an N-lane pin whose pair is now differential refuses
requests.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
