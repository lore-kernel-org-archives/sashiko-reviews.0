Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795909072;
	b=N/TkXjbQQWWPbySEuX3OGDsqwuOcQylA3iy1nMPjnUEM62d0opB2ztzqVdw6FvqfbYwA
	 xOo2eKZ9un0OJevrmFvQNxlsnluLrWY+SKi5oBLMr84/SvdzwB4nJxmJ9RVe3Z0lx2byP
	 N/vIRsdJVje22HG0/8Hr6/tXCWsYY7LS33Dbo7WclVV9qy+3QOoV2BP3kYZNDWaSLEgvQ
	 GIFGyvHSNU92mmqigbIaQBUy0X1Wf4GZewrdbrJPyFH/GCxDm2kNFwgLPVnnVb5Kn0+3e
	 zXwBVK7rnuKECaG7+W8Ezee1Os7xUwAmIbm8dFITeFfFngClvUOiMveZ0IxLdWozzMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=idHTsNAnRbEXXFz3i3I6m5WCQAXJxqwaATdFfqZFH+I=;
	b=QwAnjhjKJGO9GY3zB8DufiVlYQXMQ3S6eHaJC9FWVbQZnki5t6I5xS4NDp+B4QvpgHN6
	 /8yoy/diMEvo1xPbqWi/5+0OphuR9oThPdma6GByagH9Dv4vERL0Wx3JBAUETOGt8+kmN
	 ZYlteCvWnCpBMuqraCCIoWJiBrbav+B3BLms0TZBvh6cbFENq4j6m5sUs64jsMSD1k8NV
	 bvHtqXzpjJZVPKBZW9qxh5PGeXJ4/qGWANqGMS11f2CEp6FDJHYxN59FcmmmSz9y9ORr9
	 wKJYu1YtatfjNPoJNyxJs/8TQeQNEIU5iQN6nyUqLLHDRmVsada0/yy7+doDRcpA8CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b="JOnb0o0/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21B1606A31C;
	Sat, 28 Nov 2026 23:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21B1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=JOnb0o0/
Received: from pps.filterd (m0150245.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASJ9IKG3221947;
	Sat, 28 Nov 2026 23:37:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pps0720; bh=idHTsNAnRbEXXFz3i3I6m5WCQAXJxqwaATdFfqZFH+I=; b=JOnb
	0o0/6rdxDJpmO1/bG5LFsxKfgxNMwA27oNZBNPFCFW0H5s+LCS36zxKQwG1Miazp
	AXzviwWESJFd7OFIs/XtaWnqQGDLAZEQB19MqsiUXXNeTpOxzEy2FMBI3mARLyJk
	AUKkKel8k/iR3DpLjKyYiGPj2cfgLks3htKXY1C9wjXL5uI2qhZth8GooGsX5pQc
	jUzYps/zxposrURc/6HwrgVuX+X61aoXTU2LbSUwF9SKsqFIOBvS7wCJrynN56Jo
	SupRCWmtR0qd7GvcXTXhUKDZp3YDpRVPhVhEEGZmTHJgwjt52/af+ZOqS0I/zVIz
	W34Tf/WN4CjrEoj72Q==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4j7r5bqbcs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 28 Nov 2026 23:37:35 +0000 (GMT)
Received: from p1wg14923.americas.hpqcorp.net (unknown [10.119.18.111])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 66C8580044C;
	Sat, 28 Nov 2026 23:37:34 +0000 (UTC)
Received: from p1wg14926.americas.hpqcorp.net (10.119.18.115) by
 p1wg14923.americas.hpqcorp.net (10.119.18.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Sat, 28 Nov 2026 11:37:34 -1200
Received: from p1wg14920.americas.hpqcorp.net (16.230.19.123) by
 p1wg14926.americas.hpqcorp.net (10.119.18.115) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Sat, 28 Nov 2026 11:37:34 -1200
Received: from DM5PR08CU004.outbound.protection.outlook.com (192.58.206.35) by
 edge.it.hpe.com (16.230.19.123) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Sat, 28 Nov
 2026 11:37:33 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NgtP7CpyKmnGz6+mGz/cc13f6pDM+WhQvli6XLelT5XPurHRpNeF4h94ojB3t3QoaUzWNmqRXLL8YG9Gs7A/aTkVYq6Xj5j5199GiuCBF60TMXCvNUepZ1fM9o2ef9MhAIv3jNzKMIhid6MxEsXq41tcKCajG8WNlMU5MZA18KnSm0fjDZtpBcT5lVW8zzNUtFT8gl68TUWy5fBatBluk1OQyWe9rgpz3AdkIq0gLBCId73AgkFtTlGbkwZ+u+8YnJtlwVghXW35vDAHRNBLLDBL4ny/QPrH3KZI2E0sWv9C5fAYF5LZMrBmt8nGksxFRlW+2UIEtgGuzRWMkDUoEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=idHTsNAnRbEXXFz3i3I6m5WCQAXJxqwaATdFfqZFH+I=;
 b=H4ud9aIMTwK36ki/1cyHRd6JV/8fllAdwbN9ClF95uAYISXU0CehWeIP4ohICvbeZYD0yD9Zk1tXz4i9PFsbbIB7i6Wep2KU0TrnDji8gJjIYhplLzI9T0xsfQtFcpav5aChBq7XGVy4Ovu31Yjm6cVyDN3siq+Kz6648hPIPgIyjePZCCYRXPUh/9g3mXCsN9PPNOhpOou0fnlWZjJdKHe9J7o/fAW8bVVkEqO/o30OS+onHOULfu27Gizi7DeyuQkoRgTzuPTUJ/a32Ca3VA5aFjdPQ8je2li207D2+Yqie9bIHYHbO4fPVrPTbk6EjzdouEpvqNvt21/BfBij5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1b2::19)
 by PH0PR84MB2028.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:510:163::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Sat, 28 Nov
 2026 23:37:23 +0000
Received: from MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::da5e:5622:f454:97d4]) by MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::da5e:5622:f454:97d4%6]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 23:37:23 +0000
From: "Ghosh, Debjit" <debjit.ghosh@hpe.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "robh@kernel.org" <robh@kernel.org>,
        "conor+dt@kernel.org"
	<conor+dt@kernel.org>,
        "Ghosh, Debjit" <debjit.ghosh@hpe.com>,
        Debjit Ghosh
	<dghosh@juniper.net>
Subject: Re: [PATCH] spi: serialize OF notifier device removal with controller
 removal
Thread-Topic: [PATCH] spi: serialize OF notifier device removal with
 controller removal
Thread-Index: AQHdfuMJVs93kyQmZ06cKDjbliucOLdCzguAgAFW9wA=
Date: Sat, 28 Nov 2026 23:37:23 +0000
Message-ID: <7BD50D68-B3AF-4B83-9F0D-2482960537A7@hpe.com>
References: <20261128024830.57367-1-dghosh@juniper.net>
 <sashiko-outbox-238430@kernel.org>
In-Reply-To: <sashiko-outbox-238430@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR84MB1803:EE_|PH0PR84MB2028:EE_
x-ms-office365-filtering-correlation-id: 678aa472-8a42-4585-5251-08df4da88d5a
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|56012099006|10067099003|261028144727099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261026140227099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info: SMrAZPLuPbCtOry2NK03M9+iuiX3eQlDDWX6ELr/u8hJ2+FfaLoGWf/8rA2TsKyfkU3HUVSfmRc2/wtlse8pb9NuAXIzrPmk5AqRT+GydlLj1wOPo7/nrwolBbVFHnQadSllm58mIih8AIZx1286nM028iFgqKupicQkyxaMXh71bBMYFCd9/5L6jpDH8k2gPKUBdHwTF72zGDG1f2hNwWDEHR8ZhBOoll60iwFSg9KLiepYCK4Y8HYb0r6jZAeASTk8gKcmsitofHs97WyvNPSx9mDLI2q+D0VBMHyIZKL9jrmu/sfDgipv9GCj43yEDY9si4Y+CYLGXfFuKYSt/ztSaxiiJpOlnVoSL5xC+f3vcIoWQhO7CsAqA9HmkjxoH5VwqYM9L2Zc10GPjiSjOf8pNXM0/Y2h7QXk7riLIq44eTPE6tkaytgFfDp63YJfRXAE05vKpJBcTE8O1e3jaoJTDdIzyJgafh9OBD4FlAH8eoUA7YvM8IeCPETe2ZomZ07uCwXIqQz8IfibXVw26E5SgbEcNFzzD2xq7mp8eEUy4eCUPTbHmD3u4YOpfL9G0NMtQV2V2TpgVaGt/3IkZffhIyLzQc6SHuyf9L1oo7aWfb7KBuFnJOTddWK4gfD5+RWnHI6qWL6s4bqgQbRkKX49ub1ByEqb890H/2YQ96H6s9vlLG9I6WR5hjICxsiyF3upvajXUFXPKno9MWDdjKH7YfcAcZkJjHdK5M6LIF4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261026140227099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U3NzTlQ5eDIzcks5TEltbCs3VzlqNXFRWWZwVndLbldwSmJGNnFFVDV0QUVj?=
 =?utf-8?B?a0VHMmNpTlRjYXJKdUFQV0c2SmlHbGczWk5OVkltNFZBb3NFQ2Nna2FqNGhw?=
 =?utf-8?B?SHZKZ2VSckhrM2E2UVBCemRzVWJqVzRFTnc2cUlqdTFBdDdldVVjME05WlhC?=
 =?utf-8?B?N21ETmFLWk5tMkVEMUJWOTFCbWxBeGFsaE9KZW5xS2FReGo3bmFyMzhSdCtN?=
 =?utf-8?B?ZGNmMGlnNE1tODVlRUM3dEFGaWpqeGlLaWRWcEw0bHhaS0NVeGMyWW5hUUhO?=
 =?utf-8?B?am0zQ09wN3dNM2JJSWlpcjA2ci83OVRYcVFTMllsRU84cVNTSGlNai9nL1hE?=
 =?utf-8?B?NEhieDdpN08yQVB0cnQrQ0NtMC9XVTZrb1UycE9INnEwbWlhSlZxeXJuSWlr?=
 =?utf-8?B?a1pYcnRRVDdJengzNDMwS2RHTUdoTGhoMlZ2M2dwZktiUlpzRDFra2lrd2N0?=
 =?utf-8?B?Z0p6bnVxVHZXUExVdHAwaGRWSmd1U1RndmlQaElhU2dmWFNSeEh5VTc0anMx?=
 =?utf-8?B?UU9NWk1qMzhqcFFiYkY4b3JhbS9UbXZOMnBUcWIzd0lOd0lFK29ZQzM5WXBm?=
 =?utf-8?B?bEM0YjFMd3drMGM2KzVXWEx1Sjh1a2xZRmhpKzhEV2ZYUEwvblIzNmQ5MEZz?=
 =?utf-8?B?eHJaN2gwenVpbUpZUWZPMkE2OVpRaEhQQy9vNUVtN1Z4QVcwRW50Q0o0b1I5?=
 =?utf-8?B?QjRDVk12ZlF4RkN4RGtybTFCZ2dKaFhEMjVVQjMzMkR3Q04rdU40MlFGTW9U?=
 =?utf-8?B?UHhEbllEVmRJQkliZDZiL3VQbGpISUhnWEtaUE9aRUttM2RrMHFMYitKUlll?=
 =?utf-8?B?Rnk3bnF3UVBvMjhnK3JJTkJFWWozclk1R2hnd0FCR2J2YTd2aU1KbWloS3Iy?=
 =?utf-8?B?RkxYand4UWk2K2liMDltcFMxbHpjVlVtTnB3bWVsNGhmaWZSNlgzWjBhVFpE?=
 =?utf-8?B?MU9ydHBucWZGdldscEtSU1B2QkVLUzRxdHMrUzZsVjNJTDJBMWZEd0NjQWl2?=
 =?utf-8?B?d2NRVDc3TTBtT1BhQkcwaXdjaHk4TThkWWcwYkdVNVhNODNnQXd0eEQ4dzdu?=
 =?utf-8?B?b05HSDY4YWtCaU5xSnZRYU5PS29aa2NsdkR6UXdTeklNaEVOZ3ZoT2IyYnRt?=
 =?utf-8?B?STJPZUZuOXFMUFdyVFRvVWF4TERFNDl5Y2U4T0hmeHNsQ3B5WkhOdmtOdGdy?=
 =?utf-8?B?ZHNzdlZvdjR2MmovekpRenF6RXNKQVVvM3pWYmtMVE5RT1NMMmJCeUFDbGV3?=
 =?utf-8?B?T0pqNmVhcjJuYmtqYSs0dW56amlITHNjTmpaV3JOOVRNQ1pJbHc0R1FZTVpQ?=
 =?utf-8?B?N1ZYdmd0WVRwRjZEczQzYWY1ODU4RmdkaTlyT3dGenQ3dmo0a3NrUlprM21u?=
 =?utf-8?B?NXlOckZ4TEVSWVhHV1ExRTNPWjlaMDVPblM1WStsb1V4M0ovS3JCRW52V1A0?=
 =?utf-8?B?VjZrU1ltMTFHNUtweFdQUi85TVJzUnNZYURTYlplbkJBRG9uQklnT3dvM2Fq?=
 =?utf-8?B?VWpKSmx6anZQNGJNWnR5UDlRQmJ6Z3lCOFllamM3TEdEZjM2b0pwWHN4NmJy?=
 =?utf-8?B?ZWMrMDJleVdSRWJMYW01TFRIZ2RNODFKVURkbU40UlJ5WVBLY2I0bGFMbDJu?=
 =?utf-8?B?cHd1d1BVb2JjRHQrbytBNlVIMSt1eTF4U0t6WUI1Wi9xdTBQajdyYklVSURC?=
 =?utf-8?B?ZmVDaTJHdWk5Uk9QMXdJV0Zac3VCSkFVSDl4NC94QlByK2VLaXRFd0s3VW4z?=
 =?utf-8?B?VVZZWklJM2FtNzVHMEZBWW8wQmVjR1BVQ2hTQzdkL1o4WDA3bWVxZXFjcGJK?=
 =?utf-8?B?eVQ0S1Q2RElnOU4ybnVnQ2pkS0F5WDFFUjhXVlllRjZYRFkxNjV1UHViM3Nu?=
 =?utf-8?B?KzZtZTU2eisraDRSWHNUaGllMG9VYWx0YWRjcWZSS3hhQXhZZ1dha3BpMUw0?=
 =?utf-8?B?K3hNbGp6alZlYzN5b1lia21qMTJ1ekFOeGNwZ2FlYWdtSks2SndoWVhselpP?=
 =?utf-8?B?dmFOazdMMENKWUVtaGpKejJDVXdSZTZtRGJwb0VLS3M1RkpWWE1qVGJjVWtx?=
 =?utf-8?B?ZmZ5VE9lallidERQTXFQbUtHYTQwRGRDNWR1UDZuckRsNHY3aEFiWG81ZER2?=
 =?utf-8?B?SXV2OWZrTjRockZ5b0JpV2R0WEN4WERabXlVdTFzYjljUmFZd3RnSHBzZWp5?=
 =?utf-8?B?REJqN2Z4NzhDWS9VYjRrVDllOU42WDJ2TmEyUnZtS1BIYlZ6MDM3a0hkK1pw?=
 =?utf-8?B?ckgxdlpGNTE5L1kxRkVrbjRobkkvUUhhYUozVmQwaGZkR3lRR1lGSGFQVlEv?=
 =?utf-8?B?eHltUG9JWG83dDNFV3hpM2tyUnNxRFdPNkJvdWhmM2p5UHFOek1PQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <718B3970681FB34C958BCAE9C739865E@NAMPRD84.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked: hibsxn9St/IpbSimmkfRZe7NL92n35D1+Ugnp+euFN3XkV7qF2y8eSPlSXteARoF5/KQVAdOGucRBQF/DggRqjMk+0RyiaCkzQRun0rdikFtWJUommDoiiHwhoVE7jZOKfodmhFTi/8QvjyK1sqodBDa1PCz8yVgSwNeb1iJoS9fzQbVtOvsLG68SGJwLISyY1iO75x9MuQZoJIy7wNcWJtDZB0oSfrHkV0m3NHHnUiVgvUZUw2Xe0RxugfxH2udVPIFjTtdHisoLKKeh//MBXMae42i/nJpCOThED/ccRom3OU8Ml5oENtqgi2lt2UCZ9dF2a2Ufb8Zhu+UWLHPJg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR84MB1803.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 678aa472-8a42-4585-5251-08df4da88d5a
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Nov 2026 23:37:23.0841
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PHtHNj6u/tV9sccrqXxegLSNBLY5CM0u2DVG404CkkWUjXlxkCyHjKU7h9IR0JEOHP3CprBvfbliT+WjHIHc4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR84MB2028
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=S5tMU4sP c=1 sm=1 tr=0 ts=6b0b65bf cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=6XKncaru_qjgLvANlS_8:22
 a=VwQbUJbxAAAA:8 a=WAx5QbHnEkeQAvn_4RAA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-ORIG-GUID: PJRfHFthlrNYnyRAefR-AmdrzX6GafEK
X-Proofpoint-GUID: PdRSuSZvzgCc08AsGNZxNeqEZ1RDaUpR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA5NCBTYWx0ZWRfXzUBSqRnEQD8v
 LxJII4j5W7MjcEPqLQ8XDuJ007WjfyAYjdA4YxExqH4oa/KGHSqULi4WXdG9V+msSzpqz3tpupl
 0jgEHR/LVlQsVO4UGLWxbZ6QPMRF6JJ4M5dzuNxs4fBW9Grn+gPi/ssrecRlLlJQgqKa6NFe3Qc
 PYX/FFDxFs+vgtsTin/OhGvIyPpuP02YV08OukYRG9GlsV8yFIgBWc+fGOqq2Mjx7/gCNx/DWq8
 EQz+H2GBtGPaGL4hh16LZmmm7D4HBknkH4u8swoOcfq8Nd9+kWrJAod+YKdqhanec9x3m6/idM4
 sgm/3QWB2ksZSPvQG8SBrMgizFL55Rhd5AeTqtcWEY2W+wGX6LB2bUW/KCY41fPvz+p2truDp1j
 F62TrjW8sniffZDMYiN2SfQDnGtf7/RG9PhBrR6nyynmhPPK0c3Wd9gvpynaXMwi7enyENwRYap
 iHs6jN/q8MV9edeU55w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA5NCBTYWx0ZWRfX+QLqjWgXSSWA
 p8TqRKSeOT1n6XpP3vNMpS3HCVh/9QLooOILmNijvV0NLdQCYUF200mKqpHHlXYnhBkFDUaraJg
 BbLuIUhUKqn/ec7D85d+A6yLAlnaSsY=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611280094

DQo+IE9uIE5vdiAyNywgMjAyNiwgYXQgNzowOeKAr1BNLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiANCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBB
SSByZXZpZXcgZm91bmQgMiBwb3RlbnRpYWwNCj4gaXNzdWVzIHRvIGNvbnNpZGVyOg0KPiAtIFtI
aWdoXSBzcGk6IGluY29tcGxldGUgc2VyaWFsaXphdGlvbiBpbiBvZl9zcGlfbm90aWZ5KCkgYWxs
b3dzIG9mX25vZGUNCj4gIFVBRg0KDQpUaGUgVUFGIGNvbmRpdGlvbiBjYW4gYXJpc2UuIEkgbm93
IHRoaW5rIHRoYXQgdGhlIGNvbnRyb2xsZXIgY2FuIGJlIHJlc29sdmVkIGZyb20gDQp0aGUgZGV2
aWNlIG5vZGUncyBwYXJlbnQgKGFzIGRvbmUgaW4gQUREIGNhc2UpIGluc3RlYWQgdmlhIHRoZSBz
cGkgZGV2aWNlDQphbmQgdGFrZSBhZGRfbG9jayBiZWZvcmUgY2hlY2tpbmcgT0ZfUE9QVUxBVEVE
IG9yIGxvb2tpbmcgdXAgdGhlIGRldmljZS4gDQpTbyB0aGUgbm90aWZpZXIgd2lsbCBub3cgd2Fp
dCBvdXQgYSBjb25jdXJyZW50IGNvbnRyb2xsZXIgdGVhcmRvd24gYmVmb3JlIA0KcmV0dXJuaW5n
IGNvbnRyb2wgYmFjayB0byBPRiBzdWJzeXN0ZW0uIA0KDQpXaWxsIHJlZG8gdGhlIHBhdGNoIGlu
IHYyLCByZXRlc3QgYW5kIHNlbmQuIA0KDQoNCj4gLSBbTG93XSBzcGk6IG1pc3NpbmcgRml4ZXMg
dHJhaWxlciBmb3Iga2xpc3QgY29ycnVwdGlvbiBmaXggaW4NCj4gIG9mX3NwaV9ub3RpZnkoKQ0K
PiAtLQ0KPiANCg0KV2lsbCBhZGQgdG8gdjIuDQoNCg0KUmVnYXJkcywNCuKAlERlYmppdA0KDQoN
Cg0K
