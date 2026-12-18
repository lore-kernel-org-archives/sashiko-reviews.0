Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797555428;
	b=phH5YQMWMWBPfgdsN/7/0vYxD3gBn5meq9VnUT16BALQBHdwcHdKaGaXF2fBAfpwxg3V
	 U/XnjGPhLyUFVSVJ14NVuZY4jk8YIk20eRBQ0n2Iy/1AaCgzCrD1YtTCj19wKGbgbtUvr
	 9FJY/TTrjPPpy2Aygahe0EZdfNj8zcCByWDYbZcvdCcrDoIhOVzpRfxUynHsK0jVYd1yc
	 /oBnxbBYVOpfcLJ7XbVtQ6wmNF5reBwCL0PRRZZE4X8M/Tx0oK7GPNF/rSozBnbJLJN6s
	 Z+BIzSh3SFlwOHjJPH7mZX8MVmZJzN+E3T4JAqILB6GP0XvqFgg1ARBt0XMAsTcXpMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555428;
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
	bh=sQAD+dRNfMpW+uYi/xO3TAXp97MAItrrHG/fG4TtGfE=;
	b=nhtMz/NEmgX1AAJJgHp44etbpuEw5hz9mbV1vYVTZtuUA4JXeSzCJlxCBTCvN4idKczs
	 JNudxT7SgPTj+raDQu0Ww6dGKbqslbDeblbYwamAtgHLMM5CZk91QAvzG/rZL3FoURtHg
	 pcZSqNfzm/DLJhST2ekztn0QN4HCNmd1diFEZy62wTRbIy2CwhFZNMfkqcM7rfMM4YpUl
	 nYlGzExMKbfFUyOQLs48X8xi+dCc6APodjAfsZqaelb19ipVTlGTIzNI7rIfX65xlCrSo
	 UAzK+m74j1NypEPdX45kq6ysq825KAuT6ZquoE+HICvyCqfIIv7AhlMlTS2tURNI6+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NOy73mzR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FC0606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 00:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NOy73mzR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797555428; x=1829091428;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=sQAD+dRNfMpW+uYi/xO3TAXp97MAItrrHG/fG4TtGfE=;
  b=NOy73mzR+Zsmypua6Q8+i7X0O3BMPgoZYwooUKPI+YCZeFK8wEoYMELf
   pmEV7x0lDiNag05ZRtOSe+78umcv3O9x5OPnhEqA5K/0s9cGrhrLw3FRz
   T+4kqtoXNhdiJ3bHrvKGV5hjJMiab+dsM/lJqePXtD5K3E8NRzpmL9u0p
   9Up+cNwqbT1bkdSDl4a1aUA26mntTnTWwRMereVJydWhMvcSxhDWDAuNE
   pVALgCGEYLqiiyfjT6o8sSx/WHcu+8bHVP56uNK2AJPJOICG5s7MQOe7H
   Uk6jyN6+sxwT2NzPUFZ9hyHzmUhUkeQHUm13VIC1PAexJiLLMvrJyV3JY
   A==;
X-CSE-ConnectionGUID: RJAagX6FQUOJpXrMpkJ0Aw==
X-CSE-MsgGUID: o1stwatPTJuwLck3sX7oFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6623212"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6623212"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:57:07 -0800
X-CSE-ConnectionGUID: guIxWLSMRvaHBptwdPCndw==
X-CSE-MsgGUID: A/q6KFDiR1GX8RWfognzaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19492795"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:57:07 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:57:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 16:57:06 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.25) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:57:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YbmpNJxiMMf3NmNzLPBV9utRjhIFBOa7sronsPhuws2TMeoet5wzWePIKFCpFEQjbqrMYfQ7sYva7DUPIMIhbu76HSoli8y3cEErgIfdbVNapjFwJBCT+WavHTGQxWRUNg8k3JYGSlnwRxrPYUl0eWQl6vLaCUSLT7/1fo7B4nw7hlON5WGkIQo1AvFiNN0e+48Qx5zG9xuXigd8QkpTL+wqp/R+H+kSiNd+NoPiiPTPh+WgsmJ/g/lIyhkLEpuwiYfldTmJnM3LqkDRYuwPiiG6gIch5EMBq0zyefx/TXFp5yHtRbm2u9QQ7lQd64jpiRNA/PGbvgdvTYuk+0NcKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sQAD+dRNfMpW+uYi/xO3TAXp97MAItrrHG/fG4TtGfE=;
 b=babsEL+QUWtGDFMwgOdoRpHtp6OIA+B/o6FTabe0VsUAqv4bl/p35KeP8akfG1zcg17eWcvKC07SYmhjZYsHegbzM6H3BqlPlNIqr/E9KUzGiAwya1JS1BeJmKobtJy5J8Kbf7i+4+isQA95lHEt1ejTxQUt3GNgKwP4jIm75T3wlbPR5Q7r3AFTs0bB8Mms9lVvJ7CAoIrWQWb1Td0BFzI4e1Uqk61zEYJp8mIN7k+osUt422ltEBZgwmA0WjrbK/i3ulXfnvlK+5MFY6SZdRjVede8RnibI0OJuOYGaH0lhHp0Po7DzoejUddDz6+i3vqjq6PErh+1Lkwxu0Jnig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by CY5PR11MB6536.namprd11.prod.outlook.com (2603:10b6:930:40::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 00:57:04 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 00:57:03 +0000
Message-ID: <c366c827-2229-4bab-8aab-48b2497fc4c6@intel.com>
Date: Thu, 17 Dec 2026 16:57:02 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 4/8] ice: store cached PHC time in ice_adapter
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
	<intel-wired-lan@lists.osuosl.org>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
 <20261217-jk-e825-e830-timecounter-v7-4-b2071436060a@intel.com>
 <sashiko-outbox-276256@kernel.org>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <sashiko-outbox-276256@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0342.namprd04.prod.outlook.com
 (2603:10b6:303:8a::17) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|CY5PR11MB6536:EE_
X-MS-Office365-Filtering-Correlation-Id: b36d49f4-7d6e-4a98-69f4-08df5ca1d492
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|56012099006|4143699003|261009223027099003|6133799003|22082099003|18002099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: lqRQhSP7RrJwL5/lcvxlVmELzWDO6uA8qt3SHl/i0pg9JrBd8GE2K5VZGNQYrNcJilt62qdSZAjyUkZ487OqWNooUFIuBAwHqzdQ7/x0MFqK6LMHp7/ZigxpwGVLWGvPIyfUt8sK6WGENLsjjyCFTcq9suziwRY+hSVktK6Nwc8CD91IryUYgaMzu8pmsTtrSFlMyhZK62ngdOgKsc175e1iQ3mbllt12oVgNBDOH7FL3IBPJqIfThz8qFqTzFBqSoNsYC8qxMzQE/TM+aXHC1e79X+nLXgwQ0MkYTsxhSn2cWg/tIZE8dO69pCynTm3MHjuoEXD1VIQji1T13gPD/nwIk0Y+BHOnAQu2ltd4wJsnKFpG4Vj3shNp8NYwocrGqEKyvQaIR/WwphdjthOEM48UZGusOrC3Md+JESJG/V//Hku6aT+EDg3RXlZ3IQs1cegIsuBhMEDZP/B93NaAjV7wJOnUWXHq6eNkOqKzxAMr6a2iTUIwKB4QhYhUfRWzPrEr2UAEWL4emdu92fTsn0fLpqQPi5/A8wRsBrzvbjiiMPSw7ASzjU9DS/uzeNOTDwelKl4dJUuQToVutNFmHccCKw7ezzMRW7035F8GXfHgRnQRuInztUM8WxeWUf2AeeHkAxSTURY4Jm88xPPEQbpaeQLufkVcsWVPc/e/Xk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TFZ0cGZaK1hwb3V2dXMzK1A3U20zN3ZKSisyTWl0YVhMaVREbGlFcVpObWh3?=
 =?utf-8?B?cjN3Um14L3RDQ2Vid3pNbVo5aENCaG9GRHM2VkVTRy9Vdyt2OFFiT2VZcjU4?=
 =?utf-8?B?RVZ0KzlaLzBoYUtJaXhmMGhwbU5SVmJnU0hlYmd6dXFMd3dmUHZ6aE13T2pY?=
 =?utf-8?B?M1RVMk5hQmx6Yk9Yak9oSldpRjR0Mk9NYzAvMWgrRUtpWEZZUzdnOFhPQ3hq?=
 =?utf-8?B?aElMVkxBU0hwN1hGTnlRWVRPWTRZQlpjWEFTUUJOaXMxNDgrME9kQUlVRzJL?=
 =?utf-8?B?QzdXSUxRMXMrelEvMk9uU2JSSUxOMzExWS8wWWxLU1dJN3FhUXRBaUdseE5h?=
 =?utf-8?B?K1FiQjVWRER5WFl0bEFzOWRUdVpvNFlFeGxyR1JGclIwZXh2MndkY0FiUUxL?=
 =?utf-8?B?T0llK2c4bEZNOGpubWptd1F6WFp2N3d2T2ozbjA5QkVWZkhoM0QwdVcyaEJO?=
 =?utf-8?B?cGo3YXpBVlhUSGZvYzJQbzIvdTMvQU1CaWNnd0M4eCs0Rm8wS1JpTHQwZmlW?=
 =?utf-8?B?S0s5eFl6RVFHK3Q2ckJSNE9KWVE2WC9CUG9SSGdORVhjWEtRTWtQVFoxR25U?=
 =?utf-8?B?aHlmb3kwMlZXN25oSy9Kdm81ejUrMnZ5bk4yeHdmS2xDOE9saUdZQ3BsL0hs?=
 =?utf-8?B?dkVTQ093NUdscUlZcC9JWWlMMnd4WDdiOUQ0bzJZKzFRR3VZUFJUc2N1czlC?=
 =?utf-8?B?TVhWVXcvWkFZMHM0VU92K05pUzkzUHMvSmVnWm96NzE0SjZ0T1hJTUdnOGMy?=
 =?utf-8?B?L3ZJZVNNRms3eVMrWFlHd1NBTjlqdHNRWDMzZjlMQmswMU5HVzZiRk9CK09U?=
 =?utf-8?B?bGZiU3lBNkRhd2tSQVNvMlBOTm1nbHRqWU0zNHdJRzdIRmZObzlzVGxtWGZu?=
 =?utf-8?B?eEk3V0lqWGlDT0s3eXp5TTZrNU5LNEd0NU8vVHYzUUhZVG81dk81V0YxSHpY?=
 =?utf-8?B?UDR2dHRmeDBIeENaNVFKajZIS0JsNk9haUNDdDV5a0ZlZFJrNHp3Q1ZTZk5O?=
 =?utf-8?B?WEloT2lxa0Y0Tk9kUUxGVGh3TmlUQXNvaUJxQmttclBKTTliNTRIWW05R1Zj?=
 =?utf-8?B?bjYzbXIvenRjOGMvV1VuM1BSMTFHK1psNzFXbDVlaXdNenBWVzduaG5VLzhn?=
 =?utf-8?B?WEpiT3dLN1g5ZXpQaFpvYlE0SkVmNGdZMTVTeFBTSUtsbUc5ck8wQThWTWVV?=
 =?utf-8?B?WmFucTJwdUdUY1hOcmU2SzlPVmNkOXBmdnFxWFMyUnRHbUMrVHZZSjBQREVR?=
 =?utf-8?B?N21EeUUyRkc0YlFXaWhSRHBtZDVQQjkySTJoSjAyS2lmRk9qckNUektOUlRZ?=
 =?utf-8?B?WXJmV3FkcHFVR2orUTNDaHZyQ25zQ1ZhaEYvNWtzNGN5WmlMVzF3TWg1b2ZP?=
 =?utf-8?B?aXl6cEpqRWVySk1NbVF4RWxIc08zbVBpR1EwbllMMWNZbzYzdjlMenVhbGp4?=
 =?utf-8?B?UXFPdU9iYTl5ZE1pNVl4cERaa1V1L012MGUwN1Y1SDVoamViSE5TRERWWW1p?=
 =?utf-8?B?aGVVRnRlKy9zd2JReXB1QTh2dUFPQnJHZHNlcm1YZ0krUGpucUtpa1E2enVU?=
 =?utf-8?B?SXBYNDRYZ0UxQnBxelN5VitsNzVJNG50bTVCT0k4SlFzTGVHS0g1Wkx6MEUw?=
 =?utf-8?B?ZzVpU2tXUXVaNjNYTy8xRmdqcU5UejJKcUZMeHJHRUlFSURocHB0YVJxT3ZJ?=
 =?utf-8?B?Y09QSG5LdmJCUFAzQVZLQll3MmZFbEorMmEvU2tJTGdpNzY4VWttQUJ6MlR0?=
 =?utf-8?B?cDMvcWdqTTFSbXE3YXZxdzdLWkZOQ291SWJ3WUc1OXB0T0VWWVExb2ZXK3Z1?=
 =?utf-8?B?a3psK0tpWXprVFlUVWhsdTVWSUJ5b1FhODh0MzRJQlVMQmdicWNGQjBSYkVi?=
 =?utf-8?B?U2l0bHZSNDhOam9wbGUxTHV0d0JwMFVTT2V5RnRZU254RWNiNHdYbmlSc2M1?=
 =?utf-8?B?QTRldGNJa0VleG02Z2VaaXRTV1NNOU9VOGtMTDFSbGpmcHFNRWZ6Rk5BNzhT?=
 =?utf-8?B?K29rc3lxV2N4WENISHc1a0RmaVU0Tmt4bTlnM0RzN2Mwb3FFMlJRR2Q1NFFv?=
 =?utf-8?B?UUhxYklyWjQ1QjdDUjBDVXJCWWNzRG1TT0E0dkV2SnJqeTd4bW9FbTFWTFhi?=
 =?utf-8?B?aVBaRUo2ZDM3RzI1emV6UDgweFJQNzBBQzNxcCtMV3ZzK0lHZEhmekMxemRD?=
 =?utf-8?B?RWFjY2pyVHd0UFNQTFVIQjdjZllOQXdCUFRwYlFOdjVJZVYzbGN0NFBha2Rv?=
 =?utf-8?B?Smc0cXFqMStoaFBzQzN0UjQvaVYya1dwUGY5dzk0Q2RrQmVSYnhSa0pvREJW?=
 =?utf-8?B?NXoveUwrTGZnUmxockdOWXpnSUl1ZWs0dW80MFhab3BFRElqeGhXQT09?=
X-Exchange-RoutingPolicyChecked: dJ3yA+aeGij140yHjkFv2jzYnKjc4+EJ1/DOMSe+yJcV397x78mQiW58K99hbz61hehHyiVkR7qsDdlh5xRDvNiexZ4j5AQ3LMfmYAfrBNSpTlsJHFNqWj60Fhv6banBKLb2pcqWTcOpAEuqIcAED3mFybh/I3fg/eeIBBBlqtuPn7UYJvG1Pq8kQs0PPXD55OPEe4L0Q1ndhlJYdU9tiPp95UtW2f0TgfOHljIP37HbUS7F2aUeTB+PE8dUVO8++41Uaqb8AaDgFzKVl1Wklh3jMcgCBKCD88r7t2q7P+ukrx14rGV9H1Du9pzNiBhv8rPA2bmp47S3sJXqV1WKig==
X-MS-Exchange-CrossTenant-Network-Message-Id: b36d49f4-7d6e-4a98-69f4-08df5ca1d492
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 00:57:03.7941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kCD79bYkoTBjMWfqufU1EDlwEw7x/rZOVv4S57Q4iicc1ZHOk6lhaco7eFPC90YU7463f8xUokBqpuIbjwVcLiKc48vMqr0Ts9WjHeWfKjw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6536
X-OriginatorOrg: intel.com

On 12/17/2026 1:33 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ice: repeated per-packet seqcount_latch reads in
>   ice_ptp_extend_32b_ts()
> - [Medium] ice: unconditional PTP validity check at NAPI poll entry in
>   Rx clean paths
> - [Medium] ice: per-packet staleness check and duplicate latch read in
>   ice_xdp_rx_hw_ts()
> --
> 
> commit 41463c6b25fef8cebc9bc5538d4a859bdba0bfc0
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: store cached PHC time in ice_adapter
> 
> This commit moves the cached PHC timestamp and its update timestamp into a
> shared struct ice_phc embedded in struct ice_adapter, protected by a
> seqcount_latch_t and updated periodically only by the clock-owning PF. Rx
> rings now store a pointer to adapter->phc instead of a ring-local cached
> time, and Rx NAPI polling checks cache validity once per poll.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index 25ed95c212d0f..65a8846b9350f 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> 
> [ ... ]
> 
>> @@ -283,14 +332,39 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
> 
> [ ... ]
> 
>> -static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
>> +static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
>> +				 u32 in_tstamp, bool rx)
>>  {
>> +	u64 ns, cached_phc_time;
>>  	u32 delta, phc_time_lo;
>> -	u64 ns;
>> +	unsigned int seq, idx;
>> +	ktime_t update_time;
>> +
>> +	/* Get a consistent copy of the update_time and PHC time */
>> +	do {
>> +		seq = read_seqcount_latch(&phc->seq);
>> +		idx = seq & 0x1;
>> +
>> +		update_time = phc->update_time[idx];
>> +		cached_phc_time = phc->cached_time[idx];
>> +	} while (read_seqcount_latch_retry(&phc->seq, seq));
> 
> [Severity: Medium]
> Does ice_ptp_extend_32b_ts() repeat the seqcount_latch read and smp_rmb()
> barrier for every timestamped Rx packet in a NAPI poll?
> 
> ice_clean_rx_irq() and ice_clean_rx_irq_zc() already read adapter->phc under
> read_seqcount_latch() via ice_is_ptp_cached_time_valid(), but keep only a
> boolean. Because ice_ptp_set_timestamp_mode() promotes Rx timestamping to
> HWTSTAMP_FILTER_ALL, every packet in the poll then runs this loop again on
> the shared adapter->phc, adding up to 64 redundant read barriers per poll.
> 
> Retaining the latched cached_time snapshot from the once-per-poll check
> would avoid repeating the seqcount_latch loop per packet.
> 

Hm. This is trickier. Caching it once as a snapshot might make more
sense. I'm certain that will also end up with time of use complaints...
But that might still be better. The main issue is that only works in
regular mode. In timecounter mode we need the Rx timestamp in order to
compute the nanoseconds, at least without a lot of ugly code I am not
happy about... Hmm... It might not be worth the challenge to implement this.

> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
>> index 3166055bc26af..fe9b604a8303e 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_txrx.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
>> @@ -954,6 +954,7 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
>>  	u32 cnt = rx_ring->count;
>>  	u32 xdp_xmit = 0;
>>  	bool failure;
>> +	bool hwts;
>>  
>>  	libeth_xdp_init_buff(xdp, &rx_ring->xdp, &rx_ring->xdp_rxq);
>>  
>> @@ -963,6 +964,9 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
>>  		cached_ntu = xdp_ring->next_to_use;
>>  	}
>>  
>> +	hwts = rx_ring->ptp_rx &&
>> +		ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc);
>> +
> 
> [Severity: Medium]
> Can this validity check be deferred until a packet actually reaches
> construct_skb?
> 
> ice_napi_poll() polls the Rx ring on every NAPI invocation, including
> Tx-only completion interrupts and pure XDP/AF_XDP polls where no packet
> constructs an skb. With Rx timestamping enabled, both ice_clean_rx_irq() and
> ice_clean_rx_irq_zc() unconditionally pay for the out-of-line call, the
> adapter->phc latch read, and ktime_get_coarse_boottime() even when hwts is
> never used.
> 
> Evaluating hwts lazily on first entry to construct_skb would avoid this
> overhead on empty, Tx-only, and XDP-consumed polls.
> 

Ugh I forgot to include this fix. Will do in v8.

> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
>> index 19307086c238f..57441a03dc8a2 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
> 
> [ ... ]
> 
>> @@ -512,6 +513,9 @@ static int ice_xdp_rx_hw_ts(const struct xdp_md *ctx, u64 *ts_ns)
>>  
>>  	rx_ring = libeth_xdp_buff_to_rq(xdp_ext, typeof(*rx_ring), xdp_rxq);
>>  
>> +	if (!ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc))
>> +		return -ENODATA;
>> +
>>  	*ts_ns = ice_ptp_get_rx_hwts(xdp_ext->desc,
>>  				     &rx_ring->pkt_ctx);
> 
> [Severity: Medium]
> Should ice_xdp_rx_hw_ts() avoid running ice_is_ptp_cached_time_valid() and a
> second seqcount_latch read on every XDP packet?
> 
> When an XDP program queries bpf_xdp_metadata_rx_timestamp(), this path calls
> ice_is_ptp_cached_time_valid() before checking ICE_PTP_TS_VALID, reading
> both adapter->phc and global tk_core.seq via ktime_get_coarse_boottime() and
> performing a 64-bit ktime_ms_delta() division per packet. Immediately
> afterward, ice_ptp_get_rx_hwts() -> ice_ptp_extend_32b_ts() executes a
> second read_seqcount_latch() loop and smp_rmb() on the same adapter->phc.
> 
> Reusing a once-per-poll validity check or latched snapshot from the NAPI
> poll would avoid the per-packet timekeeper read and duplicate latch barrier.
> 

I can try to fix this as well... I'm sure whatever plan I propose will
come with some medium complaint though.
