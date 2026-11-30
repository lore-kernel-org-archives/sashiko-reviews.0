Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062096;
	b=q7+LBElpc7i9wZKbbV5CKQUcvAHPhcpO9+SYfd1zjzpm5PERbTDySWKwuFjB4itOUm7U
	 AZcR13f7AykYLoqkkubiCFQkkk8fChFrr5i+MiYwIywGhSwuIYEV4SH3ML9FjdsaF2dld
	 iFRzIQC0Bg04TmxtGODML5CaUWgZY5uuUkWEAzgkzR7D/S9ms5CxpY3OPzv10beDB1Kdg
	 kIkoZLFgQwA/OtvFe64sV97Ddy2BWxSQYFgkYT/CDXFiAaJgQlcKtIt9Y6XsbBdE3SImQ
	 Yo5WnhkS5PhXWjCgok6uBrGYCbXHpQNQxk2LyTYWiRXlaee5IJNZnthIDzJqph9uo7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062096;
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
	bh=JTOiwE3SFDGdQQH1TWT3ZY+/CanlNIpgibROL43sHoY=;
	b=ppDOfP3JyufdEavGZSPteiTAWHbnDrEF1fkaHUZchSrhI/xW48b3IQ3Fb2mU8kYI+eo2
	 VSi1TLQdhWv8U97QUO/LEqlFOFT8mOJ01BYU8eVTWPHnkWNxJSoc0WV34FMWlqAf1kvlR
	 Glye4Jaqw64Bu9oiE5hg/5S6AHEWNkfM6axnnbrKs5FfzRIMafb4fzG7XkYSOJnpBMKG4
	 CwXSlBaOnR8kzMqNWRZ5essaGWVtHnbRu6LEQMPq5pNj8sEhvcfZpMRqU4voDZvvcfO3t
	 dz86zLaop6Dh0MDiCv4ZaZ0jRLUjDr5msQoKBz38vfiL7xH2Egh0RP0nnxyI0EAJXbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGQHxgNK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF532606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 18:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF532606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGQHxgNK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796062096; x=1827598096;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=JTOiwE3SFDGdQQH1TWT3ZY+/CanlNIpgibROL43sHoY=;
  b=NGQHxgNKvxJWDOdJNIWYOck+SQ5HXInU7WvXwJ9jeaKUUErakVsv9cjj
   QmFeATsGyS1h8N3Hi7u8pJdkAAqfobJtNmG0cUiq631VsI3lK65ruAn5I
   pc/1fkURKqsWz7HEwdeIuLFSdNleVE3X7+tT4HEz5Dgy3iKYPNBjeToFX
   1f1796odEKkSn9RM7eL/Me5u/rY3T+LGEz/5y8pBWs+XUsLVOZ5xEIxFj
   JoZv852n3+SW9HEunmIHoX24KI5sKnAYRNwW0W3l/zQVq9NdaA8tP587c
   fYOorS4XmoOAVon2X0mvfmMwcONSAF4so4S59hM96o0sr1YbQuOcaMt96
   Q==;
X-CSE-ConnectionGUID: dYXs+LsYT1y3V2EZZ+oPIA==
X-CSE-MsgGUID: lDLFCVruTZyUIMPeMlQqjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5003399"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5003399"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 10:08:16 -0800
X-CSE-ConnectionGUID: O3/22iG2TFa3tuYB1doUKw==
X-CSE-MsgGUID: gyymuqD0RzCwOy4RQritJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12801988"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 10:08:15 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 10:08:14 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 10:08:14 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.70) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 10:08:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FDvJzsHUdFgcjoU5LchmB0BfyzF+FSMdBDOCj+HTavfMjGOhhaDutgS3d0q0dv/19jDuP6VBx9HzpDandh7Cq1spp5SIFuWW9KO0iXvOZ+Ip4YPYkL+AjD6VpTq+5Rm61dZQ07f6oeTb5E7RlUupTSEBbd+g1Q5lV0+Z3vdecvSzAT6dUVcgQwDN2TWdBCSdUMO++i0W9uWrq1RmE9/hB+8/2njmWXhdE1prf/45n/GAFmfJnPAg4ztF5wgCTrPq8rzIYbZTq9AzwB0dSidsLF/Csv7GFwu1c0KtCMnz5TZlNi0z3EInqtnyknOBSmyuIhaeL4uS2jLkoUxltnfcfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JTOiwE3SFDGdQQH1TWT3ZY+/CanlNIpgibROL43sHoY=;
 b=S5J9+SHNfD/c3NUQfVxmvhGz8HXDRrHnAYTuN6p44heIRhf9YNYWa7YfTa7CKaCDNjgnOKNfM2U1DIzuzXhjXX8wPqZ4bqs67Rk+hlinANo03efPZJP3MMX6Idwx8LfNx6VJL6Czx8bpVo6Na04ECvY9Yp8SkvBQunTkvemEoFwNEVEIQ1lsmte/K0OxBtDdTijpn8z+Wseg+2lbY2cA6aUHdEobqT9ZEuebxFWRqEoZEMdNTADd1QDk3SwRE4QT4GPsMgMYul0Jjjb1ciA87SD15b3Cs6iaeciH/yVFW9Zn7QQoX+hRzTKbaXQ/Y1FNHXfcosJPxL8LkInkzz6ssQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by SA2PR11MB5051.namprd11.prod.outlook.com (2603:10b6:806:11f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:07:05 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 18:07:05 +0000
Date: Mon, 30 Nov 2026 10:07:01 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v10 5/7] drm/xe/oa: Fence OA ioctls and mmap against
 device unplug and wedging
Message-ID: <aw27RVxb18BmsB9T@soc-5CG1426VCC.clients.intel.com>
References: <20261124201150.405479-9-umesh.nerlige.ramappa@intel.com>
 <20261124201150.405479-14-umesh.nerlige.ramappa@intel.com>
 <sashiko-outbox-231992@kernel.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-231992@kernel.org>
X-ClientProxiedBy: MW4PR04CA0381.namprd04.prod.outlook.com
 (2603:10b6:303:81::26) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|SA2PR11MB5051:EE_
X-MS-Office365-Filtering-Correlation-Id: 224eaaa8-fe42-4747-fd11-08df4f0cbccb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: gdqyroV6EPJoPt2CTP1WNIJYRwlKzTueZB5BPK12lWGaukC5TM1elOClO20vQKpId+l4sWPX5sDLHfyNxj/9Gq15rav/aqr4D/U8H3cQ6vNCn7yqMLdvFsc5gWBMUQYeqRtMfumFGyZ0N/nJV+P+Fk8QagEMRIfb3x8PJlo6CQinrjRjd5b5ccosTIw7eDirf9YH8QQsoSeOdHltjeo3cIqKLFOLmFIV20h7JCCPN56SfCxe94vUzn6V8atVhyyMvJpvFzhJxv8dkbhRf6ek6f88yKYAS4Xy9xaKu/kSlhoIGy6Sq7kfEBOfunbgp5LYeumX5CSxDE1FPB8worZp5g5IeVFGRRoTiCqxwL34YKQ2cJ5YvuR77+EyA92HNJZfu8Y5RTFAh2e6UZbVdkAPbq4qscKqjYmVQ42FXDQpzcB5qsW50OvDh40VS0bdRsMUGGrFb9FAXENZ2pFJYPkOW/3r+cNpCDjRrdOGULkm1A3gTY5q4KZz4P0ibCc6TZ1X0giOw169kryj8Ew3Pb11GRoWyxV9Xt7O8PIeXqf1wHlq8YjPkMsO7aMU2xXQQ7np8EIDEFdYLC6qtRSdcYxXrLEeNxDOjgkjxDm80tdBgRw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7408.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YU1JT1pxRi9YRVRHNnNadm13SmZnVk1lTGNrOVVWcTBiRW1NU3JaQTdvbTBz?=
 =?utf-8?B?a1l0cXNrU1RpaVkwYVR5bVdKaS9aNWtJejV0d0c2bTJpZmZaa05rQk9hLzJp?=
 =?utf-8?B?VnVCc1dhY2xpdE1QYlR5V0lNV0xXWWljVjI4Z1JqcFcwNjVUTzF2c2NBcHND?=
 =?utf-8?B?dXZEMmY4UDA3M1duMHpUTVd1VHFzdGF2UWF1T0VIMEc1enIzaHRsdHYvbkdt?=
 =?utf-8?B?dCtLVUk5MW5yN05NQSt6S2M5TnFiSCtJdEd3VE15a3U3S00yVy9VWG03Sk95?=
 =?utf-8?B?bVE2b25uV3NGYlpMeER2ODMwRG5iaFllV1h3TGlRVzVBdmVQd2Z2V3JGK3dR?=
 =?utf-8?B?ajZuaER2V285NEQ4Qzh1Rkw2S3hVZ0tOaXl0TU9UT0dmTkdPUzA3RlN2czM5?=
 =?utf-8?B?MGhZS0hYb3loQkthRHZsRWNyc3RxK3ZHMTBwVWtKRis4N0g0TExjM0FuVjR5?=
 =?utf-8?B?K3RZMEtOV2pBRUNtSC9kQkRmTndFdjU4N1JqZ0N3M3QyVUp4UDJmZlJMR0hw?=
 =?utf-8?B?YWxhV0VnZ2dqVlJQZjc2MEdBKzNYWHVWVzBGM3VHRlFlcDV1Y05PeFgrR0h2?=
 =?utf-8?B?MzhhMCtFOVJVSWVVV0kvWXREbjkyV0hWdXJpNWY3WThwYy9ENDRhaVh4bmR0?=
 =?utf-8?B?M0J2djRxajd1VG1HeE01ZFVvYno3b0pmTU1YZTBpSDF4TitUZHNySlpoNU5F?=
 =?utf-8?B?MlpKUTJaWkJaRSsxSDR6emk5NmdobEpsQmNwdTZ6UG9PMVkzZlJsOTdsSnFr?=
 =?utf-8?B?ODAyWVIxd3NYWHR6alNmREJ1NlZjaEJnTmRWSWQreDZmSG1iMDQycUpMaVpQ?=
 =?utf-8?B?ZnRQUENDVFhWbkFLRXdiSWxOQ0kycHBFenJJWStKdGxUM1d1bW11UWkwc2lN?=
 =?utf-8?B?Tkx2Uis2MDZ0N0lkYmNlWlY1RUJ4aWtZU25IUXhrT0tsa1ZlNzdKOHExZjJl?=
 =?utf-8?B?LzZaQUQ3TEJHZ0JaS1NveE9TQXMxY251M2VnMlorWmpSUFppUE14aTNrZ2l6?=
 =?utf-8?B?UWg3MVhSLzdtcThGUXVIR2hDcWlvMWwzMjdOWWc1RFN4UG15My9oeERUeW9j?=
 =?utf-8?B?UXVNbUIrcldxblMzUVdZNjEyR21zSTlCOWd4WjZybUlHSi9udU1PSGEzYzY2?=
 =?utf-8?B?SUpRSnZSK0VlclI0ZWpra2dWNmo0Q0VwL2NlYUphWm83WUNoaWhTYzRBalIz?=
 =?utf-8?B?MjF5T3h6VUVReGl1bFQ1cGxCU01SZnBaSy83YUJtK29OelVWMkdibUhHb3NS?=
 =?utf-8?B?V3ZEMXNqb2JQU21rZENrOXpQNjU2d3FaclJERFpNMXlLNUx2WC9aNEllWUN5?=
 =?utf-8?B?UlVwZVJPM0IyUkZ6V2plTlJKVE9sWE9LNnpHWmJKa0U2Q2U5US93eFg2SHU0?=
 =?utf-8?B?azZkQ2JqOEdNYWs2WkNpNW1teXREVldRSUVxbUtxWHUybXAzMXI3ODFYTUtP?=
 =?utf-8?B?SG5yazdmeE9DOXF2OEd1eXY0dEViTlFUNy8wSXlSbUNOc1FXeUlqeGJuZVoy?=
 =?utf-8?B?M2JxMXkxemdRMkJyN1Ribk5jYjZ3TG9ubDFUclBTUkFMeE5JRE9SdUVaekta?=
 =?utf-8?B?ZnU5OGE4ckRGWHpqYnZLVU9jVS9uTnY3cmNITVV4MUx4V3dJcFFMajRPbmwx?=
 =?utf-8?B?OHV3TmdkNDRMTjFWNjc2ZnhkZ0Y0WDdZTFJtcEZzTWM4NzNhNXhNSUk5Tks1?=
 =?utf-8?B?R3VLYXlOQjM5UjFTSXRjbTcxWGlDVjFxRGY4Um1IbGNhaGtoOUxrS0ZmdC9D?=
 =?utf-8?B?UFlVSEx5MWVZemoyUkptMk4yNlNnRVpZcDh1WjY4Slp6bjY4SnRzSUVuQTZh?=
 =?utf-8?B?bFBoQ3RWMk5RS2I5N2FlMzdqWGVIQXNqQ3dCaUozd1cvaU5IL1BiU0dwWXJm?=
 =?utf-8?B?dGtpVU9oeGlMSGlETXoyMWZKaVd5MnV1YS9rQzJUZGIwTVF5ZC9ZcGFtbDcr?=
 =?utf-8?B?ck1LYW1nTENoT0NqaDUvMHk2czdJOXdPK1Z5VUJ6dWxLbU9BUmJUYUxjNTE2?=
 =?utf-8?B?Vlk5cExocWl0NXVnL2xmcFFpSk52azIzR3J3a3JPRnBPSE9sejlQamtYUFls?=
 =?utf-8?B?WEkweXNkYVpCRFdycDl3Z2Z5dUdwM3R5cGhNZEptb0pTK292VXZwcjE3Mkoy?=
 =?utf-8?B?RjZyazl2S2s3NGhaM21uRXlLRHI3YTU0cXc5dTdnNW45aXFmVlk5ejhjUzI4?=
 =?utf-8?B?OGxHSXBVTFhTN1RaSjJVY21zN3BQcExKeUpvd3VzT1cwR203azIrOURFNllW?=
 =?utf-8?B?WnU3ZUQvRi9Ra1ZuZmpMNHN6eHVFWmFXSU5zZ0FBUWZwK0FsUHFOeVhtRW9p?=
 =?utf-8?B?SlZtTEVaaHVJdDBrdURBZHFseDdWWDFiaDdmNkxHZ0M2R3c2SHJvazBIM1N5?=
 =?utf-8?Q?kM6h6myCKufOobuJxdy2WfBghArKbIGTCVh8L?=
X-Exchange-RoutingPolicyChecked: mjF0KZ/Bdd/OTlcjROz9a+s5L3ik/eWS+fiC4V9qF4lJTf7KO2hmd8csJL4BtdndFvppf6fPnWNykm0igOI0NQMMWoV9/DsJFY7a1gmTJUeLrXEPfRJNkWrRrLjBhGWSU2FlLO9chIXzaVIJ7l+z1jdcdy2BSYmPSgz3uWeeqYCqp0h7z/VW+WlGyExoArzFo3HSaqXSNNMPjovcZCE9ppb/wmCKyOWtkSBlTbF9V2iruBP1QB3vgcIZPI0h/DPqCrT1la1XIm/Dg4KKI33kJn12HPzPlwqYRhCsrRNE3UUIID52JfHQEtX/JgzSsYt0xB226pYn88cJdMQPYLgx0A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 224eaaa8-fe42-4747-fd11-08df4f0cbccb
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:07:03.8509
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Toa6vyaZMQm+rlqnUt8cmYmcoWTtYCIXlGBs99F00A5YldHa17ZC1Y32Q2UXlmGOE8pG9M6fSujQ2C0fTzjZBE2ffMUAo9U2hWOdKDgzzMw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5051
X-OriginatorOrg: intel.com

On Tue, Nov 24, 2026 at 08:35:22PM +0000, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 1 potential
>issue to consider:
>- [Medium] drm/xe/oa: unlocked xe_wedged() check and batch submission on
>  wedged device
>--
>
>commit f0e81809543121dd60748a7d8cd0758e2b8d3805
>Author: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
>
>drm/xe/oa: Fence OA ioctls and mmap against device unplug and wedging
>
>This commit guards OA ioctls and stream mmap with drm_dev_enter(), fails
>stream fd ioctls on a wedged device, and stops waiting for or submitting
>certain OA batches once the device is unplugged or wedged.
>
>> diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
>> index 7241cf18b3252..9ce96cac3bf67 100644
>> --- a/drivers/gpu/drm/xe/xe_oa.c
>> +++ b/drivers/gpu/drm/xe/xe_oa.c
>[ ... ]
>> @@ -1722,11 +1741,20 @@ static long xe_oa_ioctl(struct file *file,
>>  			unsigned long arg)
>>  {
>>  	struct xe_oa_stream *stream = file->private_data;
>> -	long ret;
>> +	struct xe_device *xe = gt_to_xe(stream->gt);
>> +	long ret = -ECANCELED;
>> +	int idx;
>>
>> -	mutex_lock(&stream->stream_lock);
>> -	ret = xe_oa_ioctl_locked(stream, cmd, arg);
>> -	mutex_unlock(&stream->stream_lock);
>> +	if (!drm_dev_enter(&xe->drm, &idx))
>> +		return -ENODEV;
>> +
>> +	if (!xe_wedged(xe)) {
>> +		mutex_lock(&stream->stream_lock);
>> +		ret = xe_oa_ioctl_locked(stream, cmd, arg);
>> +		mutex_unlock(&stream->stream_lock);
>> +	}
>
>[Severity: Medium]
>Can an ioctl waiting on stream->stream_lock still run on a wedged device
>because xe_wedged(xe) is checked before mutex_lock(&stream->stream_lock)?
>
>If one thread holds stream_lock in xe_oa_emit_oa_config() and a second
>thread calls xe_oa_ioctl(), the second thread passes !xe_wedged(xe) and
>blocks on stream_lock.  When the device wedges, the first thread breaks
>out of its wait loop and releases stream_lock, allowing the second thread
>to run xe_oa_ioctl_locked() on the wedged device.
>
>The same issue occurs in xe_oa_stream_open_ioctl(), where xe_wedged() is
>only checked on entry to xe_drm_ioctl() before acquiring gt_lock or
>allocating the OA buffer.  Neither xe_oa_configure_oa_context() nor
>xe_oa_emit_oa_config() checks xe_wedged() before calling
>xe_oa_submit_bb(), so an open or config ioctl that was already in flight
>when the device wedged still submits batches to stream->exec_q or
>stream->k_exec_q (which on a long-running queue without TDR will never
>complete and will keep the queue alive), and when output syncs are passed
>(num_signal > 0), xe_oa_emit_oa_config() skips the wait loop and returns 0
>on a wedged device.

For a OA use cases, once a device is wedged, HW does not guarantee that 
OA buffer contents are accurate, so OA use cases rely on capturing 
metrics in normal execution scenarios where the HW isn't 
reset/wedged/un-responsive. In these cases, OA captures are retried.  
Considering that, there is no intention to fix every "hard to reproduce" 
race or "unusual cases" in this series.

The series tries to patch up issues that could cause NPD, hang, reboots, 
memory leaks, UAF.

Regards,
Umesh
>
>-- 
>Sashiko AI review · https://sashiko.dev/#/patchset/20261124201150.405479-9-umesh.nerlige.ramappa@intel.com?part=5
