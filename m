Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169121;
	b=Van85UXee3WfvssWrK/WD+1wBmenzZMNbiaWS97Ym3VC9husB+S2SsgFjOGUHV4nU4At
	 adK76PcgkrAa5LzefPKapwxRoYKuqddTa1QspgT8pcpnVPTR1vSz0Rn0MgUG6adwVaD4x
	 Fnsurf37DKjtx9Ntw1xgGDXpLmPwiXkFP4L/JbH+GHlDs+lBdBqmIei3q8pbAftPY6u/p
	 xsfjoCVrmMweVB782tGy3Pv9m79vYI9tG7ncawGU0tf+mnir9TtAiMQtDU/Z2mXUaRrKZ
	 x91t60Ja3BNFwHal3IUOrvsdluCoor82Dtmwrrrb02DyxGzEBcTocTQyTazGO4XkHxQ==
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
	bh=TZJ8V9EMmAADQ3rQg77zB2P6PsBY3OukvNIVkkhRzgM=;
	b=sIC93aTCxhMB26lYb0qtdODhkwjn7QfhRBT0QZcfO9xzlWCqduDWHPVl1po3Jd76ueI4
	 +mbZazAyfYPyoKmPpCNjfKAGCT+U0QOusgxMvzATiMd06g+mRpLzrHexDTTHz3MbTeE/s
	 jfdIe2S6ziMinuEqco8r/hhXYuRHBCOzDMGtVk9SmeGF4QrRdPoMtthK9LY2NfaGyA46y
	 pyX63xE3qycGuWC3MkPIGIInw3FXkozSMCYjTxYLHm9KGyOCtOadtbkROUUoB38X2wPYe
	 GXrD+VFRZBGB6n3x5jcdsu3UJJwWZ1fm98XTwvdRFMa33n8z0kFodXSgAAzbZvqIfpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=IC5+N1OK;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=RD295qYP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7A4606A331
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B7A4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=IC5+N1OK;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=RD295qYP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=TZJ8V9EMmAADQ3rQg77zB2P6PsBY3OukvNIVkkhRzgM=;
 b=IC5+N1OKG8Y1c/KDkf6d/byIUSwxBqdp89r8CN3ppdm6GQC0i/LVwNt8GAnzwJHe4b0Yf6uogWnzFxFSuAdzKeeO/uHmt9ZPDfJg7lA3Lm8UnE/1RfdNTySX2MzQZSD9K7oWd0nYwInCjjlRXsampefWiSJiw3Jhz68BWk5SvVSDnLYsDYdzpBoXh+LH2sGdHcrvOeu1qBw+J99r7Csb1CRPbIEiNy7rzHqcbRs0HTskzQSUEFuTWHhgpXnBdkJHB6ec0iIKH1NxWF55JTUV+T/y47cSY19Mftc0IeQT+oZFD+3YcuGSXpnhQ5+q+COyGVMDap7VEynSRwYYYowr/g==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020128.outbound.protection.outlook.com [52.101.201.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 8A3B81C006E
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 23:51:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LeZGfadjC7Zsm3rv+zP6DS5dEKurSrlcYLGmPs/uTeNq13y0J7JxEsAz0phnyYdmcQMgEkn5FZolqRT3IN4Eq9979cHFNDJkHPvLhT8FrtqIVfgETLxjWmFyYGfCPwnJexi+ctYrDcEQDcdqAX/Zg2gOT68/bIrwvBilU4+p2fvb+9/JzHTfJ8HOy+wFszegc0SF++iQ10lFVDrPl0ueXCJOvaIqQnOwxV8sjjzHmJV8qPxutzvo1kjQbmoWrut9IxaRJst6Rmwyac09fwxl0v6hrJoQKnmqe8QQdXfc+cGr6oFu2q7EZXNPUubr2bq5iFmHUnOZ1WvOVidlOs7oVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TZJ8V9EMmAADQ3rQg77zB2P6PsBY3OukvNIVkkhRzgM=;
 b=RgivEpRx/Q+IZ3PRg6Ye4IITuvNr25o13OMXQAxyPjxsu7Hs2U5xEUxm63BZIX/GzGsilAO39Oa2vSjrDMa/4aAf0pDnyUzBi1N/eo6QWANLlp4WfKkIvSRGFq46d/2mhDRRttRB2O7wFWLfkqTe2sLL6jpqeH/c/WQ9pdDPrR6EiExuMJ1Fixm2uK4i4PN0ycQVGMPXq/IibLpOuxCmPHMAaRZjUUOYyEtL0on1nl/F9Q4T9Gkn+o7vFXsoFObbO6Yv/yiG2sK3kS3FEFi99J69TAmN3evuUguhkoIBjyKCkpFDHj5rMRc1GWKBVK4bKDPOW0Q2v/X+HUOgKEFVjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TZJ8V9EMmAADQ3rQg77zB2P6PsBY3OukvNIVkkhRzgM=;
 b=RD295qYPu0ezl23TQQmvDwWHiu0xHuyMPFFDrodGj8myHx8fNTfIYAw+2O4oZaWLsctMXo71t97/9w6G+TeSs+JtyvHymAjdPDSfsAHc5juVmvtvgUE95mMrke0nR+C7o8hturbzQMGV/3AOOQ76aHiQU+NLOxbxN67mF39IBpib0+az1P35J8pg1TZTlgOXP3j6tIrMhzrmNxzXn1A5y0NXlBzGnvj6+6M6AO0aiCKtThhEZlL5e+PjS0Uux8svjhD+kHK4cE1Gk0Cd2t3LxojfsjjLj30nq59nbXkZuovpFogOTvTcEYMUsVzC6VjbLjoiCtItQCcrJYlccdtZow==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:52 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:52 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v16 09/13] dpll: sit9531x: add support to get and
 set frequency on pins
Thread-Topic: [PATCH net-next v16 09/13] dpll: sit9531x: add support to get
 and set frequency on pins
Thread-Index: AQHdeHlsoPKLgadWMEGDWDhGB4q5Wbc3lGCAgBFYh4A=
Date: Tue, 1 Dec 2026 23:51:52 +0000
Message-ID: <20261201235150.96443-4-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-10-arouhi@sitime.com>
 <sashiko-outbox-226325@kernel.org>
In-Reply-To: <sashiko-outbox-226325@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: b653488d-94c0-4bc3-f201-08df500612d0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 cBBHBjf49HiqOfFeWmobtP9Dd2gF4ORGkPVsr/+VMcJVQo5AIU07P9nM+hfbzq6er6515T575eNQd3SHEUUZWMVYARvex84y5KEa5AS167T/RIsIy2Z3wuYCYOi8hQUYrvj/xSUs6LcaO8gEd4dGy+VzQT7mBP5dKiVizoHgyesjfZFey4oAu79MkhXItV9ISMxX0U0Zpi65+J77LXxavXqynj9kwBNHD/h4R2ogod1RdV7fo1x8063Pwc5/Jan6179xbIQHrrZylM/g27BItUhn01XXvvRZVmZK+Ex9zBWojCTd9R2H2RM0DASwdwCljfeyIms+/CkA4r486+ZnbjX38mIpWuK3SgBSH94Ef6EOM52vq/mAUCx05g8zwvHGAQuCObNm07s6DGMBJ1ws2/zzYrgzUIfF45IME4YiQq9POlZYJnc5R42X6zSWFrDkmJbtoIlNNhgWruxgsdmQYB1NEe3M91RpQGKDEbU9iFrUOP8iTjVo2yuCDXVs8wf3OXo7/VyPjpFv+eaIIncZ54Jt1g6KJgP5XPr1JiAPKpK2x3GZUgPocn2AzWKZ1LmK0unlJF/Ew2EGuQH11vdNHOlMgZXAZwVXPRfGA9dKMwxOUMZqP1GkqFeLEtThahoRTuctjjy6qy8pQ1cLGYS4TApjBH4a93yHxEZ4XrYJHAs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?6NldOvb0VfQTSm06d8ogBn7Hprv0lNFeU8AKYf9BtmGVMh5P4la0HBqj93?=
 =?iso-8859-1?Q?B3En8sTzqULpVU6OLlIiEgeaNbYhPs5D9C5S8sgDVnZVySUcplDuSqmNS2?=
 =?iso-8859-1?Q?d+ylpntjW/Yk5cXGIQaB3w5+ql6Y73KGsr3XqY+6xlwospFWHMjOt38G6/?=
 =?iso-8859-1?Q?/Y6tC8DPVZ6vFoQHwDB/cPeCQMsQimUWKV/MD2ZGiaiHMPWllrNnEBurT+?=
 =?iso-8859-1?Q?borqNuemYb4GxPssqQBcLOqblEoN6NamQalR81nXO60USkxjt1yISTJsAj?=
 =?iso-8859-1?Q?9Aa5tSB2QcauHiIfN7y/kE6rYyq6zBNH+jeK4bKtKlopDzFw+uzNyUl+Fn?=
 =?iso-8859-1?Q?5w4ffgCXh9iV+hg0E5HPBwPhfenRUu87jlwoDjibTZsuzSoZKamfwwiC70?=
 =?iso-8859-1?Q?x+ugi2FSXWV/XXFcRjrrg2fobnAWN8t9+XW8lcUWN3+duQeouNsZr6hTf3?=
 =?iso-8859-1?Q?dmo+OkrUfg/vaQQQ6uRr8Zf8A80RMO33n0V2xPVGmdG+s1W52vaiHA+POH?=
 =?iso-8859-1?Q?V/tHd787B6ceRZMfLnQQO9MqgYnTkfY8ChWov46/vIc+luCdIJAJE1NkyH?=
 =?iso-8859-1?Q?iGMMHX+noFVrR3R6/v7W7xDG2HtSzuw2xAlGxz25C3G+X3wXF6prXQEt3R?=
 =?iso-8859-1?Q?80+dsOdb8D2BmnAcyIExP78wq3v46hvWfmJ4kH4o+mmyAlkMdvnSdIt3vU?=
 =?iso-8859-1?Q?uw+LdSlO5thsCqm2qOg0aLmybZXFOxa5ZP2jtFXzEpTOBNYekCpN6LQUyZ?=
 =?iso-8859-1?Q?WEO2+SZBNiOtMVMK/boAibjqGPu/K92KcAeM2frd51uDUxCLJz/nX99H4/?=
 =?iso-8859-1?Q?ecCOsOvfVafpP/BOUCv1SOTpVhLI+mI2gg+dAa1/H/S8vNB9t1c28RMMo6?=
 =?iso-8859-1?Q?gn6Rp+s13xv+Kd9FaCHVxIZ4ifrp3jkRFH0LkgCaIIzLfKzUkEUN5LjOCt?=
 =?iso-8859-1?Q?TgfP97cs400YZZH/IKb9e2jEvEGTZodZgmxTejggAYqDAPfqPQi/N0SE9p?=
 =?iso-8859-1?Q?ovNn3uIQuwfJ5EPipyAMUuJoPeQTa7BYP0GEUn50O2rPGdY7tJGGwbPkCk?=
 =?iso-8859-1?Q?ADrfyl2fckp9VFgFYMHDnAMFq4kHsSlRr8XZN122eidLpSrFPGUR5BJSXS?=
 =?iso-8859-1?Q?rO1X7tjbrq470VDSm0LLdmwZHSgLoXagAz3OSivBJwNLSvXW6avOwj2xNT?=
 =?iso-8859-1?Q?9sKNGq9zVIyzvh3GDxS/kClP5lWZVu3w+N3JEwbK0ipQC0FspZVUKhO47l?=
 =?iso-8859-1?Q?prjC66Ury0v33zmZA04YieawTk5H86NQ2f+LFch645dNGGvVVzV7mCDT8X?=
 =?iso-8859-1?Q?W3h3JbhirNqJKfZQFdV7UmAQ+WFdDRfsV/S5NYBHrh8/LO9dPL6W880dJC?=
 =?iso-8859-1?Q?NGoysZkTxODk4eV6oIEinGVaP5mavtJcibcwkIKW5dr3i0JgDequ1J9P/6?=
 =?iso-8859-1?Q?y1Qr7rPLJX/PIopz41el/fxs64BkZEtvibuhfwUptjmNTFHSzf/vTeqros?=
 =?iso-8859-1?Q?1Kro54lMXjWgvceQCYFk07rtmlM2VpqutowDtuwhQ8JVeGAi5sqlxQm372?=
 =?iso-8859-1?Q?ZwUuRVc9WT3qIoHGCggTQ2iDNX8FECkDI16UDUuBiXplJnlDYYUc36u2sy?=
 =?iso-8859-1?Q?47H7f62WaHXhKZYzYburdGTG4w3p/fB99T/PBVxe96idwrWLaIvBsa4RN/?=
 =?iso-8859-1?Q?/cET2ah6gHNYukd4i/h6zXN6B4w6kUTniDFS2QLMh/UEPGxYrTQIi/n4H+?=
 =?iso-8859-1?Q?Yde9AOaxBBGO/X+ZVHPg+MvSjywUGtagRgJGEPmGDsqF9s?=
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
	O0evdaeTeuN7ScYXS9Lt0r/N/QA1hpJB1FPGmbnbzUHGpedHonI9EtlNgD+TTAXRji6tX9zyY2jwP+e6d2BAfGld7UGIionIhX28IIpZgsC4cnxEod0nGrn7WZGkMJcTcT2Eo8RKmvYG/EaLE76J+k/fj6IooRRSr0c+TcYUE3J5xpSs+JBhJKXzOZ03Mwn3iWWFIbi5SKWXJSlK6d4tjju8lmNKRI2u/MVgP5WN/I1qDEW7XGtHvR2j9o6kNa+i56hOtZgIA+p2wT9CETDkGUFBultNgUial3VKEOLbmDcmTCJpDisDbRGIr/h/dl3xHIl/UM90R+qSR4mbBamyow==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b653488d-94c0-4bc3-f201-08df500612d0
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:52.5358
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FObk6PKPeVXMgb25KIEougYYc41+LNIenRyW8aqHebEkNiMxePWwjs2i0HCYDjbsLoHTcbFZvNiBu7csIe0WoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169115-sFIZLbqol4hL
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169115;sFIZLbqol4hL;<arouhi@sitime.com>;b6d280da377955a6858babcfcf82cc25
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:31 +0000, sashiko-bot@kernel.org wrote:

> > +   if (rc2)
> > +           dev_err(sitdev->dev,
> > +                   "output loops left unlocked after programming: %d\n=
",
> > +                   rc2);
> > +
> > +   sitdev->loops_open =3D !!rc2;
>
> [Severity: Medium]
> As reported by Jakub Kicinski on v15 [1], what happens when
> sit9531x_output_divo_write() writes the new divider bytes, but the
> SIT9531X_UPDATE_NVM write in sit9531x_prg_commit() fails while
> SIT9531X_LOOP_LOCK succeeds?
>
> In that case sitdev->loops_open is set to false, so the background poll
> never retries sit9531x_prg_commit(), and the new DIVO register values are
> neither rolled back nor committed to the NVM shadow.  On the error path i=
n
> sit9531x_dpll_output_pin_frequency_set(), sit9531x_output_freq_get() then
> reads back those uncommitted DIVO register bytes, updates
> sitdev->out[out_idx].freq, and sends a pin change notification for a
> frequency that was never committed in hardware.
>
> [1] https://lore.kernel.org/r/20261117021818.2220307-1-kuba@kernel.org

v17 records a failed bank update and issues it again from the poll and
at removal, inside the programming sequence, so the divider the error
path reads back is the one the retry commits.
This email message and any attachments are for the sole use of the intended=
 recipient and contain proprietary and/or confidential information that may=
 be privileged or otherwise protected from disclosure. Any unauthorized rev=
iew, use, disclosure, copying or distribution of the information included i=
n this message and any attachment is prohibited and may be unlawful. If you=
 are not an intended recipient, please contact the sender by reply email an=
d permanently delete and destroy the original message and any attachments, =
and any printouts or copies of the message and attachments to the original =
message. Thank you.
