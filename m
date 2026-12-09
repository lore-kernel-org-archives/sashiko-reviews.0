Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796845192;
	b=Or2B3ArFf/vHfB5chC/QQkxkYSNCxlDQ8Is8u97XBKlE+7BJnxTlTiceOebOHrJX0ilP
	 +JUgE3ZMEvu3H0rM175S1+FxsFFVd4/oJ392uoLf7h4rMBY1xmAnvd9jDoxG+5hbFNbrH
	 omhFxYgl3s9cNr0x76QK0hRjU5eO44DesCFEPa/iEy8AJ22lVQ2a4vCLhKsKnWqc1rp5P
	 d2nWxFBaH/GwXv0ok8J4HDuhri5uUp33cic4eXQDPhbFsKGAG5UEDGIGFwQp1c/GHEvEQ
	 ErFuLJ/uer1a3OWJ4TMJSg+qzruS75bZolnAw/oy6AXxJ4AdUk2w2jEgD1PpA2WBpAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Organization:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=qFwFptv3+0huEGdkUkeJkF+QyvznMqKH81aTN94U5xg=;
	b=fq9LO5+JG1vIkvEZKBpOc3pDCJGGCmZ1IXs+p9Itssu+nRw7GDHsZ1uGHDJsWs5vJ+Qh
	 UYzIXs3+C7SwRmXEdQcj0wtBinLW9ZEF7q0Z8WvxOXKZKLJByAKmLULTKoS3y+HhERrKG
	 uCp/gNmTMYn/+bdTD0ca5s52SqSXdb7cN/OvSj/q7m30WhK/QvsCtjN3d9VrZ3zwaooVA
	 2oOHqcEtpIVwrogDVeB/9bu8Hu2pQLbSQpqRvFfbzWQTfyXqk4KOMfHWQyO1rbGgIH4KH
	 AgDYasKYq3i84QkTkBmZmPscRjc4iC5JBNm2V9hZNypjkX0cSgAPwWKyCi0rMlAYiHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VpibdQqB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B3B606A323
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 19:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B3B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VpibdQqB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796845192; x=1828381192;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=qFwFptv3+0huEGdkUkeJkF+QyvznMqKH81aTN94U5xg=;
  b=VpibdQqBXHSl9DAlrcd8V6XoSKU+Nl2C3HuTzZSyL/6Bvax2Yxo4Wu1X
   z3ULPVixYK0BaMV2MJscoYhjNHKbGjdCVGW5GbdIC+6HRh1aJ84DxitgQ
   yC+6sK1DLnJVPpTT8JTUs8SG0YBa80kLk0WzPzzIQsSlR3+vaEoFZg0vI
   PmCsq82zJHwyd5ICywfbwz8zFW5qeoRQyAKTLVAT8U7LMIpK66zleiOhB
   8RKPRSzreY+lEdhsBVczHqmsFF1+h2RnCMZZeYP9RrpYWvE144d4eTJDs
   HYiPus/ZkiPY1+I/3eHs+14l6vGCc5xowGzthdJTbzAavh/NgfHZ7p/xl
   A==;
X-CSE-ConnectionGUID: has1aqSxSZun8ReCARl5hw==
X-CSE-MsgGUID: dtJtwRgQQ1u8q8Rb8FnZ1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5738539"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5738539"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:39:50 -0800
X-CSE-ConnectionGUID: M+B1awaoTbSdBvrnVBjaEg==
X-CSE-MsgGUID: s17pekkZS/2GOB4reV2CsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15396627"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:39:51 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:39:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 11:39:50 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.6) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:39:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MSp4kelhYUkdswHANB5zrI7+fho2uaX9kf489cGxAPi1SsleQ8W+T0NfIqhcb16d4S7d76U8i0OCd/c14RnHKEjEqQs0l/e7IBBFZTcWcwo0z99AO2QQ6VPZxZtncEz1jBzsyuYfLdNA4tKV6/2JmTbjya6mJ31EEcwewJffe6hIbtW1sVxud2Ie+GeKL0xc+13AhJ1sqB497VGqw66iHrSUiUxj/Z6riHqTWIptTgF/LzeuXSpQCCCYbt8P9TcZkiktrMjfq5Ox/BGb4j6TKxJVBNZLnUuymShCYypqn2lV1rCd7fN3sR/V/z85im753UD+Zf1Flh5LPyjaTs/KxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qFwFptv3+0huEGdkUkeJkF+QyvznMqKH81aTN94U5xg=;
 b=o00EuAROxR3p4icOs186HQ0poNSc8WddCCiZbjdLKTwTvuRLlyax7HHaI75FqRQqia8jgI0rXsk9+h45NsnMURmWaJff/4eg6jaSfIc/Dxr+WekOiXVwioiTW8nvF7qmSvLpB8c8e9b223hDeJsC7QzOh4Rc4VyBFyVR/KRpRdH3uxlN36puT5nTrhAzfyVoJDk4uDpa8ApikhQJjuXetXVJLw159Qp8qKlhbBjW39W5Qk8P8iAQBwEfOK2QyFwJrI/hPHGk156iuqKSd69CRQ1Mk9Q4FFtLTgiUclI9egQVf7vJpuUoWUDvp5QR7AL6ldY2pv7XAAY/hdtTfjZNvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH0PR11MB7633.namprd11.prod.outlook.com (2603:10b6:510:26c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:39:41 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 19:39:41 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@intel.com>, <sashiko-reviews@lists.linux.dev>
Subject: [PATCH v3 11/13] drm/i915/ddi_mgr: Verify and restore DDI allocations after runtime resume
Date: Wed,  9 Dec 2026 21:39:30 +0200
Message-ID: <20261209193931.32697-3-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-12-imre.deak@intel.com>
References: <20261207192418.1584765-12-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GVX0EPF0005F6BC.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::646) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH0PR11MB7633:EE_
X-MS-Office365-Filtering-Correlation-Id: 25abf240-cdb0-4d7f-c9f6-08df562c2add
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|261009223027099003|10067099003|261009221227099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Vu8C5unTCWGpARkMvMK3RdAxc+o1SF+0+Z9cbwiNzb2dAmUMyxfPgeoNqYINDxaKHbU2Ar8Vik1yjWm3aHVqFa8wzuQecANNzNdt84CT6kswXvpnpZuAGk1rFjLPJWCG0mzor9ssvhvn7YSIF2vEaySRl7cNHc8JSrD8HMDoC2TVnzNbmML7I9LAx6mliwlmNfgpgUfnC/iJQczzmTeu8rxvxnbcavuW6H/3z/1pnlsTSq+29vx1ok6CRgoIxW4E99Idtbo5Dzj/npMZL9EEcPI2U7YfqSZdTIskAsI+BMNrtlQeaAsvE3xMX22RkHcW1K7pvk79Eb5y6COLaeSb5qZICUddBBMhvUFdPlU6MNhRviATEnVNtVK4JE0vXNj6yiUZwCpisWRcotAjTQxHK3rSUxAuasMVVG4g0PKrzMvchJQmQmNvF8M5WZrUIqvZZHwC1kaxFbArr0WIcGGKegW8/zT+5ZQ8aP8PeiOUloWx1wIhD7R+0wvBQ9qlNy09b3MLFBAClG9z0HfR2GUqWinZyd4FkF+YbDnEPyRgxi/ij7ERrBzmJwYYrKgKAHdB499LsK1M91+RvdQA7RknpLtaIJ9Od4QwcT3lgBCpwMogZL+/XydJsfP0XxUUzn7nGhrdmDDYdcj4NhbKL2DUhhRk4QqcvgeaZOCjq+s6RUI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261009223027099003)(10067099003)(261009221227099003)(261102123227099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?txnePh9tY7CmxfPfjQJLQafitgu2KeIoXhZYKdc0p17FpCKH1pLooqDRmj4b?=
 =?us-ascii?Q?CAjybu78K2qlxUK/vpDKe49v4SuK9Zf7I5jpfFgbPBs8zu9rhjayURZSR6XQ?=
 =?us-ascii?Q?ZJT8INE1reYx3f1muRi+YY/qyRzjLMkWDfRT8vY1ZSD/xKt5uWwsBptOLCMZ?=
 =?us-ascii?Q?xaM60UyIVLSgLj/HUv3/EuIrvnpky0tPZr+ftXfZ7ac6WyvIuyJH569BS/RJ?=
 =?us-ascii?Q?PPhjzpPGXQO4166MDT2a5RZuWJDrh1w9JnodTtmpoxt80Ox/xTlqpJ/ZtHRz?=
 =?us-ascii?Q?TJ1dVz72zzVW+Nw/17c8KVT7MN2eYAYGZ3T/vwoswvI8KWYvhmXqeVFsvCg3?=
 =?us-ascii?Q?qOq5Q+Kt+tumnPbPVbTuzZFb63QCUD75PgXkj9Kds2wL3oYjGRLlvFskLMfS?=
 =?us-ascii?Q?DZfhZ77AJlSBoKgFPW3TTwFlFbx5HLlymE6CLQodZY1uJhxC/FVOTQsOUMuj?=
 =?us-ascii?Q?CZKyfqvzmL/8rBALeB/S3oqEJhaU6MBg/QWGBSf8LxVYZ2e7ZSdyvN/SNNuk?=
 =?us-ascii?Q?GEJfGjqxYkgotUEdfhcwyV3Q7UO2BF6FIl2YuE+QdCNJzSCH/6vNh+JPloow?=
 =?us-ascii?Q?eD9KhkRw/tJTQij+OBgp9lGyTTML1Qv0bpe8OsqjcyDkWwM+fzgWJTd2CYdV?=
 =?us-ascii?Q?Srit3FY7f/nAkKJvUvCUZaG2uROS9FkO/k8oEDUpZKJJbV8mKOvZTO6hXrHO?=
 =?us-ascii?Q?2CrXfMMwR/aOkMeD50Zaj5kntQwzJftRbJ9p+ACTV+FoEyPqSMBXVzTexUqR?=
 =?us-ascii?Q?MYc9T2RIwtDF+eRgl3XrHlkp3woKnKfKcOvrj2NQgXYxrv8YzeySU1dORX0M?=
 =?us-ascii?Q?Q4NSs5hWwPizSKO2gTVF5jHcZuS8v1tse48yIO4Eq/hnrS3ewGTEslgAyLmv?=
 =?us-ascii?Q?K4bqNFF0fD/+biMk8gi7ti5RZP4WiQ6lvW4m29yKvK0D1bv7/a4JEVWMASVk?=
 =?us-ascii?Q?3WT4RNSaKplainOHd/rHXVzxN11uhcn+S5TVnHUojPV4GmeE9ADK7EonJ0QB?=
 =?us-ascii?Q?SWitF4lWZ/3QNSzG5snJKwaWoknwgi+pmrwe+tBmyctDXmqAe4AAQsKnFfX5?=
 =?us-ascii?Q?4h6Jsjr1pfzPUE0CDjsl/EE2GhBUkmpctFkgJI+pkqYs7WsJbbFVfoV+2Bto?=
 =?us-ascii?Q?8XrmGq4gbxkq8gIpa01Hae9qGYShFNTtcuUzlnQDsSuA2Ov1bTNedlnB1XvF?=
 =?us-ascii?Q?BuO2uzVItR5y0xVkjOCS/RZ5PX6clVsrXG2X/TK7ApkK2RZb3BdqNyHePQhq?=
 =?us-ascii?Q?RhQONZyq1w6oY2YWd2joy9iPRbKCwkkM7LhSizvPXsX5glFzlzXaa9L4n9hJ?=
 =?us-ascii?Q?X4k+gV0FxQoyqacZKL/M/+nr1gTuzF0/QFq/WWB8Gq5l7/1y89dgRrnU/pBJ?=
 =?us-ascii?Q?CKzv8lY7IwZAU4Thk2J5kgoqE9B/Gyo5puBW8nzLWYT9X2ch8I67OY9w/nwj?=
 =?us-ascii?Q?kx/CuUDFIEfGG/P+JvMUG74IggQtqTd9XncWet7gVEbzgGk0OIVh4bYKsOkd?=
 =?us-ascii?Q?5ZKY+TFmSuUeHS+YIHbLBHAgbib0PbsSBBRD5c6/XWckElEIKMal+4Cr7a3X?=
 =?us-ascii?Q?iGHlL4Q0JpVXPKOAOOJWd2pAzFjf05bB+VX4PYIvIc4ZeNESU7mW3g4EGHYs?=
 =?us-ascii?Q?oGzV3CQj8oDg1XKLcokZcI55ZWjPXnl5aPmfr7NDdNdq93kTfEhJiir6Mt50?=
 =?us-ascii?Q?sX8TaNokteNprKdQ0NBNPSA5Uw0CkpMlGK7URjbnjrPp5q72L2nBUaTjr0RB?=
 =?us-ascii?Q?6AD7fQdc3Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: Rs+DqOxHz6oRPvfDsRjj2mSz4Pn6VW6yMs6q+D1LlUjHPqB0+/XqoC+ju2p0itJgm6Wd5PT4eBaatax77c+xCbhCBlPA4k6HiX6OwePQta8v0qf44jBkLrENflmkNO/L5kVT9tsBjntwYYukd9RtevroDLxLb8d/1v+iY5XOdY6ecXmuw2q4ywo/o80IpxCbAYGMIVXEVD7r95Rk3/ZMnmN77M0jeY7m8A+iy6Dsc64z4e8GSSTh88cJI2QS2kVQ3GUUjGOHa3mwP3r7bWFUxMcG9Gldo9LggPQAYVr/MpnoJ0u5keaU1OHP6Yr8AX69aZOfg+lrSXc4WXpUQj8J9w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 25abf240-cdb0-4d7f-c9f6-08df562c2add
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:39:40.9578
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PMf7jASed/Zihdcg1+iRQJEizjlNYLs1OetupN29P5mS/BP3bzJYzzvF/Q1WarM1X9ESo5u88e+kX0/zXkQpCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7633
X-OriginatorOrg: intel.com

Check that the IOM resource pool and recorded legacy PHY assignments are
preserved across runtime suspend. Restore missing legacy assignments to
their original DDIs when those DDIs are free and the PHYs have no other
assignment.

Firmware may reuse a legacy DDI while the device is suspended. Track
allocations that could not be restored separately from the saved routes,
and report their connectors as disconnected until the allocations can
be restored.

During atomic check, reject a connector state that assigns or keeps a
CRTC on a connector whose DDI is unavailable. Recheck DDI availability
in the atomic commit's prepare phase because taking the commit's runtime
PM reference can reveal that an allocation was lost after atomic check.
Skip this check when the new connector state has no CRTC, so userspace
can still disable the output.

v2:
- Document why xe must verify DDI assignments before
  drm_mode_config_reset() on D3cold resume (Jani).
- Clarify in the commit message why atomic prepare rechecks DDI
  availability after taking the runtime PM reference.
- Reuse the DDI mask helper to check whether a DDI is disabled.
v3:
- On IOM lock timeout, read the DDI assignments and disable only
  legacy DDIs whose assignment differs from the saved one (Sashiko).

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: sashiko-reviews@lists.linux.dev
Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c  | 125 ++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h  |   2 +
 drivers/gpu/drm/i915/display/intel_display.c  |  12 +-
 .../drm/i915/display/intel_display_driver.c   |   3 +
 drivers/gpu/drm/i915/display/intel_tc.c       |  33 ++++-
 drivers/gpu/drm/xe/display/xe_display.c       |   7 +
 6 files changed, 180 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
index 3da77776579f8..c470837453799 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
@@ -56,6 +56,7 @@
  * the pool.
  */
 
+#include <linux/compiler.h>
 #include <linux/iopoll.h>
 #include <linux/minmax.h>
 #include <linux/seq_buf.h>
@@ -103,6 +104,7 @@ struct intel_ddi_mgr {
 	const struct intel_bios_encoder_data *alt_devdata;
 	u8 ddc_pin[INTEL_DDI_MGR_NUM_PORTS];
 	u8 pool_ddi_mask;
+	u8 disabled_ddi_mask;
 	u8 legacy_phy_mask;
 	u8 reversed_lanes_phy_mask;
 	u16 ddc_pins;
@@ -159,6 +161,13 @@ bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi)
 	return mgr && ddi_mask_has_port(mgr->pool_ddi_mask, ddi);
 }
 
+bool intel_ddi_mgr_is_ddi_disabled(struct intel_display *display, enum port ddi)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+
+	return mgr && ddi_mask_has_port(READ_ONCE(mgr->disabled_ddi_mask), ddi);
+}
+
 bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display)
 {
 	struct intel_ddi_mgr *mgr = display->ddi_mgr;
@@ -228,6 +237,11 @@ intel_ddi_mgr_get_devdata_for_ddi(struct intel_display *display, enum port ddi)
 
 bool intel_ddi_mgr_aux_available(struct intel_encoder *encoder)
 {
+	struct intel_display *display = to_intel_display(encoder);
+
+	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
+		return false;
+
 	return !intel_ddi_mgr_is_legacy_pool_encoder(encoder) ||
 		intel_bios_encoder_supports_dp(encoder->devdata);
 }
@@ -253,6 +267,9 @@ bool intel_ddi_mgr_connector_available(struct intel_connector *connector)
 		return true;
 
 	encoder = &dig_port->base;
+	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
+		return false;
+
 	if (connector->base.connector_type == DRM_MODE_CONNECTOR_HDMIA)
 		return intel_ddi_mgr_is_legacy_pool_encoder(encoder) &&
 			(intel_bios_encoder_supports_hdmi(encoder->devdata) ||
@@ -983,6 +1000,114 @@ static void update_hpd_sources(struct intel_display *display)
 	}
 }
 
+static u8 legacy_ddi_mismatch_mask(const struct intel_ddi_mgr *mgr, u32 resources)
+{
+	u8 ddi_mask = 0;
+	int ddi;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		const struct intel_ddi_route *route = &mgr->route[ddi];
+
+		if (!(mgr->pool_ddi_mask & BIT(ddi)) ||
+		    route->mode != INTEL_DDI_ROUTE_LEGACY)
+			continue;
+
+		if (IOM_DDI_CONSUMER_GET(resources, ddi) !=
+		    IOM_DDI_CONSUMER_PHY(route->phy))
+			ddi_mask |= BIT(ddi);
+	}
+
+	return ddi_mask;
+}
+
+static u32 restore_legacy_allocations(struct intel_display *display, u32 old_resources)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	u32 new_resources = old_resources;
+	u32 readback;
+	int ddi, slot;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		const struct intel_ddi_route *route = &mgr->route[ddi];
+		u32 consumer = IOM_DDI_CONSUMER_GET(old_resources, ddi);
+
+		if (!(mgr->pool_ddi_mask & BIT(ddi)) || route->mode != INTEL_DDI_ROUTE_LEGACY)
+			continue;
+
+		if (consumer != IOM_DDI_CONSUMER_FREE)
+			continue;
+
+		for (slot = 0; slot < IOM_DDI_NUM_SLOTS; slot++)
+			if (IOM_DDI_CONSUMER_GET(old_resources, slot) ==
+			    IOM_DDI_CONSUMER_PHY(route->phy))
+				break;
+
+		if (slot < IOM_DDI_NUM_SLOTS)
+			continue;
+
+		new_resources |= IOM_DDI_CONSUMER(ddi, IOM_DDI_CONSUMER_PHY(route->phy));
+	}
+
+	if (new_resources == old_resources)
+		return old_resources;
+
+	intel_de_write(display, IOM_DP_RESOURCE_MNG, new_resources);
+	readback = intel_de_read(display, IOM_DP_RESOURCE_MNG);
+	if (readback != new_resources)
+		drm_err(display->drm,
+			"DDIMGR: DDI restore mismatch: requested 0x%08x, read 0x%08x\n",
+			new_resources, readback);
+
+	return readback;
+}
+
+void intel_ddi_mgr_verify_state(struct intel_display *display)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	u8 old_disabled_ddi_mask, disabled_ddi_mask;
+	u32 resources;
+	int err;
+
+	if (!intel_ddi_mgr_is_enabled(mgr))
+		return;
+
+	old_disabled_ddi_mask = READ_ONCE(mgr->disabled_ddi_mask);
+
+	err = iom_lock(display);
+	resources = intel_de_read(display, IOM_DP_RESOURCE_MNG);
+
+	/* On timeout, check the saved assignments but skip recovery. */
+	if (err)
+		goto update_disabled;
+
+	verify_ddi_counts(display, resources);
+
+	err = verify_ddi_pool(display, resource_to_pool_ddi_mask(resources));
+	if (err)
+		goto out_unlock;
+
+	if (!legacy_ddi_mismatch_mask(mgr, resources))
+		goto out_unlock;
+
+	drm_dbg_kms(display->drm,
+		    "DDIMGR: Legacy DDI allocations changed during runtime suspend: 0x%08x\n",
+		    resources);
+
+	resources = restore_legacy_allocations(display, resources);
+
+out_unlock:
+	iom_unlock(display);
+
+update_disabled:
+	disabled_ddi_mask = legacy_ddi_mismatch_mask(mgr, resources);
+	if (disabled_ddi_mask == old_disabled_ddi_mask)
+		return;
+
+	WRITE_ONCE(mgr->disabled_ddi_mask, disabled_ddi_mask);
+	drm_dbg_kms(display->drm, "DDIMGR: Disabled DDIs: 0x%02x -> 0x%02x\n",
+		    old_disabled_ddi_mask, disabled_ddi_mask);
+}
+
 static int init_ddi_resource(struct intel_display *display, int ddi)
 {
 	struct intel_ddi_mgr *mgr = display->ddi_mgr;
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
index db10d0e8b3a97..fddd69564b84d 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
@@ -14,8 +14,10 @@ struct intel_display;
 struct intel_encoder;
 
 void intel_ddi_mgr_init(struct intel_display *display);
+void intel_ddi_mgr_verify_state(struct intel_display *display);
 
 bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
+bool intel_ddi_mgr_is_ddi_disabled(struct intel_display *display, enum port ddi);
 bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display);
 bool intel_ddi_mgr_is_legacy_pool_encoder(struct intel_encoder *encoder);
 bool intel_ddi_mgr_encoder_has_lane_reversal(struct intel_encoder *encoder);
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29f..1c03e801e21cd 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -68,6 +68,7 @@
 #include "intel_cursor_regs.h"
 #include "intel_cx0_phy.h"
 #include "intel_ddi.h"
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_dip.h"
 #include "intel_display_driver.h"
@@ -6812,7 +6813,16 @@ int intel_atomic_check(struct drm_device *dev,
 
 static int intel_atomic_prepare_commit(struct intel_atomic_state *state)
 {
-	int ret;
+	struct drm_connector *connector;
+	struct drm_connector_state *conn_state;
+	int i, ret;
+
+	/* Runtime resume may have invalidated a DDI after atomic check. */
+	for_each_new_connector_in_state(&state->base, connector, conn_state, i) {
+		if (conn_state->crtc &&
+		    !intel_ddi_mgr_connector_available(to_intel_connector(connector)))
+			return -ENODEV;
+	}
 
 	ret = drm_atomic_helper_prepare_planes(state->base.dev, &state->base);
 	if (ret < 0)
diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
index c13471a5a10e7..b018608eae032 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.c
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
@@ -30,6 +30,7 @@
 #include "intel_crtc.h"
 #include "intel_cursor.h"
 #include "intel_dbuf_bw.h"
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_display_clock_gating.h"
 #include "intel_display_core.h"
@@ -962,6 +963,8 @@ void intel_display_driver_pm_runtime_resume_early(struct intel_display *display)
 /* after irq resume */
 void intel_display_driver_pm_runtime_resume(struct intel_display *display)
 {
+	intel_ddi_mgr_verify_state(display);
+
 	/*
 	 * On VLV/CHV display interrupts are part of the display
 	 * power well, so hpd is reinitialized from there. For
diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index f878494bcb388..e01f367007424 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -10,6 +10,7 @@
 #include "intel_atomic.h"
 #include "intel_cx0_phy_regs.h"
 #include "intel_ddi.h"
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_display.h"
 #include "intel_display_driver.h"
@@ -1173,6 +1174,17 @@ static void xelpdp_tc_phy_get_hw_state(struct intel_tc_port *tc)
 
 	tc_cold_wref = __tc_cold_block(tc, &domain);
 
+	if (intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port)) {
+		tc->mode = TC_PORT_DISCONNECTED;
+		drm_dbg_kms(display->drm,
+			    "Port %s: skipping PHY readout, legacy DDI allocation unavailable\n",
+			    tc->port_name);
+
+		__tc_cold_unblock(tc, domain, tc_cold_wref);
+
+		return;
+	}
+
 	tc->mode = tc_phy_get_current_mode(tc);
 	if (tc->mode != TC_PORT_DISCONNECTED) {
 		tc->lock_wakeref = tc_cold_block(tc);
@@ -1195,6 +1207,8 @@ static void xelpdp_tc_phy_get_hw_state(struct intel_tc_port *tc)
 
 static bool xelpdp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
 {
+	struct intel_display *display = to_intel_display(tc->dig_port);
+
 	tc->lock_wakeref = tc_cold_block(tc);
 
 	if (tc->mode == TC_PORT_TBT_ALT) {
@@ -1203,6 +1217,10 @@ static bool xelpdp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
 		return true;
 	}
 
+	/* AUX transfers and modesets reject DDIs without their legacy allocation. */
+	if (intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port))
+		return true;
+
 	if (!xelpdp_tc_phy_enable_tcss_power(tc, true))
 		goto out_unblock_tccold;
 
@@ -1227,6 +1245,14 @@ static bool xelpdp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
 
 static void xelpdp_tc_phy_disconnect(struct intel_tc_port *tc)
 {
+	struct intel_display *display = to_intel_display(tc->dig_port);
+
+	if (intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port)) {
+		tc_cold_unblock(tc, fetch_and_zero(&tc->lock_wakeref));
+
+		return;
+	}
+
 	switch (tc->mode) {
 	case TC_PORT_LEGACY:
 	case TC_PORT_DP_ALT:
@@ -1733,6 +1759,9 @@ bool intel_tc_port_connected(struct intel_encoder *encoder)
 
 	drm_WARN_ON(display->drm, !intel_tc_port_ref_held(dig_port));
 
+	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
+		return false;
+
 	if (tc->mode != TC_PORT_DISCONNECTED)
 		mask = BIT(tc->mode);
 
@@ -1880,7 +1909,9 @@ static void __intel_tc_port_lock(struct intel_tc_port *tc,
 					  false);
 
 	drm_WARN_ON(display->drm, tc->mode == TC_PORT_DISCONNECTED);
-	drm_WARN_ON(display->drm, tc->mode != TC_PORT_TBT_ALT && !tc_phy_is_owned(tc));
+	drm_WARN_ON(display->drm,
+		    !intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port) &&
+		    tc->mode != TC_PORT_TBT_ALT && !tc_phy_is_owned(tc));
 }
 
 void intel_tc_port_lock(struct intel_digital_port *dig_port)
diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
index 0f35105b7d29c..795eee2537b9d 100644
--- a/drivers/gpu/drm/xe/display/xe_display.c
+++ b/drivers/gpu/drm/xe/display/xe_display.c
@@ -13,6 +13,7 @@
 #include <drm/intel/display_member.h>
 #include <drm/intel/display_parent_interface.h>
 
+#include "intel_ddi_mgr.h"
 #include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_device.h"
@@ -337,6 +338,12 @@ static void xe_display_disable_d3cold(struct xe_device *xe)
 
 	intel_dmc_resume(display);
 
+	/*
+	 * TODO: Move this to display code, keeping it before
+	 * drm_mode_config_reset().
+	 */
+	intel_ddi_mgr_verify_state(display);
+
 	if (intel_display_device_present(display))
 		drm_mode_config_reset(&xe->drm);
 
-- 
2.49.1

