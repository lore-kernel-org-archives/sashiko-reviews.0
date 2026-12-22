Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942426;
	b=1xrbzI6QsjZvFy924eryRBzmJMn3qd1sCgMJtHmEFZQKzOelxQqp0N2kAZ+ZHfW2nR+c
	 IFrRi0/cHV/3VF5S37yN9y/sy3xUC0vEQ8ecCwZviYLM09A+Z7GX8mFvSZxhw28Ta1aTR
	 ZAajNLYojK0E2E60i+lClvKVa/Ke6EugyMeeVXZDrG/Jq/8ba6xJORBWDILWS07Z6ABMW
	 GV2/ltqRGrHidHFdQDvqb0c6yI/s2JkkR7ipDLTXDshYhFQL95WOzkR5C/LkuXFC2jPzQ
	 fmhRUbuRO7xxS+nRpvQubkhA5KpIusMRTOsP6c9MhJHUkuiEowlpmNHtQqGHVip+BKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942426;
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
	bh=zaQQQ5ljZ7LAuBz4gkOdJXstcSXrXeG+VtUPwDnuoco=;
	b=Lw3WbdCWxXrY0JPWy3E5PhdL4xD1ZWbIPIbJ2ezcslVDDZ/udJjvkz0gyqlCacujS8Hp
	 PVrDgE1FESy5Of9eIF2ogYePzH5qAtDW7ACaa3Ktx5GWOLfZTOMWrFbsadlcjmUk4DjLd
	 8LKm1eCsZWx5XFjaYEUchLELZFN17pIyxsYRXu7SfsmQAmNyeOuu6KRvB38TgjTPiSaUa
	 zTc9MYkhmHPzDX/KWbYXP5PadisD8qkCuDiHJVvXnka7JRduIvRGwnu/8v/tQBgn7pzzf
	 29k1L5csp62wpjtM7B8e0XJ8jVAXvGEuBbO10PK52Pc+qzjCNEFHtoaN39Q6IBcDBPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nv5oYHOX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FEB606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 12:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nv5oYHOX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797942425; x=1829478425;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=zaQQQ5ljZ7LAuBz4gkOdJXstcSXrXeG+VtUPwDnuoco=;
  b=Nv5oYHOXykpsFXxEpbiNqPUlo7uOhXl4sYbA3anonqw0Y6VvLDKGOEiG
   b/z4vXpzNeV98yIRLUmKPKR/MUyjzZTVlCAAaHQiFUk0rv6ZVxWwnplBP
   Y8QJEApbFcrEArE/Id9yddNvIkGSMnGjtq+1cLK7njS6Xs07s9MTrdh2/
   Kha0DV6txgxUoegIobcRcd8u0rcBAnLUVMbn0YNHzKapwrn+GyWH5Jtma
   ENuwOX3+NrebyLzt5HoTdYnVAtwUF4yKz29nUXfgGXsKrWEtl7M70wIPy
   UBpJbtEmndjQQz2791xAE70hxrorcHo4H7MdxJtLZMdD9gZFbqquHfRUi
   Q==;
X-CSE-ConnectionGUID: kOCUGF4oRfeoCJ5UMs5gKw==
X-CSE-MsgGUID: vGSX+nZkSbCpCpv72xFkDg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6968823"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6968823"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 04:27:05 -0800
X-CSE-ConnectionGUID: UIuPsSjUSt6+VDDuor0Asw==
X-CSE-MsgGUID: xOoJQHh7Qt2j84zhP2lwyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20984777"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 04:27:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:27:01 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 04:27:01 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.52) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:27:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IrxN0KaOIZNQroZFmE6em/W6rwk5CJnN7BRSR8quhlAju0Z0gwKp5MqM5ZQnNzuDQyMBKVYL7n9tdTU1d415TIZnGy7EbFwjXLBGGhD113VfvbglFPzwMjzSQCfFANRlyWdQj+psUAdy7N0L2AJslG716NdVhTtptwn+EbNdM8eTyOysTRz+XsC2C/ld9OH1BIWES7mswpnl77T73WUNvkz84HHSvWyfvYEBUD/baszmQmp+Gtp3HujR+KSELYE3vjReDJ+PxHpGWj2PSqvixQxsvAnesOuk0pptAJZah94Fjb2JHQVtuJeuZ56XU03mZyLys/4GOJMkxFmLy0Xnug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zaQQQ5ljZ7LAuBz4gkOdJXstcSXrXeG+VtUPwDnuoco=;
 b=TA3AWS6zuMBdwbQhQJiWYUDTYuqbnsnQvy0IZc7O8ibITq/6f1hZhYUdc4FkBje79w3/pPpyMw/lfAsnZdrdyMUTYk4IBkoIxRYrBNNxEb+sVNN7D/nS6jdQW3U9ONM4edaz8cHvicScN+3HUjEkcbWNZH8vxqg1iocrhbLqZTZtjnXKni9oA8RJenjUmZIXkHm8u9ZknpQO2PIru4cwiY+UTDV1UJsm+DDuG/qo37E19FV2gYE1VJNdCbBNDd+AdBcAiXNOESqLvWAhFBYnRvrbGnzHaA+O16DOx5l5mbm+bIYeOefYan83NSN2u7x8mYMXRhrrsDzi3V36H4mF7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by DS0PR11MB8762.namprd11.prod.outlook.com
 (2603:10b6:8:1a9::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 12:26:54 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 12:26:54 +0000
Message-ID: <8c58e66e-a024-49d9-a236-a0325bcf830f@intel.com>
Date: Tue, 22 Dec 2026 17:56:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/7] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-12-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-268457@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-268457@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0065.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::17) To DS4PPF691668CDD.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|DS0PR11MB8762:EE_
X-MS-Office365-Filtering-Correlation-Id: d3c9cc2c-e486-44a8-c061-08df6026dd23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: gr7eOLqar/Z1/jE6x73Uf7EGkMiNW9/YpAnwEdXu8CznEdDgcM499bUuwgge7l8AP8W+1qjRgtoIZNhaS+o+TV995cHQMeV5uU1dTUeCmXAnN27Kcq3f+oKIs5R/CChl+tnKibVDLx/TQuNH9d1JALpKWNL6Hgh5hYFoNB6UIIU3+fyZZcVnGbWJ8L5zbGH3yveEOzk9nXO8X9zY1EeWeqPRfMPqQnTcmSxtxF+Hg4l4Dw62YqvMxKjKSvY9+PKdRwyHJoLlG+C0QgieBXc5+cIl20yFM+SpxQqFr/PI84RH3rabzXsXnOs66BgYaiQTgU/UK5nMJjeH6So7gcxUFrVffbinBiCX/6eoktVIX0wL/SS5d/8PaHrG7vAT7Shnz97mabB81rjJtuwwnrq0lF+ehdEmfhge0zxCMl1qAXPecBmPtuuLUNpcAN1SteXL16h8/XMc5GS4jFVI48V1zZfJ0gq9HtQa99PGug4YSZdYd3BgWYMGdc5EAQ0GQ5XOsnd4Pcr9RgjBzwC7bIt2zhbwZVr8GnSfhJKwX4mOqO+BaCN5FAalaNaNcLJcev2vaCzf/chCRiZuJTLZ/iXgN49jTdNgMNv5gNXRmez3oPN01HVHtdpKxDDqFJH+8hfpFKSjjyXpqNW6lPhbrXyh9SQC7yya1jBA/fSC/Vc0w8M=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF691668CDD.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEM5REZNTi9Zam5WVXVFVHNyQ2wxaEpweEwxaEJiamEwOEViOUcrNTd0Ukw1?=
 =?utf-8?B?SmJpUFA2bSsySlJXOVhoalBPbzBvcFk0emZ6bEZFU1J0MmMya0o2UWc4R3ZQ?=
 =?utf-8?B?TCtSaVI4VTRSMHV2OEtQa2M2N2F2emNXcHRGMXBFS0NVdEZqM25kenF4N1hs?=
 =?utf-8?B?eTM2YUVSUURubzgyL0NqU2p5cEpQVVBKYnF4cmdUTlYyTnhKaHBENHhia0hx?=
 =?utf-8?B?UFkrUitWZWNLc0x3QXZPYmhzQVdrczk2RE9DekhVYzZUYkp0UGxaZU9HcjRF?=
 =?utf-8?B?bU14M2J6LzVNQ09sSmRHVzBjbEtPS2xpTlZxcCtzVkNYQkJVWkcxeWVwOE9O?=
 =?utf-8?B?eFYyMGg1UlVaUUZBNk95TXVDL3ZKQ2owcjRtUzB6dDB6WHR0bkRjb2JyOUs5?=
 =?utf-8?B?VHB0U3lHSGpkWFVXQ0wrbzN6SVB0WmR1VjlwRlZaOHp6UkVjTUNsSS9Ec2d1?=
 =?utf-8?B?MWhtYzVLb3pnUEJuV1RreTZJdWU1RHhOV3o0Q2RtcWtaMlJjTk5zbWYyQ1ZT?=
 =?utf-8?B?RzQwTTkrazk4ZkFEMHBpNmQ5SDNjTndNQ3lYaXN5LytBMEtiNHJ2UWtZT1k5?=
 =?utf-8?B?TnlrdjkweVd5M3cwcDNBclRrcmdDTEdQQWJjZU1XK083dmwrZWNEbVdaNW1Y?=
 =?utf-8?B?cFB4NHM0NExOeDBUQ256RHZwamxmZjZKZWFSSkdnU0d4bzlJeVhzRW9YVXQx?=
 =?utf-8?B?ak5IRkVsdFRJb3NKTjhKbEQ1UXpsNVpQZ3JMbTNOWFFuVGV1NDJXcjBaZWd5?=
 =?utf-8?B?WFVOSmNJQ1BVblp0RC8rYnVVdVRaRXZ6ZzhSSElPMlZ4Rmx3QXlraEcwcDVu?=
 =?utf-8?B?aDJyK0dlaWxkdXErQTRNUDZEMWM1ankxM3RiOGVYUHdZVEw3ejRUNXRxUU54?=
 =?utf-8?B?S0kzTmFPM2c4WHBpL1lRcUVaWUQ4RGlMdHB5ckk4SGp2TnQ0QjBZSDQ5TDEy?=
 =?utf-8?B?b3FPR2l1R0ZPNHpiaTVQNDVIL0k5eUZzWDBOa3ZLWU9DNmt0TmZZSnJWMDFs?=
 =?utf-8?B?UkZWOHBDNGo3M3k5STlJVTEyNXJqTGJJWk1rMjdDOEtSZ2tGSVlTbXhBRjdJ?=
 =?utf-8?B?aithTGtyY0lQYjl0RUxWUlRTb3lRb3haSG4zQ2NEeEhHNUlzSUVuNXJvVFo0?=
 =?utf-8?B?bEs2QTlNNktQWTgrcnhSYlozWWtKOXpNK1laWWJ1ZHY4eVZLSUZnK0RzRlBW?=
 =?utf-8?B?TEc2bERqbWpHYmludHgrMTJkRHIyWDdVdzVSWmlUZmV5RkdWbjh6c2FjMXpW?=
 =?utf-8?B?UmcyYUJYdXVSS01ENnc0dG05V1k0Q0VBQnBZcGg0NkxKaFZ1dkRlTnNUZnA3?=
 =?utf-8?B?ZXRiY3JmdHJuVTFxUU9leHJoOFFYYzVHSlM1alV6T3hqYXI2Mk9CMzhpbEtZ?=
 =?utf-8?B?SU5tdmQ2OHZJellkbXNMa3hieHhIaVhlcFhQNWRsaERwbzN1aXR1NG82L0h2?=
 =?utf-8?B?VGN1akw1c1VPUUdJOUVybDk5Qys4bThxUnQwWDE2Smk2WGU5VEI0OW9sbU5E?=
 =?utf-8?B?MHZxbk1ZZGQyYUh5dUpmUDc3OWkwZ1RsVVRpRzRTMlZmYy9USXRZSXpWNEZD?=
 =?utf-8?B?WVhWN2FyMmhtMlVlVlJ3WFFLbmpDK0hyMHpFSnY1MDFUeno3ZGdEQVlPQUFy?=
 =?utf-8?B?WXJBZzlWT2NqVGtWdjcyazY0TFRHTnNHekU1T1daMVhIeko0V3RKKzVKZ2M3?=
 =?utf-8?B?UFBDQTR2TVNXZ3lzdVBsKzRqMjk4REhmNTFSQXVoL2hEcmUvN1daYUllYTlp?=
 =?utf-8?B?SEZNZngxQXEwTWhOQ1FjLzFPY3E0QVhBOC9oM1Z6TjBsMTZjakttMm9BeC9L?=
 =?utf-8?B?M1hReFovRzRxWXMvcFdzcVVZVk1RZ3hMYWcrVWRxbE9FYjJ3enhSRFFWeTRk?=
 =?utf-8?B?M3o0QjN4UnZrUXhnU3p1d2FDWW1hYjNlSmZsTGxFcHpKakI0TUhwR3lRRzVB?=
 =?utf-8?B?cEt3WkNWMW10cWNZc3dVSXQvTWN6Q2xoL3BWdkQvblNHbnFlcVB5d2JtMXdk?=
 =?utf-8?B?dzhDeFhnOHUycElSVmplR3lIOVZ3aEtVb1JvMWJrbTVMVkd3Ry90NDRYTHlF?=
 =?utf-8?B?TkMxaXNGTEg2anYwRjRFVk4zR2JxQW5pK2RIdC9YTnMybk14bCtleHVINzRl?=
 =?utf-8?B?MTZzQlQwM3BQTmlLM0ZVMGp3cWd6VzNxbXFQYmNIKzhQZnZlakhOSmwvYmI2?=
 =?utf-8?B?d3RwcHpsMFFsWnVLSHQvb0pqeFVDVU13ZWRFZ3hOb1YwTXNIbmkzUkFvNnhW?=
 =?utf-8?B?QTg5N0F6WTFGekZ0OURFTTcwcmNiQUdlQjR0MGFFaXd4NXJJZ1JlTVpJMW84?=
 =?utf-8?B?dnc4c2hnOUI4aUNmVFdYNWZQK1BFN2lPU0NtYXRvL2tsVExBSXZ5MFgwbXMy?=
 =?utf-8?Q?uXSpZKK1Obh17DUs=3D?=
X-Exchange-RoutingPolicyChecked: n38CauUHxmri6ay6cKAWOzQ8ifwkMgJhZk8472aVZ7EXT9YXzel4p+BSSfKahBtyPtruyolubQd8Mai0oxXWIYyduAn8SptF9/WFpdhFEtWMf7DxuGd2eMIEgB7dvpfRBIufIp2DFmsMcgz9FAWkV5bNPZjfR/vkEMVQ8K/vGhV5XPuGqEkRzQ894l0ExPHNyEgbvrpRdqvckcGXvL8kr7xTEe7st71DfH4KS1QK96gwegF7IuJppN9KQmclkZi0i8RTVBtH2dxbCgSSd0muHIQMtoQ0HbJaXUVA6GD2ZxPFRNzkkcE8y0DXlxmlrGX34/YWKwAhL27tDIy9sWyXfg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d3c9cc2c-e486-44a8-c061-08df6026dd23
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:26:54.6487
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YbLOTD6ERsdcLzbdEm0A/+2h4m3BsQxweKCpvZ99ZwW9rrC9Jflud8ZiZlNkFHL3MtT0UC5462eTFGXoEhw1gqzf8goori1IYhscgSmSIoo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8762
X-OriginatorOrg: intel.com



On 14-12-2026 17:10, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: job_held_off_by_preemption() omits timeslice and GuC
>   reset margin
> - [Medium] drm/xe: unbounded TDR rearms in job_held_off_by_preemption()
>   flood ordered_wq
> --
>
> commit 08f9eb700bcd5a2ae1274dcc9b41bb3e9a8146fe
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
> drm/xe: Let the TDR wait out the preempt timeout before escalating
>
> This commit adds a hold-off check in check_timeout() so that a waiting
> job rearms its TDR instead of escalating to a GT reset while the engine
> class preempt timeout has not yet elapsed.
>
>> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>> index 2eb2e9ca34641..8ebd2485e1686 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> [ ... ]
>
>> @@ -1472,6 +1473,35 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
>>  
>>  #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
>>  
>> +/* GuC may keep a context off the engine for up to the preempt timeout of another */
>> +static bool job_held_off_by_preemption(struct xe_exec_queue *q,
>> +				       struct xe_sched_job *job, u32 timeout_ms)
>> +{
>> +	u32 preempt_timeout_us = READ_ONCE(q->hwe->eclass->sched_props.preempt_timeout_us);
>> +	ktime_t now = ktime_get();
>> +
>> +	/* A zero job timeout would rearm the TDR back to back */
>> +	if (!timeout_ms)
>> +		return false;
> [Severity: Medium]
> Can a small non-zero job_timeout_ms flood gt->ordered_wq with TDR rearms?
>
> job_timeout_store() allows setting job_timeout_ms down to 1 ms while
> preempt_timeout_us can be 7.5 to 10 s, causing hundreds to thousands of
> rearms per waiting queue during a single preemption hold-off.
>
> Before check_timeout() jumps to rearm, each firing stops and restarts the
> queue scheduler (or the full multi-queue group), acquires
> XE_FORCEWAKE_ALL, and calls xe_engine_snapshot_capture_for_queue().
> Multiple waiting queues can saturate gt->ordered_wq and starve GT resets.
>
> Enforcing a minimum timeout_ms floor or capping the hold-off rearm count
> in job_held_off_by_preemption() would bound the work on gt->ordered_wq.

Only reachable when root lowers job_timeout_ms far below the preempt
timeout. Without this patch the same setting already turns every not
started job into a GT reset, so the hold-off does not make it worse.
The per-rearm cost is mostly the forcewake and engine capture done
before check_timeout(); moving the check ahead of the capture would make
rearms nearly free and can be a follow-up.

>
> [ ... ]
>
>> +	/* The job had already waited timeout_ms when its TDR first fired */
>> +	if (!job->held_off_since)
>> +		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
>> +
>> +	return ktime_us_delta(now, job->held_off_since) <= preempt_timeout_us;
>> +}
> [Severity: Medium]
> Should this comparison account for GuC reset slack and timeslice_us?
>
> Between equal-priority contexts, GuC can keep a waiting job off the engine
> for timeslice_us plus preempt_timeout_us, plus the engine-reset and
> scheduling slack (XE_PREEMPT_TIMEOUT_MARGIN_MS) reserved in commit
> "drm/xe: Keep preempt timeout below job timeout for non-LR exec queues".
>
> When preempt_timeout_us is near a multiple of job_timeout_ms (e.g. 10 s
> with the 5 s default) or a running context raises timeslice_us via
> DRM_XE_EXEC_QUEUE_SET_PROPERTY_TIMESLICE, ktime_us_delta() exceeds
> preempt_timeout_us before GuC finishes resetting, causing a GT reset.
>
> Similarly, an LR queue with preempt_timeout_us in
> (job_timeout_ms - margin_ms, job_timeout_ms) is left unclamped by
> __xe_exec_queue_alloc(), yet the first TDR already sees elapsed time
> above preempt_timeout_us and escalates with no hold-off.


Agreed, will add the margin.


>

