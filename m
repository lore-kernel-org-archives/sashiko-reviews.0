Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797225740;
	b=W1awjOWaKtjlOcZmIuy/2y8r5wU6nwfC0WUULQv/2DoCjL61+yRMAKFT46fXivIdKJAa
	 sFNiQhd93A42pElMYJtQSqK/wLDW3Fkj5EFjHIZ9wfAicmAZmf0a4o9tizNywM/X43PkC
	 kYCOzcf3jhP+StUqqbfY+cla/GsB1G9EHgi2pwKimR633bC34nbpWGoT9i65G35kela/Y
	 8P6V4dMaARZFjrU2AboKKqlQiZlo0pE2BmzJu42UHFe6KcBpXJP8DpzHwpXJuGEaBVeIf
	 +epi9opvmE/Rc+HydA9kBarKU/Tv6epBc+zn6CBDSP5ltqLTbm3GIloCmdj+HcP+3/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225740;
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
	bh=6thAw4m+9y4yw0/dZ7bLlAvCR3tmRlaWUolLkwU0Unc=;
	b=1cnna5IQkZnc7ANbBJz0SbsEjix3Bg+oUkW6y40ax6NNYx0ttEMKGbLoCOR0Mxl97mUO
	 f6xpCQRMdY2DSAErK/B1nCxi+ZJCtjpX8VydPZrSB665TBdipJqJuCT+XYahCypmhiwtB
	 LSYZd3XV87ka4B6vlWfj/Ws/cgALEl+gWYy4gmG//xGA5SRvejDYARb5+WKo6426+Z7bs
	 wrInl1JY2b+JurDhqnSfmft1jkeUo0xdug1R+UdnWlQHgGU2x/VaeDxwFYzRJBKywwsSZ
	 T/zG47XRlaPKrYtjjb+1tN+LOjoD04lHzL5mzcOBLNOOB9eaUUKFPlJ6zMcXDXc5Ezw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ls/NHDq2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95569606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 05:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95569606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ls/NHDq2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797225739; x=1828761739;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=6thAw4m+9y4yw0/dZ7bLlAvCR3tmRlaWUolLkwU0Unc=;
  b=Ls/NHDq2lg9DxzuRwovW78ifYu2c8LQ5/q1gplOWdGH+6b4FqmPyICwE
   m+h16tuD0KdFXJxzW4cqRG3VhSusFv4LaEhIzjHnlryWVmLBryYVc6XQg
   rCwKF1iWwRtpBO6G5Cw6FVqLC7okVC/bY7kQARFK/WO1WOLK7I26A0Lx3
   VOt7gOQD5erP6xaC6IpMLDEV2wG1CCWQGPsxbFOtEyAZUouM+7eKOoOxj
   XDSKOxsH819Mw9EmUGeORrmfoIGQFVoHy/HSK2t/xxQqTDXgcZdL9TtDi
   A1ltnrsN19UxNy0HXzbjy/inkIuLvO/odGiLQq4fqdtYGlD32/ULR/Xgi
   Q==;
X-CSE-ConnectionGUID: WroRgLZdRS2663jiwoeWRg==
X-CSE-MsgGUID: 8t+B+QAyS2WClLALOZnSAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6184216"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6184216"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 21:22:18 -0800
X-CSE-ConnectionGUID: yvYZCTqCSdmoKepTqrTbOw==
X-CSE-MsgGUID: blHz8Tx4Qzm4S+ucnf8Kug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16474010"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 21:22:18 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 21:22:17 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 21:22:17 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.9) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 21:22:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LZvOgdvN0OnrmKkYKwgqtMiR7ffgHfbUe4ZQsqjgapzCGy1rle3JIIgsWpazT+LtnsCTmq2C8CPj/2anIjwKiaiorL0GN+sKpbPUKO6uW3sq7Iy8c6lrq5u9ymK5TLlErS/Fa/4o0Kspn1or3FN9m6UQdbaEmBnhiIHQhdEFPWHx2Xio099i6dJiu8m6eQilBYIOqPkkGM3GQQ0A8Xxy1LJC8en0rRPfNSqPJzo600Yfe4j0AfDiuNutV3JTe0GffEUoafGoUp6HjQvyHBiPlwzubsVM1xV1zkrL90Q5BulXNEvSV+O95iO4whzxsGenkC0iDWqXhpEC+XUks3eoDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6thAw4m+9y4yw0/dZ7bLlAvCR3tmRlaWUolLkwU0Unc=;
 b=Ul3r+yyXMWe+zaTqkxpIrBIf0mIinWiDSNc8jRO3te6VHIqiwmd6vEm/EcLD1gcf/Xuy9JTYG6P0KP9SprbV/berJz21MYDxMpopsjw/DHYVEkGpKM4vbxGziNZITk/Ra+PkjxH5PClwldX6QO9+iZ/npJEDacY/ePDyr03CZ2TAiVTKwcp3JmQuvdEsOMIlN/6ZsIpMGZWzuLyceyDpOSB3RfxV8Zsob0Nvu+ojmn9wsgE1+8ygDKkNaqSB6H8nKOMEwpCH/A9AvAIOM9mf93gqCnKfWMD6fI64w/cH/WldqMD0I56WSimx/djP4WoIEv7k1kcpTvURs5koJEuQGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28) by PH8PR11MB6804.namprd11.prod.outlook.com
 (2603:10b6:510:1bc::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 05:22:13 +0000
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9]) by PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9%8]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 05:22:13 +0000
Message-ID: <4f140b6a-9eba-409d-975a-295e6e17efaf@intel.com>
Date: Mon, 14 Dec 2026 10:52:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] drm/xe: Keep preempt timeout below job timeout for
 non-LR exec queues
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-9-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-261000@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-261000@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0214.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f3::10) To PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28)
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
X-MS-TrafficTypeDiagnostic: PH3PPF67C992ECC:EE_|PH8PR11MB6804:EE_
X-MS-Office365-Filtering-Correlation-Id: 315f7dd4-0567-4a81-5f5e-08df59a235b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: d3PYLUjOpumc/HXzwkPpNjdzv5ZyxRqv8d5EVzxXTydKxhyM2Gb8v+jpiw9yYP+SJjpZRssPMbEzSA0L6N0Q+IwSbQ+q/MLogb4uWnde8fkB0nfnnWlIBzmrd9FbaNYHHiTXiQ85wgNuyBNnLxZ5chYroAobnNDT8U0Z9SeX1EK5/FHissSRZu2ZdDV8UaeO9NDeySJBG+FPYLQGVYnKVpyzCniJdzm0RymHbBxnFzSp8gX36lf+cJBTXqjiOABLgfDLwr6q9S5sKQrS1KAB/ftBrO/hI1GCoPeEHl01D7NOQAjB+9B9mO3qjENOC6jj6sOMFDoJW89PrM+XQb1qqPTUdwo8xrJ+3OByrN9QrO3TtYgNel80xCGGwIRWPmB4ZXss2sxJKi+BbcOxwIlfzC1G7umfooWWevQ35OTiVrC19vOjDbHtFxWjp7UI8jjg+ia+8qkm3i7oU/Zs4FksMbD11GXv0AP101m8yrXsrHGuAOtZmHGBPL1EUwHpXdW09fa8z/UZVoWumqi59VaFLEj9MQ3+o8+mdY8XyUcHExmN8hxWGR9PHSP70dh7zveKoax8SpZRPH8YnTZrx3sAb1KU0J2cEBJDAicDa+bW3xcgEDkJDYecE/g2ymC9KIG90eIA/gD4ebIBgq3XVScJJPayOurhIO3rqDa28JB1QKQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF67C992ECC.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RmIvcG9rVWw0TFk5Unhqb1VSUWdpZkwwLy9JVEt3S3JoM0NzSkV5aCtOWmFX?=
 =?utf-8?B?ZVFMU1Rlb1Y2eUZqenlmUHhjaEo2ZmZwOFRlTW41dzdMQUNhelBhN2lhM1ZS?=
 =?utf-8?B?a0VKU1JsNTdjT1hxOUdBTmtSQ2MxeWZqb0x3eVVHbEhvdmVmYTBJa21kWUVy?=
 =?utf-8?B?Y09kR1ZWT3REQ3JPRUJjdHE0eVBicENoemk3R0lrRGRMZC93MzVjVEZqeHR5?=
 =?utf-8?B?VXFHQ2d6TEhPckJ6T2xoVUVyZUlFMGk5dERWU2psZEh6ZklJQ0Y4am13YVpj?=
 =?utf-8?B?RER6TG1oOUd6RDN1VU5iRjRwQ0NxVlJVSzNSMGFINU1ZS1QxazhMUnNGLzR6?=
 =?utf-8?B?WnFpaVp1a0NaVzd5U1JXdmpEYzFYT25sTFFKRittZytvcE9GUEduTkkrM2px?=
 =?utf-8?B?aCsvK0FBMUFQWUlXREMxM1RHYjJVVzdZYy9oOGtrMG9MU2p1bW0xK2RKRnor?=
 =?utf-8?B?Z051V2lxNFlvMHlhdlFpdDNmSklVYnRWVm5yN084OHJXenV5dGc4S1pkMWRs?=
 =?utf-8?B?UmNVUzFCd3F2aEpMRWlxNWtzV1J1TWJNcjNvNmxGQ2ZGSHVGcUVSc212Y2pZ?=
 =?utf-8?B?M3lrWjdpU28ySDI0Zi85dThCTC9mcXNtT1FRRktoQ3BQK0I5QmtuR0lDQ0hJ?=
 =?utf-8?B?eXkreDNlYWM0TzI2K2ZENGpvc0MxZlk4ZkhIY0dJaGY4TXVUbGNqNjhnNlNj?=
 =?utf-8?B?Yjd2WFBWUGZRVG8zNXUwWWlEWk9jOFhHWk8yU2t6TzA0MFNyTnJnYVNnOXlp?=
 =?utf-8?B?aTM5QTJlamc3U0x5d3ZoRlRabVV1Um5SY3orMVc1TWJvOGk5K29sTmRFVHZq?=
 =?utf-8?B?a1BaU2RYa3BXSVh5bTk1b2tSTXJ4NHk4MGdINlV0am1sOTVEUVlqTXN6dFRN?=
 =?utf-8?B?RTlydVZrNy9MeDdOVG15dFhTWENWYUVEUHhyQlc5N1UvSGl2bVZYMmlETG03?=
 =?utf-8?B?K0NncVcxYzNEZCt1aEhMTzlDVHFRNjR0WmFFYUV3b3BuOE9yRlFld3h3NHFL?=
 =?utf-8?B?dDViTnJaRUNaWVdkc3JYQjhDeXNMbUNFOStZOEJJZDZFeTVJWjRSeG12Um01?=
 =?utf-8?B?RWx4c0xYMFFOdVFKcWFjK2xlM2xQT3ByZWFpTUdYa2R0UnZ3VGwzMWJtcit3?=
 =?utf-8?B?K2ZzMDRqeENzWC9tMlZnL0hMV0JCTjZRRnRBOUlNMzlDbFVIWkRxRCtLYmdj?=
 =?utf-8?B?MmtlR1lrMGY0VSs4RklURmJMQ3BEenlSdmlKR21oL3BYbVJCWkN3UzQvK3FN?=
 =?utf-8?B?a2k1YzVDc3BTU09UWkhUV2k2Q3NacExKNGpIOXpOM1V5a1NRUmNEWm1BalBk?=
 =?utf-8?B?WUR4Z242Nnhrc2hTTENrT05HdU0zZlAxOVByb2hmQ2N6dHRYdU92YzdJKzlV?=
 =?utf-8?B?M2N6Wk1JNlJRMTdMWGEzSDQ2ZFpSZ01ZdUdRVUVHWlFHMUl5QWtiTEliMWRP?=
 =?utf-8?B?czBpYjJ2R0NHMU1OWWNKRXI1Mmdxc0orMUJRS2o3aElDWVc3QUJiM0pyeWMx?=
 =?utf-8?B?ZEZuNWhWQW9pT3FCdHdFbWdiOWtjV20xcUVXWkhWNXZYbkd4S2RvS2R6bGhn?=
 =?utf-8?B?d3B4V090cWpBam5haTl4aUp1a09QbC9td0swNXJyTTNseTZYOFpta25ESjMw?=
 =?utf-8?B?QkM2ejZraHUyT1dJVzBRVWNERXFRTGJHdDRCOEtnZFdKdFY3V0QzTy9YREN4?=
 =?utf-8?B?YUVMTVQ0U2c3N2pVaGRhYWNsWERzZ2RIUWtQdVVRN2xUd2dBbjFoODdmaU1P?=
 =?utf-8?B?N3NWK1JxWlk4U1krKzFnR0dMZmN2SXJmMDdrTDJkeDMwendBcDdxZWlrellZ?=
 =?utf-8?B?bWZMN1JBU3cwcElNNGp4MWNEZkV4RXZIR3V0N2tuZlJMY2xPZmJZZ2R0MWo2?=
 =?utf-8?B?Z09MS2o3bkQvQzlycjRNV29kL3QraG1VWjdOTkZtVUdVd3JwVEVhOG9lOHg0?=
 =?utf-8?B?SS9XTXUxTW9JVTFnTHk0R2V4QnRhRkEveWhGbFdzTDlHcTc4VWg4WmZ6d2Vt?=
 =?utf-8?B?aVBIM29Kak5la2V3cUFYcENFalJkQ0lRSlkrUnNqN0E0QzcwY1NpcFdrNkxw?=
 =?utf-8?B?L0hoaG4rbzJrMnExZlF6VWNBSGp0WkpVK2RKZFRTYkhyNlFRZmxlK1NxMkpR?=
 =?utf-8?B?UFMydWdiVHAxcmdxUXR6UHdzSDljbG5waXB5UXRnVFJOc2YxK2VldkcrNVpl?=
 =?utf-8?B?OWtjNko5NER6c2dIcnhyZTBBaHVuYkhKekZic2lQaEI0T1N6cGQ2SXVTKzNK?=
 =?utf-8?B?dUgyUTYxRTcrRDMybExLTXc3RU9XTm1heG1NczNNWk9ySTJyNzNzVWxBcWxN?=
 =?utf-8?B?TzFqa3h2YTlQcjgzbDI0MXNPK3NUWmR4UEdiazlSZkJ0b2FUOW9LMTA5REdK?=
 =?utf-8?Q?Ck7aYUAl661LvA9o=3D?=
X-Exchange-RoutingPolicyChecked: Fk47Lk0srM/76lXxONktQX8GGI9N45/J2kz92lAf65/nzxZXosx6x7gotRDwlRNtswZQOpz6xUd8LNZzBW4GdBFyZDddqkC0b7PKnfsR3K9Mj+kx4qEsXIKiG+718xM0LUyQrcNaVfy4L04mfDYA+eznrBtxxz3RTu/8w7Rq48oMysX0YszucERvmtpsZl5X08xEUXFU2iPFlSB15qj8Xj7vRAI+H0nTWXhFcwg8C0Zv37UxR5yUiMXdqvM/FblaQwwtOEkO74ExaFn6jRCR/YoGy9H8dXUIHp44a0MHTqw19aam4tIDPu87dCUiuHzThPdgXdt2NZEJGQN2MPCVaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 315f7dd4-0567-4a81-5f5e-08df59a235b1
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF67C992ECC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 05:22:13.4084
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jj40IdNR3aD414wTWWV3O3QkC6i+T4hFsjNPtIXz8XzwPdkEqg8dCn6NQQBlLVv8H9VS3IBZ706CtmxQwLIDSccqDX8YNLK7aLcAw78bbVk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6804
X-OriginatorOrg: intel.com



On 10-12-2026 17:43, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/xe: clamp math in __xe_exec_queue_alloc() mishandles 0 and 1
>   ms timeouts
> --
>
> commit f9006c34d2af8cfee72e749aca913ea62f0a8355
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
> drm/xe: Keep preempt timeout below job timeout for non-LR exec queues
>
> This commit clamps preempt_timeout_us for newly allocated non-LR exec queues
> to stay at least min(1s, job_timeout_ms / 2) below job_timeout_ms, logging a
> notice once when clamping occurs.
>
>> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
>> index b1a8ef66ea474..196de68d9d8ef 100644
>> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
>> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> [ ... ]
>
>> @@ -237,9 +238,24 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
>>  
>>  	q->sched_props.timeslice_us = hwe->eclass->sched_props.timeslice_us;
>>  	q->sched_props.preempt_timeout_us =
>> -				hwe->eclass->sched_props.preempt_timeout_us;
>> +				READ_ONCE(hwe->eclass->sched_props.preempt_timeout_us);
>>  	q->sched_props.job_timeout_ms =
>> -				hwe->eclass->sched_props.job_timeout_ms;
>> +				READ_ONCE(hwe->eclass->sched_props.job_timeout_ms);
>> +	if (!(vm && xe_vm_in_lr_mode(vm))) {
>> +		u32 job_timeout_ms = q->sched_props.job_timeout_ms;
>> +		u32 margin_ms = min_t(u32, XE_PREEMPT_TIMEOUT_MARGIN_MS,
>> +				      job_timeout_ms / 2);
>> +		u64 max_preempt_us = (u64)(job_timeout_ms - margin_ms) *
>> +				     USEC_PER_MSEC;
>> +
>> +		if (q->sched_props.preempt_timeout_us > max_preempt_us) {
>> +			drm_notice_once(&xe->drm,
>> +					"%s: preempt_timeout_us %u too close to job_timeout_ms %u, clamping to %llu for non-LR exec queues\n",
>> +					hwe->name, q->sched_props.preempt_timeout_us,
>> +					job_timeout_ms, max_preempt_us);
>> +			q->sched_props.preempt_timeout_us = max_preempt_us;
>> +		}
>> +	}
> [Severity: Low]
> Can this clamping math mishandle 0 and 1 ms timeouts?
>
> When job_timeout_ms is 1 ms (the default CONFIG_DRM_XE_JOB_TIMEOUT_MIN),
> job_timeout_ms / 2 truncates margin_ms to 0 and leaves max_preempt_us at
> 1000 us with no margin below job_timeout_ms.
>
> When CONFIG_DRM_XE_JOB_TIMEOUT_MIN is 0 and job_timeout_ms is set to 0,
> max_preempt_us becomes 0 and overwrites positive preempt_timeout_us values
> with 0, which disables preemption timeout in GuC instead of clamping to 1 us.
>
> When CONFIG_DRM_XE_PREEMPT_TIMEOUT_MIN is 0 and preempt_timeout_us is set to
> 0 (disabled in GuC), the greater-than check is false and leaves an infinite
> preemption timeout unclamped.
>
> Computing the margin in microseconds, treating preempt_timeout_us == 0 as
> exceeding max_preempt_us, and clamping max_preempt_us to at least 1 us would
> handle all three cases.

All three cases require root to set extreme values (and the 0 cases also
need non-default Kconfig minimums of 0); 
a 0 job timeout is already non-functional for the scheduler, a 0 preempt
timeout is an explicit root request to disable 
preemption which the clamp intentionally doesn't override, and with a 1 ms
job timeout the TDR fires on virtually any 
job so the margin truncating to 0 has no practical effect, so I'd prefer to
leave these as is.


>

