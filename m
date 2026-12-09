Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796838495;
	b=dw+66VCl+qpIslBY4etI/PmBKVH+zeCRjjhT9GavMMSoaPNKu/Jg+CSzCjgDxDZ8EX5G
	 WVn7zFW96bmEd+S/1fU4euLv936kpI3Cto93XMFZBJNCXz+GYu9KJweQI5ddke42ux8uC
	 qpeoJk9dU3iFE1JfzuJoCwGTQ8k2sEdCdZXRg5EA8Wkgcs1m1kNeRGkxd9bVTZGsWWuuZ
	 OeE1ujYeJ/9YCND3imDh3Fz7+ElU20ZTO9bcM4cbq+hwlJcfyFh1dffqVN7SJfQX16cYv
	 GHGH/KCYb+L36ScCZoKt05FX7wJyWpUAg8kFr+e3qOyIrzDPAKhXmFygqdxQJDDCijw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838495;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Reply-To:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:Organization:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=0ktPFpoZY9eIJg0OUw02ZRYxbyxsuuy9LXSBZwVR430=;
	b=4qn0BmBEYkDKgR195P0k7FEPjP45i7v8BcjKaNXTk/MMAucDycxsYwPl8frUOWEmHGlJ
	 Arwc27TARMrS24NE09XT86wKppk/Djiey/Db0nvlBHuuefdEQX6SVvBrhMWNw18YibtbB
	 4T4yfm24zbtAUMGMs3HwVvVlQNAu1TF9o24SfnuamBpPioaD1gzAVMddKSIqnaMrziVdd
	 bKwerVt0iATOc5R3zODSfv/yUu8LCIqr4JG7PwURyur/6VVCwRB8Y+fU7GBYSstTXjc/c
	 aAlViDT4xbLBxXhQZZUxT+t10oPW7naIbeZUBLE4uuTf/PUZzRAUxjjABwrDHDN24Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hC1VtMTO;
	arc=fail smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DC6606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 17:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hC1VtMTO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796838495; x=1828374495;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=hdZ0DEzqu62Rpjrjh2E4I6PWBFcZclKvEknu45gcduk=;
  b=hC1VtMTOPoxsXA1hkORD5/7T5AFbgjgGDxwf0k28w+J8GMGon4u7fB2E
   7MS/wN0Eo+KzVKxMiQhbZ1MmsI7SBhz6j+g+LyFDQGjjbhhIkujPDxxXK
   9/euvgE1iNEuFJ4IB06SHBckzxq/AJBh6n497W+MdhMhALBdUQwWjRizX
   N1IFw/by41gY0U0oF7tHWBf0qQnn3slZfA6bt0NIttWX9FGftss0uE67K
   Q/TGgt7kW/OHQED/X6NQAxBAAh/P/Cor+Mr90cSk+MA2m6rUUDdo5x/TY
   CBIaONlVjXMv9EE8wrMnm2UfyAH3gjxAfhhF2K2PO8E78PA6YVHOTJ66/
   A==;
X-CSE-ConnectionGUID: i0WXbvmMQU+ms6hJNE0BPA==
X-CSE-MsgGUID: tPKvAIh5RP2x2Hgaij5iVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="325406"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="325406"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:48:15 -0800
X-CSE-ConnectionGUID: ui/hhyrgTrOdWSpo3Ke3ow==
X-CSE-MsgGUID: Tr0phCl3Qn21Maaga/5n+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15495417"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:48:14 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:48:14 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 09:48:14 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.37) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:48:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=giEVJN1TNUinW6R/XkAn1BxtLlhhChQeRqWuo+i6fyrvzRtMxy8Vh8XsZY6EUXAvqc0zhVBwcduTU2i4gBhyP9fXHAmhaC8ZIHvVpCtX3gE4NMO6BauBIKVGz5fEdl10KsKBja2NqzxaIz4zigJ/P2gk2qz64a8/wGkXeQSb+o6ElEkff83BymJu1FTfudCxP0hnk/G8xK7hLuwmoFh0Qmc3wpq0MRoBvcnNqv1WIfIiKIzUKVG5Cr0m/T5MpdFvRl/CCfGCekXYKLjtsffarnVcJj6lvRQyzSVxUtjavz1Wi7CF+pdXy/o91UHZqfKIsWvKGA364VPOEje4XMXF/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rKy8ayCku6/aK4X/f5mx4yqLFW5YM46ziyfglNySQ+8=;
 b=TLDw8T+yQ5ZTskivObQ05AZozRcaOh1+V6C8AQtuIS+Fy7IlM36RII0HFK2bbxtv/wUxys6Ixn53qlJGEXmmTdIjxmVrfv4yaDWS58IzbaYGll8ComKHSpEFMfW+MMNTeyuEinqtCmAa6EO0pBBGDFCwP8LqlUAj3ls1MUw5wccFchyW8ViTZguPXvatJeuEcuk4z1KUUxfee1NcBKiVo2IIOkChTlsG/Y+qvwOn45A2q42N2U5fgWx4YGDmfBhBfDR6iuZ/ZXCaAyouEISbqH/Uv+xil8GsNNV8VQQG0Qbbg9WAFk2MeaufqU190TKilh5UZNM71q2d7mfjmqK/PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by BL1PR11MB6001.namprd11.prod.outlook.com (2603:10b6:208:385::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:48:10 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 17:48:10 +0000
Date: Wed, 9 Dec 2026 19:48:04 +0200
From: Imre Deak <imre.deak@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 12/13] drm/i915/ddi_mgr: Handle DDI pool system
 suspend and resume
Message-ID: <axmUVFjj4m9VFxOR@ideak-desk.lan>
Reply-To: <imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-13-imre.deak@intel.com>
 <sashiko-outbox-255394@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-255394@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GVZP280CA0018.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:272::10) To IA3PR11MB9273.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|BL1PR11MB6001:EE_
X-MS-Office365-Filtering-Correlation-Id: e2cb3dc2-5d0f-43e3-8edb-08df561c96c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|11063799006|5023799004|4143699003|261009223027099003|3023799007|13003099007|18002099003|22082099003|261026121527099003|261021121427099003|56012099006|261102123227099003|261026135527099003|261022105027099003|261026140227099003|261026130827099003|261021135927099003|261022115727099003|261028144727099003|261022113327099003|261021133027099003|261022075727099003|10067099003|261021130227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: Km/R24y8KFn+FRU/TPhgMaeCv67PUhAqXyLih/AmU4W4srCjQVbBzHFPu2x8pcmzpjx0yJuzzQATKKDASA5yHTl65rr8pSYtsSKuBYmDSY1Dux/IXVTCa8DHm6hOqR9cil6OS2r8kcr++753CDRUCmbfUu+fl3+JbfldPfUgAwwHNmxrF6C26X7XBM24BIUe+Nz0NzqehSp5zjM4fJrYxao4erdfDJiJTDffWih7nIjILny/P6cVPqXAejciVGcfmPQ6Wvk6ioOd4k0byQ6uIxcu75aCi0dhLRAdLN7UO+/99KR4M4xHHZbIQi+yjsyi39Cc1ijE5SJu76NJQpwf0eYM0cMYYfqZp4oGP4EpdN/SnSND2imKD3EwWkEuW4rxNA/4VmoQjf6BYZYNR2Nwp3Noa0PQEOxKLwnP4+NbCmGF7xmtnYFAjvrsLSJ8CY+NVBPhu7ay/tP3fju+fs2xwL9eEzo437UVvTrGlhN6l8UrHlDV5gqadhU/YSiDoknbQjNrDE4omKp3NaflNg3uxqXR/rY0143y3+ZWsLHUmDTlPrr1rgR50HVC0T+3AcdYvd9FIJhmb2IYYUjDPbbUficWMQuQ0AHP158Vih00yc8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(56012099006)(261102123227099003)(261026135527099003)(261022105027099003)(261026140227099003)(261026130827099003)(261021135927099003)(261022115727099003)(261028144727099003)(261022113327099003)(261021133027099003)(261022075727099003)(10067099003)(261021130227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?mWkhYiKq3x4F1RUIFiXhEH9KkcTiVlNDHiEI8sPXyn8SPPSagwc3Qaggud?=
 =?iso-8859-1?Q?ir5uiaF9yNtPBGs/KPfQBLDs1gtMS04xL55tx1VLV0yxBi0c1crDnVIWo5?=
 =?iso-8859-1?Q?p0qNRA/SxOpaCPTx4MNw1jno3IAlgROJII0jsHeTmVt+ZdDddExb0tHmKR?=
 =?iso-8859-1?Q?kOk6SSkg+UkPLL8yGuLspfcspnNJvPo+5r1Pcsxoz3T5IR4QX6ergYkNEv?=
 =?iso-8859-1?Q?L8tuBunc/Kux3D4xNmtyZCfU9EXpGnAaQo8C04ck+GkbtM/RlqKoMeXWTx?=
 =?iso-8859-1?Q?osx6Brcqz/c4knt5MFRVgxhsPqOCFVuoit7bzB2sWCDWXI3Z+/jMaMFLbJ?=
 =?iso-8859-1?Q?Ao6kWCwo3yzHY4ReJhFQSjbNdxER2+r5UNDM/LoKaMdYufLqfeoFLvTW7o?=
 =?iso-8859-1?Q?0JYHjSyTWvnopdQxBlNV1KH9AVOf8TK7QlcnhsiZqE5hvR1QCElF2eNRwo?=
 =?iso-8859-1?Q?r5U43DdHUZcwLBrnKrIJ6I4EtVAqbYUzecc1mdjI83iVujNpvtuyVf+g4C?=
 =?iso-8859-1?Q?XogoDUd17JqLdPieQ0CXowgEZBIUjDTZAqXMPSvQKWj3t+3VNuXjjkfZBC?=
 =?iso-8859-1?Q?/Zm8EnmqIEK6YyraFPz3IXn+7kP1YyckL8H9UPL5zFAcroBuOM2fNlozd0?=
 =?iso-8859-1?Q?Np/XmiVqnevJ5nsYn0cEUDxoXHOltJsNSQOMLLFIjHYmKKCWbXweRs9BDx?=
 =?iso-8859-1?Q?ixBxjvjQorlRL7z2EXWcCUiCl4q2O2VLN2SAaLEl/wgEdHXz7m97FkiVmR?=
 =?iso-8859-1?Q?uAe8oY1T9niw0Gs2yoNJjemV1okllq92MAOvrUeFr1BVXNIxtndaiGxLK4?=
 =?iso-8859-1?Q?J2/V4wrs3FtUx3kDUpDKtphLRmb1chvam6MR6VMYdwh2LmqDFxYEL/FdSY?=
 =?iso-8859-1?Q?g/ixQQVV09OuPdSMHyGfGT/pq+FE2WM1t8hfBy09UO4JYnAle+mztJEvBD?=
 =?iso-8859-1?Q?BcG9c0fpyfRUrSB/zY+4583+qSC+hipdiwPlbiCrOng6s4lLmF+/x4w54x?=
 =?iso-8859-1?Q?IQijM1W5qBzsVImk3qWd4H9yASKOUaJz+JYSwxet54gYtgOf2jqk617crD?=
 =?iso-8859-1?Q?7BLuba1yGjZIoME3DuEpd8xSWYGWvPpzGav/Dw4PqjHUm0MnOAelqjJd8O?=
 =?iso-8859-1?Q?uZlWeqAdcSnCsk0aMeVUbG2CJu2Pf5SqBsWGdUGI40K7IDez+OKBoCQJ6o?=
 =?iso-8859-1?Q?mWA6Coea/AvZsapXYO966Y3wNu2DtXuijZqRlGsOSHXSlwHoEuiKVepdYX?=
 =?iso-8859-1?Q?zBH48tlM65uQHyTqmiJxCWhqunQEbiigyqWPewlJQ+Ki8mJLwPQ0tN8PMV?=
 =?iso-8859-1?Q?2Oyh9EYTpxtgm4F6KmLVIcSC6aNTdxVrP11v6XfdINwF9EjgLf5WbNuyy7?=
 =?iso-8859-1?Q?MZXUlk4neQ550lvTGfLPd82F0zNZ1R0OHgtNNiyK76FJd0NiIfYjnLilCT?=
 =?iso-8859-1?Q?MnCagErwGdx/h09Pp2lipCFQB2mqZK4UrnPJII5rAzW45OVaRhXMRcucc6?=
 =?iso-8859-1?Q?az8Mpiem5GhQzp1CtOjn7nsgrCNTVQD6Vxlm8ZiDAnZDjCfT9VdqOzF5SP?=
 =?iso-8859-1?Q?LIJOqET3X04KWfShm6QhzLU7uSHVntOmW3bL48ploKLN5lmhKKKGsr6pzj?=
 =?iso-8859-1?Q?5ppIgvhdVhtldYSLv313juuTJoAKCtYsAb7uqDSrvMgwVS23fk1CTKJ3Cf?=
 =?iso-8859-1?Q?sjPtG9XbhaZL0hYGwsi05+4SvaeXitWrcoMgDlykCW1+iehRc8SnkG9Ys5?=
 =?iso-8859-1?Q?Z9XoS7cgx02P+Ltdq22eUsfxgjnwDkK5V9PqWZjTHH65t3Qz1OHDJI9Sxn?=
 =?iso-8859-1?Q?pGq5JZS7Bg=3D=3D?=
X-Exchange-RoutingPolicyChecked: kM1aip/CeAkNua6THMdfhdkeW0+pW6Q1kTOfWV8gFGOragdp1Egub5gQlhPfO2Pa3/hsTePdqTZhhqY5TF4v39zQupth75nHIUOQQ9hi0UjOEkPFcDEbiboDKWdiD2Ks3CSCks1Ko7VZbay8jR46vfr9kEElVj1APUXNvQfialOncXZ26IlxwWc0eUNt61GfLUNK7lpmmcsDRzGqrwlJiEFIPlBGk1BoX982HMe7HMDp8B05AU+vxixoFowtNrk7VQAKNqDHrT4/yPxjLXDRJaB/otUJsMFq8hq3gMyrB8AEpmqaWkKPpocLuea0Wt+VeLTkZNj0bWnn7lCmsCGrzg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e2cb3dc2-5d0f-43e3-8edb-08df561c96c7
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:48:10.0523
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8JtiZPK8s9nR2BX4Lr4Jc/ltIe/gk3xtr9UGqfageCNXzT5GZsWEG8ZOXXFWMqDbJZPdtpPtSn6tgLrFZ/3G0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB6001
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 11:35:34PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] drm/i915: unavailable DDI connector aborts
>   __intel_display_driver_resume()
> - [Medium] drm/i915: stale or clobbered lane_reversal in
>   resume_ddi_resource()
> - [Medium] drm/xe/pm: direct_complete skips intel_ddi_mgr_resume() on
>   integrated GPUs
> - [Low] drm/i915: intel_ddi_mgr_resume() called directly outside display
>   code
> --
> 
> commit c61dd74e3d1a175533ff3203fabe1b253c8e30d5
> Author: Imre Deak <imre.deak@intel.com>
> 
> drm/i915/ddi_mgr: Handle DDI pool system suspend and resume
> 
> This commit adds system suspend and resume handling for the dynamic DDI
> pool, disconnecting HDMI DDC proxies on suspend and rebuilding legacy DDI
> routes, HPD sources, and encoder state on resume.
> 
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > index 5c8f985ff3a60..35924f8facfdb 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> 
> [ ... ]
> 
> > +static void resume_ddi_resource(struct intel_display *display,
> > +				struct intel_encoder *encoder,
> > +				const struct intel_ddi_route *old_route)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	struct intel_digital_port *dig_port = enc_to_dig_port(encoder);
> > +	const struct intel_ddi_route *new_route = &mgr->route[encoder->port - PORT_TC1];
> > +
> > +	encoder->devdata = intel_ddi_mgr_get_devdata_for_ddi(display, encoder->port);
> > +	dig_port->lane_reversal = intel_ddi_mgr_encoder_has_lane_reversal(encoder);
> > +
> > +	if (mgr->enabled && old_route->mode == new_route->mode &&
> > +	    old_route->phy == new_route->phy)
> > +		return;
> 
> [Severity: Medium]
> Can this set a stale dig_port->lane_reversal on a reassigned DDI, or clear
> boot-detected lane reversal after S3/S4?
> 
> intel_ddi_buf_disable() clears only DDI_BUF_CTL_ENABLE during suspend,
> leaving DDI_BUF_PORT_REVERSAL latched in DDI_BUF_CTL(port).  On s2idle
> without DC9, intel_power_domains_suspend() skips display core uninit so
> that bit survives suspend.
> 
> If configure_ddi_resources() then reassigns the disabled DDI to a legacy
> PHY whose VBT has lane_reversal cleared,
> intel_ddi_mgr_encoder_has_lane_reversal() still reads DDI_BUF_PORT_REVERSAL
> without checking DDI_BUF_CTL_ENABLE, breaking DP/HDMI link training.
> 
> Updating dig_port->lane_reversal before the unchanged-route early return
> also clobbers boot-detected lane_reversal with false after S3/S4 resets
> DDI_BUF_CTL to 0 when VBT omits the flag, even if the DDI stays on the
> same legacy PHY.

This will be fixed already according to the fix for the lane-reversal
related issue described in
https://lore.kernel.org/intel-gfx/axl9_-v7_wFF_sd7@ideak-desk.lan

> 
> [ ... ]
> 
> > +static void resume_ddi_resources(struct intel_display *display)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	struct intel_ddi_route old_route[INTEL_DDI_MGR_NUM_PORTS];
> > +	struct intel_encoder *encoder;
> > +	int err;
> > +
> > +	/* Only normal resume gets here, with HPD masked by IRQ postinstall. */
> > +	memcpy(old_route, mgr->route, sizeof(old_route));
> > +
> > +	err = configure_ddi_resources(display, old_route);
> > +	WRITE_ONCE(mgr->disabled_ddi_mask, 0);
> > +	if (err)
> > +		fallback_to_alt(mgr);
> > +	else
> > +		mgr->enabled = true;
> 
> [Severity: High]
> Does rejecting an unavailable pool connector here abort
> __intel_display_driver_resume() for all displays?
> 
> When a route changes or fallback_to_alt() runs, a previously active pool
> connector (such as HDMI) fails intel_ddi_mgr_connector_available().
> __intel_display_driver_resume() restores all pre-suspend CRTCs in one
> atomic commit, and intel_digital_connector_atomic_check() returns -ENODEV.
> 
> Because that commit fails as a whole, intel_display_driver_pm_resume() only
> logs the error and drops the duplicated state, leaving every CRTC disabled
> after resume, including unaffected outputs like an internal eDP panel or
> working DP display.
> 
> Detaching unavailable connectors (and disabling CRTCs left without
> connectors) from the duplicated state before committing would let the
> remaining displays restore.

See the initial and restore modeset related parts in
https://lore.kernel.org/intel-gfx/axl9_-v7_wFF_sd7@ideak-desk.lan

> [ ... ]
> 
> > diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
> > index 017871b9aaa2d..fb78a743fb633 100644
> > --- a/drivers/gpu/drm/i915/i915_driver.c
> > +++ b/drivers/gpu/drm/i915/i915_driver.c
> > @@ -54,6 +54,7 @@
> >  #include "display/i9xx_display_sr.h"
> >  #include "display/intel_cdclk.h"
> >  #include "display/intel_crtc.h"
> > +#include "display/intel_ddi_mgr.h"
> >  #include "display/intel_display_device.h"
> >  #include "display/intel_display_driver.h"
> >  #include "display/intel_display_power.h"
> > @@ -1243,6 +1244,12 @@ static int i915_drm_resume(struct drm_device *dev)
> >  	 */
> >  	intel_irq_resume(dev_priv);
> >  
> > +	/*
> > +	 * TODO: Move this to display code, keeping it before
> > +	 * drm_mode_config_reset().
> > +	 */
> > +	intel_ddi_mgr_resume(display, false);
> > +
> >  	if (intel_display_device_present(display))
> >  		drm_mode_config_reset(dev);
> 
> [Severity: Low]
> This isn't a bug, but calling intel_ddi_mgr_resume() directly here and in
> xe_display_pm_resume() pulls display/intel_ddi_mgr.h into core i915 code
> and duplicates the intel_ddi_mgr_resume() plus drm_mode_config_reset() pair.
> 
> Both callers already run those two calls back to back at this site, so
> wrapping them in a shared display driver helper in intel_display_driver.h
> would keep intel_ddi_mgr.h internal to display code and avoid the TODO
> without changing the resume order relative to i915_gem_resume().
> 
> > diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
> > index 795eee2537b9d..590a6617a0933 100644
> > --- a/drivers/gpu/drm/xe/display/xe_display.c
> > +++ b/drivers/gpu/drm/xe/display/xe_display.c
> > @@ -298,6 +298,12 @@ void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed)
> >  
> >  	intel_dmc_resume(display);
> >  
> > +	/*
> > +	 * TODO: Move this to display code, keeping it before
> > +	 * drm_mode_config_reset().
> > +	 */
> > +	intel_ddi_mgr_resume(display, suspend_failed);
> > +
> >  	if (intel_display_device_present(display))
> >  		drm_mode_config_reset(&xe->drm);
> 
> [Severity: Medium]
> Can PCI direct_complete skip intel_ddi_mgr_resume() on Xe integrated GPUs?
> 
> xe_pm_runtime_init() only sets DPM_FLAG_NO_DIRECT_COMPLETE for IS_DGFX(xe),
> and xe_pm_ops has no .prepare callback.  If a runtime-suspended integrated
> DISPLAY_VER >= 35 GPU enters suspend in PCI_D3hot with device_may_wakeup()
> false and no backlight child, direct_complete skips xe_pci_resume().
> 
> If firmware changes DDI assignments during suspend, the next runtime resume
> only calls intel_ddi_mgr_verify_state(), which cannot adopt reassigned DDIs
> or refresh HPD/DDC/TC/VBT routes.  Those DDIs are marked in
> mgr->disabled_ddi_mask, leaving the legacy ports disabled.

I don't think firmware can reassign a DDI already allocated to a legacy
PHY while the GPU is in D3hot. If it does and the assignment can't be
restored, the driver disables that PHY's connector on the next actual
runtime resume.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207192418.1584765-1-imre.deak@intel.com?part=12
