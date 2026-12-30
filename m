Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798631613;
	b=slGgm9JsK+40WSx96o4Q12EbKYg16P7Z99GB8HxJjGKDJpKbjv8NaQx/wfYjd4xbZxdX
	 jTOsAUcgtj4ulE8soKRzKm4GrZkeRsx3p9bQkiKTwNhpScH4ANUcAh0J8ud8gYCd0AHo7
	 PZFZWR68f44NXTWH45bpDHg/RYCCpYlMzE+bw5tJLNmfrFKVcG7PCrq9xzpOn+QLzpNYQ
	 Tk4gcTqVQc2dhK0iEIDbXmLOeq9THHg/c7hdrZ1D+Wf4MwF38OJNC9JOVjvNmp0pcVtfq
	 VEQEo9lNdpT2rxfUvSYmdkfF48160wrIOX9sHcyNGbWtB/14u+iHTWY0t8NR+49UEmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631613;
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
	bh=PiHjbW0Jifjvi6yqnpjSukS6tg56earxkbS/8mMD48M=;
	b=IDP20Z4pCV5GGE5vnnYALY1c5TWoOJ3dkopHdvL6kwr4Vr2Lnyx07WDbIAmuR1AvpkJS
	 TEpJBN0B9TQn6MAuRcgBoERWuZNOvBUsx+enXegBxYoZY1nNEpYNC/3+UdBWeP/mYIE8y
	 p+XpV7++JmoD3RfnmLjl5iu38BkSZFG5451VG8wuMUEiXq2WDLAWiFqdeymVlsJ1kG+JD
	 HiK4n93kCKIGq1bUq2RRDG5U7ra9lbN+Nr4JJBF+tBhLQVZBW18NVcMWCgAEJFDdG71I2
	 xu8Lb0alwUkqq0Gtw2ZIWcRFs/TSqvk93FyruZTcy1SfEuuKBJzmV6LsRO9qhnsnHow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="P/PLfWnp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0505B606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0505B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P/PLfWnp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798631614; x=1830167614;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=PiHjbW0Jifjvi6yqnpjSukS6tg56earxkbS/8mMD48M=;
  b=P/PLfWnpEN8EOpOsRQEw38C4494UpGHbkyGZU9qKDBRxfnwYkfCRiYR6
   MPVLWlnpYGa6lb5gVuRWcihL2mqpr1JLcgaICwIRdKNL62nJ81DK1cPwn
   4dQ6W6AFIg4VnMCjKrhv9aTFJIvirveSX0QIQuOoJ5pIeGvntlhhYvZYm
   3Hyy7enwZxjVaO+QN6p/pR+iOQNAcRbl+1olpJbPxBmWZHE26v5NHhMev
   xrpUKxUgfGjSrbfwmdMhj80w8pHhRLyGACXy6mVr4EDxmcfNJtrqjUfaY
   VRANF6BL+oBDFYwMbEePCAAY68Nuh7phy5VGuon22K3faxQ1sSt4plHXc
   w==;
X-CSE-ConnectionGUID: 0rCiPqr5R52nFvPfI4ENeQ==
X-CSE-MsgGUID: ueOQHLWtRbqXFj59M0vx/g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7472602"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7472602"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:53:33 -0800
X-CSE-ConnectionGUID: JpvQlXq9S5+Nxu3c1ZITDQ==
X-CSE-MsgGUID: nh8uT2FpR/SjGjYCMffaTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20591872"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:53:32 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:53:31 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 03:53:31 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.56) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:53:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qq1arfuSV8OamZJVX1/D7H6QHk7XtYY1SsJFVQYpRFPLN1I9Nij9lVVRdh+KhxG1IX+CXkPom+jaFcxVayV4mamP4uC3/tq+6qNLNvtJsJaRS6D+lL/Q5EsBJFtisPaH58XTaIdqRGW7FBiRymDYAFz5BrCdHgfqcIsGL2mB0IoYeWOZ/FlKgWgupvt98/Hc5biDQdy8gbD0tBlgsPeVEs61t6YKanTeZRf6oaeUnoGXUxcipvGU+nqS5DjrdloWmKE+mVWVEYpEZoHja9gi+yWx6bKdxKm6pKz+Yb1kxhm8gAyUxyXyds0XOPmQ1ba7ypL7CP2mKaWFCKf1WMlfDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PiHjbW0Jifjvi6yqnpjSukS6tg56earxkbS/8mMD48M=;
 b=rP6/+lF2xbXvKrFespz/H/5MJSWfQVMry5JFIDD7u1Q1ZWwdqzO8ZGmS5GM7OxQt+RPGcXItWN7b2jzkd1YZT3JepRaYnAtbP4d3mi9HXN/Ik976xbZa/zSjyT7mN6yFHLJNXD3ifu0GsIiNgm4umU7M4T3YEOIOJu5ZSwutKT7u1/vW4cTVQt+pnOQwjrDCi+2S5oGFZU9LzGo9uzcpGnH58X8hKwxTWVskURzJzTTM+l56Md2EpgYY9DhlwYNo/r3NiBpt91c36EIm/jNYkmV1blfS/Mo8NDTO+ChPNBRslRjxYzPmy6R86qnHjAaKGhEB8a7B1PaaqZ526ecHFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by MW4PR11MB6715.namprd11.prod.outlook.com
 (2603:10b6:303:20e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 11:53:28 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 11:53:28 +0000
Message-ID: <73bf0719-7651-4fa1-929a-868a2ec258c4@intel.com>
Date: Wed, 30 Dec 2026 17:23:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261230102313.1730533-1-karthik.poosa@intel.com>
 <20261230102313.1730533-2-karthik.poosa@intel.com>
 <sashiko-outbox-292694@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-292694@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0138.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d5::10) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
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
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|MW4PR11MB6715:EE_
X-MS-Office365-Filtering-Correlation-Id: 64f6491c-68a7-4edb-b734-08df666b8448
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|366016|376014|23010399003|1800799024|22082099003|18002099003|10067099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: kK9YG6FIZr6MrnUTUY+DmIENozS/b1FHtnyiPumKGLozaplXkwo5gdWLsJWCnQikdBXCZfzZvBoIDsfQRlfDvkoGRGNJECRpehA8ZAHYXEyPvX2qI9aSQVX26eAhazCnDKO4vAoxY1PGeCR7+259yHK61ByZNKI5Bw34PJxv06Wzbfx0M+EJFt1xCv0q3p7sQNzlGQYznAj2cGmJbw3zu4fqzWiXvcpjCzxJewSN+1Dvsizqf6rc1DzH7Q2fJbjURKTArQzJz5m4Vc8UBDhw0tQm8Qc4GG8EWGD6LYk5tnloyvaQ5eTxhL6p+9SJf++cYV16dpbHfb33hvzR2e8t+SCbGwAaayME08nYxC0s0yWkqpZAqP126Xk/Hs7+rn6186HIhE6aEWpGVZsWOI2B86Qdi5AWSXU15EnkDYlClYYK7+ni/x/+Zjb2O1VoMEaSlBKz0b4eBKVbx31CBTAl1/HJQPxXZS8wDpwCQTJG9+IOOqnkpxIJ15rr+p63Sr0PKpB51WfOo4MBkrP0unGhkz/JzMpiNqFGLnOz9sVaJnfUQnN+SysI49Dg3DTb8KefKZZHfuE8/kJI62nQKlzTpg1Fm+e3r2zt3yGK0DoKap/8Q5k2IueydIV+RtecGs8oytM9/hmtHk577Ihw47Dkaqfr1bOmTSwnfR2A/bsm2xo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR11MB960200.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(376014)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bHpaZ3JwYjVQeU9sU2R4Nk9VUjNyUUsyQnB6b0gzWktKSGlheTNQeHArUlVJ?=
 =?utf-8?B?YnJXTENBeVQ2dnU4QVhFMWpzTTE2ZTZPY1VrSktyMjJKZVo2QkF1NVBMcGky?=
 =?utf-8?B?VzROZ3hvSlNUdlBLR1V2aVljdGhOWnQ5U1NnRkpXYkwzcHdEaEFSbW43REY3?=
 =?utf-8?B?aDJxMVFLSit0N2hLbWtjbUlvQWpvMGJ5ZGt6NnNwWmRZRVlmSm5jd0ZESzZC?=
 =?utf-8?B?ajVDM2xJd0FIdEpacVlxOE14UksyM3NsWjhDQUllay96N1NpMWlkUU5VZXhv?=
 =?utf-8?B?V3lINXpwQmJjeENYcThScEVERk1Ga0FKTFl0dmloZ2FreDdKTHZWQTZjcHJI?=
 =?utf-8?B?UEVlaXFjSkUwbXpqS3pzVUc2dmRVK1UwdjVvVDhOcFZOUEhMOVFiZlFmR01P?=
 =?utf-8?B?c2xPMzA5dVJMbDV6RFR3eHdPcmNLdHVwdXpEUXQ4azlxNXlrdEk4NGY3SEFa?=
 =?utf-8?B?eGNjdEt1UUtpdnFZcjdLVEVadEg2N2ZWY1orWWs1R1YzMnN1YnRPQTlkdENk?=
 =?utf-8?B?ckVrdDJQNTFLTXBINzhheUhhRnBTTFJvM1VaaXNoM0o2YTZjeFh5UGR6aHJX?=
 =?utf-8?B?SloyYTMxa2RyVGp5TDdLUHNLaTQrdktJb05EL2RkVUlRT0pzeUIwYWFJdXhy?=
 =?utf-8?B?d0hKMHUxOGE5M2k0NGVZaktBSDZ0T0FOckl6UU5Pck9aaEd0ZXJzMjEwbUl3?=
 =?utf-8?B?ODREZHJneTdBZCtTamNXeFlvb3VIWklqbVJPR241OWZBYmJUZk1GcFhwS2Y4?=
 =?utf-8?B?RHZvZThKZ1FqNDQxTnphbUVCazRCVHk4aTBCNjJRc05LTDAyb2I5VnBQcmNK?=
 =?utf-8?B?a1ZRT3lCRGVBTG1rK2RXU1VNTXZkelZoZUZhQTltODkrcTU5cFB3U2FvUE1o?=
 =?utf-8?B?MDlnR1FCMElCbHRpOGhxSEpTRWdyS3R1SnkvWnlyVDh2Z3dDZ2FrQlVlMnFZ?=
 =?utf-8?B?MHlybUNlOG4xc3M4UHFHREhUZjQycG1JR0FYd0xSNnN4N2cvSTJYWGl6UXMy?=
 =?utf-8?B?WlBuOUhIdUE5aWc4Q3kxbFZ6NzlNZnc3bVQ0SjN4YnZ3eWVPdDM0RjBNWWVT?=
 =?utf-8?B?MVdJaXZOelNEQ09PdUtiLzJnaU81TUNpZUpibW5qeFc4aTNpQlZEY1UrS2Rt?=
 =?utf-8?B?VWh3YjR3enVERnViRm9wSnNrMDA2MEVqcGdSQlJncm1PS003Y0hsbDVLN2NT?=
 =?utf-8?B?S2d0MytndjUxZVhTMTMwbHNuaWU4WVZHUktmSlpWREdWb0hYc2xYUk05am8v?=
 =?utf-8?B?UU9ycWk1cWVOVGJMbFZuOEVzWTh6MTMrZWpldjU4Q3pWUzJURmVsSDlXeE9E?=
 =?utf-8?B?SDRweTZqL0t1UG9LaDB1MFZ0a01UQXhyMWNSUmZBbit0N2ZITElWakFEYWo4?=
 =?utf-8?B?MXh4L3JJQkFqN1VxaDQydTVUWmNNZk5OUUJiWE1DaHFaYWhvbUJLRU1RcGg5?=
 =?utf-8?B?TmdYSTRTUTVEWXk2eFY5dnB4UE1QeTJPNWE0QnZaaFBMRHNyV3FETWlsUkdO?=
 =?utf-8?B?eW03ajQzWVVaWWR2QUVlYzc2WmlxZHFrN0FjVkdUakRmRStDOHNMODQvSWFl?=
 =?utf-8?B?U1BGeG5oNHZHa1pqS2QrSWxGRnZkczFuWXVHVElwdEY3Tng0U0ZpQUlzNTN6?=
 =?utf-8?B?dlMzNnpKQVhwZHFvWXg3SURac1JSOUVDMDJqamI3VkErYlBtd3dzVmZYVWwy?=
 =?utf-8?B?dDNFSmRXelpkSEpVL0pPbXdBZU9vZEc2MHFkSWxUYXZFMlU0YVRXOHFzbTkv?=
 =?utf-8?B?dXRNT3VMcTRHaXNYZi9ZQ3hFQWhhaDRTUEZhL09kZysxRHVEWWo4c3I2ZUtk?=
 =?utf-8?B?MlNRdWRrSCtIUnNrUlFoSUdKdTNnOFR5RzAwS2FKaklIT09HUlI5b3ZkcFhr?=
 =?utf-8?B?eWtUeVU4WVZ4Y2RGRy93emR4VGQweFNvRzBaai9HZk1TSTFZOFVpeS9yaFYr?=
 =?utf-8?B?SFV2Mk9RWjM2K0NwYnpkSldmTmxOVGN5emlCY0poYVpVUm1aMW54SVg2eGRy?=
 =?utf-8?B?TlZFVkFwa1BVY3JsUEg2RzJxYXJlbzRQeTJsL1FObjNBdGQwazVJZ2dFM2JU?=
 =?utf-8?B?bWF5bUtrQzFlUFBUbE1hblpDYXpaMlpqMU52dTdiNFUvRDV5Vm8wOERUQmk1?=
 =?utf-8?B?QWtSSDJ0YloxeUpQYlZCaE1XeHYyUkpJTTZKWEdNeThteTFJNER2dmJrakVF?=
 =?utf-8?B?NXhGK1pyV2hIRUdjcnJ6Ny9naDZyREhLV2dUdWlPZHd4NVZHYllTUFpvVUF2?=
 =?utf-8?B?aXI1bWZJWTlMTDFGQTFTY2owVTJpdElJN0dHYUhuNU1Ed0hLdVdkcVdHMVo0?=
 =?utf-8?B?U0NsbjNObDZaVENFK042ak85RGRkeTlnWVkvamgxY3ZwQ0RhaE04Ukd0WG5R?=
 =?utf-8?Q?NKpZyoWe1F4Qce+I=3D?=
X-Exchange-RoutingPolicyChecked: IfWwyHOE/dvnBtgr/XV2T3mQ4/Yj2NZeHEV+500fIC4t4XOOQjVHDiM8gVR0W3o/HAEL1sBkDtpFCuvPemKfq0YRB1H45ku8yJztrugr/Yxe3A4C9WEMxXN809wAsvnRZMiaaEtqtqQY+Qw2ZbET2Q2Tf223gAFJRjjfwYAhI6aShFYm0tyHIw5grUWxEHnH/GoaVNufjJ8jfbvsU/kALFPVL8H1TWVCDCJh8lcN06GJhAN33lj7922WZtqEbWHsCv0EMaTZ3tm2FQakUjl80ehWt0ThBH3Ua0tiMi+iMLMVOXVkImnrxR09zb4SjZIHJjR8k5f5k71uLUPmBUtm9g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 64f6491c-68a7-4edb-b734-08df666b8448
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 11:53:27.9907
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hjFDZVw+cRUrOEN6G7C9XCdfTJ7kftlw1GIaLVy0XWAM2xh6ktqBneZ3N8LoQu5t8fGUayZAsYM9YiO08Fq8+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6715
X-OriginatorOrg: intel.com


On 30-12-2026 15:59, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/xe/hwmon: get_pmt_temp() duplicates synchronous sysctrl FW
>    readiness IPC
> --
>
> commit 9e3b45c77989345888f9e83ce8be3c3a22964354
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/hwmon: Expose platform VR and composite temperature
>
> This patch exposes platform voltage regulator (VR 0-3) and composite
> temperatures on Crescent Island via PMT telemetry as temp86_input through
> temp90_input with corresponding labels.
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 30b2cbe9ec7a8..07c9fd7e5e7b6 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> [ ... ]
>
>> @@ -410,6 +416,14 @@ struct xe_hwmon {
>>   	const struct attribute_group *groups[3];
>>   };
>>   
>> +static int xe_hwmon_pmt_check_fw(struct xe_hwmon *hwmon)
>> +{
>> +	if (hwmon->xe->info.platform == XE_CRESCENTISLAND &&
>> +	    !xe_sysctrl_is_oobmsm_fw_ready(hwmon->xe))
>> +		return -ENODATA;
>> +	return 0;
>> +}
> [ ... ]
>
>> @@ -1171,6 +1188,61 @@ static u8 xe_hwmon_pcie_temp_index(const struct xe_hwmon *hwmon)
>>   	return TEMP_INDEX_PCIE;
>>   }
>>   
>> +/* Platform VR temperature from PMT in IEEE 754 format. */
>> +static int get_pmt_temp(struct xe_hwmon *hwmon, int channel, long *val)
>> +{
>> +	enum xe_pmt_sample sample;
>> +	u64 pmt_val;
>> +	long temperature;
>> +	int ret;
>> +
>> +	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform != XE_CRESCENTISLAND)
>> +		return -EOPNOTSUPP;
>> +
>> +	ret = xe_hwmon_pmt_check_fw(hwmon);
>> +	if (ret)
>> +		return ret;
> [ ... ]
>
>> +	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
> [Severity: Low]
> Does calling xe_hwmon_pmt_check_fw() here duplicate the firmware readiness
> IPC that xe_pmt_read_sample() already performs?
>
> xe_pmt_read_sample() already calls xe_pmt_telem_read() -> wait_for_fw() ->
> xe_sysctrl_is_oobmsm_fw_ready() on every Crescent Island read (and
> xe_pmt_get_telem_guid() -> wait_for_fw() before the GUID is cached).
>
> Each xe_sysctrl_is_oobmsm_fw_ready() call sends a synchronous sysctrl
> mailbox command under the device-wide sc->cmd_lock mutex in
> xe_sysctrl_send_command(), doubling steady-state mailbox round-trips and
> sc->cmd_lock contention on every temp86_input through temp90_input read.

This is intentional. We need to avoid entering PMT/wait_for_fw() before 
oCode is ready, because wait_for_fw() is a blocking call which can wait 
up to 20 seconds when firmware is not loaded.

Returning -ENODATA immediately through the hwmon precheck prevents sysfs 
reads from causing that stall.

