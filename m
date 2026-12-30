Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798636506;
	b=Ybppo6WERVtkmMPTAwIBse3AWj1UoW3sBGEFae5KJRMIK1VrlqX9jTFeSGav808lcVW5
	 Hr9UH0wnaFo6ty2rlZ+RhP20LI7G1857892BPGwkA54Ga2m34crkt7et/pCbWjdlA0iZZ
	 SHz4bbjvQbBlf+gJXuR1fO69ubeS7+o7EmQZiUmsEJEG1ATB/ajnPR0/XVjbLWPl09PVT
	 vhxJzh6nm865ePyZOZLwTrDGI4GCPH/5uyqMlfqe9OkycAIVCmNgh7nCGUMCsLFNAvo9w
	 0KrkauTNTzuIh7CIkuZz9DfjLjUZx2oPO7TtVZd/2oLW3VkoyAtS4CIjxex0lf+sKLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636506;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:In-Reply-To:References:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=Trl9EbA/Qz/FhFUrW4R71ZkhBxP92185NlOikfGlcDw=;
	b=KfWU5sWjQo94hAJCdeje/LRct5LnmPnWvyCmCahShg/MrI+XGyL3xoqVwfHaPPd+CGuF
	 HBHAdMzLLqhTvTN3FL34hu7LObqr5e/2jxO0NAoFKX8R4w+P/g9DUka7Ruv1LR2drThBS
	 eqr12oE5i8x/3K+jWi5ULEW1++EXT8hXKSMQYnHIoLOGbyHJFjhjrQdVMKuGOUrR/AHwQ
	 MQcfcb/F2+e+I/GRawfdQ4/wPlFUNCF/D1wntirLzZ//OYxCq1LZyLLFbfOxHahGiTaOH
	 eMpRfqIoKC8bikVu8bDzuwACgXWUO9PNlyxohD5JV32s7b8D8zoOaG5WBmaMCXIs97A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lky9pNz9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026AF606A335
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 13:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 026AF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lky9pNz9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798636505; x=1830172505;
  h=from:to:subject:in-reply-to:references:date:message-id:
   content-transfer-encoding:mime-version;
  bh=Trl9EbA/Qz/FhFUrW4R71ZkhBxP92185NlOikfGlcDw=;
  b=lky9pNz9sRbRzLYegcK207jUG9pmdqJLvQfj4K2Jsx0aPfiO7PM2wajK
   bfUtCQumI2R2qE4Ek4BLlLyI5+nUr/01LgLADCuLTMd27x5zoficoQ5gW
   E9RXIpkgdZrRDKFYFK2ZzIANnwXIheKCHJrZphOO8/0+23Q3wQT3y3ueN
   29Njlorf4PnJQYX+TJXCn6+rzHy+wA91dqNU84rKpNR4jynUJ2naHz65A
   OfnSjSdyZpbH7OzxpAGX24TzVuNZZGfw9AGwchrX1gCD2tXVHpSe7ugyw
   YisJAMC74EFoGMifUkgLHJHj7POgmFJtkTNtYUD+0OWTF5f/WE6IQSr6+
   Q==;
X-CSE-ConnectionGUID: dBF2r1wkQUG+O8o3ZRezvA==
X-CSE-MsgGUID: 4qn0vs4ASaW/guEbUAd1+w==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7524848"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7524848"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:15:04 -0800
X-CSE-ConnectionGUID: /ZU0K/xhRKuEGVArnj3Gbw==
X-CSE-MsgGUID: kGk+cFZrR8K9bADm870MNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17355020"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:15:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 05:15:03 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 05:15:03 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.27) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 05:15:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IVnuEbzydWWyq1BfCmCL/gwF8RFPoNw1hQRrEYCezGt3ox7RFFAOM4tSkUTRjOKRq4p945K6QKcKGZV7N9kUwq1IybngXqFe9fRnwWvIR6uve7UuGVoDXnBD5OYdF5sJVilKgTwCRKOh0QC+uJJneF1Q4+KxUiUZIPeMRYdTSeveWi0hJnho43cpnKuDXpxH0qdjDG3enUxP04MPqTHDT7VCPmjggl7y10i6det2pojdodkrdGmDgoOKWhoDACqUBRdet9KVEO3JBPF9pzTfGE6Ur+BtOkw0Gw8iexCxsrDh5I5CT3KXMC/K3sHYce0rW6cqKwnu/NtKvJTplHjy+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Trl9EbA/Qz/FhFUrW4R71ZkhBxP92185NlOikfGlcDw=;
 b=enZrMm6OCnD9qfoozHjj2D9ha3xpWogukhdegGp2lUuDQPydL5rvwUGKFHkdVKOqXZL8YfF86wh6EUXll2F7u7ZcwDlBfZ+P99hGdRkPWagiIeiX8rtbo1SttFU7Udyp09Hgl/ftaHVGFxDlB3GG51VPUlmNd245YYLVUUwrn27dTdSlVeWCWMZU6tyUiPPkUJ7XesI5pv9Fli0xi5I+vikZU0OHBVAb54c9Br1VzXzZgIrdxw5/M9HzEBek8Y/LHUUGgqo70rgcsZVSl4QXHlbl8cmVVUjYrHcKJrCzjpfHhPwcrv+9VJpyWcUmeAuoOJofmY5azA+S0T2NSd9m+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB5095.namprd11.prod.outlook.com (2603:10b6:510:3b::14)
 by CH0PR11MB8215.namprd11.prod.outlook.com (2603:10b6:610:182::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 13:15:00 +0000
Received: from PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded]) by PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 13:15:00 +0000
From: Gustavo Sousa <gustavo.sousa@intel.com>
To: <sashiko-reviews@lists.linux.dev>, Daniele Ceraolo Spurio
	<daniele.ceraolospurio@intel.com>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2] drm/xe: Add GuC FW path configfs overrides
In-Reply-To: <sashiko-outbox-292193@kernel.org>
References: <20261230001654.1221665-2-daniele.ceraolospurio@intel.com>
 <sashiko-outbox-292193@kernel.org>
Date: Wed, 30 Dec 2026 10:14:56 -0300
Message-ID: <87ecay6hbj.fsf@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: BYAPR02CA0009.namprd02.prod.outlook.com
 (2603:10b6:a03:54::45) To PH0PR11MB5095.namprd11.prod.outlook.com
 (2603:10b6:510:3b::14)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB5095:EE_|CH0PR11MB8215:EE_
X-MS-Office365-Filtering-Correlation-Id: 19ab2978-727c-4f57-baf2-08df6676e885
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|11063799006|56012099006|4143699003|6133799003|3023799007|22082099003|18002099003|261022113327099003|261026140227099003|261026121527099003|261026130827099003|261026135527099003|261022075727099003|261028144727099003|261021130227099003|261022105027099003|261021135927099003|261022115727099003|261102123227099003|261021133027099003|261021121427099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: JRkHV6lA/Qi1W5Nopr8ljxzleqv4weXt71e5tjfzu/G8OOuvLRMbEkHBegEz2BX2g3VSDIpEH0iiH/LGpPE+55NL87U1gFNF4g3DOQt49zOHk1brYcQJqugPMEdEGi0P5DZ1eASaRexCsphIx4sHQ9TAmUmIaBhUCDpSrwNOW2m0gWgcBd1B2oWxFeFg3WiV64djhpBgWp9SGu1XZFczjQKHmIQMo9zE02ZQD8Ew3quP43Ctq8TU8eSUAaO2p3ouFGiwfRcWO947ebMNqAY+J81XspbVlCxYxMrNOTFWsBqIWHW/F1TVC4d2n9dT+4H4zPUPIu92ZjKEw6AjWJYgf3Jy0Vg1Qe0KYyd5zCcYWbrFA9aAPZIroMoNqdQ/jWRrAB0smvmvFjMJoGKNBf4o7SuCjXpnXiNonnSRUuPRJ3+Jjv5IEdJmX0PUCEEA4v3bGr2TcW02FkgxY3C8hC9IIZrH6D/hzkAT0Loe/6TdILE0KmjbSY1ipp1TxJQ6PzTQ6OM2PZKUst/JtgAFMH8YcwvR4dfdJyvK9CepO5XQjpMdw0X8/1n4nt4B9D7biulKpRki+1hOeDPDhIpRH5M3mu1+t0ASduDiWCJJGcCxSPQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5095.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261022113327099003)(261026140227099003)(261026121527099003)(261026130827099003)(261026135527099003)(261022075727099003)(261028144727099003)(261021130227099003)(261022105027099003)(261021135927099003)(261022115727099003)(261102123227099003)(261021133027099003)(261021121427099003)(261009223027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SGMwL3F5Q2R2dFJyam0zdGkxL2ZRaDRNL1VOYTdldXBtZEpRSGx3bFFWRzJZ?=
 =?utf-8?B?ejI0dCtSb3lGYUZYeWhnYUtqeGw0SXVIanFNQTVwQTdGZUprN2JvQmNjM1I3?=
 =?utf-8?B?bE5qMGxDQmR1QzFaZXUvekpDSFAzWEtzT1UvUXpFdW5QYUdESWxBRzVLalZF?=
 =?utf-8?B?SUtPV25WWTdtbWZRMGVPTEpnOHl0aXk1Si9sOWV3V3hmREdtZ2w0SVJCNGdU?=
 =?utf-8?B?MVFwU0VETmNNdS9mTURKdWpiYzlwckhRZUtsNEdYREtPOWhnWnRlL0RqT3BR?=
 =?utf-8?B?a2xKeXhQZll6Zk1pamJUdDdDbFF3cCtVNWRMckdhMGZyOXdmUDd1aGl1aWxj?=
 =?utf-8?B?ZnJYM2ZaTVY2N2k1eXB4eUovQzZac3IyUFRkczdXaHJjbGpEN3BLV2F0VU5h?=
 =?utf-8?B?Z0E4M3ZMYktQM2VJeEFEaVU5Zmh4OTNaUkE0bVVqTVJsSGR6bXJSWHBUQWlE?=
 =?utf-8?B?ZmtuT3NoYUU5N0Q1bVZSRDdSNTV5TTFwWWx2VE9DcmtFVGtJY0VCSmVRMEE2?=
 =?utf-8?B?ZGZkaGdUZmJGYU4wUFc3T012ZzZVcGNPSGIzL09Sa1ZJdkMyODhmWHpOZWxy?=
 =?utf-8?B?a0JPTFFwNmxrTFBVdzVKeGtVcVYwZGVPRlZESDVIUWxlemNEM1FVbVhCSklM?=
 =?utf-8?B?eVY3QnVSNlRXVGcxb01Sa2R0d1JzU0djbURZbHgzWHRnRFIxSlIxdVVWWTA3?=
 =?utf-8?B?U2ZTNTlNMW1pT2ZnWTJwa0Y3ZzU3eU5tSFBSd29NaTJrbWdmN3pvOE0xSS95?=
 =?utf-8?B?YzNUb2wrbWRCbzgyV1EzV2h4RDB3ZHVWWlpsd0wzL243RzZ4ZFh1dXY1ZTJs?=
 =?utf-8?B?cXJOVXd4OWh3QnZvVktJMG9jL1RDWlJDOEs0cDZDbFJQQlRYbkplUy95NFo1?=
 =?utf-8?B?c0J5Qmk2dWc3Y2M3Qm45K01HTmhabGVJVDdSL25EbXk1S1RjdTNDMHRsVTVN?=
 =?utf-8?B?bmJHaGk2aXIzL0ZDWVZrQUtzL3B0WlVvWTg5TXJreVFJbkc2ZEVBQVkvbWJy?=
 =?utf-8?B?ZVFjM0tWNSs3ZG15NFFrYnRzRk1aSWxBT1FoZmc3NktzaWcwOEM0dXZiS3ZX?=
 =?utf-8?B?OUIyOWRnbWp4Tzl2VWFqdjR5UHdncnY3WFpNU25obHVuMUlIenZBZmtWSitT?=
 =?utf-8?B?TExXUU1CbEpydXVtc3RoQUh5ZUZ1WExpUHBraW95c29VR2ZKRG1MUVIydnB4?=
 =?utf-8?B?QWI3ajhuQmdxZjlNcEtqcncrcmtjdHdmbndqRHI5REFOdnVnUCtQaUxhWlBu?=
 =?utf-8?B?L3RQRzhLVFV4a25Oanp1andubFRwZEZvUGRVbWkxdjNOUVhsNFQvQmNValBh?=
 =?utf-8?B?TlZKZjZmM0NVSmtpc1FabFR6UXFVeU84UkZRZURwMllSM2svSFowR2IxYXhX?=
 =?utf-8?B?azVITEVvWWg4T0QzZW9YYnlrYkpaOGFLOStxVmJzQndGS05VNXRkblNGUENz?=
 =?utf-8?B?TWlqRXZDb0lWWTVXams0dnVqbEErOGNzWGhkOGVHblMvL1NOS2t0NGU1S1FP?=
 =?utf-8?B?NEJIZ3dxZEJkM2NiQy9wcURWS3JFVzhCNktmb1FwQkp0aDB0b3kwWlU5RU1Z?=
 =?utf-8?B?MWk3SUtsR0xHZld3NVpBbG1wdzVKeVRFOCtuSW5vb0Y1STh5WGJ1ZDhrYmpY?=
 =?utf-8?B?T25pWWZHb3VnQlBuNW9DV1lGNVZ2djhrOG5kWk9Bbk04VUJxdndrd2JaZXhS?=
 =?utf-8?B?aklJZ3kxcXV1cmpkdVlSZGlUVTlmUVl3emtwSmNPR0t3OTVDOEM3UlRwNFRK?=
 =?utf-8?B?d0t4UUlubExmek5RWU9GV2orT3NyLzBndXhKVXZaMlNZWTQ0M1pNeUxHcllp?=
 =?utf-8?B?NDRYOG1VUWZuSk4xZjlnS3BPSDl3QlRsb2hEYVVtc1BtMlFURWVQcXI3cGs4?=
 =?utf-8?B?Zm5mb0hNczI1MEw4bTRlWGtsOFZsT0dodHFoMFk4QTNEaXU5dEFGUU9oWmhM?=
 =?utf-8?B?Tm1qQm11MGg3T1VmdHpSNVNpVmkwcDhySllsYSthOFY4WTVIemFDS0lJRjhj?=
 =?utf-8?B?VUI5T0pLZGJFV1l1VHhycDVIc012UWE4QU1ER00vUTdIaHdLeC84M0s0dEdK?=
 =?utf-8?B?Z0ZYUVVGYlAvQ2ZYc0txUktUSnlHNTdVeUkyLzdXVEJiRktqYzhLaFU3cjk2?=
 =?utf-8?B?MW9aMDZyeVpwSzh5dWd4RjUzVzNjK1ozRjEzRFhTU29TMkV5NktWZkljSkFV?=
 =?utf-8?B?OGw0Rys0NEtIak5rL2RWRmpDb0tVR1ZHRyt1U1FJWEI4MWNqaEpOdTZDM3F4?=
 =?utf-8?B?cEpaMytxWjN2Q3FjeUNpNmlOSmlPOVFnM005bjMzRmppakdvd2Njczh0OThT?=
 =?utf-8?B?RkNsREVXSStMOG5jaW85bGNHWndUOG11Z2wwdW1RbU85bURkSGY2QT09?=
X-Exchange-RoutingPolicyChecked: hcl31qvyv1Ro5q7x3Fxq8x7JkSWnuglAEXbpzsXh1dYFbgh5XXwds2xPkS5qc2H763/WsdsbjIDxO/VmxAfEESY4XDtSBfWMtMgkfJqogaEHuZpw5ilm6kJxn+C4HSKuEvimBrRD2fWyE8CkvBi4VSJFQOfYTfwKZ22C8l5O5eScmTnZo5nGoeTtBl2PrfUcbffiW1vLdcnkVOvN7yVzU2mKwZi69ph5KKESncakLWAkaBzBLLdzt7QqmlBAG3nMgUtsSzEhnNqa+sNGYzrhMcI64y1yIzqrp5vksiVbHcFMYpBEhqVUQjM7NyASNi1J4JjLk+p6SKd9ms0vKW13Wg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 19ab2978-727c-4f57-baf2-08df6676e885
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5095.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 13:15:00.6435
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vwt+LPgM9hRZcgLycWMYzb7fN00Qo+uwFU3Jzja771DA6SODg66xfTVwE9Prcu9hXsQ4Cg4n/HAdkAQTrrU39w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB8215
X-OriginatorOrg: intel.com

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: UAF of drmm_kstrdup() GuC path in ct->dead.worker on
>   teardown
> - [Low] drm/xe: __guc_override_show() sentinel breaks configfs
>   round-trip
> --
>
> commit 772c678ccab0ef43c01ebcc2a98c6224f47fd9cb
> Author: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>
> drm/xe: Add GuC FW path configfs overrides
>
> This patch adds per-GT configfs attributes (guc_override_primary_gt and
> guc_override_media_gt) to override the GuC firmware path independently fo=
r
> the primary and media GTs, storing a drmm-managed copy of the override st=
ring
> during firmware selection.
>
>> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_co=
nfigfs.c
>> index 3a05e1cd9ddad..930f27941c1b7 100644
>> --- a/drivers/gpu/drm/xe/xe_configfs.c
>> +++ b/drivers/gpu/drm/xe/xe_configfs.c
>
> [ ... ]
>
>> @@ -939,6 +971,135 @@ static ssize_t gt_types_allowed_store(struct confi=
g_item *item, const char *page
>>  	return len;
>>  }
>> =20
>> +static ssize_t __guc_override_show(struct xe_config_group_device *dev,
>> +				   char **override, char *page)
>> +{
>> +	guard(mutex)(&dev->lock);
>> +
>> +	return sprintf(page, "%s\n", *override ? *override : "no override");
>> +}
>> +
>> +static ssize_t __guc_override_store(struct xe_config_group_device *dev,
>> +				    char **override, const char *page, size_t len)
>> +{
>
> [ ... ]
>
>> +	/* An empty string disables the override. */
>> +	if (!path_len) {
>> +		kfree(*override);
>> +		*override =3D NULL;
>> +	} else {
>> +		path =3D krealloc(*override, path_len + 1, GFP_KERNEL);
>> +		if (!path)
>> +			return -ENOMEM;
>> +
>> +		memcpy(path, page, path_len);
>> +
>> +		path[path_len] =3D '\0';
>> +
>> +		*override =3D path;
>> +
>> +		add_taint(TAINT_TEST, LOCKDEP_STILL_OK);
>> +	}
>
> [Severity: Low]
> Does emitting "no override" in __guc_override_show() break read-write
> round-trip symmetry for these attributes?
>
> __guc_override_store() only clears the override when path_len is 0, so a =
test
> harness that saves and restores the attribute value will write "no overri=
de\n"
> back.  That stores "no override" as a literal firmware path, taints the k=
ernel
> with TAINT_TEST, and causes the next probe to fail with -ENOENT.
>
> Other attributes in xe_configfs.c accept on store any sentinel they emit =
on
> show (for example "unlimited" in sriov_max_vfs_store()), so either return=
ing
> empty output when *override is NULL or handling "no override" in
> __guc_override_store() would keep round-trips working.
>

IMO, it would be simpler to just emit the empty string here.

--
Gustavo Sousa

> [ ... ]
>
>> +const char *xe_configfs_get_guc_override(struct pci_dev *pdev, enum xe_=
gt_type gt_type)
>> +{
>
> [ ... ]
>
>> +		if (override) {
>> +			path =3D drmm_kstrdup(drm, override, GFP_KERNEL);
>> +			if (!path) {
>> +				drm_err(drm, "Failed to allocate memory for guc override path\n");
>> +				path =3D ERR_PTR(-ENOMEM);
>> +			}
>> +		}
>
> [Severity: Medium]
> Can this drmm_kstrdup() allocation be freed while ct->dead.worker still
> references guc->fw.path?
>
> xe_guc_ct_init_noalloc() registers guc_ct_fini() via
> drmm_add_action_or_reset() during xe_gt_init_early(), before xe_gt_init()=
 ->
> xe_uc_fw_init() -> uc_fw_override() calls xe_configfs_get_guc_override().
> Because drm_managed_release() runs in reverse registration order, the
> drmm_kstrdup() buffer is freed before guc_ct_fini() calls ct_dead_fini() =
->
> cancel_work_sync(&ct->dead.worker).
>
> Under CONFIG_DRM_XE_DEBUG, process_ct_dead() captures a log snapshot via
> xe_guc_log_snapshot_capture(), which stores the raw pointer
> snapshot->path =3D guc->fw.path without copying it, and queues ct->dead.w=
orker
> (for instance after CT_DEAD(ct, NULL, SETUP) during a failing probe):
>
> CPU0                               kworker
> drm_managed_release()
>   kfree(path) [drmm_kstrdup]
>                                    ct_dead_worker_func()
>                                      ct_dead_print()
>                                        xe_guc_log_snapshot_print()
>                                          drm_printf(..., snapshot->path)
>                                            <-- use-after-free
>   guc_ct_fini()
>     ct_dead_fini()
>       cancel_work_sync(&ct->dead.worker)
>
> Duplicating snapshot->path in xe_guc_log_snapshot_capture() (and freeing =
it
> in xe_guc_log_snapshot_free()) or cancelling ct->dead.worker before
> drmm_kstrdup() resources are released would avoid the use-after-free.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230001654.12=
21665-2-daniele.ceraolospurio@intel.com?part=3D1
