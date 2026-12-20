Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797762513;
	b=3BOlJIUoNjEiumzzDETo07yNB+lvZ+i9xOjynTiK1v6zALflqHwGtPM14F8sqs+FUvFH
	 akLqODUQJkxJoOMNCDF/7CkwAr7m3RPuGa4r2Fg2NS1e3NtQqFhtCLloz9U/YS5Jb6dJ/
	 7qnu2JTKcSyVZUatpWpSj7gJ5NtTZ/9TFPSPLmVpxw+5OVS8G5LeZilN+IRI0VLGlJhCi
	 e173RgRSrncw62yKYhp4UTWkPEY46ThNQfU8vGvEIG5bfkUkDo4C4pWZsYUArjJmJiuI6
	 XZ//Ol6JXj/lexo9oD7noWVKZpIXDMVz2iIT30iJFrdagQ7XhNYXKDbyGoxzTooZQsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=ByTlPmdvBRcBn24XTRMpJYmVGr/PeWp4BBic4BQeI1o=;
	b=YUdDhcLdDWPUo+NwzBr7a2Iz520AKlybSdKiFWQLk7gIjGn5r8ykBQsKrCtQdR1b31gz
	 62v1nc/nr06l0Z9KnQAQhfFV82vzqYlJvKfecnPwAufREdWxV01/TmZPiEjMD5Upv2op3
	 yNoVF6aIX16B7DpYv24DlW0AByCt8Tk7BxkBIZAtfFWGJdUq0+I5CQz+ZvR6TLpA5tqPr
	 qdLvCWSfA6xbOC334IYRyX9skOZv+t7YfebhstkhlIJ4H0AaLga/RO+aBO7qJFWWBuDd9
	 AOTnMGRx+eT7ynLF7sO5x2Fk+zJPxcehkaJgABIL8MYNbJwZU6DSR6ci93Aby3mllyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UhyINSxE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A56606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 10:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UhyINSxE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797762513; x=1829298513;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=ByTlPmdvBRcBn24XTRMpJYmVGr/PeWp4BBic4BQeI1o=;
  b=UhyINSxEfjqPWTUgTK1/ITw254Ipoaj9vXSasoNwDeelQBE5xTROt5D2
   +EzMwAitg+JnIo6NySTu1Xb6HtkVy5P6Xlud6XSDH0LZGPOkvmOPG3ZtD
   tD1zhFRKS738GVSY9DBZpeIPj3EvG1bY6OiYmTwi0FUPfvtndIImA+yVB
   4wbECjGflsbjIWwRK5k5oj/jfdUu7ZcN0E/GhlFfGuixtWoSdGC4Tnc+D
   YceGyypWNQjSDx1ia/lw1F8/iaxzog/FSU8kbpA7XFSLNfYcekEodVYjA
   nbduXq9BQ3c5XSfPfhFeL/nvcxu8/ydwgHV/jWNoV/Z7S0Lfe9+j9WFos
   A==;
X-CSE-ConnectionGUID: 0yeUgoxaSdO6olxtqfCPoA==
X-CSE-MsgGUID: 6O6NKurxSnm0cD5Jp6uEjg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="914854"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="914854"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:28:32 -0800
X-CSE-ConnectionGUID: E0sjjLFBQsuXcN8WqrAiTQ==
X-CSE-MsgGUID: FV2S6W6tRxG3lX7eOq48PA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18321437"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:28:31 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 02:28:31 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 02:28:31 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.68) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 02:28:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GTsK4tYQVOm6wIuAsObdBdd/nK2U+EJ/xFm2fk1U5ylV49S6gATTzQs+iElxXOTN8ga10t1XujA+Ov5E1n8XbcETB8pjmnVxsUJtvA/T4iSe/Pe3YhBDDiPTHT0CIPk1A1oQsYdnzmf6NJrykudibLwYDW+QA6dX+B6fim5g6a9KX9LRZ0lLYY2b6xVhMQ3fBS+u6emeKXy69QL22SjDmvFI62Qvfu4sN59t8Z2MB2kw8emdWoA8n+7WURcS5F87nXq/yM7YsfW4Sak5etnZsBlUr5eCBKQK/8lxqXDfbq2lTS282eVU8/MVP3yogXijisjoomuIMNg78XkYgKljXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ByTlPmdvBRcBn24XTRMpJYmVGr/PeWp4BBic4BQeI1o=;
 b=e4Aon3YsLH/4ky2bowYL5Hk2MWa/JUKpvF+iH4sjWN+/lb7J7Fy5PXTLV0C3IQqe1/tyBpH1UpEOmS+BbRNy9lOft+2DMfSoqNlSK6AzmlL0tmn+QquZm3XRjHYxfzFJhsPTaxJDK1gObwNkQKxPqx4Qj6/nniAswxmUBrVjniuAgUcHP0jE2kIU2BYFBx9XWtYw7JmbR6X1WZKg7haO8H+ch8Osfr9SCT+0h18zC4xXkeOptaCo6Cz6u9nSUMUoU2w0fYHl05+xMhvuQymS3zM85jossmbDIYkZ/ATxYXzdvAmPOjXsVl7uvLse4CCQn0semYP8cRXurmwzrthQsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA1PR11MB6613.namprd11.prod.outlook.com (2603:10b6:806:254::9)
 by DS0PR11MB6496.namprd11.prod.outlook.com (2603:10b6:8:c0::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sun, 20 Dec
 2026 10:28:21 +0000
Received: from SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106]) by SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106%5]) with mapi id 15.21.0731.005; Sun, 20 Dec 2026
 10:28:21 +0000
From: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
Subject: RE: [PATCH iwl-net 5/5] idpf: read XDP Tx completion descriptor as
 one word on big-endian
Thread-Topic: [PATCH iwl-net 5/5] idpf: read XDP Tx completion descriptor as
 one word on big-endian
Thread-Index: AQHdj09QRKtqWbyMLE6vYn5uKRzvJLdjgouAgAI3pUA=
Date: Sun, 20 Dec 2026 10:28:21 +0000
Message-ID: <SA1PR11MB66136DA5CA56144130AFF0A4845A2@SA1PR11MB6613.namprd11.prod.outlook.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-6-konstantin.ilichev@intel.com>
 <sashiko-outbox-278858@kernel.org>
In-Reply-To: <sashiko-outbox-278858@kernel.org>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6613:EE_|DS0PR11MB6496:EE_
x-ms-office365-filtering-correlation-id: fe6c38c0-8148-471c-affe-08df5e83f880
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|261021123027099003|261009223027099003|10067099003|261022105027099003|56012099006|261026121527099003|261026140227099003|261022075727099003|261022113327099003|261028144727099003|4143699003|11063799006|38070700021|22082099003|18002099003;
x-microsoft-antispam-message-info: phySUZfQwabnFdgshsgyE/MM/MWiRe4yrxW17iInGF3KdflF7VQh6JR+mjcwfvARU/LaNoeKhd/1eI8si1MUl1EGXamBhSuBUQ+FUWmum1ej74wjU4qurIDf8IoMuWfRts/cfNV0LDDcohpS7Gb4WplNsQHPS135ewGaw0eFaerqHnWuGhiYka6D9B+RG/oA7rhfgi/+fSqM9nUShmEgYYglx/Zngxh6TirZiFAvtLsxYbYBRMS7hBLRKLAKCSIBYCwNOL0sErRUvfMREtmOTau4AVUgGlkYt8XXeq64VuzJ3hMpcuAaNUfgZDGUetO72yQ1neQeWlh1T2pznvuEca4xVsU+HiFAjNBX208DTuO4wKCkhEzxCFlWb+pkYFMMmq9uRBP3rKCHhBaHs4qfYLAIeruv1XkKpdNeZkAJGQTVlf8or7bXlopvJiWIUd1kFGREX+C1OPpxMDdIknPbqPfaymh2DyPAPfjgaAn7LvB8Hz4wmxwmFTlCPmUZcivhKIzNjYzHm9xPxflrffpkhJ+55y4XkpA5Y2+lBJSpE04kKmqeKrzQQKCVOmTxleZPpdCBAFtY4flzHcRpt5HJPvAeIz3BHrVGj7HlTPpiUUJDws+r59jAQhxJwBJwojhvY9P2AC378gT3sLpJpTL52w8feZI9PpNmEpxuM+8n//66Z1+T+RShtrSzB+QEI4UOlBR7IIflF5MNlGx0A/nLWQ==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR11MB6613.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261021123027099003)(261009223027099003)(10067099003)(261022105027099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(261022113327099003)(261028144727099003)(4143699003)(11063799006)(38070700021)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MWxXU3cxZXlZbTdYbHhRcXFkNUVvQXlOdE53SmZnNFhxR3VUYkpYSXQrLzU2?=
 =?utf-8?B?M0hBM2NRWWNaN3k2VkxhZmhNTHc2Y1BIRUV5TDdSRDcyVFA3cXRnaDNLeVBK?=
 =?utf-8?B?c0Vxbk81Vm9rN3BYMTNYbVEwUURNc2lScDY3aUFvWWIyR0paaTA3QUxmK2JV?=
 =?utf-8?B?Y2JNUFdwRFJnVmtFRldNS2c2WU5XaGR6TWtUbHNZZUoydVBkWnBLRzhBbGkz?=
 =?utf-8?B?YVMyMno1eDBvOHFWYklwYTJxUEEydzBKbS9mMnNTRGN6TVlZbWVwNEFncWRz?=
 =?utf-8?B?N0thNmg3c1F0WWRkaUhIRGJYZCs0aE1XQmJxUGNjQmE3dTNTK0NLREVDYzU1?=
 =?utf-8?B?c1RWL1IyNkN4WXZUR01GRmtrZStiYkJKVnAyS0pUQnhqakF1UUNUZG00cjFP?=
 =?utf-8?B?RkphTllNR2RlYTFaTVAxN1NLR0dmTmphMDdkQW42UWFWaXN6WTdONGw5MGh2?=
 =?utf-8?B?RjhxdURVQ0NIdVo2Z0RrQXlyamlKYzUyMDlldm1oYmx1Qngrd1dvdCt6ZXJi?=
 =?utf-8?B?SlZ5cTR4T0FYNVNPOU00VUlrMkNPR1Y0QzBrTHN6bG9VRzNUb2RFS21PcnhD?=
 =?utf-8?B?dE9sdExPb1BSWmtuZE9jSUltWGprblNzMUtUdEJZSzFja0VCdDZiTGIzNWQv?=
 =?utf-8?B?dGQvaWNDNXhIbW51dEEzdWcxeWRCaGpEYitOUVZ1eGhNZjBLSk8waW8vK01D?=
 =?utf-8?B?ODl6SnpYeDN2RGJiTHhyRkNDd2o0eXlwM0tUYW1ZYys3L3FuM1BCMVVsZGUv?=
 =?utf-8?B?NHlIY0pjUXFOemgwanl3Z3dGbXZCUUFZSXdXQzZPQ1VHSzFYajNBR2NSbzlB?=
 =?utf-8?B?ODdUNVhrTU4yRmhtN2VJNS91ejBtVm1GOXlHd1VEanZRcXk3T0t4c2l2WHFB?=
 =?utf-8?B?U1ZrSTFjUFF5MjJXdXFnV3Q3UmlrNFRQeG9CQUl1amxHcll3UUM4T3d5ZG56?=
 =?utf-8?B?QU9ZVnNDRGJFbXNxd0luMTFNMmwyU2R5Mk80MUlNSWtTNFV4REtVbnpLbmlL?=
 =?utf-8?B?eis2NzBFVndRN21ReTBYdW1QQzNkOFozd0czRklqczhuUEhjRDVYMTRzNTNF?=
 =?utf-8?B?UjZHS3BnSDlQQ2dJdlB6WERVSFJlWit3Zldxb3Q5R2hXMldJRXZXcFdLdVMv?=
 =?utf-8?B?eVRIN1FFVFdhMjloRi8zMFdkL1dvc0VXaXBBS0dSWm1HdmtzcHBNeCtBQ3hi?=
 =?utf-8?B?SFphSVdLM1dmWXdNeWRXSDExWHQzT2FqdGsxQ0RQYXlMWWEvdUlhYWlWUGVt?=
 =?utf-8?B?b1djbFNNYzlSYmo3RFRPelVxaFlHbHR5dVRXL1I5am1DRUFKU3pnZHV2OXhX?=
 =?utf-8?B?NG4zU3ZlWlAvSzNERThTWEFBa0JKSjlGaHBKYkJIYnczSmNBc2FHeWFERjlo?=
 =?utf-8?B?Yko1ZGE4eW5DcVcrRTMzbnZpZURFSktJOFBsNUFUWUJ4VTdseCtwelhQT2NP?=
 =?utf-8?B?Y1hQRmVlMkV1cnFWVXAwQm5Pb1JVb0p3em9vaWVSVXUrSmFMNUNmbHoyMUgv?=
 =?utf-8?B?WjlJc3BKL2JMZmM0cU5yaGxDU25WcWpoU0psbFBBSC8wbm1XS2JBbWl4Q0k5?=
 =?utf-8?B?bE9NOURNTGFBQzkzSzFHWVE0SUd4TzZKNW16MDkvaVV6WTZjejgrS0lvL0lO?=
 =?utf-8?B?U3JCaVVsSU9ua0Vneitqd0RERExTZFVDaG5RSi9lQmkwY3dSNjU4OEVKeHlY?=
 =?utf-8?B?N3Z1NFhUeG5wcXA2N3hwZ3RwTWJNNGQ5SUJaakFSZ0lPRWdlOSsyUTVSQ2Ns?=
 =?utf-8?B?OHZYLzRiOHFVekxLVGNVVTdiSTFKVHBURnc5Z09SUDdQeFFsQ01PNk9Za0x1?=
 =?utf-8?B?bVIxc3NudjFTUnZWQkwxZzlHcGdyVHRXRTRBK1p6YitSMFlhZnJ3TzBNdG1h?=
 =?utf-8?B?YzJla1VGNHJ5NzNEdVBQRXMwbXVDQjRkNzBnamI5TTBsOEsvM2N6azBHWkpT?=
 =?utf-8?B?Z3dmU0MwYmdpTmxGc0E3K29sYmxPZXQ1N2NEL3dyNWFWWE56UW1yM0ljS3cv?=
 =?utf-8?B?OWNGbUN6M0dXWVNEZ0QvSjdhZExFcmREdDBBZHA4Z1FFUlhqZEtaY2VvSUJL?=
 =?utf-8?B?Ynd5SkVlSm44aWx6U2J1bnJCMTZuejIvWDdhYWJNU0xqUU9QdXNod1RvZUpj?=
 =?utf-8?B?NWtnL1MrMGcweUo2bHg0NzJPbytwYm1mdlBzejhVSUN6R3BJZmNzYmNYcmJ1?=
 =?utf-8?B?cjkyS24wb0o2MHR5ZGgrVlVPdzhvS0ZqekJSdGI0RlBGemNtcko1Y1AxQjFS?=
 =?utf-8?B?bkN3c1ErbFNiK1EvVjF3dVhXTFF2bGx2cCtDZ0t5Q3FlNUNlT1lBS1JMZkpR?=
 =?utf-8?B?N0JUSDBnME5lVHpHSUM5TWZBeDcrNEdJUFlQOVA5UVRVQXQ4SFhudz09?=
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
X-Exchange-RoutingPolicyChecked: dSJhoUB5ZGioucACgYV7NdAVRnfQV4ASF/GSaeWh6lWsnkjBkqOqpRAijY8kJtCL+572Wi5bT7znmmA7zoGhIg8Y5Bmnynn5Gvy0Cb0QcC4hBD0rvFelQthXX8Qe5yKR4Na7FLzC6npFeG4rGc/K/PLIdRb9+OSA2sz2czK4nVozZgEMgE+OuUaQyTY62D7LjDN0FvxJeGVy4VROqPGvAAKBqmRV7Q/Y174dIgBo/CKa+bnxlENKN1X8oONTBcfVQxvUrMxMzhj5aGnKR4giFYflcrcTRLVshXVZZ0dt7EyINHYKGqjaVlTetyLZeedfWBASpN/YVPgSNKlr0LcnyQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe6c38c0-8148-471c-affe-08df5e83f880
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 10:28:21.2586
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: m6AsN24lXSss3sZceaGjgW7qCscLHjA7wLVijFsyuQXIE3bSwZT3nc86dpXaqf9h7JN0/0bdXSndShMKx13EEIMFF62CPjRTlYmtXNZTz68=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6496
X-OriginatorOrg: intel.com

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IHNhc2hpa28tYm90QGtlcm5l
bC5vcmcgPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+DQo+IFNlbnQ6IFNhdHVyZGF5LCBEZWNlbWJl
ciAxOSwgMjAyNiAxOjM0IEFNDQo+IFRvOiBJbGljaGV2LCBLb25zdGFudGluIDxrb25zdGFudGlu
LmlsaWNoZXZAaW50ZWwuY29tPjsgaW50ZWwtd2lyZWQtDQo+IGxhbkBsaXN0cy5vc3Vvc2wub3Jn
DQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggaXdsLW5ldCA1LzVdIGlkcGY6IHJlYWQgWERQIFR4IGNv
bXBsZXRpb24gZGVzY3JpcHRvciBhcyBvbmUNCj4gd29yZCBvbiBiaWctZW5kaWFuDQo+IA0KPiBU
aGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAx
IHBvdGVudGlhbCBpc3N1ZSB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTWVkaXVtXSBpZHBmOiBtaXNz
aW5nIFJFQURfT05DRSgpIG9uIGxpdHRsZS1lbmRpYW4gcGF0aCBpbg0KPiAgIGlkcGZfeGRwX3Bh
cnNlX2NxZSgpDQo+IC0tDQo+IA0KPiBjb21taXQgOWI1ZTI0NGUwMGFmNDY1ZjY1MzQ1NjZlYjUx
MzkyNWNiZjA1ZjdhMg0KPiBBdXRob3I6IEtvbnN0YW50aW4gSWxpY2hldiA8a29uc3RhbnRpbi5p
bGljaGV2QGludGVsLmNvbT4NCj4gDQo+IGlkcGY6IHJlYWQgWERQIFR4IGNvbXBsZXRpb24gZGVz
Y3JpcHRvciBhcyBvbmUgd29yZCBvbiBiaWctZW5kaWFuDQo+IA0KPiBUaGlzIGNvbW1pdCBjaGFu
Z2VzIHRoZSBiaWctZW5kaWFuIHBhdGggaW4gaWRwZl94ZHBfcGFyc2VfY3FlKCkgdG8gcmVhZCB0
aGUgNC0NCj4gYnl0ZSBYRFAgVHggY29tcGxldGlvbiBkZXNjcmlwdG9yIHdpdGggUkVBRF9PTkNF
KCkgYW5kIGxlMzJfdG9fY3B1KCkgaW5zdGVhZA0KPiBvZiB0d28gc2VwYXJhdGUgMTYtYml0IGFj
Y2Vzc2VzLg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwv
aWRwZi94ZHAuYw0KPiA+IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWRwZi94ZHAuYw0K
PiA+IGluZGV4IGJkMzQyZGUzNWMyZTYuLmM2ZTE0N2IzOGE3MDEgMTAwNjQ0DQo+ID4gLS0tIGEv
ZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWRwZi94ZHAuYw0KPiA+ICsrKyBiL2RyaXZlcnMv
bmV0L2V0aGVybmV0L2ludGVsL2lkcGYveGRwLmMNCj4gPiBAQCAtMjM2LDggKzIzNiw3IEBAIHN0
YXRpYyBpbnQgaWRwZl94ZHBfcGFyc2VfY3FlKGNvbnN0IHN0cnVjdA0KPiA+IGlkcGZfc3BsaXRx
XzRiX3R4X2NvbXBsX2Rlc2MgKmRlc2MsICAjaWZkZWYgX19MSUJFVEhfV09SRF9BQ0NFU1MNCj4g
PiAgCXZhbCA9ICooY29uc3QgdTMyICopZGVzYzsNCj4gPiAgI2Vsc2UNCj4gPiAtCXZhbCA9ICgo
dTMyKWxlMTZfdG9fY3B1KGRlc2MtPnFfaGVhZF9jb21wbF90YWcucV9oZWFkKSA8PCAxNikgfA0K
PiA+IC0JICAgICAgbGUxNl90b19jcHUoZGVzYy0+cWlkX2NvbXB0eXBlX2dlbik7DQo+ID4gKwl2
YWwgPSBsZTMyX3RvX2NwdShSRUFEX09OQ0UoKihjb25zdCBfX2xlMzIgKilkZXNjKSk7DQo+ID4g
ICNlbmRpZg0KPiA+ICAJaWYgKCEhKHZhbCAmIElEUEZfVFhEX0NPTVBMUV9HRU5fTSkgIT0gZ2Vu
KQ0KPiA+ICAJCXJldHVybiAtRU5PREFUQTsNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBT
aG91bGQgdGhlIF9fTElCRVRIX1dPUkRfQUNDRVNTIGJyYW5jaCBhbHNvIHVzZSBSRUFEX09OQ0Uo
KSB3aGVuDQo+IHJlYWRpbmcgZGVzYz8NCj4gDQo+IGlkcGZfeGRwX3BhcnNlX2NxZSgpIHJlYWRz
IGNvaGVyZW50IERNQSBjb21wbGV0aW9uIGRlc2NyaXB0b3JzIGZyb20NCj4gaWRwZl94ZHBzcV9w
b2xsKCkgd2l0aG91dCBhIGRtYV9ybWIoKSwgY2hlY2tpbmcgdGhlIGxvd2VyIDE2IGJpdHMgc2Vw
YXJhdGVseQ0KPiBmcm9tIHVwcGVyXzE2X2JpdHModmFsKS4gIFdpdGhvdXQgUkVBRF9PTkNFKCks
IHRoZSBjb21waWxlciBjYW4gc3RpbGwgc3BsaXQgb3INCj4gcmVmZXRjaCB0aGUgcGxhaW4gMzIt
Yml0IGxvYWQgb24gbGl0dGxlLWVuZGlhbiBidWlsZHMuDQo+IA0KPiBUaGF0IGFsbG93cyB0aGUg
c2FtZSBtaXhlZC1nZW5lcmF0aW9uIHJhY2Ugb24gbGl0dGxlLWVuZGlhbiBzeXN0ZW1zLCBwYWly
aW5nIGENCj4gbmV3IGdlbmVyYXRpb24gYml0IHdpdGggYSBzdGFsZSBxX2hlYWQgYW5kIGNvcnJ1
cHRpbmcgWERQIFR4IGNvbXBsZXRpb24NCj4gY2xlYW51cC4NCj4gDQo+IFNpbmNlIGxlMzJfdG9f
Y3B1KCkgaXMgYSBuby1vcCBvbiBsaXR0bGUtZW5kaWFuLCBkcm9wcGluZyB0aGUgI2lmZGVmDQo+
IF9fTElCRVRIX1dPUkRfQUNDRVNTIHNwbGl0IGFuZCBhbHdheXMgdXNpbmcNCj4gbGUzMl90b19j
cHUoUkVBRF9PTkNFKCooY29uc3QgX19sZTMyICopZGVzYykpIHByb3RlY3RzIGJvdGggZW5kaWFu
bmVzc2VzDQo+IHdpdGggbm8gb3ZlcmhlYWQuDQoNClRoYW5rcyBmb3IgdGhlIHJldmlldyEgSSBh
Z3JlZSB0aGF0IHRoZSBwbGFpbiAzMi1iaXQgbG9hZCBpbiB0aGUNCmxpdHRsZS1lbmRpYW4gcGF0
aCBkb2VzIG5vdCBwcm92aWRlIHRoZSBzYW1lIGNvbXBpbGVyLWxldmVsIGd1YXJhbnRlZQ0KYXMg
UkVBRF9PTkNFKCkuDQoNClRoaXMgcGF0Y2ggaXMgZGVsaWJlcmF0ZWx5IGxpbWl0ZWQgdG8gdGhl
IGJpZy1lbmRpYW4gcGF0aCwgd2hlcmUgdGhlDQpzb3VyY2UgY29kZSByZWFkcyB0aGUgY29tcGxl
dGlvbiBkZXNjcmlwdG9yIHRocm91Z2ggdHdvIHNlcGFyYXRlDQoxNi1iaXQgZmllbGQgYWNjZXNz
ZXMuIFRoZSBsaXR0bGUtZW5kaWFuIHBhdGggYWxyZWFkeSBleHByZXNzZXMgdGhlDQphY2Nlc3Mg
YXMgYSBzaW5nbGUgMzItYml0IGxvYWQgYW5kIGlzIGFuIGV4aXN0aW5nIG9wdGltaXplZCBwYXRo
Lg0KDQpBcHBseWluZyBSRUFEX09OQ0UoKSB0aGVyZSB3b3VsZCBiZSBhIHNlcGFyYXRlIGNoYW5n
ZSB0byB0aGF0IGhvdA0KcGF0aC4gQWx0aG91Z2ggbGUzMl90b19jcHUoKSBpcyBhIG5vLW9wIG9u
IGxpdHRsZS1lbmRpYW4gc3lzdGVtcywNClJFQURfT05DRSgpIHJlc3RyaWN0cyBjb21waWxlciBv
cHRpbWl6YXRpb25zLCBzbyB0aGF0IGFsb25lIGRvZXMgbm90DQplc3RhYmxpc2ggdGhhdCB0aGUg
Z2VuZXJhdGVkIHBvbGxpbmcgbG9vcCB3b3VsZCByZW1haW4gdW5jaGFuZ2VkLg0KDQpJIHdvdWxk
IHRoZXJlZm9yZSBwcmVmZXIgdG8ga2VlcCB0aGlzIHBhdGNoIGZvY3VzZWQgb24gdGhlIGV4cGxp
Y2l0DQpzZXBhcmF0ZSBmaWVsZCBhY2Nlc3NlcyBpbiB0aGUgYmlnLWVuZGlhbiBwYXRoIGFuZCBs
ZWF2ZSB0aGUgZXhpc3RpbmcNCmxpdHRsZS1lbmRpYW4gb3B0aW1pemF0aW9uIHVuY2hhbmdlZC4g
SWYgdGhlcmUgaXMgYSBjb25jcmV0ZQ0KY29tcGlsZXItZ2VuZXJhdGVkIGV4YW1wbGUgb3IgYSBy
ZWFzb24gdG8gcmVxdWlyZSBSRUFEX09OQ0UoKSBvbg0KdGhlIGxpdHRsZS1lbmRpYW4gcGF0aCwg
dGhhdCBjYW4gYmUgYXNzZXNzZWQgc2VwYXJhdGVseS4NCg0KU2luY2VyZWx5LA0KS29uc3RhbnRp
bg0KDQo=
