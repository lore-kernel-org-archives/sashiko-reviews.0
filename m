Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026550;
	b=D/VDFrjRarK4i/CYSXgQtVsfWQrLa8VntFSrxR6N1zz9k/V+MG1YHpqo+aUSXKoG+QHA
	 r28EIN2mn3L6KgMJEO9epCW8w6GM3QhdkF3r/G8z/rVVl/m26MjxCgKVhs6gF3UZuE25Q
	 vO5tDUOg7TzNacxkEXCBY7ymkXxGrUltnwQIUwFaFphLCGntikrzs70imlvkLmtU4pv8J
	 akbSUzi4kVA76IWHL34r+Q6ES93TD3g6TZZPxrlrIB67VGFCwSzBeF56hyby8x6gFQE9n
	 lnKGzymaWYkTWTzQ/Cb6E4NjgWI8CHDoubILEwh1B63NH4sRzKmfQ2mc3ZoUcEvW1RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026550;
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
	bh=cv4qTcIr51kNWpefa/CX4QVu7kZ/NKUgSiD62xGrnaQ=;
	b=EkNaXdY7BOnJbD/xZ9Qix/gvrnSVtJtw5Kqg4uJfZPXw6rePH1ZRJx1JCltkKvDKBAo1
	 C1nlWlgy5fCM0nGvwKIzLR5mJ+LGMYibjDgiUhiAULn7FXk/LFNQtDfFgLZybYhhfTGYS
	 ut1Q2BKUObipGCXVb/s9/azQ+Gh1CG2Vq5IkP9sVKa3hgRtz6aw7EMRRJHKmVKzNVMDnc
	 2UdWqn9bc6zMgV2XRmKEjJPLOl2jH5djHHaZZ64L2qUdnRM1N/04L9j2aIRq1WUzBmb2F
	 QL0CucsQgKtS9NaMHhd2k9qAak13+PiJrcNDPBBrwWZ0/9WSqgxxl8yAxAGVY/t86Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ZTT9J/9Z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2032F606A330
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 22:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2032F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZTT9J/9Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797026550; x=1828562550;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=cv4qTcIr51kNWpefa/CX4QVu7kZ/NKUgSiD62xGrnaQ=;
  b=ZTT9J/9ZSBxWzrZGoK4Mw06cWLPPUPsapl7J1XDeozblUE+jTPjeFMQY
   E4FYC6mDagykfjeDBy0t0GqAXsysnsaveTKOMl5v7Py+hhLheB/chrCAN
   xZKZjXt4lhjRFkO71ZqLRSgPe8wKTgUjtKJcxyPCmdMIarOeQQ0/mfbD+
   wK2kc9E9j6fi0BX5ndlpM2FlW2qtU+TTD8f9jEgzWuP8+GRP4f2FPkjVP
   YxxCa7RKBJ8AjcoNsCBavcr6wtMa/RUhF9ijqM9JtBJlE4wHGgSDPEAHy
   XtAP6JCx71i6sA3+aLgIBpmeRIRZqTD2Wwv+baZI1RgfhIKY2d2oe7blW
   w==;
X-CSE-ConnectionGUID: x5bijh5RThaGeql0nhf/LQ==
X-CSE-MsgGUID: HUlb86PvS4CqTTuOaS38Iw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6100651"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6100651"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:02:30 -0800
X-CSE-ConnectionGUID: cst9PMgqTVeQtWJlLH20Ng==
X-CSE-MsgGUID: d3bENiIjT5aiDugzd6WfZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15939342"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:02:29 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:02:29 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:02:29 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.22)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:02:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AIm0rFgp7K1ZMGP7D7AVd6cgU4KGKKi9V38ULsgdK9T0mR4bpnFz82QZeW299tQA6fPgQV6ZaE8zBH7B3mpLTRH0qpSuo5Im7zOw+Dfsh+tFONYM1qv7d2Q437mmceNK7MI4fn+OwG+TClTEL89AA3mOlskdwasFJ61e3ayB2i200RQmmFhK5DKuPoWvlXfW/NTdOZV8ik0hIkTIFG1TJle4vALFsIvwKb3eFVhvi/sKwwwVHELL3WHSF3KRvMLs9FmuUHutM82knhgi3kODRKq/pJlO6KD/F7/xuJ8Wo09FzZk8oXpM6mJBNnaNB0fC4hK59K7SyfHv/ZrYIsx3uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cv4qTcIr51kNWpefa/CX4QVu7kZ/NKUgSiD62xGrnaQ=;
 b=xGbcantnsoskAVKfJ12AXVgHKwPUFTa98haZqyr6KJCkKVaCQ5TrB3hyBIMzBWS+zc7x7DaYMtznt47/LN+ZF9hs7DTo6Xzi9JrVupikmznQPyzlIts76CRT6WQ2Pebc/oG/HkaCJrKacDCA/MBRASvg8Qmirx2S6sAmLQp4Bp7x1e6eKe+xhniAtd8ZBlnhGh82TJTvhjImENZFwv4YmlmvRntTy9WYgjsmYjeBkwVNampMrLuCYQOxQytoR4t99qBh2K5c6kquRp5XWlL3/80V5o+EKSxRsXUbjPDgm0Yp/Jcz00zfUx9oYZQUHXX1Yc1Ynym60l45FEvdjA56mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by IA4PR11MB9324.namprd11.prod.outlook.com (2603:10b6:208:569::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:01:00 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:00:58 +0000
Message-ID: <9bd34eca-e49a-4329-ad88-f2a640cd348f@intel.com>
Date: Fri, 11 Dec 2026 14:00:55 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: skip PHY port command preparation on E830
To: <sashiko-reviews@lists.linux.dev>, Milena Olech <milena.olech@intel.com>,
	<intel-wired-lan@lists.osuosl.org>
References: <20261208150553.89449-1-milena.olech@intel.com>
 <sashiko-outbox-256913@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <sashiko-outbox-256913@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0142.namprd03.prod.outlook.com
 (2603:10b6:303:8c::27) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|IA4PR11MB9324:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e71cc14-a0f6-47e4-cfc6-08df57d23c77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|4143699003|11063799006|22082099003|10067099003|18002099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: IHSOJBzUGfvKfGektuJrUDG+EDKzLEyHOKj8FJOMLMydoVu9ngYFlkP8NJpcAcEXR5OdeS2nqs8copBU+9ieO6VWt+JzuinraV0da+rBNpKZZf4jvU1f3bcFP9eEQU+iT1st0RW4MQRO4z1mMY8YqzE86gDx6Qa1Qwm8nFbwzSt7h+ngmzrffMgtsIwqAOBIFTHW5z79YpWSInOPoj90+cP4AeHL93Y/T5i8PCdyJ42ry0RdFlNv/0P4iQJDVKRBU0tTAtr0seNezBMKJ4UcE6vNBCaihW1XjJfrEJNxgR72wRhtO57FJ5Gq2WBUl6IgA0OhiArOKWqKBnuNtaIdBQ7hICR0m83Gnk/2THYEIcXP/HVIrM0l+Fs0K9+uOrecnMWHaYYaJ6IhRvAKdppBp0lDP/TM5eL/wmbJqJqzk/7usbbzbsQinYDb14EIb2IqYFjNJbmOouQOULtz5tvzhFngiGnsaUvhS9SZzBRUBLnftOu9a/cMjuZ6PxHeF/kbCnJY+j8eYybdOvNZRHpjbZlbbbPbPq0P+9g8USWnP9cJzUeBkVlpeUHCr3VqI28Fpruqza1ezMcnS9QHOa9ZmBUJTeXv8sE+HXHc+OHAjuY7+DmEeNyekT26u76x+pUyoBsQABfE755sNqJapjLGd3jjSAH1Fto5AhgxdigmKOI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(11063799006)(22082099003)(10067099003)(18002099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Wktpb3d2RkxvTlN2M3dvT2YxZkRsM0l6eDBFMXBKeG1aNDU0cHhIa0pGdjNF?=
 =?utf-8?B?WmcxVkI4aHlsVVV1WlRncExLMkVPY25yTDJTWHpVUHRNL2hablM2R3NYZ1Bl?=
 =?utf-8?B?eC9INmZ6OTVmWEo3ZE10bkd4SXhuQ1EwODZDaGVxL1RRZHg1YlNNTFdFSk43?=
 =?utf-8?B?TjZ6TkVPUmh1V1JNM1lobEwvZmtYMThmVmU4YUNqdEhsd2xRRm1aUERMQzJI?=
 =?utf-8?B?dTdjck1CaXhJM0hoUGZLT1JHeStrSDl2QWUvd2tOOUpVaDdnc3JIaDMzcGUx?=
 =?utf-8?B?OTlZZXBaaWFVN0JjZit0dGIyYVpjeTdKc3o2RVpLNVlHdGlkRTlyRWN4VjdJ?=
 =?utf-8?B?dmg1MUZHQ29zK2RVeWlQVEtINVp3RGVvTngwQm9zT1hKWEtSUm1wRmczbkhr?=
 =?utf-8?B?Yjc0QVpyb29Ra3VlYk83OG5HNDYyc3N4QURldDRLOG1oaENCWk9ZMmkxUGwy?=
 =?utf-8?B?SFVLNnNUVC84bEZDYWlWaUVVWlNpbjFFZmJ2Nml1TFpPYXk0Rnp2S3Arbi9n?=
 =?utf-8?B?ejBpa0JLb1d3NlJ2Wm5hQThyK3hVSThHUWVmMFVmSitVOGVWMlFueTRuN3NU?=
 =?utf-8?B?bjhVaFhMN051QWNieGNXbU4rSG9mUGJEeVFDeVZuY3REYUE5aS9Ta3d3b1hY?=
 =?utf-8?B?ODBhUC9NK2Rtc3NMVUpIbEowaGdkenYyeitVRkJGY1JBblE4Vm84Z3JQSUJk?=
 =?utf-8?B?akJnekVDUVpLRlFxQWdzd1h3dVV0bldrWUl5V0ZLeDAydVI5bHpMTlJvc0N2?=
 =?utf-8?B?UWNXZTlLZ2MraUVqYjRzak8zeXVFWDU5K1VXOHV3b3ZVckVrK0UzbUNzRmxX?=
 =?utf-8?B?Nm9sU2V1eE56MzBYMU5icTJEL0c3ODdLd2lIUjdJSVpIa1RxNkpybFNOaG5w?=
 =?utf-8?B?OUI2TGR2VU02QXpGWmQyM0d0STJpUFdMek9EOUllNVhXMG5NTDlkdW1TK3lR?=
 =?utf-8?B?RUlkSld4TEcxMVdwdCtBV05qb3BURzVnWmlwZFVNcDRVaDR0bnA1S1diMnli?=
 =?utf-8?B?bUNNVVZ0bkdRR3NnWll0eWxwelV1MjhLb2xaL2Jtd01hR1VPOWxKb0NrekJO?=
 =?utf-8?B?S3BsU1RCNGVWMk0rS3F4dG1Wakc4aVl3NEtMQThVa0h2b2JkRVRTak5URlVx?=
 =?utf-8?B?Yy9YdW5maGl3aGRtdzBqWkxsZ1J1azByYlV6d1Y1VVIzR0NnWVlqVzFZZXBZ?=
 =?utf-8?B?M1FEZ0E3YzNSenNtQjdFVVdxcUpUcnVudHRyanh5ME90SHN5MWlSQ3J1MFpR?=
 =?utf-8?B?eFMvUDJhazYrME90emM4aENwNDU0M0lQaGpzMXJWZ1pmYmR1T3pYWWx4OXJa?=
 =?utf-8?B?cTZhWVFNUmlndHU4KzNiZ1dCbFBudjJOb2tuYllIQXBvc0dYTWE5R2JyVXNx?=
 =?utf-8?B?L1VDS0c1bVlVYmc1ZE1jZ2ZWbFZ5emRodExaL1JGL0lWZnJ2NVBaRHhyRFor?=
 =?utf-8?B?NGl0YlB5MmU5ekcyR2RyZzBPd2pzaTVqcUJMRTJYT2lTRWpLY2M2QnBGaUJq?=
 =?utf-8?B?UnhlZnBLaWVRYm9yZjR0MkdpUDg4S0NtRXlhdWQ4Ym5Zelpkb3BrQ0YzbkZE?=
 =?utf-8?B?MFZNMFAwQURiRjdrUC9sb0pmL2o3K1JTU1grUnF0dVphNVczZzZiWi91VWZ6?=
 =?utf-8?B?N3lKRUkxTlk2SEdINFFaTE1ydmNhbzQwZHN4VGZvZy8wNHU0dS9JWDlTd0NI?=
 =?utf-8?B?NDM4V0xjMERrMFRqTEpUdVJsMHVYd2hESWYzaHkyK0duc2pIVGxwOHZFRTNN?=
 =?utf-8?B?UWdYQkhPbHkzc0drUzZ2TElWLzRDL3NuRG9YNTh2Y2Jvc2paQjBOQkxyS2Fw?=
 =?utf-8?B?b3A1eE43clkzZkwrdVhyeEVmV3ZQa0pnU1dQd0pDNUdBOGpPU05GMUlVMUk4?=
 =?utf-8?B?WEhMem9MMC8vVFd4L3BxRTJ1KzlIWCsxdnMrdmc5clllUGNlL3hTV3BLOHE5?=
 =?utf-8?B?QTN6dG1leXYvMDhCeHZ4eW0rUEloSnNObkRSOWkwZlllNkNKcUlaYmZ4bWpi?=
 =?utf-8?B?T3FWYTYyRG5qclJLWExydW1Zcm81dHlSRWw2SnRsa2lyQ1dxc255WEhqNzJT?=
 =?utf-8?B?RDhTMUdtRTJEUmxYY2VaRHY3bUJFNTE1VU55Qk9scm9rcGhrVG9YaENwOURC?=
 =?utf-8?B?RWx3dXNMMlFzT1cxMHJlS0FPd200Z2dkWUpoQlZOdDREWkZqeUFQa3Rtbmx2?=
 =?utf-8?B?Q25tcjlQOGhoYy9iaUJzcVovYlpSU1FndkozSG1aSjh1ZTRTdmloMUVCVzBU?=
 =?utf-8?B?TTh1cHMwbjJDOTlCbXhTYjNsMTQyNWRrdWNsRko4UEtnaE9yUzlIZUNVb2Vr?=
 =?utf-8?B?NkJYdjhlT3A2aXROQmVmUWhSS3pGUnZ0R2JmTHpia1VMaGZHTWEvcFNGY0Zh?=
 =?utf-8?Q?eNqqvSgSRlXVHaj8=3D?=
X-Exchange-RoutingPolicyChecked: dHQsIum/lJO/C3VXQQ+GYpt3Kv4n4dSAqBMECEo40z/fIFiS0XTcIn00wn1KqXfeh3fMKB01SADPKQpyyj39NdJYrnanH/E6hiGF9KEVxG9i3CO1t2veJuOEkPcyX9RpalRBH70zw3pQ1igW/wK0LKDZrVoc8nfQ2aAFK3dn21uSD/s9OuBmUMYXlKjZRZFPdVSsfSQX98XLiP/+5eRSUfAXnQYiDgz8ljtSUbCz7PPvlDq7r3iSydFxcPk91aWnzTvbex/xquftXtxPlvILVxYwL3qVTgIlJz6xaztrl//rDtqvtNoh5uZOigPmHtE4g8leRmw6Eb5EfdgZeRa3AQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e71cc14-a0f6-47e4-cfc6-08df57d23c77
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:00:58.5082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yuhon8Ufu5bXTJpGvG+kDjl4y5vSMASqsjK1zHSjbztoutWWgCVpPKNy39LJNzW9C9tV5O2iPtCoWmcs3CFx3vITKFqnewRKMcHBCmsz+mE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9324
X-OriginatorOrg: intel.com



On 12/8/2026 7:35 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ice: dead E830_ETH_GLTSYN_CMD and case in
>    ice_ptp_tmr_cmd_to_port_reg()
> --
> 
> commit 6bd6c7c823869a8f88ab25cf1fd306f605cbe5cc
> Author: Milena Olech <milena.olech@intel.com>
> 
> ice: skip PHY port command preparation on E830
> 
> This commit makes ice_ptp_port_cmd() return 0 directly on E830 devices
> instead of writing E830_ETH_GLTSYN_CMD to the PHY, and removes the unused
> ice_ptp_port_cmd_e830() helper.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
>> index de389c354b75e..55ed7f36f839b 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
>> @@ -5262,23 +5262,6 @@ static void ice_ptp_write_direct_phc_time_e830(const struct ice_hw *hw,
>>   	wr32(hw, GLTSYN_TIME_H(tmr_idx), upper_32_bits(time));
>>   }
>>   
>> -/**
>> - * ice_ptp_port_cmd_e830 - Prepare all external PHYs for a timer command
>> - * @hw: pointer to HW struct
>> - * @cmd: Command to be sent to the port
>> - *
>> - * Prepare the external PHYs connected to this device for a timer sync
>> - * command.
>> - *
>> - * Return: 0 on success, negative error code when PHY write failed
>> - */
>> -static int ice_ptp_port_cmd_e830(struct ice_hw *hw, enum ice_ptp_tmr_cmd cmd)
>> -{
>> -	u32 val = ice_ptp_tmr_cmd_to_port_reg(hw, cmd);
>> -
>> -	return ice_write_phy_reg_e810(hw, E830_ETH_GLTSYN_CMD, val);
>> -}
> 
> [Severity: Low]
> Should E830_ETH_GLTSYN_CMD and the ICE_MAC_E830 case in
> ice_ptp_tmr_cmd_to_port_reg() also be removed?
> 
> With ice_ptp_port_cmd_e830() gone, E830_ETH_GLTSYN_CMD in
> drivers/net/ethernet/intel/ice/ice_ptp_hw.h has no remaining users, and
> the ICE_MAC_E830 case in ice_ptp_tmr_cmd_to_port_reg() is unreachable
> dead code.

I know this is a low, but I think it is worth removing so we don't get a 
patch later to remove these.

Thanks,
Tony

