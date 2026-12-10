Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903040;
	b=4sPhiZxqy8Pci3l7Rug7C8Qf1MUvsEenKoghazQC+gaDKHiA2G0SHetGtDeUuyoJkMto
	 rP4FkY9lB/zlWowlq0cUX4J7iJqbZGwYES+lYZCmV15vjxj/KSMga5mIY0131MrHDWYNP
	 uYFdxewmAhgTjjWvPxxuwtwmAE7/8VgSi5WevrLkpW7nYLaj4g0r7NeEtn4tFsE1qZGgE
	 BPQ7jTJDsFp0LkV+4s7a2Wewj7cd2tlEVK00wQ9zYJ58jJtJ+HfyOdmXNMkjMO0xE4lt5
	 mbv8hHV8k6rrXpMdR4eVGY4c+BTAXMxNWNbGIZp9Hw04zeGhoEirer0ShHIQy+qxMUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903040;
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
	bh=Rt1AWJ91+KoSjLtNLqcUtf1HqKGKzGvLR6EABNj4s+0=;
	b=iSPvII8g/8bAVqh0ZcBYjv87u+mOgM6uOU0Q20EIFpdk7WlCcyb7pRoFq1y5uNR7q00H
	 dfphmMA9N0bTZKmdB6e/8YypMofxIFGLru3tf5budLe505KLNjVDjwRaIbgw29i7JBv/h
	 fLMjRCMs9XQEJ1wE4PWdi+ONKueU+laB9d/T2nlJfYeaaTgkKY81BHCHMoe4u9Yuw8/8n
	 zJnpSLScNJ7TkM9Y6Dm9BrDc6Ii9+N32ASkupDpHv+3NEFkBACIZmgPvevI4F3tc98Ne6
	 quGeabG3y5h7+waGI3Vx6rOv0sbi1u5FmRxy69Y7gZjYyhy7Uota4vpgzrO/hAoutiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jGTkwg4R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A948606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 11:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A948606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jGTkwg4R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796903039; x=1828439039;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=Rt1AWJ91+KoSjLtNLqcUtf1HqKGKzGvLR6EABNj4s+0=;
  b=jGTkwg4RpW9YCaZsBufYXbWylk/sspGzaGvpBx0fpEDF8cFN/1QJBp78
   Nm2tpw04GkL0iIsbYaBRQ2JUxnEA75W5Zv1R1w2Mg+9GKOQebOJhq6kR9
   Fauk/F3X8dxY6pS054TQI1Ybfos5d/W49iEvdF6qXrykDKQQoGufseX3h
   YwxeLb8TunRWfaxCfZ2aO/iv5Gm19BvlLFtaVlJ1wPelA76n+uECQGVwA
   W6/mWzZWtbS8OD9l4XfRByzGwXqlOb0u4FFn+f92MTro8B86f0ybxO2zp
   fgkhgZCrZ1loHNn5ppzipJuiujrmL0i8HsozKrOpwW+uqHQyfDKwF6IzN
   g==;
X-CSE-ConnectionGUID: G2NWJLrhQiyEY+Zl5jTnLA==
X-CSE-MsgGUID: mmquKZGOSP+SP1LRcLnBMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5767032"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5767032"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:43:58 -0800
X-CSE-ConnectionGUID: q/LeNe5XS5ag6sm2tIeuMw==
X-CSE-MsgGUID: ZANrpKBETWGMDGc4qB6TKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15592061"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:43:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:43:57 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:43:57 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.22) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:43:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tKdekjBjcgRCvG6cU3YmhRLzdi6+CEsk+wjSIqN3PkzDxT7a73J4qs72sUcUmYx+14jHYI8Y2Ns4YBR56tGATnLc3N+aq6YNUC5UKE/u5kVRDeDD/9VboBFW8yy/YXOSp9WFx5umImU8yrSWPrVBXYevdvc5zlCZvofkesj2zPK0aHXv85Io6H89Ix5O/CM2vIdgChNm/q8ONkaJCoorB4a80gmw/z+4UeI4wd2laCU9N1eqWvqgb20FmMLVx/CuRhqVNKVxIZj8+UlP6M9qrYPIKU4/smqOcXeu3fEpnJsxw9ANp5LQuN3XDFqvCHqO7xGc9oo6I9efcMxzkWhyGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rt1AWJ91+KoSjLtNLqcUtf1HqKGKzGvLR6EABNj4s+0=;
 b=q9MiQnWkX9A/B58TOzQfd7V3MDty6g+9wuwAeI7+r7eGI1YIl0dfcE2nb3SXlxCt8AyQEqlXRO231PzRYxDDozlex4qRqvSkKbZHetGXv8phMkuhVgQdjLec2sVhMyQ8K8zx/VUwPCNn9xtCUoPmLTDDvJ4FziTzc6oE8yHwSo8fz5MEWgvioauk37itj5C3OiRaX6SBadPTDvInPIu0tk9Rqb7PRn3vrCDQmKSAu0Vn6Jzo3o5GtGtf4zyI+DUvoFiTR1nqFp7xMsOAVUEYmVYiV4JEGjIUO92rE7o38rt0cudqZkGYURc2RBUwN8cCgQGcGl9hcsK4X4rN/ZFOzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA4PR11MB9033.namprd11.prod.outlook.com
 (2603:10b6:208:566::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 10 Dec
 2026 11:43:55 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:43:55 +0000
Message-ID: <87649c8f-81fd-4bcf-aae1-16b62ff1c7c0@intel.com>
Date: Thu, 10 Dec 2026 17:13:48 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: <sashiko-reviews@lists.linux.dev>, Suraj Kandpal
	<suraj.kandpal@intel.com>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
 <20261210064158.3725998-13-suraj.kandpal@intel.com>
 <sashiko-outbox-260387@kernel.org>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <sashiko-outbox-260387@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0109.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d1::15) To LV2PR11MB148960.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA4PR11MB9033:EE_
X-MS-Office365-Filtering-Correlation-Id: 058f1bf9-c2ed-4af5-eeba-08df56b2deaa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|5023799004|11063799006|18002099003|6133799003|4143699003|22082099003|261102123227099003|261009223027099003|10067099003|261026140227099003|56012099006|261022105027099003|261026121527099003|261022075727099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Z7h17WhFeXOR8J0y9jdZNMLpzSj3MeCEjOVEOKLXjIyQaMvj79zJ0b8pEJ3lWa2MRyTA0xdH8twS83sumaYbtI/Ku94gahGotnOUS48uRnRELX5f8JVvkJPQXwU0R0Ho5YvxTNOPKXLcY8wNYQ22Q/qO4HhlgGS/eCKm6mc8iufs8+E3sGVunNyTU2Vkz6RzOjQM+gXf9k0rU+IQhdOcCPjxnzxJlsv/lrLNQNINbTqMwtu6cU5niU9NGxewrkaISTNYDMKrar5jBQVo9MSiJvmITkuHmqslSWyTYof4IQf5Im/RJxoEvAHdreyRU8NwSeFF5X1fyMB0MLZKUYLVvM/Upf2DB9GBaxqXRYdihWvhb2t4l8U0zGxxyBA5sQ8385Bnu7AJRtRaDb7/7fPhuU2+YgAhhzQ+lngs1uhZLL28CtF+hQQm4fv0T9BN3Cu5ZwCzcIEWO8ZnKttDTnb2Xb9xaRaEQpNOYk2rSl3eAaLoHXZCcJt8R6OHnvmR3JDgxR0PJ4s6NK+nTiaNMnZgygniWRAGZwEKeQoN7+0+WihgQ1xTRhRcmxB15YxHrXFWd7X/EqPXSYvrfoiFjKhEXT50FafhAuFcJr0dsFOnu7vsh7iI10/poYLrh8inVjNieshtO5snsws82W8vJJrI6tDVEttoW1Jrw5johbI8+8s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB148960.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(5023799004)(11063799006)(18002099003)(6133799003)(4143699003)(22082099003)(261102123227099003)(261009223027099003)(10067099003)(261026140227099003)(56012099006)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V3U2QnFVM2JkL0ZXcXAyUEsrWUhrTkI0ZGw4UDZMSWNOSGoyTTFoZndTazVm?=
 =?utf-8?B?a2VMOUJoMHlJSmlCZDhFWjFhU1JHUElIVjNJQXJicklzUXZVR0dBbzJUUTBl?=
 =?utf-8?B?SW1GZkxYVGU2U0Z0Y0ZDNlFFTlY2UXFwR016RHhhNFJVRUJZeWtVbE9HNkZE?=
 =?utf-8?B?UTZBc2pHMW5iKysvSTIyL2IvTUNsb3FROHBzNWtNTmROeGVncEpSeXBaN2VP?=
 =?utf-8?B?SDZYLy9RVkxEQjI2RDg2U2duRFhYTy8rMVBLSUpwTjdlbnNRU2Z1SzJnNVpn?=
 =?utf-8?B?aXFzcXhSb25kWk1kMW9LcWcyRlNubHJtUWQzdjZUd2RVZXU3TWtWKzNuYnM1?=
 =?utf-8?B?RXNNUmJzVEQ5NU0yRGN6K1pTOFhlZHpGT3B3YlhZZDh3ZTQ0SFlROVdqcG5j?=
 =?utf-8?B?Nm1BUHVmekZJMHNKeldtazNpc0twQUgxSjkyb0ZXMk4rK3hJRVY4N29Ba1lS?=
 =?utf-8?B?eXliK3pLbGVSeGhHZVg1QWF5UUxjQ2RSWVJqZE03cE5XN1RDZVZSNHBkb2Jn?=
 =?utf-8?B?UVd6MEtxVFR3UkMxQ3dBQW9vZDh2aGR6TmNsNk1pc1pyOS8wU2FqZ1VpMlFW?=
 =?utf-8?B?d1JDRWtJRVNyY0duMGNpWVdlWGkvbDhCNjV2eGl3ZUhkWHJ2alRVakpmWEYr?=
 =?utf-8?B?Vy83OHYxNmJGTWMwamxNU1lWY0pzTGtubWJSa09sMUgwQmp0aENkQWUrYzFp?=
 =?utf-8?B?WlFjTlNzMmExSVRsOHhoK1VsUHBGa2xELzlNd3B3Ly9TZXJCUzhRZWhGdlVK?=
 =?utf-8?B?N1g5VHRUUDRQeVBlNHpiLzJxY1ZDZlNWcmJLK1BNSlF1emZqdmZKVHI0YmVz?=
 =?utf-8?B?S0Jwd2xKNzhLL0F6NGRlQkhpMmpNUkZOZHczSTdhU2k2cGJVaWFYT2NGQlRt?=
 =?utf-8?B?K2FzaHRHNVlYVCtsQnI5ZWNwdndZWWFPSS9GT3Bkd1AxMHRoZVVxUXFsZWZS?=
 =?utf-8?B?eTkvMlRRdStKR3lEbW1EVzc0TkFkcUpucm9ERmVlYjRQM2pkWWd0U0xPMy9j?=
 =?utf-8?B?Q2JzU3A3ZU1SOG80Q1Z1VHBtaDV1ZkN6U0NmN1p3Q0NPSG8zNWt4VU0zVGpr?=
 =?utf-8?B?Qy8wZFNXVGF4Q1k3bmZURTZCdzBFdERJQThRakRLYzc2T3ljb3ZRT0VoOFdk?=
 =?utf-8?B?QjFFUi9ZZ29PdCs5UUgzTG96TW9ieUZ0ZlhmeUlKSFQ3dmhRL2s1TkYwT2dW?=
 =?utf-8?B?UEV2Tzc5bDRlSUVUTDB1OXlKVW5nZkZOcFM3d0FTU00vL3FSci9LbTlsUWRR?=
 =?utf-8?B?QWg5bWZibnBFdzlTVEUxYlFIcHYySGlyQ3IyenV1Qjg0VzFPT0ZPaURVNW1E?=
 =?utf-8?B?RWRONUQ4ekRpdWxJZEMzTHVzNWwzZTZzeUg0bjN1RnlxRldudmhaYVdZWFZt?=
 =?utf-8?B?SXdBWkoya0VnNHpaN3BzQm5DS1BSMjM2aHVOSHZKUUdYYitKTWdXcTAveWU3?=
 =?utf-8?B?ektUUVkvLzNtYVVHd1VtK25CcW9acE94NWI2ekZUU0lzZjdMWm5WYy9lLzh5?=
 =?utf-8?B?Q1JvTUdGTEJZS2lWUjlkelhvZmEreTMvWk1TWFVZS3RTRXVZcUpCRFZFV1hF?=
 =?utf-8?B?c0tBQlZTSEdvb3NoMlNucXNDcG5MbFMvSHlFV1dSd2hOdk1NK2YzU2lLRlpJ?=
 =?utf-8?B?NElQWEE5QWZucXhXczRZUXRwYXhxcUtBSEdWZ2hDRUYzWlZKeUo4TEJ1WkVV?=
 =?utf-8?B?Z0I5OUxrdXZleHh4dzlveXpiUVdZNkJyR0FadkdWY3JlNkNlY2pvR0gyaEdQ?=
 =?utf-8?B?V0J4OXJDM0tUNmM5TEhZN2tTcGtmdVBabTlIejBRclZDTVB2YlF5N1kwYWdE?=
 =?utf-8?B?VFRNV1FRVUdzSUsxc0swMVZ0YXd2N0JudjdTSVY1VHVoV1FsNHduQ25PT3Rt?=
 =?utf-8?B?RlQ2STlvMlc5cVpzTW1BUm52empnZkVBQWREbURqdnZlSWY5b0pTSW02aEN2?=
 =?utf-8?B?UGw4UU5mZVNhMXV2MWxDWjJMZ2RpdEJuMXFPbjRnYStjV1pwcGszSlc2L0po?=
 =?utf-8?B?WExCUzRRTEFRTjBFMXVCRXIrb0dFUVJkSHFHZDluOU1walk4NEJYOVVHTDBS?=
 =?utf-8?B?WnBHbGZDK1V2Zmoxa1o0M0VJWGsvMnVqdEhZTDFCNDN0SlN6bFp6SXBmVDBV?=
 =?utf-8?B?UXpTMEdqUys4Qk5zK2pveGV3Rm5zTEV5TjYzck1zSk13K2h5QjUvKzRkSWlR?=
 =?utf-8?B?Qk4xVDBTRFlBc3pZREhJaE15TUI0MEJkQU9KZG5ES0R6UHE0VkdzOFZtWXIx?=
 =?utf-8?B?aGF5eW9iY2lVcHlOUXk1VmlNSytFcE1kay80ODV4YTZDMS8zdDg0TVUreUZB?=
 =?utf-8?B?T3IyaHdqeVNiUUZoN21EYnVBNHFhS1VqLzdyMDVad1ZVZDFaWUFLV1J1QUJQ?=
 =?utf-8?Q?WKxPG6HZA+xOUpsI=3D?=
X-Exchange-RoutingPolicyChecked: GqRxh7yRGtmWBFuVP5aFsA3ouEMNUKgOMSZpcdAnvedz+wxCd2falWy/3sBzvZqIGT3ywTjiG15UJ/PJqIbrXiF0KCI0LOBu0FyErf6v1DIB+YSwIjDye/O32j4Eotd1yDD/RKJUuvT0q0Um5XiVOwIbeSpmbIXx99hirxAVTdpkAgDngM7nXNaLaw/R4DqdiHPyN7CAbqZqvfkOJJADNFYeeLmmaMawfIjTmdS0mB9EL1S4bm4SzruWN1D6Qw4Mm61nD3y/1ajx/tgkWmzFpW5to0qx066PvTJaUBb9dApQoAjyMh941lmAPdUGgq9QPSiJ8dd34cWre2yoCPwGag==
X-MS-Exchange-CrossTenant-Network-Message-Id: 058f1bf9-c2ed-4af5-eeba-08df56b2deaa
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:43:55.0484
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0T098GDFjIgKNuL0c9+Nqus5sD2zVXp/48d7HJSi7kLtxOJNbQHnHQF/9Z7eKybgl+oNBsxdy2rWylBgPU6CcCXpRrtVJNGUXohVsay/5Zk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9033
X-OriginatorOrg: intel.com


On 12/10/2026 12:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/i915: intel_ddi_compute_config() connects idle TC PHY in
>    atomic check
> - [Medium] drm/i915/pipelock: non-modeset sibling CRTCs included in sync
>    group
> - [Medium] drm/i915/tc: intel_tc_port_link_in_tbt_alt_mode() ignores
>    lane fallback
> - [Medium] drm/i915/pipelock: stale TC mode race in
>    intel_tc_port_link_in_tbt_alt_mode()
> --
>
> commit 68016713355e1177779da7010b22956b0a17c90f
> Author: Suraj Kandpal <suraj.kandpal@intel.com>
>
> drm/i915/pipelock: Compute pipelock groups for DP tiled displays
>
> This commit computes pipelock sync groups for DP tiled displays on
> platforms with HAS_PIPELOCK(), checking Type-C TBT-alt mode and port PLL
> compatibility across tiles and disabling PSR, panel replay, and LOBF on
> pipelocked transcoders.
>
>> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
>> index 393a3ed79160b..36aab8ff87df9 100644
>> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
>> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> [ ... ]
>
>> @@ -4607,6 +4608,11 @@ static int intel_ddi_compute_config(struct intel_atomic_state *state,
>>   	if (ret)
>>   		return ret;
>>   
>> +	if (intel_pipelock_connector_possible(to_intel_connector(conn_state->connector)))
>> +		pipe_config->pipelock.tbt_alt_mode =
>> +			intel_tc_port_link_in_tbt_alt_mode(enc_to_dig_port(encoder),
>> +							   pipe_config->lane_count);
> [Severity: Medium]
> Should intel_ddi_compute_config() connect an idle Type-C PHY during
> atomic check?
>
> When a tiled DP connector on an idle Type-C port is checked via
> DRM_MODE_ATOMIC_TEST_ONLY or a commit that fails later,
> intel_tc_port_link_in_tbt_alt_mode() -> __intel_tc_port_lock() ->
> intel_tc_port_reset_mode() flushes async display power work, blocks
> TC-cold, enables TCSS power, claims XELPDP_TC_PHY_OWNERSHIP, and updates
> tc->mode and pin configuration.  intel_tc_port_unlock() then queues
> disconnect_phy_work for 1000 ms, leaving the idle PHY display-owned and
> TC-cold blocked even though nothing was committed.

Using mutex_lock(&tc->lock) instead of __intel_tc_port_lock() in 
intel_tc_port_link_in_tbt_alt_mode() should take care of this.


>
> [ ... ]
>
>> @@ -4699,9 +4705,18 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
>>   		if (!crtcs_port_sync_compatible(ref_crtc_state,
>>   						crtc_state))
>>   			continue;
>> +
>> +		if (HAS_PIPELOCK(display) &&
>> +		    (!intel_pipelock_possible(crtc_state, to_intel_connector(connector)) ||
>> +		     !intel_pipelock_compatible(ref_crtc_state, crtc_state)))
>> +			continue;
>> +
>>   		transcoder_mask |= BIT(crtc_state->cpu_transcoder);
>>   	}
> [Severity: Medium]
> Can intel_ddi_port_sync_transcoder_mask() include a sibling tile CRTC
> that is not undergoing a modeset?
>
> If one tile shares a DP tunnel group with another connector,
> __intel_link_bw_reduce_bpp() -> intel_modeset_pipes_in_mask_early() can
> force a modeset on that tile alone after drm_atomic_helper_check_modeset()
> completes, without pulling in the sibling tile via
> intel_modeset_tile_group().  Because the non-modeset sibling skips
> intel_modeset_pipe_config() and intel_modeset_pipe_config_late(), only
> the modesetting CRTC updates its sync group, pipelock, and PSR/LOBF
> state, producing a one-sided pipelock group (triggering a state-check
> warning on sync_secondaries_mask or genlocking to a primary that still
> has PSR/LOBF enabled and sync_secondaries_mask == 0).
>
> In addition, pipelock.tbt_alt_mode is never read out in get_config, so a
> non-modeset sibling whose last modeset ran before has_tile was set has a
> stale false value and pipelock_dpll_hw_state() compares the wrong
> icl_port_dplls[] slot.


Userspace modesets both tiles together and intel_modeset_tile_group() 
pulls in the whole group.

A one-sided group needs the driver to force a modeset on a single tile, 
for instance by link BW reduction in a DP tunnel group, with only one 
tile tunneled.

A tunneled tile is in TBT-alt mode on the TBT PLL, so it can't be 
pipelocked with a non-tunneled one anyway.

I think the tbt_alt_mode readout only matters in the same case, as 
otherwise the tiles are always recomputed together.

This is not specific to pipelock, port sync has the same exposure. So, I 
don't think this needs handling here.


>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
>> index f878494bcb388..a374829bf229f 100644
>> --- a/drivers/gpu/drm/i915/display/intel_tc.c
>> +++ b/drivers/gpu/drm/i915/display/intel_tc.c
>> @@ -1936,6 +1936,32 @@ void intel_tc_port_unlock(struct intel_digital_port *dig_port)
>>   	mutex_unlock(&tc->lock);
>>   }
>>   
>> +/**
>> + * intel_tc_port_link_in_tbt_alt_mode - check if a link enabled on the port uses TBT-alt mode
>> + * @dig_port: digital port
>> + * @required_lanes: lanes the link needs
>> + *
>> + * Unlike intel_tc_port_in_tbt_alt_mode() this returns the mode a link enabled
>> + * now would use. An idle PHY gets connected in that mode, the same way as when
>> + * enabling the link. With a link held, the PHY only switches to the target mode
>> + * when the link gets re-enabled, so return the target mode then.
>> + */
>> +bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_port,
>> +					int required_lanes)
>> +{
>> +	struct intel_tc_port *tc = to_tc_port(dig_port);
>> +	enum tc_port_mode mode;
>> +
>> +	if (!intel_encoder_is_tc(&dig_port->base))
>> +		return false;
>> +
>> +	__intel_tc_port_lock(tc, required_lanes);
>> +	mode = tc->link_refcount ? tc_phy_get_target_mode(tc) : tc->mode;
> [Severity: Medium]
> Does the tc->link_refcount branch miss DP-alt lane-count fallback to
> TC_PORT_TBT_ALT?
>
> When a link is active (tc->link_refcount > 0), tc_phy_get_target_mode()
> only inspects live HPD and ignores required_lanes.  If an active 4-lane
> Type-C port is replugged or renegotiated to a 2-lane DP-alt sink (Pin
> Assignment D) while cached link caps still allow 4 lanes, atomic check
> sees DP-alt live HPD and enables pipelock assuming the PHY PLL.  During
> commit, intel_ddi_post_pll_disable() -> intel_tc_port_put_link()
> disconnects the PHY, and intel_ddi_pre_pll_enable() ->
> intel_tc_port_get_link(dig_port, 4) -> tc_phy_connect() fails the lane
> check and falls back to TC_PORT_TBT_ALT, leaving GENLOCK_ENABLE
> programmed across a TBT PLL tile and a PHY PLL partner.
>
>> +	intel_tc_port_unlock(dig_port);
>> +
>> +	return mode == TC_PORT_TBT_ALT;
>> +}
> [Severity: Medium]
> Can the Type-C port mode change between intel_tc_port_unlock() in atomic
> check and intel_ddi_pre_pll_enable() during commit?
>
> pipelock.enable is frozen in atomic check, while Type-C DPLL selection
> remains live in commit via icl_update_active_dpll().  Because
> intel_tc_port_link_in_tbt_alt_mode() drops tc->lock without pinning
> tc->link_refcount, a Type-C mode change or TCSS connect fallback before
> enable switches the active DPLL without re-checking pipelock:
>
> modeset / commit_work                 kworker / firmware
> intel_ddi_compute_config()
>    intel_tc_port_link_in_tbt_alt_mode()
>      __intel_tc_port_lock() -> DP-alt
>      intel_tc_port_unlock()
> intel_ddi_compute_config_late()
>    pipelock.enable = true
>                                        HPD / TCSS changes (e.g.
>                                        firmware updates HPD after
>                                        another port disconnects)
> intel_ddi_pre_pll_enable()
>    intel_tc_port_get_link()
>      tc_phy_connect() -> TBT-alt
>    icl_update_active_dpll() -> TBT PLL
> intel_ddi_enable_transcoder_func()
>    writes GENLOCK_ENABLE               <-- mismatched PLLs
>
> Programming GENLOCK_ENABLE across tiles on different PLLs violates the
> same-PLL requirement and can stall secondary vblanks and flip_done
> waits, with no recovery from __intel_tc_port_link_needs_reset() when a
> port falls back to TC_PORT_TBT_ALT.

The window (between check and commit) is small and applies to any TC 
link, and if the TC mode changes during the commit the link most likely 
gets retrained anyway.

Maybe just add a TODO that the TC mode is only checked at atomic check 
time, so the tiles could briefly end up on different PLLs?

Regards,

Ankit

>
