Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253034;
	b=eIBwktnYyq3avMwsb/FP4Wj7Tz9E8/1QR7fsKCKY7iINxbpG/UHQu0aAEet0Tjqfsx54
	 XayXI+6U+74Fj8SkFwQS4pdrhDytywpipBz/Q+vB7bLACjSzTVzTBvxf5ZtYFyVZ1+62A
	 6MpHfJdl21eDMu0KgYOQ3WkNh4XfRucKydpcjjIXTSAn1wD8YMwZDtsnvNkpODN6UQSXK
	 leKVXoR93igHlue6H5x2XnU3L/MA3Qzm39kmwYjFNJGP4f7jXJ2772JbNuLAJpM0DTZcW
	 agV4Ttp1Mkwl59qlhTaRbCoOBZNwlU2bXzaYNiWHuJMadhcjV6h8k35LcL0hNJtzp0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253034;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	bh=rfWwZbnxBcG+15YAFZ87wfPDwT27XhOaL0V7WFd2fuo=;
	b=khUb9Y7GE8uGnDD06WC0dC/9kIzhTiEen5ek4OWwt7FSgoMznLrDdjw7+nXFHllqu8m+
	 AXjTpOwGuSWwhzIs5xk96DmcRq3aRpffKp6Y6Ib9vLQuwo6LhbtEvN8POrVWeAUyeBtTw
	 SFeH6ADsNIwOvtPUHC6xIYs/wbz5/IqejG0BcdpkXaz06y56MUhuoEMASTsVEYne2Wzr0
	 Lxqd9e7xxyyYgl2v9Nxf/1jkuE4me7P5aciayNLCaktMqZDPU9D7EvBsHMRDwO9E3aoZJ
	 Ev1FtqaQxU4rfqOpyQMm2spDY99GNevtbYZEgHBsiEwtXI1o+oobA0EuvD1TpdmS6LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l13mbojr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30499606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 12:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30499606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l13mbojr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253034; x=1828789034;
  h=message-id:date:subject:from:to:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=rfWwZbnxBcG+15YAFZ87wfPDwT27XhOaL0V7WFd2fuo=;
  b=l13mbojr/EJxVsTlK8N75EiuK2VQVozZZPyxUxGmdYTX/156xKVh0FXv
   rkfZhoX0GZsFDG81wU0EfsRnJdc+zQmYeYZ5P+xuI/aquLxP3GZTMZHwo
   Flp8Z0VUUIx+Xf/IUC0pUx5JDfu8hL1eCL9+IJt1QTmGKRrIMIGcWnAgq
   nci5hkMsPqTRo02EnDjpRGgeO9/YMLnBvEmcgSUqXALgE4qmwLiJpa6wi
   vSV+45rjQ+amcwRQ9vdWR8S1XOFu7G5is9Rs9yfzNqyKOmzQZmTwBferO
   6a94J3mwc2Uy4BUgqmqkAeGEahB0o2MOF9FSwNvpqFktZ/vyCKm8Tovm2
   A==;
X-CSE-ConnectionGUID: bXOn2nrpQGKQhoALY1Fn9Q==
X-CSE-MsgGUID: xnsVhSxuS+mrlhWSLggf6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6209393"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6209393"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:57:13 -0800
X-CSE-ConnectionGUID: 2OCrOIedR5SFhD/20oUkFw==
X-CSE-MsgGUID: q4/mNtfCQg2Eto2nOnnVmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16443738"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:57:13 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 04:57:11 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 04:57:11 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.34) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 04:57:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yoWHunW9DaiBRvzTBioxJme5y4xsQjWNvsmT4ezOU4fy6NqJlSbMNTpnSwbs2U1cA4cYTRa52WjQ3/BlBAwTa8bOwJ9bt8fOqNY5VskJQynd9oqa7DUo0AGLvW0YfU1LaYo4VtWSSy16+O1YkPmmSEo2VMPtL798Y9qNdsWNpS7TWo/lwAbMLS2esX0M/vOkt1kxTGRFaAh9Kdg5ONjJRSFjUMj5g2HCw3OivuqeHQ3R0hz1Hg+iOqqY3D1p6kHvog44hi4PXiTtgX0c1Ij0r+M7Vud6Y18wbtnKXa92MsV6MWLkrlnS7JxPc5K3hNX2eD8x35WI2uG4dZi9RA1L7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rfWwZbnxBcG+15YAFZ87wfPDwT27XhOaL0V7WFd2fuo=;
 b=hZIFCSh9Zx5CxP9QW6OeQubYRfUbr4th/Zxi+DZwW22cgRZhPSiqkchnt5YN+9B9CIph0d3eUe7b4Zz+kYP/NHuBHTFS79n7sug1s3eNjKfPzkS4mDjedt5M0yXc51P4id1CH9aCyco2kSDpSu7Gz34OmfqJAs1cxh2XAqCAuav/WrCXebWZvZGWP4K8nAdBp6Spqg5bmaWbr6QjeAHH452zvYh80vv8D92k2VFbpEyKdPasL13llHjKYjv7L0sgXXOBHFIkSwsP4cyZq/eUCI37dd8S2ULOHkQztMgciBoKF6YFXZ6gDlsLgG52mQSyRW1sLjRqo/WOGXPpyP4T0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH0PR11MB5029.namprd11.prod.outlook.com
 (2603:10b6:510:30::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 12:57:07 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 12:57:07 +0000
Message-ID: <5c3b7730-d6a9-4ef4-9360-f399a936b6b9@intel.com>
Date: Mon, 14 Dec 2026 18:27:01 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 13/18] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
To: <sashiko-reviews@lists.linux.dev>, Suraj Kandpal
	<suraj.kandpal@intel.com>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-14-suraj.kandpal@intel.com>
 <sashiko-outbox-267846@kernel.org>
 <dcce8790-484c-49c0-b1ec-98895e2b62f4@intel.com>
Content-Language: en-US
In-Reply-To: <dcce8790-484c-49c0-b1ec-98895e2b62f4@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PNYP287CA0091.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b8::11) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH0PR11MB5029:EE_
X-MS-Office365-Filtering-Correlation-Id: c4800a96-9cfa-4017-e20e-08df59e1c2a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|5023799004|6133799003|3023799007|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1qWSvKezbxRh6ewOAHBf0GLIzyjpwklrxLII2OQ/FFtqQ9gdP9req516rYn3MFus0JbUY+X73fvX7L1jV7ugC4jBicUKWhW9pG2wM/uSTd3Yp8ynZWWMlomWE62zMKz6tSDVd0FrBopAmlSC6oRnooGsiuSBkNJczEi8hvTeJlr3OfJrta6FGziIK02U2l2jhEqrLF18ydBtA8UVXnBvvWyBj1kDkEUb2Z058Ptjte9SMomQlUGQZOIj0id8M1NgKErfhC2Nek4/I1fSiG+TncuXyX4PKqAcOu1GaYUP3Ju+frYzoLb99zCQv5Zjf6X/gvB8TrP6nza3Q3+gjlF4zLGN7Cq4uxZpwK65rRneB6GLsFv17ZJZUji8dsDTn9WtPIUTrK1i2Yvon2fE7p1XlDb+3vR4/tzEEINDzdNH3GKFwE01Ib4yqTWbiAJB+YJZxXIs5XptO1PF50fE4EEPcnFPSbadOio5OnQAKhcm5zOgOJEVWgTJq5G8TATZdM+RF390wYxnqkJSgTShY0gMQtmHDlpLvW00mWU/VrLQOhkEhobRq+0DMpoXG4Hw5BPw0AqqaulUhK2BYRqbGJ2Nqjvx8Ss0jtBfkjM2wZggIW7fVMkASQDfGMm2Dygme5+eZRClJ1pHHBgNCok5mJ8Pq5DcMjy2YF5OOOuXovs0l3I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB148960.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(5023799004)(6133799003)(3023799007)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmN6TVhSWk1DNXh6SWVVc0dXczhlNUt0aDZEYlBsd2x3UVFZQWpveDZ4bmNZ?=
 =?utf-8?B?S1NUbVhSZStHZi9vMWlRZVJMVWpZQW1aTkRjcW9maU80Q3dsRGZ4Tm0ydVZH?=
 =?utf-8?B?SlZEd3VTRG5DNFhOSWZrMWEzVGN3TVhrd0V6anNJcHlmVk9HNmtTUlhqVC8y?=
 =?utf-8?B?TTBJWlZwZkZUbmgwT1VTbElaTTB3TW5CTWhpcG9nTVFrY3FnL0dLa0hsVkRM?=
 =?utf-8?B?aHJuaGJXLzBFN1ZOSEttOFZSTzFtaXNqMFBId1NKZHEveklJVGk0eENPaytP?=
 =?utf-8?B?SG93azlUcGhlbVpOZGNnZ1Y5K05kUUNNY2UraVc4M0FtekNNODN3SUhBNmtS?=
 =?utf-8?B?bUtORllnOTdzNWtrRVFadGtSVFlwSmZMVFhhak4rNnAzbmhUSmN6NFFyZUJD?=
 =?utf-8?B?dDk3LzNJVnE3dUFZMEhBQU1udGp6NFVBektPUUxGZ05OaC9IWndpL1VTVVVZ?=
 =?utf-8?B?YkdOa0RIM1hLN2kxOS9uVWordDZUTVFya1JJTjc0Y3BFUld4TXZidzN1dHZL?=
 =?utf-8?B?Z2orZnE0dEhZckR5TTJOcmc1S0tHTzdLYW1UMEZPR0Q5Y2xOVytSV05oRHVL?=
 =?utf-8?B?UEdhWWJjUWZtL3Z6ZFJGbzd4RHAwT1lOZThzR3RzT0JXU21oODJVUUNMZml3?=
 =?utf-8?B?ZXMxYkx3VC83SVlIQjc3QllzNDZzT0JtSGhKRUNiTGs2Rjl2SVNtK2pORVVN?=
 =?utf-8?B?cndEQzJQSHFpK2xJZDBvTGdHYnVWNmVuZ2hiMGd1Y2VJS2pZK25kcW8vUFd0?=
 =?utf-8?B?RUN5U1NmMWFPVHpmQXJvclJuYi9FZjVmRUltbUlRMDVydjgrY2Z0Mlo3cmli?=
 =?utf-8?B?cFJ2OWZLbzlBa3VMWGcxeExUeGJvbTR5SFJFYXlXcUYxeUNHZ3NvNUEzWFhh?=
 =?utf-8?B?WjFTNVpJdlBDNmdzTzMvZ2tmOG15SlpiWUVxSVFiREdjNDh6dDhPY1lEaUZ0?=
 =?utf-8?B?dXd0ZThybmUwQlZzZTBQbXNrbVRmVDkvQVJqOWdQdjJEdEZqNTh2bmlDM1dZ?=
 =?utf-8?B?bzA3TnhBWkhmWUFOdHdNRlllNU52emRueEVvOGEzK3p3Z3ZzZHMyVnFFTkFs?=
 =?utf-8?B?Zzg4Wm4yeUJ3elVOTmEwVFBhQ1ljV29XUUJtVGVrTjVLLy90OUc3amY1eERu?=
 =?utf-8?B?bUovam5weU5ZNXczcVJSaHlCQmpOUHEzUDBRaXVXeW0zUnVPTU5qS1RZS3RU?=
 =?utf-8?B?V1JyckZXbXEyM0pXWXozK01kd2ZqdlBkM0NXcVIrVGd5dEpuVTI3Y2Y5bk1I?=
 =?utf-8?B?QmJlTXpmL21PbXVDSmIzMDAxSmlQbnRXcFl0dzl5WXo2TldXV2h5MWRxeWI3?=
 =?utf-8?B?WVpqNXU1c1RNTmlNbzhwaWtkM1lmYloyY1I0dGMybDVYVjh2YldXOTZsMllE?=
 =?utf-8?B?TVRmZTJqelNNa2Y2WThzMEZIVUJ5bEJnRzNDcE1WY0xaY0NxNGhLU05QOFVY?=
 =?utf-8?B?N2Zob2lqdTREMUpGQnpSZTQ4dVlqUFFtOWJBUjNiWHJOMFBnU3FhcXFvZ2Ir?=
 =?utf-8?B?aVgreGNNaXdCZVVwNEhhZDJTZ1hKMzZSMXlac1gwZnNLRTUvekVnV1J1YUp6?=
 =?utf-8?B?KzZscnFnVlRLZnRkM3JrOUp1VjFzL2MrWVZiYUliT2FPY2pxcSt4YmRwQXpJ?=
 =?utf-8?B?YWpuZUpqNFVQekpyT1k2endiUDltWGE1SFBpcFRjOHorK1RPaEw4QlBYejdD?=
 =?utf-8?B?WlZYdmhOUmpsVDJMWEszMUFhbjU1VWN2WHREN0wxTGJ0QmgrSG12YkljSVQ1?=
 =?utf-8?B?MVYreUlYcWF1TlMzdEYwWmZhUm5vM0RKSFhseTNwcFlHd282VGtHUGVqalVj?=
 =?utf-8?B?blZxY1VrR29DdE1WaTVRSnNpQmQ1RFJVZnhLcnUyQWdiejdPTGtKSEJuVEhG?=
 =?utf-8?B?M1grbDZyVDkvMng4b0o0L2l6Um1ibFRGNFhnS0MyalUwTnFyRWxRdVBUUGYy?=
 =?utf-8?B?N2VXdWJUZGoyR2JRVWhkVVJoUHRob3ZqYTIyTEFyM29EV2pHbHp4VjYwaktP?=
 =?utf-8?B?Um01OGlGaEJ0U2s0L1JGRXhQbEswWkpjRWp1NkRsZmJtOU41OER0R3RCN0tK?=
 =?utf-8?B?M3ZOaGRCZG9zWDBjYkhCMlNQWGEvRno1QkUzQ3kralRvYjNiczEzSHdaMVFw?=
 =?utf-8?B?dkF4L2taSHlEQjRRUW05c1BMeU51VUIrMlc4UHlLNy84OW5JTEQ5YXFaVGty?=
 =?utf-8?B?bXZmQjZZaHBneTZkc0ZJN3huVzFLL1dGb3lXUVZwZWV0aFdwdWt1OWxuRWxD?=
 =?utf-8?B?NC9vakRZRFM3TVRKNUo4T01Zb05YL0tYVEJpd25ocUgvbXFpTnVLRE9MZDYr?=
 =?utf-8?B?d1hqOTRGWWdVRGIyd05oYjNadzlyQitTS3JyenE3c1drNGdLT1V5cmxBdmF4?=
 =?utf-8?Q?NPsQ7CkWX87DZcmM=3D?=
X-Exchange-RoutingPolicyChecked: HeywROHqTQReFgV1OID+s5P78K9jOCKdIX8W3GUSKEGFxAQB3hXFl0lEQGTNg2t37mlw/2XMUD6XUcDPv+sOtH8zVYk+eFV+5S/1gmQeoRXJIblCoGqRYnFZT2bSTe12MQrwnQXS1HJU+em8KiTELl3EoTh3qdX4ncENXytHK1mVWgs9nCGHMLrCCU9g3l5bFmqH1WK52SgFfzYf/IT8NJJFohHkzguSn3hFdyzQ/XTiQsZJhuEKWAXaM+RrPF5xG4/HGsb95OOS3YQTpRYXmgehSqtbdlrFB5IJtN32ZpPR/HmJoIa171EqqelfowFbHhK524sDj0lEmPYZt5uMyA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c4800a96-9cfa-4017-e20e-08df59e1c2a0
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:57:07.8628
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mh0wU+rlb5Wrv3NyVPZkoCiPfr4ezC8+ME715IrBtVMhqFl83darhreHQ9BlifgL1HmnUDKnitisvbGMtV/E5gOkzi3w9ipkVhAjpCU7wyA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5029
X-OriginatorOrg: intel.com


On 12/14/2026 6:10 PM, Nautiyal, Ankit K wrote:
>
> On 12/14/2026 11:03 AM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] drm/i915: one-shot pipelock allows LRR fastsets that break
>>    tile sync
>> - [Medium] drm/i915/pipelock: non-modeset sibling tiles desync pipelock
>>    groups
>> -- 
>>
>> commit a678fc1b4243852607552500acb57498559cf4c4
>> Author: Suraj Kandpal <suraj.kandpal@intel.com>
>>
>> drm/i915/pipelock: Compute pipelock groups for DP tiled displays
>>
>> This commit enables pipelock sync group computation for tiled DP 
>> displays
>> in intel_ddi_port_sync_transcoder_mask() and 
>> intel_ddi_compute_config_late(),
>> and adds helpers in intel_pipelock.c to check tile compatibility and 
>> compute
>> the timing generator start delay and per-frame sync mode.
>>
>>> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c 
>>> b/drivers/gpu/drm/i915/display/intel_ddi.c
>>> index a4831f2d5f161..8fdfea85f5ceb 100644
>>> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
>>> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
>> [ ... ]
>>
>>> @@ -4677,7 +4678,7 @@ intel_ddi_port_sync_transcoder_mask(struct 
>>> intel_atomic_state *state,
>>>        * From, xe3lpd onwards we have defeatured this with reference to
>>>        * Wa_16024710867
>>>        */
>>> -    if (!HAS_PORT_SYNC(display))
>>> +    if (!HAS_PORT_SYNC(display) && !HAS_PIPELOCK(display))
>>>           return 0;
>>>         if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
>>> @@ -4699,9 +4700,18 @@ intel_ddi_port_sync_transcoder_mask(struct 
>>> intel_atomic_state *state,
>>>           if (!crtcs_port_sync_compatible(ref_crtc_state,
>>>                           crtc_state))
>>>               continue;
>>> +
>>> +        if (HAS_PIPELOCK(display) &&
>>> +            (!intel_pipelock_possible(crtc_state, 
>>> to_intel_connector(connector)) ||
>>> +             !intel_pipelock_compatible(ref_crtc_state, crtc_state)))
>>> +            continue;
>>> +
>>>           transcoder_mask |= BIT(crtc_state->cpu_transcoder);
>>>       }
>> [Severity: Medium]
>> Can a non-modesetting sibling tile end up desynchronized from its 
>> pipelock
>> group here?
>>
>> When a DP tiled display uses DP tunneling, 
>> __intel_link_bw_reduce_bpp() can
>> force a modeset on a single tile pipe via 
>> intel_modeset_pipes_in_mask_early()
>> without pulling in the sibling tile or its connector.  If the two 
>> tiles are
>> already pipelocked and Pipe A drops out of the sync group at a lower 
>> bpp,
>> Pipe B skips intel_modeset_pipe_config_late() and keeps its stale
>> sync_primary_transcoder.  Later in intel_atomic_check(), Pipe B is 
>> flagged
>> for a modeset without its connector in the atomic state, so
>> hsw_crtc_get_dpll() -> intel_get_crtc_new_encoder() returns NULL and
>> mtl_get_dplls() -> intel_encoder_is_tc() hits a NULL pointer 
>> dereference.
>>
>> Similarly, if a non-modesetting sibling's connector is in the atomic 
>> state
>> (for instance via intel_dp_tunnel_atomic_add_group_state()),
>> intel_ddi_port_sync_transcoder_mask() still includes it in 
>> transcoder_mask
>> even though intel_atomic_check_config() skips recomputing its 
>> pipelock, sync
>> mask, and PSR/Panel Replay/LOBF state, leaving the tiles out of sync and
>> triggering a state readout mismatch on sync_secondaries_mask.
>>
>> Should intel_modeset_pipes_in_mask_early() pull in sibling tile CRTCs 
>> and
>> connectors, or should intel_ddi_port_sync_transcoder_mask() skip
>> non-modesetting CRTCs?
>
> As mentioned in V8, the underlying issue, 
> intel_modeset_pipes_in_mask_early() not pulling in the tile/sync group 
> siblings, is a pre-existing port sync limitation, not introduced by 
> pipelock.
>
>
>>
>> [ ... ]
>>
>>> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c 
>>> b/drivers/gpu/drm/i915/display/intel_pipelock.c
>>> index 4f8facffc0605..a2d5394e22508 100644
>>> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
>>> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
>> [ ... ]
>>
>>> +    if (crtc_state->vrr.enable && 
>>> !pipelock_per_frame_sync(crtc_state)) {
>>> +        drm_dbg_kms(display->drm,
>>> +                "[CONNECTOR:%d:%s] No pipelock, start delay too 
>>> long for VRR\n",
>>> +                connector->base.base.id, connector->base.name);
>>> +        return false;
>>> +    }
>> [ ... ]
>>
>>> +void intel_pipelock_compute_config(struct intel_crtc_state 
>>> *crtc_state)
>>> +{
>>> +    if (crtc_state->sync_primary_transcoder == INVALID_TRANSCODER)
>>> +        return;
>>> +
>>> +    crtc_state->pipelock.enable = true;
>>> +    crtc_state->pipelock.tg_start_delay = 
>>> pipelock_tg_start_delay(crtc_state);
>>> +    crtc_state->pipelock.per_frame_sync = 
>>> pipelock_per_frame_sync(crtc_state);
>>> +}
>> [Severity: Medium]
>> Can a seamless LRR fastset permanently desynchronize a one-shot 
>> pipelocked
>> display?
>>
>> intel_pipelock_possible() only rejects dynamic VRR 
>> (crtc_state->vrr.enable)
>> when per-frame sync is unavailable, so a VRR-capable tiled DP display in
>> fixed refresh-rate mode (vrr.in_range true, vrr.enable false) still 
>> forms a
>> one-shot pipelock group while intel_vrr_compute_config() leaves 
>> update_lrr
>> enabled.
>>
>> When userspace changes refresh rate via vtotal within the VRR range, 
>> both
>> tiles pass intel_crtc_check_fastset() and skl_commit_modeset_enables()
>> applies intel_pipe_fastset() -> intel_set_transcoder_timings_lrr() to 
>> each
>> CRTC in separate vblank-evaded updates.  If a vblank falls between 
>> the two
>> commits, one transcoder switches to the new vtotal a frame earlier 
>> than the
>> other; without per_frame_sync, the secondary timing generator never 
>> re-locks
>> until a full modeset.
>>
>> Clearing update_lrr on both primary and secondary CRTCs in a pipelock 
>> group
>> when !pipelock_per_frame_sync(crtc_state) would force a full modeset and
>> keep the tiles synchronized.
>
>
> I agree. update_lrr is set in intel_vrr_compute_config() whenever the 
> mode is within the VRR range. With pipelock, let's avoid LRR altogether.
>
> set update_lrr = false for both the primary and the secondaries when 
> the CRTC is in a pipelock group. So seamless Refresh rate switch will 
> be blocked for pipe lock for now.
>
> Although, with per frame sync LRR could be allowed, but I think that 
> needs further validation.
>
> With that addressed:
>
> Reviewed-by: Ankit Nautiyal ankit.k.nautiyal@intel.com


missed the brackets:

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


>
> Regards,
>
> Ankit
>
>>
