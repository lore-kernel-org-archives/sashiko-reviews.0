Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029321;
	b=XLyxzJBWP7//h8LPUoB7EhUyVmUVTTG8gsUzfSZwKuIP8zYYILABKO4JSqXPxe/YYG2M
	 Rz4uRYnGQRGpK26EAchJ//DcrhjFN9pkV9X8gVfILO2661eXrJdLLN9zZnqmu0/O+qzBy
	 HO5zhnQEZNqnBihkpa5zoYqhEcJs86G1uphwXf8PIGJbZ4vNHq4/aYlptoaHlUTS6ocgq
	 1qsYmMBSotvkWkaEPNs99kl1yV1hfS0JK5W1aim3mMLhVMZ+yF6WFHzzIcotwrokTtD7W
	 w/2rUxteqGYsPf1S8XriuQraygNVf8lbMDgkwUBEoKNoumPP8urebowCAkDp9djEFQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029321;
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
	bh=Gr2A7DpXlMeewgDtl2hB8QNXicKITpaYNTg3qbWYqHw=;
	b=SyafRrLKDPZmOJfKr3OwdKiVFrsZjCIFXvheM0blEJN6pkW3Oh+mGPdby56CIWi6LEEz
	 Ue42ohPTPHJtexZHaNgIVEHOhUQAZqK0QiwcHftcyFp7fS3KycY1dQHus3hy29tHoPFpp
	 N/w2EXTDZ/n2l09m3QBOj9bdSxKAIspt5YSmhn+01BlB6k94vf7OsuQScYLHdyzQWYOls
	 mRKwaORik3g9g7aRcwglkbZ/9Rba93AjEUTjYYLKP6YZ8F2lq4JfH6Dd8JtBqQ2swURr1
	 a8DqYt6+DTzJjncPC3ME7Zrc3PzkPiVsVu8zhAHdPfju3Vp6550Trsl+RwzUNh1DPzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=M7gnz9Hn;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=rtRjr2xG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FBF60A5BE5
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07FBF60A5BE5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=M7gnz9Hn;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=rtRjr2xG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=Gr2A7DpXlMeewgDtl2hB8QNXicKITpaYNTg3qbWYqHw=;
 b=M7gnz9HnSzTOL1TulpACOby4/mmLkHhTKg3Vq51w37IWrel3n1+3/BSKeaJsAqeG1BrG/dvYH/67SJvKIf/zu792ixLpyNRDVh2pARKrDSClNCfj+locei+isFx27+K4XaoS6z7Y1xi8sF0QFSVbWmRb5mogA0PF2UGLN/M3IcUUxoVHVFiUBJKzgMbK3YOpAPrGJsXIeE8A069SVB1wX4NeSqbeZ2hzo0icWa+YJamVWsaji4AGnDgXHD4MBP1Fo55/57atR7jb96y7IT9PYLpBIo/F/ErTYGSqOZxcHLw10mTcljJ33vF26LhRRLRebstiNgfup2xag3xnkXttHQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020115.outbound.protection.outlook.com [40.93.198.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id D0587240059
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:48:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UZwpb0XYy2D6/vFRmSUcfJK7kLjyByPkewsHQV3Ak+Lzc+YRsO+fsDk4pCwnjR1iEhv82sICyynIfjo7t1mLkGLNasfKpV+8temYvDcEUA39oR3HfYOl+VwRAZII673HjPmXOFYV09WUu+Zwfz1x16l/EPuS+h4tcMNPyXaFL/3XAAG5CDgb+sgDE2slQz+hJoRc5fFfx59nBBwl4zeprp2w0WD4lVv84rQnEcORVaSBJPtpIcFX7S1yMRQj8mPhc+4ZVJ/VD8JmuBcF18o2JcRFaomoeJrwQRPPJCfaq1c0DPUXwIN8HInLASPG89WP1KP9tYYtkCkej9ET7Jr/VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gr2A7DpXlMeewgDtl2hB8QNXicKITpaYNTg3qbWYqHw=;
 b=go0ZYmvx4Ao2NaaYIAJ/ZUBHWPfeNZnExCKN1fRi63OGAbr/0ZQP6gvWDi4vYn0h4q3kPBy2j9A6QrQDuGLy48KElpiZCetKy9JB+8wnO+9Lqft1a2Qrk9ooK5PqCg/VC8/VYqkwvnQjpwhLFIAmaf8FmpGR1UYIjp2DzKyvJKF+EQoPNbFbGhM8c5xw3pFzcdv7fVIz82+LmeUCz6XqUE0SEzrWbt+ItbdEaiUeFcZixTQH/+BiQZWZ1edGr5Ag4dUNved32XUL0taB25+k79WNNDuCUaYZ4JmTy88R3BW/CPXTRMlr852bkRs5vflX7wfKIjkvfAXYInCJiQ4Ojg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gr2A7DpXlMeewgDtl2hB8QNXicKITpaYNTg3qbWYqHw=;
 b=rtRjr2xGwPWLOk+OsEiXskNBDrED4JC7qv/WV4ItcdGKN25n24xbw+iYxQaeCJx8aI236kyC2IDF5qZUamkBX7OsHD81gXHxFFXvXyJDO2nQmz2XDh/YXrF2UEEupUq53GDDlJkiHhdEXI9UoK+VGuwe9y7gaEkgCb3dz06SyThGmylY9HfdQfml11dTJ919tA0xpCdLNGuK1QZ1UC0cC4lyJl2wfd8jL1fQw4Rx+ZQqW12uMSe69Vqb9TkGFbHyVDA0N2wC/90d3Xbz6HdVTF4B5nyh1NMaffOxli6VsH6REvU5FdKq5QJD283as1AioCMoTzEX31ebjbBcrNWeWA==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:32 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:32 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v17 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Topic: [PATCH net-next v17 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Index: AQHdge74Je8ZjEY8MEO3SOCvCP9oDLdKbKUAgA4S94A=
Date: Fri, 11 Dec 2026 22:48:32 +0000
Message-ID: <20261211224832.7862-1-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-8-arouhi@sitime.com> <sashiko-outbox-246773@kernel.org>
In-Reply-To: <sashiko-outbox-246773@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: b0683f5a-61c4-4417-a50b-08df57d8e1f4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261026135527099003|261022113327099003|261102123227099003|261021133027099003|261022075727099003|261021135927099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261022115727099003|261026140227099003|261028144727099003|261026130827099003|261021130227099003|4143699003|10067099003|261009223027099003;
x-microsoft-antispam-message-info:
 9wrWAMnsteJofdKrw0pFY3HDH1WbQtXxkvMu1bp9wBPtpbkRdfbW9VPxKIpdQzoJYmitYsarmlMXxQ1UhLdUCOzDEMRLgGpt3UrX/qEEVUVs6Rb6CMTYT0+Y/LhKLSuXOEurRBpOPNFCg9AykYWHpoNRGi4ZBIXYkjrLmHT/+L7sUZjqOQQHn8NkW/rMuPBKWhTaJo3Q3OJyWsdZopKGwbMvBHyuFOfTj6M+gQKO4G3DWRO6ck9cyvvR4/wGcHPEkSm00YEqVg8awF+mKAuGUnHF9J8qFkTrjH8uGL6cj8osaLYppLT2TGsGz4DKsd2KDQc9KIhRXAVn2MaQUr/I2jlBOcSxGohPAVUT81ZvpMOuvJHTtmMSoOqESpmbsFl3bFrALWBedH+hkjc7nhbsSHG0kowAf0CA5tkfTmbhA7kr+LanvlncOHez9dbKRXQY9w5yHBhjfHfMqGxd/nBnvEr1CdMfW6cvXkZJ3T/63yMeL8Mk6bBcEN7IdAWePSNEFRwqFc9qHiZHdjM+Zfk4jJGtoC4yservE04f4aUNw8cJ9hNmNH8ftkr0urT3aodIaCw4zilWx2AIENFWR80cIRw5eHB3i1O1F8dB7y5HmiSRbKwHpohLfulazjuwpHps8OqZzRmPiJLayrhTr1qezVTgd0+kE7gTysyrkBuYzswgGrO2GlUQlcZ0ZCX0hZKRDlSsCSidzgVxQEfZxQ/jsyT7kHGV6weQ547OcPAvxNg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261026135527099003)(261022113327099003)(261102123227099003)(261021133027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261022115727099003)(261026140227099003)(261028144727099003)(261026130827099003)(261021130227099003)(4143699003)(10067099003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VEx4dnZwYWVsZ1YrY3hoUFd4NFRCSlhEZFRMZERWOHFKcFlFcFhZWDZienRK?=
 =?utf-8?B?VkxGRDNUb0tLUjk2cmRRTzJmWnptWW1NeU4vSjRrMytDMVVvQXlqMXpweUU1?=
 =?utf-8?B?bTR2M3g3L0xKUnhNZzMrcEl1YkFvRS9qMi9kZjU4NVVsMkU0bDlyK2xGc3oy?=
 =?utf-8?B?SUFzVUhkSC9YOVpqZXFUNFQ5dWo1dTdJOGlGN0UwUXhDaWVQMjgxd0V2Vlcz?=
 =?utf-8?B?UVNvTUEvQmNpTUI5RDRBeFYwREFqQmVVeGxQU3F4MmVkbG5leitxSXV3dmdr?=
 =?utf-8?B?Q0lyQlp2V2xGUXVMZEdGMVg0ZlB4NTFnTDhRU0QxS2xSZTlYZ2pxMHdIYW9q?=
 =?utf-8?B?cTZ4UmphWnk0d3ZnWFJCQzkvNjE5SUZ2QjQ2d2F0aTc5Z1AvWm5xQUpZSW9L?=
 =?utf-8?B?U1hzTkVxNzNUTmw1ZjBDSFl1SjVtWHAyZ1k2czBPTkN6TjRpSWFERDU3dzFt?=
 =?utf-8?B?ZnRpYjAzYVdGVEJLMU95Mk5Vd3hxaWI0K2NOZS94QTEzaGo3WlJ1cFF5K0kz?=
 =?utf-8?B?TTJnaUNQSVVxaTEvWTU5NFhYbE4wa3J3b0pPZ21zMEJQWWZtYTZWK240MFd6?=
 =?utf-8?B?TUc2MFhGTzVrd1ZDQ2NIQmlsZHRPb0NHcGl4UFI5TzN1aGk1Tmp5TkpyMzdx?=
 =?utf-8?B?L2JQdS9la09zWm9uRHE1NFg4cjE0MzN6Sm1zVmdwanJCUHJybU1YajBURDY3?=
 =?utf-8?B?eUlMYzZSMHNRSmoxZDVka3dDcVJVcEp4YmEvZkw4bVV6NHFMYmd3eEM5TTI2?=
 =?utf-8?B?RTdIano0U0pZM1FRMlZ3ajN4L0hJMnU4N2w0aXRxaXZrbEJsOWI3RXJGSUI4?=
 =?utf-8?B?eitsVzhzUVRybmo2b0VlYmJZYTlXRUtMOVpodllwS1MrbXo5aWMzNVlXTDZw?=
 =?utf-8?B?RFJublpYdzc5RGtFcjNsakMwNFhPQUtSS25nSTVWZ3ZPaEw2bUd1MDJXdkFz?=
 =?utf-8?B?L2VlNldrZ0REQzIxR1JRcFBHNXE5VXlXZmx2ZGw0WVhCbTZKcU1CRUk5UFRu?=
 =?utf-8?B?REU2U01yYS9YY2tRQlNsRFNuZ3RqY1ZvU0Vaem1SWDlmai8yZ2U0MDdoYjdY?=
 =?utf-8?B?SGlGNjZ0VExQbjAzRmFLMnh3dGJ3V0d5blVESVlSb0E5S1ZuSy92ZlFGOWNE?=
 =?utf-8?B?T1ZTWTZ0UHBqeG1XTmJ3VWsrdURMSk9rK1dPWnNPeEM1ZndKQ05iWXRWZ1p5?=
 =?utf-8?B?V0Qzei9XZTdRU0lqS3ZDRFNLdDFWUlRGbHNZbW5nb05uSmRrRm9Mb09mU040?=
 =?utf-8?B?SGhKSXJoK3JDdEF2Y1VTdUp1WWF2c01od1lydDJkM05GeG91Z1F5Zm9FbFg0?=
 =?utf-8?B?WlVTR1FBNThLZVlrdm5EWFdrNUdzUTk2YjRJaldKTWZGZDRlQVExNk81LzJV?=
 =?utf-8?B?OWNBLzFacUxtcnRpbHpxeDdKUjdYeDVyLzFoZDJVRGlGcXoxeGlWbCtQeS9x?=
 =?utf-8?B?d3l6TFNsb3FmbU5YckVnYXhoRkF5L3lEMFpvSlVYRnZCeGRMTDBMRGdEdEVV?=
 =?utf-8?B?eWJ0eXlRZTZDbTVxdTEvUjh2MnBLd0swdmo5T013cXkrcVZIbWNQQW9rLzE1?=
 =?utf-8?B?dTgwYjMvVmw3YjY1djkwUXlxZUE5NVlRWnJrazhWZDY1Wm5NSklPTUhtb0RM?=
 =?utf-8?B?T2JhRFVSaGIxUEx0K3RsRjJEcmxtVW5hYmxTa2JWc2hWYTBJWjNSSkFKWU9j?=
 =?utf-8?B?UHlwbmlvQ1g5RDU4OThLRkUxWlNmMkpyeVBKSlRrckQ3WWFlQkEvbTlwTkQ5?=
 =?utf-8?B?dFRwVW1hSml4NzlWZlpCdVJUWUI4Y003dzh5aUZYMmU3NHlrZ1RuMXcvZTZ5?=
 =?utf-8?B?TXJjT3hnSXM1NEhRSmZwb3ErbVBJNG9OZVlPU25DSEpEUlFLU0l6Mm1leVdW?=
 =?utf-8?B?MHBYUlYwcGdVZU9sSkRqWnlJejBrOE5nbUFaajFHRFNTZndqMnloQy9iSHdQ?=
 =?utf-8?B?S1FjdVRLZUFBeE5PNDJaUTNrVi9lU1BrM3Q2YnM3TVV1ZkR6K1cvMllvR0k3?=
 =?utf-8?B?dlVoek82SmZaQTdML2NyTEdyL1o3MXlkbEVoeGN4bWpBcmZQTzVJZklDS1I3?=
 =?utf-8?B?U2lHRk9xUDZZVHEwdnlLZkRJWkh6MWVXZVJlT1pQQXZxdEVVQ3Y3K0RPcUVM?=
 =?utf-8?B?YUQrekRpMHQ2TnViK2xHck5maU5pUmdBa1R5d092SzJjSjloSDlHdWRlcURq?=
 =?utf-8?B?d1JkS29uTmZQd09HK2lwVDdzRDBSK2tIVW93a2xMLzFyQ1lxRlNIMXNDdzNF?=
 =?utf-8?B?KzlRaGpFNXB4d2V0VDMyUDV5dU5SdDFTTFZTblJKcXQ3ZTdRYlAzNE1NSXgw?=
 =?utf-8?Q?RveTMAUVW0qN2DuZoP?=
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
	eeBKE0thYbieTE8pWbaBEiDeHLG1rHbLfQQZSxJno5I4DUYU3/BT/B0E5/fxe2lHeB//QxL5koMXzn2AbKoHepmah8wnr1eXpR8tHRUgq32YWW1tpym+lljXg9ffqdWExVE7rNYDXH1PitzmjJQHp0IWT1f5lNT2Zp5Klk8p8HNpiVDQTQgRlhZXXelrWboXY9JBVFP+WMkWPefBJpLd0Xd3hmFSZhqDh2ZevopDrVFhGsWId3bxziW0w7S/dmSqCpiDNKKQJUqcuTey0D3AkU1De2I3PZVPqj4GfBs/hxjQ6Sfgi/2r/Oyy36Y4bGZ45sxoZCuXia+IhoIyvHQbBA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0683f5a-61c4-4417-a50b-08df57d8e1f4
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:32.5181
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: U4kiHpAGOT+EDdmJk4d0Y0qqj4kJlbBi+Djs+gGdpgk/po3/t+U431lKQNL/IHX7Puu3GMcQqjsC7bwh2+qy1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029319-ZwbeCDEfopPc
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029319;ZwbeCDEfopPc;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gV2VkLCAwMiBEZWMgMjAyNiAyMzo1Mjo1OCArMDAwMCwgc2FzaGlrby1ib3RAa2VybmVsLm9y
ZyB3cm90ZToNCg0KPiA+ICsgICAgICAgICAgIGNoYW4tPmNmZ19rbm93biB8PSBCSVQoc3JjKTsN
Cj4gPiArICAgfQ0KPiA+ICsNCj4gPiArICAgbWVtY3B5KGNoYW4tPnNlZW5fc3Jjcywgc3Jjcywg
c2l6ZW9mKGNoYW4tPnNlZW5fc3JjcykpOw0KPiA+ICsgICBjaGFuLT5zZWVuX3ZhbGlkID0gdHJ1
ZTsNCj4gPiArfQ0KPg0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gRG9lcyBzaXQ5NTMxeF9wcmlv
X2NmZ19zZWVkKCkgbGVhdmUgc3RhbGUgZW50cmllcyBpbiBjaGFuLT5jZmdfcHJpb1tdIHdoZW4N
Cj4gYSBtb2RpZmllZCBoYXJkd2FyZSB0YWJsZSBpcyByZWxvYWRlZD8NCj4NCj4gVGhlIGluaXRp
YWwgY2FsbCBhdCBwcm9iZSBzZXRzIGV2ZXJ5IGJpdCBpbiBjaGFuLT5jZmdfa25vd24uICBJZg0K
PiBzaXQ5NTMxeF9jaGFuX3N0YXRlX2ZldGNoKCkgbGF0ZXIgY2FsbHMgc2l0OTUzMXhfcHJpb19j
Zmdfc2VlZCgpIGJlY2F1c2UNCj4gdGhlIGhhcmR3YXJlIHByaW9yaXR5IHRhYmxlIGNoYW5nZWQg
b3ZlciBzdXNwZW5kL3Jlc3VtZSBvciBvdXRzaWRlIHRoZQ0KPiBkcml2ZXIsIHRoZSBzZWNvbmQg
bG9vcCBjaGVja3MgY2hhbi0+Y2ZnX2tub3duIGluc3RlYWQgb2Ygc2VlZGVkIGFuZCBza2lwcw0K
PiBldmVyeSBzb3VyY2UgYWJzZW50IGZyb20gdGhlIG5ldyB0YWJsZS4gIFNldHRpbmcgc3VjaCBh
IHBpbiB0bw0KPiBEUExMX1BJTl9TVEFURV9TRUxFQ1RBQkxFIHdpbGwgdGhlbiBpbnNlcnQgaXQg
YXQgaXRzIG9sZCBjaGFuLT5jZmdfcHJpb1tzcmNdDQo+IHNsb3QgcmF0aGVyIHRoYW4gU0lUOTUz
MVhfUFJJT19NQVhfU0xPVFMgLSAxLg0KDQpUaGUgcmVwb3J0ZWQgcHJpb3JpdGllcyBkbyBub3Qg
Y2hhbmdlOiBwcmlvX2dldCByZXBvcnRzIHRoZSBzYW1lDQpjZmdfcHJpby4gV2hlbiB0aGUgdGFi
bGUgaXMgc2VlZGVkIGFnYWluLCB0aGUgc291cmNlcyBpdCBsaXN0cyBnZXQgdGhlaXINCmVudHJp
ZXMgcmVsb2FkZWQgYW5kIHRoZSBvdGhlcnMga2VlcCB0aGVpcnM7IHYxOCBkb2N1bWVudHMgdGhh
dCBhdCB0aGUNCmZpZWxkLg0KDQo+ID4gKyAgICAgICAgICAgbWFudWFsX3JlZiA9IGNoYW4tPm1h
bnVhbF9yZWY7DQo+ID4NCj4gPiAgcmVjb3JkOg0KPiA+ICAgICBjaGFuLT5tYW51YWxfaW5wdXQg
PSBtYW51YWxfaW5wdXQ7DQo+ID4gKyAgIGNoYW4tPm1hbnVhbF9hbnkgPSBtYW51YWxfYW55Ow0K
PiA+ICsgICBjaGFuLT5tYW51YWxfcmVmID0gbWFudWFsX3JlZjsNCj4NCj4gW1NldmVyaXR5OiBN
ZWRpdW1dDQo+IFdoZW4gYm90aCBTSVQ5NTMxWF9NQU5fSU5fU0VMX0ZST01fUkVHIGFuZCBTSVQ5
NTMxWF9NQU5fSU5fU0VMX0lORElSRUNUIGFyZQ0KPiBzZXQsIGRvZXMgc2l0OTUzMXhfY2hhbl9z
ZWxlY3RfZmV0Y2goKSBwb3B1bGF0ZSBtYW51YWxfcmVmIGZyb20gdGhlIGxvdw0KPiBuaWJibGUg
aW5zdGVhZCBvZiBsZWF2aW5nIGl0IGFzIFNJVDk1MzFYX1JFRl9JTlZBTElEPw0KPg0KPiBBdCBw
cm9iZSwgY2hhbi0+bWFudWFsX2lucHV0IGFuZCBjaGFuLT5tYW51YWxfYW55IGFyZSBmYWxzZSwg
c28gdGhlDQo+IGZhbGxiYWNrIHRvIGNoYW4tPm1hbnVhbF9yZWYgZG9lcyBub3Qgb3ZlcndyaXRl
IHRoZSBkZWNvZGVkIHZhbHVlLiAgSWYgdGhlDQo+IFBMTCBpcyB1bmxvY2tlZCBvciBpbiBob2xk
b3Zlciwgc2l0OTUzMXhfZHBsbF9zZWxlY3Rpb25fc3RhdGVfZ2V0KCkgd2lsbA0KPiByZXBvcnQg
dGhhdCBwaW4gYXMgRFBMTF9QSU5fU1RBVEVfQ09OTkVDVEVEIGV2ZW4gdGhvdWdoIGluZGlyZWN0
IHNlbGVjdGlvbg0KPiBpcyBhY3RpdmUgYW5kIHRoZSBzZWxlY3RlZCBpbnB1dCBpcyB1bmtub3du
Lg0KDQpZZXMsIHRoZSBzYW1lIGlzc3VlIGFzIHRoZSBuZXRkZXYgYm90J3MgZmluZGluZyBvbiB0
aGlzIHBhdGNoLiBJbiB2MTgNCnRoZSByZWdpc3RlciBjaG9pY2UgaXMgZGVjb2RlZCBvbmx5IHdo
ZW4gdGhlIFBMTCB0YWtlcyBpdHMgcmVmZXJlbmNlDQpmcm9tIHRoZSByZWdpc3Rlci4gT24gdGhl
IGluZGlyZWN0IGNob2ljZSBvciB0aGUgc2VsZWN0IHBpbnMgaXQgaXMgbm90DQpyZWFkLCBhbmQg
dGhlIFBMTCBrZWVwcyB0aGUgaW5wdXQgaXQgbGFzdCB0cmFja2VkLg0KVGhpcyBlbWFpbCBtZXNz
YWdlIGFuZCBhbnkgYXR0YWNobWVudHMgYXJlIGZvciB0aGUgc29sZSB1c2Ugb2YgdGhlIGludGVu
ZGVkIHJlY2lwaWVudCBhbmQgY29udGFpbiBwcm9wcmlldGFyeSBhbmQvb3IgY29uZmlkZW50aWFs
IGluZm9ybWF0aW9uIHRoYXQgbWF5IGJlIHByaXZpbGVnZWQgb3Igb3RoZXJ3aXNlIHByb3RlY3Rl
ZCBmcm9tIGRpc2Nsb3N1cmUuIEFueSB1bmF1dGhvcml6ZWQgcmV2aWV3LCB1c2UsIGRpc2Nsb3N1
cmUsIGNvcHlpbmcgb3IgZGlzdHJpYnV0aW9uIG9mIHRoZSBpbmZvcm1hdGlvbiBpbmNsdWRlZCBp
biB0aGlzIG1lc3NhZ2UgYW5kIGFueSBhdHRhY2htZW50IGlzIHByb2hpYml0ZWQgYW5kIG1heSBi
ZSB1bmxhd2Z1bC4gSWYgeW91IGFyZSBub3QgYW4gaW50ZW5kZWQgcmVjaXBpZW50LCBwbGVhc2Ug
Y29udGFjdCB0aGUgc2VuZGVyIGJ5IHJlcGx5IGVtYWlsIGFuZCBwZXJtYW5lbnRseSBkZWxldGUg
YW5kIGRlc3Ryb3kgdGhlIG9yaWdpbmFsIG1lc3NhZ2UgYW5kIGFueSBhdHRhY2htZW50cywgYW5k
IGFueSBwcmludG91dHMgb3IgY29waWVzIG9mIHRoZSBtZXNzYWdlIGFuZCBhdHRhY2htZW50cyB0
byB0aGUgb3JpZ2luYWwgbWVzc2FnZS4gVGhhbmsgeW91Lg0K
