Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796226472;
	b=WzrJwdITdPtWJV7BIH2MELkX+JfLypY1/HwZ5l7KNTMQqFrBNppD+7IGQswGg9mfpi5f
	 eo+i94gmES/OQoPvfFDKDfwNB+7sxuxFkCDMvbacznOVidVQkPz4RlhBVfnLsgRCX4HUq
	 cQjIcbSt9pY3SZ7LeRkMFEqVWRKFv1d4LSKXFzhNcW5EeIE1rG6NzS1KQgg3M40LbM4fa
	 cHlZTZQ+pGAOYVK9Xk1AjNHIAZ8iCQr4yZDWFcqHunIUYTLf3A2c2U206XoLsp05d8mcI
	 NzyVUS5syBwAQhUryzhojdK+MWWfjt5gmZmWQfHuUgduW/i8i7dsMO/HYXTaOmmRxIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226472;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=7rkpsbPvyXnCi9aNJU+L6AXlg9PKa+ARLRY8CNUuZVs=;
	b=pkM0dstF/Ryb9OEbG3bWMW6KJyD+m8+JlKQ1y82ewswq3cYU0gKqzTBGFKDxjHf/55ux
	 aPGyCYYW/14YcsIrbuhJmQB3WTPg8BMoI8CBHMO4NgTNMNIpyWIPDwfveh3mKgQHf+EOC
	 uJXk7PgNQboiTKdONGLwp1JV6O4OGgA5ULxYI5XJ28mHY/bsEakCkIAvlxmTZfOoI1Hjm
	 LUBKo1b1LJOULOjWJz8S2nidP3FGLWClJ5tr3K7h65GYcDg9/3+l/xScnPEoaZ5WVRrUi
	 VLuviPif6DDdXAQhd0TvZJqdFHERDVudxUlvqVVkq6jklXao60HYryIEnZJDU2NFPZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mi7LhZYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8EF606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 15:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mi7LhZYo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796226472; x=1827762472;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=7rkpsbPvyXnCi9aNJU+L6AXlg9PKa+ARLRY8CNUuZVs=;
  b=Mi7LhZYoBdUvaTFzSMg6uHEohlLhpurZRBu1Rnt/fJWSWpOdEp/8wMsJ
   ovPBzajKtpmteiAWpZbhU51qPZHxLVT/77jMb7H/fascrLdp3r68Uth+n
   H+Rb2a6AFzxWoC7P2SFabPwkZwia6eC+qrz7l75xO9h6FyQAjHOFsIgY3
   lmBlQbloM/4HGM4ZYrKdBRh/mUhsaw3+k605DgPRFtMD6GHZuuVil6SxN
   QrfWD5GFYPA1tWutpI6F/J7AAu+nfwdQcaX7zPBgOxS0uOw16fTU07EB2
   QEVZNzWwhDhT/0Yv0Un22uVtb6mPZEk+Wj3KUAn52RmBZ+UQjtzzpT5NN
   g==;
X-CSE-ConnectionGUID: QXFtUBUXSZKu/fNszU7Bqg==
X-CSE-MsgGUID: dwMl0wAfRfiyYVOrrGmUVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5158915"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5158915"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:47:52 -0800
X-CSE-ConnectionGUID: u//2RjcBSO2WQv8++lW0EA==
X-CSE-MsgGUID: xWLVMnoyT0mx7EI3g88XHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13386949"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:47:52 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:47:51 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 07:47:51 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.27) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:47:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tVSUVS7EslDTAa1yJeu6561LL8mpL9w1F4Fs4KeIZ6PCsg0HOvhSB6xcElEWo5KMI6+UKo6XxkBrtfeSGBM/6N7wBHjjfqlCRBLzikvsgzS1tubB/2H8WtelJcZ4k6sKtrbWxI+ECT1YpsvdU8jxHiF2dViUSeKswYDLBDr62H0BnZrDn8zifOhfawwVlBYjsVNby4FD4jYA9CTSWGTr4yrdX29Fv+Dx+pi7V1kYuk1ZUplSKBmdF0VW8cNKV80s92O3nqWS4mWtcuB28HdQv2Yrd2DlysKFyVVrq7to94IR31+upghl42w1XOG1ZOHwHY+gnOAMs1iyqWzuUY10Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7rkpsbPvyXnCi9aNJU+L6AXlg9PKa+ARLRY8CNUuZVs=;
 b=aOBlSQbE6Qof+clxstN0EOFRNH9JGX4NHGOeEpmEjfO/BiY7lNMbdsi+1kbq2dI+qZ3xIILP4tY0UKdFEUXs5nIGuhmjEHUphTBmMS/m8BOc6j+JFlHqHqpGmxefk6YmSAWYyjkua/2Jr69N1doZTnFIAWBW2vLfROUS28WjL57KU4cGeBui84+QJs8Cf7PPrvy5LANSsM1mUE13t+U7/yHNHsVxXWIFp87ilwCyyXfTy76E5OygJUGFgVCnf8wHYUwf6Wug1RT1L7ggqm3K5UcY/pKWEWQO1sE4oRsnOYAxJCLtuqeTpyajvTX3JgfNRI/gBUGn9brZwKCQkUhijQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by DS6PR11MB816619.namprd11.prod.outlook.com
 (2603:10b6:8:528::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:47:47 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:47:47 +0000
Message-ID: <d0aec2b0-34af-4d37-b11b-f8c1a0582d39@intel.com>
Date: Wed, 2 Dec 2026 21:17:38 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 01/10] drm/xe/hwmon: Initialize fan-control backend and
 table cache
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261202125637.1581881-1-karthik.poosa@intel.com>
 <20261202125637.1581881-2-karthik.poosa@intel.com>
 <sashiko-outbox-245840@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-245840@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0014.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:179::7) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|DS6PR11MB816619:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e933fc4-64d6-45c0-c959-08df508b9ce0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: clgZspJUp+QrWnAJ4KWzlE1MFgDU6469aVI1+zKcoy085A9X4/cIPUEUFmbB1zZzeS8Eeu1ry9Trh7W7igYK1vztnAZAeYPHvYjoECjssDuKATBpowAXfR/YXHUgE5JyTA6yWQV36k0XQo/0KhvnjvrzJdaO7UGvnQc12ipibH7TPvrEbQ3jeGMGXMaHhEv4nWt8qcPmVh5BOPCq24mqZFXaYTbG+TXR7cszIiNWKwWicAPBDwmkhjVFK8i1rh7Hxv46RHG4QtVLp9VhiKUGsqzXaGxDXVqTODEXemrUqg1xo8l0fbLzDLkSwuQgnkPfny4dUa8O9TvY42e9C763mGsXLyjvhr6ZMoOet7RdG+uqGEplXIRDcvAfgsZ0muy5OUvim3uiWNrPpCQAST5LfcXd6M46QMl9GY8NBwKeeW51Mnjq207nVsODZ3COfrbLQrRfSl/xYX2m9ikmYHYml+BcB/bu4WMNFp6UlTHvpGOKB2DKHIAc4g0Jhm9pz7B6Bv+q9L9+bmcR2Tk/tKS9jFKOGr537vsamQAG+xrjcpRp/dZiPczmo+fI3Bv8Q+xn6PqL1aYZS1Sptlh5Ma5qsvz+eb3NKax/mFifJjycOydmBVVWQACwc5Eou8W/WMyMcDY5PfpwWf22ASr6xGVw3CHbMVaX41K+j//uzDG2D2U=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR11MB960200.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WjZIaitTQ1Q3bFBWSTdUTCtyZExkMGdVSjZnUnVXM3lkNnNKejFCMXdqZnZB?=
 =?utf-8?B?a2pCNEdHekdtckFoWGdxcEZJUk1zSmswcnVyOEl4eTAyUlQ5WnhISEJ6ODlu?=
 =?utf-8?B?VWlTcWZ5djFEd2dudXFsTnZxZ2NDak4zTjIxTFV3Rlp0UDRIWGdIM2FOK29B?=
 =?utf-8?B?Z1ZQMlp6Q3ZNMVpwdHhySWNIZjVPb0hEaWJHU0ZQaEswZGRqZjRrUzBoc2lp?=
 =?utf-8?B?L1J6djFYa3Vpenp0RXkyQW9nUWdsb2hkQzV4eFFNcFEzdWFQQWlIcVg1VTcz?=
 =?utf-8?B?bUhWaW1IeTA5RE5SOUlUcHp2RzNxYW5IaE1vQ3Nxd29UZkRCdnlrU0xZZmp6?=
 =?utf-8?B?cnhCVDFOR2lOK2twYnJ1d2xXYTgwK2ZlUkd2Mk1tNTI1eGtsWnR4UTU3UHQv?=
 =?utf-8?B?bzVueHNYOXlUb0hEd2EwYWdrbkVuZjNJOXBCZFNJQ1dKOTFSOFZJVDFtci9a?=
 =?utf-8?B?cDJTWndzQ1djQ28zK3BJRTUrTjR0SmoxM3JHYnBrYnhBUERuYzVoa1hoQkpP?=
 =?utf-8?B?MXlOd0orTlplczA3MGt5U1EzZlZpcHNES20wWTN6amNwOEtIOFpBUEdNTDRP?=
 =?utf-8?B?WDdpWXNzUElEREZ0TU4zNGNZUERTbVdIY2NSL1hEZE5HZFgzL3VQQnpjeUlD?=
 =?utf-8?B?cDRuN2IzOVJtUVNWbXdCSDBuT3ZVQU0zZk54MUxraFVWaWJxUGJSU0VOemZR?=
 =?utf-8?B?WWpBVHlTK0IwNlZ0bVRPOTZmd3FJa1NxTW9MU0NrRmR0dWtBZHJtQnZnZjVH?=
 =?utf-8?B?Q0dLMDJEN2NYZHBnNTNrRElBUHZrdnZ3cjJ0UmVUMGRJNXVuQUx3TjE2K0FX?=
 =?utf-8?B?VG8rRmZLaFd3NHBTdzUxTWErWjlhNzZDWlhZekMrSVVGRjhid3B0UFdaVG4r?=
 =?utf-8?B?bHVxbzRVSDB6WGZyRU4wSzRPeTM0VHNzWDJ2V3VZYUJ1QnlKbVQ5N3REYUlG?=
 =?utf-8?B?UnVCNlVMYWJlSUhzR280QlU1SFpHM2RYTkxHUFNXTG1PUDlEMjd2MWh1ajZQ?=
 =?utf-8?B?TVEyVXBzcEhOemtqWDZWVTkrcDRKZWw3MVZxZVo2cmdvSnNndHIrQ2p6L2tI?=
 =?utf-8?B?K2d1eU13YURQSnhOemF2Nzk3Q0hmbFRoaWRxMWFuYnovYWZlcU5Fdzg2RVFN?=
 =?utf-8?B?MVVtOG93Z1RrSTlHVXhpa2dtMTNZUm5IQTZNZ3lnY2loUzB3M1pUMjR3Y0ZQ?=
 =?utf-8?B?N3BGQkRsdjhPQ2p6dGJPZ1dZaHZENXJSM1ZTazVSMENzckY4eldaR0ppbnNy?=
 =?utf-8?B?VTJUVys0VzFiZmZkbTJYdlE2UG16R0dLZ2ZNcDFzR0dqT2xWQitsbzUwbTVV?=
 =?utf-8?B?dXp4ekJBYlB1L2UyMzJWRnErKzJCSmZMNVJpVFBmZk1jd2hmaWpwMHpDRFdN?=
 =?utf-8?B?dW1CYnMxTFRHR0l0dENaL004K0kvOXAvZUpneHA4SnNSLzdqWTJKOG0wY2dH?=
 =?utf-8?B?M2pNOFdVVTNFNXA1SlBsY3BNSHQ1SWZudC90OEVIU2hjZTJEZWNuZUlGT0Mw?=
 =?utf-8?B?ak8vTitwZXp6MXFYMmhCSGp1cExmWVQwQXlDUDMvdE5BcG45QnFGeU5ZdWdX?=
 =?utf-8?B?azBVSnpNc0RlSUIwcERwNnVtNHcvYzdzRVQydGlTYTlxYXVWNFJvTHpTQlIy?=
 =?utf-8?B?Q1MwVEt6ZUEySEs3OGxRZktDYUV0cU0xcXZSZTQ3UWN0TER0cjhZYnkwM1BR?=
 =?utf-8?B?YVA5OGNqMFdZVjE1R0p1RUMzcDdZWHBOUysyZGhwTHo2R3krWG1VV0p2UkFl?=
 =?utf-8?B?dEg0dENEQzFWcjNQaldIWHJlQkJGcTA0RWpCTEovaHNQTnV0TlZ4SFlIYTVp?=
 =?utf-8?B?Y2Y1WHoyRzhGVlZlb3loejZtSWVFTG9GM1dHOFNtS1FPdy80aWFXUDVVQStZ?=
 =?utf-8?B?MlZzV20zMFc4Y1lZeTV6QXdjZnVUd0h6MXY3T3kzK2JJR21XdDJJTWx0QUJ4?=
 =?utf-8?B?WW1MN1NSN1d4ZDllNjZOYmV4a3hUSVh6ZVJNM3BNeDRYZ0pHSzFqVURzSm1X?=
 =?utf-8?B?MlV5YmtJWHFWOHF3Uk12MWtzYVZucnJiZERxakx5dkJGRmEvU3gyZ3BLdTdZ?=
 =?utf-8?B?US9xMk1HUFVaYi9ERmswelNYcjhGK1Arb3hsZUFYQjJiU2U4Qmo1WWpuclZK?=
 =?utf-8?B?b2l2eHkvcXFJSXE3cUJDOUw2SUZ3RURuSUVpQ2ZiV2pNVVdZNnlrODlYR0ZZ?=
 =?utf-8?B?SDVhM1FueDZOWW5PeDhxdmhsUEJvcmdzUDcrNWl2YU5Nbnc1UTZMVkk0Ymlm?=
 =?utf-8?B?V3ZHZk5VTC9qUG5FVitqT0NCaFVMU05waWtrNU53cXplNGJ4T2VFNkRSYUN3?=
 =?utf-8?B?MERxTWlCR0hDaUpBYmQwQ1RVOGJZd2w5OXdVejdkQzh1YXRLVmhWUT09?=
X-Exchange-RoutingPolicyChecked: dliyncGfFAXDK1a5OA3FCTk44roT2GZOEB+HcGe/OJ2BTnWxDtlhucmLDmToov6zu1Epqo56yPG3oXC8RVTNC9gl7ZemtbHQ7mZ+fBy+D9UbPX/NgH0fRno6bXqqWEgKfQy/k18yG4XCJs1VlHPvzxOTyZUXfz6EbFzXDZP19FbnILgrWiutFdlBc5Th5gs+WZAgVmbsSWwLFY2tbdKMBjIHblGuFVK3bwmZQ86tsxBZE0tiU87lTQwjD7mLhaozv1ZfcqS6ZWOdtPXWRaTrv+DAweShfUe5X3qKjfQwouj09z2j+EJNX/twrzVmDqc6aRqRo+fkTl16eQ1sOGp62g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e933fc4-64d6-45c0-c959-08df508b9ce0
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:47:47.5634
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DZsFy6AuqsoX2qvRxzjG9nCddEfQqbsC4caBn/4h6NYCPb5CSDCC7YJYQe4Yklfw4ir6bHK6SIiXN9fM2rGQwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB816619
X-OriginatorOrg: intel.com


On 02-12-2026 18:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/xe/hwmon: spurious warning on DG2 in
>    xe_hwmon_get_preregistration_info()
> --
>
> commit 038329fd7e943a8ca271fe720ffbfae8ffd4a54f
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/hwmon: Initialize fan-control backend and table cache
>
> This commit initializes Xe hwmon fan-control support by detecting enabled
> fans through a bitmask and caching firmware stock fan control points.
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 171990602f537..af74f96ade517 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> [ ... ]
>
>> @@ -1082,17 +1123,112 @@ static int xe_hwmon_pcode_write_i1(const struct xe_hwmon *hwmon, u32 uval)
>>   			      (uval & POWER_SETUP_I1_DATA_MASK));
>>   }
>>   
>> -static int xe_hwmon_pcode_read_fan_control(const struct xe_hwmon *hwmon, u32 subcmd, u32 *uval)
>> +static int xe_hwmon_pcode_read_fan_control(const struct xe_hwmon *hwmon, u32 subcmd, u8 fan_num,
>> +					   u32 *uval)
>>   {
>>   	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
>>   
>> +	return xe_pcode_read(root_tile, PCODE_MBOX(FAN_SPEED_CONTROL, subcmd, fan_num), uval, NULL);
>> +}
>> +
>> +static int xe_hwmon_get_fan_enable_mask(struct xe_hwmon *hwmon)
>> +{
>> +	int ret;
>> +
>>   	/* Platforms that don't return correct value */
>> -	if (hwmon->xe->info.platform == XE_DG2 && subcmd == FSC_READ_NUM_FANS) {
>> -		*uval = 2;
>> +	if (hwmon->xe->info.platform == XE_DG2) {
>> +		hwmon->fan_enable_mask = GENMASK(1, 0);
>>   		return 0;
>>   	}
>>   
>> -	return xe_pcode_read(root_tile, PCODE_MBOX(FAN_SPEED_CONTROL, subcmd, 0), uval, NULL);
>> +	ret = xe_hwmon_pcode_read_fan_control(hwmon, FSC_READ_NUM_FANS, 0,
>> +					      &hwmon->fan_enable_mask);
>> +	if (ret) {
>> +		hwmon->fan_enable_mask = 0;
>> +		xe_warn(hwmon->xe, "failed to read number of fans, ret=%d\n", ret);
>> +		return ret;
>> +	}
>> +
>> +	/* Check if fan mask exceeds FAN_MAX and log a warning if it does */
>> +	if (hwmon->fan_enable_mask & ~GENMASK(FAN_MAX - 1, 0)) {
>> +		xe_warn(hwmon->xe, "Fan enable mask exceeds %d supported fans, clamping\n",
>> +			FAN_MAX);
>> +		hwmon->fan_enable_mask &= GENMASK(FAN_MAX - 1, 0);
>> +	}
>> +
>> +	xe_info(hwmon->xe, "Number of fans detected: %u\n", hweight32(hwmon->fan_enable_mask));
>> +
>> +	return 0;
>> +}
>> +
>> +static int xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
>> +{
>> +	bool found = false;
>> +	int point;
>> +	int ret;
>> +	int fan;
>> +
>> +	if (hwmon->xe->info.platform == XE_DG2)
>> +		return -ENODATA;
> [ ... ]
>
>> @@ -1865,11 +1996,18 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
>>   		if (xe_hwmon_is_visible(hwmon, hwmon_energy, hwmon_energy_input, channel))
>>   			xe_hwmon_energy_get(hwmon, channel, &energy);
>>   
>> -	/* Initialize 'struct xe_hwmon_fan_info' with initial fan register reading. */
>> -	for (channel = 0; channel < FAN_MAX; channel++)
>> -		if (xe_hwmon_is_visible(hwmon, hwmon_fan, hwmon_fan_input, channel))
>> -			xe_hwmon_fan_input_read(hwmon, channel, &fan_speed);
>> +	if (hwmon->xe->info.has_fan_control) {
>> +		xe_hwmon_get_fan_enable_mask(hwmon);
>> +
>> +		/* Initialize 'struct xe_hwmon_fan_info' with initial fan register reading. */
>> +		for (channel = 0; channel < FAN_MAX; channel++)
>> +			if (IS_FAN_ENABLED(hwmon, channel))
>> +				xe_hwmon_fan_input_read(hwmon, channel, &fan_speed);
>>   
>> +		/* Fan control tables initialization */
>> +		if (xe_hwmon_read_fan_control_info(hwmon))
>> +			xe_warn(hwmon->xe, "Fan control tables are not available\n");
>> +	}
> [Severity: Low]
> Will xe_hwmon_get_preregistration_info() emit a spurious xe_warn() on
> every XE_DG2 probe?
yes as fan control not supported on DG2.
>
> dg2_desc in drivers/gpu/drm/xe/xe_pci.c sets has_fan_control = true, and
> xe_hwmon_read_fan_control_info() returns -ENODATA on XE_DG2, causing
> every probe on DG2 to log "Fan control tables are not available".
I shall create new .has_fan flag, and has_fan_control to separate this

.has_fan -> fan support

.has_fan_control -> fan tables, tjmax control support

>
> The same warning is also logged when xe_hwmon_get_fan_enable_mask() fails
> or reports 0 enabled fans, because its return value and fan_enable_mask
> are not checked before calling xe_hwmon_read_fan_control_info().

warnings are expected if FSC_READ_NUM_FANS fails in this case.

we shall call xe_hwmon_read_fan_control_info(), under has_fan_control 
flag, and

xe_hwmon_get_fan_enable_mask under has_fan flag.

>
