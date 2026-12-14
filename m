Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230404;
	b=jRSizCZKET22yp/acRhvoPKzNgSHPS3xaBXO6kUo4HOuIzyZZIKAP/bdNnypkiO5UaGU
	 77z+DlqtxfrxaNyz4ZsVdbqLpSFu06OgLNrnqeQPDT9baqmiBCiCvEbe2Fc03dcdiPlxT
	 puO+tNQhze/epa6Gxmd1Ul3xRGhX794/Yf6u1PqxW8II4o1IVpYNyclAzyHdoQ6eC/OyV
	 Qr6O71+YzWTZ00dDfGbyYr0vC75sOjgXvjdelLdUszV24v5yJmSfP4GbTyO/mn5PtSbNX
	 kZTCYcJ8ccHPOcVc9xuIXWM1wAoDuJMSYoKMjC6KhPnu8wbCkVMNr1zYRbGfSy1nAsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230404;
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
	bh=qXMdStzlm/aXQj5mZTkoE/ITirNtlITIjwAIUKulQnA=;
	b=SK8XVi5J8UZbkQK9lJAqeI5CL+evZZTttNSah+1+aV6T4w3LtU3mDPLtQ7zlftCVGgnv
	 EIi/eUMsFkiIaDL4gzpZSqf1IMNlZmWrvxlW7uXkWqlk5AzYu5n+5mLs+AUKhTGrkDnGH
	 I1YCrvBxbjNPkOTH8T3w6LPx+QoI5oQVDPvmJzc3h9ZwPO2YdD3u0Prdl+GN7nAOn9M7d
	 8TiVNiw1a1+k23X0sgwiw9S0t974D05PQCRsTzWIRPCAB9TKPVjXzNUJ1717W6gYtGPTg
	 sk9jxb29Sigli/2XaCUKhGyyM12q7ZYnoR8e2EXHKU6wKua1+Qf617YLjk/FiQhCXsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jqvbg++f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0E7606A331
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 06:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0E7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jqvbg++f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797230401; x=1828766401;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=qXMdStzlm/aXQj5mZTkoE/ITirNtlITIjwAIUKulQnA=;
  b=jqvbg++fFpXCH8XUlQmtJ4rrLfbpdzXchXC99f47CrPK34mGasFI4G6c
   GtCXxXhrdRLyhZdhCBplGNvhYCbFutc4lehh7FWnNUzuQmydEwDxEWSR/
   D5LWzoCx5S9LxmX+pwzJ3UJ7k5dazabu4Wmj4ykFZHzZAAyvyufxtdIsp
   dInGvKpktMOvnOKZE9KJx5TcE0zDVStqRUElVdMFkIUWNG2TJUUi1iKWD
   D5mMj6BBTYYuRteZdaq9rI/l+Iy/lSC54vqCkrgbzw34YBYqlOeiY08QN
   /L7Zgvmj9R92pAbFwohBu4OhGq0LOSrm2seCY7AK3MoWF5OnligGdgbA5
   g==;
X-CSE-ConnectionGUID: 9tcUXB/XTkSP5vRztVCUvw==
X-CSE-MsgGUID: J1GY8ZigSJqmgXYLBXUp9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6190015"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6190015"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 22:40:01 -0800
X-CSE-ConnectionGUID: YXYEuv++QKKH1Ldbsas+JA==
X-CSE-MsgGUID: V2zkDKlkR2S67/mzrJTwRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17132041"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 22:40:00 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 22:40:00 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 22:40:00 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.44) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:39:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QLb5Zo7qw1AD5tshFeuPUHtnBTB0znBP4jhD/mE178sR8kROyhNNwZDLFBoe//S49+lh63BZT4wD+B6J+0ZeIle8bkrA15u6be20srrR/hJ66s1EpELwvIP9fH3zpsixBqynZUYCBijJHER1z9aXzoDI7kWv/EwlMt1zJUzdyMwy9WbLNt/8jBpLzyrJGyACk3JHUeR+M1kjg/H9HThh18V2G3/ajh1MndO8uYn7FI8wdN8EtIA34KoH8/RM7g2PP1aXwB/OPoBJDVOIf+SfjHBWNcrdKnKvsGqqABQx/OvNwR9xjPcj9yilYRs8BNBW4wt9i9abMlxi4LL8A+I3EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qXMdStzlm/aXQj5mZTkoE/ITirNtlITIjwAIUKulQnA=;
 b=bSnuNoh0sqMnEtNb6/gM8yPf9OHgvLYNNlHowEFNvfGu/fadCa7lPDRiwX3tfTso79VT+XCIkGT3vKwAts8trn+GIXK0UzozmXlYVooQvPfsZmnsWZfz5CMP671hD/UqIAxFQ0jUlf3tQD8sl+SvH1S8M4nvbatXi0owH9OYeC9A05a99wOCNdESWpjfM2/mA20Vq6kaWovZDb1tnJcFeV561mESV32Xf14f31msxza6+BZ3a4B/OE3l+52b6TKI70jPxwsQB7R2wkV6g/gdMAC22xVshE2/uSglBwuG9r3KsblPaj7X0AqMH0ctSiQK9WENCn9r5gnDTKl/38eZPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28) by PH3PPF3DE9570BE.namprd11.prod.outlook.com
 (2603:10b6:518:1::d18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 14 Dec
 2026 06:39:54 +0000
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9]) by PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9%8]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:39:54 +0000
Message-ID: <a8c971fa-ec3b-40ea-8879-abe9c59592d5@intel.com>
Date: Mon, 14 Dec 2026 12:09:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/6] drm/xe: Add a Kconfig default preempt timeout for
 compute engines
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-14-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-261128@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-261128@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0012.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::7) To PH3PPF67C992ECC.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH3PPF67C992ECC:EE_|PH3PPF3DE9570BE:EE_
X-MS-Office365-Filtering-Correlation-Id: 177e06a1-a6e4-4932-86df-08df59ad0fbb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|4143699003|5023799004|11063799006|6133799003|261021121427099003|261021123027099003|261009223027099003|261022075727099003|261022105027099003|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: PI1PiiGM+zXhtAxSBDdZ4s1s2iZhGMg9uk0CilWsgjApfTXuMi8whs4Uc29/z75DRq+4G7nQjY60v5m2Ovd1tJBJ/wHAXuyIJCerXmxeeXG0haSlTXZWhHjZl/jr0VCMcBabgIbnJG8Gt5i7n5pdEDicM9SECpW6AGaAy9HjKsznt1HCWTH8P/Wx6PMq3+6vuMlPo3PMiANDlcH45ZA8rHSzZ7S9inargUbs0a0ALzQdU/jDumU30OTCbKn3lBkfSHSGTQ1DUlmt0oEFFQ7Z8kjm3nW8vMdHlqGkRpGMdikTTrlStnlkhk75DBLjdNEQmwrVy0Xvk6secxwg7eakSLbj9y6R1WJuHhy2J4wBibdQ/pWT9jBic0vJhRf0JQ/KYulW9L40PX6bDxpoeGoBs4gFHi5VmKVmv2wyZVMGlcgPni6I0Rr3TpJvoSJ2y8SPY1yZYPrtTXM0Eid9ItDpKiR2VgP5/p12tsmxTpzoLbiKqUjwBF4x1jd17emB/iLS4v3e4h2o/HbkOsJwTh15pKWGjODMKx+722ixfRjJYOIpn2ECiZmdDmlYiSOVz/rngbZCnR6OQxCby1X5IpAS1nSy3EW0teGBq0q2VX/JS7gGOJnr9YRXoz8ppUwvnFRRHT1GIR2zzaGgzqRjsIq9du8eWPTiRThzKegjl/vapME=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF67C992ECC.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(4143699003)(5023799004)(11063799006)(6133799003)(261021121427099003)(261021123027099003)(261009223027099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QTBvTkp1ZU13Z1l0aFlQY3lMNktnOEp4ZlN6NnRWREF6SW5IbDkyK3h6T1F2?=
 =?utf-8?B?UE8vTnJWWTBPR3NEdk8yVXNDb3E2VGNZYzQzeFJBSFdETmVKQlZPcWJBMEhr?=
 =?utf-8?B?Ly9vYmtweTB2WnU1VlJvbW5yaDBkZWZXaTh5eW0zUGJKd1YwaFVFeVQzNTkx?=
 =?utf-8?B?ZGRGaHFnbzRJVEY2UWVBV092NEpTVHZ3R2UzN1pqTElKakJHdG9WWWI4RUlj?=
 =?utf-8?B?WXRaalNQTEk5dkZQVkhlR2l1bjFFay9jbEpxcHhzT2R2NWhwSEtqTWV4Rjhv?=
 =?utf-8?B?S2ZsZWZIa25TT3czTWpEeDdibHlwQVRTdUtJSVgrSHNoS2F6Y0NBci9IVTZU?=
 =?utf-8?B?OFdjeTdQbWhzZ292UXlLNlBUNlE4aXZRS1gwT0haMEdXNHBGL0xHTDUvUHhR?=
 =?utf-8?B?Zm5tY21qZytkaEY1Rk0rWkFlaXNVeHhxWERDNEpaOEs3K3Vzd3R4WWIxZUk4?=
 =?utf-8?B?RGdCbjRIYnUvSlh2V0NUWUhOMnVuKzA0czZ6ZGVxdnlUcExITk4zU3Z1Z29P?=
 =?utf-8?B?MFg3Q1RGZEYxUlFVVHUyTTFQTHJpT2FML2pJa2V0RXUyTk9pdXh0eEgwOVB3?=
 =?utf-8?B?UWx6WmFwa2NZMFVtZlplRFQzb3JzTTk2bWRuaGJpbGRWL0tCMU9vdG8zU051?=
 =?utf-8?B?eWtuaEZGQm5GZjZpRjVsT1VuMHkyTXRLL2YwNnkyUmRyZ2xhWGJ1dUNSczRH?=
 =?utf-8?B?RSt1Yk02SGh0MGVGTnlENmc3MFdkMUZVa1FidUFJQS9jRmF2dnhaenh2QW91?=
 =?utf-8?B?RXNOS2Z5T1lLa1JBUkhFekZuODY4SzY1N053K3IrM0dNT0taUXMvYTh0LzR2?=
 =?utf-8?B?SEtValNWcnNXSk80c0FadE0rZ3Bid3RZeHc4TitxTjJsQldJNnduamp1MElW?=
 =?utf-8?B?am8xdXZySThrNGhTbENjNzNnZzhwUGw3QytLSjBoR2FzUHo1RGZjcjZ6REZv?=
 =?utf-8?B?QUFDYUtRVzExaVMvVDFGaEtEeVloNVNSL3I0WHlrT3dDMzVKcERkblc4c3Zv?=
 =?utf-8?B?TUk1NTF3NmFVanZtTCt0Y3lRYjNRdFFOeWdUSDliUTYyZ2svVmNybGJGZGsr?=
 =?utf-8?B?NytCdmE3UkE0K0g1WXVtUXF6V3ZmYnVGN2owUGJkc0s2SXBjYkxzODdQSGk4?=
 =?utf-8?B?MlNFak84cVlJSGl4NHI4YksvQ3RYenJjdGM4cWtvbTFKeWpkVXBVSUhFTWh1?=
 =?utf-8?B?RzNRUXRsR014MlFHWWEreTRLVGxJTWMxNEt1dWtpYzk2dHZNVGttME9KTFpW?=
 =?utf-8?B?T1VQRUM5cllQNUt5ZExzblJtSFRadWRsRWFtMWsxelVUVXovMVVITjBacFND?=
 =?utf-8?B?dmlFVzEvdkIxd0N5WmdHZWhlc1o2dHVjU1Bubk5xNFhrSzIyQW9OWkNOSGtv?=
 =?utf-8?B?Rm5xY3VXeUFyemp3bVAycUx0U2NNaVNHQitiK0U5cWt3NHA4MTkwWHJCQjM4?=
 =?utf-8?B?bXUrd0xTa3BNdU9UMC8rcWNCSU94aUMvbFNZbjFvWXFWcVlPRHYrMVJoNzhp?=
 =?utf-8?B?ZVpUQWVkcFJUZ2lZMWZKYS9yTXFLeGZuWnM3MkZ1NXVDWHhZY3IyQVo1NHNE?=
 =?utf-8?B?eW5pUE9YRDJqYm5LZTU0UldJRHY0UDNjd3BqWEYwZkZSN1cxSUJhellldFpD?=
 =?utf-8?B?a2ZLKzNtc0RVWUsyL0IvSUtCaVN2ZENQSklZSHM5RCtEY2NMR0FzRjZZSzh2?=
 =?utf-8?B?U1dzcVorUi9lTEh5c1JxbDFDeFR1cVlrQnJkRXdBcGtCL0tCQjkyUEg3NWxj?=
 =?utf-8?B?c01QSDJtcllMeTliaU16cmNqS0RGUENZcHR0R0x6UStzZXZFVXoyMEVoSXlZ?=
 =?utf-8?B?dGJ5WlpRRWRoOEVhZlBNdE12d1pkQ21DaUZNWWVRR0xjNnkvTjZDcVQwMEtp?=
 =?utf-8?B?cmNuRDR6UTMwNGVWM3J5eHBUK1FXdEdaTzZXZnhFRFpXbzllZW81QzBUTGpK?=
 =?utf-8?B?bDNKUTJLYWIySEtEQllIU3VOQlNLUi8vRVUzckpIOU50b3ZJd1BCUGNPTkd0?=
 =?utf-8?B?Qy91NThDYWZGdmlJdDQwNWlnSTNleWRobXFuazcxNnZCaC9aK25qTTl1ci9m?=
 =?utf-8?B?ZWZ0cGl5WFZpd0Y1cTdVL0c5bHYyc1FUM2VseWZLWUZXMHRCZnJSWmZkSkN4?=
 =?utf-8?B?dWJQTStqa2gydks3MUVhZm1sQ0xnUVBnN0M1K0UxeTR3RWJZTG9pbkFLVU1D?=
 =?utf-8?B?b0o1MWo4blh2SnNJOG9xWGlKeUpaaTlQcTRLMHlVbFhacDBJTURDWmRETTdv?=
 =?utf-8?B?K2xzN1Z0WDFOSWZIOER3d3VNczc0OW9SRjR0N1RFV1hmSUR4ZnY0V2FnQm00?=
 =?utf-8?B?OXZBeFdQTURaTTVSKzQxdzNna1MvM2J5S0trMmtBcWRqWWtqZi90WG1sMjJk?=
 =?utf-8?Q?+ARxNSc/32l7GHmI=3D?=
X-Exchange-RoutingPolicyChecked: foY8pdb/uq0LBXrurs22KgMt1bMVnQ4C9LeG1C8cY2QWEzYZLQeu9z+W4LWaa/3LVY5Xxofys4f1RVz5rsoeSk3ODK0NCCSjoxv8gFfFAQYQck5/EfX6snUIBdCoviVaVf94kQXqZMgOxr8Hrrn9RZqChJ7SuVgfYzNLSneuyzQieL9QZc8l9pQ22cf6ZIWzph4WDdVvns8B1XvqlC6V5n9jY6+KlqWJIK1ktZNQb13m+MFooPoOM3cOiO0ZFEdmMIqn/j1Yra+UBxOaKGPjMcZcc3rmVoEGTO2gSnwZjADYcxrG9xZTRfM+xINM/ExPhjs+snPXDjerJ4FhYpYREA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 177e06a1-a6e4-4932-86df-08df59ad0fbb
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF67C992ECC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:39:53.9412
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jtRMIwZ5quI/Sf6YLKfsgF4lVu6UuDeJRt1mBSyEjHreOjBQ4nkjXyK2nmJ8etybtfckqAnVqJRPSdaJhsGdYdTiDelVtKDXDTmELXBDvVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF3DE9570BE
X-OriginatorOrg: intel.com



On 10-12-2026 18:46, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/xe: default 7.5s CCS preempt timeout inflates RCS TDR
>   hold-off
> - [Low] drm/xe: docs omit 5000 ms floor for compute job_timeout_ms
> - [Low] drm/xe: 32-bit signed overflow in hw_engine_init_early() timeout
>   calc
> --
>
> commit c792ce4c6c941ad2a1b90cfa46a5b925c968f99c
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
> drm/xe: Add a Kconfig default preempt timeout for compute engines
>
> This commit adds CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS (defaulting to 7.5s)
> and uses it as the initial preempt timeout for compute engines, and for
> render engines on GTs without compute engines, along with a derived
> default job timeout.
>
>> diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
>> index dd3985e502b8a..acb10f80c6081 100644
>> --- a/drivers/gpu/drm/xe/Kconfig.profile
>> +++ b/drivers/gpu/drm/xe/Kconfig.profile
> [ ... ]
>
>> @@ -52,6 +53,25 @@ config DRM_XE_PREEMPT_TIMEOUT
>>  
>>  	  The range userspace may write via sysfs is bounded by
>>  	  DRM_XE_PREEMPT_TIMEOUT_MIN and DRM_XE_PREEMPT_TIMEOUT_MAX.
>> +config DRM_XE_PREEMPT_TIMEOUT_CCS
>> +	int "Default preempt timeout for compute engines (us, jiffy granularity)"
>> +	default 7500000 # microseconds
>> +	range DRM_XE_PREEMPT_TIMEOUT_MIN DRM_XE_PREEMPT_TIMEOUT_MAX
>> +	help
>> +	  Initial preemption timeout (in microseconds) for the compute engine
>> +	  class, and for the render engine class on GTs without compute
>> +	  engines, used instead of DRM_XE_PREEMPT_TIMEOUT.
>> +
>> +	  Compute contexts using thread-group preemption can only be
>> +	  preempted once the dispatched thread groups complete, so a short
>> +	  timeout resets well behaved compute work under concurrency.
>> +
>> +	  The default job timeout of these engine classes is this value plus
>> +	  1s, capped at DRM_XE_JOB_TIMEOUT_MAX.
> [Severity: Low]
> Does this help text (and the commit message) omit the 5000 ms floor
> enforced in hw_engine_init_early()?  When DRM_XE_PREEMPT_TIMEOUT_CCS is
> set to 4000000 us or less, the initial job_timeout_ms stays at 5000 ms
> rather than the preempt timeout plus 1s.
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
>> index 7f304b9fe0e1c..4ac844e9658f1 100644
>> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
>> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> [ ... ]
>
>> @@ -545,14 +546,26 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
>>  	hwe->engine_id = id;
>>  
>>  	hwe->eclass = &gt->eclass[hwe->class];
>> +	/* Without CCS, compute workloads run on RCS */
>> +	compute = hwe->class == XE_ENGINE_CLASS_COMPUTE ||
>> +		  (hwe->class == XE_ENGINE_CLASS_RENDER && !CCS_INSTANCES(gt));
>>  	if (!hwe->eclass->sched_props.job_timeout_ms) {
>> -		hwe->eclass->sched_props.job_timeout_ms = 5 * 1000;
>> +		/* A compute job may wait out another context's preempt timeout before running */
>> +		hwe->eclass->sched_props.job_timeout_ms =
>> +			compute ?
>> +			min_t(u32, XE_HW_ENGINE_JOB_TIMEOUT_MAX,
>> +			      max_t(u32, 5 * 1000,
>> +				    DIV_ROUND_UP(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC) +
>> +				    XE_PREEMPT_TIMEOUT_MARGIN_MS)) :
>> +			5 * 1000;
> [Severity: Low]
> Can DIV_ROUND_UP(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC)
> overflow signed 32-bit long on 32-bit builds?


Only with a Kconfig value close to INT_MAX, but it costs nothing to
avoid. Will switch to DIV_ROUND_UP_ULL() in the next revision.

>
> USEC_PER_MSEC is 1000L and DRM_XE_PREEMPT_TIMEOUT_MAX has no upper range
> bound in Kconfig.profile.  If DRM_XE_PREEMPT_TIMEOUT_CCS is configured
> within 998 of INT_MAX, adding 1000L - 1 overflows at compile time,
> breaking CONFIG_WERROR builds or wrapping to a negative value that
> saturates job_timeout_ms to XE_HW_ENGINE_JOB_TIMEOUT_MAX.  Using
> DIV_ROUND_UP_ULL() avoids the overflow.
>
>>  		hwe->eclass->sched_props.job_timeout_min = XE_HW_ENGINE_JOB_TIMEOUT_MIN;
>>  		hwe->eclass->sched_props.job_timeout_max = XE_HW_ENGINE_JOB_TIMEOUT_MAX;
>>  		hwe->eclass->sched_props.timeslice_us = 1 * 1000;
>>  		hwe->eclass->sched_props.timeslice_min = XE_HW_ENGINE_TIMESLICE_MIN;
>>  		hwe->eclass->sched_props.timeslice_max = XE_HW_ENGINE_TIMESLICE_MAX;
>> -		hwe->eclass->sched_props.preempt_timeout_us = XE_HW_ENGINE_PREEMPT_TIMEOUT;
>> +		hwe->eclass->sched_props.preempt_timeout_us =
>> +			compute ? XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS :
>> +			XE_HW_ENGINE_PREEMPT_TIMEOUT;
> [Severity: Medium]
> Does raising the default CCS preempt_timeout_us to 7.5s inflate RCS TDR
> recovery latency on GTs with CCS engines, even when no compute workload
> is running?
>
> job_held_off_by_preemption() unconditionally pulls the CCS preempt
> timeout into RCS TDR checks:
>
> drivers/gpu/drm/xe/xe_guc_submit.c:job_held_off_by_preemption() {
>     ...
> 	if (q->class == XE_ENGINE_CLASS_RENDER ||
> 	    q->class == XE_ENGINE_CLASS_COMPUTE) {
> 		struct xe_hw_engine_class_intf *eclass = q->gt->eclass;
>
> 		preempt_timeout_us =
> 			max3(preempt_timeout_us,
> 			     READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_us),
> 			     READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout_us));
> 	}
>     ...
> 	return ktime_us_delta(now, job->held_off_since) <= preempt_timeout_us;
> }
>
> With RCS job_timeout_ms still at 5.0s, an unstarted RCS job hits TDR at
> 5.0s, takes XE_FORCEWAKE_ALL and captures a manual engine snapshot in
> guc_exec_queue_timedout_job(), then sees 5.0s <= 7.5s and rearms for
> another 5.0s, doubling GT reset latency from 5.0s to 10.0s.
>
> On SR-IOV VFs, a hung RCS shader that does not context-switch keeps its
> LRC ctx_timestamp stuck, so check_timeout() clears job->held_off_since
> at 5.0s and then credits only 5.0s against the 7.5s threshold at 10.0s,
> rearming a third time and delaying recovery from 10.0s to 15.0s.

It does, and it is a conscious tradeoff.

GuC may serialize RCS and CCS, so a not started RCS job can sit
behind a CCS context for up to the CCS preempt timeout. If the RCS
TDR did not account for that, a job that is only waiting would be
reported as hung and trigger a GT reset, which is the false positive
this series fixes.

You are right that if no CCS context is active, a not started RCS job
at 5s is a genuine hang and the hold-off only delays recovery. The
driver cannot reliably tell the two apart at TDR time. Checking
whether a CCS queue is currently busy races with a CCS context that
held off the RCS job for most of the window and completed just before
the TDR fired; the RCS job is then not yet scheduled and would be
reset spuriously. Tracking per-GT CCS activity over the job's wait
window would close that, but adds bookkeeping to the submit and
completion paths only to shorten recovery of an already hung job.

The extra latency is bounded, because the DRM scheduler always rearms
with sched->timeout

Admins who prefer faster recovery over compute preemption latency can
lower the CCS preempt_timeout_us via sysfs, which shrinks the
hold-off accordingly. Making the hold-off depend on actual CCS
activity, and checking the timeout before the forcewake and capture
in the TDR, can be done as follow-ups.

>

