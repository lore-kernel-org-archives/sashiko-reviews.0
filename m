Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797371205;
	b=DcBVkAMQV7z7gwzsmWSsts7spnFf4jPVhKnCCkOJ6qSObaPdO9O7o28tUZ/Qv/sEiFPw
	 2z/0ZE/OifZ08D3S06m6BXL+lH3+IBdgvR5/axZ61ssDrmnEKx9qyAYLNYwkJ7LPlZiMt
	 OqFN9+Ie5C2reOQXjKMxRyU3gaBb2qbx+Ru/2PlknODPQchaZqAvf4DLWiVaOn1leiLBM
	 IjR4xdU0X3wtMrr+3qHraJiZHL7+lb36cOIZNlQJGNadiEe4DcS+yME+dsxynWVuEPnLo
	 M4WkCfFxWiE5/UrsKVzbQHOM8fr3DR1Oz9RBop5RdTzo28RdfzQ/RPJFLnB7YMYeVEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371205;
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
	bh=vqdRapp0ij9FDy6B9sBjMfi14fEkOHhCEYU6qGJF6iE=;
	b=GPpgSnzWy3lIoz108n6dAol6+GsgHeP/YrxlF+APxHR9qRf8nCseBTnjpifb3+14nohn
	 kjm0l0UOC02HVJLYlc7Ri5xICR8orhHsKprj8qyDgNjAv2tQ9GS/Ikh6Ve9+mF+Tq9aoe
	 4vhOc3GWr4BPSKZ1+USfOKVFOX5lWxs+3vEaeeg2xK+iToS6sO2/Buxjxc0JgDebNYFQR
	 m5I7/RfUeXujkTw1trGtU0EVZDpXAAyL9wYO41vmBZDIfLLYGPJyU0h57jtGTS3qclhKO
	 SojsJXPNtVYBcVffF2p803HidgeplZHNMj1wZ4hriu2477mQeVguAA9Ir87Oxo7jzcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kTf1ry4Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE47E606A33B
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 21:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE47E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kTf1ry4Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797371205; x=1828907205;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=vqdRapp0ij9FDy6B9sBjMfi14fEkOHhCEYU6qGJF6iE=;
  b=kTf1ry4ZBv2c5uJGGkqAbZXlwhrWegLbwIekanDtxAt1MqQXHLcOVVuF
   fq+q1IDVMdZtX6fckRuOaJEqXcHa7Ch4cwVkEIwDB3kHbOoXGkCwHMVYz
   0NRTlFSPvHHr4OfqBpFZ8N2+JO+ZBq2Lvn0IECfnibfnbEWc2K6AUVnol
   XKVjVbfK2m89Cz/EaivnuCmxQT0VZ2xsr3cGJhqsrAle0RE6z0BGIu/5j
   U9TcTRkgZtbJY3TGaPasgO9rvkKn2BjbUI1DZ1ddboV//P6upe+tpt3hB
   NtIXl2RluYax06PoH4OzJPz5ig6UqsaAcfBBUnZCll+NVacyD2W2Ws1WR
   Q==;
X-CSE-ConnectionGUID: t+FJy+loRvaAbkiBMQsMCw==
X-CSE-MsgGUID: Q8AEGzrjSue+d0FIFJ6zxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6367605"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6367605"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 13:46:45 -0800
X-CSE-ConnectionGUID: DIhCI/VtTWeu9jztQzvTcA==
X-CSE-MsgGUID: kNL90BSqRYC2TV+MKw83Nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="18863123"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 13:46:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:46:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:46:43 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.60) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:46:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=adLCpfYwr/putXHyyeqJ63U7JW+rYiz0BfUpuFD/tXLnbdFjZbL/t7VAah8zkW/lN2IYg0N++t1s7wW1IJIK7pzYSBXgIlkampesC+kpTgIlaFEBeiSIGGivRcyQyQMCcXblKPyRq1zM6FYr2CFYnzwidHb4HLNeVy0sKeDCfvgm/moI+C7vSdtwPsbffoz3JMaALfetyDQNSRs5wqhtElBHSmWUAfT04kVNjvtMYw/iyHdSthZp94WhFXppmpDPiGLopYVabO7a+H1AYtL1MPZEF93v9nFzUEOuTkvzWZ9jQKXvzxqJWkBoFK53Qi/b9d3BZamcn4DzbkhAC6P4tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vqdRapp0ij9FDy6B9sBjMfi14fEkOHhCEYU6qGJF6iE=;
 b=xCbvBkJXALS1PMJ4FQRC9TRBJiaszOiw1UBKAYKGA4wJgE0tIQlmDEQBBt40AXOT8BmDl2eW1wR6IQFvEyC2++VGux1g5kVE3h4jja5U4Yw6IVX1/iUIhM67gGEarLD3Qyd6lv+jWsi5vzY53GROwTrhSjtLGYrxRT+0XnHN8oZfkidktQe4s8Ri35cwpxWItG2XQMMau1jnMLSrmPajez+QvSuxIV19ngJHqnAkqGM4ZRFyHEWJROXAbm+uvRxv8o0QbwVXT3THnL1xk8i+2jgTd21FckP3NA4gBLPYRLeuUnT/Pi/hHkmZHMfESnFMdwtIJnUM0ZZdXHK0B5sUzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by MN2PR11MB4743.namprd11.prod.outlook.com (2603:10b6:208:260::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 21:46:40 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 21:46:40 +0000
Message-ID: <91a5d8aa-afc2-4c46-904b-d599022711d1@intel.com>
Date: Tue, 15 Dec 2026 13:46:37 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 4/5] ice: store cached PHC time in ice_adapter
To: <sashiko-reviews@lists.linux.dev>, Intel Wired LAN
	<intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-4-04afed17f504@intel.com>
 <sashiko-outbox-269714@kernel.org>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <sashiko-outbox-269714@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P223CA0023.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:303:80::28) To SJ2PR11MB8451.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|MN2PR11MB4743:EE_
X-MS-Office365-Filtering-Correlation-Id: 452df245-5781-40d0-bd91-08df5af4e70e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261028144727099003|6133799003|11063799006|4143699003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: kDtFQs5Vz2cJWxH7OFHmDoDB33DYvdXGEQf0pMw+e8yd8COPqRc9CZ3NOOrCQDmYYMMxHg6+9LOFj+hqYeWyECZCi+ExtABnb27BNDLrI4znPM3p6TKs4PTT7D6nMbsrE+RFy9XHhISC81oytvwSyAMTrqyLObEHcgnOoJBZr2vJh9RlIVHP33tcbXphubpUec3KRKOYogcO8T+0MFXZxxPrW8qF8AubKvT7c76vJvC4R8tA5LGJQl1i2GP/SU6sIihTQPG21UrHj32TY1rmolV+DzVM/5SWfvwDXtT+rg+uqQ3Cw4YnavHpkcMtyfp7snJM720QFNy7UwqYPrbFgQZf2hcvdIGTdsRJGxhw5ePUJj2bD0Shi4iUpqbeSmEEu7WQd16VZ9tLYbOmPLCaHDNftzDNTXGTEqBOTLfPZKCDfVCtWiLEitbxQV2cGVooBU79vLpTRNVJ5Cc+GR21hfXyZxHziGeU8EqsRfq/NgpW030rl92Sv7TiLUNPW+InZh2KJwVE75Htb/zY7SAf2r4UalhQrXooyUi0Fnqo9IO1yuLftwGak7p50xfWMOR6wgzdH8gqI6Qqji13mwoYdYpc/Z3bGnTzHYP0DheaAsF4Jhvn8tBXf38vnUS9+dD98nyj8O+qgkTUhBWl6xFvxQwtKOg4TytL0bQYrOWIubE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dlF2c0JvUmFPdXhoR24wNVo2OWxRb2NtV28xMk9MaVd1bW1sdE1BTFVlN216?=
 =?utf-8?B?NjVUS2dqc0hRanFuRVNlL2V5dzBUdFVqL1JLQ3hsYkYxK2NiSHRJV244eXl1?=
 =?utf-8?B?U1NJOWRBelZwMkNJcEdneUo4cFp0RkdZMzkwbm1NVEs1cjF2c2I3M1BWcldS?=
 =?utf-8?B?ZDBPWHNOREJURlZ3RFBtSnZhWkpqSk0rUGc2VW9HVHFsQ3VQMUxEaDE5R1NH?=
 =?utf-8?B?eDNEYmVTTUh6RVRnUTh4Tmh2R3p3aFVpN0NKblBhYlRDYkdKSm4wWllxWUp6?=
 =?utf-8?B?ejcwVEV3QzZJdkVKMzJoN2V6clFXZGIvR1FFc2l1QUluQlcyaXlkeFhLTXNM?=
 =?utf-8?B?aXZLclNjd1hoZVRFTU1HUloyUnlKK2l0Y2pjTmdYVTE5WFpzOHc4SUZwY2tY?=
 =?utf-8?B?eTVIUk8yVU5uNVlMOFRNdWdKQjlveXgvN3praWNoMk9PYXk1L2JkbDJMeVpE?=
 =?utf-8?B?MUJrV0xQNEgrcFovYVZ3dnNZUG5Cem4yTjBnUnN3SWdMVnZaUHA2YTlBRFk3?=
 =?utf-8?B?R3U3aWZ2WnhFZTROQTVXWDI2WkJvcXFXYmVTektuSUlVRVYxWCtGNklaeWli?=
 =?utf-8?B?RitISmd6Z1gyMXJJam13VCtVUHBtT1BMdTljZXlwU2V3ZkV6cUEvN25RVFd4?=
 =?utf-8?B?cnF1V3dSekVnV1RIRWQ2TjlRL0ZQK1hhbm5DV2U4TnFFVjBzVkh6SXNkM3N5?=
 =?utf-8?B?bURCcktmYnUxUUZ1YzNDci9Cd3d5OWMwaFdDVmNFVDJFUndRYXo0dzJYQVFo?=
 =?utf-8?B?OFpJN3VoZ3RWNEljNGlwUDFJLzZMV0ZIR3Z6TDJ2MkRDdDBaekJScG1hWkU4?=
 =?utf-8?B?VlBMMVJrR0NFc0FIQXQxZ2hzUWp2MUNvNGhSeitPSzh4QktSMjZjKzdSSEFi?=
 =?utf-8?B?aXI5SURad0k4d2lJeThuTS9hZFNUVW9NQ3RkSjVUM0FzcnF5UzB6Sm40MlQw?=
 =?utf-8?B?NFVWUHpwWnlyNktFK1NhYmg5QXJjRVpVRFBKVk9RcHVYMjJZMmJhTGd1d082?=
 =?utf-8?B?QTdMNkF3TnozRFFQVEhaMkF1UmZId1lBUWdoTGtqcWhXVDVDYm1GYW9MRXcx?=
 =?utf-8?B?TUZ2eWJYOFllelFUWllURk83RzJGaEJyZlpYMWI2VzZvOFVOaGRVamZjMmVI?=
 =?utf-8?B?S3VDbXQ5UzdwS1FheXY1Nkk0cld2STVYR3pPazRsczQ0Y1A1MjY0c3hXM2Jk?=
 =?utf-8?B?aDRqQjYxbkdTMzNpck9hSWRtTm5qd3d3T0dBeWw3NFdOaTE5SHplSVlIS1Q1?=
 =?utf-8?B?QkpFb3ZtbWlGMk5mYlQ1WEs1ekhHNmJmd3VUbGp0ajVYU0dFVkRVWUpwL2Vw?=
 =?utf-8?B?aG9XZ3pMQVRheGN4bjEwZU41UlJ0akc3TjRFcFBuMmE3MUN5R0E2czRjRHJv?=
 =?utf-8?B?RitVeDA5WG9vdDNPNWpVY2JLaElSc1hmbjBJaWRDREs0T3NFcHJyK3VjY04y?=
 =?utf-8?B?QUpTMmNzV1Y5eFc4YzNpMlR4REJ0YkNTT1JkU2orZ3ZGdzRtT3VhOFhOVUpG?=
 =?utf-8?B?eFRVMFlxcGhBRTFnMGZObHB5UmY5NFBYU3NFdXpENzhYLy84ZlFKRWxZQUpk?=
 =?utf-8?B?eHQ0U0VSQXg4OHJtZWhSdk5JdmxSUXFLZjZaL0s0ZU9ieHNEeVR1OGszVkxt?=
 =?utf-8?B?cjIyano5V1h3SEJaZkt4SUJEWGNCclMrRThEeU1HS1pNWHRJcURjK2F1SmNn?=
 =?utf-8?B?a2dPTXROSUhaZm10M2J2RFhqVktabUtWT1VabmZQOWhzOG1oNHp1NWVXeTNL?=
 =?utf-8?B?V3Y5MlpRaHZKK1VrRW94dDJxVVlGbmtMQndxQmlLby9XbUFPYnZjei9DazY0?=
 =?utf-8?B?NzBYaUVWVXl4L1lNbHF5dGxUK09VNVhCU3hKdnl1aExrN3h1eWFUL3VmWGJt?=
 =?utf-8?B?d0tLNVUyeVErVE1mZFVMSlJ5dmJjZWFBODBTaUlSMHQyU2pnTUliWW5yT0JI?=
 =?utf-8?B?T1ZHbzZRMXI1T0RFNlRyUi9KTEdzVHpmU2gzSmloZXJMbnZyb1hMWk1rTlB2?=
 =?utf-8?B?WExpUEdwTVZ6LzFJNUtZRlhWZkNoUGI2RXpSR1Z3ak81YmlmNk9zWkM2R0JJ?=
 =?utf-8?B?ektNdWxYL3pweVdGZE5RSWgwQWZhUzRTcTBuWFMvTG94STYwNDFxUkFYbmdC?=
 =?utf-8?B?L3pHNWFiSGF5dnV0STMvd3VLUFBheHJJRnVOVUovam16c0VsalBUcDlyN09Y?=
 =?utf-8?B?cy9TVWJtM1ZXcDNFVUg0MTZidWs2czFtTXhhcWZtV21yb0M4YW9NN3BIOTZD?=
 =?utf-8?B?cjdoRWgrWDYwd3ZTeHFtV0UrY0hhVktvYkt6K2Y5bVVidDcxcGx1MUVUeEV5?=
 =?utf-8?B?UlVZbFVqWktVa0k3WGozMUxnWWlBbXQ2eVdSQXRZWDJWcERScytJcXhYRjM4?=
 =?utf-8?Q?JPlQWD9ul0EPBMDM=3D?=
X-Exchange-RoutingPolicyChecked: X9aUKpYyUj37LGIGk8rWx7ig8c67N5h13jlFuPVlElGhM1YBAWWrnDwgsjcMjjLXXI4vgx8XComkEe6ISpmp/fjTIpxv38ZHqAsY/26fMAffVuB/oKWiDPMST4H0gWzwrZRnaJ7rpzNcV6H2c+OUXyjeUcJMcN55mL0tv3/Pjbac20yltXpHLfgNPOqHmL6K/DP2wdqL79PB9l2hicunCaxpLu1JCtr7X0DX4Dv0bpBIoPLk5r/apFjwopBoGrrV+ctwKcfxSDfAbOrxY6SXwi+GFg3tUcjOnJsUXqz8Jmx7gRRJTlWc5yLLG4UboExGPJh0+WFS74Qcz+efsiTTEA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 452df245-5781-40d0-bd91-08df5af4e70e
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:46:40.6381
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: df/qGJw2TxdsaF57F3LoSbRGIc8DurHpf/P64J7gWQyKoXRKd4tRKalq18jXQo+MJGmRpK39GBOMOsiqOfVaeJZR0BZKpr0sbFRjAu1T+Uk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4743
X-OriginatorOrg: intel.com

On 12/14/2026 4:36 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] ice: stale adapter->phc across owner release, init error, and
>   reinit
> - [Medium] ice: struct ice_phc false-shares cacheline with
>   adapter->ptp_lock
> - [Medium] ice: per-packet ktime_get_coarse() and division in
>   ice_ptp_extend_32b_ts()
> - [Low] ice: ice_ptp_periodic_work() keeps 500ms wakeups on non-owner
>   PFs
> --
> 
> commit 24d793455c59c67f38d812bef92903bf1fccf69a
> Author: Jacob Keller <jacob.e.keller@intel.com>
> 
> ice: store cached PHC time in ice_adapter
> 
> This commit moves the cached PTP Hardware Clock time from per-PF ice_ptp
> and Rx ring structures into a shared struct ice_phc embedded in
> ice_adapter, protected by a latched sequence counter and updated only by
> the clock-owning PF.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
>> index 2b0ecd2f772fc..9bddf30e9430d 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_adapter.h
>> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
> 
> [ ... ]
> 
>> @@ -62,6 +95,7 @@ struct ice_adapter {
>>  
>>  	/* Protects access to the PTP Hardware Clock */
>>  	struct mutex ptp_lock;
>> +	struct ice_phc phc;
>>  	struct ice_pf *ctrl_pf;
>>  	struct ice_port_list ports;
>>  };
> 
> [Severity: Medium]
> Can embedding phc directly after ptp_lock cause cacheline false sharing on
> the Rx hot path?
> 
> ice_ptp_adjfine() -> ice_ptp_write_incval_locked() acquires and releases
> adapter->ptp_lock during PTP frequency discipline without modifying
> adapter->phc.  Because struct ice_adapter is backed by devlink_shd::priv,
> which is only aligned to NETDEV_ALIGN (32 bytes), ptp_lock and phc can
> share a 64-byte cacheline and phc can also straddle two cachelines.
> 
> Every adjfine call then invalidates the cacheline read locklessly on all
> timestamped Rx NAPI and XDP CPUs across every PF sharing the adapter.
> Separating phc onto its own cacheline from ptp_lock would avoid the false
> sharing.

I'm not entirely sure I follow this, but I guess it would make sense to
try and align these separately.

> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index f7f953f897349..db29adc750770 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> 
> [ ... ]
> 
>> @@ -284,13 +285,34 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
>>   * This is prevented by (a) periodically updating the cached PHC time once
>>   * a second, and (b) discarding any Tx timestamp packet if it has waited for
>>   * a timestamp for more than one second.
>> + *
>> + * Return: the extended timestamp value, or 0 if phc->update_time is stale.
>>   */
>> -static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
>> +static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
>> +				 u32 in_tstamp, bool trace_rx)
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
>> +
>> +	/* Discard the timestamp if update_time isn't initialized */
>> +	if (!update_time)
>> +		return 0;
>> +
>> +	/* Discard the hardware timestamp if update_time is stale */
>> +	if (ktime_ms_delta(ktime_get_coarse(), update_time) > 2000)
>> +		return 0;
> 
> [Severity: Medium]
> Is calling ktime_get_coarse() and ktime_ms_delta() on every Rx packet
> unnecessarily expensive here?
> 
> With Rx timestamping enabled (especially HWTSTAMP_FILTER_ALL), every packet
> reaching ice_process_skb_fields() -> ice_ptp_get_rx_hwts() now calls
> out-of-line ktime_get_coarse_ts64(), which loops on global tk_core.seq and
> normalizes a timespec64, followed by a division by NSEC_PER_MSEC inside
> ktime_ms_delta().
> 
> Checking against a cached jiffies deadline, or comparing directly in
> nanoseconds once per NAPI poll, would avoid the per-packet timekeeper
> seqlock read and division.

Doing this once per poll is probably better, but would need some thought
to rework. I'm not sure if we can safely use jiffies and compare with
the ktime_get which we need for other purposes.

> 
> [ ... ]
> 
>> @@ -3051,20 +3020,24 @@ static void ice_ptp_periodic_work(struct kthread_work *work)
>>  {
>>  	struct ice_ptp *ptp = container_of(work, struct ice_ptp, work.work);
>>  	struct ice_pf *pf = container_of(ptp, struct ice_pf, ptp);
>> -	int err;
>> +	struct ice_hw *hw = &pf->hw;
>>  
>>  	if (pf->ptp.state != ICE_PTP_READY)
>>  		return;
>>  
>>  	ice_ptp_tspll_monitor(pf);
>>  
>> -	err = ice_ptp_update_cached_phctime(pf);
>> +	if (ice_pf_src_tmr_owned(pf)) {
>> +		mutex_lock(ice_hw_to_ptp_lock(hw));
>> +		ice_ptp_update_cached_phctime(pf);
>> +		mutex_unlock(ice_hw_to_ptp_lock(hw));
>> +	}
>>  
>>  	ice_ptp_maybe_trigger_tx_interrupt(pf);
>>  
>> -	/* Run twice a second or reschedule if phc update failed */
>> +	/* Run twice a second */
>>  	kthread_queue_delayed_work(ptp->kworker, &ptp->work,
>> -				   msecs_to_jiffies(err ? 10 : 500));
>> +				   msecs_to_jiffies(500));
>>  }
> 
> [Severity: Low]
> Should ice_ptp_periodic_work() stop re-arming ptp->work on non-owner PFs?
> 
> ice_ptp_tspll_monitor() and ice_ptp_maybe_trigger_tx_interrupt() both
> return early when !ice_pf_src_tmr_owned(pf), so with
> ice_ptp_update_cached_phctime() now gated the same way, this work item
> does nothing on non-owner PFs yet still wakes every 500 ms indefinitely.
> 

I want to follow up with a change to completely stop allocating the
kworker for non-owner PFs, possibly switching to the PTP periodic worker
thread instead of using our own custom one. I don't think that change
should be squashed in here.

> [ ... ]
> 
>> @@ -3397,6 +3370,8 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
>>  	if (err)
>>  		goto err_unlock;
>>  
>> +	ice_ptp_update_cached_phctime(pf);
>> +
>>  	/* Release the global hardware lock */
>>  	mutex_unlock(ice_hw_to_ptp_lock(hw));
> 
> [Severity: Medium]
> Can adapter->phc retain stale cached_time and update_time across owner PF
> teardown, init failure, or reinit?
> 
> Moving cached PHC state into the shared ice_adapter means it now outlives
> the clock owner's PTP lifecycle during devlink driver_reinit
> (ice_devlink_reinit_down() -> ice_ptp_release() followed by
> ice_devlink_reinit_up() -> ice_ptp_init_owner()) or PCI unbind/rebind
> while a peer PF holds ice_adapter.  Neither ice_ptp_release() nor the
> error paths after ice_ptp_init_owner() clears phc->update_time[0..1] or
> phc->cached_time[0..1].
> 

Strictly, we should probably try to clear this when tearing down.

> When ice_ptp_init_owner() runs again more than 2 seconds later,
> ice_ptp_update_cached_phctime() compares against the stale update_time[0]
> and logs a spurious late-update warning while incrementing
> late_cached_phc_updates.  Peer PFs can also keep extending timestamps for
> up to 2 seconds against stale values after owner teardown or failed init.
> 

Strictly, within that 2 second window its still valid (unless something
adjusted the timer directly, which would not happen while the owner is
removed), so in some sense that continued extension is valid.

> In addition, ice_ptp_init_owner() resets the PHC to ktime_get_real() and
> calls ice_ptp_update_cached_phctime() rather than
> ice_ptp_reset_cached_phctime(), so in-flight Tx timestamps on peer PFs
> are not marked stale across the clock jump.  Clearing adapter->phc on
> owner release and init failure, and resetting cached time via
> ice_ptp_reset_cached_phctime() on owner init, would avoid these issues.
> 


