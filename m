Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796845184;
	b=BEGPMSUmk8PZiCg2tyLVoKdbKnMJ5EWFNNB0oJoG1/KSCQHKNhqNcs8ZkjDev54xqPW3
	 /kTzuUUDGMkpJrhdFkB+9uDhZFadP97qmNSIoqG/GU6g/1ckqkFVmtG+xXQ0nk8owYOm1
	 tV4fh9DfNyv0yUOyN72J7iguKMT7YVrU42dGZGRgdgju4Sfzk32EQuH+SgMVC4L4eJowA
	 hjWJwIZk0p4jBB0GTbkOeoWDQ1k+aRGX0FkzDv5o305p7BdmNyt03JemLiVkbfyDOrlkc
	 i+0+zEqg5iQg9I3ODq42yJJmygQqgR0KS2h97LicKymd8D0loOMW0LEI/L2haSZUDIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845184;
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
	bh=Fp3iPidWRXliZx5/mijB/eybaMHQj+IpOPrJsbpv32k=;
	b=hgMkPddBbErEJg8JPa43NuEf5V3kmffdJxQjYt7NkXZi0vszu7B1KB3BAby75YBTQxAm
	 AZUeeL2urVuh4iWcgfNemdWYMh2mi3bjWG6gcy/tp21g0FhxxJLqYtiIBTHvCs/qmi3+h
	 HUcRVC9Hy/Gqlpr/B+/RkIBfS7SdXANkH/omw5sC5kI8XGvNWJvSaENVU1j3C//cK+9Xd
	 /TLujRUhENs68jy7euDorzItouJjF+F6K0MVx1755GfGVxm2Da4SAf+QXA+18CfHWVNby
	 OD4/XwLgyBu0bHI04X2RpUQI9PFQZ9v2rgLzxJd7PafGJJoInU76/oY2hWhWcbpg4Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OYMnrZlJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1735D606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 19:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1735D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OYMnrZlJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796845183; x=1828381183;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=Fp3iPidWRXliZx5/mijB/eybaMHQj+IpOPrJsbpv32k=;
  b=OYMnrZlJS60kWBTzphFbZgN3IRNgJFIfwHPmubS77y68KjPNzlVIuoZJ
   3nciF+GjoLJ0Hj2NUxdwzXu/KRbdjNXmn8yKbJX5mCcttqMd2ukUrDYmH
   OjTOFhDTeT52eM4XmGzUsWNixu4hcZyO7t6BPlS9D0+RKTwhtHyj1ZZZt
   dK8hj+n1dhjeyOAj7QbuLLrbBWeFrT8qbWzNTL9aIbK+AHxEtY5hUwwx6
   7ixcgMZox3w0W6O2Jhy9wwpET29U21XOV2nkk8tfzxgkrtMK1yWyMKtV8
   QM69siZgH0nVibmBBannNUQ1ihu3cFQx35BCtf6v4ewISEYJUW9LvZAMI
   Q==;
X-CSE-ConnectionGUID: lgsFJOi4SSaShosZEGJsnA==
X-CSE-MsgGUID: ovp7b6UwR9q/POMMy/gAPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5738519"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5738519"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:39:42 -0800
X-CSE-ConnectionGUID: xC3zD/MSQeugiZGohIt82w==
X-CSE-MsgGUID: M3MtY0NKRtOHBROCPt1rKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15396599"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:39:42 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:39:41 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 11:39:41 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.39) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:39:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C8dg6/nThQLXKY2tZwFNUXQRaV1CT0R/5k819j1acog306qhIMH6L5WBvM4lR+OYH9l5Q/Ax64YcGxLlwHUxG72YmpQ1+Y73AigeGLZUj88VhRA89YmP8BN7yrE12glwC4oUOf9+OkAdq2GIbv5FhO1vWuaX/pLF61lDIUOdcRJYCLcmdSoN0m/axaKL5NAKO8TAwOBXIMFSCIMqszzuN5c3/dAusRhqtoyjzSobBcl65EagxDVqnhadxrlGVJ//2nhfcnOSFVe0LO//Q97gL8ppLDmsUo6umoRw6cbokI2vXEDJ4qzQmCZ+phqUGy+Vm7xqlAU/Q0eNDpNQeGaBCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fp3iPidWRXliZx5/mijB/eybaMHQj+IpOPrJsbpv32k=;
 b=bM0KC4a7D/gctKlFpNdcfA0Q0vfYINuODPrKayzri+nfkKsTyYreiVj6BnGklOICfAM8G2pGv0kNLFel3GLicIrvvYz2jKVlhYTCituqsWYd9xEprB/EeDAgFfnidO2kz2PoYyy7koda9outToMNGEOr766/k19M4KQgjeGHeNEYXgtAWNotecMPTzch+Y5ZSAEsqn2CZsrqWwg7khdipLv0veRg3mt5FmnhtfitYnI3Xh/6Ms+DWEUAbb+ZDYnJl6ctEn7h/+Ti4gWZ5/9qgWadNJ+OKNlNWhdHDaScIg962Lk6zpFfhSrBfCLeYquliucwDI5p61Sqses6iFNVsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH0PR11MB7633.namprd11.prod.outlook.com (2603:10b6:510:26c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:39:37 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 19:39:37 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <sashiko-reviews@lists.linux.dev>
Subject: [PATCH v3 09/13] drm/i915/ddi_mgr: Register encoders with dynamic DDI support
Date: Wed,  9 Dec 2026 21:39:28 +0200
Message-ID: <20261209193931.32697-1-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-10-imre.deak@intel.com>
References: <20261207192418.1584765-10-imre.deak@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 39e745ca-b939-4db3-c93f-08df562c287a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|261021130227099003|261026130827099003|261021121427099003|261021133027099003|261026140227099003|261026135527099003|261022115727099003|261021135927099003|261022105027099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|261009223027099003|10067099003|261102123227099003|261022113327099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: eUo5RO37Bw9VFbbww3bJeAunqAG0rEPRE5oHJVuVvPYwqeIZeAAQ7+RrX7LuhkZ1iRImvuEfqIgH1S+wZD55bXIyYuNojEkSL2qZ00BtBQh57fdkeMjfNIyebn7CJqw0e8dvYWqTySFxhzaXvm2M8hV3tEvibg/9S7nI8+ziJo1cFBbmWJ1CpfY0nlZO57k3R5uDxxMVOd8OmW6eorz/dFfu8ZNfnpDzJq9UO3N0X5Pqw4D15IZV5xhyRi47xk7XdlmLwDi3oLb3xeTnkLqWG7WGVQ5S/K4IJZdoKJt0WdsIk4p11X/N0nG8ScX6BxOKOoRXQi1seJh9l5ncU1MB6X1bl28tedos8lSccsiv22UH8D/t23oc2I0atn21Fqr33UnHBy+wY8WuZN+V5PHUYyXT3iq1meOVN7mY/IxLQ15rkztrLiUn3CBxmO+yyBb3E3Y/cwT7uw/GA1ncGRbPKafw91PExIeorKv/TP/NVzT1Qipxz3bRqInARptx9ToVNyBo1k7T7AD9iAtIubswTOHLcLxeqjiMcV7FMuqMMP5aeDu2C273mQvexmFvdQcCgAGFF2zkVpjrk0GqZwCYbOdV4cJfkgqVFBuOklWfLrcM1Zp/g/rvMfF900AazM4BAnDY0TserpcHODVwgq9YejWmL9Q5jXX0tCV9+blxM1g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(261021130227099003)(261026130827099003)(261021121427099003)(261021133027099003)(261026140227099003)(261026135527099003)(261022115727099003)(261021135927099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261009223027099003)(10067099003)(261102123227099003)(261022113327099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mih/tAPC2mex34VDAFRhEtFJdVLAnQkWxMowSdKNcmmLiMAA9JkXsDygPjpP?=
 =?us-ascii?Q?No3ZkQx/QXDYsOZer+LBLYwV6wJXuxZgBh3zL82x89UQonoVa8CbUx/kA7Z2?=
 =?us-ascii?Q?yULO+OpQz9+y2FG8ed9mbPC61Wts2a1Mi4kl+TsE5ePxiz2i7fKfvd5Op6z6?=
 =?us-ascii?Q?c7NSWevhnB50Zv4DlR43M8qVRHEwuxErqmpyczCOLcdXkKcw2aXuwD1mZSvF?=
 =?us-ascii?Q?4QoV+gwMFIFehKvwMjrHiy0/1BkNkOhd/xvBVvFI9teqd/5yOvr2kxI9KxAZ?=
 =?us-ascii?Q?oUhyms3BhkhQWRrJCCVsIHJhzgerwo7sla9Sqenb00H34vD+ZPIZNshXCsR6?=
 =?us-ascii?Q?Mp1OrXXjn5X/WwfLAfSWRuKuUbFbqNSlufsz4DJXK8XSGkqsG8xw2gazKHr8?=
 =?us-ascii?Q?irWQQNID4fdLoBkmZ5qpxSW4n1Vs761v1oyL63JSiMkuYeKjCq0uyPjKhsUh?=
 =?us-ascii?Q?WJQq0Ac2sodweyb2sIwzUvLp7EZkZFiAsd4g3L711iqxiCzHeSl20nTZ9/5u?=
 =?us-ascii?Q?LvYdTlVqMntN1scXO2AZzFbruUi6rI7sViPUx482sdDC1vii2P0yaWLTqacc?=
 =?us-ascii?Q?V8l4Vx9g2zZDrGVG6v66FAv+fyaSURnRIz5GNz6VnU3+HZupL+bodrwnvq38?=
 =?us-ascii?Q?d2VKGtmyfst/Nn+OtBhVGM5qBLqPP1/ftYGQKAT3qzuvYmKDe+8el+zlFsHR?=
 =?us-ascii?Q?xdYFqo7zQ44zia35WymbkoRijf7PnQXBYjouvAxFOsMTOSmss2YzrWLh/ksq?=
 =?us-ascii?Q?Tfs0y8lofQo3jlLKD/k5ssxleQVTaAeAEmWZfMEtP+G9F9TDund0m3JgYy6Q?=
 =?us-ascii?Q?vMIUEpWLMPgJkTdTp49HKYeHkmuJVSO5NHvKh1N4n991tzpkerHtCmYMLXRV?=
 =?us-ascii?Q?Wp/lHx1BVuemO4YeG9t4yo6TPX3TLnTg8zCG7KlzRzEQigFPondl4WxwhlTO?=
 =?us-ascii?Q?O2YcHh3E7UdBwLXcAEL97LQryte+RpqbcxZux73DfFiCFx0eoa5PIJUrbHVC?=
 =?us-ascii?Q?h1VpsSGGAEXQkwhHO0zPgvwhIwi/EcdUHdUGfR9dnn+tQBReT4v7SDYPHXw2?=
 =?us-ascii?Q?XH97r7kIrPDRyMaj/tT5bR5NGF9zwkuSzl2gl2stOA5NK2hqOhq1PuChpE0V?=
 =?us-ascii?Q?/cUFO05qWxYbbAXjUK6vhV6C7c3iwvXilL323V6KVwg/5Lj8oW7+UtHVtFvz?=
 =?us-ascii?Q?FbMuJwEZPFEOk1sbGSK6mUWVz7BtEbb3GtgCKyt8uJIOT7Xl74zN1YruqnFJ?=
 =?us-ascii?Q?xlOmxz/jt5aetYnvyy3BaMmzXd3qmASku773VLDUiWNDMkJdktokfeh+9nTS?=
 =?us-ascii?Q?owlbyGi94ttrx1TSynAVKeVkfJeFLlq7BVL2HilMZEJg2LczeCev0IVZ77iO?=
 =?us-ascii?Q?2UigljyH0UzH+GrxDWTulnpG95EH8bkcMpdslTYgFN0kP41ynWoMccZpEgi8?=
 =?us-ascii?Q?H7IBFFNK1l/OZQD5olThrSE2S6HyQZsw/j9jrOOVa9Rh6qiMsTAnuQcMNv9W?=
 =?us-ascii?Q?FuM3rlTK5eKVzTSOyc/vzM8iPwR1ATDvZLE9u1k1zyo9OQpDtMqS8xJHvOAD?=
 =?us-ascii?Q?LoV6CpHn7WV4+E76WHiQ8zBw9i1MBLHiX2aCX8b63r3iZ0LIiL9is1WvnW0q?=
 =?us-ascii?Q?vvy0KqI72kRrm5yPp8rFdABbgt3S1jd3zer1mK1kZJIC2OZRszr62BPde4py?=
 =?us-ascii?Q?99watLivBq0PdXfRvT7gYFJOUpurrE1X5+FVX85Dr8IkY5Eeirvcs7OFyR/f?=
 =?us-ascii?Q?Wx8eqZgQmQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: Gc+K2YmYpu9j1KO1qPTk7NyUKpTGMOrxYRc7qsnreiXSyf1hoZmOrFz8gAaRSWUVg8eXatJPWHDt+0v0l49uT/leop023wJwiDtkuvjd9fJ7jyPKk+k4C3Pq5wWWnkAGZ32Y309wkIyY9g+J9uoqNcHw/qH23aNd7B5CdqP+/2u2eKi27V4tm5kFDjQx+Onmavqs8Jd7BeA17QmxKonmJ7QYPAkMZN6hsOdApTFgT6JoHRVwUfeH2T2zW28WmHgfz/a9YIsGmGozJueAeBMJI6WMG/KipD7/0pF7PAwrIWzkSo6tm5CBxIIngFH7UkEd/OYaScnbVeBsqSBCICycqw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 39e745ca-b939-4db3-c93f-08df562c287a
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:39:37.1057
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OkS6kwz3AlG0TkutAUupKBCs6jODVWcEUGU9J0vgPSyRKZiYXGDVINhQN7wsNg18OAO6kYls7qdk2OP/K5ciUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7633
X-OriginatorOrg: intel.com

Register encoders for the DDI pool shared by dynamic legacy and
DP-alt/TBT-alt ports. Each pool encoder keeps a fixed DDI but may serve
a different legacy PHY or an alt-mode sink, depending on the allocation.

Register a DP connector for every pool encoder, even when its original
VBT entry describes an HDMI-only legacy port, since it may instead serve
a DP-alt/TBT-alt sink. If any dynamic legacy port supports HDMI/DVI,
register an HDMI connector for every pool encoder too: an encoder
originally described as an alt-mode port may be selected to drive that
legacy PHY.

When a DDI serves a legacy PHY, use that PHY's VBT entry for the
encoder's link limits. Conversely, when a DDI whose VBT entry describes
a legacy port serves an alt-mode sink, use the shared alt-mode VBT entry
if available. For example, a DDI described in VBT as an HDMI-only
legacy port can still be assigned to a DP-alt sink.

Select encoder->devdata and the Type-C port's legacy mode based on the
current allocation.

BSpec gives no guidance on how to apply VBT link limits to alt-mode
ports. For legacy and DP-alt entries the VBT port ID appears to identify
the PHY. For TBT-alt entries it is unclear what that ID identifies.

In principle, any CPU port (DDI) in the pool can drive the same DP-alt
PHY. Any of those DDIs can also feed the same TBT DP-in adapter and
reach the same downstream PHY through the tunnel's DP-out adapter.
Assume that the alt-mode entries, at least within the DDI pool, specify
the same maximum DP link rate and lane count.

At probe, use the verified pool mask to select one alt-mode VBT entry
for all alt-mode routes, including fallback after legacy allocation
fails. The pool membership is fixed for the lifetime of the encoders,
so the same VBT entry applies across route changes. Look for an alt-mode
VBT entry first inside the pool and then outside it. If neither search
succeeds, use the DDI's own VBT entry. Log a mismatch if the in-pool
alt-mode VBT entries disagree on the maximum link rate or lane count.

When the driver takes over an enabled legacy DDI, remember its lane
reversal setting for the PHY it drives. Ignore the bit on a disabled
DDI because it may still hold the setting for a different PHY that used
the DDI earlier. Enable lane reversal for a legacy PHY if it's set in
the VBT for that PHY or if it was already enabled when the driver took
over the port. Leave lane reversal off for alt-mode routes.

Reject modesets for a connector when the current allocation cannot
support it, while allowing the connector to be detached.

v2:
- Select a shared alt-mode VBT entry at probe, preferring one in the
  pool. Use it for DDIs serving DP Alt Mode or Thunderbolt sinks
  (Sashiko).
v3:
- Track inherited lane reversal per PHY. Read it only from an enabled
  legacy DDI so a stale bit on a disabled DDI is ignored (Sashiko).
- When looking up a connector's dig_port, check for MST first to avoid
  a race with setting its stream encoder (Sashiko).

Cc: sashiko-reviews@lists.linux.dev
Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_atomic.c  |   4 +
 drivers/gpu/drm/i915/display/intel_ddi.c     |  18 +-
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c | 191 ++++++++++++++++++-
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h |   8 +
 4 files changed, 214 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
index 8badcd4c04aea..874df5e60cedc 100644
--- a/drivers/gpu/drm/i915/display/intel_atomic.c
+++ b/drivers/gpu/drm/i915/display/intel_atomic.c
@@ -37,6 +37,7 @@
 
 #include "intel_atomic.h"
 #include "intel_cdclk.h"
+#include "intel_ddi_mgr.h"
 #include "intel_display_core.h"
 #include "intel_display_types.h"
 #include "intel_dp_tunnel.h"
@@ -129,6 +130,9 @@ int intel_digital_connector_atomic_check(struct drm_connector *conn,
 	if (!new_state->crtc)
 		return 0;
 
+	if (!intel_ddi_mgr_connector_available(to_intel_connector(conn)))
+		return -ENODEV;
+
 	crtc_state = drm_atomic_get_new_crtc_state(state, new_state->crtc);
 
 	/*
diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index 25e8dedd17093..c8af8417a45b6 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -48,6 +48,7 @@
 #include "intel_cx0_phy_regs.h"
 #include "intel_ddi.h"
 #include "intel_ddi_buf_trans.h"
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_dip.h"
 #include "intel_display_power.h"
@@ -5297,6 +5298,12 @@ void intel_ddi_init(struct intel_display *display,
 		intel_bios_encoder_supports_hdmi(devdata);
 	init_dp = intel_bios_encoder_supports_dp(devdata);
 
+	if (intel_ddi_mgr_is_pool_ddi(display, port)) {
+		init_dp = true;
+		init_hdmi = intel_ddi_mgr_pool_supports_hdmi(display);
+		devdata = intel_ddi_mgr_get_devdata_for_ddi(display, port);
+	}
+
 	if (intel_bios_encoder_is_lspcon(devdata)) {
 		/*
 		 * Lspcon device needs to be driven with DP connector
@@ -5479,8 +5486,11 @@ void intel_ddi_init(struct intel_display *display,
 
 	ddi_buf_ctl = intel_de_read(display, DDI_BUF_CTL(port));
 
-	dig_port->lane_reversal = intel_bios_encoder_lane_reversal(devdata) ||
-		ddi_buf_ctl & DDI_BUF_PORT_REVERSAL;
+	if (intel_ddi_mgr_is_pool_ddi(display, port))
+		dig_port->lane_reversal = intel_ddi_mgr_encoder_has_lane_reversal(encoder);
+	else
+		dig_port->lane_reversal = intel_bios_encoder_lane_reversal(devdata) ||
+			ddi_buf_ctl & DDI_BUF_PORT_REVERSAL;
 
 	dig_port->ddi_a_4_lanes = DISPLAY_VER(display) < 11 && ddi_buf_ctl & DDI_A_4_LANES;
 
@@ -5508,7 +5518,9 @@ void intel_ddi_init(struct intel_display *display,
 			!intel_bios_encoder_supports_typec_usb(devdata) &&
 			!intel_bios_encoder_supports_tbt(devdata);
 
-		if (!is_legacy && init_hdmi) {
+		if (intel_ddi_mgr_is_pool_ddi(display, port)) {
+			is_legacy = intel_ddi_mgr_is_legacy_pool_encoder(encoder);
+		} else if (!is_legacy && init_hdmi) {
 			is_legacy = !init_dp;
 
 			drm_dbg_kms(display->drm,
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
index dab802536935d..7294d84994f1e 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
@@ -45,7 +45,10 @@
  * Each encoder keeps a fixed DDI and AUX channel. When a DDI is assigned
  * to a legacy PHY, the encoder uses that PHY's HPD source, DDC pin, and
  * VBT capabilities. For alt-mode connections the HPD source follows the
- * DDI.
+ * DDI, while the VBT capabilities come from a single alt-mode VBT entry
+ * shared by all DDIs in the pool. Firmware can route a pool DDI to
+ * different DP Alt Mode or Thunderbolt ports. The VBT entry for that DDI
+ * may describe a different port, including an HDMI-only legacy port.
  *
  * Planned runtime allocation will let the driver assign and release legacy
  * DDIs while the system is running. Firmware will still control DP Alt
@@ -96,9 +99,12 @@ struct intel_ddi_route {
 struct intel_ddi_mgr {
 	/* Only route entries with a bit set in pool_ddi_mask are used. */
 	struct intel_ddi_route route[INTEL_DDI_MGR_NUM_PORTS];
+	/* VBT entry for alt-mode routes, or NULL if VBT has no alt-mode entry. */
+	const struct intel_bios_encoder_data *alt_devdata;
 	u8 ddc_pin[INTEL_DDI_MGR_NUM_PORTS];
 	u8 pool_ddi_mask;
 	u8 legacy_phy_mask;
+	u8 reversed_lanes_phy_mask;
 	u16 ddc_pins;
 	bool has_hdmi;
 	bool enabled;
@@ -111,6 +117,7 @@ struct intel_ddi_hw_state {
 	u8 pool_ddi_mask;
 	u8 busy_ddi_mask;
 	u8 assigned_phy_mask;
+	u8 reversed_lanes_phy_mask;
 	u8 allocated_ddi_mask;
 };
 
@@ -124,6 +131,11 @@ static enum tc_port ddi_to_tc(int ddi)
 	return TC_PORT_1 + ddi;
 }
 
+static enum port tc_to_port(enum tc_port tc_port)
+{
+	return PORT_TC1 + tc_port - TC_PORT_1;
+}
+
 static enum hpd_pin tc_to_hpd_pin(enum tc_port tc_port)
 {
 	return HPD_PORT_TC1 + tc_port - TC_PORT_1;
@@ -176,6 +188,74 @@ u8 intel_ddi_mgr_ddc_pin_for_ddi(struct intel_display *display, enum port ddi)
 	return display->ddi_mgr->ddc_pin[phy];
 }
 
+bool intel_ddi_mgr_is_legacy_pool_encoder(struct intel_encoder *encoder)
+{
+	struct intel_display *display = to_intel_display(encoder);
+
+	return legacy_phy_for_ddi(display, encoder->port) != TC_PORT_NONE;
+}
+
+bool intel_ddi_mgr_encoder_has_lane_reversal(struct intel_encoder *encoder)
+{
+	struct intel_display *display = to_intel_display(encoder);
+	enum tc_port phy = legacy_phy_for_ddi(display, encoder->port);
+
+	if (phy == TC_PORT_NONE)
+		return false;
+
+	return intel_bios_encoder_lane_reversal(encoder->devdata) ||
+		(display->ddi_mgr->reversed_lanes_phy_mask & BIT(phy));
+}
+
+const struct intel_bios_encoder_data *
+intel_ddi_mgr_get_devdata_for_ddi(struct intel_display *display, enum port ddi)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	enum tc_port phy = legacy_phy_for_ddi(display, ddi);
+
+	if (phy != TC_PORT_NONE)
+		return intel_bios_encoder_data_lookup(display, tc_to_port(phy));
+
+	/*
+	 * Routes are all ALT if the manager fell back to ALT mode, in which
+	 * case DDIs with a legacy VBT entry can also serve alt-mode sinks.
+	 */
+	if (intel_ddi_mgr_is_pool_ddi(display, ddi) && mgr->alt_devdata)
+		return mgr->alt_devdata;
+
+	return intel_bios_encoder_data_lookup(display, ddi);
+}
+
+static struct intel_digital_port *connector_dig_port(struct intel_connector *connector)
+{
+	if (connector->mst.dp)
+		return dp_to_dig_port(connector->mst.dp);
+
+	if (intel_attached_encoder(connector))
+		return intel_attached_dig_port(connector);
+
+	return NULL;
+}
+
+bool intel_ddi_mgr_connector_available(struct intel_connector *connector)
+{
+	struct intel_digital_port *dig_port = connector_dig_port(connector);
+	struct intel_display *display = to_intel_display(connector);
+	struct intel_encoder *encoder;
+
+	if (!dig_port || !intel_ddi_mgr_is_pool_ddi(display, dig_port->base.port))
+		return true;
+
+	encoder = &dig_port->base;
+	if (connector->base.connector_type == DRM_MODE_CONNECTOR_HDMIA)
+		return intel_ddi_mgr_is_legacy_pool_encoder(encoder) &&
+			(intel_bios_encoder_supports_hdmi(encoder->devdata) ||
+			 intel_bios_encoder_supports_dvi(encoder->devdata));
+
+	return !intel_ddi_mgr_is_legacy_pool_encoder(encoder) ||
+		intel_bios_encoder_supports_dp(encoder->devdata);
+}
+
 static const char *iom_lock_owner(u32 semaphore)
 {
 	switch (semaphore & IOM_REQUESTOR_ID_MASK) {
@@ -460,6 +540,93 @@ static int verify_ddi_pool(struct intel_display *display, u8 pool_ddi_mask)
 	return 0;
 }
 
+static bool is_alt_devdata(const struct intel_bios_encoder_data *vbt)
+{
+	return vbt && (intel_bios_encoder_supports_typec_usb(vbt) ||
+		       intel_bios_encoder_supports_tbt(vbt));
+}
+
+/*
+ * Prefer an alt-mode VBT entry for a DDI in the pool. Firmware can
+ * assign a pool DDI to an alt-mode sink even when all in-pool VBT
+ * entries describe legacy ports. In that case, use the link limits
+ * from an alt-mode VBT entry for a DDI outside the pool, if available.
+ */
+static const struct intel_bios_encoder_data *
+find_alt_devdata(struct intel_display *display, u8 pool_ddi_mask)
+{
+	const struct intel_bios_encoder_data *in_pool_vbt = NULL;
+	const struct intel_bios_encoder_data *out_of_pool_vbt = NULL;
+	int ddi;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		const struct intel_bios_encoder_data *vbt;
+
+		vbt = intel_bios_encoder_data_lookup(display, ddi_to_port(ddi));
+		if (!is_alt_devdata(vbt))
+			continue;
+
+		if (pool_ddi_mask & BIT(ddi)) {
+			if (!in_pool_vbt)
+				in_pool_vbt = vbt;
+		} else if (!out_of_pool_vbt) {
+			out_of_pool_vbt = vbt;
+		}
+	}
+
+	if (in_pool_vbt)
+		return in_pool_vbt;
+
+	drm_dbg_kms(display->drm, "DDIMGR: No alt-mode VBT entry in DDI pool 0x%02x%s\n",
+		    pool_ddi_mask, out_of_pool_vbt ? ", using one outside of the pool" : "");
+
+	return out_of_pool_vbt;
+}
+
+/*
+ * Firmware can allocate any pool DDI to any alt-mode sink, so the alt-mode
+ * VBT entries in the pool should describe the same capabilities.
+ */
+static void verify_alt_devdata(struct intel_display *display, u8 pool_ddi_mask,
+			       const struct intel_bios_encoder_data *alt_devdata)
+{
+	int ddi;
+
+	if (!alt_devdata)
+		return;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		const struct intel_bios_encoder_data *vbt;
+
+		if (!(pool_ddi_mask & BIT(ddi)))
+			continue;
+
+		vbt = intel_bios_encoder_data_lookup(display, ddi_to_port(ddi));
+		if (vbt == alt_devdata || !is_alt_devdata(vbt))
+			continue;
+
+		if (intel_bios_dp_max_link_rate(vbt) == intel_bios_dp_max_link_rate(alt_devdata) &&
+		    intel_bios_dp_max_lane_count(vbt) == intel_bios_dp_max_lane_count(alt_devdata))
+			continue;
+
+		drm_dbg_kms(display->drm,
+			    "DDIMGR: Alt-mode VBT mismatch: DDI%d max rate %d lanes %d, used DDI%d max rate %d lanes %d\n",
+			    ddi, intel_bios_dp_max_link_rate(vbt),
+			    intel_bios_dp_max_lane_count(vbt),
+			    intel_bios_encoder_port(alt_devdata) - PORT_TC1,
+			    intel_bios_dp_max_link_rate(alt_devdata),
+			    intel_bios_dp_max_lane_count(alt_devdata));
+	}
+}
+
+static void select_alt_devdata(struct intel_display *display)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+
+	mgr->alt_devdata = find_alt_devdata(display, mgr->pool_ddi_mask);
+	verify_alt_devdata(display, mgr->pool_ddi_mask, mgr->alt_devdata);
+}
+
 static int verify_ddc_pins(struct intel_display *display, u8 pool_ddi_mask)
 {
 	struct intel_ddi_mgr *mgr = display->ddi_mgr;
@@ -525,14 +692,20 @@ static int readout_ddi_resource(struct intel_display *display, int ddi,
 {
 	struct intel_ddi_mgr *mgr = display->ddi_mgr;
 	u32 consumer = IOM_DDI_CONSUMER_GET(hw_state->current_resources, ddi);
+	bool lanes_reversed = false;
 	enum tc_port phy;
 
 	if (ddi < INTEL_DDI_MGR_NUM_PORTS)
 		record_ddi_route(&hw_state->route[ddi], TC_PORT_NONE);
 
-	if (hw_state->pool_ddi_mask & BIT(ddi) &&
-	    intel_de_read(display, DDI_BUF_CTL(ddi_to_port(ddi))) & DDI_BUF_CTL_ENABLE)
-		hw_state->busy_ddi_mask |= BIT(ddi);
+	if (hw_state->pool_ddi_mask & BIT(ddi)) {
+		u32 buf_ctl = intel_de_read(display, DDI_BUF_CTL(ddi_to_port(ddi)));
+
+		if (buf_ctl & DDI_BUF_CTL_ENABLE) {
+			hw_state->busy_ddi_mask |= BIT(ddi);
+			lanes_reversed = buf_ctl & DDI_BUF_PORT_REVERSAL;
+		}
+	}
 
 	if (!consumer_is_dpalt_legacy(consumer))
 		return 0;
@@ -563,6 +736,8 @@ static int readout_ddi_resource(struct intel_display *display, int ddi,
 
 	record_ddi_route(&hw_state->route[ddi], phy);
 	hw_state->assigned_phy_mask |= BIT(phy);
+	if (lanes_reversed)
+		hw_state->reversed_lanes_phy_mask |= BIT(phy);
 
 	return 0;
 }
@@ -577,6 +752,7 @@ static int ddi_mgr_readout_hw_state(struct intel_display *display,
 	hw_state->pool_ddi_mask = resource_to_pool_ddi_mask(hw_state->current_resources);
 	hw_state->busy_ddi_mask = 0;
 	hw_state->assigned_phy_mask = 0;
+	hw_state->reversed_lanes_phy_mask = 0;
 	hw_state->allocated_ddi_mask = 0;
 
 	for (ddi = 0; ddi < IOM_DDI_NUM_SLOTS; ddi++) {
@@ -607,6 +783,11 @@ static void ddi_mgr_store_hw_state(struct intel_ddi_mgr *mgr,
 {
 	memcpy(mgr->route, hw_state->route, sizeof(mgr->route));
 	mgr->pool_ddi_mask = hw_state->pool_ddi_mask;
+	/*
+	 * Record active PHYs with lane reversal enabled. Keep any reversal
+	 * recorded earlier for PHYs that are idle now.
+	 */
+	mgr->reversed_lanes_phy_mask |= hw_state->reversed_lanes_phy_mask;
 }
 
 static int find_free_ddi(u8 ddi_mask, u32 resources)
@@ -856,6 +1037,8 @@ void intel_ddi_mgr_init(struct intel_display *display)
 		goto out_free;
 
 	err = configure_ddi_resources(display, NULL);
+	if (mgr->pool_ddi_mask)
+		select_alt_devdata(display);
 	if (err)
 		goto err;
 
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
index 0f84c7286dab6..887075e019770 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
@@ -8,12 +8,20 @@
 
 enum port;
 
+struct intel_bios_encoder_data;
+struct intel_connector;
 struct intel_display;
+struct intel_encoder;
 
 void intel_ddi_mgr_init(struct intel_display *display);
 
 bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
 bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display);
+bool intel_ddi_mgr_is_legacy_pool_encoder(struct intel_encoder *encoder);
+bool intel_ddi_mgr_encoder_has_lane_reversal(struct intel_encoder *encoder);
+bool intel_ddi_mgr_connector_available(struct intel_connector *connector);
 u8 intel_ddi_mgr_ddc_pin_for_ddi(struct intel_display *display, enum port ddi);
+const struct intel_bios_encoder_data *
+intel_ddi_mgr_get_devdata_for_ddi(struct intel_display *display, enum port ddi);
 
 #endif
-- 
2.49.1

