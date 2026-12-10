Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796879589;
	b=2Kt1udcTVCFI/n6NoZ9UxWJWaRMSZnP0YGokK+MyzNu6Q8nuwxp1VsWQ+yCEOw7nSOht
	 mXPRu/sbLKmqTI7D6hZjp5ovTDkI+scFzbxA4lTd9uaUri9MnoIECHX5IvFoObhkPw3pI
	 oXbqEB97kCW0taaY5vtNrztAy/USZlk8jBE4Yd2cVSP3Z/lO1K2hXI5g7T8NbslAJqVPQ
	 G5i0QjsnXwB8kt1EJr3HRiEomPmzN9+NIZ9UFBdXWD+ar7AS9Xc/WtAucSuip7opVhya+
	 zzQKvcq24/eJrJDxbDKOCKWyWgS/zGQkki9ALH3VD2fdRs9D+uG4jeZ4JlAUzoUMOEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879589;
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
	bh=2iHibn4lmY9IwrJVL/94ST/Sapz9feNTOkuzu9wW3pM=;
	b=GULfgz8tihDoaB/rBeTrcDpJrxgMRmj/Me+nkSE9OWVvFufJ9Ci3uo7Lb+L0Fx1EUjKz
	 Wbe3gpnSQgTHFXJeHuf76tdOGDPepqgdsQ3n2ELiIUNG0zl4Ha7ekBhQcB4Bz2eq7OmL1
	 kWY+/f1gnu+7amJYBLL9BChslT+QhyUTEdSH8FfrWkjUVxgMKLQIzRD6KH2R6U+JCtZQ6
	 y+NqF47HutGGPjtGAZMhFSTd9105vJ7IhzaUlAG4rm0TnuixOmFOcx3B4IFetZMVNnnoj
	 kVgDpMQmR9PCMxd3M2cvu3G0h58Rutvfk1lcCKdtOw2h96DUeY9Kxz+Xakmm4cIB7kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B21Wlepw;
	arc=fail smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E9F606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 05:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B21Wlepw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796879588; x=1828415588;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=2iHibn4lmY9IwrJVL/94ST/Sapz9feNTOkuzu9wW3pM=;
  b=B21WlepwuQonTUgTeL1LiAE6yvsXA9wv/s+IB8SUhu4umkB1UtJj43ZW
   jkD0wPdaTk3tOjjB9l+w32JleEsoP8ilK96FcWISEi0K7vSbPNnSa4jAf
   9hYUsaNMIwBli8T4B5CHBNYto6apBkVYvrLChnNM2K0RzZX9bAB1COgIs
   Az/rcAWJXurqEVSFniAvtXWH/vylFU4XHThfhB1fKpf2rFKvRLpcwCc2S
   m2e3AwDTFLotEj0mGXelJs1bbboDEfzKkrKMfO6lqNygzOP1i9C+Edajs
   vD9uZzYl5faJrQIpWOMBPrYMZPy9XULQdOoJOPEUssAxLNjy+AXPt6//+
   g==;
X-CSE-ConnectionGUID: YzovxHYdTtiz/bsxlZNjfQ==
X-CSE-MsgGUID: JFqMDvwVSmWCs5H/ZlQq5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5737507"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5737507"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:13:05 -0800
X-CSE-ConnectionGUID: Spwjmhn5QJq2oTZePIAQsg==
X-CSE-MsgGUID: 484iablgRESrwVELqljdew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15500224"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:13:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 21:13:04 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 21:13:04 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.24)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 21:13:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q742ac5lbayWZ8X2sLonixjgj2ab5BOmtGcksnbXF548xbov+2Ih4oEvchjg+L08C29rm6B31RWlJPUxmNOqajc6LnT3Mvv4E0ofe6a4UmWFOnxKlvt6+qcZpIUSExeAlfvBROe0S91Rv0nfuGzcm/f5/AL+69Dqg1Isw+D5+coZgx846x550wDSv2asR+n16JCJdT2KMgy3SBNFawgT6KrfcsNk3ve84vtNu1dn0A8BTi7+fZElEnZ/f1XpNggPD1kyhjnKVX3xJnuGTSMAoL0SG/dwS40Av8g7wrbh8SA7d5tqpi8qHT6Z8XnlpQ60zKHnZo2wj5J/0H8vqpTgWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eJdu/FhXjLJ/kkHD6UibSo8uS0PW/QYBSTls4HgVqQE=;
 b=OCVN9jcpJ4Uwvhwl4wKP4V+0O29UwLW1qArM9tSbozrDD1cCQm6SM7sEhlbTRPtxDKcCT9E38IDCuCuBYe1eXAtdYXC/9+D9Bw5zWwY7FjNzpRsxNaL/8vvf3a0RpKLInOx8EhJjKfn4JTVVPYTvov1UiHFM4WpW24+N0dGGCp1ucP6CrIOzduj/2mcctZGNmnWZs4hIvHVgi5eRTfafgjpojAbxc5L8ER7RsyVP9TtP0i+93DuOPQXFOX5qotkaDSJrI9KGpwu3W6M1g9rvv/GsxPaJF5qz8Z+d2Tq4CvV1KVnh79oJGwzukLG9fk8VpW3DqM4tLfSbN8soDLa0XA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SA2PR11MB5145.namprd11.prod.outlook.com (2603:10b6:806:113::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 05:12:59 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 05:12:58 +0000
Date: Wed, 9 Dec 2026 21:12:56 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Expose realtime exec queue priority to user space
Message-ID: <axo02ApE4OGBSR4Z@gsse-cloud1.jf.intel.com>
References: <20261210045107.556129-1-matthew.brost@intel.com>
 <sashiko-outbox-260219@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-260219@kernel.org>
X-ClientProxiedBy: MW4PR04CA0363.namprd04.prod.outlook.com
 (2603:10b6:303:81::8) To CO1PR11MB4787.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SA2PR11MB5145:EE_
X-MS-Office365-Filtering-Correlation-Id: 7348262a-ee49-440a-2076-08df567c416f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|4143699003|56012099006|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: zCDC8VwnYoUtDnPUL3yZ+iJra5X1i21L9CCZJ6rQg4A4924s181EgJCdsI7dRs8Q/1YB39lUJY0rbej2vYlwM5oLa4Ck+/OQUCKNctmOVvX/ZqzFzVaLeItYryMcplDy0DoE1QNkAoz6+vrjuVn4IqHuwa/YpDs8TOFf4Saa6wyF2ia+JZ9liYAwRCrZKh1dDPBeBP4Q+qNmf4i5ZhrkC2yPlPhtGZ7DtzstLWHVwJYlqJ+e6TeiEtqFmwrx1NqQUjx23D853Bd85Cn/tBQpwWpmPk1KBIB/Gw0c4RRWQEXjrNM8ZKDV036N0z/rBvK9DlY79wIMdvfmQZy8YVK8VHXHaL5LK8YEFwdjQeTwzoracZ7aUM8derf0cfXS/kbmlUfVw9wG3uH0Mme+93WY2raDmchaNEldf+DBNoxLDWCWLYZkGI/u3Y2ttoif5pVBVZ8M1u1iXyd4PsbAc5S7LBYTemW3Hnup3afr02rg8Cuc5nMEPZRdJAfk1mRpBfP8azW4gpujigoF9fzbUkxDO/nDzcdxXcD6uSW8i4JCf9jsqZU+EDOAMWNyHN9fNZ/JK0OGk/TdZUYgZS+JBZh9OO69Va9NPC4XUY1t5WGPLvU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(4143699003)(56012099006)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?tzoUcOLhGSn/KniAdqUuoJjj2lBUcS2/lLg4lOmOwgTrMla/PdbkwPp3qh?=
 =?iso-8859-1?Q?DKA9Wr8tqvGtsm5/XuiY+pvzrqb4a/rcn7xFyHPT3QHk5HVEDSFI8TB84d?=
 =?iso-8859-1?Q?lZaQRFzQDDv2DMfLo63OLypKQJuOXupVPH90h7pBiDXCtbNbxWaGEXSPcL?=
 =?iso-8859-1?Q?tIni+0bh1CjWdkvczZbTEKqfZAIEF0i5Pbb4gNVI2JS8xKv4kWmv8nuLWD?=
 =?iso-8859-1?Q?TpZHWVAb/7KP1/Ogv3DFG4Lqq6UzEu4vApgwFO6AMxOPgiOCpf8ilrmF8w?=
 =?iso-8859-1?Q?yz3l58OunKPZNPS5RzdPsK7OVuz4XOmw8vxJx0i/NjLtl5FmhfcAli5YVK?=
 =?iso-8859-1?Q?kp34n8mNopK8vSDAQiHM56SHh+oK6BCIUOY+s3nyvGpsGqDPL3LcLhcD/5?=
 =?iso-8859-1?Q?DoD61D49iOGjGPtSSXo/ufH7OfivanVjv7L28L9U8Al4oaK0nb/qPGcpAn?=
 =?iso-8859-1?Q?akLWCA51UK6e2PEVMPTPyqm5/iFuspMkjtVGJi1a8fga6G4BQeWl91IHBH?=
 =?iso-8859-1?Q?FECgMR854IamnuWtvA4OM6YgsEVJfBU9eDiUOsGPH2d+8i7XL9dyrnBm9K?=
 =?iso-8859-1?Q?a5g3Pd5pEOXhcsNs5GmuEsNpUY7CylyhKBu0j2iZeFcPYkt4YbrtX3H75x?=
 =?iso-8859-1?Q?WCRay/OxFMY371UFRovatKpIstHKeHckMbZewjlrlVeWphepy5Fl+K3cSE?=
 =?iso-8859-1?Q?jreq320tfLnYvJY+GOBZnfT7Cahnt/iKB1+pO8/AmvY8y1M7/Mlvav33sB?=
 =?iso-8859-1?Q?+Uhq4litZtTgCAXWB1zI5vs1vDgm4GWfPEQQsBc6SbK/Exm6Z0RAgJdjIQ?=
 =?iso-8859-1?Q?G/Ob74lLxHzKmbNemMFH3If1ypTsZFJF1d/8L0l/XXn/K/dotFUtbGdETp?=
 =?iso-8859-1?Q?LgGAOZE7kphjekFChjGWbDg0suRHRj9O78lun1/pyE3GNQFXznHgaCLItL?=
 =?iso-8859-1?Q?FWd7XNo5BXx+BBVj0qJQ/7yI37XUO/Mj/ahXG+/sSmMk8B2aeTdFaxC8iM?=
 =?iso-8859-1?Q?cuX5B3385L3ECBy0xSqVPwgULsmC2Unh3c0sgVn4yKHpKetogZU6KwTnJ6?=
 =?iso-8859-1?Q?JEf2UPow4BXPMti9P3vvoXWcuk11bnjOF7gGDCsk1F4qlAtYN+8v6Vc02u?=
 =?iso-8859-1?Q?pNQeYz6ZgdmVFK2YZbssuwnGPGV+7rG3q2OAlJGMmQhwzSlkRJ+erEftcc?=
 =?iso-8859-1?Q?NdddY/LgN1SCQQ0fOJ3R0vhmo0OTGgHkpZpFr4VGXE2RwTrxTqfrFf7R6f?=
 =?iso-8859-1?Q?Nrtd/zO36+HBMAwtaS3hre0E5tSaivbv8v0V/P6TvfUUXao+HfHr5tNxVF?=
 =?iso-8859-1?Q?+9OOVlwfxtsXhzH18mp+tN9J6SZbD2niG0+m2+/PrpqAfJzRNmBQWkuqfd?=
 =?iso-8859-1?Q?IohocAZIq77pZJL5chEDF052lVWlzJNlVpRH4ZKGATR4hcT2B00GTuZ9Y0?=
 =?iso-8859-1?Q?FnyvTT53PI3V+RjH/aFSfG7XHw7VSHNHmIPwqxPr8nydHcOpg8s3Mbex06?=
 =?iso-8859-1?Q?oJTbZWPzhesjCk1y7lPM1EOtN/fuK4EBSoctaT+1GgiqPjTtT9RZl6il2G?=
 =?iso-8859-1?Q?IgmnPR57TzHe63BYHkUbFsZzbjHSxMbA4bUiWMf4vrkffh7QebNumhOdvD?=
 =?iso-8859-1?Q?HHiq8JSEjEH8ZF7VN+TX+TCKxRl3TzAcvcuRU/nNbvAobPMsEvYT6e6omx?=
 =?iso-8859-1?Q?orheqfkEmMyO5Mrv2X6CahPllv6wGCTunD1Y8pxwwtyDU2NZFBCp5P7NJM?=
 =?iso-8859-1?Q?DtTE7Xc7eDSlU/Q/VL0T8/eCBzcl9ZyFYlHhhmO7ydpqSUfWjr4DtRMkPD?=
 =?iso-8859-1?Q?hqJQCR6s7MeyDhh18s9dx9SlJpd2GrY=3D?=
X-Exchange-RoutingPolicyChecked: Z1wMKRfFMviJAevOefyXp2mfzXQscRUqY7vgRLsZbNAfwKMrgJkG8Mb5dBNTjWRSQTJytTRgu7BmM7zCACV+N6MW1zbQEw5k5u8NvFbTyx4kcTJSmtnqSeFKJK5Ap0tgKTHBPUxBchNJg+k70TRoE2NV+fMw9NC1tDPlVUaVbIu9cnXR3We3h6WO63DL+U1VNqEQMg7iIJbEJdcddY1jkkMU5r8F7gBsHR0VegHN9WCCbsjpdzxcBhBSRlQfv7C6qzH2mPCtRncPs+LUZTYsfgRBLJ4jG1RnHDZFwgAiJW07eWL67OI4ZgRvauMBPEgDYFlPWGrhhr3VjZC3fLc+pg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7348262a-ee49-440a-2076-08df567c416f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:12:58.4803
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sIftMfcx1Xb+gLvR55hwrztqBCvpTKYjU+JZlbaKtbTqUYKVK45ItlwODGZp/M/cGwKXR8qDd+Nh6bmJDYaFcQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5145
X-OriginatorOrg: intel.com

On Thu, Dec 10, 2026 at 05:05:40AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/xe: GuC blitter page-fault deadlock on pre-NVL USM realtime
>   copy queues
> --
> 
> commit 43ad6c9f16d4d8f91e0574590f4b28cfe8e96b61
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Expose realtime exec queue priority to user space
> 
> This commit renames XE_EXEC_QUEUE_PRIORITY_KERNEL to
> XE_EXEC_QUEUE_PRIORITY_REALTIME and permits CAP_SYS_NICE callers to
> assign it to user exec queues.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
> > index b1a8ef66ea474..5fdf560019794 100644
> > --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> > +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> 
> [ ... ]
> 
> > @@ -784,19 +784,19 @@ struct xe_exec_queue *xe_exec_queue_lookup(struct xe_file *xef, u32 id)
> >   *
> >   * Returns the maximum priority level that can be assigned to an exec queues.
> >   *
> > - * Return: Maximum priority level (HIGH if CAP_SYS_NICE, NORMAL otherwise)
> > + * Return: Maximum priority level (REALTIME if CAP_SYS_NICE, NORMAL otherwise)
> >   */
> >  enum xe_exec_queue_priority
> >  xe_exec_queue_device_get_max_priority(struct xe_device *xe)
> >  {
> > -	return capable(CAP_SYS_NICE) ? XE_EXEC_QUEUE_PRIORITY_HIGH :
> > +	return capable(CAP_SYS_NICE) ? XE_EXEC_QUEUE_PRIORITY_REALTIME :
> >  				       XE_EXEC_QUEUE_PRIORITY_NORMAL;
> >  }
> >  
> >  static int exec_queue_set_priority(struct xe_device *xe, struct xe_exec_queue *q,
> >  				   u64 value)
> >  {
> > -	if (XE_IOCTL_DBG(xe, value > XE_EXEC_QUEUE_PRIORITY_HIGH))
> > +	if (XE_IOCTL_DBG(xe, value > XE_EXEC_QUEUE_PRIORITY_REALTIME))
> >  		return -EINVAL;
> >  
> >  	if (XE_IOCTL_DBG(xe, value > xe_exec_queue_device_get_max_priority(xe)))
> 
> [Severity: High]
> Can exposing XE_EXEC_QUEUE_PRIORITY_REALTIME to user copy queues reintroduce
> the GuC blitter page-fault deadlock on pre-NovaLake-S USM platforms?
> 
> xe_hwe_to_guc_class() only maps the reserved USM paging engine to
> GUC_PAGING_CLASS when xe_guc_has_paging_engine() is true (XE_NOVALAKE_S+
> with GuC >= 70.69.0).  On earlier USM platforms (such as LNL, BMG, PTL,
> and PVC), tile->migrate->q still shares GUC_BLITTER_CLASS with user copies.
> 
> As noted in b4eecedc75c1 ("drm/xe: Fix potential deadlock handling page
> faults"), GuC halts a class priority queue when its head cannot run.  A
> CAP_SYS_NICE user copy queue at GUC_CLIENT_PRIORITY_KMD_HIGH shares that
> queue with tile->migrate->q, so faulting copy jobs can stall fault handling.
> 
> Should XE_EXEC_QUEUE_PRIORITY_REALTIME be gated on xe_guc_has_paging_engine()
> or !xe->info.has_usm?
> 

It should be gated on copy class and xe_guc_has_paging_engine or
!!xe->info.has_usm, thus will be an odd quirk in the uAPI where copy
engines may or may not actually we allowed to use real time. I think for
expected use case we really only care about render engines but will
confirm. We may want to consider expanding our query interface to report
the max priority per engine class too if this varies.

Matt

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210045107.556129-1-matthew.brost@intel.com?part=1
