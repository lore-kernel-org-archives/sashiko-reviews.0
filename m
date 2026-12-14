Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258438;
	b=L6nTXbiWOP14fF5VZNVtfwmz0JNbAp8MINFdWMELKpK7miQNXmL7/cx4+akkroBKOkik
	 65wWkgMsLHEWOlxVy4f6yvyK5/Inr5WoTwyHi8nyb9YNMAAL6x77PjpvMzbLPta420D8E
	 15Pl/aLfchFP418iUgYn7YUaXQH37wS8b+ZHjj3pnQky+e7AZlYejV/A2Mq0MONdvQJmK
	 VeBMtsxeFHDBiTRn7y/qdRSA+k/HkUmB3mhFXf7AUYVBupH5OrcQ1mw86CeB9vKs7tbEN
	 R/0/wx1jrgWQw8WwCOTITOEsbRQGOJXiBQOllJYuorWiALJqYHiow8Mxmap6f8+Z7og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258438;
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
	bh=7/vw2ZJJ31mkKvUb2jTCJ8eSR5KdQoxkLYqD+egRPds=;
	b=1oj4Qyo6HsHrJvArVD+Gb8Fwhu5XxqKGYnanQoUn3kozQ/RU3fVD1QTP/GAuLdgIjran
	 rRPvc+JKrBGvAJp3s/hUWSHQfdVS4pQyGksfgwogVzc3k8cnigoR/6/NSY9nNkZCj1JO8
	 fpn+jz85TNLiRqs+QHGakdjX90Pw/Ad5sXJMJUlyDsXYt7BoOdKG0zVgPwQzVIUNV5HOF
	 soepzDXFsQmWM7WlSEzIeuKR7wzXmWt5GDWEibCckqaM+GfWWdBnSoxgkZODClckHKmCR
	 NwPJuAITmx5tAgo4ZYDjfxFtMsw20+PFbflUEQFE/tvVW84P+ERg0tN+GuIqvRFiBew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gabnIBT3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838C4606A329
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 14:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838C4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gabnIBT3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797258438; x=1828794438;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=7/vw2ZJJ31mkKvUb2jTCJ8eSR5KdQoxkLYqD+egRPds=;
  b=gabnIBT3rBNZmRzXZWtE2J8mXLlbRzX2f3qVvRTThxejxaT9ve4NcbMp
   SjsKJSiloxK4uWmHYgkJVMqw1aSvWrVcsPySrChCUqaIHxb2DFNTNyv70
   tMl3tlLV87ofs0M2wtuf5Ilcqa80Xwmn7NRm/1D8oQMaLkIpe6cWzqpWM
   5qkg72BctnTogwHey1SimgBkLuqM5ZgD2sSkSzVXUbD7009WNx9mFYNVM
   E0SN+8CvK8n5Hj6zWwPh2yAxQ/1kg/k7UXl4QZNu+U9+HX19Ai2MBosGt
   IkOtKqjjKBYQaxFe3oehby32GMLQfCnookPGuOETuUsoaZZ4QTpEpg4nN
   g==;
X-CSE-ConnectionGUID: ELXHRPrwQeWyTXF+9aLQAw==
X-CSE-MsgGUID: 7tJAmKULS3qoM9u29BFuWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6197479"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6197479"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:27:17 -0800
X-CSE-ConnectionGUID: NB/xK5c6SciGJWxZ56KLAA==
X-CSE-MsgGUID: zydsU32jTauIDpu3JPf/jA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17115660"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:27:17 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:27:16 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:27:16 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.11) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:27:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YvDyzwcTiguM/fAdGDjfZkHzjgqGlsg2xL2Y1bHTx8zTIiyMoJh4OA5g5ibTOBE1k/jm/utzfgRWksGiutCWBku6+Sf6bhrPMb6rhjReaQCFw50MXgaXQiFTo4QMwLn1/w4aNV7STvrvWsz87Z3ftoXKpQvlkPfRRXve+f3D8a1izj7kwKjM5to9uEeEns9zy6RT4CmbUvVnNUUGRaqLH1gDmPPlr8T8/fW0pVNkTaOF2jcoWK0VQyxMPcGuofPQGTxzArfiPO0cQG/j4JahU61YwVwYlD46BFVdZHQW+bVNxQx+NGltr/+xGHP0qW7YAGbQGnlUu+HC77VqqBjSdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7/vw2ZJJ31mkKvUb2jTCJ8eSR5KdQoxkLYqD+egRPds=;
 b=EHWJFG1zLZBJ42Wv4SvSwF/csR2f6sudFfOA3cugSFHENB0nFcWsDVry0HYKXvi6DAwq8DGr3JQEoaUQQ+W+FLYOVD3KVNa4AVpABGWpZcKxKzUqRpdQx7w+odf6+yDvcS8qmWy1KiuwFdejIYrDdRtPLtJJjH7epmduXy04pGZcFn0pBExBp0N30rbG9BjpO5iay1g5Kcw47L6LGmzU+OcqSADKsx3KEsGekkiRbNTkfEoPYlKwR4jKkaaEkigDdxfroLS86YcgG8Y4LrK4CVUJIl7YEQvV1ytmA9s7FobQEm/cNqs+/o1A4nXf2rjqugTvShYqvzinC2y7CAON8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by CH4PR11MB508343.namprd11.prod.outlook.com
 (2603:10b6:610:523::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:27:14 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:27:12 +0000
Message-ID: <725790df-29cc-45f3-bde3-2993c4b0661e@intel.com>
Date: Mon, 14 Dec 2026 19:57:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/8] drm/i915/color: Pull the plane's colorops into the
 atomic state
To: <sashiko-reviews@lists.linux.dev>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
 <sashiko-outbox-260731@kernel.org>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <sashiko-outbox-260731@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0263.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21c::10) To LY0PR11MB357627.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|CH4PR11MB508343:EE_
X-MS-Office365-Filtering-Correlation-Id: 8989a1eb-493c-4ad2-6dca-08df59ee5814
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|56012099006|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info: 0UQVqr2651r9cocasDjT2+5N20jb4hvUpjUs7T4VGgQqsnpBj7uNlhrqWGDkr1qHqyV8DEaa8e/Z8p4U28u36SyN2uP/Nlmz7g4QRC3Kma1qXvHijlRJ39uh+z6ISVZKBCTbmOHmSuRlW2QI9xG8D3h59ZNJQXjX6b/aGBfJHNqA8kDWO2M0GXmfy8gtjiughe3EJU75G5VBxoU/Ib98p7Wk3ZzyObdbsORDM9x+8b5BW0zQ5YgJqsAB7YYgWB4kCLh/PFBtGk3OTPK3XQdtGqkkY/yH2m5Ivda8VtI0+DyFZGBQPL/75KnzrgKvgu+o1wHVNV4RR4wo+dsSGz4bmJY9GwuhdNYfZlYZlNZBMKqyUZvdyNsZ34QGxKWNz69TO1ZIxlubF8zMPHSFY4rmgIlDXhD9BnkM0nycTs3lZFPkx64Dxv9K3izBikJaMXY2k8+5iuezSaHL4+zxwtVLuMdRwNqb/zhvFKFP6CpGd5oMULTKkpFgM30GzubeVjtbQjMyzwQG6uaJWWYN/jysARnXujhHadAW0XLmeZtpwRU4tgGEWsAWBJErrik7nbAdpmLZgA5qDmk0rC0MuE9mNGwlTOqj9FyrQGB/UAKIDnCq3LnBG6ta+HCBfmjGvc17G/9f++R8j6BuVj8SklYaWZmyRPIsYmd3NdYZbeEMlWo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR11MB357627.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(56012099006)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cW5XNGVDalh4SlJ3UWhPbnpIRGhwMXd3MUt0Q0NVWHpWL3VBVWdTU21HdmY2?=
 =?utf-8?B?UDROYTFyYjVCWjRzYjV1aU1ybHhGZFp0bG1mOEFXT0FwRmUrNWkvb0dqK3Qw?=
 =?utf-8?B?Y1JkakJ4bkZjeTJhbXR1eWY2NUd0ZG5ocHhZZUhQNVpGeDV5b1JlQ1VFbVNS?=
 =?utf-8?B?QUN1ZC85RFBsc29aZjd2NTF3YklJbjFKY0RnU0tISjZ0MERWY0N5a2RxeCti?=
 =?utf-8?B?bk55U0o5UnJISlNYVUNNb1hVemVhNzc4YWZ6ZE4ybzhKVUg0eHErYWZzSlFY?=
 =?utf-8?B?YUJFcE9adC9GdHluSVBTeC9JVjI4eHFvWE41WkRxZ0FLdkJGZC9RcFN1WWZH?=
 =?utf-8?B?MkZSLzFFVldFRFQ5V01qQzlLWEVmU0xyNGgxNWR4MzFORUY0RXVtMWd6Y0ZG?=
 =?utf-8?B?c0hxOHo3QTNxRmtmdzhFSWdrVGJzTExoOUsxa2I2NkZwaVh1ZFBCZElBeDVL?=
 =?utf-8?B?alM3T3p1K3JXdDhnZUhLK0tVVXEzZE9CU2NrUG5UNjJaamtYQ0dlbWs2blRi?=
 =?utf-8?B?NXlwamNiVCtXemkwQWwySlBWZTdtSklRUWQ1YXA1YnJHNnVOeDQzLzhmYnRV?=
 =?utf-8?B?R1VNeEtsREFSRFRvR0xnT09XdWRWVzBBUGpnTkl5YWFTZGwybkdPMTZ4OWxj?=
 =?utf-8?B?dVU0bnZxQXR1WDRsekpDYU9iYTFDOUdCNzBXcjJqazRINUIwUGUyakFSaEpX?=
 =?utf-8?B?VUhqa1EyL1VvdTVQLzZibldyejF1eVJoZjRWcWFZVUI2ZzR1aUNZeVJIY3h5?=
 =?utf-8?B?SWs2Vy9oVkdLZlpDTEl2NGVFOWVBOWQzekcxdFMxc2RPYy9SbnB4djRmNTA3?=
 =?utf-8?B?dFhzZDgySkF3dVIzMnFSc1g0ZDNxS0YrazZzZ3lNK3FCSkM3NWZnTnBLakdP?=
 =?utf-8?B?TTdEODV0dmsrNm1VV2xNWG81elU5aFM3ZnJUTjByTGFRL2d0TGF6bXV1cjZT?=
 =?utf-8?B?dUdpOWJ0UGtWQnp3QnpMTlRjMVhBTGRkTUQwSUxQKzBXOUxzMGNwS0JEOWo3?=
 =?utf-8?B?cE1kOVNKNjRKNU9WUzhuR0QrcnZYVjNKcUtpVmV0TnZDc1RGelhKQjRCTldL?=
 =?utf-8?B?ZWZ1R1ArcWJwUDY5QjJIQU8rT1ovRjB3KzVTUm91R0VEa2dETzVHK01RVWxi?=
 =?utf-8?B?MFFSTC9xdkVoWVV5VSt2Sk9Kcm5HclRZWGNYeHViRHlGU0FqRXBUQVBNYTlv?=
 =?utf-8?B?RS9samRkcExjeGFlMklWTlAyZXZjUVg4MFQvV240M3FlTGhXSHV0SmhuQ282?=
 =?utf-8?B?SzdlSm0rOVhPUGtaS3dweHd1cjljWTgrY0dwbkFWbzFaemVNSENsY1ViRThn?=
 =?utf-8?B?TGd5Q2I3Y3FQRkJFaFdETjdyMWgyVXBWa3dzSjJ1Vnc4RVZOQXJ0TmgrcUhI?=
 =?utf-8?B?YWlMdmVwK08wckhJN3ZqRVE2aFZBMTZOcE1JUUJTWFNZS2szS3k3U05jaHZN?=
 =?utf-8?B?TGVldHF1SXJieGJNcXhsUWl5d1lZVXN1eERyK1BYd3A3WG8zaTVkZ2hGSEFz?=
 =?utf-8?B?UFA1d1BUbXlBMlA1cXhMbnJscFZQSjBVRzNTaWpNL2FmdjhEUS9uMDF1RmI5?=
 =?utf-8?B?S09qL3BianZBWkpFa1oxSitJcGY0bk95RDZMck11VWZ2QTFNekF1U3BuQ0dw?=
 =?utf-8?B?SEFyTEkvL0F1NTJqUUtCSzcyWlRNbCtvdEFIdkFmMllkS3FFVFJQM2FRTXAr?=
 =?utf-8?B?YzJEcjZmeGM4U213dnR2RnJWZkhRWThrcjJiVkhGZ1RtY0xVSU9tN2dDb2FC?=
 =?utf-8?B?aUZ3aXlTeWFRaHVkOVA2QVBVVERUcHY1WFhMTk9WL3N2U0sxclZZU1pCQ3VL?=
 =?utf-8?B?c2RNK0lTYUE2Q0JRUjg5RXVUZDlzZmRyN1BSK2trcVVPQlo0Q3lsQ1hzQVM4?=
 =?utf-8?B?RklXd2hGZVBYQkU1a1BPUS9WS1hOUk5vTnBNNGQzS1hkVDZHR0lXMHhDQ2w3?=
 =?utf-8?B?ZWliVm9pTytHNk5OM1lMeFVaeWNJa05TTUFSZHJOc0p3T09CUitTMDMyV3Jr?=
 =?utf-8?B?bEIwejNmZkFoeTNQSGs0QzR1VVc0Q0N4MHRkTkJRSmxLd1ZMQTJWMGM0OGl1?=
 =?utf-8?B?c1kwT0c1eHlRK1dJemlQc0ZLVFMwUkVrS0hYKzYvTkFPdVFvcWx4TnlETVox?=
 =?utf-8?B?a2w1UHBQYlZhMnNvWEU2anlwV3grdnNSOE1Ialk2NmpXY2tJUnpLbFRIUS9a?=
 =?utf-8?B?ejNaUnZxa0ZUM2IxYjNxN2h1ZDRYNWZVekM3eDZudllYcHBHWmZueHVoZFBt?=
 =?utf-8?B?azlrVUhOM2tXWk04dzZuZ3VtZjBlTUViL2VKTXB0TVM4UE5UKzJCbmJKdkZh?=
 =?utf-8?B?a3hvUTkrTVNpVHg5VmJPejhSbU43K3ZUWGpGSnZMWUdmVlBoTzFxOU16VTZu?=
 =?utf-8?Q?raOC4xi7sAXdmVC8=3D?=
X-Exchange-RoutingPolicyChecked: ZUJJXqaGEEIYZoHzqo7OdTwZO1xd5v0aXti28sy9P8HMHtbiYpuB/PeB2vVgLlOsazaSN2i/5sPG/1QQRn6WzazW7UVV390Udl3hhvI8VeoOgfoZBv3CzkAJZ67/0F0eVU8oZYfPfD2t8ALp/faywHpsEJn3rqQMSqkFOddVOB1rle03p4pnHomYJggzNKOIcSQ96fCgLMetT+tptUyLzP/aN/GE0UKdyHaxq4VBdtd5CtkZOGsO0rySiK3lW5HGdBxpoHURIvu+xkdvGqWpwm8p7WNteduBdZAgzxNJMkuzP6ByUvz66RVEhTg66nMtqFg59B2+BMRxE+R+sLaWFw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8989a1eb-493c-4ad2-6dca-08df59ee5814
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:27:12.7500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3sQLxDNAlnzrnF2VEztkap/khldZo8/ptfIJuiIE3sbDUGxaKoKigR/LAFh0r96my2FGOrta/OwwH0SSpDdY605qkXgSYYeObeSDfXkhWJY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR11MB508343
X-OriginatorOrg: intel.com



On 12/10/2026 3:24 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/i915: per-flip colorop scan and allocation in
>    plane_atomic_check()
> --
> 
> commit 1968d13321a9033617b11f71e61642f85b2079d5
> Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> 
> drm/i915/color: Pull the plane's colorops into the atomic state
> 
> This commit calls drm_atomic_add_affected_colorops() in
> plane_atomic_check() whenever uapi.color_pipeline is set so that
> intel_plane_copy_uapi_to_hw_state() sees all colorops for the plane.
> 
>> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
>> index 4a430d6a0ba98..6e122eaf0b06c 100644
>> --- a/drivers/gpu/drm/i915/display/intel_plane.c
>> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> 
> [ ... ]
> 
>> @@ -994,6 +995,13 @@ static int plane_atomic_check(struct intel_atomic_state *state,
>>   					   old_primary_crtc_plane_state,
>>   					   new_primary_crtc_plane_state);
>>   
>> +	if (new_primary_crtc_plane_state->uapi.color_pipeline) {
>> +		ret = drm_atomic_add_affected_colorops(&state->base,
>> +						       new_primary_crtc_plane_state->uapi.plane);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +
>>   	intel_plane_copy_uapi_to_hw_state(state,
>>   					  new_plane_state,
>>   					  new_primary_crtc_plane_state,
> 
> [Severity: Medium]
> Does calling drm_atomic_add_affected_colorops() unconditionally here add
> avoidable per-flip overhead when no color properties change?
> 
> plane_atomic_check() runs on every atomic commit, including plain and async
> flips.  Whenever color_pipeline is set, drm_atomic_add_affected_colorops()
> walks all colorops on the device and allocates, swaps, and frees duplicate
> states for the plane's colorops, repeating the scan per joined pipe.
> 
> Since plane->mutex for new_primary_crtc_plane_state->uapi.plane is already
> held and protects colorop->state, intel_plane_color_copy_uapi_to_hw_state()
> could read drm_atomic_get_new_colorop_state(&state->base, iter_colorop) ?:
> iter_colorop->state instead of pulling untouched colorops into the state.
> 

The core does the same in drm_atomic_add_affected_planes() and
drm_atomic_helper_duplicate_state(), so I'd like to stay consistent
with that. I haven't measured the cost, but I don't expect it to be
prohibitive, so I'll keep the current approach for now.

Reading colorop->state directly could also become a footgun, since it
relies on the plane mutex being held and nothing enforces that.
