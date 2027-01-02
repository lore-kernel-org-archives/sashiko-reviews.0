Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.127
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798898535;
	b=V844kNi0tgTtegnyEShdOTbv4Ye8bUHSG2taT2KE1TxksGez1cZhY1wdANDgILuv4+/s
	 vjKIGFq8OOlE7CsPYhJKCZ8Q79HrOXnxyLyD8zf02HIk00t/Tt5N7X+xXCJBnyw261DoO
	 ZLnDKySmdMd8zbIRIc1SMeWk3Nz9hHr1kj0Lx6nCDX6ue5SOAj5koL8nK6vj10NnG7Azj
	 HAyrzoDTpFEnvAWqXM1TOLa4hl453mEWbzavjkm3ernA/3hK0oh0UJXuz2Tn+FiUp2o/9
	 +t9wjqlLe0QNW42uRgkKq20ZXLLZBxrUg2/pNDpsugKVx3o9DxhqmPwfnQ0ILIAfFiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898535;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cYP1785lxXDhUvNXoFy8RK6NPeBRPhXPQWRohw+Gr8Q=;
	b=M4ymqp0Tu81prpqmsimwxGjcV/gLqG9ppfVEidF5VAeif1U/74JEK7pxG78X/VSfKsn/
	 ZVm0tAkUPg6AuUE+MatgBm3lKj3Sy4DdIefWX8XxofEXu56cEQtkrxHM2U54aslduyZk1
	 mjXlDD+w4+QgluzsiINyPvxJwmb/BIKU/90sGaigF3dUBhWDd8xEaw3Hits3RTUbLwt+h
	 YR44bTvFhb645Otu2Z9dYg5XOBRoV+rSBC9x2kW+HY80IAMSwxKCZ2TM82y1lioBx565Q
	 RSOsLrc7+x6P4sq/yjgEzCPgZoZA4U+1CMlvNtkqjFYwbm4VDJQ8BcOOaQfKhbOCR0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cantab.ac.uk;
	spf=pass smtp.mailfrom=cantab.ac.uk;
	dkim=pass header.d=cantab.ac.uk header.i=@cantab.ac.uk header.a=rsa-sha256 header.s=selector1 header.b=g4b+VITY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.127
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022127.outbound.protection.outlook.com [52.101.96.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9023D606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 14:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9023D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cantab.ac.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cantab.ac.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cantab.ac.uk header.i=@cantab.ac.uk header.a=rsa-sha256 header.s=selector1 header.b=g4b+VITY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=snB3/otUM0GNDzHvGOEK7mA8Of5AsFF4VsR+ECsRfJQSKbzgnJydHxaRy28J45xPA6f/dOP6AKWzGdh/Rt3S+HDrEutbvQyxINDQpda8lx1P2yIJUtVcj47R4++Z30MqEQNxZto8JC/+LUAwJBBa+MyQwCNN9kDUy/8UmravtpcdtlH8S9KDpBpZ5c9EK6qfmGKHlMwAzkEtFNhHSWL+8PHqr0MnA8AS4aJYZJ0LUs/Y9N1XyVJde6rAGXsxidRRSCo6i32aJelLN/rXZWnhcZLxrctzxcV0gRQ+K4bm2BiY5UKHBe9zsd+/vU6XQQpdQ9OUepaWYnUZ9pKHiFZMPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cYP1785lxXDhUvNXoFy8RK6NPeBRPhXPQWRohw+Gr8Q=;
 b=tEAggMzHEKhffR8FYCtZybAhrEsfQCO8zRM3H3yHLU3Dg0zYaWIIb+pEDJDiaRbV1+LJ//crHwbcAlCBUAEaN/m05GjAaqFn2nS3sEpMmoC4Jo4+oDYl+Uf+FAkqn2aY2lcBYFgang6FdlzwIqixXlYeujEzMxSQBy6GhA6tUrBq9hVRQRfAng7pgLB0GQkmO6IVWwkHzVZUK8YYAISyuzb9vYxPr9SOuP95hDdSTKzrG6eKXJtxbbS3wbelrBABeMwlYPYsbiXjBR1aPNmab6QvCB7wclo+zGcirhr53jZ5eKWHRGNaWoGWi6ZOy9z8tYuyMQ7JvWyKxE6F3j4Ggw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cantab.ac.uk; dmarc=pass action=none header.from=cantab.ac.uk;
 dkim=pass header.d=cantab.ac.uk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cantab.ac.uk;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cYP1785lxXDhUvNXoFy8RK6NPeBRPhXPQWRohw+Gr8Q=;
 b=g4b+VITYE1e+97FfRMAjlpd3Te/+BDIxwLKGhkrv8jIdOtaEcGKl7WzDf33n7iqaA/2ShLVTFIfU5KF2eZxyCe1wRZVn8HdO7o9S5mW3hSH9mB2YOoNVWNT6pSC45LJKlLTpyzHrq/2Ni3XPOXz8vkWOP92pcNEm3dXX7DOm/NPC/scVcvks/GX5W/IRmUY5CQNPRt1n9Kj+pnqct/XKul3JT8+/tChoLo4LdQP/EAvdG5bsAOZyzmmjGpfk3VZ+JY9uzWuWl4uBuS5mTelmUjivJbFBo1ElodT5+lhpr6cKjS6vQmf5C/2LZpbSL9lqPO3r3T5m2Ywek2ZMP8DXvw==
Received: from LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:163::7)
 by CWLP265MB6706.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1eb::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.3; Sat, 2 Jan 2027
 14:02:05 +0000
Received: from LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM
 ([fe80::9056:601b:4b5b:edee]) by LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM
 ([fe80::9056:601b:4b5b:edee%3]) with mapi id 15.21.0804.003; Sat, 2 Jan 2027
 14:02:04 +0000
From: Thomas Xuan Meng <txm20@cantab.ac.uk>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>
Subject: Re: [PATCH 0/9] xfs: don't let I/O use the old blocks of a CoW after
 they are freed
Thread-Topic: [PATCH 0/9] xfs: don't let I/O use the old blocks of a CoW after
 they are freed
Thread-Index: AQHdmr+kvEOldPPukkyqu7nXLxJMWrd6TiUA
Date: Sat, 2 Jan 2027 14:02:04 +0000
Message-ID: <29F4244F-E65E-4687-9A84-78986C9711AF@cantab.ac.uk>
References: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
 <sashiko-outbox-295487@kernel.org>
In-Reply-To: <sashiko-outbox-295487@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cantab.ac.uk;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO2P265MB3102:EE_|CWLP265MB6706:EE_
x-ms-office365-filtering-correlation-id: 5c9cfc5b-a447-43f7-d91c-08df68d8fb5a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|10070799003|786006|23010399003|366016|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 2xcXTk6MpLTuej15f2aVCXs2Kb2+iKNitssXMyh1Nwgller0k4Vk3u1Z1OThegUOAG1C3Ige+5I4plQAzMTwJTSyDmesM03fLNQs+aweUl1QEuu8e5tY/VXppclSADNLhskhjctFRmsOLcyRKX8M24NkbOVysY6WRpZGY51DLdRy6M/uCTP3yYFP/SXIp4/H8udlQpf0itY01cnM6LU4eT9QrwQDLXu7Tu7AsbXGZs8QtqL3TNliSb0Ebf/Gh+EQEWoZheObCdKG4iM8hAyuc+hhc0Z8TTMCdz5yE6FbBIJNa84GqJ9ILpwE1dQW3Y5FNTyC/+iCoe0TZL+Na+c3ZJ32jlbQ9R71h/kp+pisqOSrrakmrnFNELHI7b3fEx7ZBygXGEeaDexUIpGz//ci/2xI2l7uJ2TwPRCHc2VR83tStlKB+AJko6PP6ai08FJ7T6q106Pbr2+21iNPf7PndcBpLnmXXsRaTQjYmcgm14v5Yxt4bQ3paZtmzcGzrZK2E5LgHNa+FiAl4MO1xozazi26EOQDxXUIuzir/gC2D6MYqJwOlWUiiGR8WeNJ8skeih5kp1yYjzSXig/FwS2Gawyo/k/mscDbyTCpErEc4QtRykhco+s74OXKAVHFulBqRHiJ+offjpGTVVpAOvnTvqXVwODHExhzDOdqfDeUBQw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(10070799003)(786006)(23010399003)(366016)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cGlKRkVnbFQrVktRR0U3QjE4NFlhM05RVjFCQ3I0eDJ0NkxuQlF0UWFMRUla?=
 =?utf-8?B?SXJubEtNWWh2bXBhRU5tbU5DNkNpdEF3SHFGemZvUVFVRGlJUTVWanBuWFlX?=
 =?utf-8?B?RzJ3M25RSGllN01pV1ppaGs3MmtRVDhoNHJJdGNVaDBvQ1RRQVZCSlRldDFD?=
 =?utf-8?B?OVdJcG0zUWlEeThtWTU2clJZbUdVaGpna1BKcGJBQ2hoc2Y2L0djSExTck9R?=
 =?utf-8?B?K1lZblE0YXVVbWl5V0F0SWhKY1AwZlc1aU5pL2ltcTlJRUkvQzJqNTFXc2py?=
 =?utf-8?B?WVVRM3Y5QytUdkhNWVByQTVOcnRsaE1SNW1MZEFpMUtDRk44QzNLREtZNS9V?=
 =?utf-8?B?WHNHSXFTWVFhL21nVmQvbWptcWE2cFp5VXJyQXR0YUtUcE1SNE5jTFpzUlNE?=
 =?utf-8?B?a01rbUphMHppUWpYdjF6ZTg5NGV5bkgzNFZ1dHNRaXdLK3FOL3Rzc0xtN0lD?=
 =?utf-8?B?eDlNeUJWUmMvVm1XdkZFWTlCN2g0V2E5V201MDFFRit4dXQzbTF2c1RUSHZL?=
 =?utf-8?B?emlvZUwyU3VBckRpeG5YREhDQW1WZU5BZEttQzRZMFJlUG9zcGNxcmdydVNo?=
 =?utf-8?B?OGdhdFRxVlM0WGZQM2hodTF3cTJaZ2dkTkg0U0lXd3lZaXNZRHB4MU1QOU5K?=
 =?utf-8?B?MnFXVGJSSllobFdpQ1MrcS9FL29CNjJnbktoNEdjcEMzOHBlVUlsUzV1enpQ?=
 =?utf-8?B?RWRFSi9Rc2hVdi9Vdmg4RTBWV3VEMG5MSkN5YjMyN1Q0RHcwM0h1WHpJYU01?=
 =?utf-8?B?MXpHV2UxNGhWTWlpVDB2NnVDSVB2bVh4TDVJRXNLS1Q0emNEVGlVdzJyRFBw?=
 =?utf-8?B?dGxoWHNDU1lsOU9HVHFLTE5wa2Z6WSt5REc1OHk1ZXNJbm9oZ0xPN0o3SE9u?=
 =?utf-8?B?Rnd5Yld6OHpmMjdlbWVDcXBEZ3N0YkNIbXUyY0tYSGt5RDJSRWUrS1lUNDdt?=
 =?utf-8?B?SmwwV005aDNQdVhPclZmeUtiRkNYeHljZTVvME9wVEtBRmlMVEZBRXdKL0No?=
 =?utf-8?B?OXk4Vy95Q0dmN3M2VTliZE43ZzZyaHdDOTdIb01hcGdmckIxZVkyTnBSVHZI?=
 =?utf-8?B?OXBiVWk0Rzl3SkwwS3dxVTFmOEhRZ2lSM0ZvZHBjdGJlV0VnK1MwVXdJQTFp?=
 =?utf-8?B?Y0pxYTA3dFVCMnNqejJ5QWhlSEF2L05Cc0pRaEkxQmNWNXFxT21FaUxMV3lz?=
 =?utf-8?B?OFgyR1V3UFlhTU02Uk1HbHBJdGxnRUlmbU0rNkxMY0NaeEtaWXhlVVlOYkJs?=
 =?utf-8?B?c2FkRkF6aFkyd3FuZGdlalAwdk1zeEdWUDR5dnN0UGl4eDJnOEJkSzdPbzBN?=
 =?utf-8?B?VWZjNERVKy9pbmUzNGp1azVtOUsxYjBlcFBObjlDS2lRN3FVUEFHUG84bGEx?=
 =?utf-8?B?dUNUUjZlUFNReHFiQTQxNUliSFlYUWZ0ODdjcytvUWxxbnh6NkloYlZDSXVZ?=
 =?utf-8?B?cmFMRjlaY0xTVTF2SFpyM0Jta0lkSnc3OVN3Q0p4SHlnUG1rRGRnanBhNUVi?=
 =?utf-8?B?RHF3N082anB4RDZLZ0cvWktyWE0xditjd0xuK2YzYlRwS0RiY0ZWd2JoQ09G?=
 =?utf-8?B?aTR1RDE2QmllMXk3RjNFU0NRVkN0Q2VGSDFzc0lpTHJZZXdqTnJ1NjRWQUcx?=
 =?utf-8?B?R21Qdzl0T0ptdmUxRVRqT2ZmUzNSTGFSam9wUHlxYlNLWVE2eWRwNnVaUzRZ?=
 =?utf-8?B?ZWc2bFR3Tm1MY05sRy9HbmJIaVZQMFAwZDlLT3NxRXU1L2I1bDRpMkM2bHNM?=
 =?utf-8?B?dG5kS0wrUFRXMmlsTVFPOUdoYngrR05NaHJRTWVYWldMOW85WjgvbDNoUXh5?=
 =?utf-8?B?K3ErUzczKzZqS0NHaWtyWURsMGlyZW1XZHpLUUVrbXFyQkN0VGpTWTJzdld1?=
 =?utf-8?B?aFBEUnc4cmVaeFgrQ21vVE5Ca3BhKzlsUDkxODhHTXpkSkJHRmZhZ3Z1VGNN?=
 =?utf-8?B?MHd5NzluWFdNa2tEbGtPcFhYZjg5NzlHeWVwNGZZejVZWDZ0VHV6ejF4UkVE?=
 =?utf-8?B?aUpMT28yRTlMSEdVVjc5TTVrNk4xTDkxajN0aXgvUnRvT091ODZqTjY1NVUx?=
 =?utf-8?B?c29hSm9wbTZObjhLaWxaWlVUK09VWS8wZEcrOVVzcU96YnRrQ2lraDBPRllR?=
 =?utf-8?B?VExDNmE3alU5NmQyVG02cVkySktUTGxRek1nZjVZSElJL2FJTXRlYVJzZzBs?=
 =?utf-8?B?bXgxd2pmRU42RkMxeVJmbnF0cHRGQ2U2d1ZiSEZCRVhzOFNDTnJoUEROU3F2?=
 =?utf-8?B?OVFHL2FNZk9HTDRNWXd5NmNraFJVSUE1M0NBSUFxWnN6UE1JT1UrckhmaXJw?=
 =?utf-8?B?MlN2TWVtTjExL3BPa09BS3JTanVRbE0yUEdQMVE5S3J1Z3FWT2VZdi8zczUv?=
 =?utf-8?Q?yMdVDArpgn49x/J+7/5IbC1qWT1jenax4Wr8k4OXmsOmQ?=
x-ms-exchange-antispam-messagedata-1: ZSF+hfo+PfmzyQ==
Content-Type: text/plain; charset="utf-8"
Content-ID: <1961268F88DDA24F9A0E9031B8546F43@GBRP265.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: cantab.ac.uk
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO2P265MB3102.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c9cfc5b-a447-43f7-d91c-08df68d8fb5a
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 14:02:04.8663
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 49a50445-bdfa-4b79-ade3-547b4f3986e9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UNtRJuHKUlfmhWMJ/Y9cgkKGwA35dRX/eM3zTGbOo7HEeBHZRHLwZklHxuA3u0sTTqb37AO7sFluipmJMxxQRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB6706

VGhhbmtzLiANCg0KSSBoYXZlIGNoZWNrZWQgdGhlIGZpbmRpbmdzIHJhdGVkIEhpZ2gsIGFuZCBJ
J2xsIHNlbmQgYSB2Mi4gDQoNCkl0IHdpbGwgZml4IHRoZXNlIGZvdXI6IA0KDQotIHBhdGNoIDM6
IHRoZSBtaXNzaW5nIG1lbW9yeSBiYXJyaWVyIGJldHdlZW4gYWRkaW5nIHRoZSBDb1cgZXh0ZW50
IGFuZCB3YWl0aW5nIGZvciB3cml0ZWJhY2sgDQotIHBhdGNoIDY6IHRoZSBvdmVyZmxvdyBhdCB0
aGUgbGFzdCBibG9jayBvZiBhIGZpbGUgb2YgdGhlIG1heGltdW0gc2l6ZSANCi0gcGF0Y2ggNjog
dGhlIHBvc3NpYmxlIGRlYWRsb2NrIG9uIHRoZSBpbnRlZ3JpdHkgYnVmZmVycyANCi0gcGF0Y2gg
ODogdGhlIHJlZG8gbG9vcCB3aXRob3V0IGEgbGltaXQgDQoNClRoZSBpbnRlZ3JpdHkgYnVmZmVy
IHNpemUgaW4gcGF0Y2ggNyBpcyBub3QgbmV3LCBpb21hcF9iaW9fcmVhZF9mb2xpb19yYW5nZV9z
eW5jKCkgZG9lcyB0aGUgc2FtZSB0b2RheS4gVGhlIGNvc3Qgb2YgdHJhY2tpbmcgcmVhZHMgaXMg
a25vd24sIHRoZSBudW1iZXJzIGFyZSBpbiB0aGUgY292ZXIgbGV0dGVyLiANCg0KVGhlIEZpeGVz
IHRhZyBvZiBwYXRjaCAyIGFuZCB0aGUgb3JkZXIgb2YgdGhlIGNoZWNrcyBpbiBwYXRjaCA1IHdp
bGwgY2hhbmdlIGFzIHN1Z2dlc3RlZC4gDQoNCkknbSBzdGlsbCBnb2luZyB0aHJvdWdoIHRoZSBv
dGhlciBmaW5kaW5ncy4gVGhlIGdlbmVyYWwgYXBwcm9hY2ggc3RheXMgdGhlIHNhbWUsIHNvIGNv
bW1lbnRzIG9uIGl0IGFyZSB3ZWxjb21lIGFscmVhZHkuIA0KDQpUaG9tYXMNCg0KPiBPbiAyIEph
biAyMDI3LCBhdCAxMzo0Niwgc2FzaGlrby1ib3RAa2VybmVsLm9yZyB3cm90ZToNCj4gDQo+IFNh
c2hpa28gaGFzIGZpbmlzaGVkIHJldmlld2luZyB0aGlzIDktcGF0Y2ggc2VyaWVzOg0KPiANCj4g
LSBQYXRjaCAxOiBubyBpc3N1ZXMgZm91bmQuDQo+IC0gUGF0Y2ggMiAoInhmczogZG9uJ3Qgd3Jp
dGUgb3ZlciBDb1cgZm9yayBleHRlbnRzIGluIHBsYWNlIGJleW8uLi4iKTogMQ0KPiAgcG90ZW50
aWFsIGlzc3VlICgxIExvdykNCj4gLSBQYXRjaCAzICgieGZzOiBkb24ndCBwcmVhbGxvY2F0ZSBD
b1cgYmxvY2tzIG92ZXIgYmxvY2tzIHRoYXQgZC4uLiIpOiA2DQo+ICBwb3RlbnRpYWwgaXNzdWVz
ICgxIEhpZ2gsIDUgTWVkaXVtKQ0KPiAtIFBhdGNoIDQgKCJ4ZnM6IGtlZXAgb3V0IG90aGVyIGRp
cmVjdCBJL08gZHVyaW5nIGEgQ29XLWJhc2VkIGF0Li4uIik6IDMNCj4gIHBvdGVudGlhbCBpc3N1
ZXMgKDMgTWVkaXVtKQ0KPiAtIFBhdGNoIDUgKCJ4ZnM6IGRvbid0IHVzZSB0aGUgQ29XIGZvcmsg
Zm9yIHdyaXRlYmFjayB0byBub24tcmVmLi4uIik6IDENCj4gIHBvdGVudGlhbCBpc3N1ZSAoMSBM
b3cpDQo+IC0gUGF0Y2ggNiAoInhmczogd2FpdCBmb3IgZGlyZWN0IHJlYWRzIGJlZm9yZSBDb1cg
cmVwbGFjZXMgdGhlaXIuLi4iKTogNg0KPiAgcG90ZW50aWFsIGlzc3VlcyAoMyBIaWdoLCAzIE1l
ZGl1bSkNCj4gLSBQYXRjaCA3ICgieGZzOiB3YWl0IGZvciBwYWdlIGNhY2hlIHJlYWRzIGJlZm9y
ZSBDb1cgcmVwbGFjZXMgdC4uLiIpOiA1DQo+ICBwb3RlbnRpYWwgaXNzdWVzICgxIEhpZ2gsIDQg
TWVkaXVtKQ0KPiAtIFBhdGNoIDggKCJ4ZnM6IHJlZG8gQ29XLWJhc2VkIGF0b21pYyB3cml0ZXMg
aWYgd3JpdGViYWNrIGhhcyB1Li4uIik6IDYNCj4gIHBvdGVudGlhbCBpc3N1ZXMgKDEgSGlnaCwg
NCBNZWRpdW0sIDEgTG93KQ0KPiAtIFBhdGNoIDkgKCJ4ZnM6IGRvbid0IGNhbmNlbCBDb1cgZXh0
ZW50cyB0aGF0IGRpcmVjdCBJL08gbWlnaHQuLi4iKTogMg0KPiAgcG90ZW50aWFsIGlzc3VlcyAo
MiBNZWRpdW0pDQo+IA0KPiBEZXRhaWxlZCByZXZpZXdzIGhhdmUgYmVlbiBzZW50IGFzIHNlcGFy
YXRlIHJlcGxpZXMgdG8gcGF0Y2hlcyAyLTkuDQo+IA0KPiAtLSANCj4gU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjcwMTAyLXhmcy1jb3ctZnJl
ZWQtYmxvY2tzLXYxLTAtMTljZDNhMzA2YzVjQGNhbnRhYi5hYy51aw0KDQo=
