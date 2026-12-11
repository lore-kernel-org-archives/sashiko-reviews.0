Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797007866;
	b=OIQblp1km0R8UOeYCxA296CR4e+YLJ9SkTyRcPJl7KB5QrbgC3blXnqtk/PljNlLvWel
	 7NUUKl6koywCduusAAVonECS5ZZMkQg4J9Yw5TZk1wPchIsbesyvfB6WsWAPd9eUbmNOR
	 9g2lr2R85nCb7D7PuoFDBwbcop8VtlF4yl+RdFZZMcd5F8gZa41JSW+HtG8iNZRf/af3H
	 rlYcCfgqROzhi0/TAP8XL0gyx0MIlrDu2QqvSULHZT0426ARv4lUjgy8dY2d7VlHD6Hfn
	 F/74qz35Rq52f14QfXPZ9vIo/G7AC4D/ncpQfGOKLzHydQUR0tKes0tk8ISaYntFy3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007866;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=b2Sof3fCJ01LEXCZHZH21K+2M2lQnunLOoM3dqY4c5c=;
	b=hZVcFE/Wkk565vJvzmpaqwTbhipAT9+sC3tk0/8w54qnUSKD2EoXq+44lUvxXGs0qI1F
	 Zi4VUrCvlXr/811h0xmStiqQnGKJZzzj24nwueBPImK9wZMfyWKhsDbkeclc2d5M1SstG
	 u7ZGu+KpvcL5dXjnlyqwWKfND5JcKd5vhw/WBLteFUiXiFnm+IRG3ppk4/f6A+LiA8tTy
	 oizY+Nz6IubSSxqHpJIP6MsT+b+racGjBwH3D6+pkcRIkh1p4EY1zmNOKFOFAp89+yN42
	 BPjymgesB6ZdG5EpFukXF95EUwJjqr86rn21jMM7FRHbQC8nQNj9W/hbKAf6onFx4Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FiDA7UzG;
	arc=fail smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7195606A327
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 16:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7195606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FiDA7UzG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797007866; x=1828543866;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=b2Sof3fCJ01LEXCZHZH21K+2M2lQnunLOoM3dqY4c5c=;
  b=FiDA7UzGem+dRn6VyYMFRsqVet2/LNwhcLNKTfHl7D8kxlORfRFZwrEg
   X026u3X9CrIlY9c8owsF2qVbDVyBcH8gFAbWqTws4J00gWDjPkFYy2wL8
   RC2ORprNK0WvsABFRDE4h67vVuEu2r9ZeAirx1srL/OpGhR+U9A0C266d
   AAukynHst+gyD5H3TmGF3oNf0xl5xe07BF32Wyls1FOzsp0AQE5Px3kfF
   h7rKIpacXhVA5DOTH6PX496NOS5eHO+Cqe3+A/vbz5MJk2CXuV58A5Ve6
   58NTMQdFAngg3l6qofiRDn8VV/Pxqu3hyAkmQXD2TBqmBAce0WzviE/+p
   w==;
X-CSE-ConnectionGUID: +JaRXFLuQ4WgH8riXmvqqQ==
X-CSE-MsgGUID: XCBGWc2pQIKeC6YeSZeSMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6057967"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6057967"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:51:05 -0800
X-CSE-ConnectionGUID: J4hTuB/qT5+FuQjhjhrGQQ==
X-CSE-MsgGUID: VzKYrO6GTBm379Y6fBtgSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="17611967"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:51:05 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 08:51:04 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 08:51:04 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.2) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 08:51:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nU0CipWREy3i+Jo/HkzQ4BMY+wU73wLj1wOPVtXCrr0pcuYHtMGbZ0poi/ZYvAWzOyS6HiwanCWROQFNUIwwZpcSbt2XFQ0TlI1sz3s7inNQoPuB1IAD6r9o6UVdT5Dzavi+bw1lP6Rsbc2HMxtyrtSeI28oC/niRJa6CVHpVBHJwONp1eJtmv+ESle+IvV7v+uqZpu8zRCgzbdbJkFjtqoL1KGWMQcz9zOCsUX5c/O+7QSIcaQtqUD6Ai/MIR68QfTJdvrkqLvzcMg4DmVaTQZWP99fYdQnFUAiWcZ/HQYbtErxfG1p0Y6iK5s69zxiy8qCQtamA0VqpR/S/PKNYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vSROmAFyC5T1VbAUtBWKhovoNUZyyJ0qccr5Irf2gIU=;
 b=YIpN5QwaGPkfqzrvRde6tpJBY6bd3Qx4BYErR3Wuq7iGfWvXsnLwAxgfe04ghtwH3/le5jW/3K+VZkAecaJnJgWqpDPHcMbFv+eAu8bCFjUUKP2yGEoAAZlpH8d4qauXUJh4PdH6xNz5KQYbcqoMnIJMNpYS23kAXo6ve4uuu4Nr4uc94Yh62c4vx7pg88fPU6eDnoxSiYiVlB1XdgEfUwUq0aSnUHRehSpFRCxcgqnMcjCJ7T7JCcpO3JidvG5f/8uRqTAGeP8qkR4e0Gs/Eumx+rKk0tS5MLAV4AkVWXfs20t8rEZ8wGOD397lkPvRKrZV0mPvlhz7AI3g6pc6vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH7PR11MB7097.namprd11.prod.outlook.com (2603:10b6:510:20c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:51:01 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 16:51:00 +0000
Date: Fri, 11 Dec 2026 08:50:58 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: Sanjay Yadav <sanjay.kumar.yadav@intel.com>,
	<intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2] drm/xe/vm: Hold a device reference until VM teardown
 completes
Message-ID: <axwp8heqfElHhMuB@gsse-cloud1.jf.intel.com>
References: <20261123081438.3640008-2-sanjay.kumar.yadav@intel.com>
 <sashiko-outbox-228904@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-228904@kernel.org>
X-ClientProxiedBy: MW4PR03CA0343.namprd03.prod.outlook.com
 (2603:10b6:303:dc::18) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH7PR11MB7097:EE_
X-MS-Office365-Filtering-Correlation-Id: e0584339-e3f0-49af-18d4-08df57a6ef91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|22082099003|10067099003|18002099003|261009221227099003|56012099006|261021121427099003|261028144727099003|261009223027099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: JKZkS6j73Ko6qaBfsqso5i0SkrHACvSJ1RvEkCq66xqsH+3b/KNp/DAENqsvSPcx5/+Jhx5SbZzGoebTWz1j+aldMDXmyGX1izWkMjaQNT/icVzc3QL4EdZJJE2fWugCmscS0/dmPQhTegdhJcb87uFKlTy2xODQWfujAzyLZNs6kvoK9ctSku+FVXUWjYWXA8Xts4dGGct0DcDZT/vIzzR5H17EpCf2ngCR8O7HcVznDSKFFIHf7l0C6aZPXdnhiDFQ+KfgzjbxEzPsWfD/OyIKCWTi8fFlY9R3RiPOTn5eGSLSzYxnWdGf8clZVUQNhnwK1iAmEKKn+g6oNILPeYy5BwXQjK24jquKGVTEhsirD530RDqpIjLJieDUMVD+pQy02Whd1+6hbumHrqC9BKYQoApuR/TSpARNfnCjOzqBWivH7xmaS4XZ/NsJifoKWEPS1VO48IVZWoHMsPVyxfdUMsRJaNW13jSkZ6UBW3MGPwuXRYbmyJHO8/mTW+c5g3xRmZYED20ac2EB5++EdBNTnF/T6LgWAEwTQTmaVy+LMLxqy7jttYSe6mUs6L5JLBhrVlvhZtK6+ZCaGcXNphQE09cc8VTXltBXT7Qgkh0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(10067099003)(18002099003)(261009221227099003)(56012099006)(261021121427099003)(261028144727099003)(261009223027099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?zTOyg+brLBLCBFmgLS+OccBMZrEIcYzMNlVySW00EUuQKo5HVlQX7h10Wa?=
 =?iso-8859-1?Q?d433BJtZ8Kh20lsZgvqpMGW5MHDHDXdyhxqqaN+aWwSR21s7XYnwLfHdAu?=
 =?iso-8859-1?Q?yFu0CrLk4zou9diJj5jKs9TvPOmqlxA6N4SoxZ3jfOBTCUd7I4xPU6C8go?=
 =?iso-8859-1?Q?aoluLeI/c+E3tkb57VZgUB7r30/KdSznTwi556o4BRxpxHs/TWzk8VmK5B?=
 =?iso-8859-1?Q?ibMFfzlMwYOn0JrRVsEnXaggmboN2ADfpkAzRBYMw3L7He9hhpr00QxrMN?=
 =?iso-8859-1?Q?ZoBFPoedg3wD6kq8iB/GTb/CszNHlNJsRJ/QhSk2RzmxloQV6Pr6CKycTX?=
 =?iso-8859-1?Q?N/7EHmyMmDro7uRFjoFqMzarcYXJU7YRdJLqYKU58JO/p/vNHR9123BbQL?=
 =?iso-8859-1?Q?CZbOf70OS0xMneLxUMoPw5lwe9hDTAfsOjeAqFd+VG7FCVmehLNxng/1Cj?=
 =?iso-8859-1?Q?M4dWTluT1U0aY8WrBlMDUGzpMShTmGMZt1urVSg/DQZ37QFa6saFBlkpSH?=
 =?iso-8859-1?Q?QiamijIFydHGWUMlHnrCveUYlwJg1QZOiquj8XfaIcja1Y5F5NF7lgU4Tv?=
 =?iso-8859-1?Q?7grOXc2nyPcezG/FnxnlhfrfxSdZDeFcRAUEVYkLoYloRYQpWU6J9bLGyp?=
 =?iso-8859-1?Q?R3gKPcRu2/jUu/KtryfEysxPjYk2T3SxDNEnOcalq2Mb9TdREjHgh9B+1q?=
 =?iso-8859-1?Q?iqZd3J2pkcywTNN+i6Fpu4c+NvKpUMIL6dykMNX/D4LIRAb926wCWsVazw?=
 =?iso-8859-1?Q?52SiFIFrkA6FltJ4MrSNWCtNJTmwkr/AqgtjwGkbIUnRIqaagWrFKfm8QQ?=
 =?iso-8859-1?Q?ZqZVx9FBOEqa8lcCTEb7wjMIOuXvWU4dJmT9pcoJFrKpcDAvDILUgilwUy?=
 =?iso-8859-1?Q?F1E0FulxF7DG4GG0NPfi5TBILyzoCw9R/1BHMkm20eUjMu9UplWdenP0Ks?=
 =?iso-8859-1?Q?FZGD0OLy2oiBbBS0gpKnbEaI3ZXKlcYA3q3wa0E0NIp8ZBMklRIxnrQj34?=
 =?iso-8859-1?Q?tikpmdN7jRs/wCWnCWP0cKlS9RnF96AJQmzV4xbafT0vJx7as1vVIi9FmG?=
 =?iso-8859-1?Q?4ozUagLaxPcYO7Ove+uhT1KgOIJzAtykawEdiqNMAKhy0pWu6NGvIno23S?=
 =?iso-8859-1?Q?f8Q6TOV0jTCpY5VCzJepXXLR9i00WNUSSCaGxOsw/xvVMX8RT3wIaaVBfQ?=
 =?iso-8859-1?Q?mGI28m0nz+rc8Og0vM6ra6Ca3LalkrLrt/Qv/XKTsdfZk2F88BdUFLcZp6?=
 =?iso-8859-1?Q?RR7059/Dj9eYI48g5/Zld8lHgP8YtqNwW6nDqggjDdmJqrwCpFhBsGEvuq?=
 =?iso-8859-1?Q?2xFjc3enLUMlx9nhrz4iQZzl3pBL2Lu9XQRPlP1umwoDI8D0sQ8ALkvmb9?=
 =?iso-8859-1?Q?4pmel7Evuh9Zgp8DX2j+VX7S0HfitDxKqMiT0yqvr6iPrlUyMbKWeE8j5O?=
 =?iso-8859-1?Q?qDkaAdn73ZdY0OFF5RaOn0AsN9t45iynxGn7YwlUUH7ngGCoA8/tt3cHVA?=
 =?iso-8859-1?Q?93fK7uL5Bg8uk5sMUau4LK11WxaFdD7B0HTLKXL/aDX5MmQj5+g1Bza1f+?=
 =?iso-8859-1?Q?zY6cEhfnlhNLmocHhZBOP+UKm4HTM9g2EZJTGnG9cigMbAMyaVmLDNzPrc?=
 =?iso-8859-1?Q?vA4X3NZZzq02+ZirFIgpknISey8bMmayzScMvCo6gtrrmAMwUzrlHcKZig?=
 =?iso-8859-1?Q?W8DAJkEuOWyJvggB3u7l5De3G05N0ajX439Qfe3iXtQYIefvXHWnHL5W5s?=
 =?iso-8859-1?Q?iFoEwJKN7NHM2gdRvl35C1f+wUDPEgbnHbGASi+GwI7a3xE7wB/nZb6bgn?=
 =?iso-8859-1?Q?pd6slMee6w=3D=3D?=
X-Exchange-RoutingPolicyChecked: YoeqBBE155+BIkJMY4+6EVIqEa8KpgrQEgHC2VkuOrdkobAw2mJGvZIEPVPIlcTKt0wyBqrkAIS8pzcvszz9VLBnpdaJth5FTYPn3DyMEH6mxWvboMXHIkeqMF6TA9C/gvtZktRTjzGSuX0UKxfR3weV3LCEoYsXLtxlI5xxVYN2vk2MyZXu9cweVkc6n06VSomAuwflH5aUinSSQ1amasOLgxPQuFvrTuJ6zwIdrlgio8P1qYC065imDAmpgpgcH+sn7jFqipH5bv0ArJTdelIrOyWsQ5fJkMy1fSkIocJOmVzGe3rGD45Bo5AzBSUmcENjg+R+qcEdoDikHorwow==
X-MS-Exchange-CrossTenant-Network-Message-Id: e0584339-e3f0-49af-18d4-08df57a6ef91
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:51:00.6986
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +mlXypm9vCKestnjvEXFOoNx4vsDANWjukOxoIhUxB8XmwFF+zbMyx7G4tcbtsuLjy/Xel/ZzHtW+keoTiCwbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7097
X-OriginatorOrg: intel.com

On Mon, Nov 23, 2026 at 08:35:11AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe/vm: race in xe_vm_free() still lets drm_gpuvm_free()
>   drop last dev ref
> --
> 
> commit 80967a1a111f8536a1b5834e96436f633bdd34db
> Author: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> 
> drm/xe/vm: Hold a device reference until VM teardown completes
> 
> This commit takes a drm_device reference in xe_vm_free(), queues
> vm->destroy_work on xe_destroy_wq, and drops the device reference at the end
> of vm_destroy_work_func().
> 
> > diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> > index dd855876f571c..bd589b1268eb9 100644
> > --- a/drivers/gpu/drm/xe/xe_vm.c
> > +++ b/drivers/gpu/drm/xe/xe_vm.c
> > @@ -2109,6 +2109,9 @@ static void vm_destroy_work_func(struct work_struct *w)
> >  		xe_file_put(vm->xef);
> >  
> >  	kfree(vm);
> > +
> > +	/* Pairs with xe_vm_free(), may run device teardown. */
> > +	drm_dev_put(&xe->drm);
> >  }
> >  
> >  static void xe_vm_free(struct drm_gpuvm *gpuvm)
> > @@ -2116,11 +2119,12 @@ static void xe_vm_free(struct drm_gpuvm *gpuvm)
> >  	struct xe_vm *vm = container_of(gpuvm, struct xe_vm, gpuvm);
> >  
> >  	/*
> > -	 * To destroy the VM we need to be able to sleep.
> > -	 * drm_gpuvm keeps at least one device reference at this
> > -	 * point so xe->destroy_wq must still be alive.
> > +	 * Destroy needs to sleep. Hold a device ref until it is done so a VM
> > +	 * put can't drop the last one, and use xe_destroy_wq since
> > +	 * xe->destroy_wq goes away with the device.
> >  	 */
> > -	queue_work(vm->xe->destroy_wq, &vm->destroy_work);
> > +	drm_dev_get(&vm->xe->drm);
> > +	xe_destroy_wq_queue(&vm->destroy_work);
> >  }
> 
> [Severity: Medium]
> Can drm_gpuvm_free() still drop the last drm_device reference in the
> xe_vm_put() caller's context if vm_destroy_work_func() finishes first?
> 
> drm_gpuvm_free() drops its own drm_device reference after
> gpuvm->ops->vm_free() returns:
> 
> drivers/gpu/drm/drm_gpuvm.c:drm_gpuvm_free() {
>     ...
> 	gpuvm->ops->vm_free(gpuvm);
> 	drm_dev_put(drm);
> }
> 
> Because xe_destroy_wq is unbound, a worker on another CPU can run
> vm_destroy_work_func() to completion before the caller executes that trailing
> drm_dev_put():
> 
> CPU0 (xe_bo_dev_work_func)        CPU1 (xe_destroy_wq)
> drm_gpuvm_free()
>   xe_vm_free()
>     drm_dev_get(&vm->xe->drm)
>     xe_destroy_wq_queue(...)
>                                   vm_destroy_work_func()
>                                     ...
>                                     kfree(vm)
>                                     drm_dev_put(&xe->drm)
>   drm_dev_put(drm)
>     ...
>       xe_bo_dev_fini()
>         flush_work(&bo_dev->async_free)
>           <-- recursive flush deadlock
> 

This sceneraio is possible. I think real fix is push async put down into
gpuvm - e.g., a driver can provide a workqueue to gpuvm, if provided
drm_gpuvm_free is called from a work item.

Matt

> When the dying VM holds the last device reference, CPU1 drops the refcount
> from 2 to 1 and CPU0 drops it from 1 to 0, running device teardown
> synchronously in the caller (deadlocking in xe_bo_dev_fini() or freeing
> xe_device underneath xe_ttm_bo_destroy()).
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261123081438.3640008-2-sanjay.kumar.yadav@intel.com?part=1
