Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921825;
	b=BDR9MWxW2GZvLJy9MTk3s3ORoiwoGfAPy4/hPxdIsS2gV5FoLNnJ8KV9sCOx14feashC
	 7uXBUwVA+RBurJaDt9JZZMdGgSyOTtFoyxdm4P2wFY+b18usPZLZj04qxC+hb2iuvRYqR
	 blcHOfeMhAgwhPG5iF9snHnGhgk+RO9R0nbKskfXA4sAUEnCVhYUx+3D7FL88vQwn9aDx
	 HM4Orp+0J4zkZGh32G9KQibeNydFeKdiVCFZgi4Kc1UAU/iA32wQtF8FGh9lZznefd78U
	 XX+hHHfBtrT4FyYQRenaZz2z52Hv4nZ/fYWqPYQIOcFofzNZcljYGx4ep5Z5sRNbgtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921825;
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
	bh=3yS8AZF7PmlK8z9MplMQdXhlCnbKKp4gBwTG6zhpoy8=;
	b=U0sqZG8BwDriIQQjv2UKKVA2WNL5q0KYVY0aQFTb9XHFSMEAodTS3fAeLnylwfwjvyxR
	 sC2vi10npR2IEjzRfCtwXY975+jT5diyKSpDeIlRog3njbt0blxWFPH4rvT50g9aYNsEt
	 2exfa7Xv0w8QW4rxQjLRuZUk/eu93tHkOeL7YrNZMLCAKtNxIel60XXZwJM9XMLDu+BWX
	 Vtt5NC8XLEUhMLLE9C9kBHiQ/M55ViVw+HzikgmQ8eZ9AB3v3OJ6fDP9dqFZIUhwjXXB7
	 X8cbfdS01mMUphQpkbw+RVCy4vTvZSEobRTl3ypHUM6eQuhipkaCeWd/7dudYw/4xPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SHwYelb6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE23606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 06:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE23606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SHwYelb6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797921825; x=1829457825;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=3yS8AZF7PmlK8z9MplMQdXhlCnbKKp4gBwTG6zhpoy8=;
  b=SHwYelb6rd4X0a2Ccfrvqkxw8ZxHuvy+whme0bXj6pfqHiB/wNrPF/8E
   Gj5ARJd1vnWRlv2A8Ps4+1e9uUQbD27A3WyBQT7LkDkGcpwmo6CzfrkhD
   hxKGk0EsUAcb2U/22mA3myi2WBCnTA7MS/mixYsVwToOyC+CmgyRDLnVP
   yKAOjXjgdyE+NSk6kSUecFaq1wA0ZYAYxQP7jZ6gEqFkRRlGJNsFbXzVi
   LGul39AY3UvEzIK0KpP1jUX5JpCbrOHOyxuOCXoJCnofXzODJJ2qku0G0
   sTLsG2WlzF6kmNumACoablO6Y4xqWxc6NJ/9opfHUAeFGHMW0BMQevk1w
   g==;
X-CSE-ConnectionGUID: KEE3okAHQrq0xT+EzEQjBA==
X-CSE-MsgGUID: ZKiuI7tCTYKo5TXUIBYmhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6623708"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6623708"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:43:45 -0800
X-CSE-ConnectionGUID: XahGNZ92SxWRl1J6tZCJRQ==
X-CSE-MsgGUID: qxA/F19DSRKOpdCVlLlmTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18900853"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:43:41 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:43:40 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:43:40 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.37) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:43:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qIImDIGI0JPnYZyuWeXk5OriCGj3whKspwUe0r3P8kCwXq5k2QhqxqOuLrwvGELl8gBX0YZ6YGVI1wmEXipRGXDQrvyp6yGAaHFXa94K2gV3Cf/hLDFKCmqFPmtnrueIWHAtmJznQMuhfMpy2vMiO5PbQ6B9cq5GeRgtgXwo7uv0+2s49OVGJKNnSMN7bz7JphUMSD8lDV4QY7VVtuHMBkC46nFMl+M1lGpBbd2hg2RK5J50x23nbJJmCzuOiGFAX2Rsx5kLSIT/whpCngqTsmfDzHv595x5oDysZ7dWEmjFELhrQC4Ha4MsS3l8ZDQQveoxkh1dZjRkJW2iT0yQzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3yS8AZF7PmlK8z9MplMQdXhlCnbKKp4gBwTG6zhpoy8=;
 b=orUdN/o//Xk+TyPRB9DnIFyHOfjmxlERLuaft1imPRDTO0PRIXVAB1cZ2vmfzMAvwPR8ptbM3B15SDCsGL/J6gE8p1BhehpZgmI4ejy9TKEeWbzl+VesL0+2pG9+Zqgf2s3Og0C+wsHR6YMg1gvq4GqC/vex+80S9sFrEVDn3TrS8IkoP+erqk8+PpiO/ZzHBu+wN6gZLROOcvPpQ+lPEGxkQSnv+SFI8/XGm67HFfqZWSUKxzzc1l1OsMtLlk02wUyA5mx6B/0tRMLCI1A2S2pvkMVWP8C7QCzb0hUkuNV1JM5jgMJVBEC6iKE/FSUp7QYhAZ5Ef/FDvwAhGMW0ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA4PR11MB076721.namprd11.prod.outlook.com
 (2603:10b6:207:10c::20) by LVTPR11MB9887.namprd11.prod.outlook.com
 (2603:10b6:408:3c3::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:43:38 +0000
Received: from IA4PR11MB076721.namprd11.prod.outlook.com
 ([fe80::6885:46f5:de56:478b]) by IA4PR11MB076721.namprd11.prod.outlook.com
 ([fe80::6885:46f5:de56:478b%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:43:38 +0000
Message-ID: <94729f9c-1806-4a87-bf95-1a0712351f31@intel.com>
Date: Tue, 22 Dec 2026 12:13:32 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261221095252.2775507-1-karthik.poosa@intel.com>
 <20261221095252.2775507-2-karthik.poosa@intel.com>
 <sashiko-outbox-281409@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-281409@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0096.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a8::8) To IA4PR11MB076721.namprd11.prod.outlook.com
 (2603:10b6:207:10c::20)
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
X-MS-TrafficTypeDiagnostic: IA4PR11MB076721:EE_|LVTPR11MB9887:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e2f5de2-adfd-41f9-3d5e-08df5ff6e8b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|5023799004|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|261021121427099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: LU2fGNw37AsMwe2KMy4sEvO4tZ0RlZR0SnujBzEjWzNCAR3VPxinrY6I3rdfiyxdnsTEVSvDvHzlmcHan2vRAqgnvIxPdIN9Gw2aHW4ocfCXLSLBkpiYHtZp2R4pZ+Mm45/+/afW76trTXpiftR+96FrlAFqUVMzN3rWBTmy+5GEQOdBaxXnFOwg4zX0Ox3g12vYIVCvEu4NuWHWTUjHAalKSrD3HbjHnEifNw4P9Mvz/lpaNwLxQIk286QizPbTD/CVPn/lvWXLhC5sjl/yBClX/dPEl/XDcotiOuyqct9M60jhm1WJOXddZnUB6YavzbL0MGDaw+Ang2cin6Cz2/p5cHYO2/MoV3u9rQXEGCK8en14OpKejuSqLeJxLLPKyUVRtdQEseZn+nUiMvIkM2+AM7MmBZKKT9kgS7eavjVD6sLDUcjvvejsaWltZDDeu72eM2P6r4mGwPMV1yZYFGIndfQ0+lrCRkbxti4FuVAceyKvtLYCbtsLVx6yaIan9TxS7uv7bnQgu3J6n3Iq1bDTbQKCvu/oX1CBE4A3D9NnNA+CI2HWF3JPDuWX0b/am8/a4wsM25TqPYWqPSm7FzZSy1Fb8sXKA2gSBR28O4vDydv4DLtHEcNGUwEXZDS6L1BSeH+pMZk/kIqzZ5YgzJuoX3Wrgk9Vb4EQz6asbIA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR11MB076721.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NStvaytuLzVoUVdxZ2JqbDNtb1FvblVCdnd0WGJNSGcrc3NYR0ZoNDNxaEFl?=
 =?utf-8?B?UVh0cXliU2pnWVhMSlMvSmk1THVrQzdseHNDSTU2L3VaR2J5ZlNBZzdmczdy?=
 =?utf-8?B?Um5ua0IvSVlZZU43OXczSmVGTkpsb1pjWjVGVFpUN2FDSkZCeFE4UkNUTjg5?=
 =?utf-8?B?Q3U0Nm8wamdId3QvSmNsYlZ4TjY4M0hhcXN1S01TWGRqRDJyWnBjWWdCTlRr?=
 =?utf-8?B?Q1R1cXlDdVM3ckRsME5iVkRMN1lFbDNVelkwbWFXSHRRUkJzRzl5M3RzL04z?=
 =?utf-8?B?T2VrakpZMnhuckV6cTlkOW5paGtaRVJoZ05GZVlVV1dyQ2NtN05QWkJrcXJ5?=
 =?utf-8?B?N25saVA2M2FxbXJmNjhqU05ETEFKNUZQUzA0YmlGRzNjWnlGSEVvYWpVZ3do?=
 =?utf-8?B?RmNKREVoeFFwZUdTSGNPNmNoVllLVy9kNCtLeENOY21pbnRLUVdBTVZpMndT?=
 =?utf-8?B?NHFZcnphcTVMaU5UejZVVzNpckREZHdSSEZndWpEM3d1a3paM3ZhV3Z2MkE5?=
 =?utf-8?B?aDU1eTVqRjVnZjFpT3duQjV5UDUrczJzNjBaUjZXTkZVT2w4a0JqK2YvcDND?=
 =?utf-8?B?TkhEVGVWQ2JxanhUOHg3WUJsRUlhZDZ5NWw2N2ZlTDlQa2FXTXZIRG9SM0dY?=
 =?utf-8?B?V0xydUk1MnFtbFlTLzNKV0wxdkRldVNVZHRkdzNQcTVEbk1sWk50UE1vTUJX?=
 =?utf-8?B?YVJMYmczcVZMR1NjMmErOUdac3lvMkgxMkJ1WlM0MkhKM3N1SkJBdktrTWF3?=
 =?utf-8?B?Ykd3TXd2M1dEa0haZlZEeDdZMmg4ejRldlZMc3lNQmJYVWNadDFYNnN0Zndq?=
 =?utf-8?B?L1VEK0RPZGRsQjRRRWVqRVpFNUw5eGxXd1dhd25VRitsbElKZmJkVG5BY25Y?=
 =?utf-8?B?dTNLcVRwWVN4TEZqMUdwZmtqZ0Fqayt5SFZQelM4OVIzaDRYRlpBSDRsemp6?=
 =?utf-8?B?S3NFUmNrKytUT2xaYXY2dngvejdoeXZMRnJUM0VZNDZIVjdub01qNzZXUkxS?=
 =?utf-8?B?a0c3R1lmZnFQdElDNDlqa21FUmRsVG1zVFRsWGhtM08xRXMzQVo4SUo3MjE3?=
 =?utf-8?B?VUR0c05BSGMxKys1ZW9ZRUpDVVRHV1dIelBvOUtJMDhFZUZKdndtVlJhYkI2?=
 =?utf-8?B?Rnp6ZFh4OTRyQ2c4Y29iMVJoR0p4VGRPajA0WW1TYy9UWmw2MVgrSzJWaU83?=
 =?utf-8?B?VHliUDNYbFNOT1hJZnE0dnhGaFRjdndTb2lVMTkyT1QyYnJ6c2VhM29YNkxs?=
 =?utf-8?B?YWVFa1h0dWVCbFo1UjdRUjJuMTJNZy9OUE41Wk43UzB4ZTJsS3h0cTQ5WkFs?=
 =?utf-8?B?N01JS1JHQ21jenJNZWNaTlNPTUhzK3JxNys2VzV1clJubFVUUjhSeHRvQVJm?=
 =?utf-8?B?L2lYVzIyaXRsbWo2RmF2bWFXa0hqOTBpK3JsamFEQlI2bWJ5cFlMN0N4dmlL?=
 =?utf-8?B?dFRYc3pVckI3dFFRM1MxS1hzeHl2UlMvVTIxZENUeWJLdTFHVGNlR203MmlO?=
 =?utf-8?B?L21MdWZXUytJSUR6eGtpaVNXSFh4K29ZRGUwMW5pV3NsYUdtdlYyY1ZEUFhq?=
 =?utf-8?B?RWV5emRIZ0k3Y01jL2pNczZuMXlWanZHUC9NUkgrM25JZEhNU3JCdHFKY1Yv?=
 =?utf-8?B?L2FMYW5nSlMybHRyRnJEZEZ4UVBFN2gySlc4aG5xakYrRzhMT3pySm1oZTd6?=
 =?utf-8?B?V3kzT1hDUzFZOUxYT1FJamdEdmxBdm1aTElzWHR1OUhneXd0UVhNeU5ydE0x?=
 =?utf-8?B?UWdOK2pHMzJrT2tyV1NnL05sT21Hd0dyUmxZRk1yM0FjWVdmdzFoKzFTeFRJ?=
 =?utf-8?B?TFRXNi94SjJVdG1aK3pUOTQzdmYzYjA3czhlKy9JTkJsVmtjTWE0eEtCbGNm?=
 =?utf-8?B?SjJpSkVnYjBUS3g2WmlySytHY2NJM1c3YVAxa3F6Y2dDU3MrT1NiWXhXWE5u?=
 =?utf-8?B?bmM0Tkw0V2RrSlpjWXBIeFVSZW1IV21zTEI0Rnd3ZlJYZE5Xd1JkV0EvNmZI?=
 =?utf-8?B?SDc3bzFLR1V4SEM0ejRFQ1N0bFRGT2pvcHh3cVRMcGx4SXJKVTZ0ME5abXk5?=
 =?utf-8?B?SFZOSEN2T0JCSFpodUh4ZkNic09oRWxIa2lLQW9UWUdVaFdHZm41cEE5NmZi?=
 =?utf-8?B?NGFnRjJZNHNNbzhtMHptZjI0b1J1K1RCYmtvYVl3dnJUYURzTWxvMEFTNzdR?=
 =?utf-8?B?MUxyd3lkZVdqK2tNOU95cVgrTXhuVHY2cUptc1J6Vi9VSldrMjZPaXNZTFlZ?=
 =?utf-8?B?ZE5keUlNK2xUcEVIUEVqbFNZTXNsYlFmL01RU1RNM2NkejRXb2lYaU9uMUVM?=
 =?utf-8?B?YUdMVG1oZWI3eWVnVVRwOHpCTm5saVdZazRrSlpYenJJUG5KQzlmQT09?=
X-Exchange-RoutingPolicyChecked: ogJaR32T+LLOetFHlSWMgxpuRSXJWPF9aE+/wy6EsuVWwaQirSrKHSh/hd2T4pG6xuNiuKDiFNe/uD3KeG1+L7LfOaYJa0ytFAiuZKjdl4FaVMsgic4TI2f+SXBz6UPmr80RTHHxtakX5oV5uz6OD13ADLtLXprh26Bu6OHfcX0JfXHH7ist3MfuH2SO/zaOqLAXJLzWrRBBKegRN6YUNSq3fHdllMydur5GBAjBjzLqZ5I7vHNOBf4c1P8nhoMEK92tFuTQGdwkBZGFcPU4O2hXk8mLkdJZTEYoRCCU5x4JDm35ew0wcQZFWiyaVcaDf39O4fCm0U43B2uPB4dDjA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e2f5de2-adfd-41f9-3d5e-08df5ff6e8b4
X-MS-Exchange-CrossTenant-AuthSource: IA4PR11MB076721.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:43:38.3679
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q58VO7QN7DDSy9++JA6hC/uHIrrCyHjqgDcXRjxJWzIA5Y9yDWm6QUNnWTecUHSDINQEF3peXx8+QbA9r6+B3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVTPR11MB9887
X-OriginatorOrg: intel.com


On 21-12-2026 15:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/xe/hwmon: synchronous PMT probe stalls boot and hides
>    VR/composite temps
> --
>
> commit cce4e37ca1e95db25dac086c8c1c264587636f79
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/hwmon: Expose platform VR and composite temperature
>
> This commit exposes platform voltage regulator (VR 0-3) and composite
> temperatures on Crescent Island through hwmon (temp86 to temp90) by
> reading PMT telemetry samples.
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 30b2cbe9ec7a8..cba1e4e22b3ab 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> [ ... ]
>
>> @@ -2024,6 +2083,8 @@ static bool xe_hwmon_temp_probe(struct xe_hwmon *hwmon, int channel)
>>   		return hwmon->temp.count && !get_mc_temp(hwmon, NULL);
>>   	case CHANNEL_PCIE:
>>   		return hwmon->temp.count && !get_pcie_temp(hwmon, NULL);
>> +	case CHANNEL_VR_0...CHANNEL_COMPOSITE:
>> +		return !get_pmt_temp(hwmon, channel, NULL);
>>   	default:
>>   		return false;
>>   	}
> [Severity: High]
> Can probing the PMT temperature channels here stall PCI probe for up to
> 100 seconds and permanently hide temp86 through temp90 when OOBMSM
> firmware is not ready yet?

We can avoid probing these temperatures in xe_hwmon_temp_probe(), 
instead make them visible for CRI.

case CHANNEL_VR_0...CHANNEL_COMPOSITE:
     return (hwmon->xe->info.platform == XE_CRESCENTISLAND) 0444; 0 ;

>
> In xe_device_probe(), xe_vsec_init() defers setup to a delayed workqueue
> when !xe_sysctrl_is_oobmsm_fw_ready(xe) so CRI probe does not block on
> OOBMSM late-binding.  Immediately afterward, xe_hwmon_register() probes
> all five channels via xe_hwmon_init_temp_info() -> xe_pmt_read_sample().
>
> Because local_pci_probe() keeps the device runtime-active,
> xe_pmt_get_telem_guid() enters wait_for_fw() and sleeps up to 20 seconds
> per channel.  Since the loop does not short-circuit on failure, all five
> channels wait sequentially (up to 100s) under cpu_hotplug_disable().
>
> If the sibling mei_lb device probes after xe, stalling PCI probe past the
> 20-second LB_INIT_TIMEOUT_MS also causes xe_late_bind_work() to time out
> and free lbfw->payload, permanently aborting oCode firmware loading.
>
> In addition, hwmon->temp.available[] is only populated once during
> xe_hwmon_register() with no post-late-bind refresh, so if OOBMSM firmware
> finishes loading after probe, temp86 through temp90 stay hidden for the
> lifetime of the device.

We can return ENODEV, if ocode firmware is not loaded, for the 
temperature PMT reads.

if (xe->info.platform == XE_CRESCENTISLAND &&

     !xe_sysctrl_is_oobmsm_fw_ready(xe))
     return -ENODEV;
