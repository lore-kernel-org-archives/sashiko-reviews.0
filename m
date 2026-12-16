Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413162;
	b=R3fJP0AzOLwD0CXj2JHBt/wS1PU+3fK+OT/EF/e0LS5i7j7E9DnqOreZgc0Mh+m9GFpm
	 qdKfrq4WQ+psox6Ju52fvZ6+87NsC7ew+7WHdSoDIqftvI9D3KUpmAbwWgWEqvP6ksoGC
	 tG3EVHajBVBNel/y/VXCkxdRI99+jfaV6Kw+p4plWf0QggRW226+X7tU5+/fqDp33uj3B
	 vzKqpzHLXVv3R/I+orpe4KG0s9S7whxEcFpN2dJaTZrKnKMw+mm7e7sXXEAyd0EZW1SLy
	 ViXLA6phlxZilcqvG+8Q0oLdYXEC8cqtMV5FlOlzTKpTWHHHMEGLECsKlMMmV/0xqtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413162;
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
	bh=qaTg384ZWE1oAL4i0atOd4WZ+yBemhdUrxmvGXqIz60=;
	b=dMlpY3rCAMa6+jfWJx5PfmD5P2fJGgvxr/QcdSVafiAXgT0csqQlfnPNDB9UJLnmJKeM
	 7QEw5ri1nRrMKL2X8qysyfiilbv5gr/vgIUHnWlKVgZ3HgeDdLMZh1qPbN+jP9/g+XICq
	 dpPwF1XrJFDCANesXQ7/ffDxbDumciEQMWR4a5QZdCxDdRiho+2697sZYNMOVReElmEnX
	 12edK83IfyuSlH7ztrKgbKZ+dulBUtzqThGEK3hmtH6XxaI685c5yJomOlJ7nZBFwTibJ
	 KvglTqcbvAfhod4zUjqmxF/nfJL3kIDWfzP9EbqPNTjx5xhCF0A33ZhYnMwrAouuI3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MHKOjYut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C095606A322
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C095606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MHKOjYut
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797413163; x=1828949163;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=qaTg384ZWE1oAL4i0atOd4WZ+yBemhdUrxmvGXqIz60=;
  b=MHKOjYut5JFjUvwTREHQr3KfxYuJfAL+cbubQIHh0HZgjnnQwpoxVOxa
   wYeUx82dNrB6GMEsSNCnPl8+fihZKsJbflI/oWvlLLwTrE6hgwOu1GBai
   gKy8/QLjrt7RgQJuD0wJvtZUlL7IjaSmXgrDH09g0afzHSZmmWg8CuguF
   bUpGm6t9Rvosx2LMfE1g5r/JZ/KPhJWSR5KR5MRCCSr4rqHme3IvxJBWh
   PAEmqol08+da1ieJ3HPAIm1LV6QfGosbbIZtCdZfqc+yLLwIzJ7QMSVfM
   WBmO3LdgsJjLgHk6jQbvjFR9VYSjdmxcp4im3ZwpD2Ysv8AyAy+UZKrI9
   A==;
X-CSE-ConnectionGUID: 3G0ciJCeSYGQOIwDNwQpQQ==
X-CSE-MsgGUID: 1u/yXOr/TIqo5tQnVyLVsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6531589"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6531589"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:26:03 -0800
X-CSE-ConnectionGUID: +AIYvLBlRiCBL5qXzcfSMQ==
X-CSE-MsgGUID: gqk/Q7zqSTqTa5WICzZAgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="8819089"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:26:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:26:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 01:26:01 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.25) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:26:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mMYDo1dlPOqVeWfjM16WWoRtF4F/2Etuq3j3XRGfCG6wCsAkkFm7zUVdqLZQvxzfgy4PPzzn5PLN/bC9lcaJ/0Pr3SRlOf7Xxu/kYaUv/8Ifg9+CrmF7ZV9o+/QMZEzkQ/Cqu4REfbbOD1bFoQpkfvvs9TRigRHTlVPns0WSItl6YhpyBb1ih8C+sJoYCfpx4LIXNLYAtbAUHw51WEr0r1TH6KCOFjE17dbCsU/0o4+fmmc22bCjy2xgfQshdiwq4T20hrLPy0nM6+4lHJTl1k+j8tbn1p4wg4ChnUAczGhCadMIW2PUd2DnpSilcmD2DH28rvqA4S/ZnWVS6z+pOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qaTg384ZWE1oAL4i0atOd4WZ+yBemhdUrxmvGXqIz60=;
 b=wJjCgjbuCQstabL3cPZsj6WudbI041ohcwg3FJqB3z8JLNWVw7syUnkbXZTkGLxi0qVImnN0Ct8al3DuA5hjlTOgw/AlYHzdX/TYOQp7gHNli1Zga/nztnCZaW8TWzfwVcXvzREraXt0TE79+l167T8Zv5aHPgNAOszHNP6R4fGofNu7bkPxzMFciyaKorylJaWXGTZdI+pusSMT4ULYe/vNVwy2CHt0uQe5fCr7iuzUzgCSik0uykjFFW0+s2E+BHNw98F6fLWBIZaRHJ68jW3gfsWcGhgSGVdpM+b5L7nFaVcSVMjxML38DBGd2+dc/XNdwhWV1HrNXKRB5mbQYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by CH3PR11MB976373.namprd11.prod.outlook.com (2603:10b6:610:364::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:25:52 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 09:25:52 +0000
Message-ID: <24919967-cfe6-43a0-8a04-a13ddac1c447@intel.com>
Date: Wed, 16 Dec 2026 14:55:44 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 2/3] drm/xe/ras: Skip page offline processing if page
 offline policy is disabled
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261216063732.922450-5-soham.purkait@intel.com>
 <20261216063732.922450-7-soham.purkait@intel.com>
 <sashiko-outbox-272333@kernel.org>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <sashiko-outbox-272333@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0181.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a9::13) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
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
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|CH3PR11MB976373:EE_
X-MS-Office365-Filtering-Correlation-Id: fefac9a7-3e49-4dd2-9d86-08df5b5693e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|56012099006|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: aRPRcmjBKrMZyrVQsSScy1tWJMbdETEoOAKhqAOca0FekAEe5LDW97FFR0URKWsaZRE3Tkz/JUK0K3t0dbEwIWUufNQj+weOvzSsgdN8hbfUO5DhUWRXQGGldAk8k3sypglqgKXiebulM2daxoBcCotVOY6UB4gpYVJu8W6swQYFCBluuaGNp8tXKxjBsCotBvZCErd/WAXoQZU02Mg+NiD+5IwTW+Lzsi5JH9dc0uycfNL5kU8M+3KLslbbdTqON7CwnoVvUtW8js+W0LTPOEVryNbGYwl5qomDl873lHdxP/WuRXtDd2SVDBm4cNyvrobssq8lih2w1xJdYqFroSKVRlYj7l8VHuGmgU0s4ukuLiVSgm2C8VE0pmzG3fAW08/q+PFBzzZuZXb+PEblKByRdqnS2V5vpcN8AkrzCGTiSudtIG2QJs7rjxr4o0fNNZ7Oti1pzVsDEUE3eTu0nkHOGLpqsGHQwEQ8mILcvmEqYjU/z1K+AgqtFK/tbcjleKFlBbIGbaPrI87e2N0sVhWuCG5h4y+lthUzz0rH0BBNdC38Sqpt8i19VSfVS+P8ITKnMnZmUv9yf5dmhvixb9LxjT897bZM53R787kgxWW1kkQrwd0VUS1Qy6iaWZd04+b7+R6dIDXuCbsjV5oRReK7axL4ca331dM2XDSluTA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB087165.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aktoNFZCekhKaFpnOEhITEFPQ0VvYUpCT2JoOXUrYkFGUFNSajAwSzc3azFZ?=
 =?utf-8?B?Z0tkSGxvN3Nzek1tbXo1WWQ2WjZVenFEZGt3aUVmTVkxNFVIWWlBY0dPeE5v?=
 =?utf-8?B?UW5PZlZocW5TQTIwamZuV2lGUjM5U2huc1pwVmQxQS9xcmwyL2U4aHRaR3dR?=
 =?utf-8?B?Z0MvbHVteVh5ejF1R1dWNXdzVjBQMUpqSmVQeWZrU01ObUNCcGhMaVhhbEFL?=
 =?utf-8?B?aXk5T2hNakpjaW1EeUVLdzlzUUVFVUdRRHdXRTdEOG45dHdNZTdvRTdWeEtl?=
 =?utf-8?B?c0EyQlVWNGJPTGRVT3VBSGFMak00dUg4Z1pNNFp3MTJRNHpIS1dLU0toM0ZQ?=
 =?utf-8?B?Smd2Sm5EOVpXRTBKK09KV1h4VXptcG1Qc3JodGtEUlZUbktXWGxMRzg4SnMz?=
 =?utf-8?B?UnB6SitFT0ltRzNSMzB4K0oyRmliNXg0dDZaRFUzME4yNEVxcWJGSFBZZzIw?=
 =?utf-8?B?T3YwSXBlb2FObENHcWtzZzduVXBuUFBmR2d5RDVMQkcrM3NubGVUY2hGRGxl?=
 =?utf-8?B?QThJb2RXQUcrRzFtRDU1bTQ3aGZpYnpBdDVJR25TVU9LbWgwSXExSFhveGZu?=
 =?utf-8?B?a0VQTDU1OXA4T1hJTjBZdEtmUDBEbE8zSEo3U285ZUVzbTk1ZHR3S01MV2ho?=
 =?utf-8?B?TGwyczdnUFJPTUVMSXpNL0NtbEZFSjQrRzhDNzVIczJHeGtBQVZWVGdvZFBo?=
 =?utf-8?B?NE0zL0tiUTlnMlZISjhHOFpNa0dhQjJrMFRXeUQwSWJuZnJWcnVTNmlEeXpW?=
 =?utf-8?B?SWhHQzhhU1VaMGE0WHFrOS82d0FCcnU4enJrSHhydFN4bkhaRlpGMStMdkY4?=
 =?utf-8?B?QkhoUFRMalNTbUZyMWhxeUVkcGVHUkJkVEZweXRLdGFGZHRDbkk4WXJFc1g4?=
 =?utf-8?B?aDRmQnhuVmF4Szk2VTNlUCt4R0hxOVpqVE1vdlJIQi9ZRnlaSmdMOEFrTndu?=
 =?utf-8?B?Y3A3QXVsbmE2NFpOZ1hRM3lDb2VhWWtRaU5jaUUzcDlmRTkvbWZHY3BEMm1t?=
 =?utf-8?B?akJDRUhNcDRJS1dwYXBaUnNxRUdsWFE2dWRTbzlWSEs0a3RZbUFmK2VqeGxF?=
 =?utf-8?B?K1NjQlV0cGVkWk5pR1MrcHMrY2pYK2d6eXloYWExZDl0TG1ZeDdHSi9SZWNL?=
 =?utf-8?B?eHJmVHJqWnlqNFp1RWtrQ29tK1ByUDlMM0NHQ1V0cHAvZ1REQ292M0FvVmVQ?=
 =?utf-8?B?RzJySlFwb252cmZveklaUU5Ocmx4TndZL25zblFYNnJFQndSdGsrdGVLd0dE?=
 =?utf-8?B?bjM2bkFmQytFR2RUQVJHZzhoN0ovVmcrd2xOVFlmZnFtODlBKzhQS3RzTlIw?=
 =?utf-8?B?NXF5T2daRWlyOHVFbXFEMjlPN2JHWDVOYWZpWTJxK0h1a01YdFdyZFUzOGNv?=
 =?utf-8?B?SFI0emtaVlpVMHplL0p0emNIRkNGcDNtL0IwWjJPMmMwbGk3dFV4cGZrTDBl?=
 =?utf-8?B?YXhXVURDbitXYnRRMUllSFhFeG14d2gydU4zdE5xVy9wRVZ5VDYrWUU5cjJE?=
 =?utf-8?B?UlZ6ZG1acUNFSFVoV1RxcEdrUXZaZ1JjaG9HQmM1M3NwaXRZYVZXa3hyODFo?=
 =?utf-8?B?N21jQ0lHdGkvNjhwT25ObmdleXAwaUUvUS9qYzUvYTR6REMwZWJ5VC9ncUJ0?=
 =?utf-8?B?SzdJVm5mdVBzbWxnNFZHRW55dDlPM1JVdVgzdzFKZW5GeUZ0cVhSMnpvemls?=
 =?utf-8?B?UlhTZllCYkhPeEtzNEpXZjJSNVFreHNVRVRuZFRBemJlOWxmdExDbEJNUW5U?=
 =?utf-8?B?emg2RnBxbHFxTWJhWStOR096ZWpaQ1BDU0dlR2JaWTFPRjlWaUtvaHJlNEcr?=
 =?utf-8?B?b1kzL2ZnTWRtekJab2tlR29BRkJwM3BhUGtFaGtFK1IwdlJwTjNjN0hHR0FD?=
 =?utf-8?B?dTNmZ2U4ZTFLSDgxV2F3NmUwaDhLYm1SWWhoTFpseUlkOUkwdEhlUlpUT1Zm?=
 =?utf-8?B?dmpQRDV3K2JOeURlbS93TThUekV1eVBUUVhSM2xvR1lZQUtudW1mYXNUdGda?=
 =?utf-8?B?VEp5ZHRvYmJTZklhZXJQRWFtbDVjWUVYL1hsTGQyNi9EOFRCQkxFakJXOUpq?=
 =?utf-8?B?L1VOUVZ5Y2U0OWl0VEo3bHJkc3JUS1d4bWN6Qyt5ZVU5OWV1R0Ftai9GMFlv?=
 =?utf-8?B?bVYzYkVXa0d6NjJ1bGJnUDhPNXg1aGlDanZadXBMc2E4d1p6R1RIVEdQQ1lF?=
 =?utf-8?B?UmZIWjE4dURZV1hNQktoSUV3bFFhaHNIK2JsU0F2Sk0zdVNEOGdXVFFmNmxk?=
 =?utf-8?B?TXFVTFQ4Ymx2Ri9ERzllMkJMejhTckc2SitXQ1ovVmtHalpCK0gvaytRUits?=
 =?utf-8?B?Snhva2tTQkhvV1NXRTZqT0U4WFFMMWZqMUVMOTlaenN0dkRvQzNYdz09?=
X-Exchange-RoutingPolicyChecked: jvlubMOmzaAiKAb8XRQlIuqEkUegW4SXmhoyfIQ1e+/rYH0IpTeR2vfL2uzIfEnMJnqeUQrOiuxFheBjuYcGZlxhB64on0aAlVcXWo5VV2WwhKO/bZGEC0JgRpXN1AUUaFEypqxtmTlqZO2s7tgN6tjChOJ0OPTW4jowBthfyUwsZm44HrIcvkzBcRLjLsfYDJhjmwNEZ++k+hywKc3I+BETxAzlIEf/ctv2xmMnmsG7qQX2zp00JuPx0vTMpvp+41q9IKGeC2r6orA4PDUE7hquh2hJk7Cd3sTe6AjK6fuBJ+5qrpScBFFGja2K4wgKNU/y3y78SmNiPvE4mgYHmA==
X-MS-Exchange-CrossTenant-Network-Message-Id: fefac9a7-3e49-4dd2-9d86-08df5b5693e9
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:25:51.9817
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +PDMcMfF1LMLibwHmJpC6PfbsDKKzIb2tCexjQT5muUeMD7QUHaofOMzUfDVHl0A076fFz4Dj0JHaRvw68jArQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB976373
X-OriginatorOrg: intel.com


On 16-12-2026 12:17, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: process_offline_pages() skips draining firmware SRAM
>    offline queue
> - [Low] drm/xe: vram_bad_pages debugfs reports max_pages 0 when
>    offlining disabled
> --
>
> commit f7fc34559796ebaece88fbb1a1c260d80180d6dc
> Author: Soham Purkait <soham.purkait@intel.com>
>
> drm/xe/ras: Skip page offline processing if page offline policy is disabled
>
> This commit adds an early return to process_offline_pages() when the VRAM
> page offline policy is disabled.
>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index 9568c41b0a698..7760a0d778041 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -423,6 +423,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>>   	size_t rlen;
>>   	int ret, i;
>>   
>> +	if (!xe_ras_get_enable_vram_page_offline(xe))
>> +		return;
> [Severity: Medium]
> Does returning early here leave queued pages stuck in firmware SRAM?
Fetching and handling the offline list and queue serves no purpose when 
the vram page offline policy is disabled.

Soham.
>
> process_offline_pages() is shared by get_offline_list() and
> get_offline_queue().  When enable_vram_page_offline is false,
> handle_page_offline() still sends XE_RAS_PAGE_ACTION_REMOVE when
> notify_fw is true so firmware clears pending entries without offlining.
>
> Skipping get_offline_queue() at probe leaves pre-existing entries
> undrained in warm-retained SRAM, where they can accumulate or be
> offlined if the device is later rebound with page offlining enabled
> without a cold reset.
>
> [Severity: Low]
> Should xe_ttm_vram_debugfs_init() also gate the vram_bad_pages debugfs
> entry on xe_ras_get_enable_vram_page_offline()?
>
> state->max_pages is only populated in process_offline_pages() from the
> XE_SYSCTRL_CMD_GET_OFFLINE_LIST response.  With this early return,
> vram_bad_pages_show() prints max_pages: 0 when offlining is disabled,
> while xe_drm_ras_register_retired_pages() skips creating its node.
>
