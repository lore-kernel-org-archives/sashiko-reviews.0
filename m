Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796038065;
	b=DWaa1QJfZtMSgNNyJNsi/tQusEtwdD2ETvGNpy7jWezbRf0wkeK/MHbjMVPs8c8aoye4
	 iSII5FjrUA+Spr+4BSWN7e9gtD4BmIDg0ZpoXnXuTYCBd6+ufBsG6D3pvhsWg+biQ1G5M
	 nUBsl4nYzyjiNE5sL+RLHE0NbAFHQWfPPjldlc6binRbXEV9V5XyPlwJx5RRyVrNYF4i2
	 8MOqIMl5orpLnhtNHL0WmSmNjbOPymue54IhjUmwzgz167UEROp3Zzq1pxspQCVUWeCJu
	 tjxrq9kYD4JWBbeJyDx/i4G8yFyE7zq7hwgxgQJP6TlrsQNoxx4DSxbdHdJFgqm+myw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038065;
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
	bh=/D+qfWDPzN2EB7bMsvwGdl6X5Gpssy6h3AzbQvDhl8U=;
	b=Na9jp6rcVRYLR9ddm9oWjYTLOs7Ip1pFmH1DS5G7SWJ57Y7pxpK9I/Ryss+4L3yRUn1h
	 Oubpr74e11GVpSVU3+DTCkiTqMZBuC9Q9gZ/SnxmN/u5yx3+VPzMQ0LdX2H/V1xz4iDYb
	 mM7C95SAgg52gYQeBdLJotlVNdBH/xCA/OlmKY/d96V7aD559KL05LmErqMKm+7u2rBig
	 AVvOlPZjqQr09/Qp8cdKlRbfFAz4ugFci4Gp9JZ9wuBfhJb2f2mzpB9oH4w+IpJBlAgBJ
	 Xs6LYYCzW6ZxybUwitDy3fwL4qjFsE5JEA5dtjeWMUliYDEj3OfgopUm5Fu1ekHrlMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EpAOU7yu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAB7606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 11:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCAB7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EpAOU7yu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038065; x=1827574065;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=/D+qfWDPzN2EB7bMsvwGdl6X5Gpssy6h3AzbQvDhl8U=;
  b=EpAOU7yu399jF3dsnoi9ZUYUQFxD9E9AjRHL/E5W+YTfdNbqr4NFSInS
   Hy8JRzOQCWeXrT839vaB4EzklE7/zz/5/GRYpEHbACF1s9Ley89gmRmpq
   Mfipyn/nRzQjQLRXI0EIbx9blh6on5OiEOHzfAGb0qgTrMlwM/38xXDLB
   Umt/IHuAnia5hWtxEu1qYvveXizQTwNzqSCxJEI30ZQyKoIc/p85uVopg
   la10a+nhfzRU50A0EVjZnihZDpnEZayOQV7EKb0E8N2qe0i2Z3vrYbkCk
   Z+Lw9vsQx6g7RqAuHvG8JpcYOYD7GAVt2LVxrkTfHBnYUI2TxNxxcbrEt
   Q==;
X-CSE-ConnectionGUID: m0d1r1zfRwGKfpE69uBRQg==
X-CSE-MsgGUID: JHvgTBOmSguxHBp7NruCeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4744385"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4744385"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:27:38 -0800
X-CSE-ConnectionGUID: 0EEyi616QwSwYYZZX9AxwA==
X-CSE-MsgGUID: hLhFxTHXTh2jTczo7LBK6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13258352"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:27:37 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:27:35 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 03:27:35 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.27)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:27:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=go8g4Dj2nXQy4q9Y8794Mm7b6OBtZc3nhUwAtJ2IhCG3CiJh+FeecHoSR4AMrxVlTrnUsXdSXCWyPj4edDd2Y34n7Z5bFFENlEWM2w65aiztrJYdUDIJTMUuYLHThOJtR7RmjtZZ+gAEPLyNv15mPPQXiav/bhd5YRuvCNInNv8y+BlbzRJSH5lpYIS8lOHF+jnLQs6kQ+gXjk4xvWNh9sJbUv9jxEJ8hHwpv82p4ccaXIm/qKi20/7P/3zWxFOCA8YzD5Y9HKiqt3EQ07Sejis7nhBy0KQA4sFVWKqPYqvUsVhvWLHUrz5hVLczDV7ktzUaZIstETWqLNkZjFJ6RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/D+qfWDPzN2EB7bMsvwGdl6X5Gpssy6h3AzbQvDhl8U=;
 b=RQX4YRAivxh7c4gfFTe3BIywG/A2KA1bVH0CgiaijVTBvDF1XuDByzDLkHViKdGzhkwh6V46gb23/CxG9vbRVCn/YLCj0hBmxHGK1d5ceIRHpCz/leavyzwrBjSgY4xH+n1V+EdiUDn74tSE/t9kX0FJHlvaIhrqacdufO82yn/rzAgySEwUUio2lOA/P1SH4vHu6prE5BpP9Oyfu0HabcyYvWX/QK6qgx0Df4PAeE144G+wknFK/pw5v9VQ/WdBEJytVJQNTHFJsQBdxWlH7yyYGRZywr5MTr3fxKhcrMZsc+yxQ9aL625FAUObmaTaDWX9otgBql/pUJXKb/JEMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by LVWPR11MB9884.namprd11.prod.outlook.com
 (2603:10b6:408:3c2::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:27:28 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 11:27:27 +0000
Message-ID: <c21666b8-b685-4e78-9208-3e4fee602b0f@intel.com>
Date: Mon, 30 Nov 2026 16:57:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 05/10] drm/xe/hwmon: Expose pwm[1-3]_enable
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261128055923.3316956-1-karthik.poosa@intel.com>
 <20261128055923.3316956-6-karthik.poosa@intel.com>
 <sashiko-outbox-238488@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-238488@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0054.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d3::19) To FT1PR11MB960200.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|LVWPR11MB9884:EE_
X-MS-Office365-Filtering-Correlation-Id: f3a564e2-699d-465b-b0fb-08df4ed4e9ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: YllpNPUj6yv1JHGwy+fOyQehX9X3/1VWMUxNK2aByuI3dASuPz8nk3lDKSN6QQjSIAi/FVso5tlgxmGpYVoiDy3u/wRf9jZjZXORhe0L09j5JkhwXRy5GINn2LadtgCleoakGGNidIkNVyANscQfjFknMfvcsVuMdfdjbV4lgeTMpRhOZeELxIn9zcGlkGfU5v9GdFT0mMkeiJRyiSnFGUNa2MBlK2Rkji/GKJ4GmdotMZC+TpY24nlbDD1SdiksRclyM8g8LO9BiWzcN20gxhB1HrOtZyEezUksyxTDz2O6txL2CEH+pfJBB7cMmrPv9Ul7AsCbVTa7lbA+aJaoc+WEmgevllWl5FR+Tqrf1v98jbo+YdNJjxO0x28zHw5LIY1MnuigFcscV00u9Hr6KiKKve4gWSkU0+xwRs0E0CtbLEMqVi3uJzkmujis8DFzB4VFIYC8unGICl78I2xFoHuM2zTATQ5Ctk5KkTDEBLhpnmT7blXjoR97R4aUhPj1OjMWnPwkhrMg27LQEuhqc/LkIjt9zanJyxU9M3k9ZczulnhTY9YdfyJWswax6Ny3RfuGNn1+gmb1nZMHLzP/G448nv2v90Em1bG/iK4JMQMrBfCPpog07uOHGQ+g1oMwXNcXR5gtxSzw+Xv9JSekIBN60Ep1JorQpkieNoi58O4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR11MB960200.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dU5ET0pYVFlSYnRyQWIreDQ4MW5ZRDZlc3doK04vc3Bpc1dYNlhEQVJYRUJF?=
 =?utf-8?B?RHdLNStwQVVHWDB3djMyS1VST0IwRVEwTzBBdTZrZUlkaVFLRGJuWWdzVXAy?=
 =?utf-8?B?Z2dmdWpOcm4zUzkwNXQwb25uWVU1Vk9UUlRqNFlNRExkeVRWS0VuREtnMy9Z?=
 =?utf-8?B?emFwcE0vdGt6NHR1Ukwvb3V5RmRlWU5HTmVyMStsTS9qempyVWg0bTdsOW0w?=
 =?utf-8?B?WWFrYnQyUzFRU1IvMGp3all2ZlZzdlFvdmc1RmhqRWd1ckt0a2V4KzZtNWNo?=
 =?utf-8?B?VVlMcGNWa1lzUkQ5NHJmSWFUSGhEdHRnNnZqQkl5a215SkV3bWNCcTVINE1S?=
 =?utf-8?B?V3dNMjhtTUpIQ0NDTVdxOVYwY1ZzeE5PN2lDYmErVCtFQitoWHV1V21NclIx?=
 =?utf-8?B?emFmbWJxOUxvbU5CLzU0V21Ub1dyZENhTEF4TkZoNk1iMHAvaU4wM25ydU0w?=
 =?utf-8?B?MTNFWFMvWFpkVS9vcWVBTVd2REVkL2EyYUtybFdnL0N1OXBZdkd6VmpsUTBo?=
 =?utf-8?B?Z3pNWVlDUkw4MGQvMU1zcXZCMmdvSFJwOEJ0ODdMNkN1VjdvSlgrWUtERGRF?=
 =?utf-8?B?SU1xOWRieXREeGhWdWdFVXV4OUVrZnBRVzhTd0hRbklBdmt3Y3VDVUZjdUY0?=
 =?utf-8?B?S0M0aDRYSXNQczhLNmszay9xSXU4V2UzQ0p4K200ZWVMMU44QnZiWWxIUXVS?=
 =?utf-8?B?TkNEOTQwQ1RIMldhM1htaGFPbEJOYkZmZE5vUUhHYjhGVCtNK25RSDNyZE9V?=
 =?utf-8?B?cEFvTGJrTktIVms4WlVldG5tS3F2S3RwVWJaZ29CZk0wOFdaUWQvWldMUFdV?=
 =?utf-8?B?elJ1ZDFQN01YeDE2cWJ5NEpiblJkQWR2RGtod3dzY3o0eUsxRUswcWoyYnFM?=
 =?utf-8?B?UlBwM3ZJczJXdFV1cVJKUUZHMGt6M1BNVHRZS3RrV0xLWkZWVWVPSnV4ZUdL?=
 =?utf-8?B?c2V3ZG05MXR1dHJqUElTU0FKRnd5Sjk3UVlWUUxSMEdjRlFCZktyZUdGaHZW?=
 =?utf-8?B?bFZob00xRjlQbSt0ODRuN1p2YytQRW11TVJKT0JJZHJIOU1IYTg5YmVldHNP?=
 =?utf-8?B?blRCV052VDBMQVpZbU1VQjFDUDlvcW9RNCtwdU9GK0l4M1JZTlJad1ZEallE?=
 =?utf-8?B?eU1BMmI5eVI1QTd0M2FEdHV6ZVllZ0tLVHAvS0tjc1l3amlMcEplRFBoK1JZ?=
 =?utf-8?B?WnM0c0RwcDJqem4rcnBnWkg5QnJoZ0kxOWdpcExWRFFzMUJManRJT0wzY0Iz?=
 =?utf-8?B?aklHeS9aZFFjNDdVaWtIVXZSOGtCdkEwc0RHeFVVeVl2M3psRmFmR2lFNU5n?=
 =?utf-8?B?Z0tMMFoxcEhLTFUvSEZ6S2dMdVBZbGFnUzJTNmlqZDRTNUh6bGYwZzBvb0ZV?=
 =?utf-8?B?ZVhlWCtZZDlyV24xczUyaHJXQi9YWGpDdlJGMDZMR2RjYndPQjVmUzJlbG4r?=
 =?utf-8?B?U3FNYmtEZ0pmLzR3ZmFoNFpRY2hpRlVHV2drTTI0OE1xWHUxWDMydTZEY1dG?=
 =?utf-8?B?amlUT0V2QzVzSlVnREVhL280eHZhZEhJdEU5SmNrYjRNYXR1emNSSzc3QWRJ?=
 =?utf-8?B?TVJ3WS9HL0F5SE02ZHJ1aWlpNmFWTDBYWkxoUVNnT2VEMWtHTndLbWRsczRy?=
 =?utf-8?B?OG1CV0QwN1dkbUFvQU8xbUpkL05Zak5FdDRYYzUvVkJPb1dYNm8zQ3ova1g1?=
 =?utf-8?B?Qkc3Wm9QZEJadjdKLzZyZ0Mwbk9FTkNKYzYrdXpRdGpVOHpmdUpHc1hMc3ZU?=
 =?utf-8?B?ZWxCZnZHQk8zTnBqTGJzMDMrYTl0QjlQSXRHRkxwZzN5QzlBL21Gck1UNXg2?=
 =?utf-8?B?TndiYzVPS2xINTJBL21tLzJrZllwRHI4cXpkbVBqQ0NUbTVtVEFma2ttMlFi?=
 =?utf-8?B?Wko4TGFMaFg4K2kvQUY2UWRkWWU3RXRqSnJocjg3aGczcnNTeFhoaGhxK3Zn?=
 =?utf-8?B?VjYwckdzd3FyZXh6MHRiaGxpSmpEaXJ3c21SbFMraEZkUEtYeTlhcmtqNk9V?=
 =?utf-8?B?cjBPYkp2L3g2SHd5SVlEVkgzdjJqVU9wNU40NDhUQzZRdEE1V3pzRm5LaVBJ?=
 =?utf-8?B?ZUJBcHREV0VYUXdDMVdvQVgwZjR0QkhTTW85RFNNT2J1QUZKYUZEMzRMaGFL?=
 =?utf-8?B?dVNMZXYzdG9wK3dLbFNjdGcvWEQxQk1iT3V2UU44MjZwS3A2czNjUkFIQWpy?=
 =?utf-8?B?d29zYTM2TGovL3Z2OXFzYnhqdjlsRTRyV0QvZ3N6R21FQXNwTVZDRjdEUUcz?=
 =?utf-8?B?NHJBRXJ3Z2twRW40WDQvWWhydFh4RGw0TklEMnpXcW01Y1czR21tckl0SWZk?=
 =?utf-8?B?OFdqWE1GQ3pyYWNLYmlkMjZLZTJyK3hMU1ZNTFFOZTJkbkxqcXNTQT09?=
X-Exchange-RoutingPolicyChecked: XnsjpQzRMzP7/450huOj1NldlhgsqypQ0i1TLfVtpp+7PnnnbIPHWDcmj1oULnNqd8b17JemqD2ygHphC4/LYld9uEqbbZCrYo0VdIwqFLPrer1xoysVPoOQKnWLT2TbRJWyM8uvVW3pudVX2+cGRsZWISSsvCCu8rO38DVcqxxll6MNPnkcrXQRzrL66C8Oh+uNPTnrgXY1IC3PCIA6XAG5ndkc9bQJZpyh9jdpnlQD1rE/FmqjyYtnXyDqZeV9aWXe+i8D1z1YOPtscxvebxGnYU5NNx6Fkb2UenkFhzM12kwWyrBTnokFkW1MxGBIHq0G7SxWg8kmhwdjsOoS9g==
X-MS-Exchange-CrossTenant-Network-Message-Id: f3a564e2-699d-465b-b0fb-08df4ed4e9ef
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:27:27.7876
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0aFAx3W+Ut+QhvgVi7UTkNFZx/8K7/dL8YegRqKJlmzLqOgEh1pk6HSFDSr80gldIQiWdrPYpeULIROukrIBGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVWPR11MB9884
X-OriginatorOrg: intel.com


On 28-11-2026 11:43, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/xe/hwmon: wrong pwm readback in xe_hwmon_pwm_read() for
>    non-stock modes
> - [Medium] drm/xe/hwmon: xe_hwmon_set_user_fan_pwm() clobbers user table
>    in mode 0
> - [Low] drm/xe/hwmon: missing point count check in
>    xe_hwmon_fan_set_auto()
> --
>
> commit 562936f0b505f7da573995f262799f779e7aab25
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/hwmon: Expose pwm[1-3]_enable
>
> This commit exposes the pwm[1-3]_enable hwmon sysfs attributes to select
> between full-speed, manual user-table, and automatic firmware fan control
> modes, and documents them in the Xe hwmon ABI.
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 78ef926feffcb..b6214ef933165 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> [ ... ]
>
>> @@ -1209,9 +1230,88 @@ static int xe_hwmon_fan_set_auto(struct xe_hwmon *hwmon, u8 fan)
>>   			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_WRITE_NUM_FAN_CONTROL_POINTS, fan),
>>   			     0);
>>   	if (ret)
>> -		return ret;
>> +		goto fail;
>>   
>>   	fi->fan_table[USER_FAN_TABLE].point_count = 0;
>> +	fi->pwm_enable_mode = XE_FAN_PWM_AUTO_STOCK_TABLE;
>> +	fi->is_full_speed = false;
>> +	return 0;
> [Severity: Low]
> Should xe_hwmon_fan_set_auto() call xe_hwmon_get_fan_point_count() to verify
> that firmware cleared the user point count to 0 before marking
> XE_FAN_PWM_AUTO_STOCK_TABLE active?  The v5 changelog notes that user point
> counts are verified after auto-mode writes as well as table activation, and
> both xe_hwmon_activate_user_fan_table() and xe_hwmon_set_user_fan_pwm() do
> this check.
>
> [ ... ]

Changed will be updated, I've initally added then removed as

it was not necessary, A successful return of setting user point to 0 is 
enough.

>
>> @@ -2054,12 +2168,20 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
>>   		return -EOPNOTSUPP;
>>   	}
>>   
>> -	xe_dbg(hwmon->xe, "fan %d PMT active PWM value: %u\n", channel, pwm);
>> +	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
>>   
>>   	*val = pwm;
>>   	return 0;
>>   }
>>   
>> +static enum fan_table_type xe_hwmon_get_active_fan_table(struct xe_hwmon *hwmon, u8 fan)
>> +{
>> +	if (hwmon->fi[fan].pwm_enable_mode == XE_FAN_PWM_AUTO_STOCK_TABLE)
>> +		return STOCK_FAN_TABLE;
>> +	else
>> +		return USER_FAN_TABLE;
>> +}
>> +
>>   static int
>>   xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>>   {
>> @@ -2074,8 +2196,9 @@ xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>>   	switch (attr) {
>>   	case hwmon_pwm_input:
>>   		/* If the user fan table is not populated, get active stock pwm */
>> -		if (!fi->fan_table[USER_FAN_TABLE].point_count) {
>> -			xe_dbg(hwmon->xe, "user fan table not active for fan %d\n", channel);
>> +		if (xe_hwmon_get_active_fan_table(hwmon, channel) == STOCK_FAN_TABLE) {
>> +			xe_dbg(hwmon->xe, "getting active pwm for fan %d from stock table\n",
>> +			       channel);
>>   			switch (hwmon->xe->info.platform) {
>>   			case XE_BATTLEMAGE:
>>   				ret = xe_hwmon_get_pwm_from_pmt(hwmon, channel, &pwm);
>> @@ -2084,13 +2207,18 @@ xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>>   				ret = xe_hwmon_get_stock_table_pwm(hwmon, channel, &pwm);
>>   				break;
>>   			}
>> -			if (ret)
>> +			if (ret) {
>> +				xe_err(hwmon->xe, "failed to get active pwm for fan %d, ret=%d\n",
>> +				       channel, ret);
>>   				goto unlock;
>> +			}
>>   		} else {
>>   			/*
>>   			 * pwmN writes set every user-table point to the same speed,
>>   			 * so the first point gives the cached manual PWM percentage.
>>   			 */
>> +			xe_dbg(hwmon->xe, "getting active pwm for fan %d from user table cache\n",
>> +			       channel);
>>   			pwm = fi->fan_table[USER_FAN_TABLE].fcp[0].speed;
>>   		}
> [Severity: Medium]
> Can reading hwmon_pwm_input return the wrong PWM duty value when
> pwm_enable_mode is not XE_FAN_PWM_AUTO_STOCK_TABLE?
>
> When pwm[1-3]_enable is switched from 2 to 1 before any flat write to
> pwm[1-3], xe_hwmon_activate_user_fan_table() populates USER_FAN_TABLE from
> STOCK_FAN_TABLE with a multi-point temperature curve.  In that state the
> points in USER_FAN_TABLE do not share a single speed, so reading
> fi->fan_table[USER_FAN_TABLE].fcp[0].speed always reports the lowest
> temperature breakpoint speed instead of reading PMT on Battlemage or
> interpolating the active table against package temperature.
okay, we can return active pwm, that fan curve is not flat.
>
> In addition, xe_hwmon_get_active_fan_table() returns USER_FAN_TABLE when
> fi->pwm_enable_mode is XE_FAN_PWM_UNINITIALIZED.  If a mode transition and
> its xe_hwmon_fan_set_auto() fallback fail after clearing
> fi->fan_table[USER_FAN_TABLE].point_count to 0, reading pwm[1-3] returns
> stale or zero fcp[0].speed instead of -ENODATA.
>
> [ ... ]
okay, XE_FAN_PWM_UNINITIALIZED state shall be added.
>> @@ -2125,7 +2263,48 @@ xe_hwmon_pwm_write(struct xe_hwmon *hwmon, u32 attr, int channel, long val)
>>   			ret = -EINVAL;
>>   			break;
>>   		}
>> -		ret = xe_hwmon_set_user_fan_pwm(hwmon, channel, (u8)val);
>> +		ret = xe_hwmon_set_user_fan_pwm(hwmon, channel, (u8)val, false);
>> +		break;
>> +	case hwmon_pwm_enable:
>> +		if (val == XE_FAN_PWM_FULL_SPEED) {
>> +			ret = xe_hwmon_set_user_fan_pwm(hwmon, channel, U8_MAX, true);
>> +			if (ret) {
>> +				xe_warn(hwmon->xe,
>> +					"full speed enable for fan %d failed, ret=%d\n",
>> +					channel, ret);
>> +				break;
>> +			}
>> +		} else if (val == XE_FAN_PWM_MANUAL_USER_TABLE) {
>> +			enum fan_table_type source = fi->fan_table[USER_FAN_TABLE].point_count ?
>> +				USER_FAN_TABLE : STOCK_FAN_TABLE;
>> +
>> +			/*
>> +			 * Manual fan speed control using user fan table.
>> +			 * If user fan table is not programmed, it would be initialized with
>> +			 * clamped stock points which allows manual control with some
>> +			 * default points.
>> +			 */
>> +			ret = xe_hwmon_activate_user_fan_table(hwmon, channel, false, source);
> [Severity: Medium]
> Does setting pwm[1-3]_enable to 0 (XE_FAN_PWM_FULL_SPEED) overwrite
> fi->fan_table[USER_FAN_TABLE] and leave the fan pinned at 100% when
> subsequently switching to mode 1 (XE_FAN_PWM_MANUAL_USER_TABLE)?
yes, after switching to mode 1, user is expected to set the fan curve 
through fixed pwm ie. using pwmF or through fan curve points ie. 
pwmF_auto_pointX_temp or pwmF_auto_pointX_pwm
> Calling xe_hwmon_set_user_fan_pwm(hwmon, channel, U8_MAX, true) replaces
> fi->fan_table[USER_FAN_TABLE].fcp[0..1] with 100% speed points and sets
> fi->fan_table[USER_FAN_TABLE].point_count to MIN_FAN_CONTROL_POINTS.  When
> userspace later writes 1 to pwm[1-3]_enable, point_count is non-zero, so
> source becomes USER_FAN_TABLE instead of STOCK_FAN_TABLE (or any previously
> configured user table) and xe_hwmon_activate_user_fan_table() re-applies the
> 100% full-speed table.
yes. Xe is not storing the table between the pwm1_enable mode switches.
It shall be done by the UMD above it.
