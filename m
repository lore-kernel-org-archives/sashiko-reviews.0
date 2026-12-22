Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915380;
	b=x6S+ASpung5+UuJjVVxlAG+GkplOlr5o6letMSqKBAsiXZHzABOlAT8fUvOvXY5XEwoJ
	 HbT2i6xg0HTVdqmbN2JwS7OAribTo/7+saOd8c76GaR9IEn+/YqzBhDM2sp1WWgi3h1PQ
	 VArZrVH2FecumkITem/VH0sj574fHjJVJcKo5Cy1b8icP8z8p8sc8/MJ4TKgZ4dfVE9aj
	 RiIMg9DtytCYsRWYDWdDl6Hgay+ct2CDCahm7r+zSo6tmXq6l7eeCYEt04ElqYhkmzDNm
	 xjKUmsFDTMJz5tZm1s3fIENIt2BOXpOaUmJEldpg9OVKp34Jg0Jgf1vBu5N7JrNjkig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915380;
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
	bh=YVXLXj+/BmLCv12/OF0ut6ZOhN6bgHXxYVvGtVU44zM=;
	b=GmZHeaTVb9WxVwaHDKx+aR2wr2Zydj0UcTzF81Wddsn2qd2L8f1oDTnJOzcneBvpWB5G
	 Oa8vwr2NFc6OiRxbgrYsndHaa9GShV8Ze5N3w5XC9Dp0US8sdTe24zKJ5WPADaT//yLhQ
	 hpv741wt5mx9dwoTPME2Dsu6vjI0ixLT84Xo/LffwuzmyzaJXBwOvgVk4j9Vk6pK1Qr13
	 E9EFAOT2sBzq12ygzZDST5wjB0PZEpeX3zkhe9tbgW866OCcVsSZU3S+GVJuvgcAVXfdL
	 qna+f7HLIXofgPrxrCq/Xj0B51USv7dRCm/HrO8Qpi7GaP5U6XKv/qrCGfYhe34+/nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RTR92ukX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27D7606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 04:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27D7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RTR92ukX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797915378; x=1829451378;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=YVXLXj+/BmLCv12/OF0ut6ZOhN6bgHXxYVvGtVU44zM=;
  b=RTR92ukXrlzM256FUD6lZuew8aIOqnI/8j+qiuMzTi7JXz3eYNr4Te4N
   YIFi/+aYN7hMjvYQBkztUuN+aO5dGRiuGBDd1fmjq17+F1VviOXnfNKan
   v21/TjJfDzq2FInbhwcWM1pwdgLslUXgdl/VRYCCBKcg8iZBoNbYU1RPQ
   L3n/RkxDDOjCZ26TZQiuQihEeHLtjJzrlNzoRThFGtpWIuOdl8kc6SEZ+
   mclwo378zqdOvZ0ERJVlGwCCOFX7ug/A8EQ+P9SdaHzMUSv1CjCn49oPS
   7HllC1Gp1LcErd3gBsgsZ50TpqzTdjr9M7WVj/ioWdX9PzTT7RorhAhgj
   Q==;
X-CSE-ConnectionGUID: QSJYf02QRsqlUZDYNwu1ZA==
X-CSE-MsgGUID: Cwgk0EE2TOyax2RmGg3vMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6977129"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6977129"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 20:56:18 -0800
X-CSE-ConnectionGUID: ONj/jV09RsyyurXHCmGauQ==
X-CSE-MsgGUID: Ggoc7iimSgWNW8KuR4POuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19110476"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 20:56:17 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 20:56:16 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 20:56:16 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.44) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 20:56:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QS1vpMYH7TQs6hYsuWYvwxm2ijlKWTQfq16P2V39wiYDx9zG/RHUrW2Sv76LXxhwIBkbSo5Kzz1VyJwDZum9JYpbgsOVR0DI7pPlkaWFxar+dPzgbInbd910UEHfE5aS+3KZEfKwggFNq/1Fi/I6GAvmsCMUIQcZW4N++gaIywVbH5sKCA7CB0Z/41dds1QXWwCrPflmnREhaJvJquAJKy9MMM+KclXKvgqnbnTdH6pHRUDw4JzjLAhs4gYURST4x2qVOz8K5PXYQzaP8R3GnaS+ZkhQcsHmUaSLU+JZZOFTZ85Uz5EpFCCsNgDcMe6nIH2amqhLJt5BWUqCnV6dWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YVXLXj+/BmLCv12/OF0ut6ZOhN6bgHXxYVvGtVU44zM=;
 b=pvUsWXyBBAySe5acSI5LtHWaxTfVmG1LIlbmdA93ddRRRyjSaIKXUmeyfXmk5dekzJPPxQ+0CXrDLSLoiXuzp9fJRU7LauaczHx1uX1HH2fb43yYee9jVD0sVcHq/Yv+6VLDWMKsKjfnkL5R91/cHwMzo1yCzp1+SWpM4Iy3QZ6OMBU62rixjzsYZv0+LVf7JrYdTfVj6CMWWKHzbwUjFrT6vBYnnf0wU4Agh5FOlpLzUgRcm5Y/oWtxYur6+Dy0YUmSsB/pUjhBAUSdC8/JKdpizMnkm/HzuVkPZl881ILHL1gq+NAUCEvpK3NjXmZ+TFrmop6puIp9VdQ3SIUwSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by LV1PR11MB8849.namprd11.prod.outlook.com
 (2603:10b6:408:2b3::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:56:13 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:56:13 +0000
Message-ID: <e1ea7443-b094-4385-b650-541fd5e6b785@intel.com>
Date: Tue, 22 Dec 2026 10:26:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/xe/svm: Record pagefault error on get_pages
 failure
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
 <20261218101551.1564094-4-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-277287@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-277287@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0150.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::8) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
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
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|LV1PR11MB8849:EE_
X-MS-Office365-Filtering-Correlation-Id: df50ae9a-bc8a-416e-df9a-08df5fe7e759
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: CDTr6y5XjL1WLQlStTix3ioiJV+IVIEKCMZH9znIiP8KynbrFmhbMo+vQaub8fS1+/sbkUtCwfU1QBa8qqR+uvdpotdxRzyRAZe4/aXcEoqFMmKaG9yl+2Cz6NWH5wxSqmQNvNROCKCJC+06TPhkC3eBoUky6QkVSD2WxR8n6fs8xEIdgub0fAGoQSEddbLF18sgxyqPBaTnYFMUWxbALY/ei/14PE9CzIeNO0PCqNAdaCH0Q/+jJE0BpfjCoB7cf980AdGBR9hDh9xAnDRxOiAxiXsAa/ZqgeKAVI58ochLBVIoUhjgRZtEw5Eu62pbl1SpDAM8eICmcqHE/H8CbAgk9oA7gI2rGHTY/CzqXpNO/FkjvjFj1R6PTgTt9mNzkyDLd/ATLrxE8okdXHPqasNAC4/vly5Hwa2d+tOfWxVzJFpMHCgA00IHr63FUbgbBerGSiM9Ikz+eNbpSUiHg7XsVPA7j/Af7d/hd+po4qOuQzYdiwu+eZDrEpLEHYsB80j64kXWzfnxp9FYgagGPPAjWYpuwyb4sUIsXjNYMBCgiczT8IFxgEfx1UNeErmlcvVabPzBOAmwwiGlXdK8oBlE0+Ih4i4zqnjQ8b0Qmq70pOab5+nLWagvatgHorFHn/SSt2UCa8enqKtxPl3JV2BCvNfQdLjh9hQH6TE8aq4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF691668CDD.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OHdPSVU3N2lNYi8vd2NxWVlWMjlES2RFZFJudGVHTFVYV0tCT2loZ0drRTAz?=
 =?utf-8?B?OG9UMHlWUTR2WTFYMTRia2JENWVLMkRkY0VoaVI2R0QwdEcwTkM1OWxCNWtN?=
 =?utf-8?B?bmk3UFBFM2JxaDhDdGxwcjVCdkE2RjY3WDAvWkw2REJmOFl0SXpJUmx2VmpG?=
 =?utf-8?B?aDdjbUxmK04rdk1ibVl2ZU1wQ3dyUE5JZ3A3cXVyaEZ2OXNQK0hIWjM2Qlpi?=
 =?utf-8?B?ejFEUHJrSjRVZGVvRXRxQ3AzU3RFWDI3S2lQRnFyNTI5ZVh4SDB4cys0L2hL?=
 =?utf-8?B?R0hRUWlMSi9IL3BER1JYTlNUN3pNd2I4VFp4QkliYkF3bTZTV0JCRkJIdUtM?=
 =?utf-8?B?akgybUdJNlhNRGRHTG9EcDluSTRKVHZPNGdNQWFBaTNzYkt5Z1poZkpwUXVE?=
 =?utf-8?B?WlZvMlo4WFFtTWRvb1o4amFIeU8vbU5BWmhINm94dzFucnFuOXJXUnhrT2pJ?=
 =?utf-8?B?aEFzZWtnTmkxd3ZZNHgwT0RRbUFyU013VFVEc0VWMEROL3NkOWMwQWl1cHI4?=
 =?utf-8?B?ZThIU2VUU08yTmRnRFZlTUl1VFFxbDAxbnRqQ2d6eU1ZMkoyTU1ZS1ZUNEdq?=
 =?utf-8?B?MGhKMVp3c1RTa09kOWQzZXpwUDlyNXFpNWxHUDVYS0oxa0lhYkp5RDkyTVNX?=
 =?utf-8?B?SW1GL08rQWFDd2hIWTY1Z01xNHZ3K2dRQTRlZ05tTlU5emhqQjJtR2poQUpQ?=
 =?utf-8?B?TkQ5bnhGb0hrTHUwdURWVm42ZjUrSUVFYTBzNURtSHhXN3B1aE00dTAwK1ZK?=
 =?utf-8?B?a3QzYU5JWXpoemE2VVU0b1Q2cU9ETDd0cUF3TW5DTkdwVERYQUlBdDVmRWoz?=
 =?utf-8?B?KzlpMjVSZG5QRld4MGlzcno5Uzk1WlNGdHQ2c1JQWm54MTI2VzRkbzNhTHc3?=
 =?utf-8?B?VGFZQVBpSnJHRHRzME1JNmJZK3hSOFpvdFIzR09RaHk0TmlBYjdFVGxOV1pv?=
 =?utf-8?B?WHhJem9xQjJyNWxsa3cyNWRmWFVVSVJxM2tVYlpmSTZxNmgyWmp6NG1ENElw?=
 =?utf-8?B?N1F6M0szQ0VkOGFtRVB3K0pKcTRJYmwzSmhycWMwYlRzUi9VYldLY0NDZ3B5?=
 =?utf-8?B?NWVZVGthMWxPZUtua3pxOWZiWmdqWnY4aHEvMlJNOHVTK3B0YzM2c2gyc3Jq?=
 =?utf-8?B?bGZIN2dvYW9NTXpHUzRkWno4KzdhZDdzSkRsOWFESmV5SG9mc29SWEpYWExa?=
 =?utf-8?B?anVLUG1Id0piR0xDcitybGtkR29nU3lOSUx5RDNaQWZkZExVZzZyZUxLQnZi?=
 =?utf-8?B?NGNDOUtxdzRFZGJoY0JrTkVOa3k4S0ZQejQvM3JaRFV2S1grMEd3b0Q0VERH?=
 =?utf-8?B?ZFZ0bVZmdHFQbjV3ZUFVUXl5NE9BMlJvQUlxa2M1VHhqdUt4M3BVY2tyUVFx?=
 =?utf-8?B?ZUxzbXMzcElNcWdTa0g1OCtsUGJQbDA5RVdYV1hyL3RKbkJueXVldmtFOUpC?=
 =?utf-8?B?UkFxV2lGeWlubWRONHpRVWdtYVB1djRaRnlHM21jK2h5amVJKzcyNW9td0RH?=
 =?utf-8?B?cmJVUjlzQ0ZuR201SUtzdmhlRFpUKzJ4Q2Y1U0lwSmU0K0JCeUEyVlBFSDl0?=
 =?utf-8?B?TmtGQUNjUjVlYlhxRkZXU2RFU2dZUDgvMFRQMUlqNnlrVnRBM3c3d1JnaEVw?=
 =?utf-8?B?UDY4akxqRFBsOXp6TDlqTjJHU29TTzdXSVFZOFdIemFSeXRnYmVOakU2bzVr?=
 =?utf-8?B?VCtneURsZklUaFpZNzdqbE92N3ZWS2ppcDVnMXVSNG1xUUh1cHB6bjlyWUcx?=
 =?utf-8?B?dU8yelRuWHNBLzlwNHk4YjYxQUZUQVpHMWUvOHFWeHE0R281SGhSVGdBWlNj?=
 =?utf-8?B?YThVV0JVcy9pVTRBTlRoSDB6ZHRaWmdGYWNEZEdtSUh1dGlMZmNDZFFtc2Nk?=
 =?utf-8?B?MldYN1BSak80NXFvV1JYM1ZtVDVSWkNqdUJMTlQ5UERDZU5VWDdZOHNJVXUw?=
 =?utf-8?B?aG9ZUG9PK1FxVS8vUTFRK3MrK0hBdkZEZGZ2UUhqWnJQeFpwTFFSZGVVUGhZ?=
 =?utf-8?B?NUJSVk1HQ0JwdWtxTXRhbGJFYVlKVVRVemNXRkRPS1FBZVdqSXAwZXlBTm1x?=
 =?utf-8?B?eEh2SDh1ckRZSzlLOThGTjIzU1Q4T1gvenBoSzlPSzRBT2ppaFJadmg0L0hI?=
 =?utf-8?B?ZHlyaHBaOGwyclgyNUw2eXYvdE9kVjA4Q3ZwNUpGVWxRT1JHRzBubWRhY2ZY?=
 =?utf-8?B?Y1lwdUdLaXVSK0hjRUdMaS9pWHEzaEViSFduV1RDcEZ3b0ZmWWI3d1oxdG94?=
 =?utf-8?B?ZUp1dUJDUnI0eDRJSG1tL1ZpZjFNYkFoQ0VDbUNmMlhvb3pQc0xaMlcvMCtB?=
 =?utf-8?B?NFZFMjJaTTgyOXZ3TU1KNk5oWVhjdFYyNDNrOWNOdllXbFM4TFpsMHF0SFJB?=
 =?utf-8?Q?rlIRh3ygv3VnwrlQ=3D?=
X-Exchange-RoutingPolicyChecked: f9eec4ASYFpqUgzREqOkiQOWNT/8VLiUr5XPVK5DgdwpEZkWBtfHlfDw+xmSBt5LnrWlMUarBFyrOnghHETHeKcxBaXV+47Jr8O+Tb1ZNZ0rB3lpKHuiRL20o2QUreIBvVOglBUu1wFx/ohHvkPeMp7wLUxrgK6FQhqz95K11E3Bc7nvRq8S8SZ6Egzwye/NqXxBVENHDtFTu91xs4YYW4aZ/yLejh+HoMwk+uAWMOWx/8ahS05KZhHp+dmJkYBRuNb00xu4fEC75cmGx32CDMlB8BhPTjIEdd6x7tsz29p5rRBBTw/RVqSEjvkV6oJtJ0+raaEMMg7D6X1t37oyzw==
X-MS-Exchange-CrossTenant-Network-Message-Id: df50ae9a-bc8a-416e-df9a-08df5fe7e759
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 04:56:13.4609
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pnGtyzELXueLb1CO0d1K0sVUpv9dlTV4dC0sGyqkccgyvX+xQ4upSXZ9Ynb3Thr8/c6Gm33RmVwrDSWHZcMg+vpbp31RhLFNXae61WhN9NQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8849
X-OriginatorOrg: intel.com



On 18-12-2026 15:50, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/xe: enum xe_pagefault_error insertion shifts
>   xe_pagefault_fail codes
> --
>
> commit 640ab47a3bce17fad52a3223ba009242e2d12694
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
> drm/xe/svm: Record pagefault error on get_pages failure
>
> This commit adds XE_PAGEFAULT_ERROR_SVM_GET_PAGES to enum
> xe_pagefault_error and records it when xe_svm_range_get_pages() fails
> in __xe_svm_handle_pagefault().
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe/xe_pagefault_types.h
>> index 56defc05922e6..dae85afa0a051 100644
>> --- a/drivers/gpu/drm/xe/xe_pagefault_types.h
>> +++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
>> @@ -94,6 +94,11 @@ enum xe_pagefault_error {
>>  	 * an SVM range covering the faulted address
>>  	 */
>>  	XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND,
>> +	/**
>> +	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES: Failed to collect pages for an
>> +	 * SVM range
>> +	 */
>> +	XE_PAGEFAULT_ERROR_SVM_GET_PAGES,
>>  	/** @XE_PAGEFAULT_ERROR_SVM_REBIND: Failed to rebind an SVM range into page tables */
>>  	XE_PAGEFAULT_ERROR_SVM_REBIND,
>>  	/**
> [Severity: Low]
> Should XE_PAGEFAULT_ERROR_SVM_GET_PAGES be appended at the end of enum
> xe_pagefault_error instead of inserted in the middle?
>
> Inserting it before XE_PAGEFAULT_ERROR_SVM_REBIND shifts the numeric
> values of XE_PAGEFAULT_ERROR_SVM_REBIND through
> XE_PAGEFAULT_ERROR_SVM_SERVICE_FAILED by one.
>
> xe_pagefault_service() passes xe_pagefault_get_error(pf) directly to
> trace_xe_pagefault_fail(), which emits it as raw reason=%u without
> symbolic translation, so trace parsers or filters matching those
> numeric reason codes will misinterpret them.

This enum is internal to the kernel and isn't part of the UAPI, so shifting the
numbers in the xe_pagefault_fail tracepoint's reason field doesn't break
any ABI.

>

