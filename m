Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233409;
	b=zyZShMMnyFPEIMMm8/DBSVlBU/t2DnTeH9jW46NIo9Qdxyc7a/tc7xVtwikHAQsrSYMs
	 BPtntxXPrHrFACZVkI6NBb+r7UVxUNjbw3qtc8brxRKwSv2uwv0S7oIq7C8ReEwggqbQC
	 mEs5+J+mWppYZ8weSaKC0Lx15/pRG507mFV1typb8pgov9WpsMgwnea/lFgPKIaE8G9Vn
	 ETEX9lL5mZNVHcxOu8EjNF+XMMgWr7lnzUHXWzUeBdVofgihdaBnl7Xf0/mqzydhTvlWo
	 BW1uexoh5dRC6cQQfCW3wrjdvQSehDwH9Bix5XQ9fNQJhtHs0vh2fPz6XEu6up1eiGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233409;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:CC:In-Reply-To:Content-Type:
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
	bh=dLfOJAYoH7SNzpA4joUGdBtMHDuxsVjJIFbcqME6bqQ=;
	b=qYrUNcfAvXVS6r3C06oC/oszOrWh975tMIEDa2UqHp7GmlcGUwfh3aWbV166msMcwbs2
	 gHoyWDNKxUMu1kDuniR4v0Fvjp+dN3UqYZn1hp2ijXpQ2Yppkh1as+vVY+03SeY3H8uLS
	 o4sPhXih8WpmpY3e0ImSKl8lJuLC0rdIrjY4bWYBPe/222b0Lo06dbk/er0qNMN0be2Sb
	 ApKSUrxYgy7N8kGxjVCqwz9+U/+l0w9driJECaGK7wZmSaFxnCHTNFynHvlG1huO4/V0B
	 rFfeXUnb0BaB5pQkBMO0bNmWQVwyZ2vfsCZ+I4g93zZCAqT5kd6CYPuXbOw+mIPnDAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nwivurYO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2766C606B30D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 07:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2766C606B30D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nwivurYO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797233410; x=1828769410;
  h=message-id:date:subject:to:references:from:cc:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=dLfOJAYoH7SNzpA4joUGdBtMHDuxsVjJIFbcqME6bqQ=;
  b=nwivurYO5uFPDgmSOFK+CtIBT6g/tpYt/MEBCy1eCo6tuGYeipTCMx0t
   9pUGfwl337prUE6pEX9/51Vxwj10z9KzBimelSUui8l+59J0anDpB/0PI
   vpxsgdX5YyQoBlNN9FJFCfTBh/B1pPZTTK9tJ2fLj7h9WaPIKb7MB4EM8
   tXi80LH2L1c88PuOuGwOR6yvEfXYRB8XmtZ3nKnonHrBQAtn0t4UA1qoi
   bY07L/q7QacYOHqMxvLZxt3r2puC1MNtskDXqSk3nWZ373osuPXXOeR1u
   Zo1iauSKgMdVmv9DBLnatWifSsuI/8393P1tvn8oFlhu5sXpnwTnnBV+1
   w==;
X-CSE-ConnectionGUID: cUmywYfrRv2Id7sBsNGfkA==
X-CSE-MsgGUID: O6XO3z19QM+jUGEAqCidoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6100168"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6100168"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:30:08 -0800
X-CSE-ConnectionGUID: IGsNMBZEQJKn3i4OQhk0lg==
X-CSE-MsgGUID: dF8r/09gTBmx8ov+ADP6EQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16563052"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:30:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 23:30:07 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 23:30:07 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.57) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 23:30:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lFFWG2c39F1kNC4EKPhjcqfXqtXc/z7AvMGFpqhWOhIGIFf+d/fpsCsbN+RJD3+rMOOkVl0hRUdFMa5E4kDxvPagLjfPrAOALWZBCX0r9sAJz6t3HnQ9SAPso+8snf+xLG8wzBFJzHK1NMlVET8FsRVF76eLHQXGBQHANFFhCXg1ZLfZaR4Jpz8IVAkjo0T/9RUJPF2I5C97azUB/W/rvn/XYRDbCk0m2dV/T0uNNsFnSY9x0VrV1OKmj503F5bBvbXXTJD14LZ0+LO2/mR5ViqVJKXOWgodvGSTLSo1nVegqT1jPJDHm1rz0+LWtFD4zWQrhVVPUnOpFnPD+2Y2zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dLfOJAYoH7SNzpA4joUGdBtMHDuxsVjJIFbcqME6bqQ=;
 b=qI8G9vJSLUHJdkWs3gO6Jo1UW/d3hOBbySwcYXfCeY6XVJ9Fg06l6NgsOGyEEJ1oZ+ei6KAE9EQkj1Vce74ndECwiudbJOrDNE7rF5Ztr3WwHVGffeI29UyHt8yFDi9XFFvOLbothoCAnOvumwO+DDi0aP54BS5ttnMsZ1a3Vu+jSMtKUrWBm0g16ZBiLDK+i3cOzePGtJpstPxtG35c/qMAXaBIhKw3nZ5Mdh2HOUVORyNdqw6QZDf9uDwYxmXOrsdDZ2Tn1lHFByCWEVkt+hAcKox4UN2TitsZu08fzWHTWZv6aT5xMbFibs2B3wq2EfU3D5eaqzfjEpEu7+KmHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by CO1PR11MB5156.namprd11.prod.outlook.com
 (2603:10b6:303:94::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 07:30:00 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 07:29:59 +0000
Message-ID: <95ee4ad7-c831-454a-ae5b-4a97558779a1@intel.com>
Date: Mon, 14 Dec 2026 12:59:52 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/14] drm/i915/dp: Account for the MSA WA in SST link
 config selection
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>,
	<intel-gfx@lists.freedesktop.org>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
 <20261130043253.2165877-9-chaitanya.kumar.borah@intel.com>
 <sashiko-outbox-240384@kernel.org>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
CC: "Deak, Imre" <imre.deak@intel.com>
In-Reply-To: <sashiko-outbox-240384@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0294.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::8) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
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
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|CO1PR11MB5156:EE_
X-MS-Office365-Filtering-Correlation-Id: abf0f81c-a5a7-4d0e-2084-08df59b40f5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|6133799003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|22082099003|18002099003|56012099006|261009223027099003|261009221227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5wxrLLohDlm5317nWdwLinkLxTiIYlstglCKIpi3/QFyjo59JBH6PSRDUhXMaBlS52PQmlOvp70G1WHnY0m6b5joAiMD9ZNp6dVSB0B9v+H6QEYogdDPK561yGvMdpcbag8G5OIowVHgJfpRF1shV76qGdgmQ1MmvsUQ7tL76YBrV1LT3cTn16xaWY3x+tRtxGdaOg7ueQDn+2hpOJ9AsZYe/eyvCg9+asuYFQml4/crNjT9zXGDPSyjh7AxW8dXxE0knj/1J9A7Pn/z0y57zMvyqD1ZyPIqUGMaXOj2y1xOrMirhbNW1SiuhAdT8h6nkQ+f2BYSuf2FATT8tcsokN1/lh4wDgLu/jQouisJjZW40J1nccF740Cw5h2Fk/GTZEzRGg8xojlvZzWcEoma/b621fotIpGLIyJbeU+ggnTHf2cHDtss9eYmv8DviqIpc5iak7N48pOCGfyiVyKaKS/SyGmJyDKR934wDtiLN1wuHx5LT0haCnRH64/IMPtFl/pU6/zReYgMCsvOJnYVdJkl4vfeuXIFS1NZp1z+lt+jGFN7D/XWgnReZLifKzia7RxM5W1cn5U7TTCazIMpQAel1iN0EAoS/VTuVgjoHh8MB2gQEgilYifxCU8y5ppkDoLCg2xTTqLkTZImed22i6YkInJ3YUl7UDIKQe7g3dw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR11MB357627.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261009221227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEFsZm9WSkFmeVFwaGx4VmNSQ3FybTJVazd3Y1dKQW5XaXJlNXlmMWJMV3dq?=
 =?utf-8?B?VStmODJDdUNjU1hFMXNJbVdFTldJTmptWmw2V3EzcTNjUC9JT0JCRWdKZ05o?=
 =?utf-8?B?VGVwbHRJYkk3VVNxNFFocUJ4UXhjTEZlaTJoYWVoaUN1MkdldXpUQjNUWWd2?=
 =?utf-8?B?WmhYc1Q3bW12cmlQZWJwL2tjWFYwU09GbUJtK0ZxYVAvNks0a244ejI3aEpK?=
 =?utf-8?B?TWlBL0haWEpvb0kyN2ozMlR6bkdCMTFnd1NFbEJhaTdodUlPa0FnV0NrU3p1?=
 =?utf-8?B?eStBNWVBWFJkSzVNNUVvUHowVTNjVmpqbmxDRDJsKzM2SzMvemp4R3pHbFps?=
 =?utf-8?B?QzRQemlrTmdJY0NDUU5PeHNUM1hybmZJUGFQQmNjb2pRcTVZMXp6YXh1M055?=
 =?utf-8?B?YzdjbkJRVktEUm82anNGRHRxSmhlR2N3Y05RSEJrcUcwYU9zcUFMd1pSbXZR?=
 =?utf-8?B?ZGVRSkZuV0FQWlRFWlY0N3NEWmp2ZWN6T1huRDBUTS9BT2FzQ1BRak1OMWtR?=
 =?utf-8?B?L3E4NjZYN2FkN0VyQW5vUUE2ZWxnVTI2RnB1MTVrRHRTRW9PckhqK01aUnIr?=
 =?utf-8?B?L0d3VHU5dFZSbTVreTJaUVI0YXVLbzZpM2JzVGhnUG52YWdoZXlCcWJVVjBn?=
 =?utf-8?B?WVYrcmpnWURTc1A1Q3MwVG5PRjNsblRsRU1zSitYWmx5Zm5oSUpabFVWTUEw?=
 =?utf-8?B?WE15dmxOZEwxdFl0SjZnZExvYWVlY1ZIVWk2Q2kwMEN6NVdoUktEYmhoRjY4?=
 =?utf-8?B?NEtRUG1zTU1seHpneVNsUkhOTUdFRzZvT05QRHk0M0RNaFZXMHlXSTJqWmJt?=
 =?utf-8?B?cjVEcWl2UGhEWkNRVmtvek5iUTZVVi9KRUErdUtXVytrVUJqY2RPMWVhZEs4?=
 =?utf-8?B?TUlIVkRHSDhCK25vVzk2eXpNT3pvQU5zREFrT3dZTjIxZDdMNVJBaEtJUnJ5?=
 =?utf-8?B?R090aEt0V2lxNWtIajFGaFNobGxqRzhRQktOeWFIemJUV1k0QkZGRzV0K3FI?=
 =?utf-8?B?UjZuWFRvUFBRZ1h2b1hEYWdaSm9PUUVUYlc0TFpGSkhCVTllM3pMUjJkN2Ez?=
 =?utf-8?B?S0cySWRwQ0dVQXo2aDlGa1FuNVNLU2ZrWEFUdnc2bnRqVTgvZ0RZRFltNTZB?=
 =?utf-8?B?TVhHMlArb0d5TGFxbU9GNDRrbCtTYXQwdUdURjhvUldPWDAzZFh4OXNEaS9C?=
 =?utf-8?B?ZzI5VzF3aWdKb1M4RHJjSDhIUkZibHIrdTg2UzlBUVRNR0cwWTM2QjhaSWRx?=
 =?utf-8?B?WXg0dW1QSVVMTG00M2dUVTBKQ1c1SjIwSWZ4ejMvSXd4TUdHY1lzQUVoWkdN?=
 =?utf-8?B?K0JxV3NCdHcyNy9vUlp5QzlMN29iNmx0Y2t3NmZIOWtzMDlSdEN0cmdrODJt?=
 =?utf-8?B?TUVlMUhUb0dmc2NaY1B2YlJmZ3FwZG03V1E0eEszbmZNc2dHVVU2d2tlaENP?=
 =?utf-8?B?MnU5TVY4cTQwdFovTXhMTks3aC82V2g0YzE2MWt5ckg0QlNRSE4ybmg1YWtC?=
 =?utf-8?B?OGxLaW1rM08rTG42L0ZMU2JaVitKbzh3NXQ2VUFhUisrRjN3YXNlb1hwVEN4?=
 =?utf-8?B?VjVkbjlRaGhhWFJXTUVWelY1NjVtWndiVlVkODVxbUdrMjZkM1hIQXRORVJS?=
 =?utf-8?B?aDl0alVlT0VtK25ROU8zMzlIWnplcWhYZ2hrdlYzN3VRand6WjV1MmlMUGJQ?=
 =?utf-8?B?UWE1aG41bzZWNXZPVW9hZnBQQXVsaGNDOTJieHppeWRRb3VoNHNnTFZnVE53?=
 =?utf-8?B?VXZzcTZhRitPL2hBT3E3NklaL1VoYURTOTY0cTg0N1M4Wmxncy82T3lGWEQ5?=
 =?utf-8?B?ODR6aFBRWDA3Ni9nSDl1dDMzSHI1azAwR1ppdHY4TUpTaXdaczdRNXlRem5q?=
 =?utf-8?B?MWJyOUk5Ri83a2M3eHZvbmpNN1haWnNHaE9BbWV1UzhiN00ycjlLaWFSUlVI?=
 =?utf-8?B?dTZPMGd0UE9wZVA2Wk1BQWFkUXRlV0lXNmtzU0xkN2RsQWRHTlh6dTE2K0l5?=
 =?utf-8?B?eXl0NnhLQmo4dHMwa3l5UG55OG9hU2FkcTFaV21WcjM3anQ4VHE2bmp3NjE1?=
 =?utf-8?B?TzBhMUhWSE55eWp3d04za0ZvM0JYTmdjWm5oZXFTOEtRcjlnUzkydm9EUllB?=
 =?utf-8?B?UWhHR3hWZitZbVpCbkdOeXJlallpWG5YdnBhVzdXRkZISEpMRUtzRkFFRnI4?=
 =?utf-8?B?WUhEWFRzTEg0RVlsU3B1NU5LV2lZaHk1YjMvVE80NjlhRndQMll4Y3VCS3U2?=
 =?utf-8?B?YSt2ZzdnUm9iWGFWRUM0dE5zNnhtb1JiWHk5aE44T2NmNS9Vc1BaODF6dzl3?=
 =?utf-8?B?cGFUeGtvMkVQL2JOVFpnOFkvbXJudGJZakpJaHJDTE42YUZGdFIxMW00RzZt?=
 =?utf-8?Q?f2YjFDyB2gfRKUKc=3D?=
X-Exchange-RoutingPolicyChecked: DcsCd1graCxXInnZAsR2BqcjYtBlZabhW/igfYODBFppbyEHBe+eDBGoiKJh53a3smFzF4nGbf3eKdNLVq2KgUdegweKHR8GE8OGAT7vx5EuM6Gh6jPUwn/keQgcVgAMIVHmPLGSjZWW8gNa2Y7IB3+tNzs2p6QagNvEtgiJLAjX9p1GGcj9KSLbvmU5pN/pNsSXGdORaxReNdXt67+pJ2PRFNcDT1d7hZy61H9f6jE1Q1wgmYg8VcrsksNEyhIPn/7mnQpgKL6R/OuxEmHn/KIL0svWnZxQ4pq08TDhkXs4lTGv1l7F8Xu7Uaps4caWj7BIctpfSUVvRU3FOSqtiQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: abf0f81c-a5a7-4d0e-2084-08df59b40f5c
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:29:59.7101
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hX8l4iYuilVRA0cGoqB5FV5k9+6YwvecMrRvlIqIF+e8fjep3C+acIgvxJ/tr4zrPKFLLTEFoZt3sFz3fQtbBcaFsyceILEFaE4/aAHvBBw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5156
X-OriginatorOrg: intel.com



On 11/30/2026 10:36 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/i915/dp: unpopulated dsc.slice_config in
>    dsc_compute_link_config()
> --
> 
> commit 176a3332a1936ecf21e99d8e8823baf30a8ec05e
> Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> 
> drm/i915/dp: Account for the MSA WA in SST link config selection
> 
> This commit skips SST link configurations where the MSA placement
> workaround causes Data M/N to exceed 1.0, for both uncompressed and DSC
> link configuration selection.
> 
>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
>> index 4d871343b902f..4d286fef7748e 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dp.c
>> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> 
> [ ... ]
> 
>> @@ -2590,6 +2625,13 @@ static int dsc_compute_link_config(struct intel_dp *intel_dp,
>>   							     dsc_bpp_x16,
>>   							     bw_overhead_flags))
>>   				continue;
>> +
>> +			if (!intel_dp_msa_wa_link_config_valid(intel_dp, pipe_config,
>> +							       conn_state,
>> +							       link_config.rate,
>> +							       link_config.lane_count,
>> +							       dsc_bpp_x16, true))
>> +				continue;
>>   		}
>>   
>>   		err = 0;
> 
> [Severity: High]
> Is pipe_config->dsc.slice_config populated when dsc_compute_link_config()
> calls intel_dp_msa_wa_link_config_valid()?
> 
> intel_dp_dsc_compute_config() runs intel_dp_dsc_compute_pipe_bpp() ->
> dsc_compute_compressed_bpp() -> dsc_compute_link_config() before calling
> intel_dp_dsc_get_slice_config() to fill pipe_config->dsc.slice_config:
> 
> drivers/gpu/drm/i915/display/intel_dp.c:intel_dp_dsc_compute_config() {
>      ...
> 	if (!is_mst) {
> 		ret = intel_dp_dsc_compute_pipe_bpp(intel_dp, pipe_config,
> 						    conn_state, limits);
> 		if (ret) {
> 			drm_dbg_kms(display->drm,
> 				    "No Valid pipe bpp for given mode ret = %d\n", ret);
> 			return ret;
> 		}
> 	}
> 
> 	if (!intel_dp_dsc_get_slice_config(connector, adjusted_mode->crtc_clock,
> 					   adjusted_mode->crtc_hdisplay, num_joined_pipes,
> 					   &pipe_config->dsc.slice_config))
> 		return -EINVAL;
>      ...
> }
> 
> Because pipe_config->dsc.slice_config is still zeroed here,
> intel_dp_msa_wa_compute_m_n() computes dsc_slice_count == 0 and
> intel_dp_msa_wa_active_bits() takes the uncompressed (!dsc_slice_count)
> branch, omitting DSC symbol cycle padding and MSA_WA_DSC_OVRHD_BITS.
> dsc_compute_link_config() can then accept a compressed bpp or link
> configuration whose actual DSC Data M/N exceeds 1.0 once slice_config is
> populated.
> 

Ack, the fact that is_bw_sufficient_for_dsc_config() uses 
dsc_slice_count but never uses it tripped me and the LLM.

I am yet to check why that is the case. +Imre, do you remember?

For, now I will be flip the sequence so that 
intel_dp_dsc_get_slice_config() is done before 
intel_dp_dsc_compute_pipe_bpp().

Regards
Chaitanya

