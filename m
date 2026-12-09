Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796845192;
	b=A0weu0CXgFW2TMgRZL0Cn0XZq28pS8lDJJhmczk9TComK+iHB+jzBuL2aakx3U5Uwsf9
	 vhPvZDijnwcn6GRwOyfLVXsAE119osaC6EKEvRQZ983FM7pWIidNVq+J8U84PCV7O+wib
	 isCp+x04V65hooHsmAa6udTThf51zzoakoV0KOse35t+fY4jTXMdybrI5U6HBvv+X+sMl
	 4eq+bPWPEE8oSVpcqDBvE/TDEvZxCHdwSPreCkwRv4JMENZoFmb/Om1NGb1khnKdAcqYd
	 WIRqiOuzZDNYcgU7WIwAD+9FNBBFliolYXAF9E72lJeag0/+04voZ/OQ1YLonP5Wcvg==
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
	bh=NwIh7w5XCyWRsHqbp5rGL//3N3eWqnJ0/fxT5O9BoWk=;
	b=ULEZXCbkX3s3bDTmy+h7g3rIoAepBMvhdQCaaShOKQjpVBXK1C8OQxPny4ZlEwed7oSv
	 UGGZ5N5CiTMXHPKjb+hmqQQVr88WRa3kL0YTxllJm8/WdAl32P55v5Ii/EJVjLQhCc/L4
	 frKvFAlb5MreNDJB0Xe4X+ktx4eLc6t+puF+G4/V9+X4SVQwGU6p01wSuK2mBf3exvinu
	 PMG7IpoyOxrCfufrPWhLE1r6RMdtyfP2RrG/wro/3hpiMwfKJrexZUOakczpPgQGnzrA9
	 FSN/TqHf5wqP3ZpuB9x8LFuO1xFgc4hV5QxGIYUrQkY1WrRQ/je0HkWTljvxg6c0rFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HBf6eFzc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8958606A325
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 19:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8958606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HBf6eFzc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796845192; x=1828381192;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=NwIh7w5XCyWRsHqbp5rGL//3N3eWqnJ0/fxT5O9BoWk=;
  b=HBf6eFzcviTx9zsEpFB7gcjDwXdZJGLHfpa9b/ytrMKze2/rfyOzPfuT
   tgo5eLhD2uQfPUs3ieaenkC1devlfSQFj84tdYMrSx70VwFzSRIIecNTI
   /w2RzY08KGjCmpxEa1iuWOq7pJYQi97n6GL1r5UgI6vpmNpzfa04/0+UJ
   /BDofC4WmnfiAE+Q+rYnqDePbM3M8x3UlivUTymxDtOPs6KD58kZhm2ps
   kYDYSmiSqZ9zqjQ4/EYH3C+AIHm+PGxvpWiCwYpes8FGZ3Nx/3QLeD1/1
   cN3uwUkruA3aEzVEpQcKrEwUHHckVlEkVPUzkvo4BU/itN1QrjEGtS017
   g==;
X-CSE-ConnectionGUID: Escy1EJQQdOx36yJikO8+A==
X-CSE-MsgGUID: uOT8fyrPQdWau6A3Zgoxrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5738541"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5738541"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:39:51 -0800
X-CSE-ConnectionGUID: c0HTwlFPT0ac3e3SXl5bPw==
X-CSE-MsgGUID: X8Ivy6hbRpGB+ha0BxxwCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15396628"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:39:52 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:39:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 11:39:50 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.6) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:39:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o9csH+8lYRSNNslfPUw8Fz85c7aQGPrftOgkms3ZzckMfYqZ8rZAu4VXOtn5ezxDu9vBrnmwqs3K0LEHDM8lLDRS2CXgerDKmRMrlWAZ+9rRjgL6L3tFlOnoz5M46lmS5mpfRJ16IJGyZqeoBxhvyUSZiktRPkg+aix/lkEyCiJAcqsG5G/NzHqGWAGGncAuqwlrGlmcbIeNSI0XDotPSKjnI6vr5czf7kSdMwWtpgesPUyZtOKR/vs+sCiICglge8sOsiXKFqDdWUzPeZO3Oxrjay0Z5iUhowMndfYh8olosKNOLXegMk4tAilcMVUrPey8UlpnggdUBo6jLrddPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NwIh7w5XCyWRsHqbp5rGL//3N3eWqnJ0/fxT5O9BoWk=;
 b=oWpyHQsIJL6F2QC1agEPJGVemCKCUDSuQNb92UFWvxBo+Hrmaii9+pSMrmWq6sn7jGFmdf0y8d0OcK867+fqDUePYc6Yb0a7z7GZyuJEEZUneqejGkbtO7pJfqxXwiZJV0/mZDYluVIvFxKRlm7i5Y4zMJr5pBc0R6oCpiUkpmanCLwb7Ncv41B4kqRelLbS3CLGuQgw1uHucVBVcb7fYYnAOE3u4li7or6epqhO6bM3uQwGG0aRl9SgLVAjNu+/h7hu7claC0BxqMeGWiGRA3AN59y6aNKxraKcuUepEGCo1qf2xcfn02gqqpJb6NisoD6Az6/3jryPi09JSMeD1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH0PR11MB7633.namprd11.prod.outlook.com (2603:10b6:510:26c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:39:42 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 19:39:42 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <sashiko-reviews@lists.linux.dev>
Subject: [PATCH v3 13/13] drm/i915/ddi_mgr: Enable dynamic DDI allocation at load
Date: Wed,  9 Dec 2026 21:39:31 +0200
Message-ID: <20261209193931.32697-4-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-14-imre.deak@intel.com>
References: <20261207192418.1584765-14-imre.deak@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: e90792f6-a905-4a6f-8e33-08df562c2bd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261009223027099003|10067099003|261102123227099003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: gVIL1lkIdqWlQZJYXHRBhg91ToY0FtFTbWnhTwRAc7iE47cGmva0dhLUcSaAHm9ywreX6PYb5FdaCjf0iI/qarL5NQBYLG/R4nOEraATK6OATIsnhMCw8SmN76wpet0WurKC7wQq8ttAI+CDqsmScVxhmY3mO/59xeWz0b2KMVj+tlFF1cJ6x4V5kTFktqhQd6aUCIZu4Tjf9KFWoUd1NHQHG/n/PCGshz4zz3azumheL5J2hzkXEd0aLJO+PMd1Xv+tcJAVeLKw8N8sICSa92Vb9sqbOd26CiFNwksF7q6uWBh4pNfjLKaGgGViXL9dqj4AuVeaDOEKCLJ1KlPs3WS560mYKjBcFN+SCe4ACx31+vbNOn8J9wWuVn0a3dFzmfaajSEdkjoU5HxZPjuktkyjbwgSfxl7nwbTOzQ+/j5JVKUyFLOI2ZFnCg3bsU8b9uU+3TJnTVkUOOHi3ou8uGCmqk+y9KtlAfO9m9rtgvxmuWMEGSVqkvOCWHaFamJmnx2BA7VFnV2t70RBcJJfk8rKZJRMAc54UX9hjF+zQQG3BSOiUae118tPK2WU88wliidmhMH3I2LdA/1ugVmAdQmg3E9ps9Z3EJmpNt/m8PdK3G6Tc41oqh54DH/t7/kiN7x94i0i8fpDc4qoPGupXm6DOJTNat93M7RBc2jS6K4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261009223027099003)(10067099003)(261102123227099003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6KBX4g/aIJy0I8bhwe2XzdsZXQcJ32Gp2k274+eYqG5cszfyHAH5P49KZ0kd?=
 =?us-ascii?Q?IPanW+ywOsw5bwzLQmbeB1RLHPRajS2umP4tJAZJZH7FjHsE+qzyjp1x5Yzh?=
 =?us-ascii?Q?v9R7YcOc54HV94jGYDcaMl5Pe/S37HJuHl3jwp+KkNQY0sK2DOuugPW2SgPh?=
 =?us-ascii?Q?IKUAFAlx34/t/F1tXbdsO9dsRy1Zj2NgRUeTJ0zrGrf9jCADM4fx92msG23v?=
 =?us-ascii?Q?XgT7ssiO/00wtL5oiUTErPPoYU0r3YJzr+SvU8BvSGRKMDJ4f2myKbp5a9oC?=
 =?us-ascii?Q?Rh2nljqBf8RIB4d06vW2fr0inrg6AAl35pBJBrY9NADnptft5ZxsfWcL8aHT?=
 =?us-ascii?Q?UuqxwtR+5DoAPnBLEondm1Y23EFNpOEzqyluGerslcvWXQB2bxne2sknJwKv?=
 =?us-ascii?Q?3dyC4JIwmLdGyvIolpUYGDNAOYpzM9lhkz/xrGd91LGrQQhLmSt/oOtZOJiZ?=
 =?us-ascii?Q?nvfFEKx7x9j2xUQYrJ726zLE6NHQqrF0ZytJw3zTqMq039QW5yj7XxfQbZ36?=
 =?us-ascii?Q?weoCGIG+g3w4fOhJqiKutpk0DWxFWC5efWwabi/9qvIaGOosr/yLkqiwtdlw?=
 =?us-ascii?Q?PPeUIoVLxJtKsXkqSAlnqorUjaX/orZWH5Xt0srZtAJZZunD/496RLLGb3kA?=
 =?us-ascii?Q?1WYISEf0gIdQChdmcwnh6cP8tmuxbV14fcN8dHLolk7j7tf/I4/ilU4TcMsf?=
 =?us-ascii?Q?mhEGVDCssfeMOmYwxzIuNAWVpE7e62oVtDYflAY5O3VdRwTL7V2oGVk4eEn/?=
 =?us-ascii?Q?vt+yVKVotSpfPnpRJiYk1RIH3O9dcExeaTsKEa99uJTvX+gCO1rTP/Zm2+IF?=
 =?us-ascii?Q?/Gp7+60wJNl71pknlCsiGJV1MtV2Qkv4frC4Kai1y8R+PeQq/MvRhmywM+/l?=
 =?us-ascii?Q?puqJ0h8PcxooekYNN2liS5nDwyFN4yMSZpWm4HMqJdIF8F881lzOm2fFSCpA?=
 =?us-ascii?Q?xms2acHQyizFQU90yVGEH6tkbivf4/LctUkoG0kte4GstlCcgWqikK+zkdHu?=
 =?us-ascii?Q?jgly+1ViJuOHKWSTMQR3r0iWi5fzQoVgEU+XtmwsRPTMefBIOmMWPZLPyENj?=
 =?us-ascii?Q?X0If2/UQZfM4iDgyrD7BrH9bjRe0GFfd0WySs9FxCANeaHbjbfdyuUaHvsFT?=
 =?us-ascii?Q?diyzmHGc8chsWslQ+//tvErII/xiRYVkz3K5Ee/DGK7W89YjWjPQziEsBYuN?=
 =?us-ascii?Q?BeCs5Z80G7C0wviNXL/xP5kncJlbSaXIdJQ94G31G0DzDzduUYp/oha/PGZF?=
 =?us-ascii?Q?LUCzAANznDOynHba+Jt+ubxIdNN1PxBvFcUOjs1K5EICxgLT0u7QzpX4GeYG?=
 =?us-ascii?Q?lln8R0SFpxYOxc5hViJ0+aWSYe6T8TGv/Z1tkgl9kd+/qvWl6t8jxrn+jFMq?=
 =?us-ascii?Q?yw4ggZQUmQMXtpuSibSMv5lumpJvVyKqKEzFhOHTpMWq5d0cp02Rzu3eO3O6?=
 =?us-ascii?Q?yXUPu33t34MqdWTB7EAJ2VYnBz6TAi0aVW0izVLXdH0TiBCEg5gr8TKv+HVZ?=
 =?us-ascii?Q?sqEqnGrHsLqnbK2+9YXBsduzcAvW+pCK0/kzfM97uB2GGR/WVq1Nj0wAnD+v?=
 =?us-ascii?Q?MUuoYHBTUyM6Ir7wCpm/Ip81SQBjZDeY4qLEz0eDj41zEd4gksJMsr1lKTma?=
 =?us-ascii?Q?L/8k5N8rzjr7k0CnoFBGa3X84Ent4XJ2wCZxC3/o6NMH8uLCuRx5g6BCP6Y9?=
 =?us-ascii?Q?EzeRIzsQuVAguZETyIUjk/BYOE6XV8Ob7VHehNpo/TMTe3BgEua9uED+oqp0?=
 =?us-ascii?Q?oaAfd+yq8w=3D=3D?=
X-Exchange-RoutingPolicyChecked: Tc4NNrzHei9P4AXKvyXD2pa0Bt/6SLAm07P6IgXgiSpx0YwUkQU8up53p28GlH5BLjLvNd7lnKuZef6coiy5wBany3A/D3ydSoObTg8aNvCA9Oq8t/dBgBwVPHDhnT51mtoV9/UKiYzT6F03YkkJysP3FROiquCWKubzeb+9zC909AQCyNNJR7xEFXzDhHhdkCczNPOfBI6vrysxI7bSsrCdfw8ZUEeOMUwwUln7CMeqBrD05WRQXkGlqOAc68zuwcYGk90Ta2JcvvVEqMCVLv0rCmccGvGciO6bK2WB6qp9k/vQMsP5NifOKukurqHLCFb+z3Xx78Ikd08JRnw7uw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e90792f6-a905-4a6f-8e33-08df562c2bd4
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:39:42.6577
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j6B3JPTWPjzENpmQ22ydmro4Rca18RIiKrHElFgvOjvHRshe4OILYaY1Z+Tghx1KhERGVcimrc/cIHSQMUd/vQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7633
X-OriginatorOrg: intel.com

Enable the DDI manager before setting up the outputs so the legacy DDI
assignments and HPD mappings are ready when the encoders are created.
Once enabled, the manager also updates the assignments on system resume.

For now, this enables only static legacy DDI allocation. Legacy DDIs are
inherited from BIOS or allocated only during driver loading and system
resume, and these assignments remain unchanged during runtime. Runtime
reallocation support will be added in a follow-up series.

v2: Unchanged.
v3:
- Initialize the DDI manager just before setting up the outputs (Sashiko).

Cc: sashiko-reviews@lists.linux.dev
Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_driver.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
index ee027a9d7c3a8..60ea66958a2c6 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.c
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
@@ -502,6 +502,7 @@ int intel_display_driver_probe_nogem(struct intel_display *display)
 
 	intel_hti_init(display);
 
+	intel_ddi_mgr_init(display);
 	intel_setup_outputs(display);
 
 	ret = intel_dp_tunnel_mgr_init(display);
-- 
2.49.1

