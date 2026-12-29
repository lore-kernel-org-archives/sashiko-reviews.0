Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515942;
	b=Drp8YRqLCVxpppSGkM+eIbY186NLv00jim4W4nC+BBmFp1O8LIABf4wCWOskl2TVcMee
	 7Fvo7Flje8e2/SF0/YaGg2JHvipBHwHh4jUVBVN4PBzmx+zrn63tcI13RcoSFs46Ykdg6
	 WlIY2JrPDum2yb45+M4MqEzrocOQQal8fHw7aw2m1s+wajB/aMqJ6Nqw07xx7vo3EzIsV
	 9sw0PvstKZkcGHfMYTrI4fWrQNrAl0cYt4qy1RNgq7K32f8W7+/zDdttoGrozZZJJuN4j
	 ZyqxGkuG/YaaRxLUr3joaq9MEFxl0/E7/xtaAfQkKqreL27fM43r+OfJcYM2Umn2QLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515942;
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
	bh=5h4fxNqmF1S1EnDq2cA/2nco+MaOFbsNIeObEPuW+rs=;
	b=BUabV33M3KnDdJGc08RUnODxpsYXTu/aY0/jQi7F4Nc0dBexy4qXBQR4ZSW4EhdTP12o
	 QlXv9t4PsRULGdxShAQ6B+9rcWn2GBQKPp+CLUwdCdc0t9k9KxcS0z3P7/TskclNOcjf7
	 +9bh7W4Csx7zfoIuZAe6GkByLS1GV4ZqmcVNEHRuvyESbQRPsyIBlV3AvB/BqI8w+xPsV
	 hK1f/evIjeXD5g0aLo2FzV6Q7of+CdFOxREBQl+nLKgMmnDfmxdm3VZ2YTm2NPhQ39MIf
	 XZeY5bdr6Bh3/ROY7YKxJ5x3DPXS+ZmHC7bp5HETX5PspFZ2lJRRBRP6IcbkahKwXfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pSz36hh1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.19
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010019.outbound.protection.outlook.com [52.101.201.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE9D606A330
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 03:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE9D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pSz36hh1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VShGZZGEEwP6UDX+tedoEY8p/jz1HTP8sAKUxelJhT+QDbsijdmFyFlmRXRqnxmblloC/1cwCZZZrdNOdS+SwBFW5e67CB4wjaRL24I586NMZXa93lUD/Si74FwdC2meQSLtpMRvyFv0oqyBqqowb++uo+CAnFiwqldtXuIeYb2Ir6cofrxwRaJLiLim644rH5QsN1G4iruKT79FKIKX/kRR5CL4JK408P1vcbRcLr6NtjIr4PxuKhIDjd4aYT0gNFwpso00TOP6g1Vh1Ca6hiEg+Zh2CTKM7EgNgEw+ggXftEA1jOrAJJHfltGXbznvOWuInJ5nWZa87bglPtTg2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5h4fxNqmF1S1EnDq2cA/2nco+MaOFbsNIeObEPuW+rs=;
 b=khM8pqoml5k6x0Dt0fvMDTzjqmGPgj/jCrRNm8YMoBRdmu9nQag2mqCBAGc7bNEPF5QT/oeWb6B7aQDbJEyMh4hUAuWDYMaXUNAzI+J10Wy+GCPooQ3uN4CbRhoAqGhlVU7tsSg7QZIPlRsdy3rOuUJmXXn3UOw8m+67xnm7CRnp2yTJJHyOzGKxeXCTLdvGcpNdCKn5MLf7IbI1rgUJUeSgoMjKm3nFnAb3+s6NcpLyQA8sDnFotCCsuzWbFs796QZTU+YwJzOMXEkNBGXy/YpnC9GIrMrMHGAYSuyaeJGhF3+AlEtm0Xf6EuHH8h8wJRKT9RwPSAL4EIHFuyevMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5h4fxNqmF1S1EnDq2cA/2nco+MaOFbsNIeObEPuW+rs=;
 b=pSz36hh1haI6Xy6TOJq430bFJGK9XeX6VJ+ZRM8KRNH9Dib3cf83B0g7obicCacD8fs4zJM4Lqx501RzfKnWfWJHAII486KvEQD8I7WPmrP193Fh7oqTxYV99QLhWzGtJznwAY7QOH15bCXuTxOK71TcGRFBtRLfTDJX5S50Mh0=
Received: from LV5PR12MB9828.namprd12.prod.outlook.com (2603:10b6:408:304::19)
 by LV0PR12MB999068.namprd12.prod.outlook.com (2603:10b6:408:32d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 03:45:39 +0000
Received: from LV5PR12MB9828.namprd12.prod.outlook.com
 ([fe80::f132:7e75:fd38:8685]) by LV5PR12MB9828.namprd12.prod.outlook.com
 ([fe80::f132:7e75:fd38:8685%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 03:45:39 +0000
From: "Datta, Shubhrajyoti" <shubhrajyoti.datta@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: RE: [PATCH v6 2/7] EDAC/versalnet: Add bounds validation in
 rpmsg_cb()
Thread-Topic: [PATCH v6 2/7] EDAC/versalnet: Add bounds validation in
 rpmsg_cb()
Thread-Index: AQHdlDzUQQ84dzO4yUuQOgt0DYfYCbdtYO6AgAYDkNA=
Date: Tue, 29 Dec 2026 03:45:38 +0000
Message-ID:
 <LV5PR12MB982815A9C7029436925208FA8121A@LV5PR12MB9828.namprd12.prod.outlook.com>
References: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
 <20261225065339.317471-3-shubhrajyoti.datta@amd.com>
 <sashiko-outbox-288012@kernel.org>
In-Reply-To: <sashiko-outbox-288012@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-29T03:41:27.0000000Z;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General
 v26;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR12MB9828:EE_|LV0PR12MB999068:EE_
x-ms-office365-filtering-correlation-id: 36a8819c-9bee-4b4a-a241-08df655e345f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|261223233116899003|1800799024|11063799006|56012099006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261022075727099003|261022113327099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 5Wh1t8qmQEfIqpwQ03a+CSITO1Jo/lspIFsUNC6ayNsxsY6cMm+dQQlTy1nCu8uaDsl3Oxt/CaxgYRfPnXUqwvavgYjZ29l89/4rYSbz+nD2b02S0ZzUQpFyNoiutcl4/xBUB0I2I3D3I4/ALjAEr2Rs6w17243QNQpx1xHAZN5R3vYculanZfE87tMVI7VJsOK7la91DYrncMnuxApCrPa7b8RO77Ewh3fBBeDU9FmzdO83J+g7beSjnAMRphL0STJaGSvAOnaStGClg+UhJ9z3K7XjQb5kZ6ZVCCmmnUbAHeD3p1LqY2UFLP2ErNSCbCRwgnNKxmreISHe1HA6Oh738fAihXwSBSIfBYAbQ02Uk3IZV6V6PkZNxSCqjoN1OEVgevWt9ZWT7276eYt4+BKYWtTBTvbgWvOMoln+AdAw4Fw9CahxV6SF9ewJnoLVEZ34bQ2Fq8R+YYwFtrHqTOw+Rxt5isW0T2iEer0ZK69qEU8S3U1iefh6IF5h+8veyZSJRDgPZjEG3oUgTsQ3hgHcgy2ZUjuRtPt3KTJgyI8YPzMBGZTA+S35b4j00HdAnJZ1OWlVjeMNc5ugUjefeEkioTOX2GKoNdZxrevP46S9802H3JjX9vQ6EpxcBl57tbyddYJWA+LxPiLGcfHut5Pz6atv7d1KRqDYN8O+Uug4Wy6lpNZpsNEl0sDw4OD9PP3jDYe6Mtgsjli19QZO1yip1JhseSsNL3IgShGKyDg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR12MB9828.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(261223233116899003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cVlKUkNPMU9iUUpEV1QrZVVxdjEvVVhtUFRaN3lqZXMyWHZ0Q25xTTBnSjJ5?=
 =?utf-8?B?N2NaZFg3NEx3N2FzemYrQzVpYTdZZDRvQ3NVL0syQzd5RDdDKzBZY1dGcy8z?=
 =?utf-8?B?SGdqZE1kQU81b1NQQWdMTVo4eHovOGNhWXRNcjR5bFdpeWZqZHhORk5TTXNz?=
 =?utf-8?B?cHNFNytLOWc0T09Td2MyUW9ZRkFicjVUbEFqdmZxUzljTTgxc3plb21YdHBx?=
 =?utf-8?B?MXZIUmpxUHp4UE00MDVFZ2J0K2dSU280SGlXLzFvYnJMRGtYNVU1cHU1RUdv?=
 =?utf-8?B?R3ZnZTQ1Nlk3bDRvRzA3SlBvOEt0OUxOZ3dDdWZlNGJmNlZLT3NPSHZUN3FY?=
 =?utf-8?B?Rld6RmcvQTRLWDZiM3RJd241Tys3UjE5em8zLzNVZmdnRDlhbkhiOFdIOVh0?=
 =?utf-8?B?NThKNVIvSy9rNlUwZ2xNaXBQdWlaRVZxL284amlWMDFiMVF4djlCS3BORk5z?=
 =?utf-8?B?Q3g1N1NqUHlxMnhNV3czZ0k5RW5wazJ6ZDVPbFlidWwxNlptbm9YeWJ0Q3Fr?=
 =?utf-8?B?dW52ZFBiWDZONWhpdFBaV25jZXFtV0gzYmZWaml6WENRcDdvblBkZFRxUElU?=
 =?utf-8?B?RjZPTy9BS2dibm05blQvcVoyYnhWUGdUVFFyMndoYmIxOGpVa1lGRlgyZ1FQ?=
 =?utf-8?B?STdKNEs2OUlUTjBIZWNic3BnaFRpWlNaVXlKQUNiY1JicENick1naHhwZVM5?=
 =?utf-8?B?SU04VlBXWlNCaXZwVlpyVStWNWl0a0FLYndyOWV5WTZveFRGZGwwa09RUFVU?=
 =?utf-8?B?bmlUQWF4bm1rdFB5ckhRaW9LOERvU0NFSmFETUs1VmFhZ0E4K2loRmRUdGsx?=
 =?utf-8?B?MTZ6VUNiZVUwVlY1eXFKcUU3V1kxTmQreU1WMWlzSTJoaGp4MURXYWlvcU5V?=
 =?utf-8?B?S21sVTVHdk53Wm1MNUdiQU9ZdjhDT2ZsTVhpazAyTUdiME9uK3BYbzhSZE80?=
 =?utf-8?B?YTBDdGQxT1QzeVUwbFl1TWVITnZMZEhIS29IcDdrYWZSVmp6dFQxQldleE9z?=
 =?utf-8?B?eFdzdHFxNWkyQWpLaU1JaFVTV1IwYk8yNDk2UjU4MnFtN2VRZmdrVXVlWmZJ?=
 =?utf-8?B?ZEhBWU1mZTM3VGRuakdLR25TTVhma2ZxbHZvVDRTdS8zS1E2L1RIa2dEUTRx?=
 =?utf-8?B?eldGVG9sYVBxcHZwTC9QcHFHWmZmdXd5S0c4SHZiaEZ0SW1OMml1N2l5eC9K?=
 =?utf-8?B?eE1FTTdYNVk3d1pKYXp5emdvZGJrYTdRNngvRzJVTDAzbzQxNVVEblRya1pz?=
 =?utf-8?B?bjVkb0dTM2FBcDh3NjNnaXZwUi8vWUlocFRGOUR2NGFkWUhVcnFxTnlaR2NZ?=
 =?utf-8?B?Z3dlNGtkZnpkZEszSkdDVW80SjlIM0RKejdmeWIvMGdZTTJXTkhzck8yMXFI?=
 =?utf-8?B?QjVoWkNmbitDMUE1dm5kNjJhU2ptY2N0Zy84R0N3VzBpTm5lS2MzY2hwYmVL?=
 =?utf-8?B?clNBM0dzWkhGTmE5NHdYeWxEWGoxWGx1ZWV5MWl6eGpQdTdyMVFuU0NidUdY?=
 =?utf-8?B?WnJzdzA5VTliNUFHQnBjS0t0VTFvVDE3ZVByVGNpcGxnRmU1Ylp0UXF5SkJr?=
 =?utf-8?B?Y0x3bWZRdzVpU2U4eXp3dkJpWVVtMUNTOGZSUjV3SW9XSjJUeU01R1l5YXZh?=
 =?utf-8?B?bEoxOHorREozWmpBVXhFcVc4dDUyNXl4cytsTkxnZGdtNXNNYW5ySjZPVW5o?=
 =?utf-8?B?dnFoTExYYVVVQTNKcXZ2Y1dhTlBSVjljMVYxNXFGM1NPVVBET1lpUnZsdmZ0?=
 =?utf-8?B?SjJWZWdzdWxEWFpEYWFvWVpEUFlPdzk5aGluUCtvb1ppem1vZ3NlYTFpYW5S?=
 =?utf-8?B?Z25Xd3NMbU0wM3JmQWVpbWNJaTJVbzBHdVdyWHdVV0FlUzNHeXlBdUM1Ujhi?=
 =?utf-8?B?Y3VpK1d3OGg1dUhlM1l1YVEzYmtWMStkMEVBS200aC9aenJnSU10WDVIbnpB?=
 =?utf-8?B?dkwrZ0s1Y3ZTbHZSTTRvdS96cDhJdmF5SkdCc0psN05YTGdUemNndFVsR2tK?=
 =?utf-8?B?RVR1MWZEemFnOWZRL1luUjR2QXA1ay9EOFJNVVV5b0U4L0JPOUZ1Rk5rMnMr?=
 =?utf-8?B?cmwva3ZBR2x0b3hXbzRmcTBJd1g4M2VVS1A2REg4Y3dwM0UyemNUaGJBQlJM?=
 =?utf-8?B?WWgzQnNnTzAwajdKOXFuRFFOVWREZG9yZE8rb1JRditoMFV0K1ZSaTFNOWVH?=
 =?utf-8?B?Z1N3LzhoY0xYWEdVeWpCZlJHOXROUXIyQ0ZDdDY1TWZ2MDViWU1SV1Z2dUhv?=
 =?utf-8?B?TUdUaHpReGZ2SXFGbkFzL3VQMHcwcnZyZTM1RUVFMFByOFB5c2NqdVZ4Tmg5?=
 =?utf-8?Q?ZOvzlgZCg2NgPQC0tc?=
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR12MB9828.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36a8819c-9bee-4b4a-a241-08df655e345f
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 03:45:38.9798
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: J49D26w4uZgFMBKIId3hfSnn4dZXui4SsO+d9rB0DG8Bo9siW0ye4vj+iin7HflFZs58NhJnxY2rKmKcKCIQGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB999068

QU1EIEdlbmVyYWwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNo
aWtvLWJvdEBrZXJuZWwub3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBGcmlk
YXksIERlY2VtYmVyIDI1LCAyMDI2IDE6MjEgUE0NCj4gVG86IERhdHRhLCBTaHViaHJhanlvdGkg
PHNodWJocmFqeW90aS5kYXR0YUBhbWQuY29tPg0KPiBDYzogZGV2aWNldHJlZUB2Z2VyLmtlcm5l
bC5vcmc7IHJvYmhAa2VybmVsLm9yZzsgY29ub3IrZHRAa2VybmVsLm9yZw0KPiBTdWJqZWN0OiBS
ZTogW1BBVENIIHY2IDIvN10gRURBQy92ZXJzYWxuZXQ6IEFkZCBib3VuZHMgdmFsaWRhdGlvbiBp
bg0KPiBycG1zZ19jYigpDQo+DQo+IENhdXRpb246IFRoaXMgbWVzc2FnZSBvcmlnaW5hdGVkIGZy
b20gYW4gRXh0ZXJuYWwgU291cmNlLiBVc2UgcHJvcGVyIGNhdXRpb24NCj4gd2hlbiBvcGVuaW5n
IGF0dGFjaG1lbnRzLCBjbGlja2luZyBsaW5rcywgb3IgcmVzcG9uZGluZy4NCj4NCj4NCj4gVGhh
bmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBw
b3RlbnRpYWwgaXNzdWUgdG8NCj4gY29uc2lkZXI6DQo+IC0gW01lZGl1bV0gRURBQy92ZXJzYWxu
ZXQ6IG1zZ19pc192YWxpZCgpIGxhY2tzIGNyb3NzLWZyYWdtZW50DQo+ICAgdG90YWwvaWQvbGVu
Z3RoIGNoZWNrcw0KPiAtLQ0KPg0KPiBjb21taXQgYjY3ZWE4NWFiOWQwMTM3NGNiYzA4MjNhYWFm
MDQ1ZDMyZThmMzhjMA0KPiBBdXRob3I6IFNodWJocmFqeW90aSBEYXR0YSA8c2h1YmhyYWp5b3Rp
LmRhdHRhQGFtZC5jb20+DQo+DQo+IEVEQUMvdmVyc2FsbmV0OiBBZGQgYm91bmRzIHZhbGlkYXRp
b24gaW4gcnBtc2dfY2IoKQ0KPg0KPiBUaGlzIGNvbW1pdCBhZGRzIG1zZ19pc192YWxpZCgpIHRv
IHZhbGlkYXRlIHRoZSBSUE1zZyBoZWFkZXIgbGVuZ3RoLCBmcmFnbWVudA0KPiBvZmZzZXQsIGxl
bmd0aCwgdG90YWwgcmVnaXN0ZXIgY291bnQsIGFuZCBtaW5pbXVtIEREUiBlcnJvciBzaXplIGJl
Zm9yZQ0KPiBycG1zZ19jYigpIGluZGV4ZXMgbWNfcHJpdi0+cmVnc1tdLCBhbmQgcmVqZWN0cyBt
ZXNzYWdlcyBzaG9ydGVyIHRoYW4gc3RydWN0DQo+IGNkeF9kd29yZC4NCj4NCj4gPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9lZGFjL3ZlcnNhbG5ldF9lZGFjLmMNCj4gPiBiL2RyaXZlcnMvZWRhYy92
ZXJzYWxuZXRfZWRhYy5jIGluZGV4IDdhMmMzYTc4NjY1Y2QuLjlmNzRkMWFiOTQ0NjANCj4gPiAx
MDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2VkYWMvdmVyc2FsbmV0X2VkYWMuYw0KPiA+ICsrKyBi
L2RyaXZlcnMvZWRhYy92ZXJzYWxuZXRfZWRhYy5jDQo+DQo+IFsgLi4uIF0NCj4NCj4gPiBAQCAt
NTg3LDYgKzU4OSw0OSBAQCBzdGF0aWMgY29uc3QgZ3VpZF90IGFtZF92ZXJzYWxuZXRfZ3VpZCA9
DQo+IEdVSURfSU5JVCgweDgyNjc4ODg4LCAweGE1NTYsIDB4NDRmMiwNCj4gPiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDB4YjgsIDB4YjQsIDB4NDUsIDB4
NTYsIDB4MmUsDQo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAweDhjLCAweDViLCAweGVjKTsNCj4gPg0KPiA+ICtzdGF0aWMgYm9vbCBtc2dfaXNfdmFs
aWQoc3RydWN0IHJwbXNnX2RldmljZSAqcnBkZXYsIHN0cnVjdCBtY19wcml2DQo+ICptY19wcml2
LA0KPiA+ICsgICAgICAgICAgICAgICAgICAgICAgY29uc3QgdTMyICpyZXN1bHQsIGludCBsZW4p
IHsNCj4gPiArICAgICB1MzIgdG90YWwsIGxlbmd0aCwgb2Zmc2V0LCBlcnJvcl9pZCwgZXhwZWN0
ZWQ7DQo+ID4gKw0KPiA+ICsgICAgIGlmIChsZW4gPCBFUlJPUl9EQVRBICogc2l6ZW9mKHUzMikp
IHsNCj4gPiArICAgICAgICAgICAgIGRldl93YXJuX3JhdGVsaW1pdGVkKCZycGRldi0+ZGV2LA0K
PiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIlJlamVjdGluZyBtZXNzYWdl
IHNob3J0ZXIgdGhhbiBoZWFkZXI6ICVkIGJ5dGVzXG4iLA0KPiA+ICsgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgbGVuKTsNCj4gPiArICAgICAgICAgICAgIHJldHVybiBmYWxzZTsN
Cj4gPiArICAgICB9DQo+ID4gKw0KPiA+ICsgICAgIHRvdGFsICAgID0gcmVzdWx0W1RPVEFMX0VS
Ul9MRU5HVEhdOw0KPiA+ICsgICAgIGxlbmd0aCAgID0gcmVzdWx0W01TR19FUlJfTEVOR1RIXTsN
Cj4gPiArICAgICBvZmZzZXQgICA9IHJlc3VsdFtNU0dfRVJSX09GRlNFVF07DQo+ID4gKyAgICAg
ZXJyb3JfaWQgPSByZXN1bHRbRVJST1JfSURdOw0KPiA+ICsNCj4gPiArICAgICBpZiAoIW9mZnNl
dCkNCj4gPiArICAgICAgICAgICAgIG1jX3ByaXYtPnBhcnRfbGVuID0gMDsNCj4gPiArDQo+ID4g
KyAgICAgaWYgKGxlbmd0aCA+IFJFR19NQVggfHwgb2Zmc2V0ID4gUkVHX01BWCAtIGxlbmd0aCB8
fA0KPiA+ICsgICAgICAgICBvZmZzZXQgKyBsZW5ndGggPiB0b3RhbCB8fCB0b3RhbCA+IFJFR19N
QVggfHwNCj4gPiArICAgICAgICAgb2Zmc2V0ICE9IG1jX3ByaXYtPnBhcnRfbGVuIHx8DQo+ID4g
KyAgICAgICAgIGxlbiA8IChFUlJPUl9EQVRBICsgbGVuZ3RoKSAqIHNpemVvZih1MzIpKSB7DQo+
ID4gKyAgICAgICAgICAgICBkZXZfd2Fybl9yYXRlbGltaXRlZCgmcnBkZXYtPmRldiwNCj4gPiAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICJSZWplY3RpbmcgbWVzc2FnZTogb2Zm
c2V0ICV1IGxlbmd0aCAldSB0b3RhbCAldSBsZW4NCj4gJWRcbiIsDQo+ID4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBvZmZzZXQsIGxlbmd0aCwgdG90YWwsIGxlbik7DQo+ID4g
KyAgICAgICAgICAgICByZXR1cm4gZmFsc2U7DQo+ID4gKyAgICAgfQ0KPg0KPiBbU2V2ZXJpdHk6
IE1lZGl1bV0NCj4gQ2FuIGNvbnRpbnVhdGlvbiBmcmFnbWVudHMgZnJvbSBhIGRpZmZlcmVudCBl
cnJvciBtZXNzYWdlIHN0aWxsIGJlIHNwbGljZWQgaW50bw0KPiBtY19wcml2LT5yZWdzW10/DQo+
DQpGaXJtd2FyZSBlbnN1cmVzIHRoYXQgYWxsIGZyYWdtZW50cyBiZWxvbmdpbmcgdG8gYW4gZXJy
b3IgbWVzc2FnZSBhcmUgc2VudCBiZWZvcmUgcHJvY2Vzc2luZyBhbm90aGVyIGVycm9yIG1lc3Nh
Z2UuIFRoaXMgcHJldmVudHMgZnJhZ21lbnRzIGZyb20gZGlmZmVyZW50IGVycm9yIG1lc3NhZ2Vz
IGZyb20gYmVpbmcgaW50ZXJsZWF2ZWQuDQo=
