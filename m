Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671502;
	b=n03/nXkWACSwfLt2p8+ZP1SDpNozEO7VyG43njDu96GHRfIvK5EL/GWHQO8Que7rVW5v
	 IT5kyAcEllWGFgSOTas9/hyDO5DNUhLMCzRRd46IOOwjGdjRLFXF2a+rBUsBcravows9H
	 Z3pHS1iIzpYAq5sbWLi0JA+OcaDZ5phlUd6PfeGzFr01FSBGLk1wiQP72yiGnr++3vBaj
	 r+JzwOeyrIJIwxbGyzitA7Vv9OhsAFyZ1kqdGQjIn4suuloGSdhjGdbjO83KRtGpnSDPa
	 nBAzvOK9iZgYWxLRJv4wyPxMaG2DSwN4i108H5a+lsSmbUNdv7lXHvyQ3Obw1G+NeaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671502;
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
	bh=R3QfQeGOOvGLolU12BbTR3QGg5hv/ncIXIkPLMnbxYI=;
	b=YPS8Hqyco/Byi6DpZF4AsspY4kdqBkgosMab0LnUNqzezJ35yj5jB2kbiM0F60CkF71Y
	 u2930mKehgqfVZ3tqGzRRaYvxM6EiGEFQYu6i/8HUKH44+lO4ix1SoDhZawjoETYjwYzj
	 EE53L8TXRUIKbul1KoIRmLL2tWcaFjBrHLKz57eNwSZFuq2duaHn6plvLXyvxA/nFi2Nk
	 rm9CDJXo/6ce6oMUMWo4afwHTLKLx9W6WUFrOLCNMejOp+o8N8xYiB+lwmwwWBDYPQ305
	 3Kva8JVrH5kK5oaPrInQgESyyAMbOrFI4DYL22G+vXAOk+i4fkzATeca/fiALY95SFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=etIbx4GU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807CE606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 19:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 807CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=etIbx4GU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796671502; x=1828207502;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=R3QfQeGOOvGLolU12BbTR3QGg5hv/ncIXIkPLMnbxYI=;
  b=etIbx4GUNP0W/9mthxPtbn3BZV09KGVtv3f6gL63yqDVTzrdGl6J8Ucn
   SZxJiU2HPAueJ0oLXGBLVKOeMDXIta3fu/380qLwL/vcTD2zYH+qdDHAc
   4mSeka0kmXn8smF45Ftf3u/xKr6YGO/fb6VMEDnzxmgHGyE6POfVduBQ4
   zrDWEIHswnVLN60/YUWKQ3M/mDx3lHcY2LJ+7XAjIpRD/ePolxMh9UP77
   6mzsnJ7dfx00MZlnDjy5IDrYSHOW4HgCnPl4mKtsY/iGp6ZfQCc/AxbaY
   bXYZ1psFxX3EmGF5ZAonwEe1gP4aUCxYLtFaWG8Ee50fV2PG/sE+pJve5
   Q==;
X-CSE-ConnectionGUID: bWIkjBy1QiOE8X9VREpV2A==
X-CSE-MsgGUID: XoJN/VzoR9CeWlN4YjKM2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5482976"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5482976"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:25:01 -0800
X-CSE-ConnectionGUID: +CJSNi4HTpqaxAZrcZ/AVw==
X-CSE-MsgGUID: PQEngAB3TCyjGV/fbu6M8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14898196"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:25:01 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:25:00 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:25:00 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:25:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IRRAjm9Lt+fHdtZP8UXei5EwdLmedw/NjhO1dENfZdusaI/46H4Hy8b5Rl8uY3cnH7Dq7qnsD9HzaZkNC0QMJbBMeqGs1BDUBp8aC1amI0CGt4gNXe6woSW96NqQmaAmbE+qy8JwxTxnl9J+XBGYBg4Ut4UtGAsYN1Xi28k8TD2yQrVbo2uiK697VrS/89O0WXJ19JEeGYghdm65Fyax9HfF4zSNFcWedRQBfXtvroJZGZxcZGLgVVZM1S6PNFRprcLHE0+HalkHDrASpSOPpjVC+C4Gcgi+eBQu2DiSFLjKUefPwytslyundP6EQ3GuJNaSCmwNIWitBxCg7ozsIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R3QfQeGOOvGLolU12BbTR3QGg5hv/ncIXIkPLMnbxYI=;
 b=RDen2gAHcmWuEh3igLgQphiZy+dAMQbhHtXG+tVF9B0pf00HZu91MjGGt6Rk8GMDsblQ/YLHl85wzNghe17WAekpLk2IGL+C4ZBPBopk4T32AmrZY6Ff207yCaMwDxmxdXRITqHJqjOt0bR0CThqrhebYPxKW97dIlwzw+u+UADAe5dx4Q+PZ59H6KRSUBBRYTyIPBhOeSH6f1fYqq7vUUVa6lDFZ+I1G9Rk7FLXyE4WlKOcCEImcbsAoSMZjodPkLX+cHQA7o1AbQhxU4g5/fViIExtn6IeoBvvo9kt3Zd+ZfFQvLUl2+8ppmbqX3sBOAblg8C4/mJjda2fiJPWQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by SJ0PR11MB4912.namprd11.prod.outlook.com (2603:10b6:a03:2ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:52 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:52 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <sashiko-reviews@lists.linux.dev>
Subject: [PATCH v2 12/13] drm/i915/ddi_mgr: Handle DDI pool system suspend and resume
Date: Mon,  7 Dec 2026 21:24:14 +0200
Message-ID: <20261207192418.1584765-13-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GV3PEPF0001DBC7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6b3) To IA3PR11MB9273.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|SJ0PR11MB4912:EE_
X-MS-Office365-Filtering-Correlation-Id: ae28dc79-80b9-4eaf-9e32-08df5497c477
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026135527099003|261026121527099003|261102123227099003|261021130227099003|261026140227099003|261026130827099003|261021123027099003|261021135927099003|261021133027099003|261021121427099003|261022075727099003|261022113327099003|261022105027099003|261022115727099003|261009223027099003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: fuOFkdmf2mcy32L33etDfO/DMCc85B3/jAHcX6Rjhzy6Wwko2MqMLuJvJrnGgOgdpoXRPaQcBOwOnX3KGPei4VTxMVW75LdobplzWh8yz7pqAdEwMdGmPHKUvJLldQCdglaQoN1bXjpGJ18x2OYBH2pwOIYC62HbH0ckUZQddhpgtFnhGjpgsb5cAUTqj2kpnXoTKyFS8ogYR/xUlHdLzGENaUdkP2MaJeQSHuAKeyl6KeuWrvNGU8vMmkETK82SedeXxyMmAnXs8kp0p92ZkEm6MpHyZgmfnuvB2DA9Yq62TDtmDov6ENqFgJ6lPTEadgdt3MWJ3FPGD3ArPW1WKqCDhf0RqdVXxV4NstFN1mn0iVFb/b+tXzlBh7J4FBc6qHch2/OZojT7/QYGO+CZmPh8xH6aVy6Mu1SGZDluypDR8OsiUm4b1q1pI/4q2qmoyydZomfb41W4gywj1t2rZAZIgJ2Xuhf1HdFe7zlg0GWV9saq1BatWph6Ti6xazVyOF4j9oyvGuHZhXyEOfs13IgxZLYG97pRoWge5tmIzK6+/VlNY/pIS4CYgwQCbaW5xkyW5lKaHhc4wSa4BPhuWDTtmYyh4mHdJz2k+Q/ZCYOaVvkUGqD1MAnZJkDj1+GJhko8PrRyc1ZSflWR7R0No2xJpJUCaoOTrZzlXumHbhg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026135527099003)(261026121527099003)(261102123227099003)(261021130227099003)(261026140227099003)(261026130827099003)(261021123027099003)(261021135927099003)(261021133027099003)(261021121427099003)(261022075727099003)(261022113327099003)(261022105027099003)(261022115727099003)(261009223027099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bsHJnkUBjGM+YK40oWb0VEc2gFsGE/OFLR5T03Hm/iNbWhlc/dIOXENvDGUp?=
 =?us-ascii?Q?DI+dZocDP9me0lMN0oNuHgRsWYEGHdw4HlGSrAkLiijbNZwn/h6/dmY2Fyiw?=
 =?us-ascii?Q?39dLmuceeUE35lSyq4w8E+zQF69sq2R+/rH68hi0MHSX8ZSOKb2cou8KcAHv?=
 =?us-ascii?Q?7ItAiBz5cbTMvJLnt6r6Tcgw11+EAfWJb+NGQx6ArZqxnlgcyfRpXMumTS/g?=
 =?us-ascii?Q?9R1/+vEjylzqsFnXIBiBIW7zRRS6JEW6SnetwTFS/JAmrawTd2W5Ks34DUBN?=
 =?us-ascii?Q?wgXvCk2yDm3KvQtspsvFa0YMKzNLcQbv59Y+yEuEoruAV0UB2s3rIziy0ZTR?=
 =?us-ascii?Q?Gi31MoY1YUVBPVzDB19aHydSkOg5BhHNTE/Cn3Ej1vRKfsGy0FlmqAogZ+vr?=
 =?us-ascii?Q?QbvjYOtYKjmzmUkGK3NOxYIi61AIFELSbqID6fkSLNCWmAHX84LAJzo4Uv+k?=
 =?us-ascii?Q?RKD2J+5k/GaHcZBtXtozjNfTROaVkVe6kLlB0grh/TOd/JvLMznuI100oazB?=
 =?us-ascii?Q?1e0WAA4Ids8nv4q4lSBKobVenOkRv7/1CequsnPK1b6+8TFocw2nZ9Da1FFO?=
 =?us-ascii?Q?YV4V6MXs9e7vDuthY8gPgNWx3VsztZFkcCxMGc696r2CvIGO1osqQMoBU94o?=
 =?us-ascii?Q?h6cekJ+tQ0fC+yA9Z8+9URm2EwP9jhWfJddbhQHQkzzFWYysp2Pc+hdqN0nS?=
 =?us-ascii?Q?zKc8RrtxtKyYWWcEOx1WWT6QOuRRJjM5yaYMVGn8pwR5wOsUh6gw487soZKF?=
 =?us-ascii?Q?I7/uFs43uIJi677OXhhz8qm8v2EByxwisjO0nWdE4Lps6Ip9k4X4o3ay8Nd3?=
 =?us-ascii?Q?6SQMPLDt9AxP9ogP7KrpzCnSsKGmgegdn049wikLZzosnf2lTJZ8MGO75EW9?=
 =?us-ascii?Q?3fDkaTYwUY5hK4zpFMpEaHzsNGRATu0oAVTVct5i0626u0w4oqSuw6n0igqk?=
 =?us-ascii?Q?12NmQsAqS90C8NzXEGFzi/LNxMJ7eMv2/hHf5xvJmlDiWkKgg2Zq1s4D71om?=
 =?us-ascii?Q?zwhLv6GBVmJNuI6VJ9AUiglVGC/BP/0ne3joZ2jQ0vS2ZOrFfdWDN/7UcYuD?=
 =?us-ascii?Q?4BhFrXIvstfKQoK/2Vyt5+coEOtO8K22RzBmeuiWdGJRS2QC6hwDyQGzkQxi?=
 =?us-ascii?Q?H6abUz4KeSdUbUas7saLqFfJbQvVmHHw5h26DF1rG/yKLdh4AD4t1g3Dek7U?=
 =?us-ascii?Q?OnkO6KETKDflUR9KpQPZxU8pvlXgESesyvIedhI3FdsXK/NCG4wyRlQl0tqP?=
 =?us-ascii?Q?lP6HycXhqXLhxKA4NRIHhSIhAne0Fs8DP/xh3xEsTu30eV4tHuVVufz6sovN?=
 =?us-ascii?Q?t8QoWq2Ki4ZUh3APSOnrkCch/NWgMY2dkqSwYX189SwS2mN/I15HIXnrfhmj?=
 =?us-ascii?Q?LYf9GjTeQCylGf2rbXxc5+XcMxdpBQaKrTBo1Siwxr9TxNBX65qpxXJFUrYC?=
 =?us-ascii?Q?fJwi5qyOm0ad9xO9nd3PYN7RAe6dlqclI23VDbNBqEyqtx+S84/JXra8zR+p?=
 =?us-ascii?Q?cojZl8P5tqrpbhNEbwKlvU9vujgXQ0GC1tlBBcXLtTuanTdG8teUfajMxnhA?=
 =?us-ascii?Q?9XjN9IAG3xpvj/Y++5vE9CoZl111fsLn2SLaN2o7MZAp59X8aAvDSS+Zc4Aw?=
 =?us-ascii?Q?hJdTQ7ou2TI1T8qOBltLGLqOIrqxULjnuY6H8cpnGlOM/INtDHw0E7Z4MnD2?=
 =?us-ascii?Q?crvFFesVnk5cbVbarYJQrF8J54NH/OHGf9Vz0jhgcVIpIhD+mIjIyHKXLu2R?=
 =?us-ascii?Q?+ZrtM4U0Wg=3D=3D?=
X-Exchange-RoutingPolicyChecked: HFbkTq3cp6ThNQEhBc5s+I02gTusV2RlQZ6Y8Pd2efVWz4aEaLbUJqxYZxmzpw8flZPkDRpmaifiOOFnEJTOqo5QHqmcVzOcqc8Gd/PXRz6N5OB2/kQFbFpnhVR4Oj9pm5RliLLhtdscCMUHDD1YZx9fn2TzQmbGdPFYJ+rfeVE+E822SIcXtN3wF4YUVT9x0GJTU9CBiIQKmZccl0G23delQt7EQ/cntesvuIbpP5S9j4CyvmoKO0EjuGsJXFJ5N54mPjBCyYqGIws3mvVSBwpOo3QtXuRZA/KnU7Gu9oYnckJ2cYYi62vT/5DRuP9hrEJvatFUPVmgR8oqOCDZXQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ae28dc79-80b9-4eaf-9e32-08df5497c477
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:52.4774
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H8j2cIjWFzk/BqK3FzMoYuK5f8iMJvNrMnV54ijKSF/iwQquqWHsGMR0dIlySQD/5iu6Q1BVWZG4OAZo+N2VbA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4912
X-OriginatorOrg: intel.com

Firmware may change DDI assignments during system suspend. Rebuild the
legacy routes on normal resume after IRQ postinstall masks HPD, and
refresh encoder VBT data, Type-C mode and lane reversal before hardware
readout and modeset restore. Update the logical HPD pin to HW IRQ source
mappings while keeping each encoder's logical pin fixed, so HPD block
counts need not be moved between pins.

Keep legacy assignments found in hardware. When a legacy PHY needs a
new assignment, prefer its pre-suspend DDI before identity or other free
DDIs, keeping the same DRM connector where possible.

When a route changes, refresh the DP source rates from its VBT entry.
Type-C pin configuration has not been read out yet. Keep the cached
common link capabilities for modeset restore and let connector detection
rebuild them after reading the sink capabilities.

Disconnect the HDMI connector DDC proxies during suspend and publish
their backing adapters before the resume modeset. On failed xe suspend
recovery, preserve cached allocations and HPD mappings because HW HPD
IRQs stayed enabled throughout the sequence.

When restoring the pre-suspend display configuration, reject modesets
for HDMI connectors whose encoders no longer serve HDMI-capable legacy
PHYs, or DP connectors whose encoders now serve legacy PHYs without DP
support. If DDI configuration fails, switch the pool encoders to ALT-only
operation. HDMI is then unavailable. DP restore uses the cached common
link capabilities until detection applies the alt-mode VBT limits.

v2:
- Disconnect the HDMI DDC proxies during suspend and reconnect them
  before modeset restore. On failed xe suspend, use the cached routes.
- Refresh only DP source rates when a route changes. Keep the cached
  common link caps for modeset restore and rebuild them at detect,
  once the Type-C lane count is current (Sashiko).
- Skip DDI manager suspend during shutdown so the driver can re-enable
  the TMDS output on Type 2 DP++ adapters over DDC (Sashiko).
- Update each pool encoder directly in the encoder loop.

Cc: sashiko-reviews@lists.linux.dev
Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c  | 90 +++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h  |  2 +
 .../drm/i915/display/intel_display_driver.c   |  3 +
 drivers/gpu/drm/i915/display/intel_tc.c       | 13 +++
 drivers/gpu/drm/i915/display/intel_tc.h       |  1 +
 drivers/gpu/drm/i915/i915_driver.c            |  7 ++
 drivers/gpu/drm/xe/display/xe_display.c       |  6 ++
 7 files changed, 122 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
index 5c8f985ff3a60..35924f8facfdb 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
@@ -76,6 +76,7 @@
 #include "intel_display_utils.h"
 #include "intel_dp.h"
 #include "intel_gmbus.h"
+#include "intel_hdmi.h"
 #include "intel_hotplug_irq.h"
 #include "intel_tc.h"
 
@@ -983,6 +984,95 @@ static void update_hpd_sources(struct intel_display *display)
 	}
 }
 
+static void update_hdmi_ddc_routes(struct intel_display *display, bool enable)
+{
+	struct intel_encoder *encoder;
+
+	for_each_intel_encoder(display->drm, encoder) {
+		u8 pin;
+
+		if (encoder->type != INTEL_OUTPUT_DDI ||
+		    !intel_ddi_mgr_is_pool_ddi(display, encoder->port))
+			continue;
+
+		pin = enable ? intel_ddi_mgr_ddc_pin_for_ddi(display, encoder->port) : 0;
+		intel_hdmi_set_ddc_pin(&enc_to_dig_port(encoder)->hdmi, pin);
+	}
+}
+
+void intel_ddi_mgr_suspend(struct intel_display *display)
+{
+	if (!intel_ddi_mgr_is_enabled(display->ddi_mgr))
+		return;
+
+	update_hdmi_ddc_routes(display, false);
+}
+
+static void resume_ddi_resource(struct intel_display *display,
+				struct intel_encoder *encoder,
+				const struct intel_ddi_route *old_route)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	struct intel_digital_port *dig_port = enc_to_dig_port(encoder);
+	const struct intel_ddi_route *new_route = &mgr->route[encoder->port - PORT_TC1];
+
+	encoder->devdata = intel_ddi_mgr_get_devdata_for_ddi(display, encoder->port);
+	dig_port->lane_reversal = intel_ddi_mgr_encoder_has_lane_reversal(encoder);
+
+	if (mgr->enabled && old_route->mode == new_route->mode &&
+	    old_route->phy == new_route->phy)
+		return;
+
+	intel_tc_port_set_legacy(dig_port, intel_ddi_mgr_is_legacy_pool_encoder(encoder));
+
+	/* Keep the cached common link caps for modeset restore. */
+	intel_dp_set_source_rates(&dig_port->dp);
+}
+
+static void resume_ddi_resources(struct intel_display *display)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	struct intel_ddi_route old_route[INTEL_DDI_MGR_NUM_PORTS];
+	struct intel_encoder *encoder;
+	int err;
+
+	/* Only normal resume gets here, with HPD masked by IRQ postinstall. */
+	memcpy(old_route, mgr->route, sizeof(old_route));
+
+	err = configure_ddi_resources(display, old_route);
+	WRITE_ONCE(mgr->disabled_ddi_mask, 0);
+	if (err)
+		fallback_to_alt(mgr);
+	else
+		mgr->enabled = true;
+
+	update_hpd_sources(display);
+
+	if (err)
+		drm_err(display->drm, "DDIMGR: Cannot restore DDI pool: %d; using ALT mode\n", err);
+
+	for_each_intel_encoder(display->drm, encoder) {
+		if (encoder->type != INTEL_OUTPUT_DDI ||
+		    !intel_ddi_mgr_is_pool_ddi(display, encoder->port))
+			continue;
+
+		resume_ddi_resource(display, encoder,
+				    &old_route[encoder->port - PORT_TC1]);
+	}
+}
+
+void intel_ddi_mgr_resume(struct intel_display *display, bool suspend_failed)
+{
+	if (!display->ddi_mgr)
+		return;
+
+	/* Failed suspend leaves HPD IRQs enabled: preserve cached assignments. */
+	if (!suspend_failed)
+		resume_ddi_resources(display);
+
+	update_hdmi_ddc_routes(display, true);
+}
+
 static u8 legacy_ddi_mismatch_mask(const struct intel_ddi_mgr *mgr, u32 resources)
 {
 	u8 ddi_mask = 0;
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
index fddd69564b84d..6ddb30e826d4c 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
@@ -14,6 +14,8 @@ struct intel_display;
 struct intel_encoder;
 
 void intel_ddi_mgr_init(struct intel_display *display);
+void intel_ddi_mgr_suspend(struct intel_display *display);
+void intel_ddi_mgr_resume(struct intel_display *display, bool suspend_failed);
 void intel_ddi_mgr_verify_state(struct intel_display *display);
 
 bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
index b018608eae032..ee027a9d7c3a8 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.c
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
@@ -781,6 +781,9 @@ static int __intel_display_driver_pm_suspend(struct intel_display *display, bool
 
 	intel_encoder_suspend_all(display);
 
+	if (!shutdown)
+		intel_ddi_mgr_suspend(display);
+
 	intel_dmc_suspend(display);
 
 	return ret;
diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index e01f367007424..df591966e08ef 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -1595,6 +1595,19 @@ static bool tc_port_is_enabled(struct intel_tc_port *tc)
 	       DDI_BUF_CTL_ENABLE;
 }
 
+void intel_tc_port_set_legacy(struct intel_digital_port *dig_port, bool legacy)
+{
+	struct intel_display *display = to_intel_display(dig_port);
+	struct intel_tc_port *tc = to_tc_port(dig_port);
+
+	mutex_lock(&tc->lock);
+
+	drm_WARN_ON(display->drm, tc->mode != TC_PORT_DISCONNECTED || tc->link_refcount);
+	tc->legacy_port = legacy;
+
+	mutex_unlock(&tc->lock);
+}
+
 /**
  * intel_tc_port_init_mode: Read out HW state and init the given port's TypeC mode
  * @dig_port: digital port
diff --git a/drivers/gpu/drm/i915/display/intel_tc.h b/drivers/gpu/drm/i915/display/intel_tc.h
index 6719aea5bd582..6d32eeb91d8da 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.h
+++ b/drivers/gpu/drm/i915/display/intel_tc.h
@@ -96,6 +96,7 @@ void intel_tc_port_set_fia_lane_count(struct intel_digital_port *dig_port,
 				      int required_lanes);
 
 void intel_tc_port_init_mode(struct intel_digital_port *dig_port);
+void intel_tc_port_set_legacy(struct intel_digital_port *dig_port, bool legacy);
 void intel_tc_port_sanitize_mode(struct intel_digital_port *dig_port,
 				 const struct intel_crtc_state *crtc_state);
 void intel_tc_port_lock(struct intel_digital_port *dig_port);
diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
index 017871b9aaa2d..fb78a743fb633 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -54,6 +54,7 @@
 #include "display/i9xx_display_sr.h"
 #include "display/intel_cdclk.h"
 #include "display/intel_crtc.h"
+#include "display/intel_ddi_mgr.h"
 #include "display/intel_display_device.h"
 #include "display/intel_display_driver.h"
 #include "display/intel_display_power.h"
@@ -1243,6 +1244,12 @@ static int i915_drm_resume(struct drm_device *dev)
 	 */
 	intel_irq_resume(dev_priv);
 
+	/*
+	 * TODO: Move this to display code, keeping it before
+	 * drm_mode_config_reset().
+	 */
+	intel_ddi_mgr_resume(display, false);
+
 	if (intel_display_device_present(display))
 		drm_mode_config_reset(dev);
 
diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
index 795eee2537b9d..590a6617a0933 100644
--- a/drivers/gpu/drm/xe/display/xe_display.c
+++ b/drivers/gpu/drm/xe/display/xe_display.c
@@ -298,6 +298,12 @@ void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed)
 
 	intel_dmc_resume(display);
 
+	/*
+	 * TODO: Move this to display code, keeping it before
+	 * drm_mode_config_reset().
+	 */
+	intel_ddi_mgr_resume(display, suspend_failed);
+
 	if (intel_display_device_present(display))
 		drm_mode_config_reset(&xe->drm);
 
-- 
2.49.1

