Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169124;
	b=Cxau5wfXnO5FHqSZB3xHKPruGd75vd4JDHqRRIZE52vaciI44OyNZlkZ8rroy2Nw84YD
	 Td8flBgUhwMIVi9ugepIU1ROlAt87a3RqhSV1vzLqsY/d7wtYISItG1KV0rTReoLqwvEf
	 hqv61iy75TZ65WJ2PgUgDf7+MwZBhgVnpNMPMIPxU1V+J0S6g5ZIyuqt2b78MmDTZhaBx
	 HQZVjMPXdQO+4aRjWEPMiyL07ulzNMf5K+7BYawe18/m0px94x7xwqZbIiZLm12fBkLxz
	 yDydgGuc227UWIByUYUr0V2Zy7yM7FwuZsB0T62IL4rtqHy9SZDavBkBN5OFGfwLD8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169124;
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
	bh=Wdr1cd9nvLlPmqEFU2KpZoUY1OLZvV83ZI/6RCc9r+k=;
	b=IR3LyeY4zNvNHorHIBrPWs/l/8r2hmRSCOMuSsdJU2hSo6Bhgtci4WkRolQJzl09/7Td
	 zLO7v/vx9YqxHpFAVpfZTNVDCMk7BTVmuaMYO2CopC/reU1oC9RVHANLDm2AWNBPdjZKX
	 xcbPwd0bET01M97ouGsgn0T6WOCkCAnfAnK6CBb9iSqvXwaUqmL69sAZDGKj82A3LwtJC
	 zgdKrE2Um6YofpERck8bXjV1iM4Lwbvrq5iN6piqrUkcBW3S2V+KqRq2xvsuI5bCyagn7
	 bXllcUijhJ9oQANFMP85zA1JCpDQ+gvHUg6hyw++bN1x1FF4cbUeL+nT5RxI3niyAjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=JQmAhKr+;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=YcZM3zM6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F28606B49B
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F28606B49B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=JQmAhKr+;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=YcZM3zM6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=Wdr1cd9nvLlPmqEFU2KpZoUY1OLZvV83ZI/6RCc9r+k=;
 b=JQmAhKr+nDWcP9mZpPQlb/ZNe/BhPjb5oMZCLWWb+NSj53o5GDJzilhqc15XHPAGftL4/yUJysWwXMAZlOPcQSNeNli9hP4IUGvxoYKVMfCD0ZAvPD7pSacRFwyYuFnx6bfCnSx/nCow4pplHQwBmYCvmjUkmEH6NW0nXChFYiUojZJLiM9h1kFkRNd1ai4pXRAzMCfA7Zki14e7O27FLU5BdUIPYuUE/+O5QIj+6ByZW76rHlYnjHZj7QQvv8gjbvZy3YCgr9GIH8GoEfkcgtGUZjX5xaCzC3Cv9j57hPwFTukxz15hP1x3pCiZlK11/iyvNJ6rnoMrZ6an9Qrh6g==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020129.outbound.protection.outlook.com [52.101.201.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 12AE1AC0068
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:51:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZHFCK24DXsdPykCR2JjSmrzKMbaJploK7TCS3cV0Nskr3W/xp/vjkBcZcWwZXprW0X36pNV47efz6hRMl4MfyU10Rclb6brhX6UJR7VHNXtrMsj1VwS5GR1ZF5o2CWQRumBg1NPasuXDNmahWnEC+RJ0HFW9G/Jn7J2MTdyR7OSwMrhILUxInPzNyzLRfW5JXjmAePgULK3+04EqPq3Sfy5x1G+U3usESzZJLFG1asxXsUJ4GmJ5ajCrgrZJZKXNGolib2j2BepAED+kXOqjmQd1JVKlj2ywancvs/4jh/L6ALu/SfPGLKax1Q1krzhXhOaFmTmxpatrcoF5Qo4Mig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wdr1cd9nvLlPmqEFU2KpZoUY1OLZvV83ZI/6RCc9r+k=;
 b=cgNmG4vEMKzXlR/2VDbmwq3IEEfZqXi3FreIQhNM4TCyeeEvkY+g/ON6T12h4alzhtfUGfzRWZJQg9oBswRH+3BJMbtW+9NTyR1SwJ+KlBBW0vPQmP2k+lEfG8D03mr1SFtD3/M1O3v1HNqSM2zv7kkz9bR0boIKVb1fDkrfTwBkWL8ZwC0ANeX5eW6+bm9KDu1St1npZy0uS6DBMdes5i+a3ETxY/mdIcnW+nInxiNpgMc/2dLQ3SD1A8SHCgGYY6anjFly5GiEHtcIaq76M6sO3Jpg7BZ1TANS0f1d9fJYswejbH9sL4FFNGNRaismqzSyGe4U2zr8LMpLFRtDfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wdr1cd9nvLlPmqEFU2KpZoUY1OLZvV83ZI/6RCc9r+k=;
 b=YcZM3zM6/WU6Tp6RMpSEnWaGyiIqUTDLnTpyh3oQ80BunLj80wxtpuru93gyPXIV9OiKPEsQXchzRBbdLjZhY7GPKJxwjuSy1Qajk0wuI8v48/A7RJhSPdG4/vaOjFl+tzISfOsDoPDqZathCQNPwd59QZ5qiPo45EUkGia8Re7/pyiV1k2XbH5jJLW619/1QRJ99wq7zmTcd4yMtwNyHsDZpQqC6kmgK4oJCSzoe8PVQJWbV1RMTC9s0rYfhHLLt/ey7Jh/3eShpAuAbvh4tXFhI6m6h0V6/FJ5aGHZWaTZ3fzXGgCQ/isuUrg+o8jQC0R9P//z6HTAJcJZvcYecA==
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
Subject: Re: [PATCH net-next v16 11/13] dpll: sit9531x: add support to adjust
 output phase
Thread-Topic: [PATCH net-next v16 11/13] dpll: sit9531x: add support to adjust
 output phase
Thread-Index: AQHdeHltNDYF/lQ9BUayh2rDWAJ1sbc3lGKAgBFYh4A=
Date: Tue, 1 Dec 2026 23:51:53 +0000
Message-ID: <20261201235150.96443-6-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-12-arouhi@sitime.com>
 <sashiko-outbox-226327@kernel.org>
In-Reply-To: <sashiko-outbox-226327@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: 9ed85420-562e-4148-1ed2-08df5006138d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|4143699003|13003099007|3023799007;
x-microsoft-antispam-message-info:
 kxfpa3yRp7GkKkjIoTodYLu3cYwdaS+2zj6dYTeIzMuYi8uqo5MsHMaQyw0lQ+489qi4q2xV8+SsCiuC+mxUk9szQCCoiIFIkt49zo9oQuvDpwhKKytXTZfMmvTKptwwVG4BCjK9jz5joMfrM6tjz4Vo8Dqg3w6iOkTNfbTjM6xjzyfuXLD3sWtR0okZpVA0gGxlquE6FyUuP1Sh4S9DNqn1qNbrETinKdWXu3YWzxcJdDsDXEH1jXAXh465edcuEv9wLTs9XQK1ihqEUqVaBDj9uJP8QEGTydpO/uYVzdJY90cCC+jPCF+Z6+QqTvRKlQLElycDJcpMTL7xRcyohmrgMbKlx9jdbOYT3d566iVCF1O7dx2ONP9zDilJBOLKOk2kmRKpCe+3BWazhld4DG/2JJ2Bgjt1gLUaCxvJyZ8pCkg5ArCnUq6oZR9GejpsbktGqO/1CYpVVlkWtfbv0oGiuRRRlZB5iEKD+qgAxDhZR6o/+JNe8qoUR/vqSZxjKTLtNdFfB/u9V/N/UiYZDjLKm1y1k/X6Nv8eNsCxVd4hd2mznNQjzO5oQ7WLf38Ud3VDi4D+gp6uwHaNzTGFIs1JNYbVmpk5RjEMIUQsK612wBVbUxxhGmXShd7zKLs33NXlwJCoPXgScCmFfHIK+GY6hRLCxk9IcGcdw8NW9Cg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(4143699003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?xl0YYdp+pbylcq04LdHyhxHOfTEkNeF6wRIM9pH7CeQr8kZhKpA7D9Blyl?=
 =?iso-8859-1?Q?yPBhrw97X9xLzIddT3I+sDcJqH4GRDL4GWawv4Akl61hMfMMXuICH/NKdL?=
 =?iso-8859-1?Q?69+uBM6yva+wMTa+9w9UsxyObiBdniVd3uBxWm6YGGys04u6+QTJcW/chm?=
 =?iso-8859-1?Q?bHWdd539J1/nQ/JWXHVMO9nmcJ0do/0ktFd/qPFQzqg9nZfP3oKq5mFksR?=
 =?iso-8859-1?Q?gqm5eFqlSbv+pRXBsd6OM1krdESgfk296qrAIyv9hSOj1Xlt+FdblGj7Xn?=
 =?iso-8859-1?Q?xHC/5sRfEi4Zu+157Auix4MZdg5mQNvDJ4uXLk9IA5mU5BZ5LGLbk5R589?=
 =?iso-8859-1?Q?V/rXAkfC2Xen6k2RRlzv5pNBE/rCDA3IDJv/4/uq79KgvIGlFjM0AYzkmv?=
 =?iso-8859-1?Q?TdVtsulnVLk5xRitJfm2KI21M+tfBYC+mwLBpewFXh3ssClEG8LD0ExtdY?=
 =?iso-8859-1?Q?tOjcoB2/FPyI0lxtSGnpoPRbJXtKIjgw+wPQwlBmLNC26iitKyIj2QGoCB?=
 =?iso-8859-1?Q?t7VN4liYDM3MuzW2YmqAYgkNws2N19HLjPGDT18B/ZkC6cNj4nJzAs5VbY?=
 =?iso-8859-1?Q?jF/CDzVp1wM8GKN0JDt/JDF/VY7jivb0l72BiLFkE3EsgG4YJS4ju18Gfu?=
 =?iso-8859-1?Q?5buvK9jgtP8xumTTpcMb/sV3pZaGoP/PWTshq8cxpwiVehBMKB5sPHU/U7?=
 =?iso-8859-1?Q?OU9NGgPqvcALtwf38WP6TvDHYZ9Ij4BubBNZ6x7eFnfs5x2YyO+JQeEmQK?=
 =?iso-8859-1?Q?p5Wz/+579dOcfaEa6BTBV/QD7Wbnj0osyRCG0frTrdiIl+vuVbifIrzHtY?=
 =?iso-8859-1?Q?4/+JQURa46EG2cfMuDpYvfEuuU4ObXxKM9ONF6K5qRviKPNZrnutKfLHhx?=
 =?iso-8859-1?Q?5+FqECrxG2CV1e0ChtHT3BbW5Elz9DdrncJea0oUcMJCRI5e90zmyj/CkS?=
 =?iso-8859-1?Q?lQSEMwPoLnUR/IafL+S9OXr9LmMKc23CS58byrTO/geGBEDd4FEZAjtNgI?=
 =?iso-8859-1?Q?1Yfl34UEz3gMNjP2x4qU/9+PtlRhrkGoerQ6R4eWnUAyZPZC0eLBRdA9pQ?=
 =?iso-8859-1?Q?SkVTt9vFRV76xy+RamLtKI7HuCtWvtqWryFxZB2sVK7aPJztWcH4KU6Ywr?=
 =?iso-8859-1?Q?P/D8hb1U1eRuGi+0wyho99EZs9hVScLHdNpT0JGpVh8xhDiqmy3gndd+/B?=
 =?iso-8859-1?Q?qxOhOtSJrScAP/CoAaVvwpNizKHFz6Tr7wJQIUU0ZP2AyocczEXjUD7HZV?=
 =?iso-8859-1?Q?GjhgmHw7hQBAqRzra16rpHxBpkTKoPRV+I7K/bx85Ip9hMO6j0MMXa8GGh?=
 =?iso-8859-1?Q?of8fWDrhK9yyhGLTGFFnVaRW8zABapuK9Dnb6/OWjPG3wHXgl2os3dz2bi?=
 =?iso-8859-1?Q?9pAot6XOu/ZD21u86i0diml+OVEMxEazByNvhYzsnsr3C6LozM/sbDlqEy?=
 =?iso-8859-1?Q?Q9d1EdkZx7vfK5Njxzv0hF5lOZZYxdYir4LY2dJzeWqnDT3b4Rk9nrIGk6?=
 =?iso-8859-1?Q?U01E0qONvc8V+Ofp+L7+Bg2u22Fabj99m1OkzcikpTN1M/axfmI4ZyreN/?=
 =?iso-8859-1?Q?4HizRFplOAMnxJrbaNpxbMF+eNhCnJHtovlbFQgE3vLSN42w40/DzU9/Sg?=
 =?iso-8859-1?Q?n5a3VyNejbXAD0+c0LCXJpS0IGHTjded7PzpNi8ZezxbbYGddaRoLWHFu+?=
 =?iso-8859-1?Q?03eWmsjb3Pe3OCZ4sA7EjMzMWdgd1+W7yM2y/oh8HJ6IOsOhVtFCsZAyfd?=
 =?iso-8859-1?Q?oAgQd2cexYg+8NuPDIWWN2y/YcaDhfRa26hOFBgDUJg60m?=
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
	X3smNZ5lAKpll1Gh22NV9jWIQt+70W3POOr8TmuvILkyjHa5/hEW0rRqfDorpSA9k5It1CzlANZnlN0Ija9HbbAdZMdMkjV0qJ1ecRU48XweMob1PrtdTtLDiwh7LmKbGVseGS+KP/7PXQjZWynldfBPDqx8YPWbjxg23851vJkL3bXOQYBFSg0fiZhgt0+NG33O6T+QCDFji54yDm4M3jltdbt/aXFlo/M9Y+4OBm5JgLqPZf7ZuxHY16NdhRMC6iP9E2j1hNljWmM0i7cAn9NjKa1Pj56JivmmnYVLjvuTYHRw+9UIn7fxJVU5sigHhIsyAKBai2io8CUDW8tmnA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ed85420-562e-4148-1ed2-08df5006138d
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:53.5550
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gikMIA6WZ4PtqI2D1p5IVFbz86mloUTyYOv/dtSL0EJTejHSux2SNnXrNUegdPvq5nw2JTIvij9FFw5Q0aaAeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169116-4owgywc46TVm
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169116;4owgywc46TVm;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:33 +0000, sashiko-bot@kernel.org wrote:

> > +out:
> > +   sitdev->chan[pll_idx].flush_pending =3D !fired;
> >
> >     return rc;
> >  }
>
> [Severity: Medium]
> As reported by Jakub Kicinski on v15 [1], if the write in
> sit9531x_phase_flush_undo() to restore SIT9531X_REG_GPIO_FUNC_CTRL1 fails=
,
> does sit9531x_phase_flush_undo() disarm the target PLL and re-arm the
> parked sibling PLLs while SIT9531X_DIVO_PHASE_TRIG is still asserted high=
?
>
> Because fired is already true, sitdev->chan[pll_idx].flush_pending is als=
o
> cleared, so when sit9531x_phase_flush_undo_retry() later writes
> SIT9531X_REG_GPIO_FUNC_CTRL1 low, the pulse can complete with the sibling
> PLLs armed instead of the target PLL and the target PLL's flush is not
> retried.

No. In v17 the flush is marked fired only after the falling edge is
written, and a failed restore of the trigger select returns before the
parked PLLs are armed again.

> > +           if (ps > t_out_ps - ps &&
> > +               t_out_ps - ps <=3D SIT9531X_OUT_PHASE_ADJ_MAX_PS) {
> > +                   *phase_ps =3D -(s64)(t_out_ps - ps);
> > +                   return 0;
> > +           }
> > +   }
>
> [Severity: Low]
> Can t_out_ps - ps underflow when sit9531x_get_fvco() returns an out-of-ba=
nd
> VCO frequency above SIT9531X_FVCO_HIGHBAND_MAX?
>
> sit9531x_get_fvco() only rejects fvco < SIT9531X_FVCO_LOWBAND_MIN and war=
ns
> without returning an error when fvco is above the PLL's VCO band.  If fvc=
o
> is high enough that t_out_ps is less than half of the 210 ps maximum fine
> delay (for example, divo =3D=3D 1 and fine =3D=3D 7 with fvco > 9.53 GHz)=
, a single
> ps -=3D t_out_ps leaves ps > t_out_ps, wrapping the unsigned subtraction
> t_out_ps - ps and returning an unfolded *phase_ps larger than the output
> period.

No longer. In v17 sit9531x_get_fvco() returns -ENODATA for a VCO outside
its band, so the fold runs only with Fvco at most 7.8125 GHz. With DIVO
1 the coarse count folds to zero and 210 ps of fine steps is under two
128 ps periods; with DIVO 2 or more the period is at least 256 ps,
longer than the fine range. One subtraction leaves ps below the period.

> > +                           out->phase_stale =3D true;
> > +                           chan->flush_pending =3D true;
> > +                   }
> > +                   return rc;
> > +           }
> > +   }
>
> [Severity: Medium]
> As reported by Jakub Kicinski on v15 [2], when arming out->retime_pending
> on error here (and in the `retime && landed` error branch of
> sit9531x_output_freq_set()), does leaving out->phase_adj at its previous
> value cause sit9531x_dpll_output_pin_phase_adjust_get() to report the old
> delay while a re-time to out->retime_ps is queued?
>
> Because sit9531x_dpll_output_pin_phase_adjust_get() skips
> sit9531x_output_phase_read() while out->retime_pending is set, userspace
> reads the old out->phase_adj; if userspace then requests that reported
> value before the next poll, dpll_pin_phase_adj_set() treats the request a=
s
> a no-op and sit9531x_retime_retry() overwrites the pin delay with
> out->retime_ps on the next poll tick.

In v17 the getter leaves the attribute out while a delay waits for its
update, and patch 1 lets the core pass a request through when the
current value is absent, so a request for the old delay reaches the
driver and replaces the pending one.

> > +   was =3D out->phase_adj;
> > +   if (!sit9531x_output_phase_adjust_set(sitdev, out_idx, out->retime_=
ps))
> > +           dev_info(sitdev->dev, "out%u: delay re-timed\n", out_idx);
> > +   if (out->phase_adj !=3D was || out->phase_stale)
> > +           out->ntf_pending =3D true;
> > +}
>
> [Severity: Medium]
> Does checking out->phase_stale without `!out->retime_pending` here (and i=
n
> sit9531x_dpll_output_pin_phase_adjust_set() and
> sit9531x_dpll_output_pin_frequency_set()) emit a pin change notification =
on
> every failed retry while a re-time is pending?
>
> Whenever out->retime_pending is set, out->phase_stale is also true.  If
> sit9531x_output_phase_adjust_set() fails during sit9531x_retime_retry(),
> out->phase_stale sets out->ntf_pending =3D true, and
> sit9531x_dpll_output_ntf_pending() skips hardware readback because
> out->retime_pending is true and returns true, sending a notification with
> unchanged attributes on every failed poll tick.
>
> [1] https://lore.kernel.org/r/20261117021822.2220376-1-kuba@kernel.org
> [2] https://lore.kernel.org/r/20261117021822.2220376-1-kuba@kernel.org

Yes. In v17 the retry asks for a notification only when retime_pending
clears and the getter has a value again. The two setters send one
notification for each failed request.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
