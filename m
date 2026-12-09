Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796837386;
	b=IGd/KG+tBkbqZs3yYIaD3FTKbt0BZ6tYKVKek1dPiHEubgiviLeT9IXE0jkOsJ2939yu
	 3CL/+ulmSpxu6oDxWOEVR/XVOzvO7HOQRvXmRUz+WKLUII+CXx9bIcdvUiD6S4dJ/YlRR
	 1MAZX+yBL190XxYLUT0zvpiHMoN+koXOQSVlzc1b4SWs/BoEFul0mjA68wngrdlwxnGf9
	 bZ/1atMoKYiJFjPQiXHVRy2ZXeO6IapQ7JYHcTILH0bkcJT9JD/KA6/Cc/0OI8+ljmk2X
	 wEeomn/zNkcUULF8mavH1+OaaO9g+e25+Jcq3sCHjHQFahOrzxY4eNCRIQ9AhEZTzlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837386;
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
	bh=rJYXY4AnkEPNwUG5E+XN0Nl3Z/HbrynVloB8BkQvq/Q=;
	b=1zFXanB7JvPEMDIaCEM33grq5wOILePA/BTwUe8+CY+k7oxu8K9ddDmS3N0hTOQ2vjpP
	 J3zQOUdymYcViKreP0zNI/HPOj2XxeExNTNw/v0qY+I8f+sQC8J02nt6T6IX9Di5LlA6R
	 IIIodv0evkc/z64fUW8DZtxY745M6DeiF6NtXfsKPt1FV/VWKNpgotAtwm9L8HU1Ibbk8
	 4uJ74a3q2UO4BaINFSz2Zbl9H/4/TsmZoNhYRNPAjnhOcQt3FoMBgXBxNo7F+VwgbabmQ
	 qmMFXFM5670x7xkNCKYYHEhWOdiPOO8qXHRa7lusnlPWAx2vypod7RQFqdFt/44b3iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ieHPJKBF;
	arc=fail smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E55606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 17:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ieHPJKBF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796837386; x=1828373386;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=rJYXY4AnkEPNwUG5E+XN0Nl3Z/HbrynVloB8BkQvq/Q=;
  b=ieHPJKBFiFCrkEUYbo9z7UT2iUrauqm9oulJHTOOdk1ePr2KS8UPwGsz
   TUyHy0TxFRU+SmqUpdGjQkKNkVZE/+WNWS70Xg8OBt8QBqJXehpleFkd3
   iciRcwWBaBsWbppT1Kp53Q0NJprKjGR4n3NSruk+FOWTPCxqoYf5ofKXK
   MIUGvjQ9ABRKK6j1x2uLo1eFSu561OKl7sdRF5vzQnX/MakjSvUOCg1sM
   5Y23SekD7prB2b9tM9elRFdwfKG4r7RJfQ3QQNOZTP96FROmBeZQCS8OJ
   AKD30Kl0vHyD98OfzotPshqzqHNDRHri09OMiiqSKPHDguvjuRwKb5nk5
   g==;
X-CSE-ConnectionGUID: kDkJQmpFSEKvd8bNQvSCTA==
X-CSE-MsgGUID: byMDo5mtRiWbcFZryS5djA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5827617"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5827617"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:29:43 -0800
X-CSE-ConnectionGUID: ajoQ5NyCRJ+Otzghp+VCEg==
X-CSE-MsgGUID: gnDSz1zVRimtWD4GBh35Lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15741390"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 09:29:42 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:29:41 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 09:29:41 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.49) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:29:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bK30cflxU7nxtQy+q8kEoTFQylylI2NmPw1RlBWwn3D7HKAA2NCBKeHMJgqDrpoA42ZY9nj80Mwrp/N0PnZOCdhP3t6x0mpjC1MKmYVw+PXd64D92/wehwwYUMy9hkFEMNmlpAOMy4WtsYBO89eMJ1iEx2CRCbetElCjupW3b67k9mH1VVbFhmSFJ63ZZM8edyOtz6sV0zoeSX1LaiVwzA82S5Jflesg8xeWGrCqY+KyoC5TVDSLnr5cOWjkcKLcWRG/krBbQPkCIyGm3y2FqhOvfJbSHCi09lMGlQ0XuGj6+O2ffShL0utBGzXSNV6uhnthFkxtj11ElSxEzezZIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qo9f0ShgwjBYzuen5ZzeHelGP8dLpz2ANx3vjTzSpdU=;
 b=IJToQ3Qz8kLZjvqvWgEcolcXpP7vw6B5nkzVYZyfMhiEr2K2AIs8ogmfRb+o2/1uII3TuYsgzy6kgJ/KV62meGX4Vhau7CZCtCFkwsdMg8RESlAROHLbmeQsIQc3i3i0wLBXknxJlgt47rWenV7lIrjYsQKm7jaEzM6CyqF9TciRpbMWUrqomHsSQQqxhAcJDrNdc3XCHgtZU1AxPgTO+s8i+7g76xckMjudJGM39rUOYsC5NLI9Lho8Ol0hTKqqHe3sbuUgWkOA7jMZO3mBcUNmIHZrBV+PO29uP/N9gBuabnLnsKx3pgaH4wwxAvDKUjbYt2ETaUm0oCywR+bP+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by SA1PR11MB8475.namprd11.prod.outlook.com (2603:10b6:806:3a3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:29:25 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 17:29:25 +0000
Date: Wed, 9 Dec 2026 19:29:19 +0200
From: Imre Deak <imre.deak@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 11/13] drm/i915/ddi_mgr: Verify and restore DDI
 allocations after runtime resume
Message-ID: <axmP73D-CFcYK-Rn@ideak-desk.lan>
Reply-To: <imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-12-imre.deak@intel.com>
 <sashiko-outbox-255361@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-255361@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV2PEPF00048127.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::1ea) To IA3PR11MB9273.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|SA1PR11MB8475:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c326166-dffa-4460-67b5-08df5619f880
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261009221227099003|261022075727099003|261026140227099003|261009223027099003|261022105027099003|261102123227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: pPbTubAgMTfy5oWn1Bc3lIJ9ud+p8g8LuFG8kMRA/VvUyHjfjB3zmjaXM/0/nNn7r377RyfjourqHhgPRdylLlvWYH5j/iEoST76Bmnclx7l8gP+1vXNP8R0OzKIP0CoTUv7/YU2PbkVie8U/y8HsmdTFts2IHFVrncgYeuUDJfRf0YOqxsNa/MGQblJJgp28kYI/1CbP3+uMRXUmYgcOJJHthwrWUG3EW36vJfhaF6GhxFSGmSONXrnsodfO1IKCq2yvQ2US+ptzC/7OZAgHreJEnoLC49S6LAJzCTqK7KylpFa6XHXNROW/rkjwYCPcYaRN3MYAMXriqOSGqAG5K/LJBFDjiI6mDRyVDdd0hWC8Yfsmh5ogriiMETwZzQKpJur/5mwjoJ6nEasi67zRJcI9jWasQAEfKrKcKVskENsgmm94z1HJi9Gio66Zs9EANHcHLBmC9ZlYZt/kK3pqc/iiZRG6gJPaM36Yt94G5/ORy6Zuielk1uNYMRz3bFEMw1E0M44EuUnAI/C0pRSxQWcwUXYI7kXu6JXkFIB5ryC1kSyDrauaa4bzAtdAX+8lcb+sNM/sXb9iofm2XHJPbwn/6TVe4u0aNF/+FqeC7I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261009221227099003)(261022075727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261102123227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?OVxb6diI5ynrFrsVU3LhEVnNLOP6Gtx2kAkdVMIM09j0KYC7klnTOBBu2Y?=
 =?iso-8859-1?Q?PKftL+5LZuxfn9s7PRKDTytsgPaSK1lcbwJfwaHlPpGH2XXMS4ziGyJf7b?=
 =?iso-8859-1?Q?lvADoEffwTlasNGtUfIj+imgDet9yGjbdtL/jT1Oig8O9t2TgTMFXm/Lod?=
 =?iso-8859-1?Q?S5+KR4apVpC3CrnyujmRyecLNr4cXpjGCYdikYo9cJ8Ur5C2NrvzHArApy?=
 =?iso-8859-1?Q?6/nBF1/71ktwwcARbQuj+APm9PDwp+vb/tlnJ8zOIaLukswBWUhJIX4Lnz?=
 =?iso-8859-1?Q?yN8Sf/lBxvT8fmXQUlIHGAaq2Q5XGXPiN87bfniSYhGKlgUF5y2ar+d0Rx?=
 =?iso-8859-1?Q?Xo3NClpRoKuIM89YC6S5XCVkdA+/Z974tUoR2B9gzajCz9lmo/d0OIE+EH?=
 =?iso-8859-1?Q?nJoO+OVqmJxlVJacjTR5+HjuvkhperxhqTsn7h/QU5rX/gfXI3wPFCMpfL?=
 =?iso-8859-1?Q?XrAnlkJEFrzdeYl/SRlnxqmvRP1gIaDyPTo8hNkar2HRRimJyARFlgbrsp?=
 =?iso-8859-1?Q?ee//uUms2SzMPmKzT7pwkIlgZlZpdYvr+DdSrcArznglbNUaCc4HjtTdzl?=
 =?iso-8859-1?Q?4kV4N3uT66UtB3tbJCA28VrSwKJbF7yjWdtgtuKdsYFvH6AL8Bf28WLJdq?=
 =?iso-8859-1?Q?dNEZcel1Edpo0S+dBq2wKg60jXIJUcb2cWo9harzKfRmJEYZHpefTOBo+u?=
 =?iso-8859-1?Q?FWOY2fp04eEoLLlkvbHdTHIani7LzaevGBpICk7MwHcIW6Fh7K1oRa871Y?=
 =?iso-8859-1?Q?totEuX110z8sNMhycnN3YMHl5moVl/77fvjNMV5c3rLZpODW68tzBRy4h8?=
 =?iso-8859-1?Q?JqKAjZDMg77hIeK4J00pEg8bu2VtxiDke6uAaqhzuYGjEQWeZC7S1ruLvG?=
 =?iso-8859-1?Q?JhPn1JuCzp1XeNcdubImipk5aKs5ntGmDMkt/bHDoiBaLnWJVEB0CTDyTo?=
 =?iso-8859-1?Q?VW9gw8JJGIyXx43bk8gNPIUw6XOPtgNimqodE3GmISjpF3Q0qAosv27ihQ?=
 =?iso-8859-1?Q?L5vHBbHXkW9uigUdQHsFHS98WG0PqmRw3b/Z0CFroxsP0xFCqVvyBhEEv4?=
 =?iso-8859-1?Q?CUwUJAbj1fIJ9/ZpGQgkLTJUR8f3XB0fukJ9EO4oq6U3In0fU1iYdsczBq?=
 =?iso-8859-1?Q?6OPVIZkfLsoZzSc99IKcGSNX4m7Rqd3kbolHia2ooHK/VvPvO4nVLFQh5W?=
 =?iso-8859-1?Q?lgsnOipD1g97vXhSw6sQbDZ1d+/cIgDwhsPNSjUILYjzEwv4mzN+ydfRCy?=
 =?iso-8859-1?Q?YiZspZ6KKCVz5yE41rglynYqmMuRmYVm+rnmuO6zM6EBUr+lvcFm4eh2Pr?=
 =?iso-8859-1?Q?XEgfOW3OxjBzjK6M4b0wlvzo3uwCo7MY0A+hc9RvOAqVSFVCDqwKlF/7Gk?=
 =?iso-8859-1?Q?0Ux3kqiVzNgLGourc2qDV582JR3dmgQP8XweWSsR6uBRqUyRpLNl82Wg+j?=
 =?iso-8859-1?Q?6AVnMNETgFfqDKox5z7HjuiZ64ntvr5Nte30AuYNdKlvYQDX9ske0qyubb?=
 =?iso-8859-1?Q?oKqAbahbhx/WXG01YBWv9bm2pyBW+cVPDh6t14OCcjLKqbfR5FtAyikKUi?=
 =?iso-8859-1?Q?tDxCpN0/864M2ImaTuNjppKf78+O6RzXwC9e/56T/ZoUmem8X3XUyIRs1a?=
 =?iso-8859-1?Q?P8h+HVM0KBTqttRx/GZx5C8rueUsds3fc4yXSQx1vAjMA5vVA1FLdWtY77?=
 =?iso-8859-1?Q?u1M1EcM/QbtAY47ihAlpq/cnlH7dPAsS+2lEhCffHt/cPWLtgYzNRoq/Lm?=
 =?iso-8859-1?Q?DmBvxqwNCAU5zAfkcibZW+GLWNaiZCiys9qjz8jtdoOVb9IwwHdk7O9Yru?=
 =?iso-8859-1?Q?lh8qOPlh4A=3D=3D?=
X-Exchange-RoutingPolicyChecked: AoV7h9W6tvkh6TqturwZrbVKQXFTEOjdTCtMits8hoMw5PsLJyKJ/rRe6lTgJrbVAuEKSnHir33fdS/cZX7kAprBvjanLzXl/1Qz8j0mfEd79D2cwI+PyZsclXFzNtOBRTGjYYqHUOct66sVdHKeAlyI66Q6GAMS5fmzttegWY6CkXAQcBTzvOqQENiVY7cEGgkrBXrsjTWsvDI6cB1vIaKoQsEe+7czVTv8vIEDou1njRWaxriRQbNFrrCtP2TpI7XOQQf6xAoyYyRUv4s3DujJdB8NVfNjC9LUeBZvyu0z/f1BjIp4yN+JLe0IaWz2kPe+k9TQbhr2C6LCWAqeBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c326166-dffa-4460-67b5-08df5619f880
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:29:25.5879
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YrCZugM6sQjt8x9ft918wzv+cOcIxdIv/E+JVxHmXjZ/KWwIznSCrtcBRyActIx0Nd9Wd+JN+jgsEwpX/943sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8475
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 11:11:09PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/i915/ddi_mgr: intel_ddi_mgr_verify_state() fails open on
>   iom_lock() error
> - [Low] drm/i915/ddi_mgr: intel_dp_aux_transfer() skips resume on stale
>   disabled DDI

Will fix the above two, see below.

> - [Low] drm/xe/display: direct intel_ddi_mgr_verify_state() call in
>   xe_display.c
> --
> 
> commit f1c4333cfe1a6e411a432e03b580ce80db9c8da7
> Author: Imre Deak <imre.deak@intel.com>
> 
> drm/i915/ddi_mgr: Verify and restore DDI allocations after runtime resume
> 
> This commit verifies and restores legacy DDI allocations in
> IOM_DP_RESOURCE_MNG after runtime resume and Xe D3cold resume, tracking
> unrestorable DDIs in disabled_ddi_mask and rejecting AUX transfers, TC
> operations, and active atomic commits on them.
> 
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > index 3792ca9394f2e..5c8f985ff3a60 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> 
> [ ... ]
> 
> > @@ -225,6 +234,11 @@ intel_ddi_mgr_get_devdata_for_ddi(struct intel_display *display, enum port ddi)
> >  
> >  bool intel_ddi_mgr_aux_available(struct intel_encoder *encoder)
> >  {
> > +	struct intel_display *display = to_intel_display(encoder);
> > +
> > +	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
> > +		return false;
> > +
> >  	return !intel_ddi_mgr_is_legacy_pool_encoder(encoder) ||
> >  		intel_bios_encoder_supports_dp(encoder->devdata);
> >  }
> 
> [Severity: Low]
> Can this check prevent direct DP AUX transfers from waking the device to
> restore a freed legacy DDI?
> 
> intel_dp_aux_transfer() calls intel_ddi_mgr_aux_available() and returns
> -ENXIO before intel_dp_aux_xfer() acquires runtime PM.  If firmware freed a
> previously disabled legacy DDI while the device was runtime suspended, a
> direct AUX access such as /dev/drm_dp_aux* sees the stale disabled_ddi_mask
> and fails without resuming to run intel_ddi_mgr_verify_state().
> 
> Once intel_dp_aux_xfer() wakes and locks the port,
> intel_digital_port_connected_locked() -> intel_tc_port_connected() already
> checks intel_ddi_mgr_is_ddi_disabled() and aborts if the DDI is still
> unavailable.

Yes, making an access via /dev/drm_dp_aux* recover a port if possible
makes sense, will fix the above by moving the
intel_ddi_mgr_aux_available() check to intel_dp_aux_xfer(), after
getting a runtime PM ref.

> 
> [ ... ]
> 
> > +void intel_ddi_mgr_verify_state(struct intel_display *display)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	u8 old_disabled_ddi_mask, disabled_ddi_mask;
> > +	u32 resources;
> > +	int err;
> > +
> > +	if (!intel_ddi_mgr_is_enabled(mgr))
> > +		return;
> > +
> > +	old_disabled_ddi_mask = READ_ONCE(mgr->disabled_ddi_mask);
> > +
> > +	err = iom_lock(display);
> > +	if (err)
> > +		return;
> > +
> > +	resources = intel_de_read(display, IOM_DP_RESOURCE_MNG);
> > +	verify_ddi_counts(display, resources);
> > +
> > +	err = verify_ddi_pool(display, resource_to_pool_ddi_mask(resources));
> > +	if (err)
> > +		goto out;
> > +
> > +	if (!legacy_ddi_mismatch_mask(mgr, resources))
> > +		goto out;
> > +
> > +	drm_dbg_kms(display->drm,
> > +		    "DDIMGR: Legacy DDI allocations changed during runtime suspend: 0x%08x\n",
> > +		    resources);
> > +
> > +	resources = restore_legacy_allocations(display, resources);
> > +
> > +out:
> > +	iom_unlock(display);
> > +
> > +	disabled_ddi_mask = legacy_ddi_mismatch_mask(mgr, resources);
> > +	if (disabled_ddi_mask == old_disabled_ddi_mask)
> > +		return;
> > +
> > +	WRITE_ONCE(mgr->disabled_ddi_mask, disabled_ddi_mask);
> > +	drm_dbg_kms(display->drm, "DDIMGR: Disabled DDIs: 0x%02x -> 0x%02x\n",
> > +		    old_disabled_ddi_mask, disabled_ddi_mask);
> > +}
> 
> [Severity: Medium]
> Does returning early on iom_lock() failure fail open and leave
> mgr->disabled_ddi_mask stale?
> 
> If iom_lock() times out during runtime or Xe D3cold resume while
> disabled_ddi_mask was 0, the driver continues treating unverified legacy
> DDIs as owned by display.  Paths such as xe_display_disable_d3cold() ->
> drm_mode_config_reset() -> xelpdp_tc_phy_get_hw_state() or later
> xelpdp_tc_phy_connect() can then operate on DDIs that firmware cleared or
> reassigned while suspended.
> 
> Unlike verify_ddi_pool() failure, which still updates disabled_ddi_mask,
> iom_lock() failure bypasses it.  Failing closed by marking all recorded
> legacy DDIs disabled (for example with legacy_ddi_mismatch_mask(mgr, 0))
> until a later resume verifies them would keep those DDIs guarded.

Yes, makes sense to handle the lock failure, but by still reading
IOM_DP_RESOURCE_MNG and disabling only those legacy DDIs that aren't
assigned to the expected PHY. I'll skip restoring assignments since that
requires the lock. Will fix this.

> [ ... ]
> 
> > diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
> > index 0f35105b7d29c..795eee2537b9d 100644
> > --- a/drivers/gpu/drm/xe/display/xe_display.c
> > +++ b/drivers/gpu/drm/xe/display/xe_display.c
> > @@ -13,6 +13,7 @@
> >  #include <drm/intel/display_member.h>
> >  #include <drm/intel/display_parent_interface.h>
> >  
> > +#include "intel_ddi_mgr.h"
> >  #include "intel_display.h"
> >  #include "intel_display_core.h"
> >  #include "intel_display_device.h"
> > @@ -337,6 +338,12 @@ static void xe_display_disable_d3cold(struct xe_device *xe)
> >  
> >  	intel_dmc_resume(display);
> >  
> > +	/*
> > +	 * TODO: Move this to display code, keeping it before
> > +	 * drm_mode_config_reset().
> > +	 */
> > +	intel_ddi_mgr_verify_state(display);
> > +
> >  	if (intel_display_device_present(display))
> >  		drm_mode_config_reset(&xe->drm);
> 
> [Severity: Low]
> As reported by Jani Nikula on v1 [1], should intel_ddi_mgr_verify_state()
> be kept inside shared display code instead of adding an intel_ddi_mgr.h
> dependency to xe_display.c?
> 
> Unlike i915_drm_resume(), which interleaves i915_gem_resume() between
> drm_mode_config_reset() and intel_display_driver_init_hw(),
> xe_display_disable_d3cold() runs as a single display block in
> xe_pm_runtime_resume() with no interleaved GEM or GT calls, and i915 has no
> D3cold runtime resume path.  Moving this sequence (or a D3cold runtime
> resume helper alongside intel_display_driver_pm_runtime_resume()) into
> intel_display_driver.c avoids exposing intel_ddi_mgr.h to xe without
> changing GEM call ordering.

I think the corresponding xe and i915 resume code should be still
refactored together. I explained in the v1 discussion why I consider
resume refactoring out of scope for this patchset:

https://lore.kernel.org/intel-gfx/axcFrAoWJ6xNWpwv@ideak-desk.lan/
https://lore.kernel.org/intel-gfx/axcGl-NDTMSqLamR@ideak-desk.lan/
https://lore.kernel.org/intel-gfx/axcHBDFd7FdDgRSD@ideak-desk.lan/

> [1] https://lore.kernel.org/r/ba22619bb6a72f0148c62f1ce123fc5c67c37f53@intel.com
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207192418.1584765-1-imre.deak@intel.com?part=11
