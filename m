Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169121;
	b=tPcxtDK0ZabQJtjDTwNHbE9+cZGsCHUatIBqvAkErUSOk8i900E+2lzfxKE6pIEfU4vW
	 tWlqyfqioQ1HoFKpCi79outVHUcKlNqakQXdRSgKrCaQAnN1VYJ6Ogi6Ju4pscwbGu1Lf
	 l3+yuU3EBcQHeh4YrIVsbfKRDx9DOWknpWvGPQ+i8MjZYyDxh17Elbix+NCr79AROO2zf
	 nfAArevJd8PPGSTu7dAKetI//PitMXgzB2Ax/nK7S/c8FNETanMooBcY1mWDlpybCsYCD
	 nE6OLgwB8b93JrJVgPiS1rQIIjXMRq7h+nSoUQOo31YrP9gfv2pEDemO6k/UhbyqjWg==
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
	bh=1+/1nyReSdumfuLSWywTOd049sQ9TWoVIOIF9xbJkt0=;
	b=fxJ8tpeRE2CliEWQ3YCt5PY57JTD0byoTndW944uX9KDpF/tp1biL/DWAhBx+Wak16yL
	 TlcbmukOI6GuNk0dD4rexD9YmucxAlqy3Y45V7foyt8XsoicRnkJhUWUWA9nahraseteF
	 R/8r3IwyEXO8tYtWypcTDBl9NyHQ7AXfWyxhq1RzFR/gMcmntRwTFZc4s5BnVD6DV1NZF
	 sIjX5FWdwOKZgcom/Q9/gSXD6xGXq0sVwbSQC9gjhU/4Mh15CA2S+9RSqi6RxN754A1wX
	 vI+qrANpDXPJOIZZUQPFrvYor96j1OlfoFXoC/bg72W/HnZEDetIhwIm4O5Jn59DqwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=GyPEJWvw;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=vSAUKfaM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D08606A32A
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D08606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=GyPEJWvw;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=vSAUKfaM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=1+/1nyReSdumfuLSWywTOd049sQ9TWoVIOIF9xbJkt0=;
 b=GyPEJWvwY/DugJe+9LGQufCo/Iz1NH8TFLdNeS+ELIjeQ1/LedbcL9UdmAdOl1XAr1GG8qG8x+6R/XXITdJhqlE/7qbnb2thVwohleI96Cadb8ltYkFQMPWAn8k2VRHOXKUWYQUkxJshOk7ipvcqZPTbfN4T/Do37PpkwnpeOx7HiAMYkjnWZ6MS+zizq6vLlRoAOxXZnnqgyozJfRcacUPZ4O8JBOILo8y+qKAuzEU020shCb1M4ee6rshJpvQ2Z+9aUsyaOk43tWIUI7DzhGZq5Cty73PNVjd/evLPpHZt1RWGOfefnHq852iL9AMvOGRo5u9D83EvOQq+0nxyYg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020128.outbound.protection.outlook.com [52.101.201.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id DE02E1C0075
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:51:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WPb+Qq9peG5zwO+1f7CA1Bgk8i+lkV8qh5SgA837OQP0cvUROwdXC1tZ8KjCCAy5+OFMa3bKbIm1pHCx+tWDwdAX687FQDetdAXt4+OAroJgeo9AfCeTaLjC80p0okAPKZAw+PU9kQRchmYTC6YzZHGJLCYut6JFRzX9zYUzicPUxY971RxnIDV0AAQsINE5cor4N9HrpgQy4LZBU28wg376UaoO9ETosZUmXKoRRQaHwbm2Le478CktTaSv94giV6Cs7KFq+akWxMPkYNmzNMsPd2svUhHsxfaTIyZFS9zzctCNiBAWCCNCGOl8nRqaPoBLRkwUXXtfUq79rbBURA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1+/1nyReSdumfuLSWywTOd049sQ9TWoVIOIF9xbJkt0=;
 b=wp7bsCf8X0NZ0DByu62Rgy6Lgxb2BE0k77geBdJB2q7Mxmbq/AhWfNQHullY4aD2n+jcuXzgpxnpMQqOrtyzMBvsuerXheS+tL31Dl1upBaC6FY9JfD2agyDQNtZVmnWn3Kk5GalTmQGRhuWtml2GVWOAYAkfDEJ/SlYr7ExVsQtG/JbANyzuM7NIVSiv+5ADzq0wEXThzWilcHVfptRtO0UnY4NELFC0JiosgEb19p6h4CroGIvqqmiQVqKDGfNveaLGhkcCiNfrF7WVio6DmzPbtUwzur/5ghvvJcFyr+hilQIXwMnXXeGfpLBdpNtSFFbNBGmeLSlhyJz/c5z0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1+/1nyReSdumfuLSWywTOd049sQ9TWoVIOIF9xbJkt0=;
 b=vSAUKfaM0pZ18S/oPZDFPR34/QsUKooDoRqhoKJ74uqCXCV4iweomTTg4AF7wp84kgVnhLVuhGmVHiHyPGVVrrE5BFhmTi5ladOfjbZFHgh+JHRcHHZciWJ2O7tq4mRzYj3Ac39tRiSMrBhBQrUKCgaOhqxanzpRd7imCFwjxrL3u6gdLX4n5LXn7hA7mC0RWfvduXxjos8VJlqhteEHuhE7cj3wZKqttffKFLXn5C8lSXU6ek4LvUBQK3BGTUOF79F7z1iLRFqx9r+RTWSopSErXLcndJKvFIX+nytuCpy9B3F/u4Yf9jgdj/5OVsm1s5qcRKWrqmP9nDj27VMpZQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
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
Subject: Re: [PATCH net-next v16 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Topic: [PATCH net-next v16 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Index: AQHdeHlr3Ba+l0kzNk2KIePxs/B97bc3lFwAgBFYiIA=
Date: Tue, 1 Dec 2026 23:51:51 +0000
Message-ID: <20261201235150.96443-2-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-7-arouhi@sitime.com> <sashiko-outbox-226322@kernel.org>
In-Reply-To: <sashiko-outbox-226322@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: b0770da5-5ece-49a2-38f4-08df5006123b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|4143699003;
x-microsoft-antispam-message-info:
 lfhZCzyuycQWTwr3ATYHz+quGwGMRQEMr/zeVIU17DYutbLq/t5Z7/x4wIH5Bsv6w0AQSqMXmM79LyBwOkr/SfvwHhZ8MDs2HWH0L7u3kXtpx4PRYxrzq8ZGx9wBxPHfc8DGtoEPQheRnsJQVgCt/P780STYfPuEQK/vraguloP9u+edNuKvp8kvt/59X/JDHD+QrEjEydkj6jtVG1FA/KVmkoNDDu+od6vj+rdOA6YXqU7/NKfkR3RY/my2BplvvOR9f9/flHQhu/oyaigUSgUNtCx9QHbMqXKbmjWLCwiaQ5ff46v2NCqtOCxJyYAzEy6qmjG3P2Ld5J10t/TMmF0FwTnE/1StyfFvaJlOZVEAeXAP+J2Hci7NP/vBXilK4nr6RASdIHxHvLNH4FbVJiygAZW/dq7TKCr8q7z81QJdz97pZ71c0rh+LmPDSJaPJjQyPckci36RaR/DzXbTdQRm/AKRD3s6f7NibI6AoBbD5WwAqVo4uplOcW4E5CEe9gedEePuJX/04p0v5ynz0d9ZORpbuxCSu1Q5Ztzir4p4pPvBEl8hDlgfRZrQk6rsmCk4o9VbMAKVQ62gJZx6tfzUazL63GVprS3zdIY/luDj2pHhsPfUG83XFU4nQ4h/xkHMDxg5znpbSv7pU5m/3djlJ1o9WfkdtI6y05ehzH8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?2IJEr+HMd8P0z7FymMWon8PYMwhNXkQN5VgNJfFXkZUJSHJeHUpL7LYdy5?=
 =?iso-8859-1?Q?dYB6Fl/EoiDguKhAcdWS0h+3e3CIh8xCIIusE9kX6R5RzUb0WD8hMrvu98?=
 =?iso-8859-1?Q?IYn+HDCSG5yxeiSZX87eIj92DAG+X6EMckOK3vbcdcty8MR2P7/lcOKuAh?=
 =?iso-8859-1?Q?uWml4zuWBpISQZFUj4fLAr5N+ZlBuq1Wzk4FH/XAR90/JZkdl9FVnSigNH?=
 =?iso-8859-1?Q?J3gEnMYTiuOzC2t8l/WDxiXcQHBSu601kukzYQoPgc/lxzTucWP0ojJqRC?=
 =?iso-8859-1?Q?3wdAIEkqa0nLLSULNtJjd9fj6dprDWWYwMpsA56p4lZ2kITBRzJqemA/nJ?=
 =?iso-8859-1?Q?E4Hsuh7CXoQuWczQs9XEZ568JorOLviqJ2yGjc4dTIhTGcdJNBmJ/xUdrd?=
 =?iso-8859-1?Q?LzS7juXEvpSusJ0LQ/NH2f+FIxYI/JRHtG0C+9kHY8Jsj8aa50Xucrr/7g?=
 =?iso-8859-1?Q?axAV/tEoWZG5zOJA6+3cexuUJDg5B6wLU6LcUahdF2j18dWoOgYuiGxF3Y?=
 =?iso-8859-1?Q?mNA6NHDrT4wa6fs6DATnSqVCz6H/fOVwKH0daB7EpycefRJ4LHrVpVD/Iw?=
 =?iso-8859-1?Q?8bMbK0f7uNy+cdzJr6zFMnYc35MGDMVYgn/7khaUSorZfp701cqLQHg95n?=
 =?iso-8859-1?Q?hGGrRoVz+L8+pPe0/yj3XtQG/QInjpL8Cq84DzO17QP/U1mIdSba2iwxGw?=
 =?iso-8859-1?Q?zgS3HM4U3u9Xz6ddbd9nCwUXIzn6uznmiQ/WtZKk2SjFtC1ypYCwzJ8OTR?=
 =?iso-8859-1?Q?WR9mT6Qd+LW76kokzcS/qf+OspeNAWuDL6cz7/gVhYjuHl2Bkq6WaCKmyB?=
 =?iso-8859-1?Q?JViWDFxlKNJEBA6GgZGo8R5Hj+q0mwjFDOhqt7xro6l++1Qf/Artn3wzpm?=
 =?iso-8859-1?Q?uheg9ocNqkkSDLudIKwHf5lDmv+uzbmAhI5PXCSuKsYCe1sosWxrlHY5Fr?=
 =?iso-8859-1?Q?egwJcrwXho57rSH1V8PAqsSoqdDfQu9dufS2wWTbkHELOW5IADCxdT9iY4?=
 =?iso-8859-1?Q?3QCtnANcBjjRzBkqQecA0RCmgMmE5f01aJnoihOdT/gyEezK57rv49Aa6T?=
 =?iso-8859-1?Q?cPgw2JvC+9cRSjZr2VZOD5TVSEUIgtBJQCjx0XRMYOIJnHOuiW9dkDa4FN?=
 =?iso-8859-1?Q?tKeIi/clAbSrp1vPvLXwNFMulb91OhsJNLQjYOYDUdU/ZQaT+QeDkKYCXw?=
 =?iso-8859-1?Q?ChnRWHLFJr6/aiXXWeUvEpcAXyEY+ccb8e25TmasTdswmFR0u9ZoEyHTvB?=
 =?iso-8859-1?Q?ZUjy6i++ycOAszm4YNlX154tp/LX89fcKfPTcRrBgtMXOSgnm0cyKoNJPl?=
 =?iso-8859-1?Q?lI9E8iwdmhMA7y9a+D17W8jAhRBoEs+AfwmxvU3uUUWcVZ05VMTPIilHNe?=
 =?iso-8859-1?Q?f+ksl8tx2jE8V5WY9QSVQLW5cR+65yhf7A9iTc5ek2WE0emV5vYpzdqlEc?=
 =?iso-8859-1?Q?WbC/IoswRQpvqvRMnuVftR40iRRI/8405tgL3ELAt168bseKfgVOd5lvLy?=
 =?iso-8859-1?Q?CCNjc6wr1G7V1SfSN+f/OsSoyKxoOSgBhdihd0XmW4mUMzE9WZPBPSdI3s?=
 =?iso-8859-1?Q?vEiWJhHr06ux+V6UNpVF8io3YNNHpOT4tmHp55OpvgBf+5PpnVivKyhySn?=
 =?iso-8859-1?Q?LQSiwuHWwL889ewMXgx5qPZuvWbveHI5fZucp1yyGWHyCaSLCXafAC3EGl?=
 =?iso-8859-1?Q?BoEgWE7qnv1BBQ2Q+hoifgG247Xhf381zVl6xdG/Bl9to627T0rtMGGh5b?=
 =?iso-8859-1?Q?s+ofiNWsyf6sve6P3c0CFGwDi7F3LzrAmhRj9w2J0nNhUx?=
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
	F3XoAGpH234Ef2IjoVvTyUoikiIjJLclZAyeOZF7HJu6I0D8I5sCblY1B5lymmGEmAj+eZp3OzO+cmc6PWYm8VcVUq2D2AX4FFVCUj5m2IyVlZLUAi2IeZQvcic8570lZkCrRFRCxnnMIGHKjdfWEnYzqnAv2X3XtkfIK2GdXduUpyOqlppV8j/P6ySK9BuQcItEDUVYnncVKWTlZgZVw+1winMQURF0BoDKmYsR2a7Z+PbXx9zoM7OGL5rTJqVbRZkwBySyAwL+JVANAAxKBxjqz3oUQypQA3mL5Fd12vlv5LMo3GL3k0WnGZBGyu9d+MgtHRnXVuEHGaEy0rAT2A==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0770da5-5ece-49a2-38f4-08df5006123b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:51.5008
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aXXxQCrYpO2AeLsgaRvnnMDi4lvtcT5soy8671majY4UboYWTcurdV3Qe1RjMv2p/I5sE50vfeKXZlTL7zOfpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169114-QfrCzNK_0PNA
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169114;QfrCzNK_0PNA;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:28 +0000, sashiko-bot@kernel.org wrote:

> > +
> > +   sitdev->irq_ack_fails =3D 0;
> > +
> > +   kthread_mod_delayed_work(sitdev->kworker, &sitdev->work, 0);
> > +   return IRQ_HANDLED;
> > +}
>
> [Severity: Medium]
> As reported by Jakub Kicinski on v15 [1], can sit9531x_irq_thread_fn()
> trigger a level-triggered interrupt storm if the device profile routes a
> sticky latch outside the eight registers cleared by
> sit9531x_clear_notifications() to INTRB?
>
> The driver does not program the INTRB mask registers, and
> sit9531x_eeprom_state_report() reads the sticky SIT9531X_REG_EEPROM_NOTIF
> register at probe and leaves its bits set.  If an unmonitored latch like
> SIT9531X_REG_EEPROM_NOTIF drives INTRB low, sit9531x_clear_notifications(=
)
> succeeds without deasserting the line and sit9531x_irq_thread_fn() return=
s
> IRQ_HANDLED on every pass, preventing the spurious-IRQ detector from step=
ing
> in while firing continuous I2C transactions.

In v17 the handler and the poll read every documented notification
latch, EEPROM_NOTIF and NOTIFY_5 included, and write back only the bits
found set. An interrupt with no latch set returns IRQ_NONE, so the
core's spurious-interrupt detection can disable a line another source
holds low.

> > +   } else {
> > +           *status =3D DPLL_LOCK_STATUS_UNLOCKED;
> > +   }
> > +
> > +   if (status_error && chan->inner_lol)
> > +           *status_error =3D DPLL_LOCK_STATUS_ERROR_UNDEFINED;
>
> [Severity: Medium]
> Should setting *status_error =3D DPLL_LOCK_STATUS_ERROR_UNDEFINED for
> chan->inner_lol move inside the else if (chan->inner_lol) branch?
>
> Because it sits after the if/else-if chain, an unused PLL (!chan->active)
> whose inner_lol bit is set still reports DPLL_LOCK_STATUS_ERROR_UNDEFINED
> alongside DPLL_LOCK_STATUS_UNLOCKED, and sit9531x_dpll_changes_check() wi=
ll
> emit change notifications if inner_lol toggles on an inactive PLL.
>
> [1] https://lore.kernel.org/r/20261117021814.2220156-1-kuba@kernel.org

Agreed. In v17 the lock error is set only for an active PLL with inner
loss of lock; an unused PLL reports UNLOCKED with no error and sends no
notification.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
