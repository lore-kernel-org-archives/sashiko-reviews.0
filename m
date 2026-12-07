Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671492;
	b=SYE7+Q+u9YRvpI6EKpjhjmJWJaAmL65QfHr22gMhjXiBqdUy27RVSUErnzNuVSQfpgzV
	 tYXq7yXYiCorfYjf532jSW8BdqydOGgVOmLSLYIB/Fk64nNVFjnjDAGWjPEwGQwfo0eKr
	 Mr9OaIcEA/RX4Bc3pbrdmEqW24rEcRJoLm8Pxa4akjpNzhyaztX7Ogxo7HCq9kxZ6xf2l
	 foVAgsekRJor/upy/7WM8kBITm5qhVnXpsgKFWO9vudF5RHkoyXiXTJoXw2Wvvyi54d4Y
	 iawMSrz1Rz5N9I7d9egiSBnA5DVmjtSV4pV8JgUwWoIov94HA0HTEpN5hdprQtGpXDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671492;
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
	bh=7+l33+PzQhwjMlJIvQs/9bnYMxDqey5MsucGM6XCqls=;
	b=xESe50pAjkED/VnFc8LnSz3Regz5PcAO3knhYKEvX9tu8uBMav5RY23waqa6FDAn5SGB
	 kMz44MegsxdboajPae70dLD7jNpcnsPY0rsHdrf/AN4g+AUO/7BDZxpgqSZaIsC9WZEle
	 hZjknEWuD4zYfukXr7eoD6OJO849mOgxM+2JDeh73lKrvl6tJty/Zg7WNWMNGSNOZJpc0
	 Oz+wEqxGKD2BUosXHU6+Et70gCt+i1GYuDrmOy+7uxt4CDIuZWLP/ZScVmGFx/aSlpIhl
	 duIDBVgYC0BkIV+n7PlT0SJgG4NjnFsybQWo67CJD/TZgs/RE9pUSN8vwdwb+XbV/Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DaM0x2Jg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABA9606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 19:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DaM0x2Jg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796671492; x=1828207492;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=7+l33+PzQhwjMlJIvQs/9bnYMxDqey5MsucGM6XCqls=;
  b=DaM0x2JgFA0y2w4CFy0cu56iOdl7J8kDH0PgoqdKonvCgWTZ+ZbSm0HV
   XFYLxCMy9Vovb6SLG8ygeqPmn8XA6jbcQBJ0/GWKlmAmfoQjkB31nSlYa
   fzrwZYIjnvC+2fYzf6v4vxY4720DmN87+34yOVpul1maAuMlf3OHU0J7Z
   4gV7VlqxhzRLxFLhzB4vH7cy28uzwIr+FPJCEZ5SWtJsDmByKggzw0pbW
   q+MCxQTj9GL7uDHT8xMOYIFPGVcOxg6Pan5WgUhZ6kegb3oJyeaSR89TR
   ZFEdQWkMd7doZBe0bAVjD9eZVqBDdUHXXHXzow9ro27aZL5DA/N4QyDVy
   A==;
X-CSE-ConnectionGUID: 3rleIoF1SfGgqKv7TOr/MA==
X-CSE-MsgGUID: vGw7UBE0Teac0IkndQjrkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5514135"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5514135"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:24:52 -0800
X-CSE-ConnectionGUID: Ggrvg1uaSmOG6RkfTLm8hw==
X-CSE-MsgGUID: 11s1T9O6QBudndIzFvDlMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14571068"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:24:51 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:51 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:51 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.60)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=onSOd1o+e6tYWj7YqncAAIlgZbL+0My2veGy2LeC8PrtAnIMnLFlOpRtZYa8BwZKj9bnWuGO60O3sgwF8YtB4RVfv8E24BlLF11AvfUqhKNyHp+DnkzB7tG9CKhyvWV8GgigK09aMLFB6fShaKEs71g16Y7kccjCAnLU6dkWAcY0tZAIEkqeg/aRCPIwR7RYgY3Vn+bEUjwWP9diCB+m+H67qP5EjC15UeWp5abgEDwJnQkFPp+3SCvEbayyE3Lh+srGtx1k1Q0S37zcL8DyJJGGvFy0snl+ymiP4m97cv30oz/GVG+20DAEoSTwYpn39vVMUlljaEVp4RLlxogV5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7+l33+PzQhwjMlJIvQs/9bnYMxDqey5MsucGM6XCqls=;
 b=MCCUxl6zMersx62w2zOEIOmfW7Aaomk2fdGGd+97I+kXrM37sesLZgMwvwJVhmT9Ki/hJJ12tniPQihiz7An3rr84tY8H2Ot0WWyT8bv+cHepn7zVfUgg5o+E0yzTS6vZPuVwhurbYUyOvxfouPaOyR3uqf8ZnZIhfaeKyJseeQeFyr6NWNrjdOlQiOo5XmsrBg3AhHGbWD+iqhOQ+qMtrFjrz/7E3YqYsrEldAWKAiO55FRuAROkbIcURTfS4c13MAF/UqSRpuuslANWwqQnx6oyI49IT026KIoAY6koKSgomX6M7VZQ9JQQS2giV9UA8ipSkdr6pQkh6Dw1xfaQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:47 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:47 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <sashiko-reviews@lists.linux.dev>
Subject: [PATCH v2 09/13] drm/i915/ddi_mgr: Register encoders with dynamic DDI support
Date: Mon,  7 Dec 2026 21:24:11 +0200
Message-ID: <20261207192418.1584765-10-imre.deak@intel.com>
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 6213adc2-efba-46c8-ca97-08df5497c17e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: WjXkCFP5mmAUwT/QiujsQCnHqGONLalzFtSO3q/FNNw73pZxK7g6kwFHoY4VlAB7HpBpoWls7df/r0dHMpHYFF6JrIN+7hmkpVJS4rPbUKLfnQGHCNrIRehGtYG97AkRYjo2lOhbBFIzf3AiEVm3nNChlJWm8jjvD1SteTAWDquOBvBAFTCjILG+XfEEfHSeWyF6OGXZISUovCLjWWfcB9IqURFCaZPt5DdZcZv3wWF9ecfPpnL0FZOAHVO8fLzbefnWfcxDAhhbJV+SQ/ty1MP8AbA8CNgNrBoZ/K8DWHSh69b04PdeElZxQPk7o+k/iffoDFr/cjgUPhUJPZRaUEkkOveKBBhfBK2gSciwc1SMyzlv5cVnSA7Qd8ig32Rh4x3DRG6LOWjhYiRMlse/dFI6kqhExVbTVosyq2gUDgutCqK8Fa6fMZWs66yMmOwbok7loWaNg4sMSkAL2C8qMweHQIklVDLT8MlM1MORxQ+CdixHIMxz9/eycanHM4UzFuLcQk7rBXgu0LFy8shNIEyYHs3N+SF13sDZRLN0wZ4U/Ka3tgxaadOy/IkBP+PmPq1tcmYt2rMI1SarQVarSDoQvZw35FkL8vB6BHlGfWWyyvC9YspSkHUi71m8RQdstdoyXbfUoN1towZ0wz9eCtzsegJs09tnLfILWGZGdws=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VqQfouAjilz4bK+uAYGM/Q0dmrIe2TikTffnLXCR3ES0FOFQnCb566R2f9oR?=
 =?us-ascii?Q?qT5iIsHbxlCJEe2iaCkgGa+iP2yj++6Wqbq++kta6WZwVlKt4q2uK0apPjVh?=
 =?us-ascii?Q?jUj+QzZPev1fo+7BsGK11A0Q23+85bSXd9GOqi4m7sVI6qYVMmraanMl5ju7?=
 =?us-ascii?Q?gR9LPMRlOeT86quhRgXvEWf2vaqj/2HsOD6yeD3vt29Nc5LDgDRlPpOd5Dyz?=
 =?us-ascii?Q?ZlcSiO3cK1bN5mtWFWYUER25e2qCzNvXCdhTwV2s4z/luRAGH/iYApFgb1Nw?=
 =?us-ascii?Q?aqFxwjoOtTH5822bvU+MFi2RmMNaN3bFoEJx0Z8WLIgJ5gDZYmXfnieW69M8?=
 =?us-ascii?Q?UeSaLO1UKR1EEuyBy9qEIRj7LamURZXqqqhAxa6ewfvaOQmOksLQT57CUdBe?=
 =?us-ascii?Q?fVp5S+IULxYQ9Os2/Tla4b18KoMrY0EeaNXwpJ3dZmU4+m46TSA0dykf2qxM?=
 =?us-ascii?Q?wO7oSYEWGPweApp1CcHxL8BmRS1dvWN0uuPzbd+vYKGCkhxSilta3DV3j9+s?=
 =?us-ascii?Q?ixh11ZWkFl/epTyH8vUp80Q898bcqd91UAMADLOWy2Fy2OBNfAU/A7Q4NvRm?=
 =?us-ascii?Q?usBonU+HqXHbc8hKUYY18NOWemCivkveYBtZMeoqgb+358WHfvNyEL8H9NBi?=
 =?us-ascii?Q?mR9s30oWxPGpOQS42d5pAZ/n6AZDWILqkLhk1CszW1/Q8Ww4b3/RaPs771JT?=
 =?us-ascii?Q?Vz6N89FCXFqLIS4/QBkSgDrmTEhrXqBL6DoCJlz3U4Xfs38ykoumnSlgOSzk?=
 =?us-ascii?Q?SfLRW+MVSXmt0Y3nqlNs7ACD/T8LUweq5LnsLED0BT1/cnMO+HK6uBa1Ljrt?=
 =?us-ascii?Q?9DqCgcIHBZbW+xUzOPtCpVKvRqMz/R44+j7RfLgET/d5d4imGjXEiQEQhGZK?=
 =?us-ascii?Q?OC/SMmJjciNMdpfpHYVeCTfHrxud3sVDTwfXr6gB6P+IvEKjfF/CGfgzel3+?=
 =?us-ascii?Q?VL2QT0C+NCFViK/u/GDoiVUVW+e6BOqbcnk8MxMiLFFGt2Z320n5Rw6o7xGz?=
 =?us-ascii?Q?F3E/lj5Y6iZTNoJ6DNQ5gsUvWlfx80NViPq9Eivda3SSRCF0zuiHPnufd/NJ?=
 =?us-ascii?Q?Qt7EHW5RBUCR3WUwDsvFg0I52iStF9UA7PLpbyPhkD6B8WqarUR/0lSV7OFp?=
 =?us-ascii?Q?WJQy/p4i9NHzPWf6jfntt0hWy7QMvmJ6784mktVhGvvahni35r/iBZLYbgjp?=
 =?us-ascii?Q?itnsgho2n+Ka7E5CpiTtg8j2H1z3air2tacgviauXhTCKQScUrMeswyhVnf6?=
 =?us-ascii?Q?gKxeE+S9Z072UlxPFSzJEiNEd92PN2bWgh46vhRV48PyGoCzBtUSu4vyIl5a?=
 =?us-ascii?Q?aCvozGopYWQk/9hi1V3irJ6gwj5ngNZPkfg8p6LG2cfstzXGz0u4nluhTmXe?=
 =?us-ascii?Q?vmM9br6buYAGF5SnwhvN28wiGamPpOxOPdceoHkKhsDDfClSzuILY3rnaemI?=
 =?us-ascii?Q?T7fQ4Qnd8esd8LXZGR8MH67ePlL51Y3tdZUAnIylVYh9nkfzj5Gy8qoJ2qhG?=
 =?us-ascii?Q?JfCeeeUPtt1nBnzRJ7gkXBLb1CaWVBzN4a4TbfxbDUUPuDnkI+oJnxFqnM/u?=
 =?us-ascii?Q?MUD0bnMo5JsAIPef5oAiCbbLFlkcEKpzSDIiDFkn3zZQwrZo5ebVF4gSEqDS?=
 =?us-ascii?Q?bQVjU1xRstgkt3vVjPSgxkEuD0fWMeiXUkqNX52g9fzftVyi/Xs8XlWFewha?=
 =?us-ascii?Q?b35IB6vEpHkI/yN/MJoobizc9hkTIvzwk1ByaL6JjVd0N90Y2Yq6eFXNjZSm?=
 =?us-ascii?Q?SkOMuMnzAw=3D=3D?=
X-Exchange-RoutingPolicyChecked: dcjkGQ9Hqup8dmgSODC8DColI5TPFNfOkj4hKzihJnwUveHR6i9+tEfV1yyRbVoe81+AGOtRC0R41ImpZBqW3+kbYof/JV4cg3kAddLxh5i7aV116cuFD3OCi4flUA0xIRp+YNr33oEmDadAWBsG5e8HBFjb6QK8SQ1EWZd2B0vJ89ghDI7uo7ojsoeGLWut6YXnpenZZYNnau1HyRgmv8mTIHByIJWxB+fjwJlEEp0X+he4OJ9PkrSzhXuSWyek28IbJnolMxMjXXD1bdU9yxXywPT5FyVV0dWuDBhJx7+EHe0dBkSQMvYk9DLrTcC9Wj7/CkBjc2U3KW6bUt4Wfw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6213adc2-efba-46c8-ca97-08df5497c17e
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:47.5833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4VvNEZliTTj1jkfPH+4hnufgPzbVXyZQ4IA/1bD4rh8J/oQEl1gTFe4jjRBiUfz+hWLvvRZIlqZWiyz3CJ84LQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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

Legacy lane reversal is described both by VBT and by DDI_BUF_CTL for the
allocated DDI. Derive each pool encoder's lane reversal from the
selected PHY's VBT entry and the allocated DDI's register state,
clearing it for non-legacy encoders.

Reject modesets for a connector when the current allocation cannot
support it, while allowing the connector to be detached.

- Select a shared alt-mode VBT entry at probe, preferring one in the
  pool. Use it for DDIs serving DP Alt Mode or Thunderbolt sinks
  (Sashiko).

Cc: sashiko-reviews@lists.linux.dev
Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_atomic.c  |   4 +
 drivers/gpu/drm/i915/display/intel_ddi.c     |  18 +-
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c | 168 ++++++++++++++++++-
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h |   8 +
 4 files changed, 194 insertions(+), 4 deletions(-)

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
index dab802536935d..9c9e3ad6d0027 100644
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
@@ -96,6 +99,8 @@ struct intel_ddi_route {
 struct intel_ddi_mgr {
 	/* Only route entries with a bit set in pool_ddi_mask are used. */
 	struct intel_ddi_route route[INTEL_DDI_MGR_NUM_PORTS];
+	/* VBT entry for alt-mode routes, or NULL if VBT has no alt-mode entry. */
+	const struct intel_bios_encoder_data *alt_devdata;
 	u8 ddc_pin[INTEL_DDI_MGR_NUM_PORTS];
 	u8 pool_ddi_mask;
 	u8 legacy_phy_mask;
@@ -124,6 +129,11 @@ static enum tc_port ddi_to_tc(int ddi)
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
@@ -176,6 +186,73 @@ u8 intel_ddi_mgr_ddc_pin_for_ddi(struct intel_display *display, enum port ddi)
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
+
+	if (!intel_ddi_mgr_is_legacy_pool_encoder(encoder))
+		return false;
+
+	return intel_bios_encoder_lane_reversal(encoder->devdata) ||
+		intel_de_read(display, DDI_BUF_CTL(encoder->port)) & DDI_BUF_PORT_REVERSAL;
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
+	if (intel_attached_encoder(connector))
+		return intel_attached_dig_port(connector);
+
+	if (connector->mst.dp)
+		return dp_to_dig_port(connector->mst.dp);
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
@@ -460,6 +537,93 @@ static int verify_ddi_pool(struct intel_display *display, u8 pool_ddi_mask)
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
@@ -856,6 +1020,8 @@ void intel_ddi_mgr_init(struct intel_display *display)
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

