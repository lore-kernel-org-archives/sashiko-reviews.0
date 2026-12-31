Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798682910;
	b=FvwRqQGrxf1bHELB9Kz1mnG138SD8p9O4cEh4aDR4hinACGLhaYGxId+p3lJjy5/LsZ/
	 50hrk43+7csSU3PLU+IdKVE0XG9aMTOcFgWjDCDhxlYXt+eVBc5uXYpqWbEOSr50SHTTt
	 dt/hr7G2yRvFQ1WjBJ7cle0gzPtpJL/zmXKroCcPUY8SkPBCfEZSJ8CBtLFfAj2K8nZ58
	 0NRv03wc2TIObrxNthNe6h5tEL1LSQzbinWqjbT1efTyhXZTiJZ//vW0vgOAXj9ZXdm1h
	 knF2gkouUTLx42b2OVhGW/QSPvy3BPpYT0RM4J8Rv8r2SRNJrUi/Cm2+G6tsT51lO9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682910;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=18rWdOXOQzR7WwLeKS2pzZIecwNz8E2OLv/DX9Tc68s=;
	b=4wFE9xBXCQD2AnF2PaPZrtbJ+pGxdJzEPsYSFUAXM+1Mw9wPtiFF7FjCvCtRd+ilgdgu
	 HLiSYdCCB3JtWF+9GLKqPkmwAwIBrai2EQWsGSNqt/GifpzYnUXM0lAWA/SJHyzZQvVIQ
	 ylX3SIYpcKxvwKPXPzWbYnAq9m0Flb0Y7jxrpv8SwwDF/6Qa8Loob86+rnx4jsy0ppCy8
	 EMDXhcc18N/1QS5iGDGC32xFz8Qmm5T6b0DiA/0TH/CMzkDESCbiv71GMWfROXWSfzHJ/
	 ruui3hXnlBCcW79o/2hjcq8JxKBxHdg2PChXbsn2flPnnF/uW6nmuxMRhvmJnJ4XS6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hhHisF46;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=V6GSAirc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83C9606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 02:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83C9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hhHisF46;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=V6GSAirc
X-UUID: 0b2af7e804bf11f2b9cf3d4034dccee2-20261231
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From; bh=18rWdOXOQzR7WwLeKS2pzZIecwNz8E2OLv/DX9Tc68s=;
	b=hhHisF46CpWMETmNft8QmXwHiTcz1uPD95jWkxFF+PVV0LJJ2YqXLKWsu5CFsSm9z2TRENerDwM9iSJHfamqTIc/Jrvh10Jwbqy6xHZwlADnsgXO0dd9XE4ixoDKoue9NCx45XSN3YZjsc9fazeeeB2eY8HhWR+8zaxXZqkcrKo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:57991032-b73d-4d29-8497-bfbb9e407896,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6a70713d-76a0-4503-bdfe-7d56f3d6b30c,B
	ulkID:nil,BulkQuantity:0,SF:80|83|102|110|111|160|836|865|888|898,TC:-5,Co
	ntent:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil
	,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0b2af7e804bf11f2b9cf3d4034dccee2-20261231
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <congcong.yao@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1622771851; Thu, 31 Dec 2026 10:08:17 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 10:08:16 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 31 Dec 2026 10:08:16 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qas4tbiD7cXuB/npwezV6bXjSykhorXq/N5WJjfAyMfQrwhK838iKOTULMhUocG/nBB8H0lJA1YwJFRuSP0ADnQTaD2+piJ5rLNInHowVa9NNPvhziYDtk3EM6RcrpI191UM7j2hJ8XiVajHcNOybUM/4pQAdr9DynB7NewUylQktyPSm21XiTtZ1Ee1uRRPsqy7cqHG4+dTTy/8z9TGnrXT7rAIoducAZDndnr1dHHWZtBoWyytq/dLnFABTe3A2eSLh8Hx79yhIQhuatPMj4Yh+YGyROcjj7seiW9G5RsO7LnWUQ9ndOZDU2wSbGa14QPhXuOSjdqVzR4OvQ6Otg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=18rWdOXOQzR7WwLeKS2pzZIecwNz8E2OLv/DX9Tc68s=;
 b=lNnOSfyPMNq7ZP6fomN0VtwYpd752kQLxEizEqe87p0pni8g6skTxQi1hUOZ2VXuUjfscuEr23mX7dtuda8NAkcjnVLo5liFg6w6odKqu/+b9QeN4RsvsUsDOIYew8m985eBKyPcdO08uVWBf+wMINRZNKeqDeN4oeClvmYsIH0RVQEELWHaheqPbK90Vnebc63Qs5jCW3ExtwbKxGWQ4tWyTCngQN+vV/+hQZhXabjWOlq/SGXqt3IfGOt78rLZzvePjxskF2biWJZSFU20PnN+abtrjkbTfOqr+CUmOKRG6vLW5+JPXLwEv3OOhfEcc8U+gUp3gjYqCAh5ulYt0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=18rWdOXOQzR7WwLeKS2pzZIecwNz8E2OLv/DX9Tc68s=;
 b=V6GSAircaPfGOJf1dFx30YdNJu9SJgGqzPX5zRjtt1zOie6+iHa8Xu/i/IzoiDWneBQXgpgNOhvgy/Fo5NYNK+hieI8UT7O4/zlnypJwlUePvYkaUWxGG/Zg52h+EE2idtvOVMj+6c5UUxVV/EG1S6Y9x4Pea1AT+nlMdiS5yuw=
Received: from KL1PR03MB7826.apcprd03.prod.outlook.com (2603:1096:820:f2::11)
 by KUYPR03MB10584.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 02:08:14 +0000
Received: from KL1PR03MB7826.apcprd03.prod.outlook.com
 ([fe80::aad3:42af:9023:583e]) by KL1PR03MB7826.apcprd03.prod.outlook.com
 ([fe80::aad3:42af:9023:583e%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:08:14 +0000
From: =?utf-8?B?Q29uZ2NvbmcgWWFvICjlp5rogarogaop?= <Congcong.Yao@mediatek.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH v2] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Thread-Topic: [PATCH v2] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Thread-Index: AQHdmMvKNqOeVloick6gTdvlj2k6fQ==
Date: Thu, 31 Dec 2026 02:08:14 +0000
Message-ID: c9c3b1cf6ca4416bb4b948ced0f1de35ded03c9e.camel@mediatek.com
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: KL1PR03MB7826:EE_|KUYPR03MB10584:EE_
x-ms-publictraffictype: Email
client-request-id: 25fa6120-b50a-4272-bb0f-5de2accada68
request-id: 90368a34-4b02-461f-d606-08df66e2ed75
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|261223233116899003|18002099003|10067099003|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|11063799006|56012099006;
x-microsoft-antispam-message-info: RA965Mn0P2Z13lOOpo2km0Qiq/JZHyfd1jabURpZ+guMii2EnV0XlxYAaXb3rSge6WUr6HYFoORSzrVgIqfBP2ofYZACSjh9jBTitp0LzE6qjEnqkDb//ULLudIEGWaSYrnsMTfXVXo2FMOGS4wXXJkkbIId012hdeziI/cCNLgREcWa0ZPeYk81HT1SBnmwkvNOUTJ1rfJvPUs4vmdZjlKNhztgAFfHwVIpRUsuwNDl5rUP2JYEPG5yCm7uL20zQ49CeCNLnll4P1/3LKwpS0RwmhVg8j/opEWRqPlWM9P2CC4QdE9bhE47r3VvMeB40YUSbQM6vveED0lsKGQzQonAAdMUcuXqW+8YMK5TfIwAK8j9e3JGr6gVCrWbGSVWaBUqWxLOxvb1N+92Kpr8SL3M5aXyyumsTMyvvX8O5+/Ot82058kZ1xAw0HrShJOA1tXM2viHGxeVTeGqGOvWjuhm5FZRst6pa0ALWTkPMrEzjSl86lcdZlisITF5nEdrtKDgyRpk6jK92JqVb18/vV+6kyKA+e6dYn8BnrCCDjQuAKXczC+H67OcSBjNYgbMgIR+9UNkbD0QwWvhgF/9p5Zj7W5iAr8SrzLos0puTD3WZNDwnOwcFSfzZ1RrlENp/I33Tc7sGzWgPf+BV6g4fGgczaO1CWqTnoVvYBqP+/k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(261223233116899003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZXFaK2RBekFxRU9SOGx6OWlvY2VQVTIvRGFPQkVISXo4bnhQTDQ2ZUo0bG1W?=
 =?utf-8?B?QUNlZFRtdjYzY1p2ZCs2NWdzWnp6bE9BSTd1cWllNkEwQzZmUnErNzF6SE5v?=
 =?utf-8?B?NVJ2R2ZpTDRnTmU2cytEVEhBR0grSXQ2bVZQbVlvcDgwbWtTSmtDSUxLQWVS?=
 =?utf-8?B?amxJbUp3cTVacXZFRHdWNTNMRWJPZVI4RlZLN0ltWFhKMGRVZlpKTStTWEJG?=
 =?utf-8?B?eHpIbFFwNG1yZmRpNUgrK0lHL3BNQWJxL2tueGo0bm5JaUdyN1lJNVlaY1dF?=
 =?utf-8?B?U0grUXV2aWxqbXdwNDVnSzc2M2c5TUJZWjlaUytyV3FNYm02cFFBMndjTi96?=
 =?utf-8?B?eEk2Z0R2TTQ3RFNnVzlINVlNdk9IcjA5Y0p6VGk3N0R3YTN5b3h0eHA0QjlG?=
 =?utf-8?B?eXNpZ2R0QUlxd0VqZUcxR3grTEpjNmppYnJPQjI3N04zNys3bUxZMlJkalcy?=
 =?utf-8?B?M25XZERCZUNtWTVzVFhCSjVFTjFUUVNwR01WMnI5NVM3Ym1wMFBxWkJmV0x6?=
 =?utf-8?B?YTBQeUQ4TnE1VEN6a3pPV0JJTlhFQ2VDbkJ3N0U3VlJpbVRaMmZQbHVOVlFD?=
 =?utf-8?B?UGJudi9HazBmdk5XS0FtV2VuTzFneW9QNWx3Z2ZteWVZajV3Mzh5cWtMS2N0?=
 =?utf-8?B?c3VCb2M5K1NuWmNIeENMTjJHUFA4d3o1SmVMTFRHYXd2UjZYV1grdm9hODNr?=
 =?utf-8?B?Y3d3N2thSnhNSFVPNUsvcldNWndwc2RZaUJnaERsck45elRTSnhwVjUzZ3hH?=
 =?utf-8?B?SHNhUy9Ed3RKU3Y0VENqeVlDakc2ZW1xbWJxUlRiRGljMDFrTnVPc0xEQlVO?=
 =?utf-8?B?SWZBQ0VwbnRoVFNxcXNjTUFwUXNyM0p5ekI0L21teXJscG9XWmZaWGtVc1JX?=
 =?utf-8?B?bGNsQ0lwcDJhSVNMeFVpZVA4aEEvWmNVS2NCL01ON0FSeTZOU0QzZDUxa1Jj?=
 =?utf-8?B?K1FoYTgrK01xdkVkQ0s5MXRTbFNNYUNWOFdDSlNsM2lzSWgvZXlDZnJxcXdN?=
 =?utf-8?B?TVRhRHErblpLeVJON2ZraWIwR3UxcE1NeS9GSmtkUzF3ZzBCL3dTNGpmUzZY?=
 =?utf-8?B?L2xCbVE3TWhoVnR0eWwwaGUyeWZ2VE0yeGllQ0I5RnNvSTByeHV4R293SUNo?=
 =?utf-8?B?bDJnUVVPeXNQRzdrVGtFRU12b3UyRXVCNDFzek1GeGlIZ2F5ZzFQdFdqcXdZ?=
 =?utf-8?B?N2RrRTNVeGoxTnE1Wktzckc3ejBqTUNDYm5wYUJZWmVxTytOY2xyNUJYUzFw?=
 =?utf-8?B?OUdDdHoyWDA3TzB4QTFKUmo5bjhXMjluOURDR0x2Z2F4OXNwU3FTOExJbmZv?=
 =?utf-8?B?NjRUcTJIVmRaR21mOUV1VVhmZlhkRXV2c05Za1Z6aUlHNGtqZnc0TzdPaHZy?=
 =?utf-8?B?djkxL0FpYXV2a0ZSenJPZGkyMFNsL3BvQUJQVElQRi9aZU8rbW0wMkZ4a3Bj?=
 =?utf-8?B?SmVWa0ZUMWNjc2J3eVdVclR2OWNkaEkxdFJtaDQ3bEJhb1NTWmtwWnAvWmE3?=
 =?utf-8?B?WG0wd0NTY2tFdXhvYlJhWEJXc0JzUnl5M3hlQ2l1MmoxU2hncUdHcGVLaFlj?=
 =?utf-8?B?TGNjS2lPY3BIdlA4NE1KMHc4eFRsUWdVYjlzUHZnbUZGQmw3bTcwWDgxckQ5?=
 =?utf-8?B?VE91b01VOWRidFlHZ0gzKzVLM2M0TDlVUzk4anJrOFBZUTVSL2dZZ3RkOGwv?=
 =?utf-8?B?UEtYMzFzYTM1SWJmbWxUL2h2S2lBc0tpandNRE9sbGNteXJHaGJpSDZsbU5P?=
 =?utf-8?B?R2txSHZ6TDAvN3BMc09HMVpjaUdCcVRCVFJkRWpYbnA0Q1BWNjY2VFpkK2JI?=
 =?utf-8?B?QlBSNHZGNUF4Ui9lV3JmTjkwbTMrM2J4dXZqdEZ3L3lXNHZxYjhnYlhUVVFX?=
 =?utf-8?B?UDRHMkRRSWY1YnpvVGVlQ2ovNXpMRXNmVXhCMitCRy9WUDVxaFVvL0VheG5J?=
 =?utf-8?B?Z3lwSmxPR1pUZWkvemJLUnRKaXFIZ1ozck9EVzVkOUxFY3VmdEFEYVNQYUZs?=
 =?utf-8?B?eWRRVE1MQjVudFUrT0QySFpiUFpMVW1RL2FQQWN2N09tMW5PUlZlVlJtdmt4?=
 =?utf-8?B?UE90SE9yV3R0M3dDTG1JdEhJSzJtdlVBMmt6VWJOeUgxNjRnSTdENUhKTFBY?=
 =?utf-8?B?RjVRRWdXWkxLSHo2RExDM0YxS0k1eHN1eVpGc1lxdThtUjVSWkJxNTR0b0Zt?=
 =?utf-8?B?d2FGLzlEbmlKVWtZcEdtYTJ6bFkzQ2Q2ejI1S1NhN1pFWVQxMzdSTEJuaWFH?=
 =?utf-8?B?cHpWRkJMWjVnT1FJTXFqTzNKVmFsYVB1SjdENEg2YVYyMmNUQmJiZnl1RXBs?=
 =?utf-8?B?d2I0LzU0cDJjTHRXZ2Q4YzByZTJkV3VXWTZjd2taVzBJQXROaCtTdz09?=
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
X-Exchange-RoutingPolicyChecked: OxgXk/Zvvhw3eluFS5zd9Hmbjg6wVg4u8j58/KIz1ktAGQlDSJRHoEcRkgZNATARQ/D7uzW6DPihvudCxPrNeYRYNhWQOIxDZun0qrfB/tt4eRdJcqiWNfx+D50FRWgNngFqlaz9M8vj2RhmuPhGngsWnHE3eP5yP+IovIoQ5yAhBxPH6CXiR9CgkVL6uiYEbHGNJNEIZ/2SWUP2w5CG80NGoK7AgCDOsMhIsfoUc+QDZSGeuzy1f3OzgW15o+Shfgi4OvwK62iH/gEaZWxENfn5wUnvNdbXG0CkcAejQQqPMDMFOQuMqIhvgLL9l46vISdyOY0RW3mI8c+V1i0Njg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7826.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90368a34-4b02-461f-d606-08df66e2ed75
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 02:08:14.2333
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VVi3+ir4t/B7oC04+9QEAQedZel+e2U3Go02y45dveoSkikXcy5eaL44At10yHU1Qy8CNbkiteFP833h+9Lz/iI3VYZZIoScm/4b/cRC0AE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB10584
X-MTK: N

T24g5LqMLCAyMDI2LTEyLTI5IGF0IDA5OjM3ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2
aWV3IGZvdW5kIDIgcG90ZW50aWFsCj4gaXNzdWVzIHRvIGNvbnNpZGVyOgo+IC0gW01lZGl1bV0g
ZHQtYmluZGluZ3M6IG1lbW9yeTogbXQ4MTg5OiByZW5hbWluZyBTTUlfTCpfSUQgYnJlYWtzIERU
Cj4gwqAgc291cmNlIGNvbXBhdGliaWxpdHkKPiAtIFtNZWRpdW1dIG1lbW9yeTogbXRrLXNtaTog
dW5zaXplZCBNVDgxODkgb3N0ZCB0YWJsZSBjYXVzZXMgT09CIHJlYWQKPiDCoCBmb3IgbGFyYmlk
IDEzLi4zMQo+IC0tCj4gCj4gY29tbWl0IDM0ZTg1MjE4NTFjZjJmYTA5MTJlNTNkZGE4ZWZkYTgz
ZWY2NzMxMTIKPiBBdXRob3I6IENvbmdjb25nIFlhbyA8Y29uZ2NvbmcueWFvQG1lZGlhdGVrLmNv
bT4KPiAKPiBtZW1vcnk6IG10ay1zbWk6IFVzZSBjb250aWd1b3VzIE1UODE4OSBJRHMgZm9yIE9T
VEQKPiAKPiBUaGlzIGNvbW1pdCBwcmVmaXhlcyB0aGUgTVQ4MTg5IFNNSSBMQVJCIElEIG1hY3Jv
cyBpbiB0aGUgbWVtb3J5IHBvcnQKPiBEVAo+IGJpbmRpbmcgaGVhZGVyIGFuZCByZWluZGV4ZXMg
bXRrX3NtaV9sYXJiX210ODE4OV9vc3RkIHRvIHVzZSB0aG9zZQo+IGNvbnRpZ3VvdXMKPiBJRHMg
aW5zdGVhZCBvZiBwaHlzaWNhbCBMQVJCIG51bWJlcnMuCj4gCj4gPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9tZW1vcnkvbXRrLXNtaS5jIGIvZHJpdmVycy9tZW1vcnkvbXRrLXNtaS5jCj4gPiBpbmRl
eCA1YjNjNmVjYjI3YWU2Li5hYjhlODRhYTNlMDk4IDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9t
ZW1vcnkvbXRrLXNtaS5jCj4gPiArKysgYi9kcml2ZXJzL21lbW9yeS9tdGstc21pLmMKPiAKPiBb
IC4uLiBdCj4gCj4gPiBAQCAtNDIzLDI3ICs0MjQsMzAgQEAgc3RhdGljIGNvbnN0IHU4Cj4gPiBt
dGtfc21pX2xhcmJfbXQ4MTg4X29zdGRbXVtTTUlfTEFSQl9QT1JUX05SX01BWF0gPSB7Cj4gPiDC
oH07Cj4gPiDCoAo+ID4gwqBzdGF0aWMgY29uc3QgdTggbXRrX3NtaV9sYXJiX210ODE4OV9vc3Rk
W11bU01JX0xBUkJfUE9SVF9OUl9NQVhdID0KPiA+IHsKPiA+IC0JWzBdID0gezB4OCwgMHgyMCwg
MHgyMCwgMHgyMCwgMHgyMCwgMHgyMCwgMHgxMCx9LAo+IAo+IFsgLi4uIF0KPiAKPiA+IC0JWzIw
XSA9IHsweDcsIDB4NywgMHgzLCAweDMsIDB4MSwgMHgxLH0sCj4gPiArCVtNVDgxODlfU01JX0ww
X0lEXSA9IHsweDgsIDB4MjAsIDB4MjAsIDB4MjAsIDB4MjAsIDB4MjAsCj4gPiAweDEwLH0sCj4g
Cj4gWyAuLi4gXQo+IAo+ID4gKwlbTVQ4MTg5X1NNSV9MMjBfSURdID0gezB4NywgMHg3LCAweDMs
IDB4MywgMHgxLCAweDEsfSwKPiA+IMKgfTsKPiAKPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBDYW4g
c2hyaW5raW5nIG10a19zbWlfbGFyYl9tdDgxODlfb3N0ZFtdIGNhdXNlIGFuIG91dC1vZi1ib3Vu
ZHMgcmVhZAo+IGluCj4gbXRrX3NtaV9sYXJiX2NvbmZpZ19wb3J0X2dlbjJfZ2VuZXJhbCgpPwo+
IAo+IFJlaW5kZXhpbmcgdG8gTVQ4MTg5X1NNSV9MMF9JRC4uTVQ4MTg5X1NNSV9MMjBfSUQgKDAu
LjEyKSBzaHJpbmtzIHRoZQo+IHVuc2l6ZWQKPiBmaXJzdCBkaW1lbnNpb24gZnJvbSAyMSByb3dz
IHRvIDEzLCB3aGlsZSBtdGtfc21pX2xhcmJfcHJvYmUoKSBhbmQKPiB0aGUgRFQKPiBiaW5kaW5n
IGFsbG93IG1lZGlhdGVrLGxhcmItaWQgdmFsdWVzIHVwIHRvIE1US19MQVJCX05SX01BWCAtIDEg
KDMxKS4KPiAKPiBtdGtfc21pX2xhcmJfY29uZmlnX3BvcnRfZ2VuMl9nZW5lcmFsKCkgaW5kZXhl
cyBvc3RkW2xhcmItPmxhcmJpZF0KPiB3aXRob3V0IGEKPiByb3ctY291bnQgY2hlY2ssIHNvIGEg
RFRCIHN1cHBseWluZyBhIGxhcmItaWQgaW4gMTMuLjMxIHJlYWRzIHBhc3QKPiBtdGtfc21pX2xh
cmJfbXQ4MTg5X29zdGQgaW50byBhZGphY2VudCAucm9kYXRhIGFuZCB3cml0ZXMgdGhvc2UgYnl0
ZXMKPiB0bwo+IFNNSV9MQVJCX09TVERMX1BPUlR4KCkuwqAgU2l6aW5nIHRoZSB0YWJsZSB0byBb
TVRLX0xBUkJfTlJfTUFYXSAoYXMKPiBkb25lIGZvcgo+IG10a19zbWlfbGFyYl9jbGFtcF9wb3J0
X210ODE4OCkgb3IgYm91bmRzLWNoZWNraW5nIGxhcmItPmxhcmJpZAo+IGFnYWluc3QgdGhlCj4g
dGFibGUgc2l6ZSB3b3VsZCBhdm9pZCB0aGlzLgoKRm9yIG5vdywgdGhlIERUUyBzaG91bGQgZW5z
dXJlIHRoZSBMQVJCIElEcyBhcmUgdmFsaWQuCgo+IAo+ID4gZGlmZiAtLWdpdCBhL2luY2x1ZGUv
ZHQtYmluZGluZ3MvbWVtb3J5L21lZGlhdGVrLG10ODE4OS1tZW1vcnktCj4gPiBwb3J0LmggYi9p
bmNsdWRlL2R0LWJpbmRpbmdzL21lbW9yeS9tZWRpYXRlayxtdDgxODktbWVtb3J5LXBvcnQuaAo+
ID4gaW5kZXggODQ5ZmVhZDNkMGY3Mi4uYjEyOGE1MTQ4ZTE0OSAxMDA2NDQKPiA+IC0tLSBhL2lu
Y2x1ZGUvZHQtYmluZGluZ3MvbWVtb3J5L21lZGlhdGVrLG10ODE4OS1tZW1vcnktcG9ydC5oCj4g
PiArKysgYi9pbmNsdWRlL2R0LWJpbmRpbmdzL21lbW9yeS9tZWRpYXRlayxtdDgxODktbWVtb3J5
LXBvcnQuaAo+ID4gQEAgLTgsMTkgKzgsMTkgQEAKPiA+IMKgCj4gPiDCoCNpbmNsdWRlIDxkdC1i
aW5kaW5ncy9tZW1vcnkvbXRrLW1lbW9yeS1wb3J0Lmg+Cj4gPiDCoAo+ID4gLSNkZWZpbmUgU01J
X0wwX0lECQkoMCkKPiA+IC0jZGVmaW5lIFNNSV9MMV9JRAkJKDEpCj4gPiAtI2RlZmluZSBTTUlf
TDJfSUQJCSgyKQo+ID4gLSNkZWZpbmUgU01JX0w0X0lECQkoMykKPiA+IC0jZGVmaW5lIFNNSV9M
N19JRAkJKDQpCj4gPiAtI2RlZmluZSBTTUlfTDlfSUQJCSg1KQo+ID4gLSNkZWZpbmUgU01JX0wx
MV9JRAkJKDYpCj4gPiAtI2RlZmluZSBTTUlfTDEzX0lECQkoNykKPiA+IC0jZGVmaW5lIFNNSV9M
MTRfSUQJCSg4KQo+ID4gLSNkZWZpbmUgU01JX0wxNl9JRAkJKDkpCj4gPiAtI2RlZmluZSBTTUlf
TDE3X0lECQkoMTApCj4gPiAtI2RlZmluZSBTTUlfTDE5X0lECQkoMTEpCj4gPiAtI2RlZmluZSBT
TUlfTDIwX0lECQkoMTIpCj4gPiArI2RlZmluZSBNVDgxODlfU01JX0wwX0lECQkoMCkKPiA+ICsj
ZGVmaW5lIE1UODE4OV9TTUlfTDFfSUQJCSgxKQo+ID4gKyNkZWZpbmUgTVQ4MTg5X1NNSV9MMl9J
RAkJKDIpCj4gPiArI2RlZmluZSBNVDgxODlfU01JX0w0X0lECQkoMykKPiA+ICsjZGVmaW5lIE1U
ODE4OV9TTUlfTDdfSUQJCSg0KQo+ID4gKyNkZWZpbmUgTVQ4MTg5X1NNSV9MOV9JRAkJKDUpCj4g
PiArI2RlZmluZSBNVDgxODlfU01JX0wxMV9JRAkJKDYpCj4gPiArI2RlZmluZSBNVDgxODlfU01J
X0wxM19JRAkJKDcpCj4gPiArI2RlZmluZSBNVDgxODlfU01JX0wxNF9JRAkJKDgpCj4gPiArI2Rl
ZmluZSBNVDgxODlfU01JX0wxNl9JRAkJKDkpCj4gPiArI2RlZmluZSBNVDgxODlfU01JX0wxN19J
RAkJKDEwKQo+ID4gKyNkZWZpbmUgTVQ4MTg5X1NNSV9MMTlfSUQJCSgxMSkKPiA+ICsjZGVmaW5l
IE1UODE4OV9TTUlfTDIwX0lECQkoMTIpCj4gCj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gRG9lcyBy
ZW5hbWluZyBTTUlfTDBfSUQuLlNNSV9MMjBfSUQgd2l0aG91dCBjb21wYXRpYmlsaXR5IGFsaWFz
ZXMKPiBicmVhayBEVAo+IHNvdXJjZSBjb21wYXRpYmlsaXR5Pwo+IAo+IENvbW1pdCA4MTJkZjU0
NWUzZTQgKCJkdC1iaW5kaW5nczogbWVkaWF0ZWs6IG10ODE4OTogQWRkIGJpbmRpbmdzIGZvcgo+
IE1NICYKPiBBUFUgJiBJTkZSQSBJT01NVSIpIHB1Ymxpc2hlZCBTTUlfTDBfSUQuLlNNSV9MMjBf
SUQsIGFuZCBNZWRpYVRlayBEVFMKPiBmaWxlcwo+IGNvbnN1bWUgdGhvc2UgbmFtZXMgZGlyZWN0
bHkgKGZvciBleGFtcGxlLCBtZWRpYXRlayxsYXJiLWlkID0KPiA8U01JX0w0X0lEPiBpbgo+IG10
ODE4OC5kdHNpKS7CoCBSZW1vdmluZyB0aGUgb2xkIG5hbWVzIGJyZWFrcyBjb21waWxhdGlvbiBm
b3IgYW55Cj4gZXh0ZXJuYWwgb3IKPiBwZW5kaW5nIE1UODE4OSBEVFMgcmVmZXJlbmNpbmcgdGhl
bS4KPiAKPiBUaGlzIGFsc28gYnVuZGxlcyBhbiBpbmNsdWRlL2R0LWJpbmRpbmdzLyBjaGFuZ2Ug
aW50byBhIGRyaXZlciBmaXgsCj4gYW5kCj4gcHJlZml4aW5nIFNNSV9MKl9JRCBkb2VzIG5vdCBt
YWtlIHRoZSBoZWFkZXIgc2FmZSB0byBpbmNsdWRlCj4gYWxvbmdzaWRlIG90aGVyCj4gTWVkaWFU
ZWsgbWVtb3J5IHBvcnQgaGVhZGVycyBiZWNhdXNlIElGUl9JT01NVV9QT1JUX1BDSUVfMCBzdGls
bAo+IGNvbGxpZGVzCj4gd2l0aCBtZWRpYXRlayxtdDgxODgtbWVtb3J5LXBvcnQuaC7CoCBVc2lu
ZyBkcml2ZXItbG9jYWwgaW5kaWNlcyBvcgo+IGtlZXBpbmcKPiBTTUlfTCpfSUQgYWxpYXNlcyBp
biBhIHNlcGFyYXRlIGR0LWJpbmRpbmdzIHBhdGNoIHdvdWxkIGF2b2lkCj4gYnJlYWtpbmcKPiBj
b25zdW1lcnMuCgpUaGUgc2VwYXJhdGUgRFQgYmluZGluZyBwYXRjaCBhZGRzIHRoZSBNVDgxODlf
IHByZWZpeCB0byBhbGwgTEFSQiBhbmQKcG9ydCBtYWNyb3MsIGluY2x1ZGluZyBJRlJfSU9NTVVf
UE9SVF9QQ0lFXzAuIEkgdmVyaWZpZWQgdGhhdCB0aGUKTVQ4MTg4IGFuZCBNVDgxODkgaGVhZGVy
cyBjYW4gYmUgaW5jbHVkZWQgaW4gZWl0aGVyIG9yZGVyLiBUaGUgbnVtZXJpYwpJRHMgYXJlIHVu
Y2hhbmdlZC4KVGhlcmUgaXMgbm8gTVQ4MTg5IERUUyBpbi10cmVlIHlldCwgYW5kIHRoZSB1cGNv
bWluZyBNVDgxODkgRFRTCnN1Ym1pc3Npb24gd2lsbCB1c2UgdGhlIG5ldyBwcmVmaXhlZCBuYW1l
cy4gCgo+IAoK
