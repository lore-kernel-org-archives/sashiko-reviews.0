Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045990;
	b=T3KaBuuQoFQH31gZlRKP79dsCvsCTIlCh5Aib3k468PguNJe10S3mLaHeMusV94HABTs
	 S1b7Kw39bdws80Zav85JkxQhAEbp3YXobe6+2mvLPyJ5KuxR/SFUgTVjg1GCa8+Q3hzcE
	 kR9ZLrY1zWeJkN+NXiQoZ5TzeEYU6w0gWPTsXrWlAorU4KofmzuHwE7Ck2NFVAUVU3ST6
	 K0Q2ZVZDVPq3k8jHTVjhJ9Trvn7yrNabjyhOaHGwWjhpsVXAtWnqGu/YsdgAds1eE12zS
	 2YjCcdwiiOj8CI2AptDIsIU/I6u+Z5+obtjUB9e31AvxQ+pCNuKykNcyHgj5KfDV08A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045990;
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
	bh=aD21FCBQC3Xt0plMzSp5r1PnFRGZWr3BqCYopqFv19U=;
	b=1PC7noCr2XbEaOxDMFZ7gap/yBH/7GIYwz2utDWV6YxsHErYmqkdq5UkebbkVH3VXCvX
	 yJduYzhtUZVs+Dj638bzPxMhO7aI0YROWIHfI4/ScSpNGzcwWCOY5gPjJ0q6WMPuU/4jg
	 fcq9uGNTPi4t24Pk/tq2lvMm6ZZiDty7nzowL71sEK4HLqVITOyj7v9vXSCjVfk1uW9SD
	 pwmChHX/fx6zDHM/O7Crji64D7nSWiivV8CRbDpephEfgSFe9M0qd7VUJzeqJZ5nSLOaf
	 aJq/VWF8DZov4wvPHI/bqF2qnSNBYTnJQ6keDNyuD7+f6646bCSym/tfuo+m/nGrZ+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XRWBBV0B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1D5606A320
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 13:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1D5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XRWBBV0B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796045990; x=1827581990;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=aD21FCBQC3Xt0plMzSp5r1PnFRGZWr3BqCYopqFv19U=;
  b=XRWBBV0BMkWaRlIhAFXvKEqttoRLIMxHVkAQ+/fCTQkDSI9uKRGTmYRi
   TwR0zUAB3zL5b1UQZms9CQn5NkaMr+QSvbzlACvOwSRYjCV/jdqbKjl3v
   NXZ+ODWC3w8QYF+D+OJCW9aQOgdLKmyqGQHhCmsSChT0kYU5AAZFmZEq0
   kFYyd2hRJVRR5feejS4qvKMwZo68eqIJ1Op2iINGU5Jq7XAAjbcDsEaaz
   SrOMgoZP+mQncwIpZHcTSjdH7jWIalQWzE0rLNCBFLeIqsI4YIxTF8zil
   aP4Z7WlQev/ZWpAqab9aruBB0+nTAl7FA97KjCygmBiGvqepYKA3PsI2f
   A==;
X-CSE-ConnectionGUID: HASBzMs8SBKQJLapfB6mBA==
X-CSE-MsgGUID: 1SwoGPc+QsGu8dmzXMNq8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4764114"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4764114"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:39:49 -0800
X-CSE-ConnectionGUID: LVJkry7aRMatIx/iJFP6lQ==
X-CSE-MsgGUID: ROkNdwHwQaSIX794LwoRdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14942210"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:39:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:39:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 05:39:48 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.13) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:39:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hVRf5PT5vf02yOS+YpBkyW/tDUQT7JYTD2MP8TZAYN3HWmK/5YfQWbHRtpMLyj1QQPKf0N6VHHiEUIHF5Rin9NiNcTDhJEeqevRnvH4I+YF0/bnVJ+J6wbqjJSlSzNJEYoY/npP8BKf4c/z4sB/8DL3vO+aPWgd3Ey+5KVOIeIIzN/HOJPk0pWPn61vFxImDF+aa3jZqqlR2CDqk2q7cRjkEPhKquzhj5HoL4TPYOrvbVfD5Ag30s+TzQTH3ks51+H2xs3I4SV+8ekiw9azhuvRqvcDbGMbg/C2cv8LpmmBThySGGQYf2hi92EWrQi3/JdocG/nk9msNvwdXAB0mzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aD21FCBQC3Xt0plMzSp5r1PnFRGZWr3BqCYopqFv19U=;
 b=xwDxXcBbvhr2gQ+ZC5QSwU/RZ1kwIGP79c9Q+00tVv56m2X5PxuASSUrdm+8bU8SU/NTqmydUlw9t4pRFOzm+1otxOuqY9qh/omHsDacaDuVoJ13wVidgwQrXQYgKr/alZWl89h9yTyM5/osq8q/3JE41GyNDztKQsbrkNHkjv2LAproroKqVxAESbCuff+md9+jnZ4TU5oFFuXK1xcq73Rv2PDzyDOfA2kkHUBzLVwP3TdHREBMMKofwJe3ttjGeMATY40OwJ0E8BPf8IMjTCVTrRfH38+VTJyWnUJ2I1tc3MExvqzVjUuaGf1Nya/6Ae16DfBpkMcMu7PXcUjpZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by SJ0PR11MB5214.namprd11.prod.outlook.com (2603:10b6:a03:2df::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:39:44 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 13:39:44 +0000
Message-ID: <02b2e846-2ba4-4cc6-8647-581277d552e8@intel.com>
Date: Mon, 30 Nov 2026 19:09:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/4] drm/xe/cper: Add KUnit tests for CPER GUID
 mappings
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261113115827.1913629-6-mallesh.koujalagi@intel.com>
 <20261113115827.1913629-7-mallesh.koujalagi@intel.com>
 <sashiko-outbox-212753@kernel.org>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <sashiko-outbox-212753@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0001.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:80::14) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|SJ0PR11MB5214:EE_
X-MS-Office365-Filtering-Correlation-Id: 69eda9e0-1f0c-430c-48d2-08df4ee7648d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|18002099003|22082099003|10067099003|11063799006|56012099006|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: HsUsmK47ZsM65rnAXRA66/ufzETXtD2ZmwEDLR1DsI7fLzWnpQWHikChnowg63jjUX1Ef/ic8Sgb3wRUkPmYrf1KH2jPEP9yOsoGqzMTnz+NnJK8zSRdnV1vRFHuUUFjJh2FC2CKSji2a4p8WoRy3sQOwGA3qYDWIzsduk+fi86QC+nxhuqzfxpTzHEIswImwsvl9f7SqRvgQaagE43+Ojf6XZbzQhl3nhHrItSY1MOLXEzG9YX2m+/p0BXTH7jpUZyqjYpLCIVsJAtaKNa2Po7t6eWv+Vz5jzOeKoM2YZAhMV7uc7U1aVxU/qittTxqVkzJfx5sCQ+XX18Mi8+L/pm4M6qujOkHHByUDrY377ea7b0RH/X1qx3GqYqjovn8AxzSLCTc4YMBZh9NoncbMNuVPxnpYTbgCNLZ5PfsOfeQRCmbKvtkFWDh7I6hZo2hm5LI36dc8WED8Bp/evDGyne2tkc3ay6mqxetjdEzc7OuU/jf5ANgHOna774Oc6gi5bEchfcrtGBz1/v6XyjfZAT4edgR3ezyNZg5Rt1MdRDmtlYp6iMKPQDRcFEotvxo/nE7P5pDRAx9T8q7wRWpgWcz68KeABciC+CYSCt4VXska/OKmsRG5E0dL9dC1i9IW9Dq+ml3DGXv9cn4luir8ILmgneGNkzkjCbWKBJo5L0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB7862.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b2YzYVBqekU2c2tSeldQM1FvSm9MbFlrSDU0N0RiNzJhYk5OMTJzNktxQkky?=
 =?utf-8?B?RFJNbUhkd0NWSkxUak9UOWhpOVQyUDdyYTR1RHJPMWxLdk42SFE2Z25ZMlIy?=
 =?utf-8?B?aTBHdXVHVmN0SkRWM3JKQzhQRFJ2NVZTLzBkN1AwN3hZRUNxWVA3dmVhWENH?=
 =?utf-8?B?THFheDdOKzZEM0pLRVlVc1VaWFlhSGFpZWExWTVhQzMyU3gvbWwremJJMW5w?=
 =?utf-8?B?ZVE3S1FsMkxFSXNsdHk3LzE0YStZcmxHTDVDVlJBbWJzSkU5QzdUNitWNjVk?=
 =?utf-8?B?aTErUXpSNWtoU0d6OWQwOU81WTdGSm1KeWFtLzdwV3lGRk1GQ3lsK0o1bVNX?=
 =?utf-8?B?N1hLOTZxUXY5TytwWjZaZURJSHJjU05Oam5mbGk4c2F5dHA5TnBGRFVFMFI0?=
 =?utf-8?B?elh5N3E5T3NIa0FhRzdaV0poRmNucVpOcVFxNUhIR3R2ZWFTUjlmMDNwZjdM?=
 =?utf-8?B?eHNkQk4rQ3JiMHdmWlBsTnpYQVNPamNTTTdyS0JRS3RvYXdqcGtFV2FIUFlh?=
 =?utf-8?B?VGZlYmlMTGJEcG9OUEhiaElydlNUUUtneVBJUEhweENBNldhN1p4TlozRnEz?=
 =?utf-8?B?cnIyMVZjckxadEJJNXRSaW8zRHJ1OW1xWEpVRUNmK3M4VHkwRUNETEZZblht?=
 =?utf-8?B?cTB4aW1Ib2FDYTBtR25OeFhLazdlT2lvQW9LWHZ2YmM0M0FFUDFiQnFYZi9F?=
 =?utf-8?B?UWI5aTlRZjdFdEFKWmJNa0xOSCs0TFJzeHVlUG1MZVNJYUpUY3g5SmJrRHhV?=
 =?utf-8?B?Y0pKcFZlcU41aURrVGM5RXYxaGZkL05SSis0TGE1Um42YUNHeU4yRjhhRmY5?=
 =?utf-8?B?dEYxL3NLR3JNaUdtRGJuUjB5V0J1MXh0M1M2UW9ZeUNJRWd3OWRDMHRYTG5O?=
 =?utf-8?B?NUViRVVhVDFEMU82bVhMTkpEOU91bmU3MTZpUis2RHNOMzVWUnZ2YjNVRkJW?=
 =?utf-8?B?dkxNUnlTRWEzaVRtcXhFMnFRaXRxc2JPUmhvQ2VMNERWVEJmanRKRTd4d1pt?=
 =?utf-8?B?bE5aMDZLTlA2a3Z5MXNhVFdySkZaOFJsUnBpbHlBTk9kUkJySUw4ODA1L1lr?=
 =?utf-8?B?WjRDQ3ZXVVgreG1WbGh1Wi9zZlRQOUVNT3NTVVduYXViWkpTRXVLSFlSa08r?=
 =?utf-8?B?ZEpjOWh6ZXErcEVEMzk0RFJrdmZueEVmTDBHZkkrNmxuVmlWR09RY0NYQUZ5?=
 =?utf-8?B?RitMQnRydC8vNENBSWVlWmVYZUNZbGdjOTdUME9xRG9kcVV0VGpzbXJUVUFB?=
 =?utf-8?B?YnpPRktaQVRsZGZBWkZvOFFZMXJZRk92ZEpSODZCZGhwTUFaamtCSEFrZUdC?=
 =?utf-8?B?K1hjWHdKWGhxTUJXdWhteWNLS2o5Z0Z1L2hWODhwUFlrMmRHY2lXenlSZkt0?=
 =?utf-8?B?VUVqeTMrVytqV2szeDhKUldVYitJTFZZVUNhS25TSjdUOUZ4ZnRIbnR0TU5m?=
 =?utf-8?B?L3NYeVRPOUVMOFV6RkMySHVjWU4rc2tramd1NUlMR1Vvc1phOWFhZlVFdC9Z?=
 =?utf-8?B?d2kyR3ZRY2l1SFRMOFNUN2dlc2V0VitKNEpkY3pLYkVObjQrRVpRRGMxM3J1?=
 =?utf-8?B?dENOY2JFZ210T0xLKzE5WGIrd0NLM1lCb09aNWlQUVN1bzRHakdpVkVSeU52?=
 =?utf-8?B?NnVBUmdTSVQxVHVFZ2NiaHp0QU82QWF5S1lBOHdBTmtmWHc5QVpLcHVXMlBi?=
 =?utf-8?B?QlphWHdmOEdkS0QxK25QN0hhazJkc1BYNHZqb0tHOFprWFJXUFJZL2kxVnJD?=
 =?utf-8?B?QWZJME5XaFRUWDlLbVdFN0tSNnVZQ2t5YkEyVkJoVEUzSVRObnVoM2tLcmdL?=
 =?utf-8?B?d1JaVkZIRzhUWjgzYWgxYUl1VGhPRkFrSkRLNU4yNmNjREV4TkdHU1RoWlZq?=
 =?utf-8?B?U0FUM0kyb1VLNEJaaFJGaEdkNjRWdWdSOFFZVnVNcUllSGxhaXNCV25vVkJl?=
 =?utf-8?B?Rk0yN1JtRkp3VkQxanZjMTg5Tk5DdjU2QVVBSm4vbVVCK0krTnFJVnYwS0lQ?=
 =?utf-8?B?NStQWXNxQ3plUE1iVXdXWE1va3FoNmtWU2xPaVlOZmt0OU93T2NjMXQxWE5y?=
 =?utf-8?B?cXZHNDF5YXJWVjJVSkRDNVFSM2h6cjc3dWRSbnpyU3NNZHBFNUpFMllSWjVo?=
 =?utf-8?B?M1FJS01qcGZuZWtxWGpKYWNlTzBlbmRIV3VFZXFFQXVjd0FhN3BlaGVWV2gr?=
 =?utf-8?B?NW5kNnJIRW9vZ1pGem9nL0dZbVh3clhjQnhnK0I2SVMzVUxGUXVJSi81eUVk?=
 =?utf-8?B?cGJ3YTlrbzA4YlNjRnEwZkp0NHcvV1hRbkxlSDJvK3dNUHNMT0hSV2YvaUJp?=
 =?utf-8?B?MTIrYUdLWFlhakhpVTgzRXlvVFZ5RGsybmJaVTZKU0Z1YXJTSDEvamloR3ZV?=
 =?utf-8?Q?p7jRcpYVTy7KXMKU=3D?=
X-Exchange-RoutingPolicyChecked: WnSLz2wricICYP6lLxpNvSLB65xC1lTas1+ocp9PxHZ1Vc3Grd6/k0JYB4dWcdD8GuW8pQ4dX8npla9uSg9uh6FvQbbU1N8K3gkvWrlveNaXP0Nq+rUhyf6ZTgPMJT3DO3vWPpxDQu80KskeEn3dkgF8JgV3UFScPgJZ9cCQSO+u1dXHqns49R4vwD716hBQN3jnarY9RLSkPwGZYsw4iRFGWhfkpu/FI8LDGlVaaw/ebbR5o65NWQkPqCEt48D3W+qPeCIj60CDvHKzMjhjsGO6ClP9bYfVvWlpSDO6EEUeDe6m5GRSCJtSnBIwqvc8QzcMF+1+hnB+s4SwI4vJNA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 69eda9e0-1f0c-430c-48d2-08df4ee7648d
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:39:44.5228
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rvcViEtjqHCg1/bpdf5zQsN5yFChYDxWdOJOiHQGUPinQualj4fyADn/nnsbgB2ykwEREKSi1KqQoQiHt/8+tI02O/Y+p4tQZ+G5zqacctU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5214
X-OriginatorOrg: intel.com


On 13-11-2026 05:47 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe/cper: xe_cper.c includes KUnit suite with IS_ENABLED
>    not IS_BUILTIN
> - [Medium] drm/xe/cper: selecting UEFI_CPER without ACPI breaks x86
>    !CONFIG_ACPI build
> --
>
> commit e55c9c6f9e07f010c97ca750586d2e6ff80ae6be
> Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>
> drm/xe/cper: Add KUnit tests for CPER GUID mappings
>
> This commit adds KUnit tests in xe_cper_kunit.c to verify that CRI PCI IDs
> and xe_device_guids[] entries stay in sync, and selects UEFI_CPER when
> DRM_XE_KUNIT_TEST is enabled.
>
>> diff --git a/drivers/gpu/drm/xe/Kconfig.debug b/drivers/gpu/drm/xe/Kconfig.debug
>> index 79118d9efd93e..d7712460f2d52 100644
>> --- a/drivers/gpu/drm/xe/Kconfig.debug
>> +++ b/drivers/gpu/drm/xe/Kconfig.debug
>> @@ -77,6 +77,7 @@ config DRM_XE_KUNIT_TEST
>>           tristate "KUnit tests for the drm xe driver" if !KUNIT_ALL_TESTS
>>   	depends on DRM_XE && KUNIT && DEBUG_FS
>>   	default KUNIT_ALL_TESTS
>> +	select UEFI_CPER if DRM_XE_KUNIT_TEST != n
> [Severity: Medium]
> Does selecting UEFI_CPER here without an ACPI dependency break x86 builds
> when CONFIG_ACPI is disabled (such as with drivers/gpu/drm/xe/.kunitconfig)?
>
> On x86, UEFI_CPER enables UEFI_CPER_X86, which compiles
> drivers/firmware/efi/cper-x86.c.  cper_print_proc_ia() calls
> arch_apei_report_x86_error(), which is declared in <asm/acpi.h> and only
> included by <linux/acpi.h> when CONFIG_ACPI is enabled, causing an
> implicit declaration build failure when CONFIG_ACPI=n.
>
> [ ... ]

Good catch! will address by using

select UEFI_CPER if !X86 || ACPI

>> diff --git a/drivers/gpu/drm/xe/xe_cper.c b/drivers/gpu/drm/xe/xe_cper.c
>> index bb90030bcd2d4..f19e64dd51664 100644
>> --- a/drivers/gpu/drm/xe/xe_cper.c
>> +++ b/drivers/gpu/drm/xe/xe_cper.c
>> @@ -320,3 +320,7 @@ int xe_cper_sysfs_init(struct xe_device *xe)
>>   {
>>   	return devm_device_add_group(xe->drm.dev, &cper_group);
>>   }
>> +
>> +#if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)
>> +#include "tests/xe_cper_kunit.c"
>> +#endif
> [Severity: Medium]
> Should this guard use IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST) instead of
> IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST), matching other KUnit tests included
> into core xe driver files (such as xe_log.c and xe_lmtt.c)?
>
> xe_cper.o is linked into xe.ko rather than a separate test module, and
> tests/xe_cper_kunit.c registers xe_cper_suite via kunit_test_suites().
> When CONFIG_DRM_XE_KUNIT_TEST=m, IS_ENABLED() still compiles the suite
> into xe.ko (or vmlinux if CONFIG_DRM_XE=y), so loading the driver runs
> the KUnit suite immediately and taints the kernel with TAINT_TEST even
> when no test module is loaded.

We want the  CPER KUnit tests to run for both build-int and moduler Xe 
builds because they

validate GUID and PCI ID matching. Using IS_ENABLED() ensures the tests 
are available in both cases, that's why

we preferred here over IS_BUILIN().

