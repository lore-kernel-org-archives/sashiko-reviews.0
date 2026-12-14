Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797228506;
	b=k6KM/ZcmuG27MOOTRAWjlQcFsIPBAvIprMoJD5fazns6EKSaw0kUqiYDItFIrRy5YjMc
	 n/c7/HbirkHaRWzpyLygVRJ35nHPVhTGat2kGposCvWVw6G30ZxmZQ9EFWDPxazww+HhM
	 hlscVzlzpMU3fD3XfyF10GRcdHJ7w+i4axt5mJwKiYbtaVzK96Qcuu7ko+dRsHr4HDJUW
	 tlpxlHZSyZIQyn8bnSSSP0NGurMxkX6OJ5F8UeoHgBVtsOAH0XCM1lyRIifJHQ2KOjDQp
	 dSV3dbCmQ8JebBmKyJ9gJdZJ+P/4fmIYxZFm46rLXas9kamgLCOqyjOxbKumQdYcM/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228506;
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
	bh=He7mNf+mHjIZZvZL0jOXJg+S6fjnBu3QTzHGwGvnx04=;
	b=HEJlgR7Jly70MRwrJ2nhOiITp2UVESRgPuYZz4fUTOG/fAMtQw1ljtXEIJBj9BVToShj
	 V6fmUmXs+KyB3XPsmr68LFD7kykwHwnScmgjBSVswLvcrCmA621MI93F54hUsl3kqvrkh
	 5h1Up8fey/y190ZtxnpV230g0YTxqVInWrdoSHtI43PJmGnw7mLdJWU5WR2lNwOCAidwm
	 tZPEgZrkcr6h9LKljHTwCjMgmZ6d8RjQZf5XoaQJ0x1y5zKW0gz8jFX3Hn+QzikhExTLi
	 +J88IhJHynHjR6sIq4KzYDmW61IWqVZ3j157gZE2sPpOPadeFE3RFUVWNDS3su8ARcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YgiIV5ig;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70200606A329
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 06:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70200606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YgiIV5ig
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797228506; x=1828764506;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=He7mNf+mHjIZZvZL0jOXJg+S6fjnBu3QTzHGwGvnx04=;
  b=YgiIV5ig/SEGdy9CN50lS+9mmFSUkr/kMTC45oGLqv6Cg3kF8+zWpsr5
   A6Z6KfaN1lXWeXghJEV+5RODGSaTxaNga+IGRGtSjRUrfVnHjeQSWVXPv
   2f8coVprYnJ75UbhKalRVjBiIAWYS3Dz+7+W7tdMCvtNWhdJJj1/vEWpH
   fzOGnDqmXhxtrzn6xvI6KlqCjfrwoICzVrykCYLOev6TU53NP5uzc5q3c
   TWP2j2A4LJA/kuL8eDdx17dy3NGO+Qe3kU/33hhamGs6HagpQCkE28trD
   z4vmDGo8hTX894URWDX3b2iV+KPNLYkYCUc1RFSdj2AkoY6rhnhnnqaAf
   A==;
X-CSE-ConnectionGUID: Uok0pm/NTeqo6yc6NTGm5A==
X-CSE-MsgGUID: w2Ws5L+ZRQiR3rVZ1DG+mA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6111485"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6111485"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 22:08:25 -0800
X-CSE-ConnectionGUID: UmhIGmn5Q4WeN+9X+618kQ==
X-CSE-MsgGUID: cGgo6vu8SuWJRKEwP3sx0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16685688"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 22:08:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 22:08:24 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 22:08:24 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.37) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:08:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UP5PTMPlllPlpQ5ZhCJ2lTTxwDYybfM2ri9sQMjrS5U8dzc3N1N4nnIV/R3sNtm9NU7yWD5qFBdhSawVxnmLy02JeL3XsD0xyKMXr9I3ikyhBXpWUHZRyLxL8562uMtIx2MaywkQKH+GiA+HOsa2NgH33PFqmL8JFRiF/pKJJ/t+862eBwUYv1LDen/CxJ6eq3JufVEfXlEA8hKBS2vDZe943d1aGfu9lP0nqvT46Re4NWdIcW7vnWe5BrzpBZ1+bkxyIN8cY1r93Fa0VV6gbWIQSc2liaaSAohx1oc6g0101VTSDz4lnvrztezn187sax/qDBNQe3VQ1ISD6kPcng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=He7mNf+mHjIZZvZL0jOXJg+S6fjnBu3QTzHGwGvnx04=;
 b=Pv7pg+KnDaBA+0lW6iuxObQof1DqYYhunv4sAbRf/+4yWEpbPbk7ZYC+G0ZsQizQJv/133522KCmA1bRWLLzpzVwzoAfjN5++SGxNc8SZwY7MIeMOoJVru/X6wq4MfWDax/24xB4PrLGCjfP/6TdEX6Oc/p9rHXD3+M8ToSIh5cUZHhisH6ywILaGKkX3NWARRTxIrJCXcf4EBNfK+pNAVs4nWEqcH3Wbk1hnS5gPkUs9DH1/vh3qIDK9YeV5xCSdIW/tq5R/dX3wzOs6vd5IwBdeFikIb/kvfrdbj+2cBNFBro/1199venctRaG+vDKVTZ5d/1cLMFVUcJ2OHMrFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28) by DS6PR11MB798475.namprd11.prod.outlook.com
 (2603:10b6:8:528::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 06:08:17 +0000
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9]) by PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9%8]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:08:17 +0000
Message-ID: <0b1ed712-7104-4d88-bdb4-08ebe96838b4@intel.com>
Date: Mon, 14 Dec 2026 11:38:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/6] drm/xe: Scale schedule-disable waits with the
 preempt timeout
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-12-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-261093@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-261093@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0363.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:219::13) To PH3PPF67C992ECC.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH3PPF67C992ECC:EE_|DS6PR11MB798475:EE_
X-MS-Office365-Filtering-Correlation-Id: fbb54e53-9537-454b-225d-08df59a8a509
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: BGKVzJdFqUCIBDG7vpoUkaaolgULKdQh63GCjvVpmZBWhDFRMbl6r0YFkZegqRGgYIm2Y9r1d0MAInZEoCKZG40JjNeTybkaIZ9DE9Juiu+JcmT0tssoxdXFGA7x+6IxTiUOdGoBrqdF4wSaWT4bszj1u9AfjbDqZU2HLhPR3WrlfzghrAnO7G27TUcd5YeKeMGMVu1xfmoR4uygX/4P8ilBUMhn5T0w2yKQI0VY/YCJKC0Nqfx/AGvqQ/31nZDs6J7SQ0OylMeCTUFsams6/iMQkqQQRdjhl8Tr2FqODcZnANmzFTo56zZQYAQkkVAx6Cn5wH42iGWdYUrkjfdJCVTaS2IS6Ql/mLZ/HnFFfZfu+RCL+/RmkAWqI5GRP9T811FFjfYqTswJ7fCR1qMe7nDUAc2SL7k0jAJM++gR7UOah3zHJbljdJ7id+kB8UDlm375ifrnlsOpY+ON/Zl2WLHoW7YZtKu3Ue+/NtBUpXSyRw4yPm4aqm0g37/GRAAWMFinaku1ibEPwJ1SlnhSd+bsdHZzgT4mIvSCWN7jotqvWdnLTgRePhv4mE+d5t/gcdeYULAcL8TDUIZO2MJZdOOWjLFBnZQOGyk2/fLiycBkmBM5/+vHamqYHy1owXdKh8OwNFJ/nrUxtZIFH3+K+Zjsm/ixKhcnftkKxF58uNg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF67C992ECC.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(6133799003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YWFxN3JXUCtaUENiUUMzRnJsdE1BOTdZRVlvaWpCckc2bEZtMnVodmxMZ0ps?=
 =?utf-8?B?Unp6WHFzN2duWC9KUElYZ3prNVFnZHNnamp1TVBJVnhOTnBmeXQ3WTJKMUd2?=
 =?utf-8?B?SUVsR0o2VVA4bTFoR1h3dmt2d1BGcW9XQnhEQ2pCZ1A0RzVuZVhtUVdYQ2J5?=
 =?utf-8?B?dkdxOHRPVTVoZTBzUnhUZWpYdkZlSTFidEhyQmhnUC9RbnUvQk4rMndXeGdq?=
 =?utf-8?B?dE02SjlHTEJBYzF5aDNSQ1d1ckZmM0ZKUzZxNjJMUGVTWXpRbW9qMDF3T1Nm?=
 =?utf-8?B?MkRTTjl0bERqZjlGR2JXYjVrSEFtZWlpYU44bUU2T3hhMWZkemdtTDBVeVNF?=
 =?utf-8?B?TElvRmVGTzZjVjEvV2JHQXdCenh6UkhXZWgzbzhyVEo3ZFAxdjVWeENFcnQ4?=
 =?utf-8?B?ZHRKY1Fjbm83ZUR2cXZxbld6SEU1alZEbVd2YVBxRmd4TjdCcnNPbldSbHJ2?=
 =?utf-8?B?WjNhQ2l5amt3NENMTmNPTDdOS2VUNTJPOERXa3Y2Ky9hVjBrSVFNa2xTdjJO?=
 =?utf-8?B?NHB5eVFObE9sb1VsYUoyL2w0Vm13ZHZoaWVxNXJUR0pEL3Bob3JyMnREY25x?=
 =?utf-8?B?ZlFXOW83TU1XMXd0eERFTkFpRSttUUw2citwOWZvUXZ0bEZhKzhBUVk3Si9o?=
 =?utf-8?B?ZWJTRDFCOENmUmE0bitFZllzZlFIUlhreFUyenIxa3NLckpUdTB2dXVKL2tR?=
 =?utf-8?B?UHdpN3FoZ3FVU25oWDFMaEZMTVd2V1FvM0tCZ05pYW9wYU5vaWFKSmY5eE92?=
 =?utf-8?B?MWFaZEVTWjVEdHAvTWFuU2ZFblpzOXNmbk01WjlLemZxL0ZrWUswNWtQcUtB?=
 =?utf-8?B?UDc5MENHcGplM2FtVWtLcnZOYytVU0FUdlFLTkhtVStpTWhuK3FUM0crcE9z?=
 =?utf-8?B?U2ppdklOdUxWYlptSHUvNDdscXFPQk1GT3lYUVowQnB4Nm1zL3NVZmhJMW9p?=
 =?utf-8?B?eXIzZjc1SEgxUy9CQy9rWUhSU1l3M1pQVGpnQjBYZXBiMFVPS3lhYjVSZzBV?=
 =?utf-8?B?YmZ3d0tuc2VHSFVvWC9qQWluSjNLYXluL0NaLyszYnhTSS8rdWVlam1SZTNI?=
 =?utf-8?B?L2dUT21JTVFPY2ExaEgvY2NZM2NoVE82ZGxFcXlabzFjZlAweUQ1aUNtVDRt?=
 =?utf-8?B?ZHdzZWNXVkdUOXZxQnRXN1lsQXB1ZjFMTkpMTlVSTzhoWVpBdmhpQzlrSUp6?=
 =?utf-8?B?SEZxMUQyd3FZd3I4Zkx4OXhLRkNPbjhKV3JLSlVLdVA3b3NFMjdDbEJpd1VX?=
 =?utf-8?B?SmFrSWYrRTNBaTZnSW9CWWVDVExLZUVjWGFXWXkwR1diR01yNzMrejdqU0FR?=
 =?utf-8?B?UURsaFRGR1FzVlBBZkNLeU04WUlHc0paNFowRlNiVHc1U2NoR0wyQjJVL3B3?=
 =?utf-8?B?MiswK2RqYUg5NlBjWTRXZVZoc3NmS3BLWkgxUlBKZEN1K1Q0SjFkNFZiRjlN?=
 =?utf-8?B?OVlZOHg4Rjd4VnBwWDZaUXFMbXNWWTZuOTh4UnJSUTJGb0RReXp2VHk4NTZn?=
 =?utf-8?B?aHZqd1Z2eVQ3d1Jnd2VDd05Wb043TzBMTGtxY0twS3NzNG1lWkxoSFJ5VGdE?=
 =?utf-8?B?Nmx1cWQ4QnFQbHptMVNKTWRHV2FEeWFISkNOTE1RWGJZeTJZV3pRZU5XQy9E?=
 =?utf-8?B?V0Q5Ty9ST1VweEdTTFQrZXVrQmVUUWQ3aFJnTzZFcG4vV1JGRUFNL2wyV0RN?=
 =?utf-8?B?MllYemd2MjdWaVBJc3ZTeEVxYkc5azh1d1c1NjRGbWtzc2RWcThla2lHbzNw?=
 =?utf-8?B?MzN4S0llTVpHcmpVYlgrTDFJN0tsN052UmlxWFJYaXlsdDB2L1ZVWERDZGMv?=
 =?utf-8?B?aVpqRUR1cFpCWGJDY0llM2pPS2lDU1pRMGVEaWVhQXhmMkZXdExoNkx4N3FK?=
 =?utf-8?B?VlB1d1czWTRBU3NuWG5raVJqRk9SMGtVVXZtSUtiZVBoRWtwSHpkUlAwOTJr?=
 =?utf-8?B?TnZjSWhGbnFPNm9hTm94c2lzNDJLQUJjSkN0QzNVVThFRDlJWEdXbHk0U3Fl?=
 =?utf-8?B?bnF5ajNaV3oyRFNyMHJnWk91dWE1R214djh0ZTZnUnhBNDNaRTI4YVZLUStj?=
 =?utf-8?B?SC9HUkpPWUo2ODdPUGxmemFqSGRSNjVYRjJPY1ZnMUFQWXpjR0d5V3JvYzlw?=
 =?utf-8?B?bHZ3NksyeFFnMmlic0hZcjlCY0RZdDRURlJEZzJHYmJPQ2ZOQ3M4UkZWVTQz?=
 =?utf-8?B?djM5YnJrMG5LY3pPQWtBdDZzNjlySm03RjVBejVQUktoUWVYSXJoemFqL0FG?=
 =?utf-8?B?Z0djMGVzditQazVLQXZlK1VqM1VpTDUzYUcxWGMvYmxncjZtakR3c3BxOEF2?=
 =?utf-8?B?VjNaUnZUOEQzaTBTM3R3U0pIQ1gwK1RxRzRUWWpPd0ZLVXRFQzhlaHl3UkVq?=
 =?utf-8?Q?flHT1bBzwUakmx3E=3D?=
X-Exchange-RoutingPolicyChecked: aWtoA24MmvWjeFp+nRICNKOcaQylq/DyVccIlWzbDPh/mqoGW968qTXrf4xyBEc8avb3/6FsxSpLOQDWwQO27QCj/wYMoAX8AlNhEusnxU0Z/Tbuo7BL9lKUpxEog+EnLvuWKR/NaUJIUhgKc56weW+s2867ec611jynGu0ofJHpU8n/1+iyE7CR7ri2DejDU/1vxNz6vI2neKA8eQ35CVaH/p4nlFXVmW7GH7DpMG/oBcG1QCRTvUJ9/FFnZCGP6HY8jPAmgXG9af0KzM/+44SkPBpeilcpEW+JyUAbHfQlzpj00hxxOEx7Tmhq/PoW2Pf6sKFm/+CoOuQDNMxKGA==
X-MS-Exchange-CrossTenant-Network-Message-Id: fbb54e53-9537-454b-225d-08df59a8a509
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF67C992ECC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:08:16.9656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gRviHhuf1uLbsEibe7YXVmyayyr2ID1o1MzfeACTl00OrUFQscT7mF6HtvOtH4EDNBSmnv7S1EUYY60akrIMm02pC7YlNEZSctT6lIcuaPc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB798475
X-OriginatorOrg: intel.com



On 10-12-2026 18:23, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/xe: sched_disable_wait_timeout() leaves only 1s GuC slack
>   above 4s
> - [Low] drm/xe: commit message references nonexistent preempt timeout
>   queue property
> - [Low] drm/xe: 32-bit overflow in sched_disable_wait_timeout()
>   DIV_ROUND_UP()
> --
>
> commit cf34791d0002514e16528eb393113989f43777f4
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
> drm/xe: Scale schedule-disable waits with the preempt timeout
>
> This commit scales the GuC schedule-disable wait timeouts in
> disable_scheduling_deregister() and guc_exec_queue_timedout_job() based
> on the exec queue's preempt_timeout_us, with a 5s floor and a 1s margin.
>
>> so a preempt timeout above 5s, whether from the engine class default, sysfs
>> or the exec queue property, turns every timed out job of such a context
>> into a GT reset.
> [Severity: Low]
> Is the mention of an exec queue property still accurate?  There is no
> exec queue property for preempt_timeout_us in include/uapi/drm/xe_drm.h
> or exec_queue_set_property_funcs() since 84a1ed5e6756 ("drm/xe/uapi:
> Remove unused flags") removed it.
>
>> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>> index 8ebd2485e1686..c613c27503884 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
>> @@ -1375,6 +1375,17 @@ static void handle_deregister_done(struct xe_guc *guc, struct xe_exec_queue *q);
>>  		GUC_CONTEXT_##enable_disable,				\
>>  	}
>>  
>> +/* GuC may take up to the preempt timeout to ack a schedule disable */
>> +static long sched_disable_wait_timeout(struct xe_exec_queue *q)
>> +{
>> +	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
>> +	u32 preempt_ms = DIV_ROUND_UP(READ_ONCE(primary->sched_props.preempt_timeout_us),
>> +				      USEC_PER_MSEC);
> [Severity: Low]
> Can DIV_ROUND_UP() overflow on 32-bit builds?  preempt_timeout_us is u32
> and USEC_PER_MSEC is 1000L, so on ILP32 the addition wraps to 0 when
> CONFIG_DRM_XE_PREEMPT_TIMEOUT_MAX allows values above U32_MAX - 999 and
> sysfs sets preempt_timeout_us in [U32_MAX - 998, U32_MAX].
>
> That drops the wait to the 5s minimum instead of ~4295s, causing a
> premature GT reset.  Using DIV_ROUND_UP_ULL() or usecs_to_jiffies()
> avoids the 32-bit wrap.
>
>> +
>> +	return msecs_to_jiffies(max_t(u32, 5 * MSEC_PER_SEC,
>> +				      preempt_ms + XE_PREEMPT_TIMEOUT_MARGIN_MS));
>> +}
> [Severity: Medium]
> Does a 1s margin above preempt_timeout_us leave enough slack for GuC once
> preempt_timeout_us exceeds 4s?
>
> xe_guc_ct_queue_proc_time_jiffies() budgets up to 4s (4 * HZ) to drain a
> full H2G buffer, and guc_exec_queue_wait_suspend_done() keeps the full
> HZ * 5 slack on top of preempt_timeout_us.
>
> With a preempt timeout above 4s (for example the 7.5s compute default in
> commit "drm/xe: Add a Kconfig default preempt timeout for compute
> engines"), any GuC delay over 1s expires wait_event_timeout() in
> guc_exec_queue_timedout_job() and triggers a spurious full GT reset.
>
> Using HZ * 5 + usecs_to_jiffies(...), matching
> guc_exec_queue_wait_suspend_done(), preserves the 5s GuC response slack.

Will make changes in next rev.

>

