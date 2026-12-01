Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796094476;
	b=SBRbQShHDs1VqN8v30xeTI3duulxfipB3XjV0OSGM2S/5Z5bWidZGPKSeO0UXbr7Oi8f
	 5XDM+d1jLGkYxyjWDexBs69SVCqFND+z7mclwM5NT/BfcaeKCk/3mLdB5eSY8aKsAduXN
	 WUeSQv9Cbl7kB0aZQJgvxWVPIYyFHZB8u8vFzVQeE5BoHQXteNtevv1cOmk4Zud5+/BN/
	 aed3DRAC1Y4yRqQsCgqrJIzds2JgdKNXTCwLCRwKIBHWLqNO0oHB40GyaMNOXv5hLBOM3
	 5/jQbOXHCNA8UDyxgSGTs8Bi/+W0aAAv9TL4TaNQvnI+b/bkruzrW8V6VCGNkiSKQpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094476;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=agEemTq4aS+/CZ2iQ97kwka6+haCreyNJVzzYZLuCow=;
	b=PCGjJvj0fz8EH1PucFQfV6AUoXn29WaXaS7D9oWMpbCnawV+zAaFjwryDV54wUY30MFn
	 irmAiGRT7NPSRh36iD4k1BappEBbUcimNlvxk41ACjpNxualt65be2XJT6QU6g+F6n2L8
	 VdS7uJS2NuH466OacFvJP6z5x7v2pwd8JVq2ykeF8L+ZL4eU8YYBO8OIMqijUGDlfGWhW
	 a2Y4SntW7my4nRcJw0GTFMATwAuZQm+p1D88Jo5FpsFOi9BnEyRy9jWHid72O8ELw7kdS
	 uWEzEfyYgkPweaELOHjRdM+ix/qFbR6cv0N/6XaPuBty2ggh5MCXVSoT2HR+RY24Jrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Wlb3p3d6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.73
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023073.outbound.protection.outlook.com [40.107.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F111606A329
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 03:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F111606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Wlb3p3d6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uIiHc6c0a4Vlu3lCNMqLKIOidL7YpM6AKVHtHtNN7Mm2fAeFCUDH4rrtXoa6fYEJz3zAbIkoBnWcU0w7dQu1UAz8bWm8WOVgt4AmsNjO0nlY4L2CCIeeNewhj+G+kNrzZDDSlPuroLzD3OKJSTiw4dbP3Opmbp5BdeAGduV3Zi/aYii9zVoGjnuTTRrb0O/ACHBT016QYsJ5rdf088Yv9uMyb+7oeNfDM+Go1zYEIFsq4mlDWF+gjAJ7hRCj8v8BI00ctg7qX7a2jpiqqNHBXaI3KZkD9EIBSNILJf6OP7Kcb3mKlrNoNUPNcmg1IQTUteWHtGk99ycE1z2jjb1vYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=agEemTq4aS+/CZ2iQ97kwka6+haCreyNJVzzYZLuCow=;
 b=XmVqjoH7ElIONhiPW+LUeOyqKQ2I7TtCnefGKimZl04dWxAziUI5rZXYOaGGPMWSBoKK3MERAaHscAiPX2BZhk40uoVBgVIgeLZ7150TT3g1G1fOtOS7FCc37Yq5jhD1246zKms7O4dxusEnBJlX2mZUbQnwVlDMvptEclEaYqcUbZzvYd8l55sr1OkibnKzTjy1b7uZoOBCtOfPvNj7vwAUjqbIs9mLwHHMxsNzbm8yyQtgF0B7w+Yh8nsotLtC/hOL7TvCGzR23rr9ZnOETUIVDFfcKlGoHoz6kz7J9IcRlPO5BMQ9dEJ4TQM9kyHlHTppu+UtpLpQtLB6FLFeOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=agEemTq4aS+/CZ2iQ97kwka6+haCreyNJVzzYZLuCow=;
 b=Wlb3p3d6LW7Sp+EfR9xDPD/Ie/kQsBjyrTKtdcLlCMkm/98d29s7ONZ+y0x7wgUEZj8gRWyb7sPjbnoXvFgT5Au8E3Jqo29fjkuMO+r9eFm4SW5H/cQUG4/T/NqJvi/AV9E6NLvMIseEfyThJ4eJqJub3DXSyVT9/UOX0Hh2nCXIkr6bTKmsZWjwjA9A20EdoX9GuuN/ECJxzTiMz58M0gyLHI+p90gTMrmABjvxzLxMcRgCpgDfotpQq7F+bucbGaMooLw7Nyrua0XG6ZVAL+WemD3JOmGD9APmMuxu5NtADicdKhz7w6skiiPDAOV3KpTmVaRZezdA1BC6Konvnw==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by SEYPR03MB8580.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 03:07:51 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 03:07:51 +0000
Message-ID: <807f4ab3-632c-46a0-8827-ca7c1f9b707d@amlogic.com>
Date: Tue, 1 Dec 2026 11:07:48 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
Content-Language: en-US
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
 <sashiko-outbox-241019@kernel.org> <aw18Za1zi5XLNV4r@monoceros>
 <aw19qgHbRH9oGfYL@monoceros>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw19qgHbRH9oGfYL@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SEYPR04CA0014.apcprd04.prod.outlook.com
 (2603:1096:101:2ae::15) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|SEYPR03MB8580:EE_
X-MS-PublicTrafficType: Email
client-request-id: 23475220-5ed8-41ea-aa3b-44bcd782cb84
request-id: 12b07824-b832-46d1-129a-08df4f584936
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|10067099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|22082099003|18002099003|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	OIMnY38NzsWou5E8+9ikwzviYWBlvpUsgXjywMVJj6LdC257nFyXjLZpBHA9yIE7rOyXbzQRySTCsdbrxPReY/DHlOKvIrh4m+Fz3imQwLN/MjYJhK1Qsje9UQ7wEj5i+0aJRjUjoBZOWN6vwIBfHgfxVhF4uYPOYyl9IMSW/JpmW/fRTLY5mbzLiLeZ1+WuCvSGxngUcZQL5I6lSOsTM9aYFGiDQt/J69VymfJP7DB4pP+UXjzkg4rXywKwAdU+97ITZjdV5BMgVHlxWyz5JhQKfb99iDOmt9tD2hgcNP7u6IFDmiUNACtzhbHG3AVScJNbJjr7mOTYhDp81ZYcqYLDVpQKah1I5UEywHA+YqVdKYBj0EZR+Kp6FV7Ts1zwgvPk6Ro/7K613bVcubvpDFaSJF6Fs+2QPLPa0E+QrKLoA+p59uEhyBM2hcSBxzw/YEFIf0aOEfYPZbHDQdh/EcyoM5NpUQfvug5cMxeWvhwBQdkT6GF8rUZwp78cFXcJ1CmFYXOWzciDcldckazfFSARlO0s4oM+jDAsgD4KjsOmNhwRv245xOmg3vtWAXbNbgby5y2/bRBf7lbnJ72mk8i9/T1N+0onir1pK7NnI4gLcvIifzaZQ8BRrjLKZsHlbpPo1NCneJGKX6XjcaHfOjgrnmgAVXqt/ACQJX6XqqU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(22082099003)(18002099003)(4143699003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QmlsMlRvRWx2OHFGN1lBV3dXUHZ4SlE1WnJrZ3pBUnFIR0dKWkRGbWl1aFNE?=
 =?utf-8?B?UXE1LzhLMTRCTzc2azhDemtiZmZGVUR5dzhNUlVmK0cwSi9YU25VWnRDU2RI?=
 =?utf-8?B?bmVMZ1RKaks3V1JoTzFoM0pRRk9LTVZYbFNsRTFEYllXeXd2OEdEMTFrNGdX?=
 =?utf-8?B?dVBGQksrakYrRU5rVXlaNUVSTkNncGN3WVBkSitkNnA0dEV1bW5zUjJ0c3VE?=
 =?utf-8?B?Uml6TURlV1BwbFdFR1RVRVBLRUdyOEs5a0FMK1ZXb3BOcmZ6MXluQ2NDends?=
 =?utf-8?B?NlE2WlVQT3J3UDVMVDlJeWVwUWVnelNOQy91MmRZeEFQR3Y4M003TmhUUEx1?=
 =?utf-8?B?ZHlGWEtRTjUxUkZ0bWJHMHp1c1dEY21aeFR1VktHVnAwVFFibGRkQ0N2MlVw?=
 =?utf-8?B?empHTzlLNDZFNzlFanc2WDF2aUl5SjkyTVBvWXJtWS83UXFwQ2FQM2FFMnJi?=
 =?utf-8?B?aHR6MndvRVFIR0ZaSnVMUnJVT0xJU0lESjR4VXRCK2pPdFhmVG9BY3lQS3Rj?=
 =?utf-8?B?eTlpYWc0VEhnYWo0R2J6RU1QRFUvYlJKYVhFbVlnVGc3RFR4eHB1Tk1aR3lX?=
 =?utf-8?B?UHVpUGMzK2tkL2xsdXVUUDhKbVBJL3ROYWNYbE9qN1hwTTlCdkwxd2F1aG9M?=
 =?utf-8?B?OHgxbE1BV0Q5UzkxcW5NelNIeEFhRzNHVU5mM0szOEdQVEY2N0xZc2JhaWEw?=
 =?utf-8?B?WUF6clRkRFRnanRPemViaTFobXJVcEFLaG9JOGh6M3lRRU1ZVlJrS1VTSnUr?=
 =?utf-8?B?UFhZOTR6bWh0T0UxOXYzSFVuaXo1SGdiRWxSOUhWeUc1bGptVFNGTi93ZzVa?=
 =?utf-8?B?U2xFM1ZhRUpnNGJCRXU2bHBnbWVuRS96RWFnd0NuelJGa2JUa0ZUVWpPZ1pY?=
 =?utf-8?B?N1dhbEo3cjVZNHZRU3k2Y0tlWEg5eksrZGNwS2liT2dIdi9WY3RGbEwvcW4z?=
 =?utf-8?B?YXRJK2VVQjFURUNkSFd4STQySTJtVDZyVlVOVmI0R3VIOE52cEZEc0hEY0tO?=
 =?utf-8?B?dWFET3hISk1uVWpodkZxY2pNL1lhRE1VMDRGdmY3bWpJSG9yK3pmL3lEM21Y?=
 =?utf-8?B?RW9JS0pTcUNrR3NsR0dqK3Y3OW1BQUQ4ckw3WjBaRFdGemZxYXdUakVqTkMz?=
 =?utf-8?B?VXh3SXN5S0V5eVFweGZDYmZjMXlvNlZ6TFZUV0tkdldaT0gvNW92UTg0cmIz?=
 =?utf-8?B?bFluaEdWWXl5WmtMeDVxZmM3N2JTN215SWpNT0IyaTZHanVqNmJ6NE4xeW1K?=
 =?utf-8?B?ek5YREM4dEc1UDY4VEhMWGhtNk9EMzBSZ1lpSDFiTHRFMDBXSWgvMlVhZnBD?=
 =?utf-8?B?TEhjdWxxcmpzTkFDYUt2M0poUnVZZy9TMUxLOVAvWDIzTnZaak1TRW1rMkl3?=
 =?utf-8?B?QWM4VldnUmIrZm1DM09QYk5lUG9aWWhWS3lsNGZkL2U1Q0trdWd1WXl0MDVr?=
 =?utf-8?B?dVdnS3BMZ0ptakZ2TU1Tb3FPUTNuOW1WelczZFFRak5GVldjb005V2JlU0N1?=
 =?utf-8?B?enMzQUJPdUp5ZENVN2VzTWVyd2k5Sm9sdkxUUXpzRTJXQmJTNGoxbjhFOGpr?=
 =?utf-8?B?bGNrbHQ0R1ZkUlIxMUQrNWo1d2VZN0FxaHZMazc5dmN5WlY0RTVtZGIrZEtG?=
 =?utf-8?B?aFVIVXR2dVV1cS8yNEpabFpmMzQvUmFuQlI2a3Vib1pJS2hIeEkwZzNKbDR3?=
 =?utf-8?B?REh5WlovNFhBOUY4UXZrM0VtNjhCcHlLaHFlSEV1MWpCdk8vZFRtUFNKV2ZT?=
 =?utf-8?B?bC9GMVhWbG5oa3VnVUp6TndEeUtaOS96V2k4Uk90WndVSzNZNGRIUDdEWVk5?=
 =?utf-8?B?QitwZnVST3N0cjFwSkc1QjVYSFVXSUFPKzJsQW5HQkJxSlVYQTJZS21kS1ZR?=
 =?utf-8?B?ekp5TlI3a093U2JKQjl3OG5JRWRhbnZjYlFZYlVTUW1FL01CVUd6cENlNTF5?=
 =?utf-8?B?TXFYRkRTc1haQkdNZ1NleHBQdUZIODNHT1RsOHVjb2cvRmg1Uno0amZ3MVo2?=
 =?utf-8?B?ZXA1bytudnNVWExvU2JXbW1nM3cyQ2RKWXRJL3VXaUFIY1V2UFMwUGpvOXpn?=
 =?utf-8?B?UVoyUEMrN2IyWEVmbmhhMjRBMkxzcFRQVkZMNk54bDdvWnRPcE5hZkFQUjNL?=
 =?utf-8?B?K25VMFRDd2M3OFkrdHczUFIrb2dreVB1QmxDbUY5amp0QWtSUFdRY2xnWkpC?=
 =?utf-8?B?WXZiOHRPQ1BJZHVDVU81dUVKRkRIbWNXbWUyUTMvWHd2OW1RM0hUY1dNQTRp?=
 =?utf-8?B?aCs3cUZ0a1ZHQmpXRHNoRFJqSStINUdMTGJ1cjJBY2tvZ00vOGtVWmFNclRl?=
 =?utf-8?B?amJRbytMVENEaVVXNDVRNlRQOW5Oc0FxWjhtbmxRSDNacGEvVEg2WXp0MmNv?=
 =?utf-8?Q?OIc+xaiXDlUQELSo=3D?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12b07824-b832-46d1-129a-08df4f584936
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:07:51.5197
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jyuhgHVjH3UDfM4eLL/nHK2Jfu6JMIVhEAZdny8uQIJSdrPmu27zh4mJl7kPmKt6Ah9Hhsem32AMCTHx4KlSdx88vJLjFxQbYMq+Vitjq+o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB8580

Hi Uwe,
    Thanks for your review.

On 2026/11/30 21:45, Uwe Kleine-König wrote:
> Hello,
> 
> On Mon, Nov 30, 2026 at 02:42:10PM +0100, Uwe Kleine-König wrote:
>> On Mon, Nov 30, 2026 at 12:06:44PM +0000,sashiko-bot@kernel.org  wrote:
>>>> pwm: meson: add the PWM count driver data
>>>>
>>>> To prepare adding support for XYZ which doesn't have 2 but 1
>>>> PWM outputs, make the various loops iterater using chip->npwm
>>>> instead of the constant MESON_NUM_PWMS.
>>>>
>>>> Reviewed-by: Alexandre Mergnat<amergnat@baylibre.com>
>>>> Signed-off-by: Xianwei Zhao<xianwei.zhao@amlogic.com>
>>> [Severity: Low]
>>> The commit message still contains the literal placeholder "XYZ" instead of
>>> naming the target Amlogic SoCs (S6, S7 and S7D) and has a typo in
>>> "iterater".  It also omits that this patch adds npwm to struct
>>> meson_pwm_data, sets .npwm = 2 for existing variants, and passes
>>> pdata->npwm to devm_pwmchip_alloc() in meson_pwm_probe().
>> The typo is mine, please still fix it 🙂
> I forgot to point out: Please don't describe every implementation detail
> of the patch in the commit log. So mentioning that npwm is a per
> compatible setting now is fine, but passing pdata->npwm to
> devm_pwmchip_alloc() is too detailed.
> 

Will do.

> Best regards
> Uwe
