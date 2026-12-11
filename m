Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796960399;
	b=MdXK8bjKPoCwctSppHnhbwaDYye/69MpEQBmMXNrYeK6iBYwLgH/E+jspV/dOLi1yeyd
	 vXq3r0fzVc25A6pTQEzYtjueAohbqO+pQBHeZHlikyUQ7P6gtQMbpzZRLdhWG65UjzFCA
	 HbxKU6co50VS+ORrFd3X85yA4X7EAfeTBqCTeitQbB6yQPYFGpnJood8kfZNbZ81Sw5aB
	 fZqrB+NV4b+8zHSQ3Vhe3pMv3Y+RZXh9bHyyCw5mg0D7glx3GFyPzNP4ONgpqHZ0lyDo9
	 Gqwv02Ns+4fmS/LjD9aWv8qz7vCiRiujMVAtONMuWbw0tYG4p0lm+aCGetM5Qbr5Nqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960399;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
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
	bh=oQssgRMO99WP+RV8ZtrOCg1jl9cgd2ce1NenSuv+b1I=;
	b=tksDRePYRR3ARYren1rssXJBEKJ0SPjzqmRLdHJiRrm7/gG4Ksm5PuBZExllmomXpNmX
	 ZeF/DBwJUvUWOOOo3kWKJ4nBdRwV40yYQypnud3DMiFfMRWGyifQ6HFvBp83S6Q9uyLBj
	 gYg5wEMaYU1ZGA1Fx6xXjzr8QTQdcWnLV+mueakIwQwRcGEYsg0xNU/90BXpqehujZZ3l
	 jDIAKZhFaTtU0VQpd72sF54UW/trqqcXlII+7nRFm/wvOckvhl7KZbH4Yt0eNkk2m5U7c
	 MvmOz1boR2SFaHf3HgNpnQsV+rmERqB3QJx/W/XL9iuSXZELXuJx3+1FIysCgzynHiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nS6cPLPw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53262606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53262606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nS6cPLPw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796960397; x=1828496397;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=oQssgRMO99WP+RV8ZtrOCg1jl9cgd2ce1NenSuv+b1I=;
  b=nS6cPLPwdm5P3tNrsRI5HXu48rUlp+/rLRQ93exfJ3IAz7xTsNeBQ1+C
   srY0h3WkMW/9TfZQTJNSWi707MvladaCWOjwGd04W7WnrrLL3I0NrROTf
   AlOgDYeLpXfVmftSqpa6dtVitl+misBGBSCBKNaVBSRlMsL7UzjeiseJ1
   AdR0bncyhcSUYYD3x4+qPG8b5i55Hjf9zsUYY9BDLj5PniZTRDMvJNsqi
   GhjOYAJS0CNyCByxP8+jQxk5H5WDLkaZ+PJ7DAX3emh9kz5iXijV+T7nI
   oSFvBVDzjqP9hORxfbmrl+CcL1orFNCn0ZWCmE/vQCKq390kxZI2ZEn9n
   Q==;
X-CSE-ConnectionGUID: z/CAVefpTbO6lcEr0fMoEg==
X-CSE-MsgGUID: ATihgXOORQGTF/y1FRG9rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5983669"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5983669"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:39:57 -0800
X-CSE-ConnectionGUID: 79qpJAfNSsuMhlZNzjJZfA==
X-CSE-MsgGUID: 8bSzaPD6ReelABfqo5cYaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15771487"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:39:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:39:56 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:39:56 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.54) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:39:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yByS3yTM/2DcgHwa4p/fV2Yi7ESgI8V0EiXvPVk9mtfxlASVqZ712sXq76EYmvsFeWI0797S5uwukb57b/mvWb6Fg8iBfh3gZ95c7CCV1wpxkDIzU+KPSobM7lPKOPaM+DmZ+5EAYifdoPOAPGsPXVlM8QypXIYmjZ1UMtJ0zsl6DkekAx7GKihz5NTskFNV67x8ZaHz86LB4BKI6T2RvPbh8FEOe0dEQTdnx8yifeEguU+HKEzm9wTYLsAvsCkmBMA2HQlQqseb1ckltpgAWPykUM7tVqteiqtGwJcLvdzb3GVxKdE96Kg9m7w6SX9fzUzCY7E0D4eJiPKu3kEsLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oQssgRMO99WP+RV8ZtrOCg1jl9cgd2ce1NenSuv+b1I=;
 b=v+tzvEji6hsPndBE0oLo9KX6pZ8mdz/wqBd+puVrkvr3OaD0SxrJrBf1ZVv03CZ/K7wDQ6QvbLO3v1URUh4DRYGEb2GZnciNvLk0qxG2XpBv2icA9ouYRkJ4IbBBwNXVpB2PwhDznc8fGFgGqHJCRKH56/J5RZW/UNOxLVh9TTipK5t8toar69iuZz+hOBpnjXvLfo0a8vTVfAB8X2KKZrW3nfvTA9gdcD8mkerTjI1+nV1hf+zWtroA+Lkn2ucSYFoF8xKS0KhTLzhg37WEZJvUxbVsWOhAc+LZjXkRDakytTHhyyD0lPSg6oM73pjJFfD9KNaZMBST1d44pd2KGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9372.namprd11.prod.outlook.com (2603:10b6:208:568::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 11 Dec
 2026 03:39:53 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 03:39:53 +0000
Date: Thu, 10 Dec 2026 22:39:50 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Poosa, Karthik" <karthik.poosa@intel.com>
CC: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe/hwmon: Add temporary workaround for incorrect PWM
 values from PMT
Message-ID: <axtwhjTK4syjVEbW@intel.com>
References: <20261207091139.3980515-1-karthik.poosa@intel.com>
 <sashiko-outbox-253685@kernel.org>
 <66c8844d-44a8-43a2-adaf-11c5018a5fb2@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <66c8844d-44a8-43a2-adaf-11c5018a5fb2@intel.com>
X-ClientProxiedBy: SJ0PR03CA0113.namprd03.prod.outlook.com
 (2603:10b6:a03:333::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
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
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9372:EE_
X-MS-Office365-Filtering-Correlation-Id: 75453c99-fc70-4b9a-aa75-08df57386ac2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261021121427099003|261102123227099003|261026140227099003|10067099003|261022075727099003|261026121527099003|261022115727099003|56012099006|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: J2BbpUkg6yEEdRtLRqeJQUZDvb/FSDJPkGEAWLYb60HoOXVMSaOMxQMnsiM/ztX2Rgdao4LLBRuUi40WMoCM5b/a5sNSg0hSBuKCC1lbdvc7Pjgpp2/aPgG8MHyiYGFkjFECb/Ug2kW+5HAsXReqi8+yQiiaGJDLZ3cTXJQG1o6LAqWb6V1jqK4x4QjKYY1lhPH6MXhXJDR+hQAjS9FQfzGfJs3Z+5GO1WkwrP8u1+KsDiThHGZX+5oADStjSpdGsaj291T+qL6weFmmZIX5wnEZ3cIqwsDp4swbuPN/5ayCyq6Cr7FrLLi6v6Lrwe6yhkuY7hFUA4taNHymolZZSF7JzE6NqZNHXqjnIzSDeUJ54GGvXPnz8IR5qCjx5SAcjgHAASJDd9awlb0iIJDtbAytctGVN09vNOO7/xRlmkj4MeyeR07Prl3GM55ETcmqMYiL5sjf6di/thO1DusBT7D0NNWD2wXCuqlSIsFXBfrfGsYY0nOdmK9a4iQMChi1wfyu/k8Vg+hCi/B0lAj2SMFhVf4g2/BsLg6pR3b3tsVTR5pXzwvc90VxZkswzYMN/IyQ6Tllnsts/5GxywLEiiyrN+Squ9gAPw2D8N9402Mm2nF2vSqDX+y1aOvbqaZm
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR11MB5990.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261026140227099003)(10067099003)(261022075727099003)(261026121527099003)(261022115727099003)(56012099006)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qFjOqKS9DbRDOfDtfMznUenx2qEkzzKXBzyAiGwqkeAnqw4kLHpDbUGOobBq?=
 =?us-ascii?Q?l3Fe+futITw4l5RCGNg8dfSmAPn46oj0jEtFyIVJ5ifvHXvS9267vytdZELF?=
 =?us-ascii?Q?7u12/QNUWiUM6EgkckR374FzfAAPlEL6G/BQ4/e7c40WigoHW6VNLXIPoQGK?=
 =?us-ascii?Q?Ryn2a8p4ayycaNbC8oOElQLzs6buQmbG4GdI/bMRxwIwwiIQRPrpWjl0M362?=
 =?us-ascii?Q?cg21cpO2i3aUylofgphqRSBex0oZ1ROnJTdC+1ORUb0tPaARk1dmfaoPpI2p?=
 =?us-ascii?Q?RXhUqBEyu3f0i9FQn7NwCCeTsZ2adqOR+AkvBhews6yxQqlIYUE8ftbnthrN?=
 =?us-ascii?Q?9YTQJ18z7/Kcply5iEZ2eBMAH0uugTTKcduQ03X8wfO1gxzhtZz8mAxLXawQ?=
 =?us-ascii?Q?H4tJR3YLSU+5fctRk/eWFjhoafixuy0JmHEsjqUEbrkoq5I1uxuAIOmzH3w0?=
 =?us-ascii?Q?8dTwqn5u/H/r+VM5oxYWZn8bqryZzU5J0bWnqivxNy8s4MO3HVbtYbV0JUFh?=
 =?us-ascii?Q?Hkd8fVD+KxHWtyR8Us88YFSE0RD6PYPt78m+hgE8fbm5VsoJWsqaWloQ1YgN?=
 =?us-ascii?Q?rFIuR61ziK/p6FzmX4I0/KogPGxt+dUz5mB1H7de7IR7OGgfDAnhcmb5Wx7F?=
 =?us-ascii?Q?qRDL+MZJE7V2en9/LquqnXPr6tX+OX/QuU6iFQBDcYu3LzVb1qBM06by2w+g?=
 =?us-ascii?Q?QvMinRqbncp/+CyASU7d627RLydekldeqYfpQQGjOnWuFi3R0i/w4FDt5SEz?=
 =?us-ascii?Q?1cvB6r5xW/IAxkMw7A2B98kLPbTTHbad9StUs/kG7PosacxyLwz8ttfXIblr?=
 =?us-ascii?Q?IP9Z6/0rDmT50shL7YbLYSDS7VDpNTH2vzrZyMrkhqunKs/tKLiEazUWqkES?=
 =?us-ascii?Q?/ipEgkRWLk9EDFGo3VvSVC5hKFAYGcYauR7oTlS/2X65GuDe54keQmemZtVX?=
 =?us-ascii?Q?uEyUNHbZOeXkNvIvff87oiiT547g24404FQica88ZX2TQ0c2Mj9PL0DYOz3+?=
 =?us-ascii?Q?nP15f7vYbyBzm/navZ7TNsqxdUIyDBcN05EQlXNJLbUcvRYHoXVCel0svoek?=
 =?us-ascii?Q?hhspv/rzHWhgGuHBTVbjDyTFh8Yy6JOHspM644eZSw3LmkvkUPw8E+aSehTL?=
 =?us-ascii?Q?RCZdlQd4sSkU0P3g0/u946SCFuI5tHBlnAyCslSTTTLR19ShC+97SZhaVKlN?=
 =?us-ascii?Q?iWpVZ95rT+QEtkTOXxXtxn4wA9sHtD8laP5SAoSxQG+9//XxY3za0kvsnCMx?=
 =?us-ascii?Q?oVFSGy4NwwfOEa9n5v6uRXju1aXa8YP+uxaKz6k2/+Z1UapWx3aeGhMlFIxx?=
 =?us-ascii?Q?vm0coktKYLmuBwBD2qC58LgkFjQfobk+tInOgohJlBJqs4W5vcJJPI79DBZb?=
 =?us-ascii?Q?vTSUmHdOxfwcvDRAmFqm4TnoiU898AsPuqfCumRDjptaAvnF6MAhtiuuz3a0?=
 =?us-ascii?Q?rpPtll/7GaDqiiD4o4GeGHIQuhj2BzGypvjjPFRRE47DcsA70PEmozgcV/CV?=
 =?us-ascii?Q?zA6Nlaxwg+npTgBh4PX0oL5r/KobY8eAZZay0a8IJHM5/9Gr5yAXI6Cak61N?=
 =?us-ascii?Q?ci4DTJu/sinqJfWFDIjhcjPbzvQDXVP4y+cMC2bbejGILW6/o3wX+pEZOEgZ?=
 =?us-ascii?Q?wjdJXstbr9d02l01W78yYbmaWpxzT9f5YDSZfnlkT72LV5fV1POvoOaqB0/p?=
 =?us-ascii?Q?veaUzAeZPF2qFcEpbyzcnm3LHpNr1tTti+rVunaoLl4VERdPmwdcM7OUY6Ra?=
 =?us-ascii?Q?HYNhxlsGrw=3D=3D?=
X-Exchange-RoutingPolicyChecked: bZSYh0faoCIxmFNteD5yy3zopetOvnXQEIcnLjCpM1uFr4t/dv+R8k2+BBCnp3ap917u87y0BM62GLlNsMjDvO7Z5G6prhImsAANCMZ5RuO/+gulEm4Oz8tf89i0+tsaJHf3DJGWngcreQVbl1gF0sErSl7DjZps0K1kz11/GfRPsIDECk526vWRY2VUpEZeQH/xGJFdpO2M1SgQ6lL1i7XBbHag0PXKglgqIF8sVCiCg/AUaQ3jL88v3kzQbFRhnOv6x8bfmI9DMlhl95tpeqHuDqc77hgBIYBX7Gzlp1QnpuJKODuiQpPsxxQw0KHCAaaTT1DQ70sZ+nXW/c89OA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 75453c99-fc70-4b9a-aa75-08df57386ac2
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:39:53.3594
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oyTKG3CKtMttQ1ZB75so/K6M3uZIJr4ZUJW5IKCuaYWi2if3KiC3IyzR/pXKjMIfWdXRA2WpdlGFM0otwk2vlw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9372
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 09:13:00PM +0530, Poosa, Karthik wrote:
> 
> On 07-12-2026 14:52, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [Medium] drm/xe/hwmon: unversioned pwm /= 2 workaround in
> >    xe_hwmon_get_pwm_from_pmt()
> > - [Low] drm/xe/hwmon: undocumented pwm /= 2, stale doc, and misleading
> >    xe_dbg()
> > - [Low] drm/xe/hwmon: missing Fixes trailer for commit 2e62fd3fa53b
> > --
> > 
> > commit e3c1d1a7855ce7b5a35a6c70dfdc8b788864268d
> > Author: Karthik Poosa <karthik.poosa@intel.com>
> > 
> > > drm/xe/hwmon: Add temporary workaround for incorrect PWM values from PMT
> > > 
> > > PWM values reported by PMT are currently twice the actual values.
> > > Until the issue is fixed in firmware, divide the reported PWM values by 2
> > > as a temporary workaround.
> > > 
> > > Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> > > Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9884
> > [Severity: Low]
> > This fixes incorrect Battlemage PWM readings introduced when PMT PWM
> > support was added.  Should this include:
> > 
> >    Fixes: 2e62fd3fa53b ("drm/xe/hwmon: Expose pwm[1-3]")
> It was not added a it wasn't a sw issue.
> But we can to tag this workaround with the patch.
> > 
> > > diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> > > index 5416eba404a6a..94414900f2f63 100644
> > > --- a/drivers/gpu/drm/xe/xe_hwmon.c
> > > +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> > > @@ -2661,6 +2661,7 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
> > >   		return -EOPNOTSUPP;
> > >   	}
> > > +	pwm /= 2;
> > [Severity: Medium]
> > Can halving pwm unconditionally for all XE_BATTLEMAGE devices break once
> > firmware fixes the 2x reporting bug?
> We shall revert the workaround once the firmware the fixes this issue is in
> LVFS.

We can't actually revert that because fw and driver updates are separate.

Please already handle with pcode version <= current. and make debug line
printing both pcode version and the read value.

> > 
> > Because kernels and GPU firmware are updated independently, fixed firmware
> > reporting 0..100% will be halved to 0..50%, silently passing the range
> > check in xe_hwmon_pwm_read() and reporting half speed (at most 128/255).
> > 
> > Reverting this workaround later will then break older firmware with -ERANGE
> > above 50%.  XE_BATTLEMAGE also covers multiple hardware variants under
> > INTEL_BMG_IDS that may not all share the firmware bug.
> > 
> > Could this workaround be gated on the firmware version from
> > xe_get_pcode_version() or the PMT telemetry GUID, or fall back to
> > xe_hwmon_get_active_table_pwm() when version detection is unavailable?
> yes this we can do, but awaiting a pcode version with the fix.
> > 
> > >   	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
> > [Severity: Low]
> > Should this log the raw value before dividing, or note that it is already
> > halved, so debug logs can distinguish affected firmware from fixed
> > firmware?
> sure, we could print the value and when WA applied, we print corrected pwm.
> > Adding a brief comment on pwm /= 2 explaining the temporary firmware
> > workaround, and updating the @val kernel-doc on
> > xe_hwmon_get_pwm_from_pmt() which still describes it as the raw PMT
> > percentage, would also keep the code and docs consistent.
> okay
> > 
