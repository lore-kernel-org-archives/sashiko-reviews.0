Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796643150;
	b=d1GcRNbMrMcCmLnbZuC6zuPkAGpTf11h84LYjvJldeWJndMri8CiG7+EqBhcvsz6lBmy
	 x7BN84R4r+2TQRmVmizDR6ja/XIv2oa6ifSiWNpZzrLu503MLNIKII+okU5Cf92kkkk9/
	 oqM77dxGSyLYjMmzlFHovzQRTAOmrczyc0O+MDMGmTYb9TwYwWlWMZ54HpSk6IKzO0C3f
	 xJXPTsIaDkMKRjIOj5Fyd6vqcUxtrgDJjLBLTV5vhy+ZqsYLJCMpKey4USCMb7tAxS7AL
	 aHtlB0G4hjVZEHBvL0b6PU2kl2lfPPfQ/bahMJK8J5TIimGHzWT+FKdfA3MRi6PXWtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=DaEyXESAOFxjZO/2sSTbiSj6d+5pF7kOSGimZqq+R9A=;
	b=umWjyR//HEtpKLEguu9jbkI0JhhTszcsg81l9rQAr22KUyKKpOaaFRVskcwidSYqdkeO
	 VmAo8dd5Tp1HZSjMe/MqoHHPEiccLXvx7TWKrUe++WxnxSG3QOX4IDi+D8lWihbRftFkc
	 otcUJkwlnCoep8SrHGv4QZTw+h/jUvXTJ8FqulLvCJ1cS3TYSBXLLA7/v80n5M6uZIHGI
	 /J2M4OTH6t6xtG20h+lm/sbzsGn1LVdD8oC7w71YapGhERNcaCq/Q66i6DtEqp1LVJUf7
	 RSrBi8cO+gJZkAtyjV2yTa6abvVCrRELnOIhyGNzpK6YXa8CfBGoSLU37CxEzcfI9ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=VO7sSbeW;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=e2Ok7Lfv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A1F606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 11:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=VO7sSbeW;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=e2Ok7Lfv
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B71LXDn2985325;
	Mon, 7 Dec 2026 11:32:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=DaEyXESAOFxjZO/2sS
	TbiSj6d+5pF7kOSGimZqq+R9A=; b=VO7sSbeWOIxACzE0je0xM5s9ctKN2atDc2
	GAWX7oWwegnJGPT2PMAQMasIGcaOLcGAKRTDLmo2XkxqhKJujIOlZsZKqCn5u47w
	2+UcPaiVB9tMt3dRUBkZD7YgoOz8aHNVhY4vCxE+++Rj9DPqervyG1dg/OrGE8J+
	dj6EyJk0pMZmuLe42nYRuhqW5l5iGr/S8yRfqGPGBnFU+Xt0nZWLjfMkqePdbQeh
	qr+29a1vheqKFil6gyZjnwGp1YbbD8vEvH4SMtSTxZctlB/oqng53pgE/cFi6sBj
	53PKZNI3cckTbtsI3Bi5hNDbm0xvsjxLpTxeCKPeZrpzuxyFqezA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9h7sksw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 11:32:17 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7BAbZt3128901;
	Mon, 7 Dec 2026 11:32:16 GMT
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012006.outbound.protection.outlook.com [40.107.209.6])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jdtdtkb14-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 11:32:16 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xgHCjFuXfQbq8h2cOOzzA5W1CPH4gUVOYsggg/sK6Er5DAt5fbjOshXRAytDWm8y256PChHzfby4iqsGIJANF8rZNP+e7qD5WZxPJ3ugkkItFtv/iBAU4halPD1oBT/68l6/r7SdQfK6Df8pQATZPwSZw6fgQbJ1b9iSkId3nxJqrcOQ7Vf3NCi9A20xm8cdv31tuWlHnvXPSSo+f+AN7LCgk9gKPysu4wbRyiDjEN6KHL9Qtqt6piT69fi4qWRjFvhqm9xhRK4urQ+5qWuWysbmO/avpbag8BG7l3ipOGCmx/tFDnBMJhBxsJ/+qGf2NetbY2O4vDLeuHyQlyyBtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DaEyXESAOFxjZO/2sSTbiSj6d+5pF7kOSGimZqq+R9A=;
 b=ifp9P3Uh3TEcekD5dMMaPNs11nPZy2MnDb4grPRowa8DMnF8S8LB1A+ap13gzvTtsiz+g1k0DmWG8r1wEBEKvFd2wzZ3E+Aem5dvViffLHOD60NU5TSrRTl3IGlUGOnyzv/28qscDdJBDZw8D85djCyFeJeM64KEmtIzaY0TQl0t4mRVDkLPg+nADBFUS2zBGldD225MzXKLzi4q3bv1QOnNN4fDOFtoXH8TiXvBIh5aN8MAy+3+HJ+m/y1+2SrutYNT7YDFq6rBt0dJDgWOqtLmXskvsheNNy22HtX1+gu/0LsZw/t0vo4jOshd8gChpwi3FC5NfCAzZfB80oLJOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DaEyXESAOFxjZO/2sSTbiSj6d+5pF7kOSGimZqq+R9A=;
 b=e2Ok7LfvR2MkLii4UzTQVFIXX2bGamha55vEG9FKOF0JpyNMa+Y03opj3ARIhByGFLuR7T6rbGcwwo9XgYcq3SjcKQsAfiVt5U/SWuRIsFjITnZJk6wOwfp+xrLtkNj19iYB3+GkEXwqbjK0wgVJNi3O1+9JAa8YjP7Y465E1b0=
Received: from DM4PR10MB7505.namprd10.prod.outlook.com (2603:10b6:8:18a::7) by
 MN2PR10MB4158.namprd10.prod.outlook.com (2603:10b6:208:198::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:32:13 +0000
Received: from DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c]) by DM4PR10MB7505.namprd10.prod.outlook.com
 ([fe80::f14:5389:d117:967c%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 11:32:12 +0000
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "mark@fasheh.com" <mark@fasheh.com>,
        "jlbec@evilplan.org"
	<jlbec@evilplan.org>,
        "joseph.qi@linux.alibaba.com"
	<joseph.qi@linux.alibaba.com>
Subject: Re: [PATCH v6 00/12] Sashiko inspired OCFS2 fixes
Thread-Topic: [PATCH v6 00/12] Sashiko inspired OCFS2 fixes
Thread-Index: AQHdhj6ajKZlRr1WJkeiGg7YxGZlsA==
Date: Mon, 7 Dec 2026 11:32:12 +0000
Message-ID: <a1fc381da157dfe78dcfb84da22696b76f905012.camel@oracle.com>
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
	 <sashiko-outbox-253862@kernel.org>
In-Reply-To: <sashiko-outbox-253862@kernel.org>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR10MB7505:EE_|MN2PR10MB4158:EE_
x-ms-office365-filtering-correlation-id: f5402a1a-1b8d-4d88-ed80-08df5455bcdd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|6049299003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|56012099006|4143699003|4053099003;
x-microsoft-antispam-message-info:
 F2EivGS7JPx7kH8kocw4MA3tdL3/0LkTsYDUiDbbdM3SaAHXF8mGKxDSx8fdNlbyzfi32YlLyiZ7G2f9CY+i1KC8svNtBDuRpNhU7RCf/b4jj4ecu8oDIfiMI2+90l4eTKF+IAcgG4tlsqwiw3EOCgXFImu4CMlzRJKioWmN+uwG0dTBrxpphEVuCcBuCAruAQun1l/mnmcqMHbrTK7RTkrQ6NpDken05bnhvuVb0Sn0CkpxbrtumKIoc+P6prE9lT0wDQHslTYKTwmlWiVQdokwYkye2A0s9gJ5HMJX4JaIqzGzBj0wHGzKWfWM9O3WNHIMRAypDRoG/77bx102WXMVdXQD38CdMWdo0w7MB+fLaaYUqYhrJ26urfw5ZCmAx8nyyBAFVw3wnkmTlFzYuTwbSqeElKDVt6XtLvAqU/1V5DYS7H6gj6XyKiH3+3nxhV1IpGCxoNxLRorB97n9LPTZLQF+S2UIo/3mNk2te44yWpn4+nT56xUVV+6q1+ss468NQhfE0vG6MOJgnt3PjSF4I3TUjApBGv64rUsbx3qmV9xcNjVS6xtV0dqgEJYMbBYGRpVtRbbOF3bS4kBEkD/MileyVEfjHTkhUi2cqSo+MI0624dTzzn77vX2UWPv2i8Mi78F7N1DVsXKJLMHXTl1ZvFPLGr/ojaUehmHrIKmdcx90zdFHp5AUrG6YjtsnwBcYjDhC4xjY+l/Nn8iNl6eZcti1MgAQYY9V0uDv+Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR10MB7505.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(6049299003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(4143699003)(4053099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Smo1SUlZcUtVRXAyVko4di9UYkU4VjUyT2xPR3RFUEVTRlNSaG5tSnJhOTcr?=
 =?utf-8?B?Y1B2MVhaZUVmVmJwUGNaSWpqZVRjSWMzUlJrcGdLdDA0bjZqYzk0TTcxYTBZ?=
 =?utf-8?B?SUhNMlB1cllHVkNCUTUvQzVuTlh4VjdVOGtuRnoxVzJjcjI0S3JJQmh3dTlR?=
 =?utf-8?B?RWxtWlFLWGdISWc2WENkRjFCYW5hVkNrRmdHTUFqcGlEOVE0SWVBMUowdTVX?=
 =?utf-8?B?SGlnWExHNlBmc29SNTNmdFNmbHI3dEVFZEh5TmFVcWtRUlZmblZtSmdXeC9X?=
 =?utf-8?B?U3lOOGhlRzM1Yjd4bkxPUW9LTXhxdDhkZ1R0SXdveDZhMEVMcWRlK0hZMnI0?=
 =?utf-8?B?UGYxNW93bDlkR3pYQnZMWnJmMXF2c0loaW9nZEIvdzRwMlJ1MGhmQlY0bDJj?=
 =?utf-8?B?eGNOSW4wK0lsVUVLWEEvRVlqRi9MVjc3T1ozbWUyMTRJc1RaNmUxelNzbWw2?=
 =?utf-8?B?T1Qvc3lDeXdUOFJXcTRQVlVxYW41NjZlNHB0VCtWb2ZIWFRFUUdUNGFkbk9L?=
 =?utf-8?B?U0V3V0lNR2l6SG5naGVCUXlqTllkUXp1NFpUQkUrQ0ZkNFFEc2tNU1liSmV1?=
 =?utf-8?B?WGRzejJKZmt4elBWcDRBeHkvK0U3clc2ZHYvRGtxSkJvZ29FU0FKYXA3RjZR?=
 =?utf-8?B?Q1BBMHN2MXh4SS9FQThtZkt6Y01IcDJUS0xwamIwYk90Ykw0eVZVQ3hqWTZL?=
 =?utf-8?B?MTVEWVRyajk1b2ZoU0pQeEhYVlMxVVNPYVloNG1wYlhrMWp2b3BMVUxUYXV2?=
 =?utf-8?B?d3ZxclFEcnlQd01XMzVFYU9DdHNWWFE0WERhS3NZbFJxbkkvYU5oaGx2QUJ0?=
 =?utf-8?B?bTNpRTcxc2kvVXpFZmFVMUdzQkh4L2JodGRpTUJIdHQxRVZ0QkNvM3FoelEx?=
 =?utf-8?B?TUhwM2Jla0kzYTFOQ1FjVEE2cFpNZ0JkRkNHOVBuV2JGclRLcnU2blZ3WEg5?=
 =?utf-8?B?SVNHNGF0Z0Q1WFdXZ21jSTlpS3AwRVNKb3RqRVZVYXNESDZMVk1GQ3hkVC8v?=
 =?utf-8?B?RTkrSHBtZWxDK2NlRGJwaUJCRzlqTThBNEpLZ2tHU2dKaXFWT0RxTytGeWlh?=
 =?utf-8?B?TUNpaDFjd3orQTd3NFpXUXpsY0FzNkZRNFlYMlExMDVaVU1OZ1hNQ1BiM0o2?=
 =?utf-8?B?TUJVWkJybEp3S1FaRWl4b2pXMk5IT1FMQ0xTRDVxQ0d0bStiOWdZZ3VkYUFV?=
 =?utf-8?B?emJkMUFaRWQ5Y3h5aTQvUEZ5RzZ0RTVOTXNtKzNpZERFN05idGdSV0pSeFI2?=
 =?utf-8?B?bVQ3ZTIyRStTZUs1Tk4zcE52NC9iNk9GSGFrV1EvVXlMQi9QcXJuajFXaUwr?=
 =?utf-8?B?MS9lYmVxV3pnT0V6SWRMeGVvVEtQMEFxcnF5RnV2TTVWUDJnMkFhL3UyTFpT?=
 =?utf-8?B?d1AxTmV2OWsvcGFoMk5zeER0OHNMZW12ZGJRdXhMZlBiV2ZCYjF6RzZvb1pY?=
 =?utf-8?B?RUc4b21KWEVPRFBiK0NGa3NrUWRKWW5xVkJCQzJpLzIrZFdNYVNFUm4xTnEz?=
 =?utf-8?B?bTIyL3dBeURscHRXOFRPckVSUVhuYWtEaGZ4MlNublZtOFhkUTZ1cjJGWVZR?=
 =?utf-8?B?a1NiTG04V0lXSmhWMUgwK3JHNmpUL0Q2YkVuMDRoRkhodE1IeGJ5Q3JMZ09K?=
 =?utf-8?B?RXdmQjZKZTJKS2pxalhsUGY4SnNuTlR2U2FTSWIxbUNXSk90OGRWYlU0djhN?=
 =?utf-8?B?OWNaU0lrNG1jY21QUFI0Y3NNWjIzRjZUTGs0N1ZmNzNFbjU3U3dDVitCQlN2?=
 =?utf-8?B?K2ovNjZEZ2UydU9wMzAwejlVK0J6NUJhTEVIOTdMSmhqUEo2Ukw2TmhhUUZT?=
 =?utf-8?B?S1NHcmowMlRFVjZNL2k1U0VsOFc2UC9GWFp5SlFpSDZ6TXlxZkxKY1kzVGtH?=
 =?utf-8?B?WitMNGtKN1V1YjZBM3BkVVp2aEdTa0ZBcVFJeDlVYXYwUDRVNTArYWRCL2VQ?=
 =?utf-8?B?enQ3STEzOXAzaFl3RjkxcnR1akVra2NhKyszY1NsYys0dnJBaUlWMktoVWVG?=
 =?utf-8?B?Y2JnWVpPaDQyN0Z2blFFL2RwVkhjZ3hkMHVHYUYyK0RvOGVnd0JjclR4cVky?=
 =?utf-8?B?SUIyaEJXTlByR2hySkt4OElGcEgwckczY1dGb0xzK09Gc3ZIeEhici80NjVm?=
 =?utf-8?B?RGhtSVN2WFkvYzRvMERnNFpuUkdCQjU3TWpzdnRKVGszb21QU0UrOGxtUnpN?=
 =?utf-8?B?SExGZHVNMzkrMDJHMVF5bEc2NGExOUpiRkhSbXk3REJ6ZnYrWXhNWVhnOXN5?=
 =?utf-8?B?dUEzaDZZTVkzZUtqUlROT3hVaGJweVNoRW9GSkgyZTB2aXVRd3h5L1lqSE9P?=
 =?utf-8?B?YnlBcFQ2WXRGS0xWYWROUkVZVVdQWHRoMzB1TlRJbm9VNHM2UU9WdC9nQWFK?=
 =?utf-8?Q?vW4R0DEfiFa2M3AeaLxLrhGApPifB+5gvTeFacsLokjGz?=
x-ms-exchange-antispam-messagedata-1: vf43v1S1wF6zJLBQ/DI8hAhZ+hsiWw3ozNM=
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="=-XzZFWLfgVxPnoTPp7Zm8"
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
	fUI+bS5QdX7+WlwQ9K7oeidoB4uc5tpvSPGMj8ZqN3iqyWGZucrQxU28bfHhheMYJOat3whLFMl4Nkx57wxoMmUbPMnncEO8obgaquEkMIuqveZppFeA0qILZUXCKN5ZaY+xAcRttpHLRekd8tYc8iav326KaQ4EyUif+WP9EhPU/HTtF4iccykpIXlvIGR5vXEcX12K267p5OE75714bjXBboHSndwPAtwPPeZPdP/JHOrtPtRvm1GqZ/ARcAZuhv/93wLXp/ghLWNo13FKAjhHNjzZdWB1PM8tHo2x6k9Bv7RNoIYBOzpmYium8A86DtZ7zAgVciJhJbY+WTYliA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	fkgXTWEvYBKo0zF6nFGNuCocTGyb5/sz1+t1BVWp8otRLzdHuTKeyBIf55zdS9PkK5/FrHpLqKUfXOZ2Ucod2nuP06rozlfpne8tXFerFZN56nb/7Ix2DSUzrXg0IsW1/35ElXWWhid9hugt3X62s48+wwTxAtIJFIm56Bnh4w40SJu4LQgsR0vMIT+JPqxGY+FfG5jXw/BFpB4C+wVYvX5H8VOHi5XYFqpdoqFyIXHM3awTp864OdennmTHZEpAXvwO9karNyQul+s2X3xxKQQRNQXVnbr3yp0M3ZeYd3vpjZM08h2a4nECuEbePUAbRe+zHl05Y+po0l4+SSkppHqtURtJiIKK/R0Zn1/XcKkVokv42KCnHb4nUqU7lkwbj2RJ9IK2jX0a4+hfn1P+tHXSqbk29NVDCRn2s5ZnwQcI8RYcLrNKcJw5FQ2Hd/tgrzDkpOp3Z/9MUY6dYL0zcV+1ndkxeKNISIlkBiCxkE4RWrvNrhQT4nCgAP9xuCS6PkW4YOHo/9x7FNaLHdrixM3NwnMH8HtvuWaaivQ7H/+GLWTtgRyol1ZI749hyAh0oPVv3zkunnEYyDa5EBlMHuh4KnjWfDtrBz3pCGoplvE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR10MB7505.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5402a1a-1b8d-4d88-ed80-08df5455bcdd
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:32:12.7301
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xG0FqLBY/hFqhvi9Id55gDmv5g4y3X04/6kKFfxRubdJiJ3870zkFXb+M8X9QLWn1qZkVLjueJdW5hBTIZPwzQUQXAnaNcBx3Jp8AXyG96I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4158
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 mlxlogscore=795 suspectscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 adultscore=0 mlxscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035
X-Proofpoint-GUID: 1Zxu5efhsr8TPJx0vJSzmnQo5y_tJ_EA
X-Authority-Analysis: v=2.4 cv=WIXqzXsR c=1 sm=1 tr=0 ts=6b169941 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22
 a=VwQbUJbxAAAA:8 a=znWA_jZd85xBTIdQckEA:9 a=QEXdDO2ut3YA:10 a=FgYI4bFFGwoA:10
 a=arBHhYMabMMA:10 a=KIz5r-ZyQw8hszimHUYA:9 a=FfaGCDsud1wA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: 1Zxu5efhsr8TPJx0vJSzmnQo5y_tJ_EA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX7h1dP/a+uzag
 oud2m7aP+xPvZwvYlaFanWlWAQu7xbhOP6mOMe1n5IdZbv3KelnjM1GVD22uWPxmB1GZMOo4PeU
 nXKT+rqFrRg905OlwekH6vxKHhcbeRBrPTdRjTK7fz+z5A6d7IR/UsGeMPNUMpb5OLaYGyjRAaU
 UlZw3GevxYat26K/pPF2AbJdgTQNAINbGZ2kkTRuqsV3qdQy5WzSySmsYMQUpk7mnAOFhf9kwcI
 6j0TTwDvOE58Cp2csSuPa/MSIvzAJVQxhccvRk1Xo51ZT3GO4b4G3bMscqvdOewbSJWDELLmsAc
 FTYHEhB70LCisQ/Si9vGa5HEN1ygrApwviPXLhm3rxyvPzIJaKrcR1E4ELhnmvls6NEIFpMpVh9
 kEQuKwnmFXarnvPEf+kXbid0vED/X6tzSftCBO1q6uK7cvEs4qBiQzye+5hR/S3VQFYIAZACOud
 FZg1Vuwt20sS5faVzfpXJ1Gm401EWn8H1QKHF9vc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXyI8RrHkZtjf3
 i5P9hGvQhwRrQAVuc50jYWrff2pUQQXF2WtlU856TeXvuUe8Msnpch3RxvlDkLlBYkGFJCBzn5g
 WSR6i0gYfa6If0KPGJ26chlXIZSoPXMfPjcbQW5JjBnCG8UJ73nV

--=-XzZFWLfgVxPnoTPp7Zm8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07 2026 at 16:39:25 +0530, sashiko-bot@kernel.org wrote:
> Sashiko has reviewed this 12-patch series and found no issues.

=CE=B5-(=C2=B4=E3=83=BB=EF=BD=80)=C2=A0=EF=BE=8C

--=-XzZFWLfgVxPnoTPp7Zm8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEQ4+7hHLv3y1dvdaRBwq/MEwk8ioFAmsWmTIACgkQBwq/MEwk
8ipMxA/+ON9EcRwglI0dpW/J1Vlu833hHOb7YAdEGIxh57c1+F9hrFqHp+luqO4m
AkNzoWc/v9oIXzb0Pbyu4Bo2HkDopgEypSmjRjz311MoN6Mkm+W7xjM+IolvgX/J
CHTKBSwH5rHrRtFocpHz04TDy6RDUwUHavaU6X5pePKEL2/ERHTcj4s+LYQHRJbt
aI7asN1VNJ1XYSj5Xs5Y8oPc5eSvDx57ur4tMJAIa2A92/X7TIGmhiQ6EEW96OUK
+/ygQCOQTwB+kNfAYtHevDOfIhV4T0vSmDEY+Qm7ZQEDGNLHe7CXkDA/CzT7bMPo
IelyoZXcEwFU7eaE1OrBSTLeabgjXLVCT/kw0ZH9ATpNQDMSGbmIdujs7xDwNV8X
jb1dyVFZRlUEB2DaxYFIZgQ+toPhJL2wV4RIFG+LpiZ1Tki9Ptn9Ee3aGfeSU8v/
xP1W5uDUx875SBx8JFoL1hSagLbm0kh1lVlgfnOUdPPf9s7J79Lzntgriclsbqjr
qPnZ1HsYAxBAMpALTcV6+nllRcC+MI5QZsG2djRTFi/L5KRNNfihgJj5tEbdnWCs
kDP0g4wDr5xOO/RbGRK68Dro7tBFrJqtOXPyzmybTO0Cmqr/AeHDtxChz2wF6/v1
4y+bsYb1dfksuzOlhftrgqw6O/EubH0o79QZFGYJihsYlH3NRZs=
=oKCl
-----END PGP SIGNATURE-----

--=-XzZFWLfgVxPnoTPp7Zm8--
