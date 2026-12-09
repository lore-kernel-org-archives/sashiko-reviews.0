Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832794;
	b=lVmg1v6FGXnbO4fl3wbWsfKmXiEvhr93N+YoMqbNKDVgATi+RsnwxXOuOQzjg/Csbjnf
	 su4E/MTpZnk6qAQIOqsFDo4RvOn6WZMv5TgDZdBQ7YvL8B3OUGPEt0Kz0m/G5vEhKj2FE
	 Pl/QoumhbFB/LIoQRYwkzOfkv9I+rGYDpIwVbm53Ij/NuXAX1Il9QVEa+qdksPlWB6pvf
	 8pE4fqK9pVt8LTT7EQJJH1esulvaFGQS9EXX+92eFhgJNViPi/SnMPWGB7OMSu7MCO68w
	 DY0MGcdG0OICKt5IzKsH9NUg1PLdKkb2eGPuFRPlfF4f9PLInN/0iyYfAH1fuGlhrpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832794;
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
	bh=ThTrDqxvO4tRVE0HTTPy8rHZgxBD7mCf6T4y9ca3sbA=;
	b=TCXHrPocdCYiBEzBh2XLWht2O/TiK31PxTsaqfpKhhE5lcLf0HTUqR1H4hsEnZr+CikI
	 zVDgQMqbrmWO1pMXWZ1i2IhWQYXMtvb6NrbV6N+DsXQNwajhqEjDmK2DPIhTOlU43jzjW
	 /XGahmz57SWCYYjeO8kepWRbXS26Qkr/lUxBjjr5AZgcnt24CDtcxgD9VkQ94wt38RR1d
	 jNmJ6wSJmLQgwpQGexjXydewuOpGKeXW8HejEt3T4OX7F+wZVwnQAsI8aAdqxVoPjJlEb
	 sv8jrvM5e14GAzjtY+XbTEe7UO4ciETU0QDI3mGwPr6eDzvncatSvHV6ndAbEGxf35w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Jt+29/7g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43BE606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 16:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E43BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jt+29/7g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796832793; x=1828368793;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=ThTrDqxvO4tRVE0HTTPy8rHZgxBD7mCf6T4y9ca3sbA=;
  b=Jt+29/7g5UuYvgYyJaPjhKz5sRiWNIWRyz/1s5g3iBr33LuOjjJZgDqZ
   nNKNyq3/LNSq0HOE+mZS/SbxIv5L/8TrovoQPYZpNG6OxGOVhUPjAmRn+
   eDLNKMUptFzX2/7Eo93ZnJMcbYy+qeL0mB0kzu3bazIEviU+2Tux0i+Lv
   D1vzLsjqDaNrTqbhOkUCqx4pL59pPUZj3Cn8+07p2u/VLl4sjXdWixCzj
   GQiMdvm7135rCWmlWbfZiwSqbFrGyrtqE8axmdw+edamF5Om6/mUqOwJ1
   FXIBvhk/K8UCxP286nxXltvMr4X/h+xsCB7TDleaO2WrHF8N0HHEJTgQp
   Q==;
X-CSE-ConnectionGUID: DAP7TWdOS9+e/Gwk1e27BQ==
X-CSE-MsgGUID: BWJvTQsTSmK8h46U74SJXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5918622"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5918622"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:13:13 -0800
X-CSE-ConnectionGUID: h1Fjx7H2R5yNvV+tlOq1sQ==
X-CSE-MsgGUID: sVAsNuXaReehWN/ReaJWyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15318076"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:13:11 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:13:10 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 08:13:10 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.45) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:13:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XnH47KFx5iu9ynk/nRpYWZxeNWboCuAx4oKvi4xYFt8jRyidx8nbpIqYVXfr2EfCvllwGCKpB9TqvB15Y6Iz8aLxlV5VcGLT98L2yFQMzuCChPVRCePUlaGivFzydYm/RkvuOSF9d3Ez11DWuyxRfCwDZ61ZDEfsyahT8XVRxeP7gPr87wibVBse1sW2b7UwIFZSXOnVXRLmyhoyGzDyC70VEJNmymHeEpwHLCLzNoyWafQhEbefRtFChh4LMsKD3NBcTb0WPVuld7WRjO7IKV5Eo0FugknBOMgADqLe+aZXQEx2ZnwIvlCzVHSDFK54EA80xcEMUJcnvdL5ZYDhPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ThTrDqxvO4tRVE0HTTPy8rHZgxBD7mCf6T4y9ca3sbA=;
 b=icxgZJAhnKYFeKWNa/F4pvGFHhzMcTMKwMizgnk4ujZ8HFIjk5O0lic/1AmOgQhULDiSO4HnwVsr+jLE0XoGHLGxZfz8sPRXF08ciOY1ajCtwgLWytICygv/WFIKbS5v1LA4ADKW56msO/wiRK2LRzumphr/01ioFf+z4IlT7JyluCZVnUdn4+pmmuGh555HnKbolMJZ0LL/SOsg18N2XICgzClY+a+CgrNBy5D2CPH6WjDDIslcZdKWooo+RHRk7+lgq3Rsin5DZ3U7fzIbWfwE/km45rTvhBN2xPe+3ZB7KF2bm3suIGDlZkRALnq+3/wocAkgDxavkUvEYNV+FA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by SA3PR11MB8046.namprd11.prod.outlook.com (2603:10b6:806:2fb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:12:56 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 16:12:56 +0000
Date: Wed, 9 Dec 2026 18:12:47 +0200
From: Imre Deak <imre.deak@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 09/13] drm/i915/ddi_mgr: Register encoders with
 dynamic DDI support
Message-ID: <axl9_-v7_wFF_sd7@ideak-desk.lan>
Reply-To: <imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-10-imre.deak@intel.com>
 <sashiko-outbox-255313@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-255313@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV3PEPF0001DC16.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::270) To IA3PR11MB9273.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|SA3PR11MB8046:EE_
X-MS-Office365-Filtering-Correlation-Id: 09ea0bfc-e8bb-42db-04e4-08df560f4903
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|261021121427099003|10067099003|260925022911599003|56012099006|260925021311599003|260925021911599003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261021123027099003|261009223027099003|4143699003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: UI2eAu4yNnmuDKTxrqifHl9SiPM+6qnFQ0JgaZszx79lqox821pDEsoW5WTMn4S0sJdHjvylqOEjMFsBumixoPl5WRDZPaQ9r3lmFLxtctqvctmSaytQ2Kyunh3mIc2yH2layLnXKpmKdSV7fk63c7mK+PPo1UF6oher2o36RIRWEVNPveRDUsaAUhh35hp/gUO835w6ndIR+jY/WCfSwN7WwmZ0X6a5ay7Pu7a3X824ZxCtJUYbLcBllTjCUvP1seC08G8DFZplcfLphcvyIV2cOvKbHt1+t+XjgCmB+O2ZiP+e8H98GHPyaW8MDaumX0qmQ58ANo5qHddK83lptTnhNljcx/qFP+nj4tdSxJePx8AYCLNKl0MEW8Z+O1oBT3FXNb0sCm6MYMNvXIlHlvFtLlPbqY8sCnvK16lN/BsAoSYgMe9ykzT9Ki8KNjgXzz2CEB4lbDzsyfF0rH9khBGi5olVnwdqOwNkjx6pgkjhwwQWT9e5xcJf2jY58gNyA8H8nucaZPlWu5Fr/cN8SmoMwTzLIxLeMCPvU/auByBbXZwpd7XgAy/XWeqf4kHTVD0ep2pjLmb50fiQYRWcjdQtaUYm4QbW3Q97zwFuSgY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(261021121427099003)(10067099003)(260925022911599003)(56012099006)(260925021311599003)(260925021911599003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDl5RHRRUVN3SlIrRS83eXpiaTJiTTNEZmtlZWVsKzVSZDRpMDhySU1BUHNx?=
 =?utf-8?B?a1lteDl1UWc0a1J5OHU4RXJUSGhjdlFZdUtBaFJrRElSK3FvdVEzeXltMHEr?=
 =?utf-8?B?WmphSE5SRzNKSnNmQlZsWXZnRG1VZDNEK1lad0dKZExteEFyd1dwUy9mZXZo?=
 =?utf-8?B?K0NabXFUdVR3R3hqU051NXNIYTNMRk9hc0hrMFJuVTV4MDRPY1VwdjNGRkNR?=
 =?utf-8?B?Z3NiLzh1RzNIQk9uY1NFMlpJNVRIbEo1c0wvYjR6ZmNNWngvaGQ4dithR1h2?=
 =?utf-8?B?RXdMYkRsTGpvU3laYjAxa29xRzUvTnlQQlF4TEhsU2hjM3N5WEw4bEoxTnZi?=
 =?utf-8?B?bVhHeG5BVk00dTVCSDIyQnVyeG1jYU1VZ0JPNVJjOUxYeWt1eHh4VTIrcDNk?=
 =?utf-8?B?VjMrQ3R2NVh2bDN1YStROHpLUzdXdlJHZ2xwOGZVQ2NJUnJFdi8yTWpucjJK?=
 =?utf-8?B?Uzh6VmRPRmZvOGpIV1ZLMDZvVVVSS0hqZE53WEIvM3FNclNnNEUzNkRGR3ll?=
 =?utf-8?B?OEFiMGczZFZRUUVLSGJvbUI0ZEZmV1oyYXpndGsrMXoycjF5SW1RRlBGeStR?=
 =?utf-8?B?RVhITDBvMHViYlNySk1jWml1dFlySkJzeElwb21LME4yNWFIRXNzTFZvbG12?=
 =?utf-8?B?UTJCK1ZkSXhLNEZqU3hDKzNhMUJ5N3Nobnd2WGt1MkZpVGJVeU5HamdJQzUy?=
 =?utf-8?B?QXE0UDYxTjBKOWtnVHlQOHhsb0VYQmxQWnlXRlMrN2x4a0pMUkRSUE9rQ2dV?=
 =?utf-8?B?Z2ZVV3V2dGRPS3VBMVdNREhCNVZEcnR4RE94dktoRDZSOU9LMjlVenBGZVVC?=
 =?utf-8?B?Y25vZy9mQWxYUHRMdElOTThVRUEzN0pzY0Z1MThPK3hkSUFxYngrSWRySTBF?=
 =?utf-8?B?VFR6eXcrZHpncXkySVI2bWNMcFVTT0FDZHduSlVKUDliTUVWWFIvMmY2dWlQ?=
 =?utf-8?B?ZVkwZ1R1SjZUZ3B6R3lBUGFoTDRDUkVIcTRFZU1EYnlzOTNoNHltN2xSQzBW?=
 =?utf-8?B?OUYydlFaQk91UHhQYUpIYStKZ1NzT0o5b1JlQ0lMOFJmQ0RDNVZHdTQ0cVN4?=
 =?utf-8?B?em5qQ1k3VEdaUmRkZmZoNzNwelE5TExmc3diMDNGS243SHBQSW5iMlcxSTJp?=
 =?utf-8?B?dFhjQldKUVhjSVJHdTNzWFBRZTB1WU96TWJ1RTd5WWJUSG5oQ3RUcFU5SUta?=
 =?utf-8?B?dVhOeW9iWEVibWszY1BvR2daRFFIVlVGc3p3cEJsdVp3VWhhSXNFdjcyZWNJ?=
 =?utf-8?B?ZlI0c3QrNlljcGx5b0RncHAzOGJTUWRwSVZrNHZPZUY0RTVrTUhwZ0ZMOUto?=
 =?utf-8?B?KzlGVVllSWdnVmtzdElZMWtTUWhWS0RLSFBtQVdjcXlVM3JkMDFsdXFEd1NV?=
 =?utf-8?B?SzJUakNkTnpJeS9XdkVFZWZSTHJIOHQ0TzJMYnliQ1d0QXB0T3Q3eUdpbUV5?=
 =?utf-8?B?M0piQk5YcVMvMHpYcDF6a0FjNlVyZHJuUzZKTU1wQVIxSWt4dG15dXJ4WjlP?=
 =?utf-8?B?V2M4bE1HUUlJOC8xOW5qbDVDSDhUSncxYTk4K0VQU3pLN05SRzRSNloyYTFy?=
 =?utf-8?B?UkZSQ010WEtHem5RUlNCMFgxQlJOa00vVlRRSlA4RElKUGdXZWN3US9oUHRW?=
 =?utf-8?B?UTIvU2VackZTUktIWjN0WkwxZlQ5dWVUNmpCRjFCSW9Qb3pKZ0U3ZjBja1JZ?=
 =?utf-8?B?Zk0wQ3N3dUNaVUVybFZFY2lGT3U5OVNzSk9vWXRoM2RLbDdpYWx3UnpFSk1U?=
 =?utf-8?B?YmlyZUpuTTBZeVVEcDFXeDVjRUVmNDdOM0tKT1RPMmNIV3B6RDh4TStmbng2?=
 =?utf-8?B?WVlMRStuVkJFMVhKUHFoOEhqSzhhQ1pwQlgxamF0TGVPSW5xQzNjNWxIQkZN?=
 =?utf-8?B?cGY5VXpVMXAxbUFnbG9GYkRSVytaL09mMVJubDl2ZzIwYk8yamU2THVmSjhi?=
 =?utf-8?B?QW9xaVkyZGV2T29hVHdHSjRUSTlPczZPVDkwcnQ0a2UyYnU1azBrcFBTU1Ez?=
 =?utf-8?B?TC8wOUQ5RGFNdWlKazc3L2hFbnROelA4b0VkZ3RaUFF6MldqaFRzb25QNi8r?=
 =?utf-8?B?N3I5RFRNNVBsWHREa3lYOExzSlBOZUF6Z1VoUytmUCtaOHRIVFFOb1VaT2VD?=
 =?utf-8?B?UjBLbG84QlNkV2IrU3pCOVRTazlzVDJOQ2VqVzYySjVOdnVEKzlEaUJ5bzU2?=
 =?utf-8?B?UGJLTnVGUW9SVEdYSkF3bmdoR1BwYVcwZ2dDS0c1eUNWYjkyRkQ3MWRMUndm?=
 =?utf-8?B?YVcrbzA1Vml2ZXZ4VmFUL2dkUVVEcHIxcE45U0R6MHRXZ2J5T3JHQmVqaUc5?=
 =?utf-8?B?WTVoWjBENFFaZjBONkhnclAzTVpzWjhMS3pweDVkL3JkMW9LZEpMdz09?=
X-Exchange-RoutingPolicyChecked: Fvm10IxWxQort1MUAMFO955d4ehwWi48lAdTOXH7AecOcnxPAwRyb1uhAzud0vURyYD6OGOi+7UepaE+J1iOL4YipoSer0EBpUi/SNSwIFvMzL3IYrwbn14REa2GoMt8VbzAkCjsFTkf84RtJUHq4tqvVwva5Q9wjNI9BGa0qpxlVM4LWilVbeQemJ1o+T3TDqtzBDxIg02Gk9CyiT+hAUBniXitP6Etn06MfkzrIUOE8vSw1EjIUzSJtHjQETEFBiqO8Y20TPVaPqN1kVsnSEb9+PXEzKwxUvy13lxJNsUtrnHST2JActXjSXT+wkdoy5WWMdq1VLrIEV+lPbSzPg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 09ea0bfc-e8bb-42db-04e4-08df560f4903
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:12:56.1746
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mmlCHEOpLp/pX3Vl4qzn3P7yOV6j3KOGDMFed4XEVp1snYOx2Q54d9gZcG1e4I3bvXaPR2XfOkYu5Vbu6oQ/uA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB8046
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 10:38:18PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] drm/i915/ddi_mgr: HDMI init overwrites shared HDCP protocol on
>   pool DDIs
> - [Medium] drm/i915/ddi_mgr: data race on connector->encoder in
>   connector_dig_port()

Will fix this, see below.

> - [Medium] drm/i915/ddi_mgr: -ENODEV in connector atomic check aborts
>   init/resume commits
> - [Medium] drm/i915/ddi_mgr: ALT fallback uses non-DP VBT entry, capping
>   DP to 1 lane
> - [Medium] drm/i915/ddi_mgr: stale DDI_BUF_PORT_REVERSAL inherited on
>   reallocated DDI

Will fix this too, see below.

> - [Medium] drm/i915/ddi_mgr: find_alt_devdata() may pick eDP VBT entry
>   outside pool
> - [Low] drm/i915/ddi_mgr: unavailable DP connectors run 32-retry DPCD
>   probes
> --
> 
> commit 443f0c8f3c1f58de4ef8511480002c872b0d7cb7
> Author: Imre Deak <imre.deak@intel.com>
> 
> drm/i915/ddi_mgr: Register encoders with dynamic DDI support
> 
> This commit registers DP and, when needed, HDMI connectors for encoders in
> the dynamic DDI pool, selects their VBT devdata, lane reversal, and legacy
> Type-C mode from the active allocation, and rejects modesets on unavailable
> pool connectors.
> 
> > diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
> > index 8badcd4c04aea..874df5e60cedc 100644
> > --- a/drivers/gpu/drm/i915/display/intel_atomic.c
> > +++ b/drivers/gpu/drm/i915/display/intel_atomic.c
> 
> [ ... ]
> 
> > @@ -129,6 +130,9 @@ int intel_digital_connector_atomic_check(struct drm_connector *conn,
> >  	if (!new_state->crtc)
> >  		return 0;
> >  
> > +	if (!intel_ddi_mgr_connector_available(to_intel_connector(conn)))
> > +		return -ENODEV;
> > +
> >  	crtc_state = drm_atomic_get_new_crtc_state(state, new_state->crtc);
> 
> [Severity: Medium]
> Can returning -ENODEV here abort the entire restore commit on system resume
> and leave unaffected displays like eDP blank?
> 
> If a system suspends with an active legacy HDMI output on a pool DDI and
> firmware reallocates that DDI to a DP-alt sink during suspend,
> intel_ddi_mgr_resume() updates the route before
> __intel_display_driver_resume() commits the saved state in one
> drm_atomic_helper_commit_duplicated_state() call.  Because the unavailable
> connector is still attached to its CRTC, this check fails the whole commit
> instead of letting unaffected CRTCs restore.
> 
> The same failure can hit intel_initial_commit() at boot if
> intel_ddi_mgr_init() falls back to ALT mode while BIOS left a legacy HDMI
> output active without PHY ownership set.  Detaching or disabling unavailable
> pool connectors before committing during resume and initial sanitization
> would avoid aborting the other CRTCs.

Both the initial modeset at probe and the restore modeset on resume
could already fail for other reasons before this patchset.

The purpose of this patchset is to make outputs that need a DDI
allocation work during normal use. A missing or incorrect DDI assignment
can also affect other outputs in the same modeset in normal, not-failing
scenarios. That's why I want to keep this patchset focused on DDI
allocation and leave addressing the above pre-existing issue of failure
cases for the initial and recovery modesets out of scope.

> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> > index 25e8dedd17093..c8af8417a45b6 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> 
> [ ... ]
> 
> > @@ -5297,6 +5298,12 @@ void intel_ddi_init(struct intel_display *display,
> >  		intel_bios_encoder_supports_hdmi(devdata);
> >  	init_dp = intel_bios_encoder_supports_dp(devdata);
> >  
> > +	if (intel_ddi_mgr_is_pool_ddi(display, port)) {
> > +		init_dp = true;
> > +		init_hdmi = intel_ddi_mgr_pool_supports_hdmi(display);
> > +		devdata = intel_ddi_mgr_get_devdata_for_ddi(display, port);
> > +	}
> > +
> >  	if (intel_bios_encoder_is_lspcon(devdata)) {
> 
> [Severity: High]
> Does initializing both DP and HDMI connectors on every pool DDI clobber the
> shared HDCP protocol on dig_port and break HDCP 2.2 on DP links?
> 
> When any dynamic legacy port in the pool supports HDMI, intel_ddi_init()
> registers the DP connector first and the HDMI connector second.  In
> intel_hdmi_init_connector() -> intel_hdcp_init() ->
> initialize_hdcp_port_data(), the shared dig_port->hdcp.port_data.protocol is
> overwritten with HDCP_PROTOCOL_HDMI.  _intel_hdcp_enable() never refreshes
> data->protocol from hdcp->shim->protocol before
> intel_hdcp_gsc_initiate_session(), so GSC firmware receives
> HDCP_PROTOCOL_HDMI for DP-alt, TBT-alt, and legacy DP SST sessions.
> 
> Updating dig_port->hdcp.port_data.protocol from hdcp->shim->protocol in
> _intel_hdcp_enable() under dig_port->hdcp.mutex would prevent the clobber.

Even before this patchset, a DDI supporting both DP and HDMI initializes
HDMI second, overwriting the shared HDCP protocol. Setting the protocol
from the connector starting authentication belongs in a separate HDCP
fix.

> [Severity: Low]
> Will registering a DP connector on an HDMI-only legacy pool DDI cause
> 32-retry DPCD probe sleeps whenever an HDMI monitor is connected?
> 
> Because the legacy TC PHY asserts live HPD for the HDMI sink,
> intel_digital_port_connected() returns true.  Even with AUX access gated to
> return -ENXIO in commit "drm/i915/ddi_mgr: Keep AUX access consistent with
> DDI pool routes", drm_dp_dpcd_access() does not stop on -ENXIO and sleeps
> 500-600 us across 31 retries (~15.5-18.6 ms) on every long HPD in
> intel_dp_hpd_pulse() and on every intel_dp_detect() probe while holding
> mode_config.mutex and connection_mutex.
> 
> Bailing out early in intel_dp_detect() and intel_dp_hpd_pulse() when the DP
> connector or its AUX channel is unavailable would avoid these stalls.

Even before this patchset, plugging an HDMI sink into a port with both
DP and HDMI connectors can trigger a DPCD probe and retries on the DP
side. Avoiding that delay is outside the scope of this patchset.

> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > index dab802536935d..9c9e3ad6d0027 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> 
> [ ... ]
> 
> > +bool intel_ddi_mgr_encoder_has_lane_reversal(struct intel_encoder *encoder)
> > +{
> > +	struct intel_display *display = to_intel_display(encoder);
> > +
> > +	if (!intel_ddi_mgr_is_legacy_pool_encoder(encoder))
> > +		return false;
> > +
> > +	return intel_bios_encoder_lane_reversal(encoder->devdata) ||
> > +		intel_de_read(display, DDI_BUF_CTL(encoder->port)) & DDI_BUF_PORT_REVERSAL;
> > +}
> 
> [Severity: Medium]
> Can reading DDI_BUF_PORT_REVERSAL here without checking DDI_BUF_CTL_ENABLE
> inherit stale lane reversal from a different legacy PHY?
> 
> intel_ddi_buf_disable() clears only DDI_BUF_CTL_ENABLE and leaves
> DDI_BUF_PORT_REVERSAL latched in DDI_BUF_CTL(port).  Across driver reload,
> kexec, or BIOS handoff while PW_2 stays powered, a disabled DDI is not in
> busy_ddi_mask and can be reallocated to a non-reversed legacy PHY.
> ORing in the stale DDI_BUF_PORT_REVERSAL bit then sets
> dig_port->lane_reversal on the new PHY and programs reversed lanes,
> breaking output on that port.
> 
> Only consulting DDI_BUF_PORT_REVERSAL when DDI_BUF_CTL_ENABLE is set would
> limit hardware readout to active inherited routes.

Yes, the lane reversal flag should should be read out only from an
enabled port (DDI)'s DDI_BUF_CTL register and the setting should be
tracked for the corresponding PHY. Will fix this.

> > +const struct intel_bios_encoder_data *
> > +intel_ddi_mgr_get_devdata_for_ddi(struct intel_display *display, enum port ddi)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	enum tc_port phy = legacy_phy_for_ddi(display, ddi);
> > +
> > +	if (phy != TC_PORT_NONE)
> > +		return intel_bios_encoder_data_lookup(display, tc_to_port(phy));
> > +
> > +	/*
> > +	 * Routes are all ALT if the manager fell back to ALT mode, in which
> > +	 * case DDIs with a legacy VBT entry can also serve alt-mode sinks.
> > +	 */
> > +	if (intel_ddi_mgr_is_pool_ddi(display, ddi) && mgr->alt_devdata)
> > +		return mgr->alt_devdata;
> > +
> > +	return intel_bios_encoder_data_lookup(display, ddi);
> > +}
> 
> [Severity: Medium]
> If mgr->alt_devdata is NULL and a pool DDI whose own VBT entry is HDMI-only
> operates in ALT mode, does falling back to intel_bios_encoder_data_lookup()
> clamp its DP link to 1 lane?
> 
> intel_ddi_mgr only activates on VBT version >= 264, so
> intel_bios_dp_max_lane_count() unconditionally returns
> devdata->child.dp_max_lane_count + 1 without checking
> intel_bios_encoder_supports_dp().  On an HDMI-only entry where
> dp_max_lane_count is zero, that returns 1, and
> intel_dp_max_source_lane_count() caps the alt-mode DP link to a single lane.
> 
> Checking intel_bios_encoder_supports_dp() in intel_bios_dp_max_lane_count()
> (or not applying non-DP VBT entries to DP link limits) would avoid this cap.

So the VBT contains an HDMI-only entry for a dynamic legacy port but
doesn't contain any DP-alt or TBT-alt entries for TC1–TC4, yet firmware
somehow assigns a DDI to a DP-alt or TBT-alt sink? That would be a
broken VBT regardless of dynamic DDI allocation. Working around it is
outside the scope of this patchset.

> > +static struct intel_digital_port *connector_dig_port(struct intel_connector *connector)
> > +{
> > +	if (intel_attached_encoder(connector))
> > +		return intel_attached_dig_port(connector);
> > +
> > +	if (connector->mst.dp)
> > +		return dp_to_dig_port(connector->mst.dp);
> > +
> > +	return NULL;
> > +}
> 
> [Severity: Medium]
> Is there a data race on connector->encoder for DP MST connectors here?
> 
> For MST connectors, connector->encoder is initialized to NULL and written
> without modeset locks in mst_stream_pre_enable() during an asynchronous
> non-blocking commit.  A concurrent atomic check (such as
> DRM_MODE_ATOMIC_TEST_ONLY) reaches connector_dig_port() under
> connection_mutex and performs two plain reads of connector->encoder before
> checking the immutable connector->mst.dp:
> 
> CPU0 (atomic_check)              CPU1 (commit_work)
> mst_connector_atomic_check()
>   ...
>     connector_dig_port()
>       intel_attached_encoder()   mst_stream_pre_enable()
>         read conn->encoder         conn->encoder = encoder  <-- data race
> 
> Checking connector->mst.dp before intel_attached_encoder(connector), as
> intel_attached_dp() does, avoids reading the mutable connector->encoder
> field on MST connectors altogether.

Yes, connector->mst.dp should be checked first to avoid the above race,
will fix it.

> [ ... ]
> 
> > +static bool is_alt_devdata(const struct intel_bios_encoder_data *vbt)
> > +{
> > +	return vbt && (intel_bios_encoder_supports_typec_usb(vbt) ||
> > +		       intel_bios_encoder_supports_tbt(vbt));
> > +}
> > +
> > +/*
> > + * Prefer an alt-mode VBT entry for a DDI in the pool. Firmware can
> > + * assign a pool DDI to an alt-mode sink even when all in-pool VBT
> > + * entries describe legacy ports. In that case, use the link limits
> > + * from an alt-mode VBT entry for a DDI outside the pool, if available.
> > + */
> > +static const struct intel_bios_encoder_data *
> > +find_alt_devdata(struct intel_display *display, u8 pool_ddi_mask)
> > +{
> > +	const struct intel_bios_encoder_data *in_pool_vbt = NULL;
> > +	const struct intel_bios_encoder_data *out_of_pool_vbt = NULL;
> > +	int ddi;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		const struct intel_bios_encoder_data *vbt;
> > +
> > +		vbt = intel_bios_encoder_data_lookup(display, ddi_to_port(ddi));
> > +		if (!is_alt_devdata(vbt))
> > +			continue;
> > +
> > +		if (pool_ddi_mask & BIT(ddi)) {
> > +			if (!in_pool_vbt)
> > +				in_pool_vbt = vbt;
> > +		} else if (!out_of_pool_vbt) {
> > +			out_of_pool_vbt = vbt;
> > +		}
> > +	}
> 
> [Severity: Medium]
> Can find_alt_devdata() pick an out-of-pool eDP VBT entry when no in-pool
> alt-mode entry exists, causing alt-mode pool encoders to be misclassified as
> eDP?
> 
> verify_ddi_pool() rejects eDP entries only for in-pool DDIs, and
> is_alt_devdata() does not exclude eDP or require DP support.  On
> DISPLAY_VER >= 30, eDP-on-TC is supported outside the pool and intel_bios.c
> does not clear stray dp_usb_type_c or tbt bits on eDP entries.  If such an
> entry is selected as mgr->alt_devdata, _intel_dp_is_port_edp() matches it in
> intel_dp_init_connector(), turning the alt-mode pool encoder into
> INTEL_OUTPUT_EDP and tearing it down when eDP PPS/DPCD initialization fails.
> 
> Rejecting eDP entries and requiring intel_bios_encoder_supports_dp() in
> is_alt_devdata() would keep out-of-pool candidates consistent with
> verify_ddi_pool().

This requires an eDP VBT entry with a stray dp_usb_type_c or tbt flag.
Even before this patchset, either flag can cause intel_ddi_init() to
initialize the eDP panel's Type-C port as non-legacy. A workaround for
such broken VBT belongs to the VBT sanitization code, where the flags
can be cleared for all VBT info users, but that is outside the scope of
this patchset.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207192418.1584765-1-imre.deak@intel.com?part=9
