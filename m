Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835076;
	b=CE7g4hlo5oMn5heNMrqL62gHodNmN7VLtgjiUVT//mvNbsVTAwoSUYguz45fajDeVEXC
	 D5kyOTePQXyGUzYT1dAAvfjsJWyLsfHP5drYsL0x7tK9sLYt1lCCjdLGG3zA/Y4XG567G
	 IkgsbqbV47Rs4pviKm2jj0PZnslkvOXLkz9zyE7wQ3CjK1dHMfARiC0dNvUgqP2yewbJA
	 9aMAOFBSVT40a34E8nkXLX9+kFh/HEwhg2YOLdnCexBmZPTGVDDKcLtgrZUVvPsMgBrJ6
	 Z9aE/kiQQKsmqRJckScZFR1wi5d2n3RQ86O/frEmfspEjDocNnib/uJz/4jMMkEnZTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835076;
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
	bh=xJh9H3xwQXB5ndB+aMPNMA8mJcp01wldJRUbj4uywjg=;
	b=khEqKGp6JWJXEbHwcWs3Le7v+p4AFbMXkHeybqSOvP0aN1ZZPuhIVewGhQi0pLAH9868
	 sQ8ag8R46IZSsPsKc6eJKU36tekcfJDFBty4ql9AIK93g2+38LmIxaTVVcxiiXGYAZ7Ix
	 nCWfNoekBPr+JjCseqPZPTnIrD6e/kLtHSMBRp5bzqwqz9w0s6JZ80Vof4Ymz/tpemuEp
	 +1sZGuwXPKWQKiOFLw8dYy2W0Q+nrMwzJC+ZfspalGnEbWZR9NHaaklWBH7WqabeP+Fss
	 L+KQ19g1G0qgEIR6oObfR+4RuRDhj0VSNDJImS5hayD6UF4uJ8qoRAc+uI8KI81JK3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aSBlWOAZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98235606A333
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98235606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aSBlWOAZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797835076; x=1829371076;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=xJh9H3xwQXB5ndB+aMPNMA8mJcp01wldJRUbj4uywjg=;
  b=aSBlWOAZUpke7yKZkBcadOEH/FzeqJDWooRdOas+ZVbgY7TpZwmgNhaI
   gSe22Ff5FFXdPwXBhUOrnxQDMaKlLi+xkH4kYLQFwK8dGbJLkEoBqUK95
   jeC6BDb/AqjtdyE1ZVcW/4qOuH+5SubeV2vMPIvBZS7gitGNItlZgX7vQ
   tViCbo23l1SZ3IXePpZW4xAX6OAttbLVhNmZoPkxWqoHFsbCZBF8pf6Dq
   hyuzqsKYLtlVixm0kx2D8RULIUkHuOHj4chC/DOeZoHrbqnIB2pwoBIxU
   jN6/VSJCzRc02VwHDKHPMTtsxK+lIGzxmDv+CjbXulzLc0oWKMMmThcEI
   Q==;
X-CSE-ConnectionGUID: kuZUEuqgTUO2BPMNiYU8tg==
X-CSE-MsgGUID: HyoYGmZ6TvWwqmQmd4lEEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6792969"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6792969"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 22:37:55 -0800
X-CSE-ConnectionGUID: UtHCHJNrS8mj0+m92oqCyw==
X-CSE-MsgGUID: kzNpWtsQSPalJJ1jOhFY9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="10190866"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 22:37:54 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 22:37:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 22:37:54 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.0) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 22:37:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xskbMiiGQ3oI4O2X2aHiYcQBdPAzFw5yFXWiMdNQBeAJT1/uMIa+0e7mwIJpw89+xBFQrswXj36d2+6srDmVx+QoeXcYfRWhAZ4Gs0rpqNSk82yBJKjgEiEwB7RgDHFxiomtnbm16+amHGpNM5YT4cxIFHbEHNIcgCQZLMljaO+Bd+rggRIg2LrcHwkHHea31oXE6nCOfYcM2G22G4Leo6gqrdOHy4Cf6SBjr7DkMtFLNBAD13f4yEAiMdnK1W1rgfTrY09PY9/lZkCjOV10NogqJnynIi8E7JI6heFf+lpx1U62GFuFtYjDZof4eIfDl6MSu5FAx6q6S+SCMMwdmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xJh9H3xwQXB5ndB+aMPNMA8mJcp01wldJRUbj4uywjg=;
 b=pgcDwgDlgPOSqYyHIMBaEqsXQjimTDJdf+Z/De8b7frobHnw7v7bhpiw74eH9wIunxQUTLzpKSjBx9eAmeTlLCihi9ZJmbvKewTxesahaPeUvNgvMD0h1f5H7bE7FtD/DkbRWBRGg7Wg2Iv00JXr41o5GQI84RXuavKejNfmaQ4bmS2o5KOlhbYh04pxTdXrScztIy4Aeuq1uUeUBQ+kQrpGbxS41FDWEYLCYijPkBgYQaiVB/zU/dWSP5O8kw9vi0Il2BwMu2E1TEMgyv3kp5P0Y5SC50AdHiz26SM9/IhGwRhUswHvLWDdounMA6vh+9LCm9loteZ+kzhQrDwWtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by CH3PR11MB8212.namprd11.prod.outlook.com (2603:10b6:610:164::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:37:47 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:37:47 +0000
Message-ID: <75af2250-9653-4b56-9f83-216ed9180387@intel.com>
Date: Mon, 21 Dec 2026 12:07:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/vram: Use drm_info for VRAM information
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
 <sashiko-outbox-281013@kernel.org>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <sashiko-outbox-281013@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0262.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::16) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|CH3PR11MB8212:EE_
X-MS-Office365-Filtering-Correlation-Id: 4653e1ff-271a-4fde-d3f6-08df5f2ced18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261022075727099003|261022113327099003|261009223027099003|261021121427099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: tS6NOu4kKucItnL3HCO93bj+Tv0iioupTjn+kn6vzz7va2uaWThuZ/+igEN+COILkBDUGnFv0HYe+sI4JJGCtbUnGNLduTBuhKtJJ8tEc9Jgm0h1eWn0frNjAJHXVTDDtpXhxP196aSyvWehYC7A1mhIoni9vEOIosgrdwfLyiqikQv/A95jFzEMnmIDLPgZamM0QDcJdM7y/qxlf4gXQ3oteQ9NkptnEB52YMZ7qp5N1KrnN/Wu5mqb49YdWgPEv1kPcrwz0QOSyw9xAM1+rSuH4v4G9GbVqpfPcQwtNuXHlrlU9IRgqJFyBb1OahY5TGI5cw0Lc7w2T0SN3cowFEVyOz8jwhwpfC5Kldqtw19VT9vRXkmDSfKyIpDom/OJB3+hTUyftlc4lH1g+nh35Otwy7L59wloq3LZcEz5oeqQa6i509+xOX4LZ0n1B7syXPSZgRHU3LH+bcb3+V7OOF97wFhWJ2y9LxIHCyVzo0S+1XUepiUCLCwvQzMWBr2B4xNaLQwLNqr0/pXKBUt2kExJkBSt7+v3dz44WpYZgmzyTfFxFOidhL2HooEvsrsqrzdH7BINwRz/WxNeKiAsw68KpJuvsfWDQpFHwfdWpFHw591YFaNzgEYe4ckBTni/xEkhLjJDSYTOT95T05gXFFq85p4XBJ6cv4RJr0tahC4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB7862.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022113327099003)(261009223027099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NEUzakU2emw2dzMvbDEvTHAvczlXYS95bXpxaUNFRGF5cFV4WnEwMG9ZUHpJ?=
 =?utf-8?B?VHR0OVNDc0RxYzloOTdDakZCb2VldGVyVTYzeFMzbnl5QUZZMkJjblFJQkRl?=
 =?utf-8?B?NFFoak5OdUhCSExvRUhBSmpxdGJIU1hod2h3ZjBMUC83RTU2cE0xVHpDL1pW?=
 =?utf-8?B?SGZuMVlJTGprWE9pak40Z0Vkd2ZmSFlnTUFzWlNIT3c2ZnVqTFl0TkI0VkZa?=
 =?utf-8?B?WDIyRGswdE9GRFdUQXNTbHcyTHVabCttVTh3bWk5T2tqeHIzMjBlbitBckpT?=
 =?utf-8?B?djhXR0JDekhQM29Zc2k3OHk5L1dOdjN3VXkzSXdraVd1UWFCekk3TWNyTCs5?=
 =?utf-8?B?UGpJWEtFcTFyQVlyMGgrK2p4YzNDSlZBK0gxby9zelZvK3FocVZQazVseEFP?=
 =?utf-8?B?Ym1RSXUwWkx6Z3dMZkJYOXkzRGJCdDhVQUdWTXAzY0twNFpuK0gvNmd1eGVo?=
 =?utf-8?B?bTl1Z1N5QnVRZVBhdnM1cjJmM3dYUEZNZG1lT0pkQi9qZmRKb2wvaXg5dDlr?=
 =?utf-8?B?YWdlMFhOMnVNZ0lMQy9yeUZPcUp3ajlaV3IxZ2puNEpId0lPQkUzbkYzZWtr?=
 =?utf-8?B?VVJpSUljMFU0Q3kzQ3dpeVhKcG1CdWdETTNQZDJZTktDR01ZM3gwSE5NWUkx?=
 =?utf-8?B?SzczbnptZ3pVUEdEaUpxVm1xWkVYQXpkN0ZPTDFyMFZCQWhMWHZyOFkzUGg3?=
 =?utf-8?B?YXZ0OENuZGc0cUUxdHk0NkgxT3NHV0ZOckdGZkREa2VFT2taeFRHc25JekxQ?=
 =?utf-8?B?bzRFOHlFT2pBbndtb2xHc3VqSHhZbTUvNXc3YzNjRG13YjFsSk0vY0ZuOGM2?=
 =?utf-8?B?UUFXRGJVY1U3T0J0MlpnakJjVFBUMndheE9hckVDVzlXMWo0L1B1dlgyN1Na?=
 =?utf-8?B?STI3UmlSaHpFWGdNc05sd1p6ajluNThqeno0VWFRZDlTcklJZi8zai9CdUxC?=
 =?utf-8?B?NFhqN0QzaWgzTndjL3VyQTlYSTg2Vy9EZ3NEYm5taGgvcElUTk9kMUZRYWFz?=
 =?utf-8?B?d08zQy9weFkwUjlWeFg3bzkzV2NGeEJqUkZreEVGNUs0bm1meUNJbjdjbjV4?=
 =?utf-8?B?SWU1Z3BTVVVCeFJJREJyMTViZXhUdmoyczBLVWJpc0tHZEJPbC85SnFMSHZu?=
 =?utf-8?B?aThjT0tWZWtnZG83WElXRXl3enN2V1BFY0hKa3ByNTZVZUhIYUxWVWFYdEFW?=
 =?utf-8?B?S3B2SktQK3NXYlNmTU84TGszbjg0cVk0YWp1dzlSU2ZDOEZQVDVZM3dTcEh1?=
 =?utf-8?B?VVRSRjRaLy9Ebk1RTU5xVnZSVldKNVkydTRnQVYvY0FXaTgydHZxWlcxMjFW?=
 =?utf-8?B?REV0eUtjSzdDaitZK1MrODViZTBUT2V0WGJGbU5uN1NZempBVjRBelR3andV?=
 =?utf-8?B?RzFrL0IyYnFvaDFkdVBzbUNmY3RmcUtEWGs0aHNpMFBNSXBWa0tDbk5rL0ZQ?=
 =?utf-8?B?WU16YjFDdTJJKzhNKzRxb1ZrMkx1eEFicFQwVk1jVEJtSGxybGYxTG5oSGcx?=
 =?utf-8?B?TW9idE5EWkFTVDhiZU5vWTlQK2FETG1iV2JsUWNJMVZaRDAzRFJzSWJYMno1?=
 =?utf-8?B?TXpXVXNZMWxQRG5vTTZjM1RXd3NrS1QraVE0ZGlZMVVvY0J0amxKS3NqWjlp?=
 =?utf-8?B?K005bzBTUE8vcy9lY2RSeE5yRDIzSEx3UVRIb3FVQXdQaHBMV2hzWW9rWmU0?=
 =?utf-8?B?cHQxcW52emtnazdSVzlqdW9FY3p5ZHJqQ2FkdlJvRnllKzZORWRUbW0zL0tj?=
 =?utf-8?B?T1k0YkFSaElOamZyZDFJTXhkbkp0Nlk2aDRrUTlmbGZJVXE2NHNrNUNvRE9Z?=
 =?utf-8?B?d2NiTFczaklCeVZoaitmOW1kQ0NkUWhLS1ZnT2gvYVNtbFF6WDFJUWYzSjdE?=
 =?utf-8?B?Ri9ZUnN2b2RGckM0ei9yS0tRVjdldkFwazB2dnZMTlljS21sYmFhdTMxWUZl?=
 =?utf-8?B?TCtRaTBxWDRLbjhqVXdnNEpjMXJ3WU0rdGIwWTJQYXM2WGhTdTExODVlcU1q?=
 =?utf-8?B?anN5SkY2dDdVRFpaVE1ZWVRCNjFLU093SWhLL0tub3pvMU96MEhIaWpyYXIy?=
 =?utf-8?B?algvRU9lQmg5Tm42N3BjeEVuMklpU3hsN3ZRUE42RlBaNXJxMmQycXRFdXJ6?=
 =?utf-8?B?QjFrZS80SndacDhPU3JUaXA3bW5KaXU5SW5MYnI0SkhqVUxaMzQzQWtodmNo?=
 =?utf-8?B?NzlPNGxOaGVUSlhpa011MkM1OEJ1azF5bUx3Nnpvcm1Da3NYeG9jbVZYK0FL?=
 =?utf-8?B?a1huek1YUTVMeFh2NUpkYTh2dUhiQmtRb2JlYURyWVgwWlRNUXp6eTNvMWJC?=
 =?utf-8?B?RldWUkRHWG1BVmxZVENmdXZtU2l1MzJ5TjJlK3FVYUVpTU5LajJnTzFPenRn?=
 =?utf-8?Q?Q6IxmRn5lHf8TrSs=3D?=
X-Exchange-RoutingPolicyChecked: D0jyYUpCW+De8Zj1BsyXksGjeidtgxo+Ig4ZhLRvrLpkfQGAUr+opyhNuKTUB+1g8x8xQuBptim0UVK1GLlrDAeta7omQrMtq4HfCUBzTbW8ZbjlE1U5FcdHdBiqjvlaGULX1iFKftNcKfo6EBM5MojPEyPx8JWxSfX+hIndG9F/zVR534mnZbFiOyldtQ37zwmt9oXj/iutplfh30pCz7oqSM1jWNUPTx+vLYBVAJ82CFXITLgT6B9JXxUPw29G/oYCLlHlT4Syn05d/1IqGWZfAyCWmGk5W3Kk+ASrL6k+tJzuqSgHOjF0v4PCcy4a5x2HP4kClS1Al9hDkfyRnA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4653e1ff-271a-4fde-d3f6-08df5f2ced18
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:37:47.2212
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cFwWvoCPg7ZGQLbb1ZvkwEbDp8xlLdmEZALQ2hWL2a+CZZuyJmJpLkFm4pUHZrlMveMT1HjE+IMYBl4vojUBZNOkPuUQk3/I4fDWhLbKrb0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8212
X-OriginatorOrg: intel.com


On 21-12-2026 11:50 am, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] drm/xe: missing VRAM prefix in print_vram_region_info()
>    drm_info() logs
> - [Low] drm/xe: missing Fixes trailer for commit 95ef64e67a23
> --
>
> commit 4f9e0eba26fb4bf6f4623b64f3eab533ddf6e04c
> Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>
>> drm/xe/vram: Use drm_info for VRAM information
>>
>> VRAM size and range messages describe the device configuration,
>> not errors. Use drm_info() to avoid reporting them with a SIGID.
>>
>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Badal Nilawar <badal.nilawar@intel.com>
>> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> [Severity: Low]
> This looks like a bug fix for reporting VRAM configuration messages with
> a SIGID.  Should this include:
>
>    Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe_log API")
Fix tag is not required, simply it will emit dmesg log without SIGID.
>> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
>> index 9469702362081..dfaec2d15a506 100644
>> --- a/drivers/gpu/drm/xe/xe_vram.c
>> +++ b/drivers/gpu/drm/xe/xe_vram.c
>> @@ -229,15 +229,17 @@ struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>>   
>>   static void print_vram_region_info(struct xe_device *xe, struct xe_vram_region *vram)
>>   {
>> +	struct drm_device *drm = &xe->drm;
>> +
>>   	if (vram->io_size < vram->usable_size)
>> -		xe_log_info(xe, VRAM, "Small BAR device\n");
>> -
>> -	xe_log_info(xe, VRAM,
>> -		    "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
>> -		    vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
>> -	xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
>> -		    vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
>> -		    &vram->io_start, vram->io_start + (u64)vram->io_size);
>> +		drm_info(drm, "Small BAR device\n");
>> +
>> +	drm_info(drm,
>> +		 "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
>> +		 vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
>> +	drm_info(drm, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
>> +		 vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
>> +		 &vram->io_start, vram->io_start + (u64)vram->io_size);
>>   }
> [Severity: Low]
> Should these drm_info() format strings restore the "VRAM" prefix?

It would not restore VRAM prefix, since we are using drm_info helper 
function instead of

xe_log_*() helper.

Thanks,

-/Mallesh

>
> xe_log_info(xe, VRAM, ...) prepended "VRAM: ", which is why commit
> 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe_log
> API") dropped it here.  With drm_info(), probe now logs bare "[0]: Actual
> physical size ..." and "[0]: DPA range: ..." lines without VRAM context.
>
