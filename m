Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658190;
	b=OTTGAv/nb3ZJFuQ1nUHwyGgLgdsfDk4he2hepI1xMCfiHJ7DRLi8sZbzbpauU+bItAKe
	 ekQ8sw1YhDgwdCi4mFZQqELJBXuGJWkVhxqz1ZMx8JMTPiQ290UchDF0vznRl0czQJ4EG
	 0OstYf09M84iCSh0WdoaPv0agzT2NEPhvcpCwddPQLwMh1R12vYUJLd0Ro7iAtFEmURMO
	 cda8p9zH5+sATBPHZTX57XjP/GU6QwSK5Af9eg2gadOBF4oHTUYlYHPtWds69liSwa4Cb
	 VvyWJBUb1CNEyyP7NYcR3BjdbVw1JXGq3lcYQBgwKSQJ9cyGiO8esvPMYqwKoQnZO8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658190;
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
	bh=3oFHhzGZER6XWId7aJz8bh4Dc7gnoLGTHV1kcn7c4yo=;
	b=4s4qHPBTEnpNq4/A65jEer7UQXX404zo7FJiZHn6SeCeiEq9qIMu2BL5sr+G+DGpVSkR
	 WxAcN3g4AR119+Lu4M45zuLlhpELKWS0rlPuwRWdMPhac6Wg4wML3tOWq5u0Q91JKwidr
	 32mGQQEojLTrcnQ6eRiawFAfw/odZG2L10xDG3fmene5TiG/N/l9uh41nSuzXOD3qtEhs
	 SuWGH0aAWN2qrsCAsMVShuPwRind7TV2zIKs6pV0kVHWHz7xZn42F+hJP7CTeGKFwjTLo
	 E6CAESQuKTOopMqVM5HLb90rOTxNZ0pHX+5rz5MLs9LOIBkboesLPC0msHsDhTlPDSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="P/XNHUSl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B124606A321
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 15:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B124606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P/XNHUSl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796658191; x=1828194191;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=3oFHhzGZER6XWId7aJz8bh4Dc7gnoLGTHV1kcn7c4yo=;
  b=P/XNHUSlQUJDi1fAino5PMW3Jqzw0xajFymptkyPYOKsWr+h76kfD9Nj
   rKXDTLuQauQ/b5Os3s2EqYiiahx0BtkceHeLTYUotVaPKoQO37KISkF22
   GZYu6Z857f6LqqBTQrCJaDHAghO8Ps8INsz496vlSYZH8GXWHfHd1+3NQ
   xcjvXvdzwrPklQand+g2ZcfozJrS3KHOcDV5QNg2os+yFG3hzz6FPwSEG
   9NC7qvSFfFUnAs9DGWlcIszGqFH8mD6ZZ4WwLoBi6e7vmOMq50u8v/a8f
   KNADC4khHweOjsjVt6QcaMBjoNsWdwxu58XlBC495XKbtp0BELoglNRt/
   Q==;
X-CSE-ConnectionGUID: oX4rXkeYTEmdiVL92jhL9g==
X-CSE-MsgGUID: mjQK1woJRDqDjkkcwNCh+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5577377"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5577377"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:43:10 -0800
X-CSE-ConnectionGUID: LPSUrQQAQmWRrYrGv+4NsA==
X-CSE-MsgGUID: nLJP4qFDS++wOv034DL6Iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14750110"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:43:09 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 07:43:08 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 07:43:08 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.24)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 07:43:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=huxa4ZDRt5RTpc4UcgBrEBEyay1QiUHnXzTQtdzAKRitoIMUGYLYPoaRSpzpN9ucOz7zFjeVeezj03oUs2di3ZbhqKYRRd+meqX2VBR+RTDvb7A1E67SgqRjSodIzXnc8G4Yedwk4iSHvHSLFtFlJ0p2b8aSXdIRhgJfreGMOJFZLKRriyNe/g89u0q/17/E3I54GzlB7JkFZO5/03c95oe1z9oMDPzV137kQyFt6pj8w05TbJzQmjV9p1Og71mFtmXLsnQxUGZcKlSYRnNbbjcsfS5XtrA0Iw1nZLxpPCJBxilC4GNsPDYSVnHehfS2pxBv/UEsOc5FkTYnM2zgeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3oFHhzGZER6XWId7aJz8bh4Dc7gnoLGTHV1kcn7c4yo=;
 b=JAYKsohSfTgwxpZHFBr7MEEnVTU+sFo46k99ocvhzRQrxfNb2fzCRdtAA5CMGmxBgwKdStQQnMRfQtipslCXyb/lg225iL/afBh+aQMIOGiBZ9FvK6g3A2XWLXQR1sUw2Ze89DnLvtNvTFlCfo8uNvPNC1W1UUNlOMSi4jOaWZXEk62ePTyqK5H7C9fuIdSXORtbuPbJp5u4CtxKrENKSM94YPEszT6gt4P4h5ceQqECdISKl6sEUj1Npdzl5wmgqpKbnUi0MtXiwELs0SUrOsmEAG5nM/TSXa6JcMzMIwIKeDsorWVIAfuT/lRL7JJ49xNLMi4yns8yXpSIGhd0bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by FT1PR11MB268872.namprd11.prod.outlook.com
 (2603:10b6:170:3c::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:43:06 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:43:06 +0000
Message-ID: <66c8844d-44a8-43a2-adaf-11c5018a5fb2@intel.com>
Date: Mon, 7 Dec 2026 21:13:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/hwmon: Add temporary workaround for incorrect PWM
 values from PMT
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261207091139.3980515-1-karthik.poosa@intel.com>
 <sashiko-outbox-253685@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-253685@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0066.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::11) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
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
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|FT1PR11MB268872:EE_
X-MS-Office365-Filtering-Correlation-Id: d21a9c44-ad05-49ad-8f78-08df5478c951
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|6133799003|261009223027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022115727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: WpBxz1PyKUKaoWgsYqw+Ie4Fr2gKH03VA2waDUNp/Kfj84ISjI39VSkUq8gZ6Bu63ZmoAUCcTn6aFoZEhqSOzXWHVuTQqwKkD1OJzmBrHGJDKZ9k2FfyeivGKfHyQKpm4TVDDl06CpmJOd3n+qWaowbB0zJUVYRO8eE3+hwBDOhtBha9BNtsuOHR/fqNIyRoAPqOhHOT+cbiDJFwG81QQCcZSm2DI8hHNbdKZd5Tj/84kYYclFw/bo92O2lt98AsfwfUNJ6GxWXr7aDCJUt+TytEXX9W+t7DuZA3Iq33PI+W1RpGheb1l+2FAjRoqVMSJSXSNlFc8vLeX5DhJS/Z1WuMQeA+ZmXM1gVOiDZMSbRGrmH37qavaZ5Q686d80xV73pJ/tVwONvKkoYfudvWBlqpEn5CWba+ekUyucSYQ1KOyzEKILcmFsv6cFzs9jKcBXrVoQLCEN5/JqeRItQONZojFxFT1nug2JjlM9Z4ks4wX2Ly2hb9UvgJBFNBv/AyXmCT7w5QWhdY5giGNewYB6FUJou99iWCwGLHiRcaMO9GotT6XR4woewqYjwIFNMSmhVGjV1usUHWSQBax87x8pGdYd57724/23wMstOFkOc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR11MB960200.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022115727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TWVXd3RLajUrOVhRQUN6bmFXTy9QN2kxYWhPZGx6cUt4OEMxYi9xZy9iTFlP?=
 =?utf-8?B?K0xaUGlwOWsxREJ3L0NDRDBIeU9Vd25qT2FSNE1VY2xnK2VsUTlKdEgvcmlJ?=
 =?utf-8?B?SWhWS2UwMmdWUHNQcVlCYUtZMjlBc2xkL3hBVkZOdG45UVZmcW92WEJKRkdG?=
 =?utf-8?B?bG9UV25mdjlUREczRGdNcWJ5SkRuaXhlRVY3aGxQZHY5aENkcm40ZFduRGtF?=
 =?utf-8?B?RjdCRmszOTB5dnZvT3dsaU1XQ01uYUI4Q1R1cE85ak1sVTV1RjVpUGZJMGEr?=
 =?utf-8?B?cmVhSFd5TldZQnNiUjFRZnR0WXc1ODV6K3kzQkxIRDRKMVEyY3Flbkc3QnJr?=
 =?utf-8?B?MG9TUUFnOEp0c2w4a1VPTERVdnVPa3dzczMvcUIrNnp3V3FmUUZydDRyRHNo?=
 =?utf-8?B?Zmd5c2lhcWVobUJwTFN3SjM5cWJuU29IT0lCakliNzBKUm1jSVVodU9rK1BY?=
 =?utf-8?B?V0JwZWxLRnhTNXZodjBMUGFpd09UNnNhSjNGUGx5UlVEM3FNcWJIc1F4dXJ1?=
 =?utf-8?B?NSt4YWt1azVGSmNodkJrYllOeVhHcGZUSUFqenUrZ0k1amtIZjNRODkyZVNP?=
 =?utf-8?B?THM0c1dHZFAzT3JJZEpzM0tURXV4eUE3c3h1NVB5UVludkRGWkVVQjl1SFQ5?=
 =?utf-8?B?Sjd6dGhiTWZlemsrZDMwcUZLUUpqY25qTUpBUXc5a2tsTUdITGw1Z2pvYVBk?=
 =?utf-8?B?RDI1NG1EVkxjZG44cDUxY2M5ZTBDN3F4LzR6d1ZXdERxbS9YQjF5cUdMVkcw?=
 =?utf-8?B?SmY2MERWaXJVUDh2OFJnUytIWE50cUgvRlJhL0NnZ3BnU283a0psRzlQZW5F?=
 =?utf-8?B?bFlFSDZhTC9WMU5nQTZISFVMTFh2SXFidWZ6RUdlZGJtQklWTk1KSTBOK0la?=
 =?utf-8?B?bGZFVzNnKy9lNEdNRGFhOTRpa3lVL2JQNDg2YmwyZTh5aklXUjJEbWdJZTFJ?=
 =?utf-8?B?MDVmb3Y4UFV5TnNKSzJmUnBUMGZIM0FqclpOZFZKdjNTbEh5SXFkc000Z20y?=
 =?utf-8?B?dkpINmZ3RkozOXdtU24vYzZmYWlsODgxNVVRRGd1L0p2NXV5N3NWYS9HOWwv?=
 =?utf-8?B?WmNTZDBkQzVOT0FCeTByQUxFcVJtTHpMQ0xPOXpZMnVJbzdZSUtndFRWSjNv?=
 =?utf-8?B?Z0F5bjBvaVZuT1hMSFRiS2tGUVVmb1dMQkRweTJuTCtlNFVuUUYyazNsS1dt?=
 =?utf-8?B?b2Jlb3NVQ2FIQWMxRUtFSExPcnRwN0YyVVI1RGlTNURjaURJWGlBQWVGYUx4?=
 =?utf-8?B?ODAxOW9McFVuYzhmZ0x0b1hwTVRKREg3ZHZzU0hrUjNKWUFMNGJhck9zQk03?=
 =?utf-8?B?L0k2cmYxayszdWpkWWVueDRBc05QRWFzRkF2OEpYbEZ5N2lMc1hxdUVyaDRy?=
 =?utf-8?B?NHV6ZUNYZkY3bWJpL0pYYmpvd1pMbVc3VXFRSmNIci9MYTQxQkhIam9JV0Vv?=
 =?utf-8?B?MWZuZ0hzR0x2QTVpVGJVTTFYcUF0czJKZDVqd0xxbFZ1K0dYdUl1Tkk5NDh2?=
 =?utf-8?B?NkNFbEpNNHlXbUJDTXJaaHhMQUpkUFlLNHl1cTJqaWh4UVhZempVODBrRXdE?=
 =?utf-8?B?Y1FRQnFRZUJGMFRVUEp0YUNWWDZlbDI3Nm43THlmQ1Y4NUVJTTJ4UzdpVmZs?=
 =?utf-8?B?Y1BWbDJSZmtkMlJ5MFRYVE92eFQyUitab1VKSVRaMjRDVWcwQWxyVjIycU1Z?=
 =?utf-8?B?R0pMSk5Nc2gxNGUwa0prdFQ3V3R0MUFza0pJRHZVSHJFQ2RHR3QxaDVabUt3?=
 =?utf-8?B?ODJzc0wwK3hYaFNxWE1acFB0Q0RpaTBKSkdwdzExaVN0WUhuUWtGS3Brclp5?=
 =?utf-8?B?UXBXT1VYRVRLQUptakNzeFEySlV0Nk1KdTAxdlRBQWN2RUpQd1hkdm1xU0Js?=
 =?utf-8?B?K3RMV2NKVjJ3c2dkOTkzNnFYaStVcFRNOTYyNDNqNHpmSVlqZXQvT251QVUw?=
 =?utf-8?B?MVkrVndKOVpIUHNFYTB5UG02RVdsRGVnenltTHNidUswZTRZTGp4QUNvaGIv?=
 =?utf-8?B?UVNLS3BiR1pPQWtXdmpTRmgyd0gwLzF0dlJRUW9kcU5nNFgyS09xaEN6bTJv?=
 =?utf-8?B?ZHpWcFA3Y3lJTjVxUTdSdGlDVjN0dFFNS0FKdnFiSHNRVEFMUko0THkrWmNz?=
 =?utf-8?B?RlllMXgyaDNyYW8vbGRHRlR5SHl5czNmQ0VkNkVJTUlBeWdVMFRRT0FCUCt3?=
 =?utf-8?B?cGcyaVZHVHdpVThNaGw3VUNjS2tSamxRRjd2ZnA3UXZPWElLVlpJcGFLMFl5?=
 =?utf-8?B?alBZTmxUZENqZm1jTmlsSmtpREhZTmUyV3ZUOGpIWk1WdHJCckpCSk5NQlZt?=
 =?utf-8?B?MGlVTkhQK0R6ckdObFZVQXkwSjlENm9IR2tDU3dMRVFSclI2U1gydz09?=
X-Exchange-RoutingPolicyChecked: fge240lziQnuqpO1PCJV26z50NxmEBjF+3Y+Ju2gCRaPbTYml+Qp9Py9MYd/y6RF0NGvHC9FgMGkCEOSZzFZM+4rrdZff+7jOE73PgWCGQfRZ66ZAfbJGHoWYtB1xmD20DopdCsDk14IkogOlmFFMpej6+xBgorZXaTJLy8lvt1KYV6qiMn1N/UF59hGI7tfsOCRLikHawTS+UNobwKMxk5IzyYbKqkm6kkoRf5DHwdVfxbnuyF9tT7QFKomYcV8wujgreAkJnZ3ttXxrLbBb8/ZUlPk9njSlnKJWRNKC2VHbfhwVSud1Oy04j8/No22LPdk/Uo6J/X6pvzaIJYNLQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d21a9c44-ad05-49ad-8f78-08df5478c951
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:43:06.3411
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cku7ZiSctxSA93yh8m8EMuWR5PguHVxAMCfu7qQ87n7qwF5qxOiNp9ti2VaTus8Zd7sjWFQk5HApu2SWuNUmEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB268872
X-OriginatorOrg: intel.com


On 07-12-2026 14:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/xe/hwmon: unversioned pwm /= 2 workaround in
>    xe_hwmon_get_pwm_from_pmt()
> - [Low] drm/xe/hwmon: undocumented pwm /= 2, stale doc, and misleading
>    xe_dbg()
> - [Low] drm/xe/hwmon: missing Fixes trailer for commit 2e62fd3fa53b
> --
>
> commit e3c1d1a7855ce7b5a35a6c70dfdc8b788864268d
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
>> drm/xe/hwmon: Add temporary workaround for incorrect PWM values from PMT
>>
>> PWM values reported by PMT are currently twice the actual values.
>> Until the issue is fixed in firmware, divide the reported PWM values by 2
>> as a temporary workaround.
>>
>> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
>> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9884
> [Severity: Low]
> This fixes incorrect Battlemage PWM readings introduced when PMT PWM
> support was added.  Should this include:
>
>    Fixes: 2e62fd3fa53b ("drm/xe/hwmon: Expose pwm[1-3]")
It was not added a it wasn't a sw issue.
But we can to tag this workaround with the patch.
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 5416eba404a6a..94414900f2f63 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
>> @@ -2661,6 +2661,7 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
>>   		return -EOPNOTSUPP;
>>   	}
>>   
>> +	pwm /= 2;
> [Severity: Medium]
> Can halving pwm unconditionally for all XE_BATTLEMAGE devices break once
> firmware fixes the 2x reporting bug?
We shall revert the workaround once the firmware the fixes this issue is 
in LVFS.
>
> Because kernels and GPU firmware are updated independently, fixed firmware
> reporting 0..100% will be halved to 0..50%, silently passing the range
> check in xe_hwmon_pwm_read() and reporting half speed (at most 128/255).
>
> Reverting this workaround later will then break older firmware with -ERANGE
> above 50%.  XE_BATTLEMAGE also covers multiple hardware variants under
> INTEL_BMG_IDS that may not all share the firmware bug.
>
> Could this workaround be gated on the firmware version from
> xe_get_pcode_version() or the PMT telemetry GUID, or fall back to
> xe_hwmon_get_active_table_pwm() when version detection is unavailable?
yes this we can do, but awaiting a pcode version with the fix.
>
>>   	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
> [Severity: Low]
> Should this log the raw value before dividing, or note that it is already
> halved, so debug logs can distinguish affected firmware from fixed
> firmware?
sure, we could print the value and when WA applied, we print corrected pwm.
> Adding a brief comment on pwm /= 2 explaining the temporary firmware
> workaround, and updating the @val kernel-doc on
> xe_hwmon_get_pwm_from_pmt() which still describes it as the raw PMT
> percentage, would also keep the code and docs consistent.
okay
>
