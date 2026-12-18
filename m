Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797555856;
	b=BHEXJHbtLf8nwddV1Ii/mVxUWlFdnzjDlZOjsE8p5PnGRmxyBQHO6Q5LH5VkowQm8Qmv
	 ePBJK21N5TwWJAnHHq2TCrXdD5GvNC6hiNN/2ZlrX4iZ4LxqZBTw1i8/CKdgUQDq4ybHY
	 LTe9TBRKFzzeUwxE3iJUwK/lmp2kaDq3Ujrbx5JsaXYSg94n4ClQuB8FxFt569470J3Oc
	 pY9/dXynVKKJSZHwCgrTE0tghqfM0t8NPvuKEGwCssRhAYWmtQeXYySj326tZdurR/JWL
	 wX03DmjmbsB0Crn6q+rmJTT+PmN9ifF/nlq+FlCadDg2ldaqRl0ufFP16pUQmMtggtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555856;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=DeXmUH8sE+8fIfGc8YwwxJ2GWgEeXU/ezXQvBU4gvQk=;
	b=NJoYB6F3TpDtWkYm4uoXoQjSIoNWIUwJeVw5MkqJxJ8OQUEDKu2OElbJcmrKqd39d9wx
	 nhSdgHDo8ilO1ANJu9CUrhGCViGNmGkU88S1BZW0OzEZG6Svjew+TNJfewZ94RHzXd6EY
	 G3cqG8fX79h+pV3venk6/ibCzFK+gLS0rkmaDBzB0mrU2b7O+IPhgnRuJF4rn/OUh091S
	 yjTA9haasX4O09iDTPCJQosNGGgwoTwcTVBZG7i9/fA+W7zqld8HMK7INp9A/1WNbtz4H
	 0ZZCVqmp+ji7IOyl7AL9MvZVxQe7zbUlRE3IKyYPBQg+Tthz4Rh+p5aB7Ojo0GBsE0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K9W71aMl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A75606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K9W71aMl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797555855; x=1829091855;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=DeXmUH8sE+8fIfGc8YwwxJ2GWgEeXU/ezXQvBU4gvQk=;
  b=K9W71aMlk8u5Sf48Hdbb+GvHpiB5T8AHJPCnzo1ACbTN+B9LxBuLmNwh
   N2J1hdcVE88pez2IaE5nW125IGgGVPDrMfH5XtfqnPWTz8JfYw4Lj7MIK
   7cjTts1/IBsEZrCWQxxXLBBJ3ldWXGwQ232ljoq+eDBjqTo5YJBti47Kg
   S/kjc4hqlDZvEFkgnXLvZgo7AcYIfceJf9SzvcVVJldYO6EB8fgM3N4pD
   BUu/3RmT+o3hI1GV91/O8ADKgUdQtUqmQFRJgmj6fXRIe+dUBc+K7mb2k
   DH5uFbn9+2r8A7DEuw7/99Zwxpc7nMSIjyv+u0/isvi9yTznTiNdtewYl
   w==;
X-CSE-ConnectionGUID: MTMgXdFHRpGYsSbgEGqjxQ==
X-CSE-MsgGUID: kBwxjljKRoKyUesdVUq8aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6646208"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6646208"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:04:14 -0800
X-CSE-ConnectionGUID: fSO5IHPDTo62KLKMpWen8g==
X-CSE-MsgGUID: Hfob+i0ETUiiQctWevBQpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17755078"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:04:14 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 17:04:13 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 17:04:13 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.21) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 17:04:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IiQ1/ZO2lLPsy9jTKG+ZPSOaVUwkswp9FThajdKdN+YEoxm3AWT7DAP5fhOvuhGgM8udlJ4Jc28erB9fL/O1bJ15p2M5336jx0r/xsD4aFaH8Qq0YcnLgnnaNxccsVVBUZ+381Bvyr2nf/nhtPEpI+jcjYFzGqlr6My5aYJQeI09Flb1xRW0YX0/VD4AooswAwUy01QvSyRs9TWT2yIQCqYHmcvDWLOJn5eHi5ETfADDwreaHcyj67se0Ndigl+az5e/GyxdLWhgdqvZfcJKyCIWnAUAoyO1Bywu51RN16Z0RKz2komV/ksxU8BZmMdmScvHHCacZTva+pIrsLkMEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeXmUH8sE+8fIfGc8YwwxJ2GWgEeXU/ezXQvBU4gvQk=;
 b=keAr2jOrozGSvcCZKxumguw+hzC5aZsQv169kzvdr/Z2N2kSX/Oo+VNgxdCJo4DPt/1O1y0XDFFg05REcGYG04QUpBxtvoojmqhjYULC/IbePOFoqZB4OIy8GN0J+eK7CPxT/QQ/WvuhEFHKktc2DMK5TWQTYI1a96A/seQfamUxnBqUevAyfqBV9EEL0uk+ZmMn2PPEPR+epaRQK0ywiAa6jxMDxH4q2zzKxpu5yZDTyGtqzP5Ug3gHQ9ugxNBad/Pq2nwA+AHxNXotVLgoWg71s7oV/ObkzANJv+bAaXvIJALt4Q+ams8T8Ggto/E3dVen1tUdODpx3yEYB+P9Hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by LVUPR11MB9835.namprd11.prod.outlook.com (2603:10b6:408:39d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 01:04:06 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 01:04:06 +0000
Message-ID: <2531f4ba-a3b6-4435-bc1e-b466829b7f06@intel.com>
Date: Thu, 17 Dec 2026 17:04:04 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 5/8] ice: use struct timecounter for E825
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
	<intel-wired-lan@lists.osuosl.org>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
 <20261217-jk-e825-e830-timecounter-v7-5-b2071436060a@intel.com>
 <sashiko-outbox-276282@kernel.org>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-276282@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0339.namprd04.prod.outlook.com
 (2603:10b6:303:8a::14) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|LVUPR11MB9835:EE_
X-MS-Office365-Filtering-Correlation-Id: 70016d79-e31d-49df-f461-08df5ca2d04b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009220027099003|261009221727099003|261009223027099003|261009223327099003|261009221227099003|6133799003|5023799004|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 8+E4sLCHJF8f7OVtvmLvifIUnY/vhJaFjDzaEhA9vhwAEIrHNhsBkJVOa+gz4VoXmZd0BUMKOy9VMEYhuU32NxqwYHveKquA0CtH0VuZlKh/hs86P06DjQ6wmBWONsaB1T3cHsQ0y5JTQvqMZr/K8IdMsLrVMx81DZZLZFmIXrzKTQwZalo4ELwHSjSXH9L/MDTs3l7rgGdf50Tsx9tEyqRzQsjKyykaaOZu+xxDUxyuSDW6jPl0+5BsSxHFOIxeo2f0nT4SG/sf0KkiC2pttuLcWx0RVROGIaofw7cO96H1c+mgaNL/BCe7iVHQpWBPTqc1vkyHvtnUSMhepWJ43eHxpLfDAj1o8G4LqApPzXpPPa7ywrLS8pDcYzPSshay91fxmkePhjKCjcxpiLGEIA2Ms5hGKMkyndlPLt0P+nxORj2h2R65d5I2c6/xMS4MOEz/Ssx8qcN7pih6WgfMdXHErKXJYQpUwQOY9XQvDJkSaszp3fSz0FCn1octiQKZ6GQiD6yJEbMH4ubtUjidVkstIBw/++hDTEZOjvXaChSoqbgUEPXy9yU/CdjHiSJNSSDeY65J2ZQ1M8KG5rTX6AaDVz0ZKtjqwJDT1elFaZvBETNSRhZvjnxNVUAcv5f+DUZ//mbO7KS5Xv2lhYwKqJUw8tBzVP5zzERWAbKroWM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009221227099003)(6133799003)(5023799004)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZmR1MGJubG1wcDdyTXF6ZDVCMkNPRlZHK09KdmxvYktmcDZ2VWVOZkhlQWd5?=
 =?utf-8?B?MVRaZU52NHcrcDBaYTNYVFRmMy85SWVMQ2xub0diMXIwdkFNMTZXQ0Z3Vnhn?=
 =?utf-8?B?aUNEMW4rOFVLY3BVNjh3ajh0L2pnb25WK3lBYnZkWE9rZ2hiR0NtVXN1UDZV?=
 =?utf-8?B?NUk5UEcyV3VjZHNSb2dML3BSR3dxTlJPTzdJSy9OVDJMKzZrUGhyalJtM3p4?=
 =?utf-8?B?dCtadE5xQUI1MjRVM2pnUFlnbEVWS2xGTlhkbDE5czR2OTNLeFR3aEVGd1FE?=
 =?utf-8?B?RTI2QVdRMkYzcGd3NFlxd25ud0ZRRlNjOWJicGhidmQvUm1IZ0NvUUZRenRH?=
 =?utf-8?B?NWxPZkM4cEZNYUtrWGdDYWhQRlJQMDBnVWlKMXhwVXBzYTdxOENUU0UwOGZk?=
 =?utf-8?B?dUd3TmFyT0VrdGxnTy9mcFJXMGo2MWdCaHBSTFYyOUtyWUtsdXZ1Zzk4Z2hs?=
 =?utf-8?B?Z2ttVTRSeGhlYjJtNHhab3d6S3crakphZmV4QXljd1NuWEtWM05RcEZ0Tjc4?=
 =?utf-8?B?cjFmTjZTYmVZc3haTGRZNytJWE9rZys5K3cxMWlnUUtJSVlkK3dJd1hjVjJD?=
 =?utf-8?B?NzZJUzQ4emxsWEZUeGZuUTc2TkszZVoxQjFzWklNRXRiNzk1T0NQNmZvYkVn?=
 =?utf-8?B?akMwM21zU29lRWFNbjZDVm5wMld3WldWVm81WnN3RUtiM0czWmFwKzF4Z1B0?=
 =?utf-8?B?OEs4Vk80bU94VEtSS2daWHhnMXdRVzJxVUt4VEFSZEVSZHNtUnF3Z2lld1Y0?=
 =?utf-8?B?RUovZkZCZ1IzN0NXdU5Sa01kZXZxQ0FGMkI1a1o3NG95K1UveG0rYUU3Qi96?=
 =?utf-8?B?MHNVSEkyNS93ZWpmd2xkSkI4aFhOeTVERGRSK3pLMHBHV0NIRzNqdVg4NGhu?=
 =?utf-8?B?b2QramR4ODlHYzE0SUJxNTlxMGFKdHkvM3dzOGpUaEs0OW9YWmJNb08wMk1y?=
 =?utf-8?B?WjBod2MrcEFURnUxS1I0cGdFVFI1QlczU2xwcWFFd2ZqbThNQUc4elVnS0ZU?=
 =?utf-8?B?ZGl3WXpRVEpIT3oxS0pjNTFsZTQ2RkNoSy8xTlN3bVFKdDlsVitpT3hFTkpn?=
 =?utf-8?B?TW9jU0l5U0F1aFV2bmRtWE1lNW5iZU1HWm1MbThjNytuWXVjdE5zcGdiOURz?=
 =?utf-8?B?MmNXTjk2aFdzTU1uVDQwQ0RkdWJzR09wQnlSZStRc25yclNTTjhyMVRUNXc1?=
 =?utf-8?B?aC8rOGN2U0MzMVlqUXlBRUIxVFBGS1djZ1JhL1JQL0h4QVFFcGdsdk5BNVNo?=
 =?utf-8?B?NXBZSFpKTStTdWhOaytvMEJOZnhlWkw2WEkvQlI4a0JPQmZjRkhadUJpZm50?=
 =?utf-8?B?cFl3aUUrd2tWKzJNaXFjKzAzQ1VubDc0U2JqTm1mTVBpZjdEWnpQaHZYbVUz?=
 =?utf-8?B?dXBFMjd4OVZDZHlTNkhsRmJHNGFGcktOV1VQNXdCYkFvSkNZenZHQVB2Wmp5?=
 =?utf-8?B?MG1YNDlUcUVuZ3ZvVHhGeEE3K2tzSTRKRHk5bnlRSTNhL1cwVTVlbmNIOUs4?=
 =?utf-8?B?cEZzcmRGS1Bab04wUUxVb0g5N29wRmRQLy9FWWNuWlJqY2w3Q1l5RXhXeTBM?=
 =?utf-8?B?MlRyOEpQdVIwSUhTQkdHNUhWOVEyNWdFb3Q3S1c0Y3BzQi9WMHlZZkRoYVNT?=
 =?utf-8?B?VmhPTjVWcytGeTAwKzJWWnBZcG8vZGpxU291ZGlhNng1ZS80TGt0TFovK09s?=
 =?utf-8?B?WmkxUlpNenZqZzBCeU1jOVVDRVJKZ1NUcTA3Y2lnWmFjMEg5UlkrcFpJdHVS?=
 =?utf-8?B?V0JTaWtsLyt2ellNbE96NWFsb0tWYkd0S0VvN3I5dkJidTdyRjBIR0pJbVZq?=
 =?utf-8?B?bFZhN3FpekNqQ21Dejl2eFFwSGFLWEtFc2k1d3VUUmQwcEJDNlRkRG9xTUpP?=
 =?utf-8?B?L1NqMEFtTkxVSW5KMXhkVmtZMHQxdUEvTEsycm1vdnNrWEM2VGNWWlRPTXF2?=
 =?utf-8?B?WG9YYThMS015Q3dna0RWQWF3WVhpRDl3dWcyN2hiR3dCc1p6SWN4Q3YzR1lH?=
 =?utf-8?B?MitGQTVQYzBGOUhsektPZmFxeSswMENKMDlSSjlzL0c1ang3RlVkRVB4L1ZD?=
 =?utf-8?B?U1ZUaFE2bXVtTmFrQmxwaXVnbUt4K21wSjJiTjFBRTJpT3ZOSVpzZzlPZEsv?=
 =?utf-8?B?NzNmSEUxbXZGL2FabktRa2RpU3JhSmtDblM3TldKMHRsNHo4QXA3RUhtMEl3?=
 =?utf-8?B?OE0yRW56WFFzc1BvOGxIZE9yR3hSM2EvVVRRVTdwR251d3VSTFl2Z1Rjd0tq?=
 =?utf-8?B?bkdIWlZLR0szWTZYU1dzWk82UGEzbEtZcWcxMHN0WitWdDFUMzA2YkxQUTJW?=
 =?utf-8?B?eE0xWEhXWStWbG5IY2NTZGg1alNIb1JGR2w5aEcvLzFxbzFUQ3hzQT09?=
X-Exchange-RoutingPolicyChecked: njaeIV0Po6zi30/JBlb9aw+63h10K01bRwgGZhZ8adiPgtv2c2f+dAP+Xbk1DzvO/GYU3wOWITa8iw5jaLvjpJVvaYms8lWgZB1tQz/9TsFh0pm6X+mDe9iwUQdAfq5tYO0HKhfL1Lm4hNVjw0Ki8DaQ9EUm+H0eNegJf3tpGKEsBY0dYNdsY6SHz4h0xYWafVwPOXhauIdyNcYkQ/xsXh51qBSEKzn/8gI9/eCulOZRu7gpz4nBoMsFkUVN4B+024EeZMXCcN7r8PjF3TLoAXnfzp7e1OJk84dw7U06qbU8atlOfBwTKokbKGO6VBznljIC0Zi4L3fJSkBk7aS6gg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 70016d79-e31d-49df-f461-08df5ca2d04b
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:04:06.0719
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tmBA4qMrSF4XGpLak8B1lfcC/LoQN40Z3M2pjtpKKoYEevO8aq7IUiKIF3/TUJN1Vni4c4ohfaq2SbNm8ZE/koBtrT1/a5W9ruZ2Q0YSa5U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR11MB9835
X-OriginatorOrg: intel.com

On 12/17/2026 1:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] ice: 32-bit cyclecounter mask corrupts PHC phase and
>   gettimex64_tc()
> - [High] ice: ice_suspend() leaves non-freezable PTP worker running in
>   D3hot
> - [Medium] ice: ice_ptp_gettimex64_tc() ignores ptp.state and
>   update_time validity
> - [Medium] ice: missing adapter->ptp_lock around perout config in reset
>   and release
> - [Medium] ice: unlocked ptp.state TOCTOU in settime64_tc() and
>   adjtime_tc()
> - [Medium] ice: unsynchronized phase addition in
>   ice_capture_crosststamp()
> - [Low] ice: reloading phc->use_timecounter risks -Wmaybe-uninitialized
> --
> 
> commit a5abe7c40c6b561986aa65f0801f8c1dd94277d4
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: use struct timecounter for E825
> 
> This commit switches E825 devices to track PTP time with a latched pair of
> struct timecounter instances instead of adjusting the hardware clock
> directly, avoiding E825 PCS timer sync failures.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
>> index 29be4c7c7d930..469b1fa86e119 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_adapter.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
> [ ... ]
>> @@ -60,8 +72,18 @@ static int ice_adapter_init(void *priv, void *init_param)
>>  	INIT_LIST_HEAD(&adapter->ports.list);
>>  	mutex_init(&adapter->ptp_lock);
>>  
>> +	adapter->phc.cc.mask = CYCLECOUNTER_MASK(32);
>> +	adapter->phc.cc.mult = 1;
>> +	adapter->phc.cc.shift = 0;
>> +	adapter->phc.cc.read = ice_ptp_read_cycles;
> 
> [Severity: High]
> Can setting cc.mask to CYCLECOUNTER_MASK(32) while ice_ptp_read_cycles()
> returns the full 64-bit MAC timer corrupt the PHC phase offset?
> 
> In timecounter_read_delta(), cycle_delta is masked to 32 bits before being
> added to tc->nsec, while tc->cycle_last is overwritten with the unmasked
> 64-bit cycle_now.  Whenever at least 2^32 ns (~4.295 s) elapses between
> timecounter_read() calls -- such as across suspend/resume, where
> ice_resume() schedules ICE_RESET_PFR and ice_ptp_rebuild() skips
> ice_ptp_rebuild_owner() -- tc->nsec drops multiples of 2^32 ns while
> tc->cycle_last advances by the full delta.
> 
> That permanently shifts ice_phc_get_phase() backwards by multiples of
> ~4.295 s, corrupting PHC time, timestamps, and periodic outputs until a
> manual settime64 or non-PFR reset.
> 
> Separately, ice_ptp_gettimex64_tc() reads only 32-bit GLTSYN_TIME_L and
> passes it to timecounter_cyc2time(), so a periodic-work delay between
> ~2.147 s and ~4.295 s makes the delta look negative and jumps the clock
> backwards by ~4.295 s.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index 65a8846b9350f..c5ef49780e628 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> [ ... ]
>> @@ -354,7 +483,14 @@ static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
>>  		idx = seq & 0x1;
>>  
>>  		update_time = phc->update_time[idx];
>> -		cached_phc_time = phc->cached_time[idx];
>> +
>> +		if (phc->use_timecounter) {
>> +			cycle_last = phc->tc[idx].cycle_last;
>> +			nsec = phc->tc[idx].nsec;
>> +			ns = timecounter_cyc2time(&phc->tc[idx], in_tstamp);
>> +		} else {
>> +			cached_phc_time = phc->cached_time[idx];
>> +		}
>>  	} while (read_seqcount_latch_retry(&phc->seq, seq));
>>  
>>  	/* Discard the timestamp if update_time isn't initialized */
>> @@ -365,6 +501,14 @@ static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
>>  	if (!rx && ktime_ms_delta(ktime_get_coarse_boottime(), update_time) > 2000)
>>  		return 0;
>>  
>> +	/* The timestamp was already converted for timecounter mode */
>> +	if (phc->use_timecounter) {
>> +		if (rx)
>> +			ice_trace(rx_hwtstamp, phc->use_timecounter,
>> +				  cycle_last, nsec, 0, in_tstamp, ns);
>> +		return ns;
>> +	}
> 
> [Severity: Low]
> Can reloading phc->use_timecounter here trigger -Wmaybe-uninitialized
> warnings?
> 
> Because phc->use_timecounter is read again after read_seqcount_latch_retry()
> and ktime_get_coarse_boottime(), the compiler cannot prove it stayed the
> same across the barrier and call, leaving cycle_last, nsec, ns, and
> cached_phc_time conditionally initialized.  The same pattern occurs in
> ice_ptp_cfg_perout() around div64_u64() (an extern call on 32-bit builds),
> where tc_phase is also typed as u64 despite storing an s64 from
> ice_phc_get_phase().
> 
> Caching phc->use_timecounter in a local bool once in each function and
> typing tc_phase as s64 avoids the warning.
> 

I'll make it use a local to avoid warnings and clean this up a bit.

> [ ... ]
> 
>> @@ -1064,14 +1209,26 @@ static void ice_ptp_update_cached_phctime(struct ice_pf *pf)
>>  
>>  	write_seqcount_latch_begin(&phc->seq);
>>  
>> -	/* Read the current PHC time */
>> -	systime = ice_ptp_read_src_clk_reg(pf, NULL);
>> +	if (phc->use_timecounter) {
>> +		(void)timecounter_read(&phc->tc[0]);
>> +	} else {
> 
> [Severity: High]
> Can ice_suspend() leave the periodic PTP worker running in PCI_D3hot and
> permanently corrupt phc->tc[0]?
> 
> ice_suspend() puts the device into PCI_D3hot without cancelling the
> non-freezable PTP periodic kthread worker or clearing ICE_PTP_READY.  When
> the worker runs in D3hot, GLTSYN_TIME_L/H reads return 0xffffffffffffffff
> and timecounter_read(&phc->tc[0]) accumulates that bogus delta into
> tc[0].nsec and tc[0].cycle_last.
> 
> Unlike legacy cached_time mode, the first D0 read does not overwrite the
> error, and ice_resume() schedules ICE_RESET_PFR which skips
> ice_ptp_rebuild_owner(), leaving tc[0].nsec and ice_phc_get_phase()
> permanently corrupted after resume.
> 

We do need to cancel the work here, but my other attempts to fix
suspend/resume have been challenging which is why I pulled them out of
the mix.

> [ ... ]
> 
>> @@ -1973,6 +2145,8 @@ static int ice_ptp_gpio_enable(struct ptp_clock_info *info,
>>  		struct ptp_perout_request *cached =
>>  			&pf->ptp.perout_rqs[rq->perout.index];
>>  
>> +		/* Serialize against concurrent timecounter updates */
>> +		mutex_lock(ice_hw_to_ptp_lock(&pf->hw));
>>  		err = ice_ptp_cfg_perout(pf, &rq->perout, on);
>>  		if (!err) {
>>  			*cached = rq->perout;
>> @@ -1980,6 +2154,7 @@ static int ice_ptp_gpio_enable(struct ptp_clock_info *info,
>>  			cached->period.sec = 0;
>>  			cached->period.nsec = 0;
>>  		}
>> +		mutex_unlock(ice_hw_to_ptp_lock(&pf->hw));
>>  		return err;
>>  	}
> 
> [Severity: Medium]
> Should ice_ptp_enable_all_perout() and ice_ptp_disable_all_perout() also
> hold adapter->ptp_lock in the reset and teardown paths?
> 

Yes. I thought I fixed this but I think it got lost in a refactor.

> ice_ptp_rebuild_owner() calls ice_ptp_enable_all_perout() after unlocking
> adapter->ptp_lock, and ice_ptp_prepare_for_reset() and ice_ptp_release()
> call ice_ptp_disable_all_perout() without holding it while pf->ptp.clock is
> still registered:
> 
> CPU0                              CPU1
> ice_ptp_rebuild_owner()
>   mutex_unlock(ptp_lock)
>   ice_ptp_enable_all_perout()
>     ice_ptp_cfg_perout()
>       clk = read_src_clk_reg()
>                                   ice_ptp_settime64_tc()
>                                     mutex_lock(ptp_lock)
>                                     ice_phc_init()
>                                     ice_ptp_enable_all_perout()
>                                     mutex_unlock(ptp_lock)
>       tc_phase = ice_phc_get_phase()
>       ice_ptp_write_perout()  <-- races on perout HW / stale phase
> 
> Because ice_ptp_gpio_enable() also does not check pf->ptp.state, concurrent
> PTP_PEROUT_REQUEST ioctls can race with reset/rebuild on pf->ptp.perout_rqs
> and perout registers, or re-enable periodic outputs in ice_ptp_release()
> before ptp_clock_unregister() drains callbacks.
> 
> [ ... ]
> 
>> +static int
>> +ice_ptp_gettimex64_tc(struct ptp_clock_info *info, struct timespec64 *ts,
>> +		      struct ptp_system_timestamp *sts)
>> +{
>> +	struct ice_pf *pf = ptp_info_to_pf(info);
>> +	struct ice_phc *phc = &pf->adapter->phc;
>> +	struct ice_hw *hw = &pf->hw;
>> +	unsigned int seq, idx;
>> +	u32 cycles;
>> +	u8 tmr_idx;
>> +	u64 ns;
>> +
>> +	tmr_idx = ice_get_ptp_src_clock_index(hw);
>> +
>> +	do {
>> +		seq = read_seqcount_latch(&phc->seq);
>> +		idx = seq & 0x1;
>> +
>> +		/* We only need the lower 32 bits to convert using the
>> +		 * timecounter, so avoid unnecessarily reading the
>> +		 * GLTSYN_TIME_H register.
>> +		 */
>> +		scoped_guard(spinlock, &pf->adapter->ptp_gltsyn_time_lock) {
>> +			ptp_read_system_prets(sts);
>> +			cycles = rd32(hw, GLTSYN_TIME_L(tmr_idx));
>> +			ptp_read_system_postts(sts);
>> +		}
>> +
>> +		ns = timecounter_cyc2time(&phc->tc[idx], cycles);
>> +	} while (read_seqcount_latch_retry(&phc->seq, seq));
>> +
>> +	*ts = ns_to_timespec64(ns);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Should ice_ptp_gettimex64_tc() check pf->ptp.state and phc->update_time[idx]
> and return -EIO when the timecounter is not ready?
> 
> Unlike ice_ptp_settime64_tc() and ice_ptp_adjtime_tc(), this callback does
> not check pf->ptp.state == ICE_PTP_READY or whether update_time is zero.
> During a device reset (ICE_PTP_RESETTING) or after a failed PTP rebuild
> (ICE_PTP_ERROR, where ice_ptp_clear_update_time() zeroes update_time and
> periodic updates stop), clock_gettime() and PTP_SYS_OFFSET_EXTENDED
> silently return bogus or +/-2.147 s wrapping timestamps with status 0
> instead of -EIO.
> 

Seems fair enough.

> [ ... ]
> 
>> +static int ice_ptp_settime64_tc(struct ptp_clock_info *info,
>> +				const struct timespec64 *ts)
>> +{
>> +	struct ice_pf *pf = ptp_info_to_pf(info);
>> +	struct ice_phc *phc = &pf->adapter->phc;
>> +	struct ice_hw *hw = &pf->hw;
>> +	u64 ns;
>> +
>> +	if (pf->ptp.state != ICE_PTP_READY)
>> +		return -EIO;
>> +
>> +	ns = timespec64_to_ns(ts);
>> +
>> +	mutex_lock(ice_hw_to_ptp_lock(hw));
>> +
>> +	ice_ptp_disable_all_perout(pf);
>> +
>> +	ice_phc_init(phc, ns);
>> +
>> +	ice_ptp_mark_all_tx_tracker_stale(pf);
>> +
>> +	/* Reenable periodic outputs */
>> +	ice_ptp_enable_all_perout(pf);
>> +
>> +	mutex_unlock(ice_hw_to_ptp_lock(hw));
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Can checking pf->ptp.state before taking adapter->ptp_lock race with device
> reset or PTP teardown?
> 
> Neither ice_ptp_prepare_for_reset() nor ice_ptp_release() holds
> adapter->ptp_lock when updating pf->ptp.state and disabling periodic
> outputs:
> 

This is a known problem that I believe needs its own series to address
with full use of the ptp_lock around PTP state changes. I'd prefer to
handle it as a follow up.

> CPU0                              CPU1
> ice_ptp_settime64_tc()
>   pf->ptp.state == ICE_PTP_READY
>                                   ice_ptp_prepare_for_reset()
>                                     ptp->state = ICE_PTP_RESETTING
>                                     ice_ptp_disable_all_perout()
>                                     wr32(..., GLTSYN_ENA, ~TSYN_ENA)
>   mutex_lock(ptp_lock)
>   ice_phc_init()                  <-- reads disabled GLTSYN_TIME
>   ice_ptp_enable_all_perout()     <-- re-enables perout during reset
>   mutex_unlock(ptp_lock)
> 
> The same race occurs against ice_ptp_release() before
> ptp_clock_unregister() drains callbacks, leaving periodic outputs enabled
> after teardown, and ice_ptp_adjtime_tc() has the same unlocked state check.
> 
> [ ... ]
> 
>> @@ -2271,6 +2566,11 @@ static int ice_capture_crosststamp(ktime_t *device,
>>  	ts_lo = rd32(hw, cfg->dev_time_l[tmr_idx]);
>>  	ts_hi = rd32(hw, cfg->dev_time_h[tmr_idx]);
>>  	ts = ((u64)ts_hi << 32) | ts_lo;
>> +
>> +	/* Account for timecounter phase offset if necessary */
>> +	if (pf->adapter->phc.use_timecounter)
>> +		ts += ice_phc_get_phase(&pf->adapter->phc);
>> +
>>  	*device = ns_to_ktime(ts);
> 
> [Severity: Medium]
> Can adding ice_phc_get_phase() outside phc->seq or adapter->ptp_lock
> corrupt cross-timestamps across a reset or clock step?
> 
> Unlike ice_ptp_gettimex64_tc(), ice_capture_crosststamp() does not link
> the latched hardware counter read to the phase lookup with phc->seq or
> adapter->ptp_lock:
> 

I think this can only happen over a reset. If we make cross timestamp
check the state and exit if its not ready, then it wouldn't be possible.
I also don't think a time change can corrupt this because only a big
enough reset would ever actually reinitialize the MAC clock.

> CPU0                              CPU1
> ice_capture_crosststamp()
>   latch ART and dev_time (U)
>                                   CORER/GLOBR resets GLTSYN_TIME to ~0
>                                   ice_ptp_rebuild_owner()
>                                     ice_phc_init(phc, T + dt)
>   ts += ice_phc_get_phase()       <-- adds post-reset phase to pre-reset U
> 
> That produces a split-epoch jump of +/- pre-reset uptime in
> PTP_SYS_OFFSET_PRECISE results; a concurrent ice_ptp_settime64_tc() or
> ice_ptp_adjtime_tc() similarly pairs a pre-step ART capture with a
> post-step timecounter offset.
> 

The adjtime_tc or settime_tc shouldn't matter. Either we see the new
offset or we see the old offset, but hwether the MAC time was captured
before or after is irrelevant. In the reset case, both the MAC offset
*and* the TC phase are reset, which could lead to reporting a timestamp
not in either the old or new domain.
