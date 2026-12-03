Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796259171;
	b=rfqku+fATLrDU+q77qDA2TE2SRTYFQLUteMvp2a3fGN5E8HnTLJeJdowik6pOWJiWHCi
	 /Lybo7BaLuAmMsHiGHDi1EfKrWkQWdjPPcEkBK7Cltk6s+TbwWr3rlgo7g5yUJSQqm+Hl
	 7BFY30y2AvHGH5E3gq4YyJE6wsiVI2YFlZww4FK+nk09JWnepe3KbI6WMrK6rKKZSUj2k
	 xcCHj+VJ05ZNCFHboKAzqLqNPWoWi1Il7027tu2J+dkTbqZdv7EnLmJTJqGSY01/nHU1M
	 UijET3mxj+cjgCguLJW215aakaHwSF/xEoATiVky2n0DiozcuNW41PRh20G1HFlDO2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=symxjpmStmvS9XAE+m5ImU1+axEgtP5kux0jSouugsQ=;
	b=uCZnKtyD/IhPspDwJrQTFSM8TOEEH+KjiV+zLk5kAyhRuJWwarc1MMtSab10QLQZm2DX
	 AK7YE5LQjjrQFb/9/6kP66dfRKQv7jcCJfyTKzXdzY5Fg/JiqAhtIAd+MnyioD9eI3ax3
	 Ml9G8wcyFi65PcTc8Ra3ff7Mtg0mRYmMogRex1+R83m5q0r6ic3N34NUOwh5KskQDwCaM
	 /VT35QaocB9cAAbiSzIdhmXvdWXYA+K4IdFvYxAifgHmvj8C0gAjbGs5/TfNvqH9WS4+X
	 m/KSyDk7AhbA9bwFNvpIjXcEO8f8LUaiBu1IUzHHe2EdXbPZnUlZnkpuM9WLuXDVG1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RUJWe6MM;
	arc=fail smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13898606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 00:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13898606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RUJWe6MM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796259172; x=1827795172;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=symxjpmStmvS9XAE+m5ImU1+axEgtP5kux0jSouugsQ=;
  b=RUJWe6MMMwVSpZFnRKR/ZWdWJN1bx8tZKo+ezLYxif83Hk40/Ev0L1/E
   TS4VHxu2UZJiNUfPFE+Mu39HNgKvqrmEIUjKqjgKVeKM9v7iq5fxexljA
   g/YRCMuwfWdP71wSana/B/uW2dvzyn+4waG/j1IcPOevw5atjiOL5dZ6b
   atpybqR1QDdYEREVMqrpItqne+nLRGwm9kFjC63jbemsSy7Izpq6tiMtD
   h9hjhOGliBy2KCOI5JBlMPOLA0lFEu0vEyXbVop5zF5y9tBQVDrm2otEX
   Cfa4rZHRYUkRSxjXgK+AdFWVgbZVXkfkXxh5CbFWCZzWFR1n28NgBMKZ0
   w==;
X-CSE-ConnectionGUID: +KGkiyCZQsamlAhbSpJ2wA==
X-CSE-MsgGUID: FRNzUMQ3S22vIzzOYBz1Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5209917"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5209917"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:52:51 -0800
X-CSE-ConnectionGUID: Zre3beWMSIWq7efikYVV1A==
X-CSE-MsgGUID: CyLpheFaTj2eu8fFqsQ29w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14235453"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:52:50 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:52:50 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 16:52:50 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.8) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:52:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JIxm8IegvktQ7dvSilVD60N5QvGc0tRD/XEF5YnngFQrK7JfL/5zDT1uZuh1mk0rxtNzhiRY5pIDg0PwdrW5NTmewDHhPePcLQQYPovxRrK46zaK8OnuwlMGgcOtgwChhcq+KLZVcg2MPJpdijFHFtdFjebm2mz/cy8i77KO8HCUtjcTS3kBogvX2XeARrP6vpKXhlz+HT8X17Iq7iyBrIxRKSFT8VTcuJs+S3dv6tmwP0IXCUq5y3Yu7aGbkTuaDuVOOBbWYEBbW7VHKGx/oI4Es17GHWjn8behA2CXZuLzxkqZ/eWnEXFuujyCldXukZbBsamRlvUNPHTK0N2Buw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qOQJb7fYFRmJPhpLJwrc3ZbZ0aXCHGrTtq+Ta9Neenw=;
 b=d+gI/KY8Rm9XA9DaTBgGr8yUWL05WcIoYn4FbcQ5W6PwoCLrz/B5HkPyqQsKnLWeLFpof6ORRZnk+Ly+Slc0EWhHofi41x/RX7PiD91Mu5n7cOsHO8lVhZumW1YU8NhFqN0F5rudUZXVW4rQfJ8jhz+1lgsAzNPr/NuqXnWORlS0bk6ttK2hgIz/hWL8LYVO0MaUO6p6P8z84lo9YMhyywbpPehdSrOOWUsQoNyYE1jjGuFGSh9iTtZy/NPF4ioevN0/f/GyMLSol2wWv6wPSdnPxPQ+27Fmj0sLEsHzrOA9q4SuCs1ivjlpCYs/nNgP/uUJCSNWO2y+QchMkX2Epw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4792.namprd11.prod.outlook.com (2603:10b6:510:32::11)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 00:52:47 +0000
Received: from PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289]) by PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 00:52:47 +0000
Date: Wed, 2 Dec 2026 16:52:44 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 17/36] drm/xe: Skip self-copies for borrowed pages on
 defrag moves
Message-ID: <axC9XES2gdGsoUqw@gsse-cloud1.jf.intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-18-matthew.brost@intel.com>
 <sashiko-outbox-246766@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246766@kernel.org>
X-ClientProxiedBy: MW4P222CA0013.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::18) To PH0PR11MB4792.namprd11.prod.outlook.com
 (2603:10b6:510:32::11)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4792:EE_|LV8PR11MB8608:EE_
X-MS-Office365-Filtering-Correlation-Id: 78a9d0e5-162d-4e4a-da1d-08df50d7bf94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|56012099006|5023799004|11063799006|261102123227099003|261021121427099003|261009221727099003|261009223327099003|261026140227099003|261009221227099003|261009223027099003|261009220027099003|261028144727099003|261022113327099003|261022105027099003|261026121527099003|261022075727099003|18002099003|22082099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: lxQ2Xy8lAXHpL4c61fdjEkIfZbI7nSppsj19eFzpJg8qbSx+siUUu2nKxMUAG8QSysw7QrdQN72VqpvGR1TjBiIdWLlAHgHT8Ype8UzmttGG7WTMKTn4LbwgR9byg+5GtWS4zWxJXjK5v1vXBJ15hBicXA43PdvKgvChDGYBlv95i1VfArqsyC25IHclKte6dBYS1k+TjSHUC/J9Rk2utpT1DH2s1s4I1UQXY4NeH7Nk37Nmqy6uuLCSRYf0MUqktOcUyHFDW8dS47lsjxE4SQQeWUylljYUYEHjgZ6nImtFb5iqIaM1K/wWPSEHOZ616uWQWv8/Glt6kbgsLwBPihw7gyu3YInM9hpfcaRk0USXrpP766LO1eZR47wUpHGUPhs2LLJh+fdXJrcTs/JAdqyVY/7FMF+7xBB5em0dcfoqgwjHLlEJ500zkrsbFfmAXZE6XfHhD6cLIqbe/MmlY+A8Thm4fkYEBUMpP8cflAHlGbm7yXdrg9bTmEv46MrpHbHxuaXoOtkrQtz50ee60Jfppl0bXXpC2EsZ+bjcy19zULYPUOYmpsvVLg6+CYX3/WQS8uJDfsvz2kTpJih9Nq70Uy9p0fIpOkh+FQk/bHI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4792.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(5023799004)(11063799006)(261102123227099003)(261021121427099003)(261009221727099003)(261009223327099003)(261026140227099003)(261009221227099003)(261009223027099003)(261009220027099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?AP3SlONt6dhWYqAZo85cziXVTKRgfBcY+bos9c9M1d4IwcoqiMuSan5Wwj?=
 =?iso-8859-1?Q?aHHrw+H14hvGyiZe3cJoIF0vmPuHUpNkDwDpwincecOZyCLGfigWp3Bz2f?=
 =?iso-8859-1?Q?NFSd3k/HmDIPiZufQE8jVGMJ7Uh2xf3DmKKIBRE4gfJa3xLnAE3ilf/pgd?=
 =?iso-8859-1?Q?6Opp3cEPtiuhJNjLnd1z1QkKz/4KAniT5zDjW7oeqKrupc7ONIW3EEdGGA?=
 =?iso-8859-1?Q?8fq/l21o6UeM77ETwVSCf5gOBvzuBxCSpHmhXvCLmwJ+Yk52rBGmxN7btj?=
 =?iso-8859-1?Q?Q1tisvO3jGSA3+xFiK9bP2X/wvSmFe/c45rzglj+fGT1OKFavCEN1zJAZV?=
 =?iso-8859-1?Q?QTBkhE/GhcsPizGr53XmGDL3cdrghSJKBKnyrVGZ4bPPRIv9tuVYE9WjiR?=
 =?iso-8859-1?Q?o/1QnG7QHfdYk/+DgGMdj4bUQDwABMCALEwvMzUUvA5w++ALQh7rk1POMg?=
 =?iso-8859-1?Q?BL2vicSMMaTQzONC67tFNKblaY8o9DjepI/vrxbJDUgwK+ExwHp80n4+Hq?=
 =?iso-8859-1?Q?5MpUYqOxQ+95bo2vK5btlnmOoFQmNjScLE+h+WAIumGhrONlA6d6MtSO1J?=
 =?iso-8859-1?Q?iIP064L9INbk/wRpO86PLX87TvDPJ4u/7h1z6RevBOcrQ3kL2DNJgFomsG?=
 =?iso-8859-1?Q?IZq5zTheH6T1HV1Fy0zYSz4/3KntmfAsUpfV1O0ktClo5mFYpk2rgjY+SR?=
 =?iso-8859-1?Q?N1Im7Cj+dXZaA/nwd1m1aP7PSWad23IUqD44iKF9iN7FSdPm9MYLK1bvJD?=
 =?iso-8859-1?Q?CrvSoWMuZvMpWKjswpGyjRNUN5gPUdMP4gKXEa2YSognvwiJd8C4Uvbjno?=
 =?iso-8859-1?Q?Q6+kiebhIbTs2kyNQjS5un1eLluAi7k6dzaqOU2SSUCTRG0Uwx71xX2mTB?=
 =?iso-8859-1?Q?JkSx5b1CK4uZikRdu9AyidG0/wnh+NGK7P3dvvcmqrZ6M3hdmSijEfN/mH?=
 =?iso-8859-1?Q?OR0m21LDqVqL5I3ZFBZq4rszzmqAA6wM7kPLFVuYi+c8k7F5SV3VRqCcXK?=
 =?iso-8859-1?Q?7lXZk0JQta0xX7s0dOCwqoENVwp4eVKJOP0BxiA3D7uvLvoxJoV6eHLvNK?=
 =?iso-8859-1?Q?ZOVWeZbKcnajvyAN5ZMAGrkD94W7C6WThh8pH01eM3KRrBjFlc1weSHL3q?=
 =?iso-8859-1?Q?zFWqbJ0pzjHwT96sXwq/FqQkJQZoXkIP1IW7gMTtLKkUx6/8F2U9dWQCmg?=
 =?iso-8859-1?Q?lJsbg5YMM8b8VkI4yiUtoCqTNn0kZ+CBPT2wbs3+0nYeuEg1aMRgQqxI/c?=
 =?iso-8859-1?Q?6ZIIvAeP/vW+0HbyCaoHn2TObW4a3Xxvo0OHXJpkewYJaX6GCj4F2I6H05?=
 =?iso-8859-1?Q?rYA2yuoQIudur6WhTS54pefHAgjMBJW7Fa4Djb/vcieevKHjHkPLamWAMl?=
 =?iso-8859-1?Q?Esa2YHDVdJ6zGrfZxHKRPcDxiF4DNltJXk+4SH1gS+zxImRpCGVtK1/ogg?=
 =?iso-8859-1?Q?iQSe56mKHHNagbgpciSoEY+3yTLy8y+IQ1gF7sydQI6TMrMsBO8k/p7EBy?=
 =?iso-8859-1?Q?/dIN7nTqcCtcbSGzHAbY0uxQPUfQl6Xp/Qq9QFe4G2c4giFDc8hPzrBxXI?=
 =?iso-8859-1?Q?pspMP4fyHxrnWkwtmboeWnuMaKMh1W34Yvvus6EWOU+y7x8SITZ5tsHKlS?=
 =?iso-8859-1?Q?20IXFzaL0k2NA/GPmaRq7Mu8+MEh0LPni8QOJZ4UW0Fwv9/N1r9UzNA0yF?=
 =?iso-8859-1?Q?4LzIXSosUILdhv3ltJDz44Q2ar6hAykm6Yz9PafBYcnWQFnbAKYpZrwNG0?=
 =?iso-8859-1?Q?Rm6POxynm0gVNekhW5s5ppYN6dnTkqMfJshWMyoBNYzl/EzmnH0WOJpHgJ?=
 =?iso-8859-1?Q?yUXc4fIHuQXExGZYqKL8RYjVFdvb70A=3D?=
X-Exchange-RoutingPolicyChecked: ajwXcn4lEDeKoz1JUN6d0sfdkzSGZlxlwlnFWqQM3ckyrh6CSKJc8ZFFuKuK4SFqJbiqItP7wTAr94PqgUcN9XxWPAUcJ8bRoLCDHI6Vvg9pYHKw/YBa+y/jKHoKW8KAL43qi5uzr7zHAuvJrtCQ/2vJ4bOlgUkPxodwipjv3PgFmk51wktnoyUZ7dkXN83dfMzPfd3cnKRfOt+7wEGKa1cdLKjMQ6/WcFKBi0M/yLZY2LVxohWON4FvfOH2ib3KjboUcI9z5yIcSpAf71YG5QZ+HnOoOY4VqHL3VZNfH+LOHOhpx89D2xfsKB7Lpymk+uFYtAJNFjiBm8D64mcsIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 78a9d0e5-162d-4e4a-da1d-08df50d7bf94
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:52:47.4156
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fJcMh+aRd4TgK9XmyXZEwcch8jHKFQtCAWA7GFIbuWQNCx8l7/GPNBnhjY1DGFlo8jWuSPws3FhcRGUY43QMTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8608
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 11:52:57PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: WARN_ON and -EINVAL in __xe_migrate_copy() on
>   extra_pages-only defrag
> - [Low] drm/xe: commit message claims stub fence on no-op copy in
>   __xe_migrate_copy()
> --
> 
> commit ce7de21d385e57fce79126c867241da7e3be2512
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Skip self-copies for borrowed pages on defrag moves
> 
> This commit skips GPU data blits on the defragmentation data pass for
> pages that the new ttm_tt borrowed directly from the old ttm_tt.
> 
> > When an entire L0 chunk turns out to be borrowed, skip it outright: no
> > batch buffer is allocated and no GPU commands are issued, the cursors are
> > just advanced past the chunk. If every chunk of the move is borrowed the
> > copy is a complete no-op, so hand back a signaled stub fence.
> 
> [Severity: Low]
> This isn't a bug, but the commit message still says a signaled stub fence
> is returned when every chunk is borrowed, whereas v5 changed
> __xe_migrate_copy() to warn on !fence and return ERR_PTR(-EINVAL).
> 

Will fix.

> > diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
> > index 71192fbd722d6..5b40405aaba90 100644
> > --- a/drivers/gpu/drm/xe/xe_migrate.c
> > +++ b/drivers/gpu/drm/xe/xe_migrate.c
> 
> [ ... ]
> 
> > @@ -1442,9 +1513,30 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> >  			xe_assert(xe, IS_ALIGNED(ccs_it.start, PAGE_SIZE));
> >  		}
> >  
> > -		/* Add copy commands size here */
> > +		/*
> > +		 * Add copy commands size here. On the defrag data pass the blit
> > +		 * is split into one command per run of non-borrowed pages, so
> > +		 * size for the number of runs actually needed.
> > +		 */
> > +		if (skip_borrowed)
> > +			ndata_blits = emit_copy_chunks(gt, NULL, 0, 0, src_L0,
> > +						       src_tt, dst_tt, start_page);
> > +
> > +		/*
> > +		 * If every page in this chunk was borrowed there is nothing to
> > +		 * copy: don't build a batch or issue any GPU commands, just
> > +		 * advance the cursors past the chunk. The non-vram tt cursors
> > +		 * would otherwise be advanced by emit_pte().
> > +		 */
> > +		if (skip_borrowed && !ndata_blits) {
> > +			xe_res_next(&src_it, src_L0);
> > +			xe_res_next(&dst_it, src_L0);
> > +			size -= src_L0;
> > +			continue;
> > +		}
> 
> [ ... ]
> 
> > @@ -1529,6 +1624,15 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> >  		return ERR_PTR(err);
> >  	}
> >  
> > +	/*
> > +	 * A defrag move always (re)allocates at least one chunk (TTM fails a
> > +	 * zero-progress defrag move), so at least one page differs and a job
> > +	 * carrying the resv dependencies is always emitted. A signaled stub
> > +	 * here would let the old tt be torn down under in-flight GPU work.
> > +	 */
> > +	if (XE_WARN_ON(!fence))
> > +		return ERR_PTR(-EINVAL);
> > +
> >  	return fence;
> >  }
> 
> [Severity: Medium]
> Can __xe_migrate_copy() hit XE_WARN_ON(!fence) and fail the move with
> -EINVAL when a defrag pass only reallocates pages in the trailing CCS
> extra_pages region?
> 

Ugh, this looks possible with a BO over 1G. I think we will have extract
a singleton from the dma-resv bookkeep slot here if !fence.

Matt

> When xe_bo_needs_ccs_pages(bo) is true, xe_ttm_tt_create() appends
> extra_pages beyond xe_bo_size(bo) >> PAGE_SHIFT to tt->num_pages, and the
> TTM pool allocator defragments across the full [0, tt->num_pages) array.
> If all data chunks in [0, xe_bo_size(bo)) are already at beneficial order
> (either initially or after earlier budget-limited defrag passes) and only
> a beneficial-order chunk in the trailing extra_pages region is upgraded,
> TTM's defrag allocation succeeds while borrowing every data page.
> Because __xe_migrate_copy() only iterates over size = xe_bo_size(src_bo),
> emit_copy_chunks() returns 0 for every pass and the loop finishes with
> fence == NULL, triggering the warning and leaving the BO on the defrag
> list to fail again on subsequent passes.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202233323.3743190-1-matthew.brost@intel.com?part=17
